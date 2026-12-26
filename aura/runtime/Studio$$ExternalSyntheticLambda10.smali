.class public final synthetic Ldev/pritam/prism/Studio$$ExternalSyntheticLambda10;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Landroid/widget/CompoundButton$OnCheckedChangeListener;


# instance fields
.field public final synthetic f$0:Ldev/pritam/prism/Studio;

.field public final synthetic f$1:I


# direct methods
.method public synthetic constructor <init>(Ldev/pritam/prism/Studio;I)V
    .registers 3

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Ldev/pritam/prism/Studio$$ExternalSyntheticLambda10;->f$0:Ldev/pritam/prism/Studio;

    iput p2, p0, Ldev/pritam/prism/Studio$$ExternalSyntheticLambda10;->f$1:I

    return-void
.end method


# virtual methods
.method public final onCheckedChanged(Landroid/widget/CompoundButton;Z)V
    .registers 5

    .line 0
    iget-object v0, p0, Ldev/pritam/prism/Studio$$ExternalSyntheticLambda10;->f$0:Ldev/pritam/prism/Studio;

    iget v1, p0, Ldev/pritam/prism/Studio$$ExternalSyntheticLambda10;->f$1:I

    invoke-virtual {v0, v1, p1, p2}, Ldev/pritam/prism/Studio;->lambda$check$0$dev-pritam-prism-Studio(ILandroid/widget/CompoundButton;Z)V

    return-void
.end method
