.class Lin/kpriet/nav/MainActivity$3;
.super Ljava/lang/Object;
.source "MainActivity.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lin/kpriet/nav/MainActivity;->onCreate(Landroid/os/Bundle;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lin/kpriet/nav/MainActivity;

.field final tts:Landroid/speech/tts/TextToSpeech;


# direct methods
.method constructor <init>(Lin/kpriet/nav/MainActivity;)V
    .locals 3

    .prologue
    .line 66
    iput-object p1, p0, Lin/kpriet/nav/MainActivity$3;->this$0:Lin/kpriet/nav/MainActivity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 67
    new-instance v0, Landroid/speech/tts/TextToSpeech;

    iget-object v1, p0, Lin/kpriet/nav/MainActivity$3;->this$0:Lin/kpriet/nav/MainActivity;

    const/4 v2, 0x0

    invoke-direct {v0, v1, v2}, Landroid/speech/tts/TextToSpeech;-><init>(Landroid/content/Context;Landroid/speech/tts/TextToSpeech$OnInitListener;)V

    iput-object v0, p0, Lin/kpriet/nav/MainActivity$3;->tts:Landroid/speech/tts/TextToSpeech;

    return-void
.end method


# virtual methods
.method public speak(Ljava/lang/String;)V
    .locals 4
    .annotation runtime Landroid/webkit/JavascriptInterface;
    .end annotation

    .prologue
    .line 68
    iget-object v0, p0, Lin/kpriet/nav/MainActivity$3;->tts:Landroid/speech/tts/TextToSpeech;

    const/4 v1, 0x0

    const/4 v2, 0x0

    const-string v3, "nav"

    invoke-virtual {v0, p1, v1, v2, v3}, Landroid/speech/tts/TextToSpeech;->speak(Ljava/lang/CharSequence;ILandroid/os/Bundle;Ljava/lang/String;)I

    return-void
.end method

.method public startGps()V
    .locals 2
    .annotation runtime Landroid/webkit/JavascriptInterface;
    .end annotation

    .prologue
    .line 70
    iget-object v0, p0, Lin/kpriet/nav/MainActivity$3;->this$0:Lin/kpriet/nav/MainActivity;

    new-instance v1, Lin/kpriet/nav/MainActivity$3$1;

    invoke-direct {v1, p0}, Lin/kpriet/nav/MainActivity$3$1;-><init>(Lin/kpriet/nav/MainActivity$3;)V

    invoke-virtual {v0, v1}, Lin/kpriet/nav/MainActivity;->runOnUiThread(Ljava/lang/Runnable;)V

    .line 77
    return-void
.end method
