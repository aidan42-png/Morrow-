package studio.morrow.workspace;

import android.app.Activity;
import android.content.Intent;
import android.net.Uri;
import android.util.Base64;
import org.json.JSONArray;
import org.json.JSONObject;
import java.io.*;
import java.net.*;
import java.nio.charset.StandardCharsets;
import java.security.MessageDigest;
import java.security.SecureRandom;
import java.util.concurrent.ExecutorService;
import java.util.concurrent.Executors;

public final class PerplexityComputer {
  private static final String MCP = "https://www.perplexity.ai/rest/computer/mcp";
  private static final String AUTH = "https://www.perplexity.ai/rest/computer/mcp/authorize";
  private static final String TOKEN = "https://www.perplexity.ai/rest/computer/mcp/token";
  private static final String REGISTER = "https://www.perplexity.ai/rest/computer/mcp/register";
  private static final ExecutorService IO = Executors.newSingleThreadExecutor();
  private static volatile String accessToken = "";
  private static volatile String result = "{\\"state\\":\\"idle\\"}";
  private static volatile String state = "idle";
  private static volatile String error = "";
  private static volatile boolean busy = false;

  private PerplexityComputer() {}

  public static void connect(final Activity activity) {
    if (busy) return;
    // A switch must discard the old app credential before starting a fresh OAuth flow.
    accessToken = "";
    lastSession = "";
    busy = true; state = "connecting"; error = ""; publish();
    IO.execute(() -> {
      try {
        byte[] random = new byte[32]; new SecureRandom().nextBytes(random);
        final String verifier = b64(random);
        final String challenge = b64(MessageDigest.getInstance("SHA-256").digest(verifier.getBytes(StandardCharsets.US_ASCII)));
        final String oauthState = b64(randomBytes(24));
        final ServerSocket server = new ServerSocket(0, 1, InetAddress.getByName("127.0.0.1"));
        server.setSoTimeout(180000);
        final String redirect = "http://127.0.0.1:" + server.getLocalPort() + "/callback";
        JSONObject reg = new JSONObject();
        reg.put("client_name", "Morrow Studio");
        reg.put("redirect_uris", new JSONArray().put(redirect));
        reg.put("grant_types", new JSONArray().put("authorization_code").put("refresh_token"));
        reg.put("response_types", new JSONArray().put("code"));
        reg.put("token_endpoint_auth_method", "none");
        JSONObject client = requestJson(REGISTER, "POST", reg, null);
        String clientId = client.optString("client_id", "");
        if (clientId.isEmpty()) throw new IOException("Perplexity did not return an OAuth client ID.");
        // Request both an explicit account choice and fresh authentication. Some browser sessions
        // otherwise silently reuse the account that was previously signed in.
        String url = AUTH + "?response_type=code&client_id=" + enc(clientId) +
          "&redirect_uri=" + enc(redirect) + "&scope=" + enc("asi:query") + "&resource=" + enc(MCP) +
          "&state=" + enc(oauthState) + "&prompt=" + enc("select_account login") + "&max_age=0&code_challenge=" + enc(challenge) +
          "&code_challenge_method=S256";
        activity.runOnUiThread(() -> {
          try { activity.startActivity(new Intent(Intent.ACTION_VIEW, Uri.parse(url))); }
          catch (Exception e) { fail("Could not open Perplexity sign-in: " + e.getMessage()); }
        });
        Socket socket = server.accept();
        BufferedReader in = new BufferedReader(new InputStreamReader(socket.getInputStream(), StandardCharsets.UTF_8));
        String first = in.readLine();
        String requestPath = first == null ? "" : first.split(" ")[1];
        while (true) { String line = in.readLine(); if (line == null || line.isEmpty()) break; }
        Uri callback = Uri.parse("http://127.0.0.1" + requestPath);
        String code = callback.getQueryParameter("code");
        String returnedState = callback.getQueryParameter("state");
        String oauthError = callback.getQueryParameter("error");
        String page = (code != null && oauthState.equals(returnedState))
          ? "Perplexity connected. You can return to Morrow Studio."
          : "Perplexity sign-in was not completed. You can close this page.";
        byte[] body = ("<html><meta name='viewport' content='width=device-width'><body style='font-family:sans-serif;padding:2em'><h2>"+page+"</h2></body></html>").getBytes(StandardCharsets.UTF_8);
        OutputStream out = socket.getOutputStream();
        out.write(("HTTP/1.1 200 OK\\r\\nContent-Type: text/html; charset=utf-8\\r\\nContent-Length: "+body.length+"\\r\\nConnection: close\\r\\n\\r\\n").getBytes(StandardCharsets.UTF_8));
        out.write(body); out.flush(); socket.close(); server.close();
        if (oauthError != null) throw new IOException("Perplexity sign-in: " + oauthError);
        if (code == null || !oauthState.equals(returnedState)) throw new IOException("Sign-in callback was invalid or expired.");
        JSONObject tokenBody = new JSONObject();
        tokenBody.put("grant_type", "authorization_code"); tokenBody.put("client_id", clientId); tokenBody.put("resource", MCP);
        tokenBody.put("code", code); tokenBody.put("redirect_uri", redirect); tokenBody.put("code_verifier", verifier);
        JSONObject token = requestForm(TOKEN, tokenBody);
        accessToken = token.optString("access_token", "");
        if (accessToken.isEmpty()) throw new IOException("Perplexity did not return an access token.");
        state = "connected"; busy = false; publish();
      } catch (Exception e) { fail(e.getMessage() == null ? e.toString() : e.getMessage()); }
    });
  }

