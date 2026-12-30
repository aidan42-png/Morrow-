.class final Lstudio/morrow/workspace/MainActivity$Bridge;
.super Ljava/lang/Object;
.source "MainActivity.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lstudio/morrow/workspace/MainActivity;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x12
    name = "Bridge"
.end annotation


# instance fields
.field final synthetic this$0:Lstudio/morrow/workspace/MainActivity;
.field private lastQwen9BError:Ljava/lang/String;


# direct methods
.method private constructor <init>(Lstudio/morrow/workspace/MainActivity;)V
    .locals 0

    .line 145
    iput-object p1, p0, Lstudio/morrow/workspace/MainActivity$Bridge;->this$0:Lstudio/morrow/workspace/MainActivity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method synthetic constructor <init>(Lstudio/morrow/workspace/MainActivity;Lstudio/morrow/workspace/MainActivity$1;)V
    .locals 0

    .line 145
    invoke-direct {p0, p1}, Lstudio/morrow/workspace/MainActivity$Bridge;-><init>(Lstudio/morrow/workspace/MainActivity;)V

    return-void
.end method


# virtual methods
.method public askQwen(Ljava/lang/String;)Z
    .locals 1
    .annotation runtime Landroid/webkit/JavascriptInterface;
    .end annotation

    iget-object v0, p0, Lstudio/morrow/workspace/MainActivity$Bridge;->this$0:Lstudio/morrow/workspace/MainActivity;
    invoke-static {v0}, Lstudio/morrow/workspace/MainActivity;->access$1000(Lstudio/morrow/workspace/MainActivity;)Lstudio/morrow/workspace/Qwen9BEngine;
    move-result-object v0
    invoke-virtual {v0}, Lstudio/morrow/workspace/Qwen9BEngine;->busy()Z
    move-result v0
    if-nez v0, :qwen_busy
    iget-object v0, p0, Lstudio/morrow/workspace/MainActivity$Bridge;->this$0:Lstudio/morrow/workspace/MainActivity;
    invoke-static {v0}, Lstudio/morrow/workspace/MainActivity;->access$1000(Lstudio/morrow/workspace/MainActivity;)Lstudio/morrow/workspace/Qwen9BEngine;
    move-result-object v0
    invoke-virtual {v0}, Lstudio/morrow/workspace/Qwen9BEngine;->stop()V
    iget-object v0, p0, Lstudio/morrow/workspace/MainActivity$Bridge;->this$0:Lstudio/morrow/workspace/MainActivity;

    invoke-static {v0}, Lstudio/morrow/workspace/MainActivity;->access$600(Lstudio/morrow/workspace/MainActivity;)Lstudio/morrow/workspace/QwenEngine;

    move-result-object v0

    invoke-virtual {v0, p1}, Lstudio/morrow/workspace/QwenEngine;->ask(Ljava/lang/String;)Z

    move-result p1

    return p1

    :qwen_busy
    const/4 p1, 0x0
    return p1
.end method

.method public cloudRequest(Ljava/lang/String;Ljava/lang/String;)Z
    .locals 1
    .annotation runtime Landroid/webkit/JavascriptInterface;
    .end annotation

    .line 148
    iget-object v0, p0, Lstudio/morrow/workspace/MainActivity$Bridge;->this$0:Lstudio/morrow/workspace/MainActivity;

    invoke-static {v0}, Lstudio/morrow/workspace/MainActivity;->access$400(Lstudio/morrow/workspace/MainActivity;)Lstudio/morrow/workspace/CloudChat;

    move-result-object v0

    invoke-virtual {v0, p1, p2}, Lstudio/morrow/workspace/CloudChat;->start(Ljava/lang/String;Ljava/lang/String;)Z

    move-result p1

    return p1
.end method

