.class final Ldev/pritam/prism/Panel;
.super Ljava/lang/Object;
.source "Panel.java"


# direct methods
.method constructor <init>()V
    .registers 1

    .line 2
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method static emoji(Ljava/lang/String;)Z
    .registers 2

    .line 4
    const-string v0, "emoji"

    invoke-virtual {p0, v0}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v0

    if-nez v0, :cond_1b

    const-string v0, "emoticon"

    invoke-virtual {p0, v0}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v0

    if-nez v0, :cond_1b

    const-string v0, "pictograph"

    invoke-virtual {p0, v0}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result p0

    if-eqz p0, :cond_19

    goto :goto_1b

    :cond_19
    const/4 p0, 0x0

    goto :goto_1c

    :cond_1b
    :goto_1b
    const/4 p0, 0x1

    :goto_1c
    return p0
.end method

.method static grid(IIIZ)Z
    .registers 5

    .line 7
    const/16 v0, 0x18

    if-lt p0, v0, :cond_10

    const/4 p0, 0x4

    if-lt p1, p0, :cond_10

    if-ge p2, p0, :cond_e

    if-nez p3, :cond_10

    const/4 p0, 0x5

    if-lt p1, p0, :cond_10

    :cond_e
    const/4 p0, 0x1

    goto :goto_11

    :cond_10
    const/4 p0, 0x0

    :goto_11
    return p0
.end method
