.class public Lin/kpriet/nav/MainActivity;
.super Landroid/app/Activity;
.source "MainActivity.java"

# interfaces
.implements Landroid/location/LocationListener;
.implements Landroid/hardware/SensorEventListener;


# static fields
.field private static final GAME_ROTATION:I = 0xf

.field private static final HOST:Ljava/lang/String; = "app.local"

.field private static final PRESSURE:I = 0x6


# instance fields
.field private askedSteps:Z

.field private best:Ljava/lang/String;

.field private bestAcc:F

.field private bestAt:J

.field private camReq:Landroid/webkit/PermissionRequest;

.field private declination:F

.field private gotYaw:Z

.field private hasGame:Z

.field private lastHd:F

.field private lastPress:J

.field private lastStepNs:J

.field private lastTurn:J

.field private lastYaw:F

.field private listening:Z

.field private lpv:F

.field private accArmed:Z

.field private accGrav:F

.field private accNs:J

.field private wkN:I

.field private wkT:J

.field private wkA:J

.field private wkB:J

.field private pressN:I

.field private pressSum:F

.field private prevLpv:F

.field private stepHw:Z

.field private wanted:Z

.field private web:Landroid/webkit/WebView;

.field private yaw:F


# direct methods
.method public constructor <init>()V
    .locals 2

    .prologue
    const/high16 v1, -0x3d3a0000    # -99.0f

    .line 16
    invoke-direct {p0}, Landroid/app/Activity;-><init>()V

    .line 24
    const v0, 0x4479c000    # 999.0f

    iput v0, p0, Lin/kpriet/nav/MainActivity;->bestAcc:F

    .line 25
    const-string v0, ""

    iput-object v0, p0, Lin/kpriet/nav/MainActivity;->best:Ljava/lang/String;

    .line 26
    iput v1, p0, Lin/kpriet/nav/MainActivity;->lastHd:F

    iput v1, p0, Lin/kpriet/nav/MainActivity;->lastYaw:F

    return-void
.end method

.method static synthetic access$002(Lin/kpriet/nav/MainActivity;Landroid/webkit/PermissionRequest;)Landroid/webkit/PermissionRequest;
    .locals 0

    .prologue
    .line 16
    iput-object p1, p0, Lin/kpriet/nav/MainActivity;->camReq:Landroid/webkit/PermissionRequest;

    return-object p1
.end method

.method static synthetic access$102(Lin/kpriet/nav/MainActivity;Z)Z
    .locals 0

    .prologue
    .line 16
    iput-boolean p1, p0, Lin/kpriet/nav/MainActivity;->wanted:Z

    return p1
.end method

.method static synthetic access$200(Lin/kpriet/nav/MainActivity;)Z
    .locals 1

    .prologue
    .line 16
    invoke-direct {p0}, Lin/kpriet/nav/MainActivity;->fine()Z

    move-result v0

    return v0
.end method

.method static synthetic access$300(Lin/kpriet/nav/MainActivity;)Z
    .locals 1

    .prologue
    .line 16
    invoke-direct {p0}, Lin/kpriet/nav/MainActivity;->stepsAllowed()Z

    move-result v0

    return v0
.end method

.method static synthetic access$400(Lin/kpriet/nav/MainActivity;)Z
    .locals 1

    .prologue
    .line 16
    iget-boolean v0, p0, Lin/kpriet/nav/MainActivity;->askedSteps:Z

    return v0
.end method

.method static synthetic access$402(Lin/kpriet/nav/MainActivity;Z)Z
    .locals 0

    .prologue
    .line 16
    iput-boolean p1, p0, Lin/kpriet/nav/MainActivity;->askedSteps:Z

    return p1
.end method

.method static synthetic access$500(Lin/kpriet/nav/MainActivity;)V
    .locals 0

    .prologue
    .line 16
    invoke-direct {p0}, Lin/kpriet/nav/MainActivity;->listen()V

    return-void
.end method

.method private static apart(FF)F
    .locals 2

    .prologue
    .line 181
    sub-float v0, p0, p1

    const/high16 v1, 0x44610000    # 900.0f

    add-float/2addr v0, v1

    const/high16 v1, 0x43b40000    # 360.0f

    rem-float/2addr v0, v1

    const/high16 v1, 0x43340000    # 180.0f

    sub-float/2addr v0, v1

    invoke-static {v0}, Ljava/lang/Math;->abs(F)F

    move-result v0

    return v0
.end method