.method public cloudResult()Ljava/lang/String;
    .locals 1
    .annotation runtime Landroid/webkit/JavascriptInterface;
    .end annotation

    .line 149
    iget-object v0, p0, Lstudio/morrow/workspace/MainActivity$Bridge;->this$0:Lstudio/morrow/workspace/MainActivity;

    invoke-static {v0}, Lstudio/morrow/workspace/MainActivity;->access$400(Lstudio/morrow/workspace/MainActivity;)Lstudio/morrow/workspace/CloudChat;

    move-result-object v0

    invoke-virtual {v0}, Lstudio/morrow/workspace/CloudChat;->result()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public deleteQwen()V
    .locals 1
    .annotation runtime Landroid/webkit/JavascriptInterface;
    .end annotation

    .line 152
    iget-object v0, p0, Lstudio/morrow/workspace/MainActivity$Bridge;->this$0:Lstudio/morrow/workspace/MainActivity;

    invoke-static {v0}, Lstudio/morrow/workspace/MainActivity;->access$600(Lstudio/morrow/workspace/MainActivity;)Lstudio/morrow/workspace/QwenEngine;

    move-result-object v0

    invoke-virtual {v0}, Lstudio/morrow/workspace/QwenEngine;->busy()Z

    move-result v0

    if-nez v0, :cond_0

    iget-object v0, p0, Lstudio/morrow/workspace/MainActivity$Bridge;->this$0:Lstudio/morrow/workspace/MainActivity;

    invoke-static {v0}, Lstudio/morrow/workspace/MainActivity;->access$600(Lstudio/morrow/workspace/MainActivity;)Lstudio/morrow/workspace/QwenEngine;

    move-result-object v0

    invoke-virtual {v0}, Lstudio/morrow/workspace/QwenEngine;->stop()V

    iget-object v0, p0, Lstudio/morrow/workspace/MainActivity$Bridge;->this$0:Lstudio/morrow/workspace/MainActivity;

    invoke-static {v0}, Lstudio/morrow/workspace/MainActivity;->access$500(Lstudio/morrow/workspace/MainActivity;)Lstudio/morrow/workspace/QwenFiles;

    move-result-object v0

    invoke-virtual {v0}, Lstudio/morrow/workspace/QwenFiles;->remove()V

    :cond_0
    return-void
.end method

.method public downloadQwen()V
    .locals 1
    .annotation runtime Landroid/webkit/JavascriptInterface;
    .end annotation

    .line 151
    iget-object v0, p0, Lstudio/morrow/workspace/MainActivity$Bridge;->this$0:Lstudio/morrow/workspace/MainActivity;

    invoke-static {v0}, Lstudio/morrow/workspace/MainActivity;->access$500(Lstudio/morrow/workspace/MainActivity;)Lstudio/morrow/workspace/QwenFiles;

    move-result-object v0

    invoke-virtual {v0}, Lstudio/morrow/workspace/QwenFiles;->start()V

    return-void
.end method

.method synthetic lambda$openCloud$0$studio-morrow-workspace-MainActivity$Bridge()V
    .locals 1

    .line 146
    iget-object v0, p0, Lstudio/morrow/workspace/MainActivity$Bridge;->this$0:Lstudio/morrow/workspace/MainActivity;

    invoke-static {v0}, Lstudio/morrow/workspace/MainActivity;->access$800(Lstudio/morrow/workspace/MainActivity;)V

    return-void
.end method

.method public openCloud()V
    .locals 2
    .annotation runtime Landroid/webkit/JavascriptInterface;
    .end annotation

    .line 146
    iget-object v0, p0, Lstudio/morrow/workspace/MainActivity$Bridge;->this$0:Lstudio/morrow/workspace/MainActivity;

    new-instance v1, Lstudio/morrow/workspace/MainActivity$Bridge$$ExternalSyntheticLambda0;

    invoke-direct {v1, p0}, Lstudio/morrow/workspace/MainActivity$Bridge$$ExternalSyntheticLambda0;-><init>(Lstudio/morrow/workspace/MainActivity$Bridge;)V

    invoke-virtual {v0, v1}, Lstudio/morrow/workspace/MainActivity;->runOnUiThread(Ljava/lang/Runnable;)V

    return-void
