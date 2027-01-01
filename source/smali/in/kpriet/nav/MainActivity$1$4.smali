.class Lin/kpriet/nav/MainActivity$1$4;
.super Ljava/lang/Object;
.source "MainActivity.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lin/kpriet/nav/MainActivity$1;->onPermissionRequest(Landroid/webkit/PermissionRequest;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$1:Lin/kpriet/nav/MainActivity$1;

.field final synthetic val$r:Landroid/webkit/PermissionRequest;


# direct methods
.method constructor <init>(Lin/kpriet/nav/MainActivity$1;Landroid/webkit/PermissionRequest;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .prologue
    .line 48
    iput-object p1, p0, Lin/kpriet/nav/MainActivity$1$4;->this$1:Lin/kpriet/nav/MainActivity$1;

    iput-object p2, p0, Lin/kpriet/nav/MainActivity$1$4;->val$r:Landroid/webkit/PermissionRequest;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 4

    .prologue
    .line 49
    iget-object v0, p0, Lin/kpriet/nav/MainActivity$1$4;->this$1:Lin/kpriet/nav/MainActivity$1;

    iget-object v0, v0, Lin/kpriet/nav/MainActivity$1;->this$0:Lin/kpriet/nav/MainActivity;

    const-string v1, "android.permission.CAMERA"

    invoke-virtual {v0, v1}, Lin/kpriet/nav/MainActivity;->checkSelfPermission(Ljava/lang/String;)I

    move-result v0

    if-nez v0, :cond_0

    iget-object v0, p0, Lin/kpriet/nav/MainActivity$1$4;->val$r:Landroid/webkit/PermissionRequest;

    iget-object v1, p0, Lin/kpriet/nav/MainActivity$1$4;->val$r:Landroid/webkit/PermissionRequest;

    invoke-virtual {v1}, Landroid/webkit/PermissionRequest;->getResources()[Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/webkit/PermissionRequest;->grant([Ljava/lang/String;)V

    .line 51
    :goto_0
    return-void

    .line 50
    :cond_0
    iget-object v0, p0, Lin/kpriet/nav/MainActivity$1$4;->this$1:Lin/kpriet/nav/MainActivity$1;

    iget-object v0, v0, Lin/kpriet/nav/MainActivity$1;->this$0:Lin/kpriet/nav/MainActivity;

    iget-object v1, p0, Lin/kpriet/nav/MainActivity$1$4;->val$r:Landroid/webkit/PermissionRequest;

    invoke-static {v0, v1}, Lin/kpriet/nav/MainActivity;->access$002(Lin/kpriet/nav/MainActivity;Landroid/webkit/PermissionRequest;)Landroid/webkit/PermissionRequest;

    iget-object v0, p0, Lin/kpriet/nav/MainActivity$1$4;->this$1:Lin/kpriet/nav/MainActivity$1;

    iget-object v0, v0, Lin/kpriet/nav/MainActivity$1;->this$0:Lin/kpriet/nav/MainActivity;

    const/4 v1, 0x1

    new-array v1, v1, [Ljava/lang/String;

    const/4 v2, 0x0

    const-string v3, "android.permission.CAMERA"

    aput-object v3, v1, v2

    const/4 v2, 0x2

    invoke-virtual {v0, v1, v2}, Lin/kpriet/nav/MainActivity;->requestPermissions([Ljava/lang/String;I)V

    goto :goto_0
.end method
