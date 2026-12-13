.class public Lorg/ifaa/android/manager/XiaomiIfaaConn;
.super Ljava/lang/Object;
.source "XiaomiIfaaConn.java"

# interfaces
.implements Landroid/content/ServiceConnection;


# instance fields
.field private final mMgr:Lorg/ifaa/android/manager/IFAAManagerFactory$IFAAManagerOplus;


# direct methods
.method public constructor <init>(Lorg/ifaa/android/manager/IFAAManagerFactory$IFAAManagerOplus;)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lorg/ifaa/android/manager/XiaomiIfaaConn;->mMgr:Lorg/ifaa/android/manager/IFAAManagerFactory$IFAAManagerOplus;

    return-void
.end method


# virtual methods
.method public onServiceConnected(Landroid/content/ComponentName;Landroid/os/IBinder;)V
    .locals 2

    invoke-static {p2}, Lorg/ifaa/aidl/manager/IfaaManagerService$Stub;->asInterface(Landroid/os/IBinder;)Lorg/ifaa/aidl/manager/IfaaManagerService;
    move-result-object v0

    iget-object v1, p0, Lorg/ifaa/android/manager/XiaomiIfaaConn;->mMgr:Lorg/ifaa/android/manager/IFAAManagerFactory$IFAAManagerOplus;

    invoke-virtual {v1, v0}, Lorg/ifaa/android/manager/IFAAManagerFactory$IFAAManagerOplus;->setService(Lorg/ifaa/aidl/manager/IfaaManagerService;)V

    return-void
.end method

.method public onServiceDisconnected(Landroid/content/ComponentName;)V
    .locals 2

    iget-object v1, p0, Lorg/ifaa/android/manager/XiaomiIfaaConn;->mMgr:Lorg/ifaa/android/manager/IFAAManagerFactory$IFAAManagerOplus;

    const/4 v0, 0x0

    invoke-virtual {v1, v0}, Lorg/ifaa/android/manager/IFAAManagerFactory$IFAAManagerOplus;->setService(Lorg/ifaa/aidl/manager/IfaaManagerService;)V

    return-void
.end method
