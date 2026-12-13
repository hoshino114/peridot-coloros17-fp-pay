.class public abstract Lorg/ifaa/aidl/manager/IfaaManagerService$Stub;
.super Landroid/os/Binder;
.source "IfaaManagerService.java"

# interfaces
.implements Lorg/ifaa/aidl/manager/IfaaManagerService;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lorg/ifaa/aidl/manager/IfaaManagerService;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x409
    name = "Stub"
.end annotation

.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lorg/ifaa/aidl/manager/IfaaManagerService$Stub$Proxy;
    }
.end annotation


# static fields
.field private static final DESCRIPTOR:Ljava/lang/String; = "org.ifaa.aidl.manager.IfaaManagerService"

.field static final TRANSACTION_getDeviceModel:I = 0x3

.field static final TRANSACTION_getEnabled:I = 0x8

.field static final TRANSACTION_getExtInfo:I = 0x6

.field static final TRANSACTION_getIDList:I = 0x9

.field static final TRANSACTION_getSupportBIOTypes:I = 0x1

.field static final TRANSACTION_getVersion:I = 0x5

.field static final TRANSACTION_processCmd:I = 0x4

.field static final TRANSACTION_setExtInfo:I = 0x7

.field static final TRANSACTION_startBIOManager:I = 0x2


# direct methods
.method public constructor <init>()V
    .registers 2

    .line 58
    invoke-direct {p0}, Landroid/os/Binder;-><init>()V

    const-string v0, "org.ifaa.aidl.manager.IfaaManagerService"

    .line 59
    invoke-virtual {p0, p0, v0}, Lorg/ifaa/aidl/manager/IfaaManagerService$Stub;->attachInterface(Landroid/os/IInterface;Ljava/lang/String;)V

    return-void
.end method

.method public static asInterface(Landroid/os/IBinder;)Lorg/ifaa/aidl/manager/IfaaManagerService;
    .registers 3

    if-nez p0, :cond_4

    const/4 p0, 0x0

    return-object p0

    :cond_4
    const-string v0, "org.ifaa.aidl.manager.IfaaManagerService"

    .line 70
    invoke-interface {p0, v0}, Landroid/os/IBinder;->queryLocalInterface(Ljava/lang/String;)Landroid/os/IInterface;

    move-result-object v0

    if-eqz v0, :cond_13

    .line 71
    instance-of v1, v0, Lorg/ifaa/aidl/manager/IfaaManagerService;

    if-eqz v1, :cond_13

    .line 72
    check-cast v0, Lorg/ifaa/aidl/manager/IfaaManagerService;

    return-object v0

    .line 74
    :cond_13
    new-instance v0, Lorg/ifaa/aidl/manager/IfaaManagerService$Stub$Proxy;

    invoke-direct {v0, p0}, Lorg/ifaa/aidl/manager/IfaaManagerService$Stub$Proxy;-><init>(Landroid/os/IBinder;)V

    return-object v0
.end method

.method public static getDefaultImpl()Lorg/ifaa/aidl/manager/IfaaManagerService;
    .registers 1

    .line 414
    sget-object v0, Lorg/ifaa/aidl/manager/IfaaManagerService$Stub$Proxy;->sDefaultImpl:Lorg/ifaa/aidl/manager/IfaaManagerService;

    return-object v0
.end method

.method public static setDefaultImpl(Lorg/ifaa/aidl/manager/IfaaManagerService;)Z
    .registers 2

    .line 404
    sget-object v0, Lorg/ifaa/aidl/manager/IfaaManagerService$Stub$Proxy;->sDefaultImpl:Lorg/ifaa/aidl/manager/IfaaManagerService;

    if-nez v0, :cond_c

    if-eqz p0, :cond_a

    .line 408
    sput-object p0, Lorg/ifaa/aidl/manager/IfaaManagerService$Stub$Proxy;->sDefaultImpl:Lorg/ifaa/aidl/manager/IfaaManagerService;

    const/4 p0, 0x1

    return p0

    :cond_a
    const/4 p0, 0x0

    return p0

    .line 405
    :cond_c
    new-instance p0, Ljava/lang/IllegalStateException;

    const-string v0, "setDefaultImpl() called twice"

    invoke-direct {p0, v0}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p0
