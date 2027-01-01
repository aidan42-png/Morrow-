package studio.morrow.workspace;

import org.json.JSONArray;
import org.json.JSONObject;
import java.io.*;
import java.net.*;
import java.nio.charset.StandardCharsets;
import java.util.concurrent.ExecutorService;
import java.util.concurrent.Executors;
import java.util.concurrent.CompletionService;
import java.util.concurrent.ExecutorCompletionService;
import java.util.concurrent.Future;
import java.util.concurrent.TimeUnit;
import java.util.regex.Matcher;
import java.util.regex.Pattern;

/** Keyless public-web search for on-device Qwen research. */
public final class MorrowWebSearch {
  private static final ExecutorService IO = Executors.newSingleThreadExecutor();
  private static final ExecutorService SEARCH = Executors.newFixedThreadPool(6);
  private static volatile boolean busy = false;
  private static volatile String result = "{\"state\":\"idle\"}";
  private static final String[] SEARX = {
    "https://search.sapti.me",
    "https://searx.be",
    "https://search.bus-hit.me"
  };
  private MorrowWebSearch() {}

  public static synchronized boolean search(final String query) {
    if (busy) return false;
    if (query == null || query.trim().isEmpty()) {
      result = "{\"state\":\"error\",\"error\":\"Enter a search query.\"}";
      return false;
    }
    busy = true;
    result = "{\"state\":\"working\"}";
    final boolean recent = isFreshQuery(query);
    final String searchQuery = prepareQuery(query);
    IO.execute(() -> {
      try {
        CompletionService<ProviderResult> completed = new ExecutorCompletionService<>(SEARCH);
        java.util.List<Future<ProviderResult>> pending = new java.util.ArrayList<>();
        for (final String host : SEARX) {
          pending.add(completed.submit(() -> new ProviderResult("SearXNG", searx(host, searchQuery, recent))));
        }
        pending.add(completed.submit(() -> new ProviderResult("DuckDuckGo", duckDuckGo(searchQuery, recent))));
        pending.add(completed.submit(() -> new ProviderResult("Bing", bing(searchQuery, recent))));
        pending.add(completed.submit(() -> new ProviderResult("Google", google(searchQuery, recent))));
        int submitted = pending.size();
        JSONArray hits = new JSONArray();
        String provider = "";
        long deadline = System.nanoTime() + TimeUnit.SECONDS.toNanos(4);
        for (int i=0; i<submitted && System.nanoTime()<deadline; i++) {
          Future<ProviderResult> future = completed.poll(
            Math.max(1, deadline-System.nanoTime()), TimeUnit.NANOSECONDS);
          if (future == null) break;
          try {
            ProviderResult candidate = future.get();
            if (candidate.hits.length() > 0) {
              hits = candidate.hits;
              provider = candidate.provider;
              break;
            }
          } catch (Exception ignored) {}
        }
        for (Future<ProviderResult> task : pending) if (!task.isDone()) task.cancel(true);
        if (hits.length() == 0) throw new IOException("The public search sources did not return results. Try again later.");
        StringBuilder evidence = new StringBuilder("LIVE WEB EVIDENCE from ").append(provider).append(". Retrieved for the current query; prefer these results over prior knowledge. For questions about a game played today, identify the final score and winner only if the returned results clearly confirm it. If results are stale, conflicting, incomplete, or do not confirm the final result, say that you cannot verify who won; do not guess.\n");
        JSONArray sources = new JSONArray();
        for (int i=0; i<hits.length() && i<4; i++) {
          JSONObject h = hits.optJSONObject(i);
          if (h == null) continue;
          String title = h.optString("title", "Untitled result");
          String url = h.optString("url", "");
          String snippet = h.optString("snippet", "");
          String date = h.optString("date", "");
          evidence.append(i+1).append(". ").append(title).append("\n");
          if (!date.isEmpty()) evidence.append("Date: ").append(date).append("\n");
          if (!snippet.isEmpty()) evidence.append(snippet).append("\n");
          evidence.append(url).append("\n\n");
          sources.put(new JSONObject().put("title",title).put("url",url).put("date",date));
        }
        result = new JSONObject().put("state","done").put("provider",provider)
          .put("evidence",evidence.toString()).put("sources",sources).toString();
      } catch (Exception e) {
        String message = e.getMessage() == null ? "Web search failed." : e.getMessage();
        try { result = new JSONObject().put("state","error").put("error",message).toString(); }
        catch (Exception ignored) { result = "{\"state\":\"error\",\"error\":\"Web search failed.\"}"; }
      } finally { busy = false; }
    });
    return true;
  }

