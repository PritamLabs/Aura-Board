.class public final Ldev/pritam/prism/Studio;
.super Ljava/lang/Object;
.source "Studio.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Ldev/pritam/prism/Studio$Preview;,
        Ldev/pritam/prism/Studio$Sample;
    }
.end annotation


# static fields
.field static final TAG:Ljava/lang/String; = "dev.pritam.prism.studio"

.field static final busy:Ljava/util/concurrent/atomic/AtomicBoolean;


# instance fields
.field final a:[I

.field final badges:[Landroid/widget/TextView;

.field final bars:[Landroid/widget/SeekBar;

.field breathing:Z

.field final cards:[Landroid/widget/LinearLayout;

.field final choices:[Landroid/widget/Spinner;

.field haptics:Z

.field final host:Landroid/app/Activity;

.field final labels:[Ljava/lang/String;

.field final page:Landroid/widget/LinearLayout;

.field final pref:Landroid/content/SharedPreferences;

.field final preview:Ldev/pritam/prism/Studio$Preview;

.field selected:I

.field sweep:Z

.field final toggles:[Landroid/widget/CheckBox;

.field final values:[Landroid/widget/TextView;


# direct methods
.method static constructor <clinit>()V
    .registers 1

    .line 97
    new-instance v0, Ljava/util/concurrent/atomic/AtomicBoolean;

    invoke-direct {v0}, Ljava/util/concurrent/atomic/AtomicBoolean;-><init>()V

    sput-object v0, Ldev/pritam/prism/Studio;->busy:Ljava/util/concurrent/atomic/AtomicBoolean;

    return-void
.end method

.method constructor <init>(Landroid/app/Activity;)V
    .registers 19

    .line 57
    move-object/from16 v0, p0

    move-object/from16 v1, p1

    invoke-direct/range {p0 .. p0}, Ljava/lang/Object;-><init>()V

    .line 49
    const/4 v2, 0x5

    new-array v3, v2, [Landroid/widget/LinearLayout;

    iput-object v3, v0, Ldev/pritam/prism/Studio;->cards:[Landroid/widget/LinearLayout;

    .line 50
    new-array v2, v2, [Landroid/widget/TextView;

    iput-object v2, v0, Ldev/pritam/prism/Studio;->badges:[Landroid/widget/TextView;

    .line 51
    const/4 v2, -0x1

    iput v2, v0, Ldev/pritam/prism/Studio;->selected:I

    .line 54
    const/16 v3, 0xd

    new-array v4, v3, [Landroid/widget/TextView;

    iput-object v4, v0, Ldev/pritam/prism/Studio;->values:[Landroid/widget/TextView;

    new-array v4, v3, [Landroid/widget/SeekBar;

    iput-object v4, v0, Ldev/pritam/prism/Studio;->bars:[Landroid/widget/SeekBar;

    .line 55
    new-array v4, v3, [Landroid/widget/Spinner;

    iput-object v4, v0, Ldev/pritam/prism/Studio;->choices:[Landroid/widget/Spinner;

    new-array v3, v3, [Landroid/widget/CheckBox;

    iput-object v3, v0, Ldev/pritam/prism/Studio;->toggles:[Landroid/widget/CheckBox;

    .line 56
    const-string v15, "Green"

    const-string v16, "Blue"

    const-string v4, "Effect"

    const-string v5, "Palette"

    const-string v6, "Speed"

    const-string v7, "Brightness"

    const-string v8, "Glow"

    const-string v9, "Light thickness"

    const-string v10, "Light width"

    const-string v11, "Lighting"

    const-string v12, "Reverse direction"

    const-string v13, "Touch ripple"

    const-string v14, "Red"

    filled-new-array/range {v4 .. v16}, [Ljava/lang/String;

    move-result-object v3

    iput-object v3, v0, Ldev/pritam/prism/Studio;->labels:[Ljava/lang/String;

    .line 57
    iput-object v1, v0, Ldev/pritam/prism/Studio;->host:Landroid/app/Activity;

    invoke-static/range {p1 .. p1}, Ldev/pritam/prism/Studio;->prefs(Landroid/content/Context;)Landroid/content/SharedPreferences;

    move-result-object v3

    iput-object v3, v0, Ldev/pritam/prism/Studio;->pref:Landroid/content/SharedPreferences;

    invoke-static/range {p1 .. p1}, Ldev/pritam/prism/Studio;->read(Landroid/content/Context;)[I

    move-result-object v3

    iput-object v3, v0, Ldev/pritam/prism/Studio;->a:[I

    invoke-virtual/range {p0 .. p0}, Ldev/pritam/prism/Studio;->column()Landroid/widget/LinearLayout;

    move-result-object v3

    iput-object v3, v0, Ldev/pritam/prism/Studio;->page:Landroid/widget/LinearLayout;

    new-instance v3, Ldev/pritam/prism/Studio$Preview;

    invoke-direct {v3, v0, v1}, Ldev/pritam/prism/Studio$Preview;-><init>(Ldev/pritam/prism/Studio;Landroid/content/Context;)V

    iput-object v3, v0, Ldev/pritam/prism/Studio;->preview:Ldev/pritam/prism/Studio$Preview;

    iget-object v1, v0, Ldev/pritam/prism/Studio;->preview:Ldev/pritam/prism/Studio$Preview;

    iget-object v1, v1, Ldev/pritam/prism/Studio$Preview;->accent:Ldev/pritam/prism/Accent;

    iget-object v3, v0, Ldev/pritam/prism/Studio;->pref:Landroid/content/SharedPreferences;

    invoke-virtual {v1, v3}, Ldev/pritam/prism/Accent;->setup(Landroid/content/SharedPreferences;)V

    .line 58
    iget-object v1, v0, Ldev/pritam/prism/Studio;->pref:Landroid/content/SharedPreferences;

    const-string v3, "prem_skin_v1"

    invoke-interface {v1, v3, v2}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    move-result v1

    iput v1, v0, Ldev/pritam/prism/Studio;->selected:I

    .line 59
    iget-object v1, v0, Ldev/pritam/prism/Studio;->pref:Landroid/content/SharedPreferences;

    const-string v2, "space_sweep"

    const/4 v3, 0x1

    invoke-interface {v1, v2, v3}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result v1

    iput-boolean v1, v0, Ldev/pritam/prism/Studio;->sweep:Z

    iget-object v1, v0, Ldev/pritam/prism/Studio;->pref:Landroid/content/SharedPreferences;

    const-string v2, "idle_breathe"

    invoke-interface {v1, v2, v3}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result v1

    iput-boolean v1, v0, Ldev/pritam/prism/Studio;->breathing:Z

    iget-object v1, v0, Ldev/pritam/prism/Studio;->pref:Landroid/content/SharedPreferences;

    const-string v2, "key_feel"

    const/4 v3, 0x1

    invoke-interface {v1, v2, v3}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result v1
    const/4 v3, 0x0

    iput-boolean v1, v0, Ldev/pritam/prism/Studio;->haptics:Z

    return-void
.end method

.method public static attach(Landroid/app/Activity;)V
    .registers 3

    .line 21
    invoke-virtual {p0}, Landroid/app/Activity;->getWindow()Landroid/view/Window;

    move-result-object v0

    invoke-virtual {v0}, Landroid/view/Window;->getDecorView()Landroid/view/View;

    move-result-object v0

    new-instance v1, Ldev/pritam/prism/Studio$1;

    invoke-direct {v1, p0}, Ldev/pritam/prism/Studio$1;-><init>(Landroid/app/Activity;)V

    invoke-virtual {v0, v1}, Landroid/view/View;->post(Ljava/lang/Runnable;)Z

    .line 48
    return-void
.end method

.method static dp(Landroid/content/Context;I)I
    .registers 2

    .line 19
    invoke-virtual {p0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object p0

    invoke-virtual {p0}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object p0

    iget p0, p0, Landroid/util/DisplayMetrics;->density:F

    int-to-float p1, p1

    mul-float/2addr p0, p1

    invoke-static {p0}, Ljava/lang/Math;->round(F)I

    move-result p0

    return p0
.end method

.method static synthetic lambda$toggle$6(Landroid/widget/Switch;Landroid/view/View;)V
    .registers 2

    .line 160
    invoke-virtual {p0}, Landroid/widget/Switch;->toggle()V

    return-void
.end method

.method static prefs(Landroid/content/Context;)Landroid/content/SharedPreferences;
    .registers 3

    .line 14
    invoke-virtual {p0}, Landroid/content/Context;->createDeviceProtectedStorageContext()Landroid/content/Context;

    move-result-object p0

    const-string v0, "dev.pritam.prism.studio"

    const/4 v1, 0x0

    invoke-virtual {p0, v0, v1}, Landroid/content/Context;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object p0

    return-object p0
.end method

.method static read(Landroid/content/Context;)[I
    .registers 3

    .line 17
    :try_start_0
    invoke-static {p0}, Ldev/pritam/prism/Studio;->prefs(Landroid/content/Context;)Landroid/content/SharedPreferences;

    move-result-object p0

    const-string v0, "underlight_v3"

    const/4 v1, 0x0

    invoke-interface {p0, v0, v1}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    invoke-static {p0}, Ldev/pritam/prism/Lights;->decode(Ljava/lang/String;)[I

    move-result-object p0
    :try_end_f
    .catch Ljava/lang/RuntimeException; {:try_start_0 .. :try_end_f} :catch_10

    return-object p0

    :catch_10
    move-exception p0

    sget-object p0, Ldev/pritam/prism/Lights;->defaults:[I

    invoke-virtual {p0}, [I->clone()Ljava/lang/Object;

    move-result-object p0

    check-cast p0, [I

    return-object p0
.end method


# virtual methods
.method caption(Ljava/lang/String;)Landroid/widget/TextView;
    .registers 5

    .line 61
    new-instance v0, Landroid/widget/TextView;

    iget-object v1, p0, Ldev/pritam/prism/Studio;->host:Landroid/app/Activity;

    invoke-direct {v0, v1}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    const p1, -0x3d2a01

    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setTextColor(I)V

    const/high16 p1, 0x41600000    # 14.0f

    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setTextSize(F)V

    iget-object p1, p0, Ldev/pritam/prism/Studio;->host:Landroid/app/Activity;

    const/16 v1, 0x9

    invoke-static {p1, v1}, Ldev/pritam/prism/Studio;->dp(Landroid/content/Context;I)I

    move-result p1

    iget-object v1, p0, Ldev/pritam/prism/Studio;->host:Landroid/app/Activity;

    const/4 v2, 0x3

    invoke-static {v1, v2}, Ldev/pritam/prism/Studio;->dp(Landroid/content/Context;I)I

    move-result v1

    const/4 v2, 0x0

    invoke-virtual {v0, v2, p1, v2, v1}, Landroid/widget/TextView;->setPadding(IIII)V

    iget-object p1, p0, Ldev/pritam/prism/Studio;->page:Landroid/widget/LinearLayout;

    invoke-virtual {p1, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    return-object v0
.end method

.method check(I)V
    .registers 5

    .line 82
    new-instance v0, Landroid/widget/CheckBox;

    iget-object v1, p0, Ldev/pritam/prism/Studio;->host:Landroid/app/Activity;

    invoke-direct {v0, v1}, Landroid/widget/CheckBox;-><init>(Landroid/content/Context;)V

    iget-object v1, p0, Ldev/pritam/prism/Studio;->labels:[Ljava/lang/String;

    aget-object v1, v1, p1

    invoke-virtual {v0, v1}, Landroid/widget/CheckBox;->setText(Ljava/lang/CharSequence;)V

    const/4 v1, -0x1

    invoke-virtual {v0, v1}, Landroid/widget/CheckBox;->setTextColor(I)V

    .line 83
    iget-object v1, p0, Ldev/pritam/prism/Studio;->a:[I

    aget v1, v1, p1

    const/4 v2, 0x1

    if-ne v1, v2, :cond_1a

    goto :goto_1b

    :cond_1a
    const/4 v2, 0x0

    :goto_1b
    invoke-virtual {v0, v2}, Landroid/widget/CheckBox;->setChecked(Z)V

    new-instance v1, Ldev/pritam/prism/Studio$$ExternalSyntheticLambda10;

    invoke-direct {v1, p0, p1}, Ldev/pritam/prism/Studio$$ExternalSyntheticLambda10;-><init>(Ldev/pritam/prism/Studio;I)V

    invoke-virtual {v0, v1}, Landroid/widget/CheckBox;->setOnCheckedChangeListener(Landroid/widget/CompoundButton$OnCheckedChangeListener;)V

    iget-object v1, p0, Ldev/pritam/prism/Studio;->toggles:[Landroid/widget/CheckBox;

    aput-object v0, v1, p1

    iget-object p1, p0, Ldev/pritam/prism/Studio;->page:Landroid/widget/LinearLayout;

    invoke-virtual {p1, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    return-void
.end method

.method choice(I[Ljava/lang/String;)V
    .registers 7

    .line 63
    iget-object v0, p0, Ldev/pritam/prism/Studio;->labels:[Ljava/lang/String;

    aget-object v0, v0, p1

    invoke-virtual {p0, v0}, Ldev/pritam/prism/Studio;->caption(Ljava/lang/String;)Landroid/widget/TextView;

    new-instance v0, Landroid/widget/Spinner;

    iget-object v1, p0, Ldev/pritam/prism/Studio;->host:Landroid/app/Activity;

    const/4 v2, 0x0

    invoke-direct {v0, v1, v2}, Landroid/widget/Spinner;-><init>(Landroid/content/Context;I)V

    iget-object v1, p0, Ldev/pritam/prism/Studio;->labels:[Ljava/lang/String;

    aget-object v1, v1, p1

    invoke-virtual {v0, v1}, Landroid/widget/Spinner;->setPrompt(Ljava/lang/CharSequence;)V

    .line 64
    new-instance v1, Ldev/pritam/prism/Studio$2;

    iget-object v2, p0, Ldev/pritam/prism/Studio;->host:Landroid/app/Activity;

    const v3, 0x1090009

    invoke-direct {v1, p0, v2, v3, p2}, Ldev/pritam/prism/Studio$2;-><init>(Ldev/pritam/prism/Studio;Landroid/content/Context;I[Ljava/lang/String;)V

    .line 67
    invoke-virtual {v0, v1}, Landroid/widget/Spinner;->setAdapter(Landroid/widget/SpinnerAdapter;)V

    iget-object p2, p0, Ldev/pritam/prism/Studio;->a:[I

    aget p2, p2, p1

    invoke-virtual {v0, p2}, Landroid/widget/Spinner;->setSelection(I)V

    new-instance p2, Ldev/pritam/prism/Studio$3;

    invoke-direct {p2, p0, p1}, Ldev/pritam/prism/Studio$3;-><init>(Ldev/pritam/prism/Studio;I)V

    invoke-virtual {v0, p2}, Landroid/widget/Spinner;->setOnItemSelectedListener(Landroid/widget/AdapterView$OnItemSelectedListener;)V

    .line 70
    iget-object p2, p0, Ldev/pritam/prism/Studio;->choices:[Landroid/widget/Spinner;

    aput-object v0, p2, p1

    iget-object p1, p0, Ldev/pritam/prism/Studio;->page:Landroid/widget/LinearLayout;

    iget-object p2, p0, Ldev/pritam/prism/Studio;->host:Landroid/app/Activity;

    const/16 v1, 0x30

    invoke-static {p2, v1}, Ldev/pritam/prism/Studio;->dp(Landroid/content/Context;I)I

    move-result p2

    const/4 v1, -0x1

    invoke-virtual {p1, v0, v1, p2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;II)V

    .line 71
    return-void
.end method

.method column()Landroid/widget/LinearLayout;
    .registers 3

    .line 60
    new-instance v0, Landroid/widget/LinearLayout;

    iget-object v1, p0, Ldev/pritam/prism/Studio;->host:Landroid/app/Activity;

    invoke-direct {v0, v1}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setOrientation(I)V

    return-object v0
.end method

.method synthetic lambda$check$0$dev-pritam-prism-Studio(ILandroid/widget/CompoundButton;Z)V
    .registers 4

    .line 83
    iget-object p2, p0, Ldev/pritam/prism/Studio;->a:[I

    aput p3, p2, p1

    return-void
.end method

.method synthetic lambda$open$10$dev-pritam-prism-Studio(Landroid/widget/CompoundButton;Z)V
    .registers 3

    .line 249
    iget-object p1, p0, Ldev/pritam/prism/Studio;->preview:Ldev/pritam/prism/Studio$Preview;

    iput-boolean p2, p1, Ldev/pritam/prism/Studio$Preview;->pale:Z

    iget-object p1, p0, Ldev/pritam/prism/Studio;->preview:Ldev/pritam/prism/Studio$Preview;

    invoke-virtual {p1}, Ldev/pritam/prism/Studio$Preview;->invalidate()V

    return-void
.end method

.method synthetic lambda$open$11$dev-pritam-prism-Studio(Landroid/view/View;)V
    .registers 2

    .line 252
    sget-object p1, Ldev/pritam/prism/Lights;->defaults:[I

    invoke-virtual {p0, p1}, Ldev/pritam/prism/Studio;->load([I)V

    return-void
.end method

.method synthetic lambda$open$12$dev-pritam-prism-Studio(Landroid/content/DialogInterface;I)V
    .registers 4

    .line 261
    iget-object p1, p0, Ldev/pritam/prism/Studio;->pref:Landroid/content/SharedPreferences;

    invoke-interface {p1}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object p1

    iget-object p2, p0, Ldev/pritam/prism/Studio;->a:[I

    invoke-static {p2}, Ldev/pritam/prism/Lights;->encode([I)Ljava/lang/String;

    move-result-object p2

    const-string v0, "underlight_v3"

    invoke-interface {p1, v0, p2}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object p1

    invoke-interface {p1}, Landroid/content/SharedPreferences$Editor;->apply()V

    invoke-static {}, Ldev/pritam/prism/Prism;->refresh()V

    return-void
.end method

.method synthetic lambda$open$7$dev-pritam-prism-Studio(Landroid/widget/LinearLayout;[Landroid/widget/LinearLayout;[Landroid/widget/TextView;ILandroid/widget/ScrollView;Landroid/view/View;)V
    .registers 7

    .line 214
    invoke-virtual {p0, p1, p2, p3, p4}, Ldev/pritam/prism/Studio;->tabs(Landroid/widget/LinearLayout;[Landroid/widget/LinearLayout;[Landroid/widget/TextView;I)V

    const/4 p1, 0x0

    invoke-virtual {p5, p1, p1}, Landroid/widget/ScrollView;->scrollTo(II)V

    return-void
.end method

.method synthetic lambda$open$8$dev-pritam-prism-Studio(ILandroid/view/View;)V
    .registers 3

    .line 230
    invoke-virtual {p0, p1}, Ldev/pritam/prism/Studio;->selectTheme(I)V

    return-void
.end method

.method synthetic lambda$open$9$dev-pritam-prism-Studio(Landroid/widget/HorizontalScrollView;)V
    .registers 4

    .line 233
    iget-object v0, p0, Ldev/pritam/prism/Studio;->cards:[Landroid/widget/LinearLayout;

    iget v1, p0, Ldev/pritam/prism/Studio;->selected:I

    aget-object v0, v0, v1

    invoke-virtual {v0}, Landroid/widget/LinearLayout;->getLeft()I

    move-result v0

    const/4 v1, 0x0

    invoke-virtual {p1, v0, v1}, Landroid/widget/HorizontalScrollView;->scrollTo(II)V

    return-void
.end method

.method synthetic lambda$selectTheme$3$dev-pritam-prism-Studio(IILandroid/app/AlertDialog;[ILandroid/content/Context;)V
    .registers 7

    .line 117
    if-lez p1, :cond_a

    invoke-static {}, Ldev/pritam/prism/Prism;->refresh()V

    iput p2, p0, Ldev/pritam/prism/Studio;->selected:I

    invoke-virtual {p0}, Ldev/pritam/prism/Studio;->mark()V

    .line 118
    :cond_a
    iget-object v0, p0, Ldev/pritam/prism/Studio;->host:Landroid/app/Activity;

    invoke-virtual {v0}, Landroid/app/Activity;->isDestroyed()Z

    move-result v0

    if-nez v0, :cond_28

    iget-object v0, p0, Ldev/pritam/prism/Studio;->host:Landroid/app/Activity;

    invoke-virtual {v0}, Landroid/app/Activity;->isFinishing()Z

    move-result v0

    if-nez v0, :cond_28

    .line 119
    invoke-virtual {p3}, Landroid/app/AlertDialog;->isShowing()Z

    move-result v0

    if-eqz v0, :cond_23

    invoke-virtual {p3}, Landroid/app/AlertDialog;->dismiss()V

    .line 120
    :cond_23
    if-nez p1, :cond_28

    invoke-virtual {p0, p4}, Ldev/pritam/prism/Studio;->load([I)V

    .line 122
    :cond_28
    const/4 p3, 0x2

    const/4 p4, 0x1

    if-ne p1, p3, :cond_44

    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    sget-object p3, Ldev/pritam/prism/Looks;->names:[Ljava/lang/String;

    aget-object p2, p3, p2

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string p2, " applied"

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    goto :goto_4b

    :cond_44
    if-ne p1, p4, :cond_49

    const-string p1, "Skin applied. Tap Apply to retry lighting."

    goto :goto_4b

    :cond_49
    const-string p1, "Theme failed. Check the Custom Theme patch."

    :goto_4b
    invoke-static {p5, p1, p4}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object p1

    invoke-virtual {p1}, Landroid/widget/Toast;->show()V

    .line 123
    return-void
.end method

.method synthetic lambda$selectTheme$4$dev-pritam-prism-Studio(Landroid/content/Context;I[ILandroid/app/AlertDialog;[I)V
    .registers 15

    .line 108
    nop

    .line 110
    const/4 v0, 0x0

    :try_start_2
    invoke-static {p1, p2}, Ldev/pritam/prism/Theme;->activate(Landroid/content/Context;I)Ljava/io/File;
    :try_end_5
    .catch Ljava/lang/Exception; {:try_start_2 .. :try_end_5} :catch_2b
    .catch Ljava/lang/LinkageError; {:try_start_2 .. :try_end_5} :catch_29

    .line 111
    nop

    .line 112
    const/4 v1, 0x1

    :try_start_7
    iget-object v2, p0, Ldev/pritam/prism/Studio;->pref:Landroid/content/SharedPreferences;

    invoke-interface {v2}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v2

    const-string v3, "underlight_v3"

    invoke-static {p3}, Ldev/pritam/prism/Lights;->encode([I)Ljava/lang/String;

    move-result-object p3

    invoke-interface {v2, v3, p3}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object p3

    const-string v2, "prem_skin_v1"

    invoke-interface {p3, v2, p2}, Landroid/content/SharedPreferences$Editor;->putInt(Ljava/lang/String;I)Landroid/content/SharedPreferences$Editor;

    move-result-object p3

    invoke-interface {p3}, Landroid/content/SharedPreferences$Editor;->commit()Z

    move-result p3
    :try_end_21
    .catch Ljava/lang/Exception; {:try_start_7 .. :try_end_21} :catch_27
    .catch Ljava/lang/LinkageError; {:try_start_7 .. :try_end_21} :catch_25

    if-eqz p3, :cond_2d

    const/4 v1, 0x2

    goto :goto_2d

    .line 113
    :catch_25
    move-exception p3

    goto :goto_2d

    :catch_27
    move-exception p3

    goto :goto_2d

    :catch_29
    move-exception p3

    goto :goto_2c

    :catch_2b
    move-exception p3

    :goto_2c
    move v1, v0

    :cond_2d
    :goto_2d
    move v4, v1

    .line 114
    nop

    .line 115
    sget-object p3, Ldev/pritam/prism/Studio;->busy:Ljava/util/concurrent/atomic/AtomicBoolean;

    invoke-virtual {p3, v0}, Ljava/util/concurrent/atomic/AtomicBoolean;->set(Z)V

    .line 116
    iget-object p3, p0, Ldev/pritam/prism/Studio;->host:Landroid/app/Activity;

    new-instance v0, Ldev/pritam/prism/Studio$$ExternalSyntheticLambda1;

    move-object v2, v0

    move-object v3, p0

    move v5, p2

    move-object v6, p4

    move-object v7, p5

    move-object v8, p1

    invoke-direct/range {v2 .. v8}, Ldev/pritam/prism/Studio$$ExternalSyntheticLambda1;-><init>(Ldev/pritam/prism/Studio;IILandroid/app/AlertDialog;[ILandroid/content/Context;)V

    invoke-virtual {p3, v0}, Landroid/app/Activity;->runOnUiThread(Ljava/lang/Runnable;)V

    .line 124
    return-void
.end method

.method synthetic lambda$slot$1$dev-pritam-prism-Studio(Ljava/lang/String;Landroid/view/View;)V
    .registers 5

    .line 94
    iget-object p2, p0, Ldev/pritam/prism/Studio;->pref:Landroid/content/SharedPreferences;

    invoke-interface {p2}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object p2

    iget-object v0, p0, Ldev/pritam/prism/Studio;->a:[I

    invoke-static {v0}, Ldev/pritam/prism/Lights;->encode([I)Ljava/lang/String;

    move-result-object v0

    invoke-interface {p2, p1, v0}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object p2

    invoke-interface {p2}, Landroid/content/SharedPreferences$Editor;->apply()V

    iget-object p2, p0, Ldev/pritam/prism/Studio;->host:Landroid/app/Activity;

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "Saved "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    const/4 v0, 0x0

    invoke-static {p2, p1, v0}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object p1

    invoke-virtual {p1}, Landroid/widget/Toast;->show()V

    return-void
.end method

.method synthetic lambda$slot$2$dev-pritam-prism-Studio(Ljava/lang/String;Landroid/view/View;)V
    .registers 4

    .line 95
    iget-object p2, p0, Ldev/pritam/prism/Studio;->pref:Landroid/content/SharedPreferences;

    invoke-interface {p2, p1}, Landroid/content/SharedPreferences;->contains(Ljava/lang/String;)Z

    move-result p2

    if-eqz p2, :cond_17

    iget-object p2, p0, Ldev/pritam/prism/Studio;->pref:Landroid/content/SharedPreferences;

    const/4 v0, 0x0

    invoke-interface {p2, p1, v0}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    invoke-static {p1}, Ldev/pritam/prism/Lights;->decode(Ljava/lang/String;)[I

    move-result-object p1

    invoke-virtual {p0, p1}, Ldev/pritam/prism/Studio;->load([I)V

    goto :goto_23

    :cond_17
    iget-object p1, p0, Ldev/pritam/prism/Studio;->host:Landroid/app/Activity;

    const-string p2, "Empty preset"

    const/4 v0, 0x0

    invoke-static {p1, p2, v0}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object p1

    invoke-virtual {p1}, Landroid/widget/Toast;->show()V

    :goto_23
    return-void
.end method

.method synthetic lambda$toggle$5$dev-pritam-prism-Studio(ILandroid/widget/Switch;Landroid/widget/CompoundButton;Z)V
    .registers 9

    .line 155
    const/4 p3, 0x2

    const/4 v0, 0x1

    if-nez p1, :cond_7

    iput-boolean p4, p0, Ldev/pritam/prism/Studio;->sweep:Z

    goto :goto_10

    :cond_7
    if-ne p1, v0, :cond_c

    iput-boolean p4, p0, Ldev/pritam/prism/Studio;->breathing:Z

    goto :goto_10

    :cond_c
    if-ne p1, p3, :cond_10

    iput-boolean p4, p0, Ldev/pritam/prism/Studio;->haptics:Z

    .line 156
    :cond_10
    :goto_10
    iget-object v1, p0, Ldev/pritam/prism/Studio;->preview:Ldev/pritam/prism/Studio$Preview;

    iget-object v1, v1, Ldev/pritam/prism/Studio$Preview;->accent:Ldev/pritam/prism/Accent;

    iget-object v1, v1, Ldev/pritam/prism/Accent;->flow:Ldev/pritam/prism/Flow;

    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v2

    invoke-virtual {v1, v2, v3}, Ldev/pritam/prism/Flow;->reset(J)V

    .line 157
    iget-object v1, p0, Ldev/pritam/prism/Studio;->pref:Landroid/content/SharedPreferences;

    invoke-interface {v1}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v1

    if-nez p1, :cond_28

    const-string v2, "space_sweep"

    goto :goto_46

    :cond_28
    if-ne p1, v0, :cond_2d

    const-string v2, "idle_breathe"

    goto :goto_46

    :cond_2d
    if-ne p1, p3, :cond_32

    const-string v2, "key_feel"

    goto :goto_46

    :cond_32
    const/4 v2, 0x4

    if-ne p1, v2, :cond_3e

    const-string v2, "adaptive21"

    goto :goto_46

    :cond_3e
    const/4 v2, 0x5

    if-ne p1, v2, :cond_44

    const-string v2, "battery21"

    goto :goto_46

    :cond_44
    const-string v2, "logo21"

    :goto_46
    invoke-interface {v1, v2, p4}, Landroid/content/SharedPreferences$Editor;->putBoolean(Ljava/lang/String;Z)Landroid/content/SharedPreferences$Editor;

    move-result-object v1

    invoke-interface {v1}, Landroid/content/SharedPreferences$Editor;->apply()V

    iget-object v1, p0, Ldev/pritam/prism/Studio;->preview:Ldev/pritam/prism/Studio$Preview;

    iget-object v1, v1, Ldev/pritam/prism/Studio$Preview;->accent:Ldev/pritam/prism/Accent;

    iget-object v2, p0, Ldev/pritam/prism/Studio;->pref:Landroid/content/SharedPreferences;

    invoke-virtual {v1, v2}, Ldev/pritam/prism/Accent;->setup(Landroid/content/SharedPreferences;)V

    invoke-static {}, Ldev/pritam/prism/Prism;->refresh()V

    .line 158
    if-ne p1, p3, :cond_60

    if-eqz p4, :cond_60

    invoke-static {p2, v0}, Ldev/pritam/prism/Accent;->feedback(Landroid/view/View;I)V

    .line 159
    :cond_60
    return-void
.end method

.method load([I)V
    .registers 7

    .line 85
    const/4 v0, 0x0

    move v1, v0

    :goto_2
    iget-object v2, p0, Ldev/pritam/prism/Studio;->a:[I

    array-length v2, v2

    if-ge v1, v2, :cond_48

    .line 86
    iget-object v2, p0, Ldev/pritam/prism/Studio;->a:[I

    aget v3, p1, v1

    aput v3, v2, v1

    iget-object v2, p0, Ldev/pritam/prism/Studio;->choices:[Landroid/widget/Spinner;

    aget-object v2, v2, v1

    if-eqz v2, :cond_1e

    iget-object v2, p0, Ldev/pritam/prism/Studio;->choices:[Landroid/widget/Spinner;

    aget-object v2, v2, v1

    iget-object v3, p0, Ldev/pritam/prism/Studio;->a:[I

    aget v3, v3, v1

    invoke-virtual {v2, v3}, Landroid/widget/Spinner;->setSelection(I)V

    .line 87
    :cond_1e
    iget-object v2, p0, Ldev/pritam/prism/Studio;->bars:[Landroid/widget/SeekBar;

    aget-object v2, v2, v1

    if-eqz v2, :cond_2f

    iget-object v2, p0, Ldev/pritam/prism/Studio;->bars:[Landroid/widget/SeekBar;

    aget-object v2, v2, v1

    iget-object v3, p0, Ldev/pritam/prism/Studio;->a:[I

    aget v3, v3, v1

    invoke-virtual {v2, v3}, Landroid/widget/SeekBar;->setProgress(I)V

    :cond_2f
    iget-object v2, p0, Ldev/pritam/prism/Studio;->toggles:[Landroid/widget/CheckBox;

    aget-object v2, v2, v1

    if-eqz v2, :cond_45

    iget-object v2, p0, Ldev/pritam/prism/Studio;->toggles:[Landroid/widget/CheckBox;

    aget-object v2, v2, v1

    iget-object v3, p0, Ldev/pritam/prism/Studio;->a:[I

    aget v3, v3, v1

    const/4 v4, 0x1

    if-ne v3, v4, :cond_41

    goto :goto_42

    :cond_41
    move v4, v0

    :goto_42
    invoke-virtual {v2, v4}, Landroid/widget/CheckBox;->setChecked(Z)V

    .line 85
    :cond_45
    add-int/lit8 v1, v1, 0x1

    goto :goto_2

    .line 89
    :cond_48
    return-void
.end method

.method mark()V
    .registers 8

    .line 135
    const/4 v0, 0x0

    move v1, v0

    :goto_2
    iget-object v2, p0, Ldev/pritam/prism/Studio;->cards:[Landroid/widget/LinearLayout;

    array-length v2, v2

    if-ge v1, v2, :cond_7d

    .line 136
    iget-object v2, p0, Ldev/pritam/prism/Studio;->cards:[Landroid/widget/LinearLayout;

    aget-object v2, v2, v1

    if-nez v2, :cond_f

    goto/16 :goto_7a

    .line 137
    :cond_f
    iget v2, p0, Ldev/pritam/prism/Studio;->selected:I

    const/4 v3, 0x1

    if-ne v1, v2, :cond_16

    move v2, v3

    goto :goto_17

    :cond_16
    move v2, v0

    .line 138
    :goto_17
    new-instance v4, Landroid/graphics/drawable/GradientDrawable;

    invoke-direct {v4}, Landroid/graphics/drawable/GradientDrawable;-><init>()V

    iget-object v5, p0, Ldev/pritam/prism/Studio;->host:Landroid/app/Activity;

    const/16 v6, 0xf

    invoke-static {v5, v6}, Ldev/pritam/prism/Studio;->dp(Landroid/content/Context;I)I

    move-result v5

    int-to-float v5, v5

    invoke-virtual {v4, v5}, Landroid/graphics/drawable/GradientDrawable;->setCornerRadius(F)V

    .line 139
    if-eqz v2, :cond_2e

    const v5, -0xd8dccf

    goto :goto_31

    :cond_2e
    const v5, -0xe2e1da

    :goto_31
    invoke-virtual {v4, v5}, Landroid/graphics/drawable/GradientDrawable;->setColor(I)V

    .line 140
    iget-object v5, p0, Ldev/pritam/prism/Studio;->host:Landroid/app/Activity;

    invoke-static {v5, v3}, Ldev/pritam/prism/Studio;->dp(Landroid/content/Context;I)I

    move-result v3

    if-eqz v2, :cond_40

    const v5, -0x5d7701

    goto :goto_43

    :cond_40
    const v5, -0xcbcac1

    :goto_43
    invoke-virtual {v4, v3, v5}, Landroid/graphics/drawable/GradientDrawable;->setStroke(II)V

    .line 141
    iget-object v3, p0, Ldev/pritam/prism/Studio;->cards:[Landroid/widget/LinearLayout;

    aget-object v3, v3, v1

    invoke-virtual {v3, v4}, Landroid/widget/LinearLayout;->setBackground(Landroid/graphics/drawable/Drawable;)V

    iget-object v3, p0, Ldev/pritam/prism/Studio;->cards:[Landroid/widget/LinearLayout;

    aget-object v3, v3, v1

    invoke-virtual {v3, v2}, Landroid/widget/LinearLayout;->setSelected(Z)V

    .line 142
    iget-object v3, p0, Ldev/pritam/prism/Studio;->badges:[Landroid/widget/TextView;

    aget-object v3, v3, v1

    if-eqz v2, :cond_5d

    const-string v4, "\u2713  Active"

    goto :goto_67

    :cond_5d
    sget-object v4, Ldev/pritam/prism/Lights;->modes:[Ljava/lang/String;

    invoke-static {v1}, Ldev/pritam/prism/Looks;->get(I)[I

    move-result-object v5

    aget v5, v5, v0

    aget-object v4, v4, v5

    :goto_67
    invoke-virtual {v3, v4}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 143
    iget-object v3, p0, Ldev/pritam/prism/Studio;->badges:[Landroid/widget/TextView;

    aget-object v3, v3, v1

    if-eqz v2, :cond_74

    const v2, -0x182401

    goto :goto_77

    :cond_74
    const v2, -0x57533a

    :goto_77
    invoke-virtual {v3, v2}, Landroid/widget/TextView;->setTextColor(I)V

    .line 135
    :goto_7a
    add-int/lit8 v1, v1, 0x1

    goto :goto_2

    .line 145
    :cond_7d
    return-void
.end method

.method open()V
    .registers 19

    .line 193
    move-object/from16 v7, p0

    invoke-virtual/range {p0 .. p0}, Ldev/pritam/prism/Studio;->column()Landroid/widget/LinearLayout;

    move-result-object v8

    const v0, -0xebeae5

    invoke-virtual {v8, v0}, Landroid/widget/LinearLayout;->setBackgroundColor(I)V

    iget-object v0, v7, Ldev/pritam/prism/Studio;->host:Landroid/app/Activity;

    const/16 v1, 0x10

    invoke-static {v0, v1}, Ldev/pritam/prism/Studio;->dp(Landroid/content/Context;I)I

    move-result v0

    const/4 v9, 0x0

    invoke-virtual {v8, v0, v9, v0, v9}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 194
    iget-object v0, v7, Ldev/pritam/prism/Studio;->host:Landroid/app/Activity;

    invoke-virtual {v0}, Landroid/app/Activity;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    invoke-virtual {v0}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object v0

    iget v0, v0, Landroid/util/DisplayMetrics;->heightPixels:I

    .line 195
    new-instance v10, Landroid/widget/ScrollView;

    iget-object v2, v7, Ldev/pritam/prism/Studio;->host:Landroid/app/Activity;

    invoke-direct {v10, v2}, Landroid/widget/ScrollView;-><init>(Landroid/content/Context;)V

    iget-object v2, v7, Ldev/pritam/prism/Studio;->page:Landroid/widget/LinearLayout;

    invoke-virtual {v10, v2}, Landroid/widget/ScrollView;->addView(Landroid/view/View;)V

    invoke-virtual {v10, v9}, Landroid/widget/ScrollView;->setVerticalScrollBarEnabled(Z)V

    .line 196
    const/16 v2, 0x17

    const v3, -0x50701

    const-string v4, "Aura Studio"

    invoke-virtual {v7, v4, v2, v3}, Ldev/pritam/prism/Studio;->text(Ljava/lang/String;II)Landroid/widget/TextView;

    move-result-object v2

    sget-object v3, Landroid/graphics/Typeface;->DEFAULT_BOLD:Landroid/graphics/Typeface;

    invoke-virtual {v2, v3}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;)V

    .line 197
    iget-object v3, v7, Ldev/pritam/prism/Studio;->host:Landroid/app/Activity;

    const/16 v11, 0xc

    invoke-static {v3, v11}, Ldev/pritam/prism/Studio;->dp(Landroid/content/Context;I)I

    move-result v3

    iget-object v4, v7, Ldev/pritam/prism/Studio;->host:Landroid/app/Activity;

    const/16 v12, 0xa

    invoke-static {v4, v12}, Ldev/pritam/prism/Studio;->dp(Landroid/content/Context;I)I

    move-result v4

    invoke-virtual {v2, v9, v3, v9, v4}, Landroid/widget/TextView;->setPadding(IIII)V

    .line 198
    iget-object v3, v7, Ldev/pritam/prism/Studio;->host:Landroid/app/Activity;

    const/16 v4, 0x208

    invoke-static {v3, v4}, Ldev/pritam/prism/Studio;->dp(Landroid/content/Context;I)I

    move-result v3

    if-ge v0, v3, :cond_62

    const/4 v3, 0x1

    goto :goto_63

    :cond_62
    move v3, v9

    .line 199
    :goto_63
    if-eqz v3, :cond_68

    iget-object v4, v7, Ldev/pritam/prism/Studio;->page:Landroid/widget/LinearLayout;

    goto :goto_69

    :cond_68
    move-object v4, v8

    .line 200
    :goto_69
    new-instance v5, Landroid/widget/LinearLayout;

    iget-object v6, v7, Ldev/pritam/prism/Studio;->host:Landroid/app/Activity;

    invoke-direct {v5, v6}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    invoke-virtual {v5, v1}, Landroid/widget/LinearLayout;->setGravity(I)V

    .line 201
    new-instance v1, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v14, -0x2

    const/high16 v15, 0x3f800000    # 1.0f

    invoke-direct {v1, v9, v14, v15}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    invoke-virtual {v5, v2, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 202
    const/16 v1, 0xb

    const v2, -0x445b01

    const-string v6, "\u25cf  LIVE"

    invoke-virtual {v7, v6, v1, v2}, Ldev/pritam/prism/Studio;->text(Ljava/lang/String;II)Landroid/widget/TextView;

    move-result-object v1

    const v2, 0x3dcccccd    # 0.1f

    invoke-virtual {v1, v2}, Landroid/widget/TextView;->setLetterSpacing(F)V

    invoke-virtual {v5, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    invoke-virtual {v4, v5}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 203
    iget-object v1, v7, Ldev/pritam/prism/Studio;->host:Landroid/app/Activity;

    const/16 v2, 0xb2

    invoke-static {v1, v2}, Ldev/pritam/prism/Studio;->dp(Landroid/content/Context;I)I

    move-result v1

    iget-object v2, v7, Ldev/pritam/prism/Studio;->host:Landroid/app/Activity;

    const/16 v5, 0x78

    invoke-static {v2, v5}, Ldev/pritam/prism/Studio;->dp(Landroid/content/Context;I)I

    move-result v2

    div-int/lit8 v5, v0, 0x4

    invoke-static {v2, v5}, Ljava/lang/Math;->max(II)I

    move-result v2

    invoke-static {v1, v2}, Ljava/lang/Math;->min(II)I

    move-result v1

    .line 204
    iget-object v2, v7, Ldev/pritam/prism/Studio;->preview:Ldev/pritam/prism/Studio$Preview;

    const/4 v6, -0x1

    invoke-virtual {v4, v2, v6, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;II)V

    .line 205
    new-instance v2, Landroid/widget/LinearLayout$LayoutParams;

    iget-object v4, v7, Ldev/pritam/prism/Studio;->host:Landroid/app/Activity;

    const/16 v5, 0x23a

    invoke-static {v4, v5}, Ldev/pritam/prism/Studio;->dp(Landroid/content/Context;I)I

    move-result v4

    iget-object v5, v7, Ldev/pritam/prism/Studio;->host:Landroid/app/Activity;

    const/16 v14, 0x64

    invoke-static {v5, v14}, Ldev/pritam/prism/Studio;->dp(Landroid/content/Context;I)I

    move-result v5

    iget-object v14, v7, Ldev/pritam/prism/Studio;->host:Landroid/app/Activity;

    if-eqz v3, :cond_ce

    const/16 v16, 0xa6

    goto :goto_d0

    :cond_ce
    const/16 v16, 0xe2

    :goto_d0
    move/from16 v12, v16

    invoke-static {v14, v12}, Ldev/pritam/prism/Studio;->dp(Landroid/content/Context;I)I

    move-result v12

    sub-int/2addr v0, v12

    if-eqz v3, :cond_da

    move v1, v9

    :cond_da
    sub-int/2addr v0, v1

    invoke-static {v5, v0}, Ljava/lang/Math;->max(II)I

    move-result v0

    invoke-static {v4, v0}, Ljava/lang/Math;->min(II)I

    move-result v0

    invoke-direct {v2, v6, v0}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v8, v10, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 206
    new-instance v12, Landroid/widget/LinearLayout;

    iget-object v0, v7, Ldev/pritam/prism/Studio;->host:Landroid/app/Activity;

    invoke-direct {v12, v0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    iget-object v0, v7, Ldev/pritam/prism/Studio;->page:Landroid/widget/LinearLayout;

    iget-object v1, v7, Ldev/pritam/prism/Studio;->host:Landroid/app/Activity;

    const/16 v2, 0x2e

    invoke-static {v1, v2}, Ldev/pritam/prism/Studio;->dp(Landroid/content/Context;I)I

    move-result v1

    invoke-virtual {v0, v12, v6, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;II)V

    .line 207
    invoke-virtual/range {p0 .. p0}, Ldev/pritam/prism/Studio;->column()Landroid/widget/LinearLayout;

    move-result-object v0

    invoke-virtual/range {p0 .. p0}, Ldev/pritam/prism/Studio;->column()Landroid/widget/LinearLayout;

    move-result-object v1

    invoke-virtual/range {p0 .. p0}, Ldev/pritam/prism/Studio;->column()Landroid/widget/LinearLayout;

    move-result-object v2

    filled-new-array {v0, v1, v2}, [Landroid/widget/LinearLayout;

    move-result-object v14

    .line 208
    const/4 v5, 0x3

    new-array v4, v5, [Landroid/widget/TextView;

    .line 209
    const-string v0, "Motion"

    const-string v1, "Tuning"

    const-string v2, "Themes"

    filled-new-array {v2, v0, v1}, [Ljava/lang/String;

    move-result-object v16

    .line 210
    move v3, v9

    :goto_11b
    const/4 v0, 0x4

    const/4 v1, 0x2

    if-ge v3, v5, :cond_16f

    .line 211
    aget-object v2, v16, v3

    const/16 v5, 0xe

    invoke-virtual {v7, v2, v5, v6}, Ldev/pritam/prism/Studio;->text(Ljava/lang/String;II)Landroid/widget/TextView;

    move-result-object v5

    const/16 v2, 0x11

    invoke-virtual {v5, v2}, Landroid/widget/TextView;->setGravity(I)V

    aput-object v5, v4, v3

    .line 212
    new-instance v2, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v2, v9, v6, v15}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    .line 213
    iget-object v6, v7, Ldev/pritam/prism/Studio;->host:Landroid/app/Activity;

    invoke-static {v6, v1}, Ldev/pritam/prism/Studio;->dp(Landroid/content/Context;I)I

    move-result v6

    iget-object v15, v7, Ldev/pritam/prism/Studio;->host:Landroid/app/Activity;

    invoke-static {v15, v0}, Ldev/pritam/prism/Studio;->dp(Landroid/content/Context;I)I

    move-result v15

    iget-object v9, v7, Ldev/pritam/prism/Studio;->host:Landroid/app/Activity;

    invoke-static {v9, v1}, Ldev/pritam/prism/Studio;->dp(Landroid/content/Context;I)I

    move-result v1

    iget-object v9, v7, Ldev/pritam/prism/Studio;->host:Landroid/app/Activity;

    invoke-static {v9, v0}, Ldev/pritam/prism/Studio;->dp(Landroid/content/Context;I)I

    move-result v0

    invoke-virtual {v2, v6, v15, v1, v0}, Landroid/widget/LinearLayout$LayoutParams;->setMargins(IIII)V

    invoke-virtual {v12, v5, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 214
    new-instance v9, Ldev/pritam/prism/Studio$$ExternalSyntheticLambda4;

    move-object v0, v9

    move-object/from16 v1, p0

    move-object v2, v12

    move v15, v3

    move-object v3, v14

    move-object v6, v4

    move-object v13, v5

    move v5, v15

    move-object/from16 v17, v6

    move-object v6, v10

    invoke-direct/range {v0 .. v6}, Ldev/pritam/prism/Studio$$ExternalSyntheticLambda4;-><init>(Ldev/pritam/prism/Studio;Landroid/widget/LinearLayout;[Landroid/widget/LinearLayout;[Landroid/widget/TextView;ILandroid/widget/ScrollView;)V

    invoke-virtual {v13, v9}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 210
    add-int/lit8 v3, v15, 0x1

    move-object/from16 v4, v17

    const/4 v5, 0x3

    const/4 v6, -0x1

    const/4 v9, 0x0

    const/high16 v15, 0x3f800000    # 1.0f

    goto :goto_11b

    .line 216
    :cond_16f
    move-object/from16 v17, v4

    iget-object v2, v7, Ldev/pritam/prism/Studio;->page:Landroid/widget/LinearLayout;

    invoke-virtual {v2}, Landroid/widget/LinearLayout;->getChildCount()I

    move-result v2

    .line 217
    const-string v3, "MATTE COLLECTION"

    invoke-virtual {v7, v3}, Ldev/pritam/prism/Studio;->section(Ljava/lang/String;)V

    iget-object v3, v7, Ldev/pritam/prism/Studio;->page:Landroid/widget/LinearLayout;

    const-string v4, "Tap a theme to apply its colors and lighting."

    const/16 v5, 0xd

    const v6, -0x403d24

    invoke-virtual {v7, v4, v5, v6}, Ldev/pritam/prism/Studio;->text(Ljava/lang/String;II)Landroid/widget/TextView;

    move-result-object v4

    invoke-virtual {v3, v4}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 218
    new-instance v3, Landroid/widget/HorizontalScrollView;

    iget-object v4, v7, Ldev/pritam/prism/Studio;->host:Landroid/app/Activity;

    invoke-direct {v3, v4}, Landroid/widget/HorizontalScrollView;-><init>(Landroid/content/Context;)V

    .line 219
    new-instance v4, Landroid/widget/LinearLayout;

    iget-object v9, v7, Ldev/pritam/prism/Studio;->host:Landroid/app/Activity;

    invoke-direct {v4, v9}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    invoke-virtual {v3, v4}, Landroid/widget/HorizontalScrollView;->addView(Landroid/view/View;)V

    .line 220
    const/4 v9, 0x0

    :goto_19e
    sget-object v10, Ldev/pritam/prism/Looks;->names:[Ljava/lang/String;

    array-length v10, v10

    const/16 v13, 0x9

    if-ge v9, v10, :cond_246

    .line 221
    invoke-static {v9}, Ldev/pritam/prism/Looks;->get(I)[I

    .line 222
    invoke-virtual/range {p0 .. p0}, Ldev/pritam/prism/Studio;->column()Landroid/widget/LinearLayout;

    move-result-object v10

    iget-object v15, v7, Ldev/pritam/prism/Studio;->cards:[Landroid/widget/LinearLayout;

    aput-object v10, v15, v9

    iget-object v15, v7, Ldev/pritam/prism/Studio;->host:Landroid/app/Activity;

    invoke-static {v15, v11}, Ldev/pritam/prism/Studio;->dp(Landroid/content/Context;I)I

    move-result v15

    .line 223
    invoke-virtual {v10, v15, v15, v15, v15}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    const/4 v15, 0x1

    invoke-virtual {v10, v15}, Landroid/widget/LinearLayout;->setFocusable(Z)V

    .line 224
    new-instance v15, Ldev/pritam/prism/Studio$Sample;

    invoke-direct {v15, v7, v9}, Ldev/pritam/prism/Studio$Sample;-><init>(Ldev/pritam/prism/Studio;I)V

    iget-object v5, v7, Ldev/pritam/prism/Studio;->host:Landroid/app/Activity;

    const/16 v6, 0x38

    invoke-static {v5, v6}, Ldev/pritam/prism/Studio;->dp(Landroid/content/Context;I)I

    move-result v5

    const/4 v6, -0x1

    invoke-virtual {v10, v15, v6, v5}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;II)V

    .line 225
    sget-object v5, Ldev/pritam/prism/Looks;->names:[Ljava/lang/String;

    aget-object v5, v5, v9

    const/16 v15, 0xf

    const v1, -0x50601

    invoke-virtual {v7, v5, v15, v1}, Ldev/pritam/prism/Studio;->text(Ljava/lang/String;II)Landroid/widget/TextView;

    move-result-object v1

    sget-object v5, Landroid/graphics/Typeface;->DEFAULT_BOLD:Landroid/graphics/Typeface;

    invoke-virtual {v1, v5}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;)V

    .line 226
    iget-object v5, v7, Ldev/pritam/prism/Studio;->host:Landroid/app/Activity;

    const/16 v15, 0xa

    invoke-static {v5, v15}, Ldev/pritam/prism/Studio;->dp(Landroid/content/Context;I)I

    move-result v5

    iget-object v15, v7, Ldev/pritam/prism/Studio;->host:Landroid/app/Activity;

    const/4 v0, 0x3

    invoke-static {v15, v0}, Ldev/pritam/prism/Studio;->dp(Landroid/content/Context;I)I

    move-result v15

    const/4 v6, 0x0

    invoke-virtual {v1, v6, v5, v6, v15}, Landroid/widget/TextView;->setPadding(IIII)V

    invoke-virtual {v10, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 227
    iget-object v1, v7, Ldev/pritam/prism/Studio;->badges:[Landroid/widget/TextView;

    const-string v5, ""

    const v6, -0x57533a

    invoke-virtual {v7, v5, v11, v6}, Ldev/pritam/prism/Studio;->text(Ljava/lang/String;II)Landroid/widget/TextView;

    move-result-object v5

    aput-object v5, v1, v9

    iget-object v1, v7, Ldev/pritam/prism/Studio;->badges:[Landroid/widget/TextView;

    aget-object v1, v1, v9

    invoke-virtual {v10, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 228
    new-instance v1, Landroid/widget/LinearLayout$LayoutParams;

    iget-object v5, v7, Ldev/pritam/prism/Studio;->host:Landroid/app/Activity;

    const/16 v6, 0x96

    invoke-static {v5, v6}, Ldev/pritam/prism/Studio;->dp(Landroid/content/Context;I)I

    move-result v5

    const/4 v6, -0x2

    invoke-direct {v1, v5, v6}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 229
    iget-object v5, v7, Ldev/pritam/prism/Studio;->host:Landroid/app/Activity;

    const/16 v6, 0xa

    invoke-static {v5, v6}, Ldev/pritam/prism/Studio;->dp(Landroid/content/Context;I)I

    move-result v5

    iget-object v15, v7, Ldev/pritam/prism/Studio;->host:Landroid/app/Activity;

    invoke-static {v15, v13}, Ldev/pritam/prism/Studio;->dp(Landroid/content/Context;I)I

    move-result v13

    iget-object v15, v7, Ldev/pritam/prism/Studio;->host:Landroid/app/Activity;

    invoke-static {v15, v0}, Ldev/pritam/prism/Studio;->dp(Landroid/content/Context;I)I

    move-result v15

    const/4 v6, 0x0

    invoke-virtual {v1, v6, v5, v13, v15}, Landroid/widget/LinearLayout$LayoutParams;->setMargins(IIII)V

    invoke-virtual {v4, v10, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 230
    new-instance v1, Ldev/pritam/prism/Studio$$ExternalSyntheticLambda5;

    invoke-direct {v1, v7, v9}, Ldev/pritam/prism/Studio$$ExternalSyntheticLambda5;-><init>(Ldev/pritam/prism/Studio;I)V

    invoke-virtual {v10, v1}, Landroid/widget/LinearLayout;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 220
    add-int/lit8 v9, v9, 0x1

    const/4 v0, 0x4

    const/4 v1, 0x2

    const/16 v5, 0xd

    const v6, -0x403d24

    goto/16 :goto_19e

    .line 232
    :cond_246
    const/4 v0, 0x3

    invoke-virtual/range {p0 .. p0}, Ldev/pritam/prism/Studio;->mark()V

    const/4 v1, 0x0

    invoke-virtual {v3, v1}, Landroid/widget/HorizontalScrollView;->setHorizontalScrollBarEnabled(Z)V

    iget-object v1, v7, Ldev/pritam/prism/Studio;->page:Landroid/widget/LinearLayout;

    const/4 v4, -0x2

    const/4 v5, -0x1

    invoke-virtual {v1, v3, v5, v4}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;II)V

    .line 233
    iget v1, v7, Ldev/pritam/prism/Studio;->selected:I

    if-ltz v1, :cond_268

    iget v1, v7, Ldev/pritam/prism/Studio;->selected:I

    iget-object v4, v7, Ldev/pritam/prism/Studio;->cards:[Landroid/widget/LinearLayout;

    array-length v4, v4

    if-ge v1, v4, :cond_268

    new-instance v1, Ldev/pritam/prism/Studio$$ExternalSyntheticLambda6;

    invoke-direct {v1, v7, v3}, Ldev/pritam/prism/Studio$$ExternalSyntheticLambda6;-><init>(Ldev/pritam/prism/Studio;Landroid/widget/HorizontalScrollView;)V

    invoke-virtual {v3, v1}, Landroid/widget/HorizontalScrollView;->post(Ljava/lang/Runnable;)Z

    .line 234
    :cond_268
    iget-object v1, v7, Ldev/pritam/prism/Studio;->page:Landroid/widget/LinearLayout;

    const-string v3, "Swipe for all five themes. Tap the preview to test."

    const v4, -0x56574b

    invoke-virtual {v7, v3, v11, v4}, Ldev/pritam/prism/Studio;->text(Ljava/lang/String;II)Landroid/widget/TextView;

    move-result-object v3

    invoke-virtual {v1, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 237
    iget-object v1, v7, Ldev/pritam/prism/Studio;->page:Landroid/widget/LinearLayout;

    invoke-virtual {v1}, Landroid/widget/LinearLayout;->getChildCount()I

    move-result v1

    .line 238
    const-string v3, "MOTION & TOUCH"

    invoke-virtual {v7, v3}, Ldev/pritam/prism/Studio;->section(Ljava/lang/String;)V

    .line 239
    iget-object v3, v7, Ldev/pritam/prism/Studio;->preview:Ldev/pritam/prism/Studio$Preview;

    iget-object v3, v3, Ldev/pritam/prism/Studio$Preview;->accent:Ldev/pritam/prism/Accent;

    iget-boolean v3, v3, Ldev/pritam/prism/Accent;->adaptive:Z

    const-string v4, "Adaptive RGB"

    const-string v5, "Follows your typing rhythm"

    const/4 v6, 0x4

    invoke-virtual {v7, v4, v5, v6, v3}, Ldev/pritam/prism/Studio;->toggle(Ljava/lang/String;Ljava/lang/String;IZ)V

    .line 240
    iget-object v3, v7, Ldev/pritam/prism/Studio;->preview:Ldev/pritam/prism/Studio$Preview;

    iget-object v3, v3, Ldev/pritam/prism/Studio$Preview;->accent:Ldev/pritam/prism/Accent;

    iget-boolean v3, v3, Ldev/pritam/prism/Accent;->logo:Z

    const-string v4, "Spacebar signature"

    const-string v5, "Small P on the spacebar"

    const/4 v6, 0x6

    invoke-virtual {v7, v4, v5, v6, v3}, Ldev/pritam/prism/Studio;->toggle(Ljava/lang/String;Ljava/lang/String;IZ)V

    .line 241
    const-string v3, "A moving light follows your palette"

    iget-boolean v4, v7, Ldev/pritam/prism/Studio;->sweep:Z

    const-string v5, "Spacebar sweep"

    const/4 v9, 0x0

    invoke-virtual {v7, v5, v3, v9, v4}, Ldev/pritam/prism/Studio;->toggle(Ljava/lang/String;Ljava/lang/String;IZ)V

    .line 242
    const-string v3, "Softly dims after 3 seconds"

    iget-boolean v4, v7, Ldev/pritam/prism/Studio;->breathing:Z

    const-string v5, "Idle breathing"

    const/4 v9, 0x1

    invoke-virtual {v7, v5, v3, v9, v4}, Ldev/pritam/prism/Studio;->toggle(Ljava/lang/String;Ljava/lang/String;IZ)V

    .line 243
    const-string v3, "All typing keys"

    iget-boolean v4, v7, Ldev/pritam/prism/Studio;->haptics:Z

    const-string v5, "Key haptics"

    const/4 v9, 0x2

    invoke-virtual {v7, v5, v3, v9, v4}, Ldev/pritam/prism/Studio;->toggle(Ljava/lang/String;Ljava/lang/String;IZ)V

    .line 244
    iget-object v3, v7, Ldev/pritam/prism/Studio;->page:Landroid/widget/LinearLayout;
    invoke-static {v3}, Ldev/pritam/prism/TestTap;->add(Landroid/widget/LinearLayout;)V
    iget-object v3, v7, Ldev/pritam/prism/Studio;->preview:Ldev/pritam/prism/Studio$Preview;

    iget-object v3, v3, Ldev/pritam/prism/Studio$Preview;->accent:Ldev/pritam/prism/Accent;

    iget-boolean v3, v3, Ldev/pritam/prism/Accent;->saver:Z

    const-string v4, "Smart battery saver"

    const-string v5, "Dims at 20%, 10% or in power saving mode"

    const/4 v10, 0x5

    invoke-virtual {v7, v4, v5, v10, v3}, Ldev/pritam/prism/Studio;->toggle(Ljava/lang/String;Ljava/lang/String;IZ)V

    .line 245
    iget-object v3, v7, Ldev/pritam/prism/Studio;->page:Landroid/widget/LinearLayout;

    invoke-virtual {v3}, Landroid/widget/LinearLayout;->getChildCount()I

    move-result v3

    .line 246
    const-string v4, "LIGHTING"

    invoke-virtual {v7, v4}, Ldev/pritam/prism/Studio;->section(Ljava/lang/String;)V

    .line 247
    iget-object v4, v7, Ldev/pritam/prism/Studio;->page:Landroid/widget/LinearLayout;

    const-string v5, "Adjust below, then tap Apply to save."

    const v10, -0x403d24

    const/16 v15, 0xd

    invoke-virtual {v7, v5, v15, v10}, Ldev/pritam/prism/Studio;->text(Ljava/lang/String;II)Landroid/widget/TextView;

    move-result-object v5

    invoke-virtual {v4, v5}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 248
    new-instance v4, Landroid/widget/CheckBox;

    iget-object v5, v7, Ldev/pritam/prism/Studio;->host:Landroid/app/Activity;

    invoke-direct {v4, v5}, Landroid/widget/CheckBox;-><init>(Landroid/content/Context;)V

    const-string v5, "Light background (preview only)"

    invoke-virtual {v4, v5}, Landroid/widget/CheckBox;->setText(Ljava/lang/CharSequence;)V

    const/4 v5, -0x1

    invoke-virtual {v4, v5}, Landroid/widget/CheckBox;->setTextColor(I)V

    .line 249
    new-instance v5, Ldev/pritam/prism/Studio$$ExternalSyntheticLambda7;

    invoke-direct {v5, v7}, Ldev/pritam/prism/Studio$$ExternalSyntheticLambda7;-><init>(Ldev/pritam/prism/Studio;)V

    invoke-virtual {v4, v5}, Landroid/widget/CheckBox;->setOnCheckedChangeListener(Landroid/widget/CompoundButton$OnCheckedChangeListener;)V

    iget-object v5, v7, Ldev/pritam/prism/Studio;->page:Landroid/widget/LinearLayout;

    invoke-virtual {v5, v4}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    sget-object v4, Ldev/pritam/prism/Lights;->modes:[Ljava/lang/String;

    const/4 v5, 0x0

    invoke-virtual {v7, v5, v4}, Ldev/pritam/prism/Studio;->choice(I[Ljava/lang/String;)V

    sget-object v4, Ldev/pritam/prism/Lights;->palettes:[Ljava/lang/String;

    const/4 v15, 0x1

    invoke-virtual {v7, v15, v4}, Ldev/pritam/prism/Studio;->choice(I[Ljava/lang/String;)V

    const-string v4, "Keys only"

    const-string v5, "Base only"

    const-string v10, "Keys + base"

    filled-new-array {v10, v4, v5}, [Ljava/lang/String;

    move-result-object v4

    const/4 v5, 0x7

    invoke-virtual {v7, v5, v4}, Ldev/pritam/prism/Studio;->choice(I[Ljava/lang/String;)V

    .line 250
    move v4, v9

    :goto_331
    if-gt v4, v6, :cond_339

    invoke-virtual {v7, v4}, Ldev/pritam/prism/Studio;->slider(I)V

    add-int/lit8 v4, v4, 0x1

    goto :goto_331

    :cond_339
    const/16 v4, 0x8

    invoke-virtual {v7, v4}, Ldev/pritam/prism/Studio;->check(I)V

    invoke-virtual {v7, v13}, Ldev/pritam/prism/Studio;->check(I)V

    const-string v4, "CUSTOM RGB"

    invoke-virtual {v7, v4}, Ldev/pritam/prism/Studio;->section(Ljava/lang/String;)V

    const/16 v4, 0xa

    :goto_348
    if-gt v4, v11, :cond_350

    invoke-virtual {v7, v4}, Ldev/pritam/prism/Studio;->slider(I)V

    add-int/lit8 v4, v4, 0x1

    goto :goto_348

    .line 251
    :cond_350
    const-string v4, "SAVED PRESETS"

    invoke-virtual {v7, v4}, Ldev/pritam/prism/Studio;->section(Ljava/lang/String;)V

    const-string v4, "A"

    invoke-virtual {v7, v4}, Ldev/pritam/prism/Studio;->slot(Ljava/lang/String;)V

    const-string v4, "B"

    invoke-virtual {v7, v4}, Ldev/pritam/prism/Studio;->slot(Ljava/lang/String;)V

    const-string v4, "C"

    invoke-virtual {v7, v4}, Ldev/pritam/prism/Studio;->slot(Ljava/lang/String;)V

    const-string v4, "D"

    invoke-virtual {v7, v4}, Ldev/pritam/prism/Studio;->slot(Ljava/lang/String;)V

    .line 252
    new-instance v4, Landroid/widget/Button;

    iget-object v5, v7, Ldev/pritam/prism/Studio;->host:Landroid/app/Activity;

    invoke-direct {v4, v5}, Landroid/widget/Button;-><init>(Landroid/content/Context;)V

    const-string v5, "Reset preview"

    invoke-virtual {v4, v5}, Landroid/widget/Button;->setText(Ljava/lang/CharSequence;)V

    new-instance v5, Ldev/pritam/prism/Studio$$ExternalSyntheticLambda8;

    invoke-direct {v5, v7}, Ldev/pritam/prism/Studio$$ExternalSyntheticLambda8;-><init>(Ldev/pritam/prism/Studio;)V

    invoke-virtual {v4, v5}, Landroid/widget/Button;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    iget-object v5, v7, Ldev/pritam/prism/Studio;->page:Landroid/widget/LinearLayout;

    invoke-virtual {v5, v4}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 253
    iget-object v4, v7, Ldev/pritam/prism/Studio;->page:Landroid/widget/LinearLayout;

    invoke-virtual {v4}, Landroid/widget/LinearLayout;->getChildCount()I

    move-result v4

    .line 254
    move v5, v2

    :goto_389
    if-ge v5, v4, :cond_3a7

    .line 255
    iget-object v6, v7, Ldev/pritam/prism/Studio;->page:Landroid/widget/LinearLayout;

    invoke-virtual {v6, v2}, Landroid/widget/LinearLayout;->getChildAt(I)Landroid/view/View;

    move-result-object v6

    iget-object v10, v7, Ldev/pritam/prism/Studio;->page:Landroid/widget/LinearLayout;

    invoke-virtual {v10, v2}, Landroid/widget/LinearLayout;->removeViewAt(I)V

    .line 256
    if-ge v5, v1, :cond_39a

    const/4 v10, 0x0

    goto :goto_39f

    :cond_39a
    if-ge v5, v3, :cond_39e

    move v10, v15

    goto :goto_39f

    :cond_39e
    move v10, v9

    :goto_39f
    aget-object v10, v14, v10

    invoke-virtual {v10, v6}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 254
    add-int/lit8 v5, v5, 0x1

    goto :goto_389

    .line 258
    :cond_3a7
    const/4 v6, 0x0

    :goto_3a8
    if-ge v6, v0, :cond_3b6

    aget-object v1, v14, v6

    iget-object v2, v7, Ldev/pritam/prism/Studio;->page:Landroid/widget/LinearLayout;

    const/4 v3, -0x2

    const/4 v4, -0x1

    invoke-virtual {v2, v1, v4, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;II)V

    add-int/lit8 v6, v6, 0x1

    goto :goto_3a8

    .line 259
    :cond_3b6
    move-object/from16 v0, v17

    const/4 v1, 0x0

    invoke-virtual {v7, v12, v14, v0, v1}, Ldev/pritam/prism/Studio;->tabs(Landroid/widget/LinearLayout;[Landroid/widget/LinearLayout;[Landroid/widget/TextView;I)V

    .line 260
    new-instance v0, Landroid/app/AlertDialog$Builder;

    iget-object v1, v7, Ldev/pritam/prism/Studio;->host:Landroid/app/Activity;

    const v2, 0x1030226

    invoke-direct {v0, v1, v2}, Landroid/app/AlertDialog$Builder;-><init>(Landroid/content/Context;I)V

    invoke-virtual {v0, v8}, Landroid/app/AlertDialog$Builder;->setView(Landroid/view/View;)Landroid/app/AlertDialog$Builder;

    move-result-object v0

    const-string v1, "Close"

    const/4 v2, 0x0

    invoke-virtual {v0, v1, v2}, Landroid/app/AlertDialog$Builder;->setNegativeButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object v0

    new-instance v1, Ldev/pritam/prism/Studio$$ExternalSyntheticLambda9;

    invoke-direct {v1, v7}, Ldev/pritam/prism/Studio$$ExternalSyntheticLambda9;-><init>(Ldev/pritam/prism/Studio;)V

    .line 261
    const-string v2, "Apply"

    invoke-virtual {v0, v2, v1}, Landroid/app/AlertDialog$Builder;->setPositiveButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object v0

    invoke-virtual {v0}, Landroid/app/AlertDialog$Builder;->show()Landroid/app/AlertDialog;

    move-result-object v0

    .line 262
    invoke-virtual {v0}, Landroid/app/AlertDialog;->getWindow()Landroid/view/Window;

    move-result-object v0

    iget-object v1, v7, Ldev/pritam/prism/Studio;->host:Landroid/app/Activity;

    const/16 v2, 0x21c

    invoke-static {v1, v2}, Ldev/pritam/prism/Studio;->dp(Landroid/content/Context;I)I

    move-result v1

    iget-object v2, v7, Ldev/pritam/prism/Studio;->host:Landroid/app/Activity;

    invoke-virtual {v2}, Landroid/app/Activity;->getResources()Landroid/content/res/Resources;

    move-result-object v2

    invoke-virtual {v2}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object v2

    iget v2, v2, Landroid/util/DisplayMetrics;->widthPixels:I

    invoke-static {v1, v2}, Ljava/lang/Math;->min(II)I

    move-result v1

    const/4 v2, -0x2

    invoke-virtual {v0, v1, v2}, Landroid/view/Window;->setLayout(II)V

    .line 263
    return-void
.end method

.method section(Ljava/lang/String;)V
    .registers 5

    .line 131
    const/16 v0, 0xd

    const v1, -0x425301

    invoke-virtual {p0, p1, v0, v1}, Ldev/pritam/prism/Studio;->text(Ljava/lang/String;II)Landroid/widget/TextView;

    move-result-object p1

    sget-object v0, Landroid/graphics/Typeface;->DEFAULT_BOLD:Landroid/graphics/Typeface;

    invoke-virtual {p1, v0}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;)V

    const v0, 0x3da3d70a    # 0.08f

    invoke-virtual {p1, v0}, Landroid/widget/TextView;->setLetterSpacing(F)V

    .line 132
    iget-object v0, p0, Ldev/pritam/prism/Studio;->host:Landroid/app/Activity;

    const/16 v1, 0x12

    invoke-static {v0, v1}, Ldev/pritam/prism/Studio;->dp(Landroid/content/Context;I)I

    move-result v0

    iget-object v1, p0, Ldev/pritam/prism/Studio;->host:Landroid/app/Activity;

    const/4 v2, 0x6

    invoke-static {v1, v2}, Ldev/pritam/prism/Studio;->dp(Landroid/content/Context;I)I

    move-result v1

    const/4 v2, 0x0

    invoke-virtual {p1, v2, v0, v2, v1}, Landroid/widget/TextView;->setPadding(IIII)V

    iget-object v0, p0, Ldev/pritam/prism/Studio;->page:Landroid/widget/LinearLayout;

    invoke-virtual {v0, p1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 133
    return-void
.end method

.method selectTheme(I)V
    .registers 14

    .line 99
    sget-object v0, Ldev/pritam/prism/Studio;->busy:Ljava/util/concurrent/atomic/AtomicBoolean;

    const/4 v1, 0x1

    const/4 v2, 0x0

    invoke-virtual {v0, v2, v1}, Ljava/util/concurrent/atomic/AtomicBoolean;->compareAndSet(ZZ)Z

    move-result v0

    if-nez v0, :cond_b

    return-void

    .line 100
    :cond_b
    invoke-static {p1}, Ldev/pritam/prism/Looks;->get(I)[I

    move-result-object v7

    iget-object v0, p0, Ldev/pritam/prism/Studio;->a:[I

    invoke-virtual {v0}, [I->clone()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [I

    .line 101
    iget-object v1, p0, Ldev/pritam/prism/Studio;->host:Landroid/app/Activity;

    invoke-virtual {v1}, Landroid/app/Activity;->getApplicationContext()Landroid/content/Context;

    move-result-object v5

    .line 102
    new-instance v1, Landroid/app/AlertDialog$Builder;

    iget-object v3, p0, Ldev/pritam/prism/Studio;->host:Landroid/app/Activity;

    const v4, 0x1030226

    invoke-direct {v1, v3, v4}, Landroid/app/AlertDialog$Builder;-><init>(Landroid/content/Context;I)V

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "Applying "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    sget-object v4, Ldev/pritam/prism/Looks;->names:[Ljava/lang/String;

    aget-object v4, v4, p1

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    const-string v4, "\u2026"

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    .line 103
    invoke-virtual {v1, v3}, Landroid/app/AlertDialog$Builder;->setMessage(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    move-result-object v1

    invoke-virtual {v1, v2}, Landroid/app/AlertDialog$Builder;->setCancelable(Z)Landroid/app/AlertDialog$Builder;

    move-result-object v1

    invoke-virtual {v1}, Landroid/app/AlertDialog$Builder;->create()Landroid/app/AlertDialog;

    move-result-object v1

    .line 105
    :try_start_50
    invoke-virtual {p0, v7}, Ldev/pritam/prism/Studio;->load([I)V

    iget-object v3, p0, Ldev/pritam/prism/Studio;->preview:Ldev/pritam/prism/Studio$Preview;

    iget-object v3, v3, Ldev/pritam/prism/Studio$Preview;->accent:Ldev/pritam/prism/Accent;

    iget-object v3, v3, Ldev/pritam/prism/Accent;->flow:Ldev/pritam/prism/Flow;

    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v8

    invoke-virtual {v3, v8, v9}, Ldev/pritam/prism/Flow;->reset(J)V

    iget-object v3, p0, Ldev/pritam/prism/Studio;->preview:Ldev/pritam/prism/Studio$Preview;

    iget-object v3, v3, Ldev/pritam/prism/Studio$Preview;->pulses:Ldev/pritam/prism/Pulses;

    invoke-virtual {v3}, Ldev/pritam/prism/Pulses;->clear()V

    iget-object v3, p0, Ldev/pritam/prism/Studio;->preview:Ldev/pritam/prism/Studio$Preview;

    const-wide/16 v8, -0xbb8

    iput-wide v8, v3, Ldev/pritam/prism/Studio$Preview;->last:J

    iget-object v3, p0, Ldev/pritam/prism/Studio;->preview:Ldev/pritam/prism/Studio$Preview;

    invoke-virtual {v3}, Ldev/pritam/prism/Studio$Preview;->invalidate()V

    .line 106
    invoke-virtual {v1}, Landroid/app/AlertDialog;->show()V

    .line 107
    new-instance v10, Ljava/lang/Thread;

    new-instance v11, Ldev/pritam/prism/Studio$$ExternalSyntheticLambda0;

    move-object v3, v11

    move-object v4, p0

    move v6, p1

    move-object v8, v1

    move-object v9, v0

    invoke-direct/range {v3 .. v9}, Ldev/pritam/prism/Studio$$ExternalSyntheticLambda0;-><init>(Ldev/pritam/prism/Studio;Landroid/content/Context;I[ILandroid/app/AlertDialog;[I)V

    const-string p1, "AuraTheme"

    invoke-direct {v10, v11, p1}, Ljava/lang/Thread;-><init>(Ljava/lang/Runnable;Ljava/lang/String;)V

    .line 124
    invoke-virtual {v10}, Ljava/lang/Thread;->start()V
    :try_end_89
    .catch Ljava/lang/RuntimeException; {:try_start_50 .. :try_end_89} :catch_8a

    .line 125
    goto :goto_9c

    :catch_8a
    move-exception p1

    sget-object p1, Ldev/pritam/prism/Studio;->busy:Ljava/util/concurrent/atomic/AtomicBoolean;

    invoke-virtual {p1, v2}, Ljava/util/concurrent/atomic/AtomicBoolean;->set(Z)V

    invoke-virtual {v1}, Landroid/app/AlertDialog;->isShowing()Z

    move-result p1

    if-eqz p1, :cond_99

    invoke-virtual {v1}, Landroid/app/AlertDialog;->dismiss()V

    :cond_99
    invoke-virtual {p0, v0}, Ldev/pritam/prism/Studio;->load([I)V

    .line 126
    :goto_9c
    return-void
.end method

.method slider(I)V
    .registers 5

    .line 73
    iget-object v0, p0, Ldev/pritam/prism/Studio;->values:[Landroid/widget/TextView;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v2, p0, Ldev/pritam/prism/Studio;->labels:[Ljava/lang/String;

    aget-object v2, v2, p1

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, "   "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    iget-object v2, p0, Ldev/pritam/prism/Studio;->a:[I

    aget v2, v2, p1

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p0, v1}, Ldev/pritam/prism/Studio;->caption(Ljava/lang/String;)Landroid/widget/TextView;

    move-result-object v1

    aput-object v1, v0, p1

    new-instance v0, Landroid/widget/SeekBar;

    iget-object v1, p0, Ldev/pritam/prism/Studio;->host:Landroid/app/Activity;

    invoke-direct {v0, v1}, Landroid/widget/SeekBar;-><init>(Landroid/content/Context;)V

    iget-object v1, p0, Ldev/pritam/prism/Studio;->bars:[Landroid/widget/SeekBar;

    aput-object v0, v1, p1

    sget-object v1, Ldev/pritam/prism/Lights;->max:[I

    aget v1, v1, p1

    invoke-virtual {v0, v1}, Landroid/widget/SeekBar;->setMax(I)V

    iget-object v1, p0, Ldev/pritam/prism/Studio;->a:[I

    aget v1, v1, p1

    invoke-virtual {v0, v1}, Landroid/widget/SeekBar;->setProgress(I)V

    .line 74
    new-instance v1, Ldev/pritam/prism/Studio$4;

    invoke-direct {v1, p0, p1}, Ldev/pritam/prism/Studio$4;-><init>(Ldev/pritam/prism/Studio;I)V

    invoke-virtual {v0, v1}, Landroid/widget/SeekBar;->setOnSeekBarChangeListener(Landroid/widget/SeekBar$OnSeekBarChangeListener;)V

    .line 80
    iget-object p1, p0, Ldev/pritam/prism/Studio;->page:Landroid/widget/LinearLayout;

    iget-object v1, p0, Ldev/pritam/prism/Studio;->host:Landroid/app/Activity;

    const/16 v2, 0x26

    invoke-static {v1, v2}, Ldev/pritam/prism/Studio;->dp(Landroid/content/Context;I)I

    move-result v1

    const/4 v2, -0x1

    invoke-virtual {p1, v0, v2, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;II)V

    .line 81
    return-void
.end method

.method slot(Ljava/lang/String;)V
    .registers 9

    .line 91
    new-instance v0, Landroid/widget/LinearLayout;

    iget-object v1, p0, Ldev/pritam/prism/Studio;->host:Landroid/app/Activity;

    invoke-direct {v0, v1}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    iget-object v1, p0, Ldev/pritam/prism/Studio;->page:Landroid/widget/LinearLayout;

    invoke-virtual {v1, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 92
    new-instance v1, Landroid/widget/Button;

    iget-object v2, p0, Ldev/pritam/prism/Studio;->host:Landroid/app/Activity;

    invoke-direct {v1, v2}, Landroid/widget/Button;-><init>(Landroid/content/Context;)V

    new-instance v2, Landroid/widget/Button;

    iget-object v3, p0, Ldev/pritam/prism/Studio;->host:Landroid/app/Activity;

    invoke-direct {v2, v3}, Landroid/widget/Button;-><init>(Landroid/content/Context;)V

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "Save "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v1, v3}, Landroid/widget/Button;->setText(Ljava/lang/CharSequence;)V

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "Load "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Landroid/widget/Button;->setText(Ljava/lang/CharSequence;)V

    .line 93
    new-instance v3, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v4, 0x0

    const/4 v5, -0x2

    const/high16 v6, 0x3f800000    # 1.0f

    invoke-direct {v3, v4, v5, v6}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    invoke-virtual {v0, v1, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    new-instance v3, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v3, v4, v5, v6}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    invoke-virtual {v0, v2, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 94
    new-instance v0, Ldev/pritam/prism/Studio$$ExternalSyntheticLambda2;

    invoke-direct {v0, p0, p1}, Ldev/pritam/prism/Studio$$ExternalSyntheticLambda2;-><init>(Ldev/pritam/prism/Studio;Ljava/lang/String;)V

    invoke-virtual {v1, v0}, Landroid/widget/Button;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 95
    new-instance v0, Ldev/pritam/prism/Studio$$ExternalSyntheticLambda3;

    invoke-direct {v0, p0, p1}, Ldev/pritam/prism/Studio$$ExternalSyntheticLambda3;-><init>(Ldev/pritam/prism/Studio;Ljava/lang/String;)V

    invoke-virtual {v2, v0}, Landroid/widget/Button;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 96
    return-void
.end method

.method tabs(Landroid/widget/LinearLayout;[Landroid/widget/LinearLayout;[Landroid/widget/TextView;I)V
    .registers 9

    .line 184
    const/4 p1, 0x0

    move v0, p1

    :goto_2
    array-length v1, p2

    if-ge v0, v1, :cond_4d

    .line 185
    aget-object v1, p2, v0

    if-ne v0, p4, :cond_b

    move v2, p1

    goto :goto_d

    :cond_b
    const/16 v2, 0x8

    :goto_d
    invoke-virtual {v1, v2}, Landroid/widget/LinearLayout;->setVisibility(I)V

    .line 186
    new-instance v1, Landroid/graphics/drawable/GradientDrawable;

    invoke-direct {v1}, Landroid/graphics/drawable/GradientDrawable;-><init>()V

    iget-object v2, p0, Ldev/pritam/prism/Studio;->host:Landroid/app/Activity;

    const/16 v3, 0xc

    invoke-static {v2, v3}, Ldev/pritam/prism/Studio;->dp(Landroid/content/Context;I)I

    move-result v2

    int-to-float v2, v2

    invoke-virtual {v1, v2}, Landroid/graphics/drawable/GradientDrawable;->setCornerRadius(F)V

    .line 187
    if-ne v0, p4, :cond_27

    const v2, -0xc7ceb3

    goto :goto_2a

    :cond_27
    const v2, -0xe2e1da

    :goto_2a
    invoke-virtual {v1, v2}, Landroid/graphics/drawable/GradientDrawable;->setColor(I)V

    .line 188
    aget-object v2, p3, v0

    invoke-virtual {v2, v1}, Landroid/widget/TextView;->setBackground(Landroid/graphics/drawable/Drawable;)V

    aget-object v1, p3, v0

    if-ne v0, p4, :cond_3a

    const v2, -0x111701

    goto :goto_3d

    :cond_3a
    const v2, -0x4d4d41

    :goto_3d
    invoke-virtual {v1, v2}, Landroid/widget/TextView;->setTextColor(I)V

    aget-object v1, p3, v0

    if-ne v0, p4, :cond_46

    const/4 v2, 0x1

    goto :goto_47

    :cond_46
    move v2, p1

    :goto_47
    invoke-virtual {v1, v2}, Landroid/widget/TextView;->setSelected(Z)V

    .line 184
    add-int/lit8 v0, v0, 0x1

    goto :goto_2

    .line 190
    :cond_4d
    aget-object p1, p2, p4

    const/high16 p3, 0x3e800000    # 0.25f

    invoke-virtual {p1, p3}, Landroid/widget/LinearLayout;->setAlpha(F)V

    aget-object p1, p2, p4

    invoke-virtual {p1}, Landroid/widget/LinearLayout;->animate()Landroid/view/ViewPropertyAnimator;

    move-result-object p1

    const/high16 p2, 0x3f800000    # 1.0f

    invoke-virtual {p1, p2}, Landroid/view/ViewPropertyAnimator;->alpha(F)Landroid/view/ViewPropertyAnimator;

    move-result-object p1

    const-wide/16 p2, 0xb4

    invoke-virtual {p1, p2, p3}, Landroid/view/ViewPropertyAnimator;->setDuration(J)Landroid/view/ViewPropertyAnimator;

    move-result-object p1

    invoke-virtual {p1}, Landroid/view/ViewPropertyAnimator;->start()V

    .line 191
    return-void
.end method

.method text(Ljava/lang/String;II)Landroid/widget/TextView;
    .registers 6

    .line 128
    new-instance v0, Landroid/widget/TextView;

    iget-object v1, p0, Ldev/pritam/prism/Studio;->host:Landroid/app/Activity;

    invoke-direct {v0, v1}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    int-to-float p1, p2

    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setTextSize(F)V

    invoke-virtual {v0, p3}, Landroid/widget/TextView;->setTextColor(I)V

    return-object v0
.end method

.method toggle(Ljava/lang/String;Ljava/lang/String;IZ)V
    .registers 10

    .line 147
    new-instance v0, Landroid/widget/LinearLayout;

    iget-object v1, p0, Ldev/pritam/prism/Studio;->host:Landroid/app/Activity;

    invoke-direct {v0, v1}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    const/16 v1, 0x10

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setGravity(I)V

    .line 148
    iget-object v2, p0, Ldev/pritam/prism/Studio;->host:Landroid/app/Activity;

    const/16 v3, 0x8

    invoke-static {v2, v3}, Ldev/pritam/prism/Studio;->dp(Landroid/content/Context;I)I

    move-result v2

    iget-object v4, p0, Ldev/pritam/prism/Studio;->host:Landroid/app/Activity;

    invoke-static {v4, v3}, Ldev/pritam/prism/Studio;->dp(Landroid/content/Context;I)I

    move-result v3

    const/4 v4, 0x0

    invoke-virtual {v0, v4, v2, v4, v3}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 149
    invoke-virtual {p0}, Ldev/pritam/prism/Studio;->column()Landroid/widget/LinearLayout;

    move-result-object v2

    const v3, -0xd0e01

    invoke-virtual {p0, p1, v1, v3}, Ldev/pritam/prism/Studio;->text(Ljava/lang/String;II)Landroid/widget/TextView;

    move-result-object v1

    invoke-virtual {v2, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    const/16 v1, 0xc

    const v3, -0x524e33

    invoke-virtual {p0, p2, v1, v3}, Ldev/pritam/prism/Studio;->text(Ljava/lang/String;II)Landroid/widget/TextView;

    move-result-object p2

    invoke-virtual {v2, p2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 150
    new-instance p2, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v1, -0x2

    const/high16 v3, 0x3f800000    # 1.0f

    invoke-direct {p2, v4, v1, v3}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    invoke-virtual {v0, v2, p2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 151
    new-instance p2, Landroid/widget/Switch;

    iget-object v1, p0, Ldev/pritam/prism/Studio;->host:Landroid/app/Activity;

    invoke-direct {p2, v1}, Landroid/widget/Switch;-><init>(Landroid/content/Context;)V

    invoke-virtual {p2, p4}, Landroid/widget/Switch;->setChecked(Z)V

    invoke-virtual {p2, p1}, Landroid/widget/Switch;->setContentDescription(Ljava/lang/CharSequence;)V

    .line 152
    const p1, -0x171f01

    invoke-static {p1}, Landroid/content/res/ColorStateList;->valueOf(I)Landroid/content/res/ColorStateList;

    move-result-object p1

    invoke-virtual {p2, p1}, Landroid/widget/Switch;->setThumbTintList(Landroid/content/res/ColorStateList;)V

    .line 153
    new-instance p1, Landroid/content/res/ColorStateList;

    const p4, 0x10100a0

    filled-new-array {p4}, [I

    move-result-object p4

    new-array v1, v4, [I

    filled-new-array {p4, v1}, [[I

    move-result-object p4

    const v1, -0x7da501

    const v2, -0xb8b7a2

    filled-new-array {v1, v2}, [I

    move-result-object v1

    invoke-direct {p1, p4, v1}, Landroid/content/res/ColorStateList;-><init>([[I[I)V

    invoke-virtual {p2, p1}, Landroid/widget/Switch;->setTrackTintList(Landroid/content/res/ColorStateList;)V

    .line 154
    new-instance p1, Ldev/pritam/prism/Studio$$ExternalSyntheticLambda11;

    invoke-direct {p1, p0, p3, p2}, Ldev/pritam/prism/Studio$$ExternalSyntheticLambda11;-><init>(Ldev/pritam/prism/Studio;ILandroid/widget/Switch;)V

    invoke-virtual {p2, p1}, Landroid/widget/Switch;->setOnCheckedChangeListener(Landroid/widget/CompoundButton$OnCheckedChangeListener;)V

    .line 160
    invoke-virtual {v0, p2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    new-instance p1, Ldev/pritam/prism/Studio$$ExternalSyntheticLambda12;

    invoke-direct {p1, p2}, Ldev/pritam/prism/Studio$$ExternalSyntheticLambda12;-><init>(Landroid/widget/Switch;)V

    invoke-virtual {v0, p1}, Landroid/widget/LinearLayout;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    iget-object p1, p0, Ldev/pritam/prism/Studio;->page:Landroid/widget/LinearLayout;

    invoke-virtual {p1, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 161
    return-void
.end method
