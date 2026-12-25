.class Lstudio/morrow/workspace/MainActivity$2;
.super Landroid/webkit/WebChromeClient;
.source "MainActivity.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lstudio/morrow/workspace/MainActivity;->onCreate(Landroid/os/Bundle;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lstudio/morrow/workspace/MainActivity;


# direct methods
.method constructor <init>(Lstudio/morrow/workspace/MainActivity;)V
    .locals 0

    .line 83
    iput-object p1, p0, Lstudio/morrow/workspace/MainActivity$2;->this$0:Lstudio/morrow/workspace/MainActivity;

    invoke-direct {p0}, Landroid/webkit/WebChromeClient;-><init>()V

    return-void
.end method


# virtual methods
.method public onShowFileChooser(Landroid/webkit/WebView;Landroid/webkit/ValueCallback;Landroid/webkit/WebChromeClient$FileChooserParams;)Z
    .locals 6
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/webkit/WebView;",
            "Landroid/webkit/ValueCallback<",
            "[",
            "Landroid/net/Uri;",
            ">;",
            "Landroid/webkit/WebChromeClient$FileChooserParams;",
            ")Z"
        }
    .end annotation

    .line 85
    iget-object p1, p0, Lstudio/morrow/workspace/MainActivity$2;->this$0:Lstudio/morrow/workspace/MainActivity;

    invoke-static {p1}, Lstudio/morrow/workspace/MainActivity;->access$300(Lstudio/morrow/workspace/MainActivity;)Landroid/webkit/ValueCallback;

    move-result-object p1

    const/4 v0, 0x0

    if-eqz p1, :cond_0

    iget-object p1, p0, Lstudio/morrow/workspace/MainActivity$2;->this$0:Lstudio/morrow/workspace/MainActivity;

    invoke-static {p1}, Lstudio/morrow/workspace/MainActivity;->access$300(Lstudio/morrow/workspace/MainActivity;)Landroid/webkit/ValueCallback;

    move-result-object p1

    invoke-interface {p1, v0}, Landroid/webkit/ValueCallback;->onReceiveValue(Ljava/lang/Object;)V

    .line 86
    :cond_0
    iget-object p1, p0, Lstudio/morrow/workspace/MainActivity$2;->this$0:Lstudio/morrow/workspace/MainActivity;

    invoke-static {p1, p2}, Lstudio/morrow/workspace/MainActivity;->access$302(Lstudio/morrow/workspace/MainActivity;Landroid/webkit/ValueCallback;)Landroid/webkit/ValueCallback;

    .line 87
    new-instance p1, Landroid/content/Intent;

    const-string p2, "android.intent.action.OPEN_DOCUMENT"

    invoke-direct {p1, p2}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    .line 88
    const-string p2, "android.intent.category.OPENABLE"

    invoke-virtual {p1, p2}, Landroid/content/Intent;->addCategory(Ljava/lang/String;)Landroid/content/Intent;

    .line 89
    nop

    .line 90
    invoke-virtual {p3}, Landroid/webkit/WebChromeClient$FileChooserParams;->getAcceptTypes()[Ljava/lang/String;

    move-result-object p2

    array-length p3, p2

    const/4 v1, 0x0

    move v2, v1

    :goto_0
    const/4 v3, 0x1

    if-ge v1, p3, :cond_2

    aget-object v4, p2, v1

    if-eqz v4, :cond_1

    const-string v5, "image/"

    invoke-virtual {v4, v5}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v4

    if-eqz v4, :cond_1

    move v2, v3

    :cond_1
    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    .line 91
    :cond_2
    if-eqz v2, :cond_3

    const-string p2, "image/*"

    goto :goto_1

    :cond_3
    const-string p2, "*/*"

    :goto_1
    invoke-virtual {p1, p2}, Landroid/content/Intent;->setType(Ljava/lang/String;)Landroid/content/Intent;

    .line 92
    :try_start_0
    iget-object p2, p0, Lstudio/morrow/workspace/MainActivity$2;->this$0:Lstudio/morrow/workspace/MainActivity;

    const/16 p3, 0x14

    invoke-virtual {p2, p1, p3}, Lstudio/morrow/workspace/MainActivity;->startActivityForResult(Landroid/content/Intent;I)V
    :try_end_0
    .catch Landroid/content/ActivityNotFoundException; {:try_start_0 .. :try_end_0} :catch_0

    .line 93
    goto :goto_2

    :catch_0
    move-exception p1

    iget-object p1, p0, Lstudio/morrow/workspace/MainActivity$2;->this$0:Lstudio/morrow/workspace/MainActivity;

    invoke-static {p1}, Lstudio/morrow/workspace/MainActivity;->access$300(Lstudio/morrow/workspace/MainActivity;)Landroid/webkit/ValueCallback;

    move-result-object p1

    invoke-interface {p1, v0}, Landroid/webkit/ValueCallback;->onReceiveValue(Ljava/lang/Object;)V

    iget-object p1, p0, Lstudio/morrow/workspace/MainActivity$2;->this$0:Lstudio/morrow/workspace/MainActivity;

    invoke-static {p1, v0}, Lstudio/morrow/workspace/MainActivity;->access$302(Lstudio/morrow/workspace/MainActivity;Landroid/webkit/ValueCallback;)Landroid/webkit/ValueCallback;

    iget-object p1, p0, Lstudio/morrow/workspace/MainActivity$2;->this$0:Lstudio/morrow/workspace/MainActivity;

    const-string p2, "No file picker is available."

    invoke-static {p1, p2}, Lstudio/morrow/workspace/MainActivity;->access$100(Lstudio/morrow/workspace/MainActivity;Ljava/lang/String;)V

    .line 94
    :goto_2
    return v3
.end method