  private static final class ProviderResult {
    final String provider;
    final JSONArray hits;
    ProviderResult(String provider, JSONArray hits) {
      this.provider = provider;
      this.hits = hits == null ? new JSONArray() : hits;
    }
  }

  public static String result() { return result; }

  private static boolean isFreshQuery(String query) {
    String lower = query == null ? "" : query.toLowerCase(java.util.Locale.US);
    boolean explicitFresh = lower.matches("(?s).*\\b(today|tonight|right now|currently|latest|live|score|who won|final score|yesterday|last night|this week|recent)\\b.*");
    boolean sports = lower.matches("(?s).*\\b(bears|nfl|nba|nhl|mlb|football|basketball|baseball|hockey|soccer|game|match|playoff|championship)\\b.*");
    boolean sportsResult = lower.matches("(?s).*\\b(who won|winner|score|result|last game|latest game|final)\\b.*");
    return explicitFresh || (sports && sportsResult);
  }

  private static String prepareQuery(String query) {
    String q = query == null ? "" : query.trim();
    if (!isFreshQuery(q)) return q;
    String lower = q.toLowerCase(java.util.Locale.US);
    boolean sports = lower.matches("(?s).*\\b(bears|nfl|nba|nhl|mlb|football|basketball|baseball|hockey|soccer|game|match|playoff|championship)\\b.*");
    String date = new java.text.SimpleDateFormat("MMMM d, yyyy", java.util.Locale.US).format(new java.util.Date());
    return q + " " + date + (sports ? " latest game result final score" : " latest");
  }

  private static JSONArray searx(String host, String query, boolean recent) throws Exception {
    String url = host + "/search?q=" + enc(query) + "&format=json&categories=general,news" + (recent ? "&time_range=day" : "");
    JSONObject data = new JSONObject(get(url));
    JSONArray input = data.optJSONArray("results");
    JSONArray out = new JSONArray();
    if (input != null) for (int i=0; i<input.length() && out.length()<4; i++) {
      JSONObject item = input.optJSONObject(i);
      if (item == null) continue;
      String link = item.optString("url","");
      if (!link.startsWith("http")) continue;
      out.put(new JSONObject().put("title",item.optString("title","Search result"))
        .put("url",link).put("snippet",item.optString("content","")).put("date",item.optString("publishedDate","")));
    }
    return out;
  }

  private static JSONArray duckDuckGo(String query, boolean recent) throws Exception {
    String html = get("https://html.duckduckgo.com/html/?q=" + enc(query) + (recent ? "&df=d" : ""));
    JSONArray out = new JSONArray();
    Pattern p = Pattern.compile("(?is)<a[^>]*class=\\\"[^\\\"]*result__a[^\\\"]*\\\"[^>]*href=\\\"([^\\\"]+)\\\"[^>]*>(.*?)</a>");
    Matcher m = p.matcher(html);
    while (m.find() && out.length()<7) {
      String link = decode(m.group(1));
      if (link.startsWith("//")) link = "https:" + link;
      if (link.contains("uddg=")) {
        try { UriParts u = new UriParts(link); link = u.query("uddg"); } catch(Exception ignored) {}
      }
      if (!link.startsWith("http")) continue;
      String title = clean(m.group(2));
      String snippet = "";
      int end = Math.min(html.length(), m.end()+1800);
      Matcher sm = Pattern.compile("(?is)result__snippet[^>]*>(.*?)</(?:a|div)").matcher(html.substring(m.end(),end));
      if (sm.find()) snippet = clean(sm.group(1));
      out.put(new JSONObject().put("title",title).put("url",link).put("snippet",snippet));
    }
    return out;
  }

