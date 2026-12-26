.class final Ldev/pritam/prism/TestTap;
.super Ljava/lang/Object;
.implements Landroid/view/View$OnClickListener;
.method constructor <init>()V
 .locals 0
 invoke-direct {p0}, Ljava/lang/Object;-><init>()V
 return-void
.end method
.method static add(Landroid/widget/LinearLayout;)V
 .locals 2
 invoke-virtual {p0}, Landroid/view/View;->getContext()Landroid/content/Context;
 move-result-object v0
 new-instance v1, Landroid/widget/Button;
 invoke-direct {v1,v0}, Landroid/widget/Button;-><init>(Landroid/content/Context;)V
 const-string v0, "Test haptics"
 invoke-virtual {v1,v0}, Landroid/widget/Button;->setText(Ljava/lang/CharSequence;)V
 new-instance v0, Ldev/pritam/prism/TestTap;
 invoke-direct {v0}, Ldev/pritam/prism/TestTap;-><init>()V
 invoke-virtual {v1,v0}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V
 invoke-virtual {p0,v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V
 return-void
.end method
.method public onClick(Landroid/view/View;)V
 .locals 2
 const/4 v0, 0x3
 const/4 v1, 0x1
 invoke-virtual {p1,v0,v1}, Landroid/view/View;->performHapticFeedback(II)Z
 move-result v0
 if-nez v0, :done
 invoke-virtual {p1}, Landroid/view/View;->getContext()Landroid/content/Context;
 move-result-object v0
 const-string v1, "Check system touch vibration"
 const/4 p1, 0x0
 invoke-static {v0,v1,p1}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;
 move-result-object v0
 invoke-virtual {v0}, Landroid/widget/Toast;->show()V
 :done
 return-void
.end method