.end method

.method public qwenResult()Ljava/lang/String;
    .locals 1
    .annotation runtime Landroid/webkit/JavascriptInterface;
    .end annotation

    .line 154
    iget-object v0, p0, Lstudio/morrow/workspace/MainActivity$Bridge;->this$0:Lstudio/morrow/workspace/MainActivity;

    invoke-static {v0}, Lstudio/morrow/workspace/MainActivity;->access$600(Lstudio/morrow/workspace/MainActivity;)Lstudio/morrow/workspace/QwenEngine;

    move-result-object v0

    invoke-virtual {v0}, Lstudio/morrow/workspace/QwenEngine;->result()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public qwenStatus()Ljava/lang/String;
    .locals 1
    .annotation runtime Landroid/webkit/JavascriptInterface;
    .end annotation

    .line 150
    iget-object v0, p0, Lstudio/morrow/workspace/MainActivity$Bridge;->this$0:Lstudio/morrow/workspace/MainActivity;

    invoke-static {v0}, Lstudio/morrow/workspace/MainActivity;->access$500(Lstudio/morrow/workspace/MainActivity;)Lstudio/morrow/workspace/QwenFiles;

    move-result-object v0

    invoke-virtual {v0}, Lstudio/morrow/workspace/QwenFiles;->status()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method


.method public qwen9BStatus()Ljava/lang/String;
    .locals 1
    .annotation runtime Landroid/webkit/JavascriptInterface;
    .end annotation
    iget-object v0, p0, Lstudio/morrow/workspace/MainActivity$Bridge;->this$0:Lstudio/morrow/workspace/MainActivity;
    invoke-static {v0}, Lstudio/morrow/workspace/MainActivity;->access$900(Lstudio/morrow/workspace/MainActivity;)Lstudio/morrow/workspace/Qwen9BFiles;
    move-result-object v0
    invoke-virtual {v0}, Lstudio/morrow/workspace/Qwen9BFiles;->status()Ljava/lang/String;
    move-result-object v0
    return-object v0
.end method

.method public downloadQwen9B()V
    .locals 2
    .annotation runtime Landroid/webkit/JavascriptInterface;
    .end annotation
    iget-object v0, p0, Lstudio/morrow/workspace/MainActivity$Bridge;->this$0:Lstudio/morrow/workspace/MainActivity;
    invoke-static {v0}, Lstudio/morrow/workspace/MainActivity;->access$900(Lstudio/morrow/workspace/MainActivity;)Lstudio/morrow/workspace/Qwen9BFiles;
    move-result-object v0
    const/4 v1, 0x0
    invoke-virtual {v0, v1}, Lstudio/morrow/workspace/Qwen9BFiles;->start(Lstudio/morrow/workspace/Qwen9BFiles$Listener;)V
    return-void
.end method

.method public deleteQwen9B()Z
    .locals 1
    .annotation runtime Landroid/webkit/JavascriptInterface;
    .end annotation
    iget-object v0, p0, Lstudio/morrow/workspace/MainActivity$Bridge;->this$0:Lstudio/morrow/workspace/MainActivity;
    invoke-static {v0}, Lstudio/morrow/workspace/MainActivity;->access$1000(Lstudio/morrow/workspace/MainActivity;)Lstudio/morrow/workspace/Qwen9BEngine;
    move-result-object v0
    invoke-virtual {v0}, Lstudio/morrow/workspace/Qwen9BEngine;->busy()Z
    move-result v0
    if-nez v0, :busy
    iget-object v0, p0, Lstudio/morrow/workspace/MainActivity$Bridge;->this$0:Lstudio/morrow/workspace/MainActivity;
    invoke-static {v0}, Lstudio/morrow/workspace/MainActivity;->access$1000(Lstudio/morrow/workspace/MainActivity;)Lstudio/morrow/workspace/Qwen9BEngine;
    move-result-object v0
    invoke-virtual {v0}, Lstudio/morrow/workspace/Qwen9BEngine;->stop()V
    iget-object v0, p0, Lstudio/morrow/workspace/MainActivity$Bridge;->this$0:Lstudio/morrow/workspace/MainActivity;
    invoke-static {v0}, Lstudio/morrow/workspace/MainActivity;->access$900(Lstudio/morrow/workspace/MainActivity;)Lstudio/morrow/workspace/Qwen9BFiles;
    move-result-object v0
    invoke-virtual {v0}, Lstudio/morrow/workspace/Qwen9BFiles;->delete()V
    const/4 v0, 0x1
    return v0
    :busy
    const/4 v0, 0x0
    return v0
