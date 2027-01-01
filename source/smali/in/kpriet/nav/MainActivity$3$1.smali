.class Lin/kpriet/nav/MainActivity$3$1;
.super Ljava/lang/Object;
.source "MainActivity.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lin/kpriet/nav/MainActivity$3;->startGps()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$1:Lin/kpriet/nav/MainActivity$3;


# direct methods
.method constructor <init>(Lin/kpriet/nav/MainActivity$3;)V
    .locals 0

    .prologue
    .line 70
    iput-object p1, p0, Lin/kpriet/nav/MainActivity$3$1;->this$1:Lin/kpriet/nav/MainActivity$3;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 5

    .prologue
    const/4 v4, 0x1

    .line 71
    iget-object v0, p0, Lin/kpriet/nav/MainActivity$3$1;->this$1:Lin/kpriet/nav/MainActivity$3;

    iget-object v0, v0, Lin/kpriet/nav/MainActivity$3;->this$0:Lin/kpriet/nav/MainActivity;

    invoke-static {v0, v4}, Lin/kpriet/nav/MainActivity;->access$102(Lin/kpriet/nav/MainActivity;Z)Z

    .line 72
    iget-object v0, p0, Lin/kpriet/nav/MainActivity$3$1;->this$1:Lin/kpriet/nav/MainActivity$3;

    iget-object v0, v0, Lin/kpriet/nav/MainActivity$3;->this$0:Lin/kpriet/nav/MainActivity;

    invoke-static {v0}, Lin/kpriet/nav/MainActivity;->access$200(Lin/kpriet/nav/MainActivity;)Z

    move-result v0

    if-eqz v0, :cond_1

    iget-object v0, p0, Lin/kpriet/nav/MainActivity$3$1;->this$1:Lin/kpriet/nav/MainActivity$3;

    iget-object v0, v0, Lin/kpriet/nav/MainActivity$3;->this$0:Lin/kpriet/nav/MainActivity;

    invoke-static {v0}, Lin/kpriet/nav/MainActivity;->access$300(Lin/kpriet/nav/MainActivity;)Z

    move-result v0

    if-nez v0, :cond_0

    iget-object v0, p0, Lin/kpriet/nav/MainActivity$3$1;->this$1:Lin/kpriet/nav/MainActivity$3;

    iget-object v0, v0, Lin/kpriet/nav/MainActivity$3;->this$0:Lin/kpriet/nav/MainActivity;

    invoke-static {v0}, Lin/kpriet/nav/MainActivity;->access$400(Lin/kpriet/nav/MainActivity;)Z

    move-result v0

    if-eqz v0, :cond_1

    :cond_0
    iget-object v0, p0, Lin/kpriet/nav/MainActivity$3$1;->this$1:Lin/kpriet/nav/MainActivity$3;

    iget-object v0, v0, Lin/kpriet/nav/MainActivity$3;->this$0:Lin/kpriet/nav/MainActivity;

    invoke-static {v0}, Lin/kpriet/nav/MainActivity;->access$500(Lin/kpriet/nav/MainActivity;)V

    .line 76
    :goto_0
    return-void

    .line 73
    :cond_1
    iget-object v0, p0, Lin/kpriet/nav/MainActivity$3$1;->this$1:Lin/kpriet/nav/MainActivity$3;

    iget-object v0, v0, Lin/kpriet/nav/MainActivity$3;->this$0:Lin/kpriet/nav/MainActivity;

    invoke-static {v0, v4}, Lin/kpriet/nav/MainActivity;->access$402(Lin/kpriet/nav/MainActivity;Z)Z

    .line 74
    iget-object v0, p0, Lin/kpriet/nav/MainActivity$3$1;->this$1:Lin/kpriet/nav/MainActivity$3;

    iget-object v0, v0, Lin/kpriet/nav/MainActivity$3;->this$0:Lin/kpriet/nav/MainActivity;

    const/4 v1, 0x3

    new-array v1, v1, [Ljava/lang/String;

    const/4 v2, 0x0

    const-string v3, "android.permission.ACCESS_FINE_LOCATION"

    aput-object v3, v1, v2

    const-string v2, "android.permission.ACCESS_COARSE_LOCATION"

    aput-object v2, v1, v4

    const/4 v2, 0x2

    const-string v3, "android.permission.ACTIVITY_RECOGNITION"

    aput-object v3, v1, v2

    invoke-virtual {v0, v1, v4}, Lin/kpriet/nav/MainActivity;->requestPermissions([Ljava/lang/String;I)V

    goto :goto_0
.end method
