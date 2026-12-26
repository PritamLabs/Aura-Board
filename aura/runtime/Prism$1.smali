.class Ldev/pritam/prism/Prism$1;
.super Ljava/lang/Object;
.source "Prism.java"

# interfaces
.implements Landroid/view/ViewTreeObserver$OnPreDrawListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Ldev/pritam/prism/Prism;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Ldev/pritam/prism/Prism;


# direct methods
.method constructor <init>(Ldev/pritam/prism/Prism;)V
    .registers 2
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x8010
        }
        names = {
            null
        }
    .end annotation

    .line 43
    iput-object p1, p0, Ldev/pritam/prism/Prism$1;->this$0:Ldev/pritam/prism/Prism;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onPreDraw()Z
    .registers 4

    .line 44
    iget-object v0, p0, Ldev/pritam/prism/Prism$1;->this$0:Ldev/pritam/prism/Prism;

    # getter for: Ldev/pritam/prism/Prism;->running:Z
    invoke-static {v0}, Ldev/pritam/prism/Prism;->access$000(Ldev/pritam/prism/Prism;)Z

    move-result v0

    if-eqz v0, :cond_47

    iget-object v0, p0, Ldev/pritam/prism/Prism$1;->this$0:Ldev/pritam/prism/Prism;

    # getter for: Ldev/pritam/prism/Prism;->sleeping:Z
    invoke-static {v0}, Ldev/pritam/prism/Prism;->access$100(Ldev/pritam/prism/Prism;)Z

    move-result v0

    if-eqz v0, :cond_47

    iget-object v0, p0, Ldev/pritam/prism/Prism$1;->this$0:Ldev/pritam/prism/Prism;

    # getter for: Ldev/pritam/prism/Prism;->root:Landroid/view/View;
    invoke-static {v0}, Ldev/pritam/prism/Prism;->access$200(Ldev/pritam/prism/Prism;)Landroid/view/View;

    move-result-object v0

    invoke-virtual {v0}, Landroid/view/View;->isShown()Z

    move-result v0

    if-eqz v0, :cond_47

    iget-object v0, p0, Ldev/pritam/prism/Prism$1;->this$0:Ldev/pritam/prism/Prism;

    # getter for: Ldev/pritam/prism/Prism;->root:Landroid/view/View;
    invoke-static {v0}, Ldev/pritam/prism/Prism;->access$200(Ldev/pritam/prism/Prism;)Landroid/view/View;

    move-result-object v0

    invoke-virtual {v0}, Landroid/view/View;->getWindowVisibility()I

    move-result v0

    if-nez v0, :cond_47

    iget-object v0, p0, Ldev/pritam/prism/Prism$1;->this$0:Ldev/pritam/prism/Prism;

    const/4 v1, 0x0

    # setter for: Ldev/pritam/prism/Prism;->sleeping:Z
    invoke-static {v0, v1}, Ldev/pritam/prism/Prism;->access$102(Ldev/pritam/prism/Prism;Z)Z

    iget-object v0, p0, Ldev/pritam/prism/Prism$1;->this$0:Ldev/pritam/prism/Prism;

    # getter for: Ldev/pritam/prism/Prism;->accent:Ldev/pritam/prism/Accent;
    invoke-static {v0}, Ldev/pritam/prism/Prism;->access$300(Ldev/pritam/prism/Prism;)Ldev/pritam/prism/Accent;

    move-result-object v0

    iget-object v0, v0, Ldev/pritam/prism/Accent;->flow:Ldev/pritam/prism/Flow;

    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v1

    invoke-virtual {v0, v1, v2}, Ldev/pritam/prism/Flow;->reset(J)V

    # getter for: Ldev/pritam/prism/Prism;->UI:Landroid/os/Handler;
    invoke-static {}, Ldev/pritam/prism/Prism;->access$400()Landroid/os/Handler;

    move-result-object v0

    iget-object v1, p0, Ldev/pritam/prism/Prism$1;->this$0:Ldev/pritam/prism/Prism;

    invoke-virtual {v0, v1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    goto :goto_60

    .line 45
    :cond_47
    iget-object v0, p0, Ldev/pritam/prism/Prism$1;->this$0:Ldev/pritam/prism/Prism;

    # getter for: Ldev/pritam/prism/Prism;->running:Z
    invoke-static {v0}, Ldev/pritam/prism/Prism;->access$000(Ldev/pritam/prism/Prism;)Z

    move-result v0

    if-eqz v0, :cond_60

    iget-object v0, p0, Ldev/pritam/prism/Prism$1;->this$0:Ldev/pritam/prism/Prism;

    # getter for: Ldev/pritam/prism/Prism;->sleeping:Z
    invoke-static {v0}, Ldev/pritam/prism/Prism;->access$100(Ldev/pritam/prism/Prism;)Z

    move-result v0

    if-nez v0, :cond_60

    iget-object v0, p0, Ldev/pritam/prism/Prism$1;->this$0:Ldev/pritam/prism/Prism;

    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v1

    # invokes: Ldev/pritam/prism/Prism;->pressed(J)V
    invoke-static {v0, v1, v2}, Ldev/pritam/prism/Prism;->access$500(Ldev/pritam/prism/Prism;J)V

    .line 46
    :cond_60
    :goto_60
    const/4 v0, 0x1

    return v0
.end method