  public static boolean search(String query) {
    if (busy) return false;
    if (accessToken.isEmpty()) { fail("Connect your Perplexity account in Settings first."); return false; }
    busy = true; state = "searching"; error = ""; result = "{\\"state\\":\\"working\\"}"; publish();
    IO.execute(() -> {
      try {
        JSONObject init = new JSONObject().put("jsonrpc","2.0").put("id",1).put("method","initialize")
          .put("params", new JSONObject().put("protocolVersion","2025-03-26")
          .put("capabilities",new JSONObject()).put("clientInfo",new JSONObject().put("name","Morrow Studio").put("version","1.0")));
        JSONObject initialized = mcp(init);
        String session = lastSession;
        JSONObject notice = new JSONObject().put("jsonrpc","2.0").put("method","notifications/initialized").put("params",new JSONObject());
        mcp(notice);
        JSONObject args = new JSONObject().put("message",
          "Search the live web for this user query: " + query +
          ". Return a concise factual research brief with current facts and source URLs/citations. Do not answer unrelated tasks.");
        JSONObject call = new JSONObject().put("jsonrpc","2.0").put("id",2).put("method","tools/call")
          .put("params",new JSONObject().put("name","call_perplexity_computer").put("arguments",args));
        JSONObject response = mcp(call);
        JSONObject rpc = response.optJSONObject("result");
        if (response.has("error")) throw new IOException(response.optJSONObject("error").optString("message","Perplexity request failed."));
        String text = "";
        if (rpc != null) {
          JSONArray content = rpc.optJSONArray("content");
          if (content != null) for (int i=0;i<content.length();i++) text += content.optJSONObject(i).optString("text","") + "\\n";
          if (text.isEmpty() && rpc.has("structuredContent")) text = rpc.optJSONObject("structuredContent").toString();
          if (rpc.optBoolean("isError")) throw new IOException(text.isEmpty() ? "Perplexity search failed." : text);
        }
        if (text.trim().isEmpty()) text = response.toString();
        result = new JSONObject().put("state","done").put("evidence",text).toString();
        state = "connected";
      } catch (Exception e) {
        error = e.getMessage() == null ? e.toString() : e.getMessage();
        result = "{\\"state\\":\\"error\\",\\"error\\":" + JSONObject.quote(error) + "}";
        state = accessToken.isEmpty() ? "disconnected" : "connected";
      } finally { busy = false; publish(); }
    });
    return true;
  }

  private static volatile String lastSession = "";
  public static String result() { return result; }
  public static String status() { return state; }
  private static void publish() {
    if ("connecting".equals(state)) result = "{\\"state\\":\\"connecting\\"}";
  }
  private static void fail(String message) {
    error = message == null ? "Unknown Perplexity connection error." : message;
    state = "error"; busy = false;
    result = "{\\"state\\":\\"error\\",\\"error\\":" + JSONObject.quote(error) + "}";
  }
  private static byte[] randomBytes(int n) { byte[] b=new byte[n]; new SecureRandom().nextBytes(b); return b; }
  private static String b64(byte[] b) { return Base64.encodeToString(b, Base64.URL_SAFE|Base64.NO_WRAP|Base64.NO_PADDING); }
  private static String enc(String s) throws Exception { return java.net.URLEncoder.encode(s,"UTF-8"); }

