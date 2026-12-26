.class final Ldev/pritam/prism/Prism$Key;
.super Ljava/lang/Object;
.source "Prism.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Ldev/pritam/prism/Prism;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1a
    name = "Key"
.end annotation


# instance fields
.field down:Z

.field rect:Landroid/graphics/RectF;

.field role:I

.field v:Landroid/view/View;


# direct methods
.method constructor <init>(Landroid/view/View;Landroid/graphics/RectF;)V
    .registers 3

    .line 67
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Ldev/pritam/prism/Prism$Key;->v:Landroid/view/View;

    iput-object p2, p0, Ldev/pritam/prism/Prism$Key;->rect:Landroid/graphics/RectF;

    return-void
.end method
