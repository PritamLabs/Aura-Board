.class public final synthetic Ldev/pritam/prism/Studio$$ExternalSyntheticLambda0;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic f$0:Ldev/pritam/prism/Studio;

.field public final synthetic f$1:Landroid/content/Context;

.field public final synthetic f$2:I

.field public final synthetic f$3:[I

.field public final synthetic f$4:Landroid/app/AlertDialog;

.field public final synthetic f$5:[I


# direct methods
.method public synthetic constructor <init>(Ldev/pritam/prism/Studio;Landroid/content/Context;I[ILandroid/app/AlertDialog;[I)V
    .registers 7

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Ldev/pritam/prism/Studio$$ExternalSyntheticLambda0;->f$0:Ldev/pritam/prism/Studio;

    iput-object p2, p0, Ldev/pritam/prism/Studio$$ExternalSyntheticLambda0;->f$1:Landroid/content/Context;

    iput p3, p0, Ldev/pritam/prism/Studio$$ExternalSyntheticLambda0;->f$2:I

    iput-object p4, p0, Ldev/pritam/prism/Studio$$ExternalSyntheticLambda0;->f$3:[I

    iput-object p5, p0, Ldev/pritam/prism/Studio$$ExternalSyntheticLambda0;->f$4:Landroid/app/AlertDialog;

    iput-object p6, p0, Ldev/pritam/prism/Studio$$ExternalSyntheticLambda0;->f$5:[I

    return-void
.end method


# virtual methods
.method public final run()V
    .registers 7

    .line 0
    iget-object v0, p0, Ldev/pritam/prism/Studio$$ExternalSyntheticLambda0;->f$0:Ldev/pritam/prism/Studio;

    iget-object v1, p0, Ldev/pritam/prism/Studio$$ExternalSyntheticLambda0;->f$1:Landroid/content/Context;

    iget v2, p0, Ldev/pritam/prism/Studio$$ExternalSyntheticLambda0;->f$2:I

    iget-object v3, p0, Ldev/pritam/prism/Studio$$ExternalSyntheticLambda0;->f$3:[I

    iget-object v4, p0, Ldev/pritam/prism/Studio$$ExternalSyntheticLambda0;->f$4:Landroid/app/AlertDialog;

    iget-object v5, p0, Ldev/pritam/prism/Studio$$ExternalSyntheticLambda0;->f$5:[I

    invoke-virtual/range {v0 .. v5}, Ldev/pritam/prism/Studio;->lambda$selectTheme$4$dev-pritam-prism-Studio(Landroid/content/Context;I[ILandroid/app/AlertDialog;[I)V

    return-void
.end method
