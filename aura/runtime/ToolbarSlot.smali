.class final Ldev/pritam/prism/ToolbarSlot;
.super Ljava/lang/Object;
.source "ToolbarSlot.java"


# direct methods
.method constructor <init>()V
    .registers 1

    .line 7
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method static place(Ljava/lang/Object;Landroid/view/View;II)Z
    .registers 8

    .line 10
    const/4 v0, 0x0

    :try_start_1
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v1

    const-string v2, "toolbarActionsView"

    invoke-virtual {v1, v2}, Ljava/lang/Class;->getDeclaredField(Ljava/lang/String;)Ljava/lang/reflect/Field;

    move-result-object v1

    .line 11
    const/4 v2, 0x1

    invoke-virtual {v1, v2}, Ljava/lang/reflect/Field;->setAccessible(Z)V

    .line 12
    invoke-virtual {v1, p0}, Ljava/lang/reflect/Field;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Landroid/view/View;

    .line 13
    if-eqz p0, :cond_52

    invoke-virtual {p0}, Landroid/view/View;->getParent()Landroid/view/ViewParent;

    move-result-object v1

    instance-of v1, v1, Landroid/widget/LinearLayout;

    if-nez v1, :cond_20

    goto :goto_52

    .line 14
    :cond_20
    invoke-virtual {p0}, Landroid/view/View;->getParent()Landroid/view/ViewParent;

    move-result-object v1

    check-cast v1, Landroid/widget/LinearLayout;

    .line 15
    invoke-virtual {p1}, Landroid/view/View;->getParent()Landroid/view/ViewParent;

    move-result-object v3

    if-ne v3, v1, :cond_2d

    return v2

    .line 16
    :cond_2d
    invoke-virtual {v1, p0}, Landroid/widget/LinearLayout;->indexOfChild(Landroid/view/View;)I

    move-result p0

    .line 17
    if-gez p0, :cond_34

    return v0

    .line 18
    :cond_34
    invoke-virtual {p1}, Landroid/view/View;->getParent()Landroid/view/ViewParent;

    move-result-object v3

    instance-of v3, v3, Landroid/view/ViewGroup;

    if-eqz v3, :cond_45

    invoke-virtual {p1}, Landroid/view/View;->getParent()Landroid/view/ViewParent;

    move-result-object v3

    check-cast v3, Landroid/view/ViewGroup;

    invoke-virtual {v3, p1}, Landroid/view/ViewGroup;->removeView(Landroid/view/View;)V

    .line 19
    :cond_45
    new-instance v3, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v3, p2, p3}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 20
    const/16 p2, 0x10

    iput p2, v3, Landroid/widget/LinearLayout$LayoutParams;->gravity:I

    .line 21
    invoke-virtual {v1, p1, p0, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;ILandroid/view/ViewGroup$LayoutParams;)V
    :try_end_51
    .catch Ljava/lang/ReflectiveOperationException; {:try_start_1 .. :try_end_51} :catch_55
    .catch Ljava/lang/RuntimeException; {:try_start_1 .. :try_end_51} :catch_53

    .line 22
    return v2

    .line 13
    :cond_52
    :goto_52
    return v0

    .line 23
    :catch_53
    move-exception p0

    goto :goto_56

    :catch_55
    move-exception p0

    :goto_56
    return v0
.end method
