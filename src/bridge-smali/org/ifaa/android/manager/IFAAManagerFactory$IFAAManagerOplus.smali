.class public Lorg/ifaa/android/manager/IFAAManagerFactory$IFAAManagerOplus;
.super Lorg/ifaa/android/manager/IFAAManagerV4;
.source "IFAAManagerFactory.java"

# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lorg/ifaa/android/manager/IFAAManagerFactory;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0xa
    name = "IFAAManagerOplus"
.end annotation


# instance fields
.field private mContext:Landroid/content/Context;

.field private mLatch:Ljava/util/concurrent/CountDownLatch;

.field private mService:Lorg/ifaa/aidl/manager/IfaaManagerService;


# direct methods
.method constructor <init>(Landroid/content/Context;)V
    .locals 4
    .param p1, "context"    # Landroid/content/Context;

    invoke-direct {p0}, Lorg/ifaa/android/manager/IFAAManagerV4;-><init>()V

    iput-object p1, p0, Lorg/ifaa/android/manager/IFAAManagerFactory$IFAAManagerOplus;->mContext:Landroid/content/Context;

    new-instance v0, Ljava/util/concurrent/CountDownLatch;
    const/4 v1, 0x1
    invoke-direct {v0, v1}, Ljava/util/concurrent/CountDownLatch;-><init>(I)V
    iput-object v0, p0, Lorg/ifaa/android/manager/IFAAManagerFactory$IFAAManagerOplus;->mLatch:Ljava/util/concurrent/CountDownLatch;

    :try_start_0
    new-instance v0, Landroid/content/Intent;
    const-string v1, "org.ifaa.aidl.manager.IfaaManagerService"
    invoke-direct {v0, v1}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    const-string v1, "org.ifaa.aidl.manager"
    invoke-virtual {v0, v1}, Landroid/content/Intent;->setPackage(Ljava/lang/String;)Landroid/content/Intent;
    move-result-object v0

    new-instance v1, Lorg/ifaa/android/manager/XiaomiIfaaConn;
    invoke-direct {v1, p0}, Lorg/ifaa/android/manager/XiaomiIfaaConn;-><init>(Lorg/ifaa/android/manager/IFAAManagerFactory$IFAAManagerOplus;)V

    const/4 v2, 0x1
    invoke-virtual {p1, v0, v1, v2}, Landroid/content/Context;->bindService(Landroid/content/Intent;Landroid/content/ServiceConnection;I)Z
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception v0
    const-string v0, "XiaomiIfaa"
    const-string v1, "bindService failed"
    invoke-static {v0, v1}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    :goto_0
    return-void
.end method

.method private ensureService()V
    .locals 5

    iget-object v0, p0, Lorg/ifaa/android/manager/IFAAManagerFactory$IFAAManagerOplus;->mService:Lorg/ifaa/aidl/manager/IfaaManagerService;
    if-nez v0, :cond_1

    :try_start_0
    iget-object v0, p0, Lorg/ifaa/android/manager/IFAAManagerFactory$IFAAManagerOplus;->mLatch:Ljava/util/concurrent/CountDownLatch;
    const-wide/16 v1, 0x7d0
    sget-object v3, Ljava/util/concurrent/TimeUnit;->MILLISECONDS:Ljava/util/concurrent/TimeUnit;
    invoke-virtual {v0, v1, v2, v3}, Ljava/util/concurrent/CountDownLatch;->await(JLjava/util/concurrent/TimeUnit;)Z
    :try_end_0
    .catch Ljava/lang/InterruptedException; {:try_start_0 .. :try_end_0} :catch_0

    goto :cond_1

    :catch_0
    move-exception v0
    invoke-static {}, Ljava/lang/Thread;->currentThread()Ljava/lang/Thread;
    move-result-object v0
    invoke-virtual {v0}, Ljava/lang/Thread;->interrupt()V

    :cond_1
    return-void
.end method


# virtual methods
.method public getDeviceModel()Ljava/lang/String;
    .locals 2

    invoke-direct {p0}, Lorg/ifaa/android/manager/IFAAManagerFactory$IFAAManagerOplus;->ensureService()V

    iget-object v0, p0, Lorg/ifaa/android/manager/IFAAManagerFactory$IFAAManagerOplus;->mService:Lorg/ifaa/aidl/manager/IfaaManagerService;
    if-nez v0, :cond_0

    const/4 v1, 0x0
    return-object v1

    :cond_0
    :try_start_0
    invoke-interface {v0}, Lorg/ifaa/aidl/manager/IfaaManagerService;->getDeviceModel()Ljava/lang/String;
    move-result-object v1
    return-object v1
    :try_end_0
    .catch Landroid/os/RemoteException; {:try_start_0 .. :try_end_0} :catch_0

    :catch_0
    move-exception v0
    const/4 v1, 0x0
    return-object v1