.method private static azimuth([F)F
    .locals 5

    .prologue
    .line 152
    const/16 v0, 0x9

    new-array v0, v0, [F

    .line 153
    invoke-static {v0, p0}, Landroid/hardware/SensorManager;->getRotationMatrixFromVector([F[F)V

    .line 154
    const/4 v1, 0x1

    aget v1, v0, v1

    const/4 v2, 0x2

    aget v2, v0, v2

    sub-float/2addr v1, v2

    float-to-double v2, v1

    const/4 v1, 0x4

    aget v1, v0, v1

    const/4 v4, 0x5

    aget v0, v0, v4

    sub-float v0, v1, v0

    float-to-double v0, v0

    invoke-static {v2, v3, v0, v1}, Ljava/lang/Math;->atan2(DD)D

    move-result-wide v0

    invoke-static {v0, v1}, Ljava/lang/Math;->toDegrees(D)D

    move-result-wide v0

    double-to-float v0, v0

    return v0
.end method

.method private fine()Z
    .locals 1

    .prologue
    .line 83
    const-string v0, "android.permission.ACCESS_FINE_LOCATION"

    invoke-virtual {p0, v0}, Lin/kpriet/nav/MainActivity;->checkSelfPermission(Ljava/lang/String;)I

    move-result v0

    if-nez v0, :cond_0

    const/4 v0, 0x1

    :goto_0
    return v0

    :cond_0
    const/4 v0, 0x0

    goto :goto_0
.end method

.method private js(Ljava/lang/String;)V
    .locals 2

    .prologue
    .line 85
    iget-object v0, p0, Lin/kpriet/nav/MainActivity;->web:Landroid/webkit/WebView;

    const/4 v1, 0x0

    invoke-virtual {v0, p1, v1}, Landroid/webkit/WebView;->evaluateJavascript(Ljava/lang/String;Landroid/webkit/ValueCallback;)V

    return-void
.end method

.method private listen()V
    .locals 13

    .prologue
    const/4 v12, 0x3

    const/4 v8, 0x0

    const/4 v7, 0x1

    .line 88
    iget-boolean v0, p0, Lin/kpriet/nav/MainActivity;->listening:Z

    if-eqz v0, :cond_1

    .line 106
    :cond_0
    :goto_0
    return-void

    .line 89
    :cond_1
    iput-boolean v7, p0, Lin/kpriet/nav/MainActivity;->listening:Z

    iput-boolean v8, p0, Lin/kpriet/nav/MainActivity;->gotYaw:Z

    const/high16 v0, -0x3d3a0000    # -99.0f

    iput v0, p0, Lin/kpriet/nav/MainActivity;->lastYaw:F

    iput v0, p0, Lin/kpriet/nav/MainActivity;->lastHd:F

    .line 90
    const-string v0, "onSensorReset()"

    invoke-direct {p0, v0}, Lin/kpriet/nav/MainActivity;->js(Ljava/lang/String;)V

    .line 91
    const-string v0, "location"

    invoke-virtual {p0, v0}, Lin/kpriet/nav/MainActivity;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/location/LocationManager;

    .line 92
    const-string v1, "sensor"

    invoke-virtual {p0, v1}, Lin/kpriet/nav/MainActivity;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v1

    move-object v6, v1

    check-cast v6, Landroid/hardware/SensorManager;

    .line 93
    invoke-virtual {v0, p0}, Landroid/location/LocationManager;->removeUpdates(Landroid/location/LocationListener;)V

    .line 94
    invoke-virtual {v6, p0}, Landroid/hardware/SensorManager;->unregisterListener(Landroid/hardware/SensorEventListener;)V

    .line 95
    const-string v1, "gps"

    invoke-virtual {v0, v1}, Landroid/location/LocationManager;->isProviderEnabled(Ljava/lang/String;)Z

    move-result v1

    if-nez v1, :cond_2

    const-string v1, "onGpsError(\'Turn on Location in phone settings, then tap GPS.\')"

    invoke-direct {p0, v1}, Lin/kpriet/nav/MainActivity;->js(Ljava/lang/String;)V

    iput-boolean v8, p0, Lin/kpriet/nav/MainActivity;->listening:Z

    .line 96
    :cond_2
    new-array v10, v12, [Ljava/lang/String;

    const-string v1, "fused"

    aput-object v1, v10, v8

    const-string v1, "gps"

    aput-object v1, v10, v7

    const/4 v1, 0x2

    const-string v2, "network"

    aput-object v2, v10, v1

    array-length v11, v10

    move v9, v8

    :goto_1
    if-ge v9, v11, :cond_4

    aget-object v1, v10, v9

    .line 97
    invoke-virtual {v0}, Landroid/location/LocationManager;->getAllProviders()Ljava/util/List;

    move-result-object v2

    invoke-interface {v2, v1}, Ljava/util/List;->contains(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_3

    invoke-direct {p0, v0, v1}, Lin/kpriet/nav/MainActivity;->preciseUpdates(Landroid/location/LocationManager;Ljava/lang/String;)Z

    move-result v2

    if-nez v2, :cond_3

    const-wide/16 v2, 0x3e8

    const/4 v4, 0x0

    move-object v5, p0

    invoke-virtual/range {v0 .. v5}, Landroid/location/LocationManager;->requestLocationUpdates(Ljava/lang/String;JFLandroid/location/LocationListener;)V

    .line 96
    :cond_3
    add-int/lit8 v1, v9, 0x1

    move v9, v1

    goto :goto_1

    .line 98
    :cond_4
    const/16 v0, 0xf

    invoke-virtual {v6, v0}, Landroid/hardware/SensorManager;->getDefaultSensor(I)Landroid/hardware/Sensor;

    move-result-object v0

    const/16 v1, 0xb

    invoke-virtual {v6, v1}, Landroid/hardware/SensorManager;->getDefaultSensor(I)Landroid/hardware/Sensor;

    move-result-object v1

    .line 99
    if-eqz v0, :cond_7

    if-eqz v1, :cond_7

    invoke-virtual {v6, p0, v0, v7}, Landroid/hardware/SensorManager;->registerListener(Landroid/hardware/SensorEventListener;Landroid/hardware/Sensor;I)Z

    move-result v0

    if-eqz v0, :cond_7

    move v0, v7

    :goto_2
    iput-boolean v0, p0, Lin/kpriet/nav/MainActivity;->hasGame:Z

    .line 100
    if-eqz v1, :cond_5

    invoke-virtual {v6, p0, v1, v7}, Landroid/hardware/SensorManager;->registerListener(Landroid/hardware/SensorEventListener;Landroid/hardware/Sensor;I)Z

    .line 101
    :cond_5
    const/16 v0, 0x12

    invoke-virtual {v6, v0}, Landroid/hardware/SensorManager;->getDefaultSensor(I)Landroid/hardware/Sensor;

    move-result-object v1

    invoke-virtual {v6, v7}, Landroid/hardware/SensorManager;->getDefaultSensor(I)Landroid/hardware/Sensor;

    move-result-object v2

    const/4 v0, 0x6

    invoke-virtual {v6, v0}, Landroid/hardware/SensorManager;->getDefaultSensor(I)Landroid/hardware/Sensor;

    move-result-object v3

    .line 102
    if-eqz v1, :cond_8

    invoke-direct {p0}, Lin/kpriet/nav/MainActivity;->stepsAllowed()Z

    move-result v0

    if-eqz v0, :cond_8

    move v0, v7

    :goto_3
    const/4 v0, 0x0

    iput-boolean v0, p0, Lin/kpriet/nav/MainActivity;->stepHw:Z

    .line 103
    iget-boolean v0, p0, Lin/kpriet/nav/MainActivity;->stepHw:Z

    if-eqz v0, :cond_9

    invoke-virtual {v6, p0, v1, v8}, Landroid/hardware/SensorManager;->registerListener(Landroid/hardware/SensorEventListener;Landroid/hardware/Sensor;I)Z

    .line 105
    :cond_6
    :goto_4
    if-eqz v3, :cond_0

    invoke-virtual {v6, p0, v3, v12}, Landroid/hardware/SensorManager;->registerListener(Landroid/hardware/SensorEventListener;Landroid/hardware/Sensor;I)Z

    goto/16 :goto_0

    :cond_7
    move v0, v8

    .line 99
    goto :goto_2

    :cond_8
    move v0, v8

    .line 102
    goto :goto_3

    .line 104
    :cond_9
    if-eqz v2, :cond_6

    invoke-virtual {v6, p0, v2, v7}, Landroid/hardware/SensorManager;->registerListener(Landroid/hardware/SensorEventListener;Landroid/hardware/Sensor;I)Z

    goto :goto_4
.end method

.method private preciseUpdates(Landroid/location/LocationManager;Ljava/lang/String;)Z
    .locals 10

    .prologue
    const/4 v1, 0x1

    const/4 v0, 0x0

    .line 111
    sget v2, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v3, 0x1f

    if-ge v2, v3, :cond_0

    .line 121
    :goto_0
    return v0

    .line 113
    :cond_0
    :try_start_0
    const-string v2, "android.location.LocationRequest"

    invoke-static {v2}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v2

    const-string v3, "android.location.LocationRequest$Builder"

    invoke-static {v3}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v3

    .line 114
    const/4 v4, 0x1

    new-array v4, v4, [Ljava/lang/Class;

    const/4 v5, 0x0

    sget-object v6, Ljava/lang/Long;->TYPE:Ljava/lang/Class;

    aput-object v6, v4, v5

    invoke-virtual {v3, v4}, Ljava/lang/Class;->getConstructor([Ljava/lang/Class;)Ljava/lang/reflect/Constructor;

    move-result-object v4

    const/4 v5, 0x1

    new-array v5, v5, [Ljava/lang/Object;

    const/4 v6, 0x0

    const-wide/16 v8, 0x3e8

    invoke-static {v8, v9}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v7

    aput-object v7, v5, v6

    invoke-virtual {v4, v5}, Ljava/lang/reflect/Constructor;->newInstance([Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v4

    .line 115
    const-string v5, "setQuality"

    const/4 v6, 0x1

    new-array v6, v6, [Ljava/lang/Class;

    const/4 v7, 0x0

    sget-object v8, Ljava/lang/Integer;->TYPE:Ljava/lang/Class;

    aput-object v8, v6, v7

    invoke-virtual {v3, v5, v6}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v5

    const/4 v6, 0x1

    new-array v6, v6, [Ljava/lang/Object;

    const/4 v7, 0x0

    const/16 v8, 0x64

    invoke-static {v8}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v8

    aput-object v8, v6, v7

    invoke-virtual {v5, v4, v6}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    .line 116
    const-string v5, "build"

    const/4 v6, 0x0

    new-array v6, v6, [Ljava/lang/Class;

    invoke-virtual {v3, v5, v6}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v3

    const/4 v5, 0x0

    new-array v5, v5, [Ljava/lang/Object;

    invoke-virtual {v3, v4, v5}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v3

    .line 117
    const-class v4, Landroid/content/Context;

    const-string v5, "getMainExecutor"

    const/4 v6, 0x0

    new-array v6, v6, [Ljava/lang/Class;

    invoke-virtual {v4, v5, v6}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v4

    const/4 v5, 0x0

    new-array v5, v5, [Ljava/lang/Object;

    invoke-virtual {v4, p0, v5}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v4

    .line 118
    const-class v5, Landroid/location/LocationManager;

    const-string v6, "requestLocationUpdates"

    const/4 v7, 0x4

    new-array v7, v7, [Ljava/lang/Class;

    const/4 v8, 0x0

    const-class v9, Ljava/lang/String;

    aput-object v9, v7, v8

    const/4 v8, 0x1

    aput-object v2, v7, v8

    const/4 v2, 0x2

    const-class v8, Ljava/util/concurrent/Executor;

    aput-object v8, v7, v2

    const/4 v2, 0x3

    const-class v8, Landroid/location/LocationListener;

    aput-object v8, v7, v2

    invoke-virtual {v5, v6, v7}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v2

    const/4 v5, 0x4

    new-array v5, v5, [Ljava/lang/Object;

    const/4 v6, 0x0

    aput-object p2, v5, v6

    const/4 v6, 0x1

    aput-object v3, v5, v6

    const/4 v3, 0x2

    aput-object v4, v5, v3

    const/4 v3, 0x3

    aput-object p0, v5, v3

    .line 119
    invoke-virtual {v2, p1, v5}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    move v0, v1

    .line 120
    goto/16 :goto_0

    .line 121
    :catch_0
    move-exception v1

    goto/16 :goto_0
.end method

.method private step(JJ)V
    .locals 9

    .prologue
    const-wide/32 v6, 0xf4240

    const-wide/16 v2, 0x0

    .line 144
    iget-wide v0, p0, Lin/kpriet/nav/MainActivity;->lastStepNs:J

    sub-long v0, p1, v0

    mul-long v4, p3, v6

    cmp-long v0, v0, v4

    if-gez v0, :cond_0

    iget-wide v0, p0, Lin/kpriet/nav/MainActivity;->lastStepNs:J

    cmp-long v0, p1, v0

    if-ltz v0, :cond_0

    .line 148
    :goto_0
    return-void

    .line 145
    :cond_0
    iput-wide p1, p0, Lin/kpriet/nav/MainActivity;->lastStepNs:J

    .line 146
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtimeNanos()J

    move-result-wide v0

    sub-long/2addr v0, p1

    div-long/2addr v0, v6

    .line 147
    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "onStep("

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    cmp-long v5, v0, v2

    if-ltz v5, :cond_1

    const-wide/16 v6, 0x2710

    cmp-long v5, v0, v6

    if-lez v5, :cond_2

    :cond_1
    move-wide v0, v2

    :cond_2
    invoke-virtual {v4, v0, v1}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ")"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-direct {p0, v0}, Lin/kpriet/nav/MainActivity;->js(Ljava/lang/String;)V

    goto :goto_0
.end method

.method private stepsAllowed()Z
    .locals 2

    .prologue
    .line 84
    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v1, 0x1d

    if-lt v0, v1, :cond_0

    const-string v0, "android.permission.ACTIVITY_RECOGNITION"

    invoke-virtual {p0, v0}, Lin/kpriet/nav/MainActivity;->checkSelfPermission(Ljava/lang/String;)I

    move-result v0

    if-nez v0, :cond_1

    :cond_0
    const/4 v0, 0x1

    :goto_0
    return v0

    :cond_1
    const/4 v0, 0x0

    goto :goto_0
.end method


# virtual methods
.method public onAccuracyChanged(Landroid/hardware/Sensor;I)V
    .locals 0

    .prologue
    .line 182
    return-void
.end method

.method protected onCreate(Landroid/os/Bundle;)V
    .locals 3

    .prologue
    const/4 v2, 0x1

    .line 30
    invoke-super {p0, p1}, Landroid/app/Activity;->onCreate(Landroid/os/Bundle;)V

    .line 31
    new-instance v0, Landroid/webkit/WebView;

    invoke-direct {v0, p0}, Landroid/webkit/WebView;-><init>(Landroid/content/Context;)V

    .line 32
    invoke-virtual {v0}, Landroid/webkit/WebView;->getSettings()Landroid/webkit/WebSettings;

    move-result-object v1

    invoke-virtual {v1, v2}, Landroid/webkit/WebSettings;->setJavaScriptEnabled(Z)V

    .line 33
    invoke-virtual {v0, v2}, Landroid/webkit/WebView;->setKeepScreenOn(Z)V

    .line 34
    invoke-virtual {v0}, Landroid/webkit/WebView;->getSettings()Landroid/webkit/WebSettings;

    move-result-object v1

    invoke-virtual {v1, v2}, Landroid/webkit/WebSettings;->setDomStorageEnabled(Z)V

    .line 35
    new-instance v1, Lin/kpriet/nav/MainActivity$1;

    invoke-direct {v1, p0}, Lin/kpriet/nav/MainActivity$1;-><init>(Lin/kpriet/nav/MainActivity;)V

    invoke-virtual {v0, v1}, Landroid/webkit/WebView;->setWebChromeClient(Landroid/webkit/WebChromeClient;)V

    .line 55
    new-instance v1, Lin/kpriet/nav/MainActivity$2;

    invoke-direct {v1, p0}, Lin/kpriet/nav/MainActivity$2;-><init>(Lin/kpriet/nav/MainActivity;)V

    invoke-virtual {v0, v1}, Landroid/webkit/WebView;->setWebViewClient(Landroid/webkit/WebViewClient;)V

    .line 65
    iput-object v0, p0, Lin/kpriet/nav/MainActivity;->web:Landroid/webkit/WebView;

    .line 66
    new-instance v1, Lin/kpriet/nav/MainActivity$3;

    invoke-direct {v1, p0}, Lin/kpriet/nav/MainActivity$3;-><init>(Lin/kpriet/nav/MainActivity;)V

    const-string v2, "Android"

    invoke-virtual {v0, v1, v2}, Landroid/webkit/WebView;->addJavascriptInterface(Ljava/lang/Object;Ljava/lang/String;)V

    .line 79
    invoke-virtual {p0, v0}, Lin/kpriet/nav/MainActivity;->setContentView(Landroid/view/View;)V

    .line 80
    const-string v1, "https://app.local/index.html"

    invoke-virtual {v0, v1}, Landroid/webkit/WebView;->loadUrl(Ljava/lang/String;)V

    .line 81
    return-void
.end method

.method public onLocationChanged(Landroid/location/Location;)V
    .locals 14

    .prologue
    const-wide/16 v0, 0x0

    const/4 v3, 0x0

    .line 125
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v8

    invoke-virtual {p1}, Landroid/location/Location;->getElapsedRealtimeNanos()J

    move-result-wide v4

    const-wide/32 v6, 0xf4240

    div-long/2addr v4, v6

    sub-long v4, v8, v4

    .line 126
    const-wide/16 v6, 0x1f40

    cmp-long v2, v4, v6

    if-lez v2, :cond_1

    .line 137
    :cond_0
    :goto_0
    return-void

    .line 127
    :cond_1
    cmp-long v2, v4, v0

    if-gez v2, :cond_6

    move-wide v6, v0

    .line 129
    :goto_1
    invoke-virtual {p1}, Landroid/location/Location;->getProvider()Ljava/lang/String;

    move-result-object v10

    .line 130
    iget-wide v0, p0, Lin/kpriet/nav/MainActivity;->bestAt:J

    sub-long v4, v8, v0

    .line 131
    const-string v0, "network"

    invoke-virtual {v0, v10}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    .line 132
    iget-object v0, p0, Lin/kpriet/nav/MainActivity;->best:Ljava/lang/String;

    invoke-virtual {v10, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_2

    if-eqz v1, :cond_4

    const/16 v0, 0x2710

    :goto_2
    int-to-long v12, v0

    cmp-long v0, v4, v12

    if-gez v0, :cond_2

    if-nez v1, :cond_0

    invoke-virtual {p1}, Landroid/location/Location;->getAccuracy()F

    move-result v0

    iget v1, p0, Lin/kpriet/nav/MainActivity;->bestAcc:F

    const v2, 0x3f333333    # 0.7f

    mul-float/2addr v1, v2

    cmpl-float v0, v0, v1

    if-gtz v0, :cond_0

    .line 133
    :cond_2
    iput-object v10, p0, Lin/kpriet/nav/MainActivity;->best:Ljava/lang/String;

    iput-wide v8, p0, Lin/kpriet/nav/MainActivity;->bestAt:J

    invoke-virtual {p1}, Landroid/location/Location;->getAccuracy()F

    move-result v0

    iput v0, p0, Lin/kpriet/nav/MainActivity;->bestAcc:F

    .line 134
    new-instance v0, Landroid/hardware/GeomagneticField;

    invoke-virtual {p1}, Landroid/location/Location;->getLatitude()D

    move-result-wide v4

    double-to-float v1, v4

    invoke-virtual {p1}, Landroid/location/Location;->getLongitude()D

    move-result-wide v4

    double-to-float v2, v4

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v4

    invoke-direct/range {v0 .. v5}, Landroid/hardware/GeomagneticField;-><init>(FFFJ)V

    invoke-virtual {v0}, Landroid/hardware/GeomagneticField;->getDeclination()F

    move-result v0

    iput v0, p0, Lin/kpriet/nav/MainActivity;->declination:F

    .line 135
    sget-object v1, Ljava/util/Locale;->US:Ljava/util/Locale;

    const-string v2, "onLoc(%.8f,%.8f,%.1f,%.0f,%.2f,\'%s\',%d)"

    const/4 v0, 0x7

    new-array v4, v0, [Ljava/lang/Object;

    const/4 v0, 0x0

    invoke-virtual {p1}, Landroid/location/Location;->getLatitude()D

    move-result-wide v8

    invoke-static {v8, v9}, Ljava/lang/Double;->valueOf(D)Ljava/lang/Double;

    move-result-object v5

    aput-object v5, v4, v0

    const/4 v0, 0x1

    invoke-virtual {p1}, Landroid/location/Location;->getLongitude()D

    move-result-wide v8

    invoke-static {v8, v9}, Ljava/lang/Double;->valueOf(D)Ljava/lang/Double;

    move-result-object v5

    aput-object v5, v4, v0

    const/4 v0, 0x2

    .line 136
    invoke-virtual {p1}, Landroid/location/Location;->getAccuracy()F

    move-result v5

    invoke-static {v5}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object v5

    aput-object v5, v4, v0

    const/4 v5, 0x3

    invoke-virtual {p1}, Landroid/location/Location;->hasBearing()Z

    move-result v0

    if-eqz v0, :cond_5

    invoke-virtual {p1}, Landroid/location/Location;->getBearing()F

    move-result v0

    :goto_3
    invoke-static {v0}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object v0

    aput-object v0, v4, v5

    const/4 v0, 0x4

    invoke-virtual {p1}, Landroid/location/Location;->hasSpeed()Z

    move-result v5

    if-eqz v5, :cond_3

    invoke-virtual {p1}, Landroid/location/Location;->getSpeed()F

    move-result v3

    :cond_3
    invoke-static {v3}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object v3

    aput-object v3, v4, v0

    const/4 v0, 0x5

    aput-object v10, v4, v0

    const/4 v0, 0x6

    invoke-static {v6, v7}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v3

    aput-object v3, v4, v0

    .line 135
    invoke-static {v1, v2, v4}, Ljava/lang/String;->format(Ljava/util/Locale;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    invoke-direct {p0, v0}, Lin/kpriet/nav/MainActivity;->js(Ljava/lang/String;)V

    goto/16 :goto_0

    .line 132
    :cond_4
    const/16 v0, 0x9c4

    goto/16 :goto_2

    .line 136
    :cond_5
    const/high16 v0, -0x40800000    # -1.0f

    goto :goto_3

    :cond_6
    move-wide v6, v4

    goto/16 :goto_1
.end method

.method protected onPause()V
    .locals 1

    .prologue
    .line 186
    invoke-super {p0}, Landroid/app/Activity;->onPause()V

    .line 187
    const/4 v0, 0x0

    iput-boolean v0, p0, Lin/kpriet/nav/MainActivity;->listening:Z

    .line 188
    const-string v0, "location"

    invoke-virtual {p0, v0}, Lin/kpriet/nav/MainActivity;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/location/LocationManager;

    invoke-virtual {v0, p0}, Landroid/location/LocationManager;->removeUpdates(Landroid/location/LocationListener;)V

    .line 189
    const-string v0, "sensor"

    invoke-virtual {p0, v0}, Lin/kpriet/nav/MainActivity;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/hardware/SensorManager;

    invoke-virtual {v0, p0}, Landroid/hardware/SensorManager;->unregisterListener(Landroid/hardware/SensorEventListener;)V

    .line 190
    return-void
.end method

.method public onProviderDisabled(Ljava/lang/String;)V
    .locals 0

    .prologue
    .line 139
    return-void
.end method

.method public onProviderEnabled(Ljava/lang/String;)V
    .locals 0

    .prologue
    .line 138
    return-void
.end method

.method public onRequestPermissionsResult(I[Ljava/lang/String;[I)V
    .locals 2

    .prologue
    const/4 v1, 0x0

    .line 193
    const/4 v0, 0x2

    if-ne p1, v0, :cond_2

    .line 194
    iget-object v0, p0, Lin/kpriet/nav/MainActivity;->camReq:Landroid/webkit/PermissionRequest;

    if-eqz v0, :cond_0

    array-length v0, p3

    if-lez v0, :cond_1

    aget v0, p3, v1

    if-nez v0, :cond_1

    iget-object v0, p0, Lin/kpriet/nav/MainActivity;->camReq:Landroid/webkit/PermissionRequest;

    iget-object v1, p0, Lin/kpriet/nav/MainActivity;->camReq:Landroid/webkit/PermissionRequest;

    invoke-virtual {v1}, Landroid/webkit/PermissionRequest;->getResources()[Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/webkit/PermissionRequest;->grant([Ljava/lang/String;)V

    :goto_0
    const/4 v0, 0x0

    iput-object v0, p0, Lin/kpriet/nav/MainActivity;->camReq:Landroid/webkit/PermissionRequest;

    .line 199
    :cond_0
    :goto_1
    return-void

    .line 194
    :cond_1
    iget-object v0, p0, Lin/kpriet/nav/MainActivity;->camReq:Landroid/webkit/PermissionRequest;

    invoke-virtual {v0}, Landroid/webkit/PermissionRequest;->deny()V

    goto :goto_0

    .line 197
    :cond_2
    invoke-direct {p0}, Lin/kpriet/nav/MainActivity;->fine()Z

    move-result v0

    if-eqz v0, :cond_3

    iput-boolean v1, p0, Lin/kpriet/nav/MainActivity;->listening:Z

    invoke-direct {p0}, Lin/kpriet/nav/MainActivity;->listen()V

    goto :goto_1

    .line 198
    :cond_3
    const-string v0, "onGpsError(\'Allow Precise location for this app in phone settings.\')"

    invoke-direct {p0, v0}, Lin/kpriet/nav/MainActivity;->js(Ljava/lang/String;)V

    goto :goto_1
.end method

.method protected onResume()V
    .locals 1

    .prologue
    .line 184
    invoke-super {p0}, Landroid/app/Activity;->onResume()V

    iget-boolean v0, p0, Lin/kpriet/nav/MainActivity;->wanted:Z

    if-eqz v0, :cond_0

    invoke-direct {p0}, Lin/kpriet/nav/MainActivity;->fine()Z

    move-result v0

    if-eqz v0, :cond_0

    invoke-direct {p0}, Lin/kpriet/nav/MainActivity;->listen()V

    :cond_0
    return-void
.end method

.method public onSensorChanged(Landroid/hardware/SensorEvent;)V
    .locals 12

    .prologue
    const/high16 v4, 0x40000000    # 2.0f

    const/high16 v11, 0x3f000000    # 0.5f

    const/4 v10, 0x2

    const/4 v9, 0x1

    const/4 v8, 0x0

    .line 158
    iget-object v0, p1, Landroid/hardware/SensorEvent;->sensor:Landroid/hardware/Sensor;

    invoke-virtual {v0}, Landroid/hardware/Sensor;->getType()I

    move-result v0

    .line 159
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v2

    .line 160
    const/16 v1, 0x12

    if-ne v0, v1, :cond_1

    iget-wide v0, p1, Landroid/hardware/SensorEvent;->timestamp:J

    const-wide/16 v2, 0xfa

    invoke-direct {p0, v0, v1, v2, v3}, Lin/kpriet/nav/MainActivity;->step(JJ)V

    .line 180
    :cond_0
    :goto_0
    return-void

    .line 161
    :cond_1
    if-ne v0, v9, :cond_2

    .line 162
    iget-object v0, p1, Landroid/hardware/SensorEvent;->values:[F

    aget v0, v0, v8

    iget-object v1, p1, Landroid/hardware/SensorEvent;->values:[F

    aget v1, v1, v8

    mul-float/2addr v0, v1

    iget-object v1, p1, Landroid/hardware/SensorEvent;->values:[F

    aget v1, v1, v9

    iget-object v2, p1, Landroid/hardware/SensorEvent;->values:[F

    aget v2, v2, v9

    mul-float/2addr v1, v2

    add-float/2addr v0, v1

    iget-object v1, p1, Landroid/hardware/SensorEvent;->values:[F

    aget v1, v1, v10

    iget-object v2, p1, Landroid/hardware/SensorEvent;->values:[F

    aget v2, v2, v10

    mul-float/2addr v1, v2

    add-float/2addr v0, v1

    float-to-double v0, v0

    invoke-static {v0, v1}, Ljava/lang/Math;->sqrt(D)D

    move-result-wide v0

    double-to-float v0, v0

    iget-wide v1, p1, Landroid/hardware/SensorEvent;->timestamp:J

    invoke-direct {p0, v0, v1, v2}, Lin/kpriet/nav/MainActivity;->accel(FJ)V

    goto/16 :goto_0

    .line 168
    :cond_2
    const/4 v1, 0x6

    if-ne v0, v1, :cond_3

    .line 169
    iget v0, p0, Lin/kpriet/nav/MainActivity;->pressSum:F

    iget-object v1, p1, Landroid/hardware/SensorEvent;->values:[F

    aget v1, v1, v8

    add-float/2addr v0, v1

    iput v0, p0, Lin/kpriet/nav/MainActivity;->pressSum:F

    iget v0, p0, Lin/kpriet/nav/MainActivity;->pressN:I

    add-int/lit8 v0, v0, 0x1

    iput v0, p0, Lin/kpriet/nav/MainActivity;->pressN:I

    .line 170
    iget-wide v0, p0, Lin/kpriet/nav/MainActivity;->lastPress:J

    sub-long v0, v2, v0

    const-wide/16 v4, 0x1f4

    cmp-long v0, v0, v4

    if-ltz v0, :cond_0

    sget-object v0, Ljava/util/Locale;->US:Ljava/util/Locale;

    const-string v1, "onPress(%.3f)"

    new-array v4, v9, [Ljava/lang/Object;

    iget v5, p0, Lin/kpriet/nav/MainActivity;->pressSum:F

    iget v6, p0, Lin/kpriet/nav/MainActivity;->pressN:I

    int-to-float v6, v6

    div-float/2addr v5, v6

    invoke-static {v5}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object v5

    aput-object v5, v4, v8

    invoke-static {v0, v1, v4}, Ljava/lang/String;->format(Ljava/util/Locale;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    invoke-direct {p0, v0}, Lin/kpriet/nav/MainActivity;->js(Ljava/lang/String;)V

    iput-wide v2, p0, Lin/kpriet/nav/MainActivity;->lastPress:J

    const/4 v0, 0x0

    iput v0, p0, Lin/kpriet/nav/MainActivity;->pressSum:F

    iput v8, p0, Lin/kpriet/nav/MainActivity;->pressN:I

    goto/16 :goto_0

    .line 173
    :cond_3
    const/16 v1, 0xf

    if-ne v0, v1, :cond_4

    iget-object v0, p1, Landroid/hardware/SensorEvent;->values:[F

    invoke-static {v0}, Lin/kpriet/nav/MainActivity;->azimuth([F)F

    move-result v0

    iput v0, p0, Lin/kpriet/nav/MainActivity;->yaw:F

    iput-boolean v9, p0, Lin/kpriet/nav/MainActivity;->gotYaw:Z

    goto/16 :goto_0

    .line 174
    :cond_4
    iget-wide v0, p0, Lin/kpriet/nav/MainActivity;->lastTurn:J

    sub-long v0, v2, v0

    const-wide/16 v4, 0x21

    cmp-long v0, v0, v4

    if-ltz v0, :cond_0

    iget-boolean v0, p0, Lin/kpriet/nav/MainActivity;->hasGame:Z

    if-eqz v0, :cond_5

    iget-boolean v0, p0, Lin/kpriet/nav/MainActivity;->gotYaw:Z

    if-eqz v0, :cond_0

    .line 175
    :cond_5
    iget-object v0, p1, Landroid/hardware/SensorEvent;->values:[F

    invoke-static {v0}, Lin/kpriet/nav/MainActivity;->azimuth([F)F

    move-result v0

    iget v1, p0, Lin/kpriet/nav/MainActivity;->declination:F

    add-float/2addr v0, v1

    const/high16 v1, 0x44340000    # 720.0f

    add-float/2addr v0, v1

    const/high16 v1, 0x43b40000    # 360.0f

    rem-float v1, v0, v1

    iget-boolean v0, p0, Lin/kpriet/nav/MainActivity;->hasGame:Z

    if-eqz v0, :cond_7

    iget v0, p0, Lin/kpriet/nav/MainActivity;->yaw:F

    const/high16 v4, 0x44340000    # 720.0f

    add-float/2addr v0, v4

    const/high16 v4, 0x43b40000    # 360.0f

    rem-float/2addr v0, v4

    .line 176
    :goto_1
    iget-wide v4, p0, Lin/kpriet/nav/MainActivity;->lastTurn:J

    sub-long v4, v2, v4

    const-wide/16 v6, 0x12c

    cmp-long v4, v4, v6

    if-gtz v4, :cond_6

    iget v4, p0, Lin/kpriet/nav/MainActivity;->lastHd:F

    invoke-static {v1, v4}, Lin/kpriet/nav/MainActivity;->apart(FF)F

    move-result v4

    cmpl-float v4, v4, v11

    if-gez v4, :cond_6

    iget v4, p0, Lin/kpriet/nav/MainActivity;->lastYaw:F

    invoke-static {v0, v4}, Lin/kpriet/nav/MainActivity;->apart(FF)F

    move-result v4

    cmpl-float v4, v4, v11

    if-ltz v4, :cond_0

    .line 177
    :cond_6
    iput-wide v2, p0, Lin/kpriet/nav/MainActivity;->lastTurn:J

    iput v1, p0, Lin/kpriet/nav/MainActivity;->lastHd:F

    iput v0, p0, Lin/kpriet/nav/MainActivity;->lastYaw:F

    .line 178
    sget-object v2, Ljava/util/Locale;->US:Ljava/util/Locale;

    const-string v3, "onHeading(%.1f,%.1f)"

    new-array v4, v10, [Ljava/lang/Object;

    invoke-static {v1}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object v1

    aput-object v1, v4, v8

    invoke-static {v0}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object v0

    aput-object v0, v4, v9

    invoke-static {v2, v3, v4}, Ljava/lang/String;->format(Ljava/util/Locale;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    invoke-direct {p0, v0}, Lin/kpriet/nav/MainActivity;->js(Ljava/lang/String;)V

    goto/16 :goto_0

    :cond_7
    move v0, v1

    .line 175
    goto :goto_1
.end method

.method public onStatusChanged(Ljava/lang/String;ILandroid/os/Bundle;)V
    .locals 0

    .prologue
    .line 140
    return-void
.end method

.method private accel(FJ)V
    .locals 6

    # v0 = seconds since last sample, kept within 0.001..0.1
    iget-wide v0, p0, Lin/kpriet/nav/MainActivity;->accNs:J
    sub-long v0, p2, v0
    long-to-float v0, v0
    const v1, 0x4e6e6b28    # 1.0E9f
    div-float/2addr v0, v1
    iput-wide p2, p0, Lin/kpriet/nav/MainActivity;->accNs:J
    const v1, 0x3a83126f    # 0.001f
    invoke-static {v0, v1}, Ljava/lang/Math;->max(FF)F
    move-result v0
    const v1, 0x3dcccccd    # 0.1f
    invoke-static {v0, v1}, Ljava/lang/Math;->min(FF)F
    move-result v0

    # v1 = gravity baseline (time constant 1 s), learns this phone's own sensor offset
    iget v1, p0, Lin/kpriet/nav/MainActivity;->accGrav:F
    const/4 v2, 0x0
    cmpl-float v2, v1, v2
    if-nez v2, :have
    const v1, 0x411ce80a    # 9.80665f
    :have
    sub-float v2, p1, v1
    const/high16 v3, 0x3f800000    # 1.0f
    add-float/2addr v3, v0
    div-float v3, v0, v3
    mul-float/2addr v2, v3
    add-float/2addr v1, v2
    iput v1, p0, Lin/kpriet/nav/MainActivity;->accGrav:F

    # v3 = smoothed movement (time constant 40 ms)
    sub-float v2, p1, v1
    iget v3, p0, Lin/kpriet/nav/MainActivity;->lpv:F
    sub-float/2addr v2, v3
    const v4, 0x3d23d70a    # 0.04f
    add-float/2addr v4, v0
    div-float v4, v0, v4
    mul-float/2addr v2, v4
    add-float/2addr v3, v2
    iput v3, p0, Lin/kpriet/nav/MainActivity;->lpv:F

    # re-arm once the movement has fallen back
    const v4, 0x3e4ccccd    # 0.2f
    cmpg-float v4, v3, v4
    if-gez v4, :check
    const/4 v4, 0x1
    iput-boolean v4, p0, Lin/kpriet/nav/MainActivity;->accArmed:Z
    return-void

    :check
    iget-boolean v4, p0, Lin/kpriet/nav/MainActivity;->accArmed:Z
    if-eqz v4, :done
    const v4, 0x3f99999a    # 1.2f
    cmpl-float v4, v3, v4
    if-lez v4, :done
    const/4 v4, 0x0
    iput-boolean v4, p0, Lin/kpriet/nav/MainActivity;->accArmed:Z
    const-wide/16 v4, 0x12c
    invoke-direct {p0, p2, p3}, Lin/kpriet/nav/MainActivity;->walk(J)V
    :done
    return-void
.end method

.method private walk(J)V
    .locals 6
    iget-wide v0, p0, Lin/kpriet/nav/MainActivity;->wkT:J
    sub-long v0, p1, v0
    const-wide/32 v2, 0x11e1a300    # 300 ms
    cmp-long v4, v0, v2
    if-ltz v4, :done
    const-wide/32 v2, 0x4190ab00    # 1100 ms
    cmp-long v4, v0, v2
    if-lez v4, :count
    const/4 v4, 0x0
    iput v4, p0, Lin/kpriet/nav/MainActivity;->wkN:I
    :count
    iput-wide p1, p0, Lin/kpriet/nav/MainActivity;->wkT:J
    iget v0, p0, Lin/kpriet/nav/MainActivity;->wkN:I
    add-int/lit8 v0, v0, 0x1
    iput v0, p0, Lin/kpriet/nav/MainActivity;->wkN:I
    const/4 v1, 0x1
    if-ne v0, v1, :two
    iput-wide p1, p0, Lin/kpriet/nav/MainActivity;->wkA:J
    return-void
    :two
    const/4 v1, 0x2
    if-ne v0, v1, :three
    iput-wide p1, p0, Lin/kpriet/nav/MainActivity;->wkB:J
    return-void
    :three
    const-wide/16 v4, 0x12c
    const/4 v1, 0x3
    if-ne v0, v1, :now
    iget-wide v2, p0, Lin/kpriet/nav/MainActivity;->wkA:J
    invoke-direct {p0, v2, v3, v4, v5}, Lin/kpriet/nav/MainActivity;->step(JJ)V
    iget-wide v2, p0, Lin/kpriet/nav/MainActivity;->wkB:J
    invoke-direct {p0, v2, v3, v4, v5}, Lin/kpriet/nav/MainActivity;->step(JJ)V
    :now
    invoke-direct {p0, p1, p2, v4, v5}, Lin/kpriet/nav/MainActivity;->step(JJ)V
    :done
    return-void
.end method