.end method

.method public askQwen9B(Ljava/lang/String;)Z
    .locals 2
    .annotation runtime Landroid/webkit/JavascriptInterface;
    .end annotation
    :try_start_qwen9b
    iget-object v0, p0, Lstudio/morrow/workspace/MainActivity$Bridge;->this$0:Lstudio/morrow/workspace/MainActivity;
    invoke-static {v0}, Lstudio/morrow/workspace/MainActivity;->access$600(Lstudio/morrow/workspace/MainActivity;)Lstudio/morrow/workspace/QwenEngine;
    move-result-object v0
    invoke-virtual {v0}, Lstudio/morrow/workspace/QwenEngine;->busy()Z
    move-result v0
    if-nez v0, :qwen9b_busy
    iget-object v0, p0, Lstudio/morrow/workspace/MainActivity$Bridge;->this$0:Lstudio/morrow/workspace/MainActivity;
    invoke-static {v0}, Lstudio/morrow/workspace/MainActivity;->access$600(Lstudio/morrow/workspace/MainActivity;)Lstudio/morrow/workspace/QwenEngine;
    move-result-object v0
    invoke-virtual {v0}, Lstudio/morrow/workspace/QwenEngine;->stop()V
    iget-object v0, p0, Lstudio/morrow/workspace/MainActivity$Bridge;->this$0:Lstudio/morrow/workspace/MainActivity;
    invoke-static {v0}, Lstudio/morrow/workspace/MainActivity;->access$1000(Lstudio/morrow/workspace/MainActivity;)Lstudio/morrow/workspace/Qwen9BEngine;
    move-result-object v0
    invoke-virtual {v0, p1}, Lstudio/morrow/workspace/Qwen9BEngine;->ask(Ljava/lang/String;)Z
    move-result p1
    const-string v0, ""
    iput-object v0, p0, Lstudio/morrow/workspace/MainActivity$Bridge;->lastQwen9BError:Ljava/lang/String;
    return p1
    :try_end_qwen9b
    .catch Ljava/lang/Throwable; {:try_start_qwen9b .. :try_end_qwen9b} :catch_qwen9b
    :catch_qwen9b
    move-exception v0
    invoke-virtual {v0}, Ljava/lang/Throwable;->toString()Ljava/lang/String;
    move-result-object v1
    iput-object v1, p0, Lstudio/morrow/workspace/MainActivity$Bridge;->lastQwen9BError:Ljava/lang/String;
    const/4 p1, 0x0
    return p1
    :qwen9b_busy
    const/4 p1, 0x0
    return p1
.end method

.method public qwen9BLastError()Ljava/lang/String;
    .locals 1
    .annotation runtime Landroid/webkit/JavascriptInterface;
    .end annotation
    iget-object v0, p0, Lstudio/morrow/workspace/MainActivity$Bridge;->lastQwen9BError:Ljava/lang/String;
    if-nez v0, :ready_qwen9b_error
    const-string v0, ""
    :ready_qwen9b_error
    return-object v0
.end method