  private static JSONArray bing(String query, boolean recent) throws Exception {
    String html = get("https://www.bing.com/search?q=" + enc(query) + (recent ? "&qft=+filterui:recent1" : ""));
    JSONArray out = new JSONArray();
    Pattern p = Pattern.compile("(?is)<li[^>]*class=\\\"[^\\\"]*b_algo[^\\\"]*\\\"[^>]*>(.*?)</li>");
    Matcher blocks = p.matcher(html);
    while (blocks.find() && out.length()<7) {
      String block = blocks.group(1);
      Matcher a = Pattern.compile("(?is)<h2[^>]*>\\s*<a[^>]*href=\\\"(https?://[^\\\"]+)\\\"[^>]*>(.*?)</a>").matcher(block);
      if (!a.find()) continue;
      String title = clean(a.group(2));
      Matcher sn = Pattern.compile("(?is)<p[^>]*>(.*?)</p>").matcher(block);
      String snippet = sn.find() ? clean(sn.group(1)) : "";
      out.put(new JSONObject().put("title",title).put("url",decode(a.group(1))).put("snippet",snippet));
    }
    return out;
  }

  private static JSONArray google(String query, boolean recent) throws Exception {
    String html = get("https://www.google.com/search?q=" + enc(query) + "&num=10" + (recent ? "&tbs=qdr:d" : ""));
    JSONArray out = new JSONArray();
    Pattern p = Pattern.compile("(?is)<a[^>]*href=\\\"(https?://[^\\\"]+)\\\"[^>]*>\\s*<h3[^>]*>(.*?)</h3>");
    Matcher m = p.matcher(html);
    while (m.find() && out.length()<7) {
      String link = decode(m.group(1));
      if (link.contains("google.com/")) continue;
      String title = clean(m.group(2));
      out.put(new JSONObject().put("title",title).put("url",link).put("snippet",""));
    }
    return out;
  }

  private static String get(String address) throws Exception {
    HttpURLConnection c=(HttpURLConnection)new URL(address).openConnection();
    c.setRequestMethod("GET"); c.setConnectTimeout(1800); c.setReadTimeout(2200);
    c.setRequestProperty("User-Agent","Mozilla/5.0 (Linux; Android 14) AppleWebKit/537.36 Chrome/121 Mobile Safari/537.36");
    c.setRequestProperty("Accept","text/html,application/json;q=0.9,*/*;q=0.8");
    int code=c.getResponseCode();
    String body;
    try (InputStream in=code>=400?c.getErrorStream():c.getInputStream()) {
      body=read(in);
    } finally {
      c.disconnect();
    }
    if(code>=400) throw new IOException("Search source returned HTTP "+code);
    return body;
  }
  private static String read(InputStream in) throws Exception {
    if(in==null)return ""; ByteArrayOutputStream out=new ByteArrayOutputStream();
    byte[] b=new byte[8192]; int n;
    while((n=in.read(b))!=-1) {
      if(out.size()>1_048_576-n) throw new IOException("Search response exceeded the 1 MB safety limit.");
      out.write(b,0,n);
    }
    return out.toString("UTF-8");
  }
  private static String enc(String s) throws Exception { return URLEncoder.encode(s,"UTF-8"); }
  private static String clean(String s) {
    return decode(s.replaceAll("(?is)<[^>]+>"," ").replaceAll("\\s+"," ").trim());
  }
  private static String decode(String s) {
    return s.replace("&amp;","&").replace("&quot;","\"").replace("&#39;","'")
      .replace("&lt;","<").replace("&gt;",">").replace("&nbsp;"," ");
  }
  private static final class UriParts {
    private final String raw;
    UriParts(String s) { raw=s; }
    String query(String key) throws Exception {
      String q=new URL(raw).getQuery(); if(q==null)return raw;
      for(String pair:q.split("&")) {
        String[] kv=pair.split("=",2);
        if(kv.length==2 && kv[0].equals(key))return URLDecoder.decode(kv[1],"UTF-8");
      }
      return raw;
    }
  }
}
