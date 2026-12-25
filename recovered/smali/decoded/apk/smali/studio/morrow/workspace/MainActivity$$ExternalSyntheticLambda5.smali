.class public final synthetic Lstudio/morrow/workspace/MainActivity$$ExternalSyntheticLambda5;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic f$0:Lstudio/morrow/workspace/MainActivity;

.field public final synthetic f$1:Landroid/net/Uri;

.field public final synthetic f$2:[B


# direct methods
.method public synthetic constructor <init>(Lstudio/morrow/workspace/MainActivity;Landroid/net/Uri;[B)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lstudio/morrow/workspace/MainActivity$$ExternalSyntheticLambda5;->f$0:Lstudio/morrow/workspace/MainActivity;

    iput-object p2, p0, Lstudio/morrow/workspace/MainActivity$$ExternalSyntheticLambda5;->f$1:Landroid/net/Uri;

    iput-object p3, p0, Lstudio/morrow/workspace/MainActivity$$ExternalSyntheticLambda5;->f$2:[B

    return-void
.end method


# virtual methods
.method public final run()V
    .locals 3

    .line 0
    iget-object v0, p0, Lstudio/morrow/workspace/MainActivity$$ExternalSyntheticLambda5;->f$0:Lstudio/morrow/workspace/MainActivity;

    iget-object v1, p0, Lstudio/morrow/workspace/MainActivity$$ExternalSyntheticLambda5;->f$1:Landroid/net/Uri;

    iget-object v2, p0, Lstudio/morrow/workspace/MainActivity$$ExternalSyntheticLambda5;->f$2:[B

    invoke-virtual {v0, v1, v2}, Lstudio/morrow/workspace/MainActivity;->lambda$onActivityResult$4$studio-morrow-workspace-MainActivity(Landroid/net/Uri;[B)V

    return-void
.end method
