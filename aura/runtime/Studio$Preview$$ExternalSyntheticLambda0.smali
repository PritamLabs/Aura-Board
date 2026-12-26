.class public final synthetic Ldev/pritam/prism/Studio$Preview$$ExternalSyntheticLambda0;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Landroid/view/View$OnTouchListener;


# instance fields
.field public final synthetic f$0:Ldev/pritam/prism/Studio$Preview;


# direct methods
.method public synthetic constructor <init>(Ldev/pritam/prism/Studio$Preview;)V
    .registers 2

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Ldev/pritam/prism/Studio$Preview$$ExternalSyntheticLambda0;->f$0:Ldev/pritam/prism/Studio$Preview;

    return-void
.end method


# virtual methods
.method public final onTouch(Landroid/view/View;Landroid/view/MotionEvent;)Z
    .registers 4

    .line 0
    iget-object v0, p0, Ldev/pritam/prism/Studio$Preview$$ExternalSyntheticLambda0;->f$0:Ldev/pritam/prism/Studio$Preview;

    invoke-virtual {v0, p1, p2}, Ldev/pritam/prism/Studio$Preview;->lambda$new$0$dev-pritam-prism-Studio$Preview(Landroid/view/View;Landroid/view/MotionEvent;)Z

    move-result p1

    return p1
.end method