.end method

.method public getEnabled(I)I
    .locals 2

    invoke-direct {p0}, Lorg/ifaa/android/manager/IFAAManagerFactory$IFAAManagerOplus;->ensureService()V

    iget-object v0, p0, Lorg/ifaa/android/manager/IFAAManagerFactory$IFAAManagerOplus;->mService:Lorg/ifaa/aidl/manager/IfaaManagerService;
    if-nez v0, :cond_0

    const/4 v1, 0x0
    return v1

    :cond_0
    :try_start_0
    invoke-interface {v0, p1}, Lorg/ifaa/aidl/manager/IfaaManagerService;->getEnabled(I)I
    move-result v1
    return v1
    :try_end_0
    .catch Landroid/os/RemoteException; {:try_start_0 .. :try_end_0} :catch_0

    :catch_0
    move-exception v0
    const/4 v1, 0x0
    return v1
.end method

.method public getExtInfo(ILjava/lang/String;)Ljava/lang/String;
    .locals 2

    invoke-direct {p0}, Lorg/ifaa/android/manager/IFAAManagerFactory$IFAAManagerOplus;->ensureService()V

    iget-object v0, p0, Lorg/ifaa/android/manager/IFAAManagerFactory$IFAAManagerOplus;->mService:Lorg/ifaa/aidl/manager/IfaaManagerService;
    if-nez v0, :cond_0

    const/4 v1, 0x0
    return-object v1

    :cond_0
    :try_start_0
    invoke-interface {v0, p1, p2}, Lorg/ifaa/aidl/manager/IfaaManagerService;->getExtInfo(ILjava/lang/String;)Ljava/lang/String;
    move-result-object v1
    return-object v1
    :try_end_0
    .catch Landroid/os/RemoteException; {:try_start_0 .. :try_end_0} :catch_0

    :catch_0
    move-exception v0
    const/4 v1, 0x0
    return-object v1
.end method

.method public getFingerprintIconDiameter()I
    .locals 1

    const/16 v0, 0x168
    return v0
.end method

.method public getFingerprintIconExternalCircleXY(Ljava/lang/String;)I
    .locals 1

    const/4 v0, 0x0
    return v0
.end method