.end method


# virtual methods
.method public asBinder()Landroid/os/IBinder;
    .registers 1

    return-object p0
.end method

.method public onTransact(ILandroid/os/Parcel;Landroid/os/Parcel;I)Z
    .registers 8
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    const v0, 0x5f4e5446

    const/4 v1, 0x1

    const-string v2, "org.ifaa.aidl.manager.IfaaManagerService"

    if-eq p1, v0, :cond_b1

    packed-switch p1, :pswitch_data_b6

    .line 182
    invoke-super {p0, p1, p2, p3, p4}, Landroid/os/Binder;->onTransact(ILandroid/os/Parcel;Landroid/os/Parcel;I)Z

    move-result p0

    return p0

    .line 172
    :pswitch_10
    invoke-virtual {p2, v2}, Landroid/os/Parcel;->enforceInterface(Ljava/lang/String;)V

    .line 174
    invoke-virtual {p2}, Landroid/os/Parcel;->readInt()I

    move-result p1

    .line 175
    invoke-virtual {p0, p1}, Lorg/ifaa/aidl/manager/IfaaManagerService$Stub;->getIDList(I)[I

    move-result-object p0

    .line 176
    invoke-virtual {p3}, Landroid/os/Parcel;->writeNoException()V

    .line 177
    invoke-virtual {p3, p0}, Landroid/os/Parcel;->writeIntArray([I)V

    return v1

    .line 162
    :pswitch_22
    invoke-virtual {p2, v2}, Landroid/os/Parcel;->enforceInterface(Ljava/lang/String;)V

    .line 164
    invoke-virtual {p2}, Landroid/os/Parcel;->readInt()I

    move-result p1

    .line 165
    invoke-virtual {p0, p1}, Lorg/ifaa/aidl/manager/IfaaManagerService$Stub;->getEnabled(I)I

    move-result p0

    .line 166
    invoke-virtual {p3}, Landroid/os/Parcel;->writeNoException()V

    .line 167
    invoke-virtual {p3, p0}, Landroid/os/Parcel;->writeInt(I)V

    return v1

    .line 149
    :pswitch_34
    invoke-virtual {p2, v2}, Landroid/os/Parcel;->enforceInterface(Ljava/lang/String;)V

    .line 151
    invoke-virtual {p2}, Landroid/os/Parcel;->readInt()I

    move-result p1

    .line 153
    invoke-virtual {p2}, Landroid/os/Parcel;->readString()Ljava/lang/String;

    move-result-object p4

    .line 155
    invoke-virtual {p2}, Landroid/os/Parcel;->readString()Ljava/lang/String;

    move-result-object p2

    .line 156
    invoke-virtual {p0, p1, p4, p2}, Lorg/ifaa/aidl/manager/IfaaManagerService$Stub;->setExtInfo(ILjava/lang/String;Ljava/lang/String;)V

    .line 157
    invoke-virtual {p3}, Landroid/os/Parcel;->writeNoException()V

    return v1

    .line 137
    :pswitch_4a
    invoke-virtual {p2, v2}, Landroid/os/Parcel;->enforceInterface(Ljava/lang/String;)V

    .line 139
    invoke-virtual {p2}, Landroid/os/Parcel;->readInt()I

    move-result p1

    .line 141
    invoke-virtual {p2}, Landroid/os/Parcel;->readString()Ljava/lang/String;

    move-result-object p2

    .line 142
    invoke-virtual {p0, p1, p2}, Lorg/ifaa/aidl/manager/IfaaManagerService$Stub;->getExtInfo(ILjava/lang/String;)Ljava/lang/String;

    move-result-object p0

    .line 143
    invoke-virtual {p3}, Landroid/os/Parcel;->writeNoException()V

    .line 144
    invoke-virtual {p3, p0}, Landroid/os/Parcel;->writeString(Ljava/lang/String;)V

    return v1

    .line 129
    :pswitch_60
    invoke-virtual {p2, v2}, Landroid/os/Parcel;->enforceInterface(Ljava/lang/String;)V

    .line 130
    invoke-virtual {p0}, Lorg/ifaa/aidl/manager/IfaaManagerService$Stub;->getVersion()I

    move-result p0

    .line 131
    invoke-virtual {p3}, Landroid/os/Parcel;->writeNoException()V

    .line 132
    invoke-virtual {p3, p0}, Landroid/os/Parcel;->writeInt(I)V

    return v1

    .line 118
    :pswitch_6e
    invoke-virtual {p2, v2}, Landroid/os/Parcel;->enforceInterface(Ljava/lang/String;)V

    .line 120
    invoke-virtual {p2}, Landroid/os/Parcel;->createByteArray()[B

    move-result-object p1

    .line 121
    invoke-virtual {p0, p1}, Lorg/ifaa/aidl/manager/IfaaManagerService$Stub;->processCmd([B)[B

    move-result-object p0

    .line 122
    invoke-virtual {p3}, Landroid/os/Parcel;->writeNoException()V

    .line 123
    invoke-virtual {p3, p0}, Landroid/os/Parcel;->writeByteArray([B)V

    .line 124
    invoke-virtual {p3, p1}, Landroid/os/Parcel;->writeByteArray([B)V

    return v1

    .line 110
    :pswitch_83
    invoke-virtual {p2, v2}, Landroid/os/Parcel;->enforceInterface(Ljava/lang/String;)V

    .line 111
    invoke-virtual {p0}, Lorg/ifaa/aidl/manager/IfaaManagerService$Stub;->getDeviceModel()Ljava/lang/String;

    move-result-object p0

    .line 112
    invoke-virtual {p3}, Landroid/os/Parcel;->writeNoException()V

    .line 113
    invoke-virtual {p3, p0}, Landroid/os/Parcel;->writeString(Ljava/lang/String;)V

    return v1

    .line 100
    :pswitch_91
    invoke-virtual {p2, v2}, Landroid/os/Parcel;->enforceInterface(Ljava/lang/String;)V

    .line 102
    invoke-virtual {p2}, Landroid/os/Parcel;->readInt()I

    move-result p1

    .line 103
    invoke-virtual {p0, p1}, Lorg/ifaa/aidl/manager/IfaaManagerService$Stub;->startBIOManager(I)I

    move-result p0

    .line 104
    invoke-virtual {p3}, Landroid/os/Parcel;->writeNoException()V

    .line 105
    invoke-virtual {p3, p0}, Landroid/os/Parcel;->writeInt(I)V

    return v1

    .line 92
    :pswitch_a3
    invoke-virtual {p2, v2}, Landroid/os/Parcel;->enforceInterface(Ljava/lang/String;)V

    .line 93
    invoke-virtual {p0}, Lorg/ifaa/aidl/manager/IfaaManagerService$Stub;->getSupportBIOTypes()I

    move-result p0

    .line 94
    invoke-virtual {p3}, Landroid/os/Parcel;->writeNoException()V

    .line 95
    invoke-virtual {p3, p0}, Landroid/os/Parcel;->writeInt(I)V

    return v1

    .line 87
    :cond_b1
    invoke-virtual {p3, v2}, Landroid/os/Parcel;->writeString(Ljava/lang/String;)V

    return v1

    nop

    :pswitch_data_b6
    .packed-switch 0x1
        :pswitch_a3
        :pswitch_91
        :pswitch_83
        :pswitch_6e
        :pswitch_60
        :pswitch_4a
        :pswitch_34
        :pswitch_22
        :pswitch_10
    .end packed-switch
.end method
