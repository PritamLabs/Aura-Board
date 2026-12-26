.class Ldev/pritam/prism/Prism$2;
.super Ljava/lang/Object;
.source "Prism.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Ldev/pritam/prism/Prism;->start(Landroid/inputmethodservice/InputMethodService;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic val$service:Landroid/inputmethodservice/InputMethodService;


# direct methods
.method constructor <init>(Landroid/inputmethodservice/InputMethodService;)V
    .registers 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 70
    iput-object p1, p0, Ldev/pritam/prism/Prism$2;->val$service:Landroid/inputmethodservice/InputMethodService;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 5

    .line 72
    :try_start_0
    iget-object v0, p0, Ldev/pritam/prism/Prism$2;->val$service:Landroid/inputmethodservice/InputMethodService;

    invoke-virtual {v0}, Landroid/inputmethodservice/InputMethodService;->getWindow()Landroid/app/Dialog;

    move-result-object v0

    if-eqz v0, :cond_5e

    iget-object v0, p0, Ldev/pritam/prism/Prism$2;->val$service:Landroid/inputmethodservice/InputMethodService;

    invoke-virtual {v0}, Landroid/inputmethodservice/InputMethodService;->getWindow()Landroid/app/Dialog;

    move-result-object v0

    invoke-virtual {v0}, Landroid/app/Dialog;->getWindow()Landroid/view/Window;

    move-result-object v0

    if-nez v0, :cond_15

    goto :goto_5e

    .line 73
    :cond_15
    iget-object v0, p0, Ldev/pritam/prism/Prism$2;->val$service:Landroid/inputmethodservice/InputMethodService;

    invoke-virtual {v0}, Landroid/inputmethodservice/InputMethodService;->getWindow()Landroid/app/Dialog;

    move-result-object v0

    invoke-virtual {v0}, Landroid/app/Dialog;->getWindow()Landroid/view/Window;

    move-result-object v0

    invoke-virtual {v0}, Landroid/view/Window;->getDecorView()Landroid/view/View;

    move-result-object v0

    .line 74
    # getter for: Ldev/pritam/prism/Prism;->current:Ljava/lang/ref/WeakReference;
    invoke-static {}, Ldev/pritam/prism/Prism;->access$600()Ljava/lang/ref/WeakReference;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/ref/WeakReference;->get()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ldev/pritam/prism/Prism;

    .line 75
    if-eqz v1, :cond_39

    # getter for: Ldev/pritam/prism/Prism;->root:Landroid/view/View;
    invoke-static {v1}, Ldev/pritam/prism/Prism;->access$200(Ldev/pritam/prism/Prism;)Landroid/view/View;

    move-result-object v2

    if-ne v2, v0, :cond_39

    # invokes: Ldev/pritam/prism/Prism;->wake()V
    invoke-static {v1}, Ldev/pritam/prism/Prism;->access$700(Ldev/pritam/prism/Prism;)V

    return-void

    .line 76
    :cond_39
    if-eqz v1, :cond_3e

    # invokes: Ldev/pritam/prism/Prism;->dispose()V
    invoke-static {v1}, Ldev/pritam/prism/Prism;->access$800(Ldev/pritam/prism/Prism;)V

    .line 77
    :cond_3e
    new-instance v1, Ldev/pritam/prism/Prism;

    iget-object v2, p0, Ldev/pritam/prism/Prism$2;->val$service:Landroid/inputmethodservice/InputMethodService;

    const/4 v3, 0x0

    invoke-direct {v1, v2, v0, v3}, Ldev/pritam/prism/Prism;-><init>(Landroid/inputmethodservice/InputMethodService;Landroid/view/View;Ldev/pritam/prism/Prism$1;)V

    .line 78
    new-instance v2, Ljava/lang/ref/WeakReference;

    invoke-direct {v2, v1}, Ljava/lang/ref/WeakReference;-><init>(Ljava/lang/Object;)V

    # setter for: Ldev/pritam/prism/Prism;->current:Ljava/lang/ref/WeakReference;
    invoke-static {v2}, Ldev/pritam/prism/Prism;->access$602(Ljava/lang/ref/WeakReference;)Ljava/lang/ref/WeakReference;

    .line 79
    invoke-virtual {v0, v1}, Landroid/view/View;->addOnAttachStateChangeListener(Landroid/view/View$OnAttachStateChangeListener;)V

    .line 80
    invoke-virtual {v0, v1}, Landroid/view/View;->addOnLayoutChangeListener(Landroid/view/View$OnLayoutChangeListener;)V

    .line 81
    invoke-virtual {v0}, Landroid/view/View;->isAttachedToWindow()Z

    move-result v0

    if-eqz v0, :cond_60

    # invokes: Ldev/pritam/prism/Prism;->wake()V
    invoke-static {v1}, Ldev/pritam/prism/Prism;->access$700(Ldev/pritam/prism/Prism;)V
    :try_end_5d
    .catch Ljava/lang/RuntimeException; {:try_start_0 .. :try_end_5d} :catch_5f

    goto :goto_60

    .line 72
    :cond_5e
    :goto_5e
    return-void

    .line 82
    :catch_5f
    move-exception v0

    :cond_60
    :goto_60
    nop

    .line 83
    return-void
.end method
