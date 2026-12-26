.class public final synthetic Ldev/pritam/prism/Studio$$ExternalSyntheticLambda4;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Landroid/view/View$OnClickListener;


# instance fields
.field public final synthetic f$0:Ldev/pritam/prism/Studio;

.field public final synthetic f$1:Landroid/widget/LinearLayout;

.field public final synthetic f$2:[Landroid/widget/LinearLayout;

.field public final synthetic f$3:[Landroid/widget/TextView;

.field public final synthetic f$4:I

.field public final synthetic f$5:Landroid/widget/ScrollView;


# direct methods
.method public synthetic constructor <init>(Ldev/pritam/prism/Studio;Landroid/widget/LinearLayout;[Landroid/widget/LinearLayout;[Landroid/widget/TextView;ILandroid/widget/ScrollView;)V
    .registers 7

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Ldev/pritam/prism/Studio$$ExternalSyntheticLambda4;->f$0:Ldev/pritam/prism/Studio;

    iput-object p2, p0, Ldev/pritam/prism/Studio$$ExternalSyntheticLambda4;->f$1:Landroid/widget/LinearLayout;

    iput-object p3, p0, Ldev/pritam/prism/Studio$$ExternalSyntheticLambda4;->f$2:[Landroid/widget/LinearLayout;

    iput-object p4, p0, Ldev/pritam/prism/Studio$$ExternalSyntheticLambda4;->f$3:[Landroid/widget/TextView;

    iput p5, p0, Ldev/pritam/prism/Studio$$ExternalSyntheticLambda4;->f$4:I

    iput-object p6, p0, Ldev/pritam/prism/Studio$$ExternalSyntheticLambda4;->f$5:Landroid/widget/ScrollView;

    return-void
.end method


# virtual methods
.method public final onClick(Landroid/view/View;)V
    .registers 9

    .line 0
    iget-object v0, p0, Ldev/pritam/prism/Studio$$ExternalSyntheticLambda4;->f$0:Ldev/pritam/prism/Studio;

    iget-object v1, p0, Ldev/pritam/prism/Studio$$ExternalSyntheticLambda4;->f$1:Landroid/widget/LinearLayout;

    iget-object v2, p0, Ldev/pritam/prism/Studio$$ExternalSyntheticLambda4;->f$2:[Landroid/widget/LinearLayout;

    iget-object v3, p0, Ldev/pritam/prism/Studio$$ExternalSyntheticLambda4;->f$3:[Landroid/widget/TextView;

    iget v4, p0, Ldev/pritam/prism/Studio$$ExternalSyntheticLambda4;->f$4:I

    iget-object v5, p0, Ldev/pritam/prism/Studio$$ExternalSyntheticLambda4;->f$5:Landroid/widget/ScrollView;

    move-object v6, p1

    invoke-virtual/range {v0 .. v6}, Ldev/pritam/prism/Studio;->lambda$open$7$dev-pritam-prism-Studio(Landroid/widget/LinearLayout;[Landroid/widget/LinearLayout;[Landroid/widget/TextView;ILandroid/widget/ScrollView;Landroid/view/View;)V

    return-void
.end method