  private static JSONObject mcp(JSONObject payload) throws Exception {
    HttpURLConnection c=(HttpURLConnection)new URL(MCP).openConnection();
    c.setRequestMethod("POST"); c.setConnectTimeout(20000); c.setReadTimeout(150000);
    c.setDoOutput(true); c.setRequestProperty("Authorization","Bearer "+accessToken);
    c.setRequestProperty("Content-Type","application/json"); c.setRequestProperty("Accept","application/json, text/event-stream");
    c.setRequestProperty("MCP-Protocol-Version","2025-03-26");
    if (!lastSession.isEmpty()) c.setRequestProperty("Mcp-Session-Id",lastSession);
    byte[] data=payload.toString().getBytes(StandardCharsets.UTF_8);
    c.getOutputStream().write(data);
    int status=c.getResponseCode();
    String session=c.getHeaderField("Mcp-Session-Id"); if(session!=null) lastSession=session;
    InputStream stream=status>=400?c.getErrorStream():c.getInputStream();
    String raw=read(stream);
    c.disconnect();
    if(status==401){accessToken="";throw new IOException("Perplexity sign-in expired. Reconnect in Settings.");}
    if(status>=400)throw new IOException("Perplexity MCP returned HTTP "+status+": "+raw);
    if(raw.startsWith("event:") || raw.contains("\\ndata:")) {
      String dataLine="";
      for(String line:raw.split("\\\\r?\\\\n")) if(line.startsWith("data:")) dataLine=line.substring(5).trim();
      raw=dataLine;
    }
    if(raw.isEmpty())return new JSONObject();
    return new JSONObject(raw);
  }

  private static JSONObject requestForm(String url, JSONObject values) throws Exception {
    StringBuilder form = new StringBuilder();
    java.util.Iterator<String> keys = values.keys();
    while (keys.hasNext()) {
      String key = keys.next();
      if (form.length() > 0) form.append('&');
      form.append(enc(key)).append('=').append(enc(values.getString(key)));
    }
    HttpURLConnection c = (HttpURLConnection)new URL(url).openConnection();
    c.setRequestMethod("POST"); c.setConnectTimeout(20000); c.setReadTimeout(30000);
    c.setDoOutput(true); c.setRequestProperty("Accept","application/json");
    c.setRequestProperty("Content-Type","application/x-www-form-urlencoded");
    c.getOutputStream().write(form.toString().getBytes(StandardCharsets.UTF_8));
    int status=c.getResponseCode(); String raw=read(status>=400?c.getErrorStream():c.getInputStream()); c.disconnect();
    if(status>=400)throw new IOException("Perplexity token exchange returned HTTP "+status+": "+raw);
    return new JSONObject(raw);
  }

  private static JSONObject requestJson(String url,String method,JSONObject body,String bearer) throws Exception {
    HttpURLConnection c=(HttpURLConnection)new URL(url).openConnection();
    c.setRequestMethod(method); c.setConnectTimeout(20000); c.setReadTimeout(30000);
    c.setRequestProperty("Accept","application/json");
    if(body!=null){c.setDoOutput(true);c.setRequestProperty("Content-Type","application/json");c.getOutputStream().write(body.toString().getBytes(StandardCharsets.UTF_8));}
    int status=c.getResponseCode(); String raw=read(status>=400?c.getErrorStream():c.getInputStream()); c.disconnect();
    if(status>=400)throw new IOException("Perplexity OAuth returned HTTP "+status+": "+raw);
    return new JSONObject(raw);
  }
  private static String read(InputStream in) throws Exception {
    if(in==null)return ""; ByteArrayOutputStream out=new ByteArrayOutputStream();
    byte[] b=new byte[8192];int n;while((n=in.read(b))!=-1)out.write(b,0,n);
    return out.toString("UTF-8");
  }
}