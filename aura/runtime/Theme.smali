.class final Ldev/pritam/prism/Theme;
.super Ljava/lang/Object;
.source "Theme.java"


# direct methods
.method constructor <init>()V
    .registers 1

    .line 4
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method static activate(Landroid/content/Context;I)Ljava/io/File;
    .registers 11
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 6
    const-string v0, ".zip"

    invoke-virtual {p0}, Landroid/content/Context;->getCacheDir()Ljava/io/File;

    move-result-object v1

    const-string v2, "prem_skin_"

    invoke-static {v2, v0, v1}, Ljava/io/File;->createTempFile(Ljava/lang/String;Ljava/lang/String;Ljava/io/File;)Ljava/io/File;

    move-result-object v0

    .line 8
    :try_start_c
    new-instance v1, Ljava/io/FileOutputStream;

    invoke-direct {v1, v0}, Ljava/io/FileOutputStream;-><init>(Ljava/io/File;)V
    :try_end_11
    .catchall {:try_start_c .. :try_end_11} :catchall_99

    :try_start_11
    invoke-static {}, Ljava/util/Base64;->getDecoder()Ljava/util/Base64$Decoder;

    move-result-object v2

    sget-object v3, Ldev/pritam/prism/Archives;->ZIP:[Ljava/lang/String;

    aget-object p1, v3, p1

    invoke-virtual {v2, p1}, Ljava/util/Base64$Decoder;->decode(Ljava/lang/String;)[B

    move-result-object p1

    invoke-virtual {v1, p1}, Ljava/io/FileOutputStream;->write([B)V
    :try_end_20
    .catchall {:try_start_11 .. :try_end_20} :catchall_8f

    :try_start_20
    invoke-virtual {v1}, Ljava/io/FileOutputStream;->close()V

    .line 9
    const-string p1, "dev.jason.gboardpatches.extension.customtheme.GboardCustomThemeInstaller"

    invoke-static {p1}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object p1

    .line 10
    const-string v1, "install"

    const/4 v2, 0x3

    new-array v3, v2, [Ljava/lang/Class;

    const-class v4, Landroid/content/Context;

    const/4 v5, 0x0

    aput-object v4, v3, v5

    const-class v4, Ljava/io/File;

    const/4 v6, 0x1

    aput-object v4, v3, v6

    sget-object v4, Ljava/lang/Boolean;->TYPE:Ljava/lang/Class;

    const/4 v7, 0x2

    aput-object v4, v3, v7

    invoke-virtual {p1, v1, v3}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object p1

    new-array v1, v2, [Ljava/lang/Object;

    aput-object p0, v1, v5

    aput-object v0, v1, v6

    invoke-static {v6}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v2

    aput-object v2, v1, v7

    const/4 v2, 0x0

    invoke-virtual {p1, v2, v1}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/io/File;

    .line 11
    if-eqz p1, :cond_89

    invoke-virtual {p1}, Ljava/io/File;->isFile()Z

    move-result v1
    :try_end_5a
    .catchall {:try_start_20 .. :try_end_5a} :catchall_99

    if-eqz v1, :cond_89

    .line 13
    :try_start_5c
    const-string v1, "dev.jason.gboardpatches.extension.frostedglass.GboardFrostedGlassSettings"

    invoke-static {v1}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v1

    .line 14
    const-string v3, "writeEnabled"

    new-array v4, v7, [Ljava/lang/Class;

    const-class v8, Landroid/content/Context;

    aput-object v8, v4, v5

    sget-object v8, Ljava/lang/Boolean;->TYPE:Ljava/lang/Class;

    aput-object v8, v4, v6

    invoke-virtual {v1, v3, v4}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v1

    new-array v3, v7, [Ljava/lang/Object;

    aput-object p0, v3, v5

    invoke-static {v5}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object p0

    aput-object p0, v3, v6

    invoke-virtual {v1, v2, v3}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_7f
    .catch Ljava/lang/Exception; {:try_start_5c .. :try_end_7f} :catch_82
    .catch Ljava/lang/LinkageError; {:try_start_5c .. :try_end_7f} :catch_80
    .catchall {:try_start_5c .. :try_end_7f} :catchall_99

    goto :goto_83

    .line 15
    :catch_80
    move-exception p0

    goto :goto_83

    :catch_82
    move-exception p0

    :goto_83
    nop

    .line 16
    nop

    .line 17
    invoke-virtual {v0}, Ljava/io/File;->delete()Z

    .line 16
    return-object p1

    .line 11
    :cond_89
    :try_start_89
    new-instance p0, Ljava/io/IOException;

    invoke-direct {p0}, Ljava/io/IOException;-><init>()V

    throw p0
    :try_end_8f
    .catchall {:try_start_89 .. :try_end_8f} :catchall_99

    .line 8
    :catchall_8f
    move-exception p0

    :try_start_90
    invoke-virtual {v1}, Ljava/io/FileOutputStream;->close()V
    :try_end_93
    .catchall {:try_start_90 .. :try_end_93} :catchall_94

    goto :goto_98

    :catchall_94
    move-exception p1

    :try_start_95
    invoke-virtual {p0, p1}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :goto_98
    throw p0
    :try_end_99
    .catchall {:try_start_95 .. :try_end_99} :catchall_99

    .line 17
    :catchall_99
    move-exception p0

    invoke-virtual {v0}, Ljava/io/File;->delete()Z

    throw p0
.end method
