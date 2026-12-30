.class public final Lstudio/morrow/workspace/MainActivity;
.super Landroid/app/Activity;
.source "MainActivity.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lstudio/morrow/workspace/MainActivity$Bridge;
    }
.end annotation


# static fields
.field private static final HOST:Ljava/lang/String; = "appassets.androidplatform.net"

.field private static final INDEX:Ljava/lang/String; = "https://appassets.androidplatform.net/index.html"

.field private static final PICK:I = 0x14

.field private static final SAVE:I = 0x15


# instance fields
.field private chooser:Landroid/webkit/WebChromeClient;

.field private cloud:Lstudio/morrow/workspace/CloudPane;

.field private cloudChat:Lstudio/morrow/workspace/CloudChat;

.field private pending:[B

.field private picker:Landroid/webkit/ValueCallback;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Landroid/webkit/ValueCallback<",
            "[",
            "Landroid/net/Uri;",
            ">;"
        }
    .end annotation
.end field

.field private qwenEngine:Lstudio/morrow/workspace/QwenEngine;

.field private qwenFiles:Lstudio/morrow/workspace/QwenFiles;
.field private qwen9BFiles:Lstudio/morrow/workspace/Qwen9BFiles;

.field private qwen9BEngine:Lstudio/morrow/workspace/Qwen9BEngine;

.field private root:Landroid/widget/FrameLayout;

.field private web:Landroid/webkit/WebView;


# direct methods
.method public static synthetic $r8$lambda$8MI6OUQBcPR0emeuBEtRveGR_zw(Lstudio/morrow/workspace/MainActivity;)V
    .locals 0

    invoke-direct {p0}, Lstudio/morrow/workspace/MainActivity;->showLocal()V

    return-void
.end method

.method public constructor <init>()V
    .locals 0

    .line 26
    invoke-direct {p0}, Landroid/app/Activity;-><init>()V

    return-void
.end method

.method static synthetic access$100(Lstudio/morrow/workspace/MainActivity;Ljava/lang/String;)V
    .locals 0

    .line 26
    invoke-direct {p0, p1}, Lstudio/morrow/workspace/MainActivity;->toast(Ljava/lang/String;)V

    return-void
.end method