.method public qwen9BResult()Ljava/lang/String;
    .locals 1
    .annotation runtime Landroid/webkit/JavascriptInterface;
    .end annotation
    iget-object v0, p0, Lstudio/morrow/workspace/MainActivity$Bridge;->this$0:Lstudio/morrow/workspace/MainActivity;
    invoke-static {v0}, Lstudio/morrow/workspace/MainActivity;->access$1000(Lstudio/morrow/workspace/MainActivity;)Lstudio/morrow/workspace/Qwen9BEngine;
    move-result-object v0
    invoke-virtual {v0}, Lstudio/morrow/workspace/Qwen9BEngine;->result()Ljava/lang/String;
    move-result-object v0
    return-object v0
.end method


.method public searchWeb(Ljava/lang/String;)Z
    .locals 1
    .annotation runtime Landroid/webkit/JavascriptInterface;
    .end annotation
    invoke-static {p1}, Lstudio/morrow/workspace/MorrowWebSearch;->search(Ljava/lang/String;)Z
    move-result v0
    return v0
.end method

.method public searchWebResult()Ljava/lang/String;
    .locals 1
    .annotation runtime Landroid/webkit/JavascriptInterface;
    .end annotation
    invoke-static {}, Lstudio/morrow/workspace/MorrowWebSearch;->result()Ljava/lang/String;
    move-result-object v0
    return-object v0
.end method

.method public saveImage(Ljava/lang/String;Ljava/lang/String;)V
    .locals 1
    .annotation runtime Landroid/webkit/JavascriptInterface;
    .end annotation

    .line 155
    iget-object v0, p0, Lstudio/morrow/workspace/MainActivity$Bridge;->this$0:Lstudio/morrow/workspace/MainActivity;

    invoke-static {v0, p1, p2}, Lstudio/morrow/workspace/MainActivity;->access$700(Lstudio/morrow/workspace/MainActivity;Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method public warmCloud()V
    .locals 1
    .annotation runtime Landroid/webkit/JavascriptInterface;
    .end annotation

    .line 147
    iget-object v0, p0, Lstudio/morrow/workspace/MainActivity$Bridge;->this$0:Lstudio/morrow/workspace/MainActivity;

    invoke-static {v0}, Lstudio/morrow/workspace/MainActivity;->access$400(Lstudio/morrow/workspace/MainActivity;)Lstudio/morrow/workspace/CloudChat;

    move-result-object v0

    invoke-virtual {v0}, Lstudio/morrow/workspace/CloudChat;->warm()V

    return-void
.end method


.method public perplexityConnect()V
    .locals 1
    .annotation runtime Landroid/webkit/JavascriptInterface;
    .end annotation
    iget-object v0, p0, Lstudio/morrow/workspace/MainActivity$Bridge;->this$0:Lstudio/morrow/workspace/MainActivity;
    invoke-static {v0}, Lstudio/morrow/workspace/PerplexityComputer;->connect(Landroid/app/Activity;)V
    return-void
.end method

.method public perplexitySearch(Ljava/lang/String;)Z
    .locals 0
    .annotation runtime Landroid/webkit/JavascriptInterface;
    .end annotation
    invoke-static {p1}, Lstudio/morrow/workspace/PerplexityComputer;->search(Ljava/lang/String;)Z
    move-result p1
    return p1
.end method

.method public perplexityResult()Ljava/lang/String;
    .locals 1
    .annotation runtime Landroid/webkit/JavascriptInterface;
    .end annotation
    invoke-static {}, Lstudio/morrow/workspace/PerplexityComputer;->result()Ljava/lang/String;
    move-result-object v0
    return-object v0
.end method

.method public perplexityStatus()Ljava/lang/String;
    .locals 1
    .annotation runtime Landroid/webkit/JavascriptInterface;
    .end annotation
    invoke-static {}, Lstudio/morrow/workspace/PerplexityComputer;->status()Ljava/lang/String;
    move-result-object v0
    return-object v0
.end method
