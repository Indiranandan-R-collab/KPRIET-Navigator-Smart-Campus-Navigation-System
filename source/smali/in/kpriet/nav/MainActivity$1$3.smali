.class Lin/kpriet/nav/MainActivity$1$3;
.super Ljava/lang/Object;
.source "MainActivity.java"

# interfaces
.implements Landroid/content/DialogInterface$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lin/kpriet/nav/MainActivity$1;->onJsPrompt(Landroid/webkit/WebView;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Landroid/webkit/JsPromptResult;)Z
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$1:Lin/kpriet/nav/MainActivity$1;

.field final synthetic val$in:Landroid/widget/EditText;

.field final synthetic val$res:Landroid/webkit/JsPromptResult;


# direct methods
.method constructor <init>(Lin/kpriet/nav/MainActivity$1;Landroid/webkit/JsPromptResult;Landroid/widget/EditText;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .prologue
    .line 41
    iput-object p1, p0, Lin/kpriet/nav/MainActivity$1$3;->this$1:Lin/kpriet/nav/MainActivity$1;

    iput-object p2, p0, Lin/kpriet/nav/MainActivity$1$3;->val$res:Landroid/webkit/JsPromptResult;

    iput-object p3, p0, Lin/kpriet/nav/MainActivity$1$3;->val$in:Landroid/widget/EditText;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/content/DialogInterface;I)V
    .locals 2

    .prologue
    .line 41
    iget-object v0, p0, Lin/kpriet/nav/MainActivity$1$3;->val$res:Landroid/webkit/JsPromptResult;

    iget-object v1, p0, Lin/kpriet/nav/MainActivity$1$3;->val$in:Landroid/widget/EditText;

    invoke-virtual {v1}, Landroid/widget/EditText;->getText()Landroid/text/Editable;

    move-result-object v1

    invoke-interface {v1}, Landroid/text/Editable;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/webkit/JsPromptResult;->confirm(Ljava/lang/String;)V

    return-void
.end method
