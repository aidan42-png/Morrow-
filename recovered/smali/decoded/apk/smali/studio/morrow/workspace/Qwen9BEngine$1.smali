.class final Lstudio/morrow/workspace/Qwen9BEngine$1;
.super Ljava/lang/Object;
.implements Ljava/lang/Runnable;

.field final synthetic this$0:Lstudio/morrow/workspace/Qwen9BEngine;
.field final synthetic val$payload:Ljava/lang/String;

.method constructor <init>(Lstudio/morrow/workspace/Qwen9BEngine;Ljava/lang/String;)V
    .locals 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V
    iput-object p1, p0, Lstudio/morrow/workspace/Qwen9BEngine$1;->this$0:Lstudio/morrow/workspace/Qwen9BEngine;
    iput-object p2, p0, Lstudio/morrow/workspace/Qwen9BEngine$1;->val$payload:Ljava/lang/String;
    return-void
.end method

.method public final run()V
    .locals 2
    iget-object v0, p0, Lstudio/morrow/workspace/Qwen9BEngine$1;->this$0:Lstudio/morrow/workspace/Qwen9BEngine;
    iget-object v1, p0, Lstudio/morrow/workspace/Qwen9BEngine$1;->val$payload:Ljava/lang/String;
    invoke-virtual {v0, v1}, Lstudio/morrow/workspace/Qwen9BEngine;->lambda$ask$0$studio-morrow-workspace-Qwen9BEngine(Ljava/lang/String;)V
    return-void
.end method
