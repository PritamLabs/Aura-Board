.class Ldev/pritam/prism/Studio$4;
.super Ljava/lang/Object;
.source "Studio.java"

# interfaces
.implements Landroid/widget/SeekBar$OnSeekBarChangeListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Ldev/pritam/prism/Studio;->slider(I)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Ldev/pritam/prism/Studio;

.field final synthetic val$i:I


# direct methods
.method constructor <init>(Ldev/pritam/prism/Studio;I)V
    .registers 3
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x8010,
            0x1010
        }
        names = {
            null,
            null
        }
    .end annotation

    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 74
    iput-object p1, p0, Ldev/pritam/prism/Studio$4;->this$0:Ldev/pritam/prism/Studio;

    iput p2, p0, Ldev/pritam/prism/Studio$4;->val$i:I

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onProgressChanged(Landroid/widget/SeekBar;IZ)V
    .registers 7

    .line 76
    iget-object p1, p0, Ldev/pritam/prism/Studio$4;->this$0:Ldev/pritam/prism/Studio;

    iget-object p1, p1, Ldev/pritam/prism/Studio;->a:[I

    iget v0, p0, Ldev/pritam/prism/Studio$4;->val$i:I

    aput p2, p1, v0

    iget-object p1, p0, Ldev/pritam/prism/Studio$4;->this$0:Ldev/pritam/prism/Studio;

    iget-object p1, p1, Ldev/pritam/prism/Studio;->values:[Landroid/widget/TextView;

    iget v0, p0, Ldev/pritam/prism/Studio$4;->val$i:I

    aget-object p1, p1, v0

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v1, p0, Ldev/pritam/prism/Studio$4;->this$0:Ldev/pritam/prism/Studio;

    iget-object v1, v1, Ldev/pritam/prism/Studio;->labels:[Ljava/lang/String;

    iget v2, p0, Ldev/pritam/prism/Studio$4;->val$i:I

    aget-object v1, v1, v2

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, "   "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p2

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-virtual {p1, p2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 77
    iget p1, p0, Ldev/pritam/prism/Studio$4;->val$i:I

    const/16 p2, 0xa

    if-lt p1, p2, :cond_4b

    if-eqz p3, :cond_4b

    iget-object p1, p0, Ldev/pritam/prism/Studio$4;->this$0:Ldev/pritam/prism/Studio;

    iget-object p1, p1, Ldev/pritam/prism/Studio;->a:[I

    const/4 p2, 0x1

    const/4 p3, 0x7

    aput p3, p1, p2

    iget-object p1, p0, Ldev/pritam/prism/Studio$4;->this$0:Ldev/pritam/prism/Studio;

    iget-object p1, p1, Ldev/pritam/prism/Studio;->choices:[Landroid/widget/Spinner;

    aget-object p1, p1, p2

    invoke-virtual {p1, p3}, Landroid/widget/Spinner;->setSelection(I)V

    .line 78
    :cond_4b
    return-void
.end method

.method public onStartTrackingTouch(Landroid/widget/SeekBar;)V
    .registers 2

    .line 79
    return-void
.end method

.method public onStopTrackingTouch(Landroid/widget/SeekBar;)V
    .registers 2

    .line 79
    return-void
.end method