.method public getIDList(I)[I
    .locals 2

    invoke-direct {p0}, Lorg/ifaa/android/manager/IFAAManagerFactory$IFAAManagerOplus;->ensureService()V

    iget-object v0, p0, Lorg/ifaa/android/manager/IFAAManagerFactory$IFAAManagerOplus;->mService:Lorg/ifaa/aidl/manager/IfaaManagerService;
    if-nez v0, :cond_0

    const/4 v1, 0x0
    return-object v1

    :cond_0
    :try_start_0
    invoke-interface {v0, p1}, Lorg/ifaa/aidl/manager/IfaaManagerService;->getIDList(I)[I
    move-result-object v1
    return-object v1
    :try_end_0
    .catch Landroid/os/RemoteException; {:try_start_0 .. :try_end_0} :catch_0

    :catch_0
    move-exception v0
    const/4 v1, 0x0
    return-object v1
.end method

.method public getSupportBIOTypes(Landroid/content/Context;)I
    .locals 2

    invoke-direct {p0}, Lorg/ifaa/android/manager/IFAAManagerFactory$IFAAManagerOplus;->ensureService()V

    iget-object v0, p0, Lorg/ifaa/android/manager/IFAAManagerFactory$IFAAManagerOplus;->mService:Lorg/ifaa/aidl/manager/IfaaManagerService;
    if-nez v0, :cond_0

    const/4 v1, 0x0
    return v1

    :cond_0
    :try_start_0
    invoke-interface {v0}, Lorg/ifaa/aidl/manager/IfaaManagerService;->getSupportBIOTypes()I
    move-result v1
    return v1
    :try_end_0
    .catch Landroid/os/RemoteException; {:try_start_0 .. :try_end_0} :catch_0

    :catch_0
    move-exception v0
    const/4 v1, 0x0
    return v1
.end method

.method public getVersion()I
    .locals 2

    invoke-direct {p0}, Lorg/ifaa/android/manager/IFAAManagerFactory$IFAAManagerOplus;->ensureService()V

    iget-object v0, p0, Lorg/ifaa/android/manager/IFAAManagerFactory$IFAAManagerOplus;->mService:Lorg/ifaa/aidl/manager/IfaaManagerService;
    if-nez v0, :cond_0

    const/4 v1, 0x4
    return v1

    :cond_0
    :try_start_0
    invoke-interface {v0}, Lorg/ifaa/aidl/manager/IfaaManagerService;->getVersion()I
    move-result v1
    return v1
    :try_end_0
    .catch Landroid/os/RemoteException; {:try_start_0 .. :try_end_0} :catch_0

    :catch_0
    move-exception v0
    const/4 v1, 0x4
    return v1
.end method

.method public processCmd(Landroid/content/Context;[B)[B
    .locals 2

    invoke-direct {p0}, Lorg/ifaa/android/manager/IFAAManagerFactory$IFAAManagerOplus;->ensureService()V

    iget-object v0, p0, Lorg/ifaa/android/manager/IFAAManagerFactory$IFAAManagerOplus;->mService:Lorg/ifaa/aidl/manager/IfaaManagerService;
    if-nez v0, :cond_0

    const/4 v1, 0x0
    return-object v1

    :cond_0
    :try_start_0
    invoke-interface {v0, p2}, Lorg/ifaa/aidl/manager/IfaaManagerService;->processCmd([B)[B
    move-result-object v1
    return-object v1
    :try_end_0
    .catch Landroid/os/RemoteException; {:try_start_0 .. :try_end_0} :catch_0

    :catch_0
    move-exception v0
    const/4 v1, 0x0
    return-object v1
.end method

.method public processCmdV2(Landroid/content/Context;[B)[B
    .locals 2

    invoke-direct {p0}, Lorg/ifaa/android/manager/IFAAManagerFactory$IFAAManagerOplus;->ensureService()V

    iget-object v0, p0, Lorg/ifaa/android/manager/IFAAManagerFactory$IFAAManagerOplus;->mService:Lorg/ifaa/aidl/manager/IfaaManagerService;
    if-nez v0, :cond_0

    const/4 v1, 0x0
    return-object v1

    :cond_0
    :try_start_0
    invoke-interface {v0, p2}, Lorg/ifaa/aidl/manager/IfaaManagerService;->processCmd([B)[B
    move-result-object v1
    return-object v1
    :try_end_0
    .catch Landroid/os/RemoteException; {:try_start_0 .. :try_end_0} :catch_0

    :catch_0
    move-exception v0
    const/4 v1, 0x0
    return-object v1
.end method

.method public setExtInfo(ILjava/lang/String;Ljava/lang/String;)V
    .locals 2

    invoke-direct {p0}, Lorg/ifaa/android/manager/IFAAManagerFactory$IFAAManagerOplus;->ensureService()V

    iget-object v0, p0, Lorg/ifaa/android/manager/IFAAManagerFactory$IFAAManagerOplus;->mService:Lorg/ifaa/aidl/manager/IfaaManagerService;
    if-nez v0, :cond_0

    return-void

    :cond_0
    :try_start_0
    invoke-interface {v0, p1, p2, p3}, Lorg/ifaa/aidl/manager/IfaaManagerService;->setExtInfo(ILjava/lang/String;Ljava/lang/String;)V
    :try_end_0
    .catch Landroid/os/RemoteException; {:try_start_0 .. :try_end_0} :catch_0

    return-void

    :catch_0
    move-exception v0
    return-void
.end method

.method public startBIOManager(Landroid/content/Context;I)I
    .locals 2

    invoke-direct {p0}, Lorg/ifaa/android/manager/IFAAManagerFactory$IFAAManagerOplus;->ensureService()V

    iget-object v0, p0, Lorg/ifaa/android/manager/IFAAManagerFactory$IFAAManagerOplus;->mService:Lorg/ifaa/aidl/manager/IfaaManagerService;
    if-nez v0, :cond_0

    const/4 v1, -0x1
    return v1

    :cond_0
    :try_start_0
    invoke-interface {v0, p2}, Lorg/ifaa/aidl/manager/IfaaManagerService;->startBIOManager(I)I
    move-result v1
    return v1
    :try_end_0
    .catch Landroid/os/RemoteException; {:try_start_0 .. :try_end_0} :catch_0

    :catch_0
    move-exception v0
    const/4 v1, -0x1
    return v1
.end method

.method public setService(Lorg/ifaa/aidl/manager/IfaaManagerService;)V
    .locals 2

    iput-object p1, p0, Lorg/ifaa/android/manager/IFAAManagerFactory$IFAAManagerOplus;->mService:Lorg/ifaa/aidl/manager/IfaaManagerService;

    if-nez p1, :cond_0

    iget-object v0, p0, Lorg/ifaa/android/manager/IFAAManagerFactory$IFAAManagerOplus;->mLatch:Ljava/util/concurrent/CountDownLatch;
    invoke-virtual {v0}, Ljava/util/concurrent/CountDownLatch;->countDown()V

    :cond_0
    return-void
.end method
