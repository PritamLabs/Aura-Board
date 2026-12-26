.class public final synthetic Ldev/pritam/prism/Studio$$ExternalSyntheticLambda1;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic f$0:Ldev/pritam/prism/Studio;

.field public final synthetic f$1:I

.field public final synthetic f$2:I

.field public final synthetic f$3:Landroid/app/AlertDialog;

.field public final synthetic f$4:[I

.field public final synthetic f$5:Landroid/content/Context;


# direct methods
.method public synthetic constructor <init>(Ldev/pritam/prism/Studio;IILandroid/app/AlertDialog;[ILandroid/content/Context;)V
    .registers 7

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Ldev/pritam/prism/Studio$$ExternalSyntheticLambda1;->f$0:Ldev/pritam/prism/Studio;

    iput p2, p0, Ldev/pritam/prism/Studio$$ExternalSyntheticLambda1;->f$1:I

    iput p3, p0, Ldev/pritam/prism/Studio$$ExternalSyntheticLambda1;->f$2:I

    iput-object p4, p0, Ldev/pritam/prism/Studio$$ExternalSyntheticLambda1;->f$3:Landroid/app/AlertDialog;

    iput-object p5, p0, Ldev/pritam/prism/Studio$$ExternalSyntheticLambda1;->f$4:[I

    iput-object p6, p0, Ldev/pritam/prism/Studio$$ExternalSyntheticLambda1;->f$5:Landroid/content/Context;

    return-void
.end method


# virtual methods
.method public final run()V
    .registers 7

    .line 0
    iget-object v0, p0, Ldev/pritam/prism/Studio$$ExternalSyntheticLambda1;->f$0:Ldev/pritam/prism/Studio;

    iget v1, p0, Ldev/pritam/prism/Studio$$ExternalSyntheticLambda1;->f$1:I

    iget v2, p0, Ldev/pritam/prism/Studio$$ExternalSyntheticLambda1;->f$2:I

    iget-object v3, p0, Ldev/pritam/prism/Studio$$ExternalSyntheticLambda1;->f$3:Landroid/app/AlertDialog;

    iget-object v4, p0, Ldev/pritam/prism/Studio$$ExternalSyntheticLambda1;->f$4:[I

    iget-object v5, p0, Ldev/pritam/prism/Studio$$ExternalSyntheticLambda1;->f$5:Landroid/content/Context;

    invoke-virtual/range {v0 .. v5}, Ldev/pritam/prism/Studio;->lambda$selectTheme$3$dev-pritam-prism-Studio(IILandroid/app/AlertDialog;[ILandroid/content/Context;)V

    return-void
.end method
