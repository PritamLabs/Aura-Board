.class final Ldev/pritam/prism/Archives;
.super Ljava/lang/Object;
.source "Archives.java"


# static fields
.field static final ZIP:[Ljava/lang/String;


# direct methods
.method static constructor <clinit>()V
    .registers 5

    .line 1
    const-string v0, "@skin3@"

    const-string v1, "@skin4@"

    const-string v2, "@skin0@"

    const-string v3, "@skin1@"

    const-string v4, "@skin2@"

    filled-new-array {v2, v3, v4, v0, v1}, [Ljava/lang/String;

    move-result-object v0

    sput-object v0, Ldev/pritam/prism/Archives;->ZIP:[Ljava/lang/String;

    return-void
.end method

.method constructor <init>()V
    .registers 1

    .line 1
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method
