.class Lin/kpriet/nav/MainActivity$1;
.super Landroid/webkit/WebChromeClient;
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


# direct methods
.method constructor <init>(Lin/kpriet/nav/MainActivity;)V
    .locals 0

    .prologue
    .line 35
    iput-object p1, p0, Lin/kpriet/nav/MainActivity$1;->this$0:Lin/kpriet/nav/MainActivity;

    invoke-direct {p0}, Landroid/webkit/WebChromeClient;-><init>()V

    return-void
.end method


# virtual methods
.method public onJsPrompt(Landroid/webkit/WebView;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Landroid/webkit/JsPromptResult;)Z
    .locals 4

    .prologue
    .line 37
    new-instance v0, Landroid/widget/EditText;

    iget-object v1, p0, Lin/kpriet/nav/MainActivity$1;->this$0:Lin/kpriet/nav/MainActivity;

    invoke-direct {v0, v1}, Landroid/widget/EditText;-><init>(Landroid/content/Context;)V

    .line 38
    const/16 v1, 0x2002

    invoke-virtual {v0, v1}, Landroid/widget/EditText;->setInputType(I)V

    .line 39
    invoke-virtual {v0, p4}, Landroid/widget/EditText;->setText(Ljava/lang/CharSequence;)V

    .line 40
    new-instance v1, Landroid/app/AlertDialog$Builder;

    iget-object v2, p0, Lin/kpriet/nav/MainActivity$1;->this$0:Lin/kpriet/nav/MainActivity;

    invoke-direct {v1, v2}, Landroid/app/AlertDialog$Builder;-><init>(Landroid/content/Context;)V

    invoke-virtual {v1, p3}, Landroid/app/AlertDialog$Builder;->setMessage(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    move-result-object v1

    invoke-virtual {v1, v0}, Landroid/app/AlertDialog$Builder;->setView(Landroid/view/View;)Landroid/app/AlertDialog$Builder;

    move-result-object v1

    const-string v2, "OK"

    new-instance v3, Lin/kpriet/nav/MainActivity$1$3;

    invoke-direct {v3, p0, p5, v0}, Lin/kpriet/nav/MainActivity$1$3;-><init>(Lin/kpriet/nav/MainActivity$1;Landroid/webkit/JsPromptResult;Landroid/widget/EditText;)V

    .line 41
    invoke-virtual {v1, v2, v3}, Landroid/app/AlertDialog$Builder;->setPositiveButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object v0

    const-string v1, "Cancel"

    new-instance v2, Lin/kpriet/nav/MainActivity$1$2;

    invoke-direct {v2, p0, p5}, Lin/kpriet/nav/MainActivity$1$2;-><init>(Lin/kpriet/nav/MainActivity$1;Landroid/webkit/JsPromptResult;)V

    .line 42
    invoke-virtual {v0, v1, v2}, Landroid/app/AlertDialog$Builder;->setNegativeButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object v0

    new-instance v1, Lin/kpriet/nav/MainActivity$1$1;

    invoke-direct {v1, p0, p5}, Lin/kpriet/nav/MainActivity$1$1;-><init>(Lin/kpriet/nav/MainActivity$1;Landroid/webkit/JsPromptResult;)V

    .line 43
    invoke-virtual {v0, v1}, Landroid/app/AlertDialog$Builder;->setOnCancelListener(Landroid/content/DialogInterface$OnCancelListener;)Landroid/app/AlertDialog$Builder;

    move-result-object v0

    .line 44
    invoke-virtual {v0}, Landroid/app/AlertDialog$Builder;->show()Landroid/app/AlertDialog;

    .line 45
    const/4 v0, 0x1

    return v0
.end method

.method public onPermissionRequest(Landroid/webkit/PermissionRequest;)V
    .locals 2

    .prologue
    .line 48
    iget-object v0, p0, Lin/kpriet/nav/MainActivity$1;->this$0:Lin/kpriet/nav/MainActivity;

    new-instance v1, Lin/kpriet/nav/MainActivity$1$4;

    invoke-direct {v1, p0, p1}, Lin/kpriet/nav/MainActivity$1$4;-><init>(Lin/kpriet/nav/MainActivity$1;Landroid/webkit/PermissionRequest;)V

    invoke-virtual {v0, v1}, Lin/kpriet/nav/MainActivity;->runOnUiThread(Ljava/lang/Runnable;)V

    .line 52
    return-void
.end method