.method static synthetic access$200(Ljava/lang/String;)Ljava/lang/String;
    .locals 0

    .line 26
    invoke-static {p0}, Lstudio/morrow/workspace/MainActivity;->mime(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method static synthetic access$300(Lstudio/morrow/workspace/MainActivity;)Landroid/webkit/ValueCallback;
    .locals 0

    .line 26
    iget-object p0, p0, Lstudio/morrow/workspace/MainActivity;->picker:Landroid/webkit/ValueCallback;

    return-object p0
.end method

.method static synthetic access$302(Lstudio/morrow/workspace/MainActivity;Landroid/webkit/ValueCallback;)Landroid/webkit/ValueCallback;
    .locals 0

    .line 26
    iput-object p1, p0, Lstudio/morrow/workspace/MainActivity;->picker:Landroid/webkit/ValueCallback;

    return-object p1
.end method

.method static synthetic access$400(Lstudio/morrow/workspace/MainActivity;)Lstudio/morrow/workspace/CloudChat;
    .locals 0

    .line 26
    iget-object p0, p0, Lstudio/morrow/workspace/MainActivity;->cloudChat:Lstudio/morrow/workspace/CloudChat;

    return-object p0
.end method

.method static synthetic access$500(Lstudio/morrow/workspace/MainActivity;)Lstudio/morrow/workspace/QwenFiles;
    .locals 0

    .line 26
    iget-object p0, p0, Lstudio/morrow/workspace/MainActivity;->qwenFiles:Lstudio/morrow/workspace/QwenFiles;

    return-object p0
.end method

.method static synthetic access$600(Lstudio/morrow/workspace/MainActivity;)Lstudio/morrow/workspace/QwenEngine;
    .locals 0

    .line 26
    iget-object p0, p0, Lstudio/morrow/workspace/MainActivity;->qwenEngine:Lstudio/morrow/workspace/QwenEngine;

    return-object p0
.end method

.method static synthetic access$900(Lstudio/morrow/workspace/MainActivity;)Lstudio/morrow/workspace/Qwen9BFiles;
    .locals 0
    iget-object p0, p0, Lstudio/morrow/workspace/MainActivity;->qwen9BFiles:Lstudio/morrow/workspace/Qwen9BFiles;
    return-object p0
.end method

.method static synthetic access$1000(Lstudio/morrow/workspace/MainActivity;)Lstudio/morrow/workspace/Qwen9BEngine;
    .locals 0
    iget-object p0, p0, Lstudio/morrow/workspace/MainActivity;->qwen9BEngine:Lstudio/morrow/workspace/Qwen9BEngine;
    return-object p0
.end method

.method static synthetic access$700(Lstudio/morrow/workspace/MainActivity;Ljava/lang/String;Ljava/lang/String;)V
    .locals 0

    .line 26
    invoke-direct {p0, p1, p2}, Lstudio/morrow/workspace/MainActivity;->saveGeneratedImage(Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method static synthetic access$800(Lstudio/morrow/workspace/MainActivity;)V
    .locals 0

    .line 26
    invoke-direct {p0}, Lstudio/morrow/workspace/MainActivity;->showCloud()V

    return-void
.end method

.method private static mime(Ljava/lang/String;)Ljava/lang/String;
    .locals 1

    .line 133
    const-string v0, ".html"

    invoke-virtual {p0, v0}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_0

    const-string p0, "text/html"

    return-object p0

    .line 134
    :cond_0
    const-string v0, ".js"

    invoke-virtual {p0, v0}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_1

    const-string p0, "application/javascript"

    return-object p0

    .line 135
    :cond_1
    const-string v0, ".css"

    invoke-virtual {p0, v0}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_2

    const-string p0, "text/css"

    return-object p0

    .line 136
    :cond_2
    const-string v0, ".woff2"

    invoke-virtual {p0, v0}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_3

    const-string p0, "font/woff2"

    return-object p0

    .line 137
    :cond_3
    const-string v0, ".wasm"

    invoke-virtual {p0, v0}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_4

    const-string p0, "application/wasm"

    return-object p0

    .line 138
    :cond_4
    const-string v0, ".gguf"

    invoke-virtual {p0, v0}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_5

    const-string p0, "application/octet-stream"

    return-object p0

    .line 139
    :cond_5
    const-string v0, ".webmanifest"

    invoke-virtual {p0, v0}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_6

    const-string p0, "application/manifest+json"

    return-object p0

    .line 140
    :cond_6
    const-string v0, ".svg"

    invoke-virtual {p0, v0}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_7

    const-string p0, "image/svg+xml"

    return-object p0

    .line 141
    :cond_7
    const-string v0, ".png"

    invoke-virtual {p0, v0}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result p0

    if-eqz p0, :cond_8

    const-string p0, "image/png"

    return-object p0

    .line 142
    :cond_8
    const-string p0, "text/plain"

    return-object p0
.end method

.method private saveGeneratedImage(Ljava/lang/String;Ljava/lang/String;)V
    .locals 4

    .line 159
    if-eqz p1, :cond_3

    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result v0

    const v1, 0x2160ec0

    if-gt v0, v1, :cond_3

    if-eqz p2, :cond_3

    const-string v0, "morrow-(image|edit)\\.(png|webp|jpg)"

    invoke-virtual {p2, v0}, Ljava/lang/String;->matches(Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_0

    goto :goto_0

    .line 160
    :cond_0
    const/16 v0, 0x2c

    invoke-virtual {p1, v0}, Ljava/lang/String;->indexOf(I)I

    move-result v0

    if-gez v0, :cond_1

    return-void

    .line 161
    :cond_1
    const/4 v1, 0x0

    invoke-virtual {p1, v1, v0}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v2

    .line 162
    const-string v3, "data:image/(png|webp|jpeg);base64"

    invoke-virtual {v2, v3}, Ljava/lang/String;->matches(Ljava/lang/String;)Z

    move-result v3

    if-nez v3, :cond_2

    return-void

    .line 164
    :cond_2
    add-int/lit8 v0, v0, 0x1

    :try_start_0
    invoke-virtual {p1, v0}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object p1

    invoke-static {p1, v1}, Landroid/util/Base64;->decode(Ljava/lang/String;I)[B

    move-result-object p1
    :try_end_0
    .catch Ljava/lang/IllegalArgumentException; {:try_start_0 .. :try_end_0} :catch_0

    .line 165
    nop

    .line 166
    new-instance v0, Lstudio/morrow/workspace/MainActivity$$ExternalSyntheticLambda2;

    invoke-direct {v0, p0, p1, v2, p2}, Lstudio/morrow/workspace/MainActivity$$ExternalSyntheticLambda2;-><init>(Lstudio/morrow/workspace/MainActivity;[BLjava/lang/String;Ljava/lang/String;)V

    invoke-virtual {p0, v0}, Lstudio/morrow/workspace/MainActivity;->runOnUiThread(Ljava/lang/Runnable;)V

    .line 176
    return-void

    .line 165
    :catch_0
    move-exception p1

    return-void

    .line 159
    :cond_3
    :goto_0
    return-void
.end method

.method private showCloud()V
    .locals 2

    .line 116
    invoke-virtual {p0}, Lstudio/morrow/workspace/MainActivity;->cloudPane()Lstudio/morrow/workspace/CloudPane;

    .line 117
    iget-object v0, p0, Lstudio/morrow/workspace/MainActivity;->web:Landroid/webkit/WebView;

    const/16 v1, 0x8

    invoke-virtual {v0, v1}, Landroid/webkit/WebView;->setVisibility(I)V

    .line 118
    iget-object v0, p0, Lstudio/morrow/workspace/MainActivity;->qwenEngine:Lstudio/morrow/workspace/QwenEngine;

    invoke-virtual {v0}, Lstudio/morrow/workspace/QwenEngine;->busy()Z

    move-result v0

    if-nez v0, :cond_0

    iget-object v0, p0, Lstudio/morrow/workspace/MainActivity;->qwenEngine:Lstudio/morrow/workspace/QwenEngine;

    invoke-virtual {v0}, Lstudio/morrow/workspace/QwenEngine;->stop()V

    .line 119
    :cond_0
    iget-object v0, p0, Lstudio/morrow/workspace/MainActivity;->cloud:Lstudio/morrow/workspace/CloudPane;

    invoke-virtual {v0}, Lstudio/morrow/workspace/CloudPane;->showWorkspace()V

    .line 120
    return-void
.end method

.method private showLocal()V
    .locals 2

    .line 123
    iget-object v0, p0, Lstudio/morrow/workspace/MainActivity;->cloud:Lstudio/morrow/workspace/CloudPane;

    if-eqz v0, :cond_0

    iget-object v0, p0, Lstudio/morrow/workspace/MainActivity;->cloud:Lstudio/morrow/workspace/CloudPane;

    invoke-virtual {v0}, Lstudio/morrow/workspace/CloudPane;->hideWorkspace()V

    .line 124
    :cond_0
    iget-object v0, p0, Lstudio/morrow/workspace/MainActivity;->web:Landroid/webkit/WebView;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/webkit/WebView;->setVisibility(I)V

    .line 125
    return-void
.end method

.method private toast(Ljava/lang/String;)V
    .locals 1

    .line 191
    const/4 v0, 0x0

    invoke-static {p0, p1, v0}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object p1

    invoke-virtual {p1}, Landroid/widget/Toast;->show()V

    return-void
.end method


# virtual methods
.method cloudPane()Lstudio/morrow/workspace/CloudPane;
    .locals 4

    .line 105
    iget-object v0, p0, Lstudio/morrow/workspace/MainActivity;->cloud:Lstudio/morrow/workspace/CloudPane;

    if-nez v0, :cond_0

    .line 106
    new-instance v0, Lstudio/morrow/workspace/CloudPane;

    new-instance v1, Lstudio/morrow/workspace/MainActivity$$ExternalSyntheticLambda3;

    invoke-direct {v1, p0}, Lstudio/morrow/workspace/MainActivity$$ExternalSyntheticLambda3;-><init>(Lstudio/morrow/workspace/MainActivity;)V

    iget-object v2, p0, Lstudio/morrow/workspace/MainActivity;->chooser:Landroid/webkit/WebChromeClient;

    invoke-direct {v0, p0, v1, v2}, Lstudio/morrow/workspace/CloudPane;-><init>(Landroid/app/Activity;Ljava/lang/Runnable;Landroid/webkit/WebChromeClient;)V

    iput-object v0, p0, Lstudio/morrow/workspace/MainActivity;->cloud:Lstudio/morrow/workspace/CloudPane;

    .line 107
    iget-object v0, p0, Lstudio/morrow/workspace/MainActivity;->cloud:Lstudio/morrow/workspace/CloudPane;

    iget-object v0, v0, Lstudio/morrow/workspace/CloudPane;->browser:Landroid/webkit/WebView;

    new-instance v1, Lstudio/morrow/workspace/MainActivity$$ExternalSyntheticLambda4;

    invoke-direct {v1, p0}, Lstudio/morrow/workspace/MainActivity$$ExternalSyntheticLambda4;-><init>(Lstudio/morrow/workspace/MainActivity;)V

    invoke-virtual {v0, v1}, Landroid/webkit/WebView;->setDownloadListener(Landroid/webkit/DownloadListener;)V

    .line 110
    iget-object v0, p0, Lstudio/morrow/workspace/MainActivity;->root:Landroid/widget/FrameLayout;

    iget-object v1, p0, Lstudio/morrow/workspace/MainActivity;->cloud:Lstudio/morrow/workspace/CloudPane;

    new-instance v2, Landroid/widget/FrameLayout$LayoutParams;

    const/4 v3, -0x1

    invoke-direct {v2, v3, v3}, Landroid/widget/FrameLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v0, v1, v2}, Landroid/widget/FrameLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 111
    iget-object v0, p0, Lstudio/morrow/workspace/MainActivity;->cloud:Lstudio/morrow/workspace/CloudPane;

    const/16 v1, 0x8

    invoke-virtual {v0, v1}, Lstudio/morrow/workspace/CloudPane;->setVisibility(I)V

    .line 113
    :cond_0
    iget-object v0, p0, Lstudio/morrow/workspace/MainActivity;->cloud:Lstudio/morrow/workspace/CloudPane;

    return-object v0
.end method

.method synthetic lambda$cloudPane$0$studio-morrow-workspace-MainActivity(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;J)V
    .locals 0

    .line 108
    if-eqz p1, :cond_0

    const-string p2, "data:image/"

    invoke-virtual {p1, p2}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result p2

    if-eqz p2, :cond_0

    const-string p2, "morrow-image.png"

    invoke-direct {p0, p1, p2}, Lstudio/morrow/workspace/MainActivity;->saveGeneratedImage(Ljava/lang/String;Ljava/lang/String;)V

    .line 109
    :cond_0
    return-void
.end method

.method synthetic lambda$onActivityResult$2$studio-morrow-workspace-MainActivity()V
    .locals 1

    .line 185
    const-string v0, "Image saved."

    invoke-direct {p0, v0}, Lstudio/morrow/workspace/MainActivity;->toast(Ljava/lang/String;)V

    return-void
.end method

.method synthetic lambda$onActivityResult$3$studio-morrow-workspace-MainActivity()V
    .locals 1

    .line 186
    const-string v0, "Could not save this image."

    invoke-direct {p0, v0}, Lstudio/morrow/workspace/MainActivity;->toast(Ljava/lang/String;)V

    return-void
.end method

.method synthetic lambda$onActivityResult$4$studio-morrow-workspace-MainActivity(Landroid/net/Uri;[B)V
    .locals 2

    .line 185
    :try_start_0
    invoke-virtual {p0}, Lstudio/morrow/workspace/MainActivity;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v0

    const-string v1, "w"

    invoke-virtual {v0, p1, v1}, Landroid/content/ContentResolver;->openOutputStream(Landroid/net/Uri;Ljava/lang/String;)Ljava/io/OutputStream;

    move-result-object p1
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_1
    .catch Ljava/lang/SecurityException; {:try_start_0 .. :try_end_0} :catch_0

    if-eqz p1, :cond_1

    :try_start_1
    invoke-virtual {p1, p2}, Ljava/io/OutputStream;->write([B)V

    new-instance p2, Lstudio/morrow/workspace/MainActivity$$ExternalSyntheticLambda0;

    invoke-direct {p2, p0}, Lstudio/morrow/workspace/MainActivity$$ExternalSyntheticLambda0;-><init>(Lstudio/morrow/workspace/MainActivity;)V

    invoke-virtual {p0, p2}, Lstudio/morrow/workspace/MainActivity;->runOnUiThread(Ljava/lang/Runnable;)V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    if-eqz p1, :cond_0

    :try_start_2
    invoke-virtual {p1}, Ljava/io/OutputStream;->close()V
    :try_end_2
    .catch Ljava/io/IOException; {:try_start_2 .. :try_end_2} :catch_1
    .catch Ljava/lang/SecurityException; {:try_start_2 .. :try_end_2} :catch_0

    .line 186
    :cond_0
    goto :goto_3

    .line 185
    :catchall_0
    move-exception p2

    goto :goto_0

    :cond_1
    :try_start_3
    new-instance p2, Ljava/io/IOException;

    invoke-direct {p2}, Ljava/io/IOException;-><init>()V

    throw p2
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_0

    :goto_0
    if-eqz p1, :cond_2

    :try_start_4
    invoke-virtual {p1}, Ljava/io/OutputStream;->close()V
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_1

    goto :goto_1

    :catchall_1
    move-exception p1

    :try_start_5
    invoke-virtual {p2, p1}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :cond_2
    :goto_1
    throw p2
    :try_end_5
    .catch Ljava/io/IOException; {:try_start_5 .. :try_end_5} :catch_1
    .catch Ljava/lang/SecurityException; {:try_start_5 .. :try_end_5} :catch_0

    .line 186
    :catch_0
    move-exception p1

    goto :goto_2

    :catch_1
    move-exception p1

    :goto_2
    new-instance p1, Lstudio/morrow/workspace/MainActivity$$ExternalSyntheticLambda1;

    invoke-direct {p1, p0}, Lstudio/morrow/workspace/MainActivity$$ExternalSyntheticLambda1;-><init>(Lstudio/morrow/workspace/MainActivity;)V

    invoke-virtual {p0, p1}, Lstudio/morrow/workspace/MainActivity;->runOnUiThread(Ljava/lang/Runnable;)V

    .line 187
    :goto_3
    return-void
.end method

.method synthetic lambda$saveGeneratedImage$1$studio-morrow-workspace-MainActivity([BLjava/lang/String;Ljava/lang/String;)V
    .locals 2

    .line 167
    iget-object v0, p0, Lstudio/morrow/workspace/MainActivity;->pending:[B

    if-eqz v0, :cond_0

    return-void

    .line 168
    :cond_0
    iput-object p1, p0, Lstudio/morrow/workspace/MainActivity;->pending:[B

    .line 169
    new-instance p1, Landroid/content/Intent;

    const-string v0, "android.intent.action.CREATE_DOCUMENT"

    invoke-direct {p1, v0}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    .line 170
    const-string v0, "android.intent.category.OPENABLE"

    invoke-virtual {p1, v0}, Landroid/content/Intent;->addCategory(Ljava/lang/String;)Landroid/content/Intent;

    .line 171
    const/16 v0, 0x3b

    invoke-virtual {p2, v0}, Ljava/lang/String;->indexOf(I)I

    move-result v0

    const/4 v1, 0x5

    invoke-virtual {p2, v1, v0}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object p2

    invoke-virtual {p1, p2}, Landroid/content/Intent;->setType(Ljava/lang/String;)Landroid/content/Intent;

    .line 172
    const-string p2, "android.intent.extra.TITLE"

    invoke-virtual {p1, p2, p3}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    .line 173
    const/16 p2, 0x15

    :try_start_0
    invoke-virtual {p0, p1, p2}, Lstudio/morrow/workspace/MainActivity;->startActivityForResult(Landroid/content/Intent;I)V
    :try_end_0
    .catch Landroid/content/ActivityNotFoundException; {:try_start_0 .. :try_end_0} :catch_0

    .line 174
    goto :goto_0

    :catch_0
    move-exception p1

    const/4 p1, 0x0

    iput-object p1, p0, Lstudio/morrow/workspace/MainActivity;->pending:[B

    const-string p1, "No file saver is available."

    invoke-direct {p0, p1}, Lstudio/morrow/workspace/MainActivity;->toast(Ljava/lang/String;)V

    .line 175
    :goto_0
    return-void
.end method

.method protected onActivityResult(IILandroid/content/Intent;)V
    .locals 3

    .line 179
    invoke-super {p0, p1, p2, p3}, Landroid/app/Activity;->onActivityResult(IILandroid/content/Intent;)V

    .line 180
    const/4 v0, -0x1

    const/4 v1, 0x0

    if-ne p2, v0, :cond_0

    if-eqz p3, :cond_0

    invoke-virtual {p3}, Landroid/content/Intent;->getData()Landroid/net/Uri;

    move-result-object p2

    goto :goto_0

    :cond_0
    move-object p2, v1

    .line 181
    :goto_0
    const/16 p3, 0x14

    if-ne p1, p3, :cond_2

    iget-object p3, p0, Lstudio/morrow/workspace/MainActivity;->picker:Landroid/webkit/ValueCallback;

    if-eqz p3, :cond_2

    iget-object p3, p0, Lstudio/morrow/workspace/MainActivity;->picker:Landroid/webkit/ValueCallback;

    if-nez p2, :cond_1

    move-object v0, v1

    goto :goto_1

    :cond_1
    const/4 v0, 0x1

    new-array v0, v0, [Landroid/net/Uri;

    const/4 v2, 0x0

    aput-object p2, v0, v2

    :goto_1
    invoke-interface {p3, v0}, Landroid/webkit/ValueCallback;->onReceiveValue(Ljava/lang/Object;)V

    iput-object v1, p0, Lstudio/morrow/workspace/MainActivity;->picker:Landroid/webkit/ValueCallback;

    .line 182
    :cond_2
    const/16 p3, 0x15

    if-ne p1, p3, :cond_3

    iget-object p1, p0, Lstudio/morrow/workspace/MainActivity;->pending:[B

    if-eqz p1, :cond_3

    .line 183
    iget-object p1, p0, Lstudio/morrow/workspace/MainActivity;->pending:[B

    iput-object v1, p0, Lstudio/morrow/workspace/MainActivity;->pending:[B

    .line 184
    if-eqz p2, :cond_3

    new-instance p3, Ljava/lang/Thread;

    new-instance v0, Lstudio/morrow/workspace/MainActivity$$ExternalSyntheticLambda5;

    invoke-direct {v0, p0, p2, p1}, Lstudio/morrow/workspace/MainActivity$$ExternalSyntheticLambda5;-><init>(Lstudio/morrow/workspace/MainActivity;Landroid/net/Uri;[B)V

    invoke-direct {p3, v0}, Ljava/lang/Thread;-><init>(Ljava/lang/Runnable;)V

    .line 187
    invoke-virtual {p3}, Ljava/lang/Thread;->start()V

    .line 189
    :cond_3
    return-void
.end method

.method public onBackPressed()V
    .locals 1

    .line 128
    iget-object v0, p0, Lstudio/morrow/workspace/MainActivity;->cloud:Lstudio/morrow/workspace/CloudPane;

    if-eqz v0, :cond_0

    iget-object v0, p0, Lstudio/morrow/workspace/MainActivity;->cloud:Lstudio/morrow/workspace/CloudPane;

    invoke-virtual {v0}, Lstudio/morrow/workspace/CloudPane;->getVisibility()I

    move-result v0

    if-nez v0, :cond_0

    invoke-direct {p0}, Lstudio/morrow/workspace/MainActivity;->showLocal()V

    return-void

    .line 129
    :cond_0
    invoke-super {p0}, Landroid/app/Activity;->onBackPressed()V

    .line 130
    return-void
.end method

.method public onCreate(Landroid/os/Bundle;)V
    .locals 4

    .line 41
    invoke-super {p0, p1}, Landroid/app/Activity;->onCreate(Landroid/os/Bundle;)V

    .line 42
    invoke-virtual {p0}, Lstudio/morrow/workspace/MainActivity;->getWindow()Landroid/view/Window;

    move-result-object p1

    const/16 v0, 0x11

    const/16 v1, 0x14

    const/16 v2, 0x12

    invoke-static {v0, v1, v2}, Landroid/graphics/Color;->rgb(III)I

    move-result v3

    invoke-virtual {p1, v3}, Landroid/view/Window;->setStatusBarColor(I)V

    .line 43
    invoke-virtual {p0}, Lstudio/morrow/workspace/MainActivity;->getWindow()Landroid/view/Window;

    move-result-object p1

    invoke-static {v0, v1, v2}, Landroid/graphics/Color;->rgb(III)I

    move-result v0

    invoke-virtual {p1, v0}, Landroid/view/Window;->setNavigationBarColor(I)V

    .line 44
    new-instance p1, Lstudio/morrow/workspace/QwenFiles;

    invoke-direct {p1, p0}, Lstudio/morrow/workspace/QwenFiles;-><init>(Landroid/content/Context;)V

    iput-object p1, p0, Lstudio/morrow/workspace/MainActivity;->qwenFiles:Lstudio/morrow/workspace/QwenFiles;

    .line 45
    new-instance p1, Lstudio/morrow/workspace/QwenEngine;

    iget-object v0, p0, Lstudio/morrow/workspace/MainActivity;->qwenFiles:Lstudio/morrow/workspace/QwenFiles;

    invoke-direct {p1, p0, v0}, Lstudio/morrow/workspace/QwenEngine;-><init>(Landroid/content/Context;Lstudio/morrow/workspace/QwenFiles;)V

    iput-object p1, p0, Lstudio/morrow/workspace/MainActivity;->qwenEngine:Lstudio/morrow/workspace/QwenEngine;

    new-instance p1, Lstudio/morrow/workspace/Qwen9BFiles;
    invoke-direct {p1, p0}, Lstudio/morrow/workspace/Qwen9BFiles;-><init>(Landroid/content/Context;)V
    iput-object p1, p0, Lstudio/morrow/workspace/MainActivity;->qwen9BFiles:Lstudio/morrow/workspace/Qwen9BFiles;

    new-instance p1, Lstudio/morrow/workspace/Qwen9BEngine;
    iget-object v0, p0, Lstudio/morrow/workspace/MainActivity;->qwen9BFiles:Lstudio/morrow/workspace/Qwen9BFiles;
    invoke-direct {p1, p0, v0}, Lstudio/morrow/workspace/Qwen9BEngine;-><init>(Landroid/content/Context;Lstudio/morrow/workspace/Qwen9BFiles;)V
    iput-object p1, p0, Lstudio/morrow/workspace/MainActivity;->qwen9BEngine:Lstudio/morrow/workspace/Qwen9BEngine;

    .line 46
    new-instance p1, Lstudio/morrow/workspace/CloudChat;

    invoke-direct {p1, p0}, Lstudio/morrow/workspace/CloudChat;-><init>(Lstudio/morrow/workspace/MainActivity;)V

    iput-object p1, p0, Lstudio/morrow/workspace/MainActivity;->cloudChat:Lstudio/morrow/workspace/CloudChat;

    .line 47
    new-instance p1, Landroid/webkit/WebView;

    invoke-direct {p1, p0}, Landroid/webkit/WebView;-><init>(Landroid/content/Context;)V

    iput-object p1, p0, Lstudio/morrow/workspace/MainActivity;->web:Landroid/webkit/WebView;

    .line 48
    iget-object p1, p0, Lstudio/morrow/workspace/MainActivity;->web:Landroid/webkit/WebView;

    const/16 v0, 0x1a

    const/16 v1, 0x18

    const/16 v2, 0x17

    invoke-static {v2, v0, v1}, Landroid/graphics/Color;->rgb(III)I

    move-result v0

    invoke-virtual {p1, v0}, Landroid/webkit/WebView;->setBackgroundColor(I)V

    .line 49
    iget-object p1, p0, Lstudio/morrow/workspace/MainActivity;->web:Landroid/webkit/WebView;

    invoke-virtual {p1}, Landroid/webkit/WebView;->getSettings()Landroid/webkit/WebSettings;

    move-result-object p1

    const/4 v0, 0x1

    invoke-virtual {p1, v0}, Landroid/webkit/WebSettings;->setJavaScriptEnabled(Z)V

    .line 50
    iget-object p1, p0, Lstudio/morrow/workspace/MainActivity;->web:Landroid/webkit/WebView;

    invoke-virtual {p1}, Landroid/webkit/WebView;->getSettings()Landroid/webkit/WebSettings;

    move-result-object p1

    invoke-virtual {p1, v0}, Landroid/webkit/WebSettings;->setDomStorageEnabled(Z)V

    .line 51
    iget-object p1, p0, Lstudio/morrow/workspace/MainActivity;->web:Landroid/webkit/WebView;

    invoke-virtual {p1}, Landroid/webkit/WebView;->getSettings()Landroid/webkit/WebSettings;

    move-result-object p1

    const/4 v1, 0x0

    invoke-virtual {p1, v1}, Landroid/webkit/WebSettings;->setAllowFileAccess(Z)V

    .line 52
    iget-object p1, p0, Lstudio/morrow/workspace/MainActivity;->web:Landroid/webkit/WebView;

    invoke-virtual {p1}, Landroid/webkit/WebView;->getSettings()Landroid/webkit/WebSettings;

    move-result-object p1

    invoke-virtual {p1, v0}, Landroid/webkit/WebSettings;->setAllowContentAccess(Z)V

    .line 53
    iget-object p1, p0, Lstudio/morrow/workspace/MainActivity;->web:Landroid/webkit/WebView;

    invoke-virtual {p1}, Landroid/webkit/WebView;->getSettings()Landroid/webkit/WebSettings;

    move-result-object p1

    invoke-virtual {p1, v1}, Landroid/webkit/WebSettings;->setSupportMultipleWindows(Z)V

    .line 54
    iget-object p1, p0, Lstudio/morrow/workspace/MainActivity;->web:Landroid/webkit/WebView;

    invoke-virtual {p1}, Landroid/webkit/WebView;->getSettings()Landroid/webkit/WebSettings;

    move-result-object p1

    invoke-virtual {p1, v0}, Landroid/webkit/WebSettings;->setMixedContentMode(I)V

    .line 55
    iget-object p1, p0, Lstudio/morrow/workspace/MainActivity;->web:Landroid/webkit/WebView;

    new-instance v0, Lstudio/morrow/workspace/MainActivity$Bridge;

    const/4 v1, 0x0

    invoke-direct {v0, p0, v1}, Lstudio/morrow/workspace/MainActivity$Bridge;-><init>(Lstudio/morrow/workspace/MainActivity;Lstudio/morrow/workspace/MainActivity$1;)V

    const-string v1, "MorrowAndroid"

    invoke-virtual {p1, v0, v1}, Landroid/webkit/WebView;->addJavascriptInterface(Ljava/lang/Object;Ljava/lang/String;)V

    .line 56
    iget-object p1, p0, Lstudio/morrow/workspace/MainActivity;->web:Landroid/webkit/WebView;

    new-instance v0, Lstudio/morrow/workspace/MainActivity$1;

    invoke-direct {v0, p0}, Lstudio/morrow/workspace/MainActivity$1;-><init>(Lstudio/morrow/workspace/MainActivity;)V

    invoke-virtual {p1, v0}, Landroid/webkit/WebView;->setWebViewClient(Landroid/webkit/WebViewClient;)V

    .line 83
    new-instance p1, Lstudio/morrow/workspace/MainActivity$2;

    invoke-direct {p1, p0}, Lstudio/morrow/workspace/MainActivity$2;-><init>(Lstudio/morrow/workspace/MainActivity;)V

    iput-object p1, p0, Lstudio/morrow/workspace/MainActivity;->chooser:Landroid/webkit/WebChromeClient;

    .line 97
    iget-object p1, p0, Lstudio/morrow/workspace/MainActivity;->web:Landroid/webkit/WebView;

    iget-object v0, p0, Lstudio/morrow/workspace/MainActivity;->chooser:Landroid/webkit/WebChromeClient;

    invoke-virtual {p1, v0}, Landroid/webkit/WebView;->setWebChromeClient(Landroid/webkit/WebChromeClient;)V

    .line 98
    new-instance p1, Landroid/widget/FrameLayout;

    invoke-direct {p1, p0}, Landroid/widget/FrameLayout;-><init>(Landroid/content/Context;)V

    iput-object p1, p0, Lstudio/morrow/workspace/MainActivity;->root:Landroid/widget/FrameLayout;

    .line 99
    iget-object p1, p0, Lstudio/morrow/workspace/MainActivity;->root:Landroid/widget/FrameLayout;

    iget-object v0, p0, Lstudio/morrow/workspace/MainActivity;->web:Landroid/webkit/WebView;

    new-instance v1, Landroid/widget/FrameLayout$LayoutParams;

    const/4 v2, -0x1

    invoke-direct {v1, v2, v2}, Landroid/widget/FrameLayout$LayoutParams;-><init>(II)V

    invoke-virtual {p1, v0, v1}, Landroid/widget/FrameLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 100
    iget-object p1, p0, Lstudio/morrow/workspace/MainActivity;->root:Landroid/widget/FrameLayout;

    invoke-virtual {p0, p1}, Lstudio/morrow/workspace/MainActivity;->setContentView(Landroid/view/View;)V

    .line 101
    iget-object p1, p0, Lstudio/morrow/workspace/MainActivity;->web:Landroid/webkit/WebView;

    const-string v0, "https://appassets.androidplatform.net/index.html"

    invoke-virtual {p1, v0}, Landroid/webkit/WebView;->loadUrl(Ljava/lang/String;)V

    .line 102
    return-void
.end method

.method protected onDestroy()V
    .locals 2

    .line 193
    iget-object v0, p0, Lstudio/morrow/workspace/MainActivity;->picker:Landroid/webkit/ValueCallback;

    if-eqz v0, :cond_0

    iget-object v0, p0, Lstudio/morrow/workspace/MainActivity;->picker:Landroid/webkit/ValueCallback;

    const/4 v1, 0x0

    invoke-interface {v0, v1}, Landroid/webkit/ValueCallback;->onReceiveValue(Ljava/lang/Object;)V

    iput-object v1, p0, Lstudio/morrow/workspace/MainActivity;->picker:Landroid/webkit/ValueCallback;

    .line 194
    :cond_0
    iget-object v0, p0, Lstudio/morrow/workspace/MainActivity;->cloudChat:Lstudio/morrow/workspace/CloudChat;

    if-eqz v0, :cond_1

    iget-object v0, p0, Lstudio/morrow/workspace/MainActivity;->cloudChat:Lstudio/morrow/workspace/CloudChat;

    invoke-virtual {v0}, Lstudio/morrow/workspace/CloudChat;->close()V

    .line 195
    :cond_1
    iget-object v0, p0, Lstudio/morrow/workspace/MainActivity;->qwenEngine:Lstudio/morrow/workspace/QwenEngine;

    if-eqz v0, :cond_2a

    iget-object v0, p0, Lstudio/morrow/workspace/MainActivity;->qwenEngine:Lstudio/morrow/workspace/QwenEngine;

    invoke-virtual {v0}, Lstudio/morrow/workspace/QwenEngine;->close()V

    .line 195
    :cond_2a
    iget-object v0, p0, Lstudio/morrow/workspace/MainActivity;->qwen9BEngine:Lstudio/morrow/workspace/Qwen9BEngine;
    if-eqz v0, :cond_2b
    invoke-virtual {v0}, Lstudio/morrow/workspace/Qwen9BEngine;->close()V
    .line 196
    :cond_2b
    :cond_2
    iget-object v0, p0, Lstudio/morrow/workspace/MainActivity;->cloud:Lstudio/morrow/workspace/CloudPane;

    if-eqz v0, :cond_3

    iget-object v0, p0, Lstudio/morrow/workspace/MainActivity;->cloud:Lstudio/morrow/workspace/CloudPane;

    invoke-virtual {v0}, Lstudio/morrow/workspace/CloudPane;->destroy()V

    .line 197
    :cond_3
    iget-object v0, p0, Lstudio/morrow/workspace/MainActivity;->web:Landroid/webkit/WebView;

    if-eqz v0, :cond_4

    iget-object v0, p0, Lstudio/morrow/workspace/MainActivity;->web:Landroid/webkit/WebView;

    const-string v1, "MorrowAndroid"

    invoke-virtual {v0, v1}, Landroid/webkit/WebView;->removeJavascriptInterface(Ljava/lang/String;)V

    iget-object v0, p0, Lstudio/morrow/workspace/MainActivity;->web:Landroid/webkit/WebView;

    invoke-virtual {v0}, Landroid/webkit/WebView;->destroy()V

    .line 198
    :cond_4
    invoke-super {p0}, Landroid/app/Activity;->onDestroy()V

    .line 199
    return-void
.end method
