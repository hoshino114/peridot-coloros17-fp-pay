.class Lorg/ifaa/aidl/manager/IfaaManagerService$Stub$Proxy;
.super Ljava/lang/Object;
.source "IfaaManagerService.java"

# interfaces
.implements Lorg/ifaa/aidl/manager/IfaaManagerService;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lorg/ifaa/aidl/manager/IfaaManagerService$Stub;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0xa
    name = "Proxy"
.end annotation


# static fields
.field public static sDefaultImpl:Lorg/ifaa/aidl/manager/IfaaManagerService;


# instance fields
.field private mRemote:Landroid/os/IBinder;


# direct methods
.method constructor <init>(Landroid/os/IBinder;)V
    .registers 2

    .line 190
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 191
    iput-object p1, p0, Lorg/ifaa/aidl/manager/IfaaManagerService$Stub$Proxy;->mRemote:Landroid/os/IBinder;

    return-void
.end method


# virtual methods
.method public asBinder()Landroid/os/IBinder;
    .registers 1

    .line 195
    iget-object p0, p0, Lorg/ifaa/aidl/manager/IfaaManagerService$Stub$Proxy;->mRemote:Landroid/os/IBinder;

    return-object p0
.end method

.method public getDeviceModel()Ljava/lang/String;
    .registers 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 244
    invoke-static {}, Landroid/os/Parcel;->obtain()Landroid/os/Parcel;

    move-result-object v0

    .line 245
    invoke-static {}, Landroid/os/Parcel;->obtain()Landroid/os/Parcel;

    move-result-object v1

    :try_start_8
    const-string v2, "org.ifaa.aidl.manager.IfaaManagerService"

    .line 248
    invoke-virtual {v0, v2}, Landroid/os/Parcel;->writeInterfaceToken(Ljava/lang/String;)V

    .line 249
    iget-object p0, p0, Lorg/ifaa/aidl/manager/IfaaManagerService$Stub$Proxy;->mRemote:Landroid/os/IBinder;

    const/4 v2, 0x3

    const/4 v3, 0x0

    invoke-interface {p0, v2, v0, v1, v3}, Landroid/os/IBinder;->transact(ILandroid/os/Parcel;Landroid/os/Parcel;I)Z

    move-result p0

    if-nez p0, :cond_2c

    .line 250
    invoke-static {}, Lorg/ifaa/aidl/manager/IfaaManagerService$Stub;->getDefaultImpl()Lorg/ifaa/aidl/manager/IfaaManagerService;

    move-result-object p0

    if-eqz p0, :cond_2c

    .line 251
    invoke-static {}, Lorg/ifaa/aidl/manager/IfaaManagerService$Stub;->getDefaultImpl()Lorg/ifaa/aidl/manager/IfaaManagerService;

    move-result-object p0

    invoke-interface {p0}, Lorg/ifaa/aidl/manager/IfaaManagerService;->getDeviceModel()Ljava/lang/String;

    move-result-object p0
    :try_end_25
    .catchall {:try_start_8 .. :try_end_25} :catchall_3a

    .line 257
    invoke-virtual {v1}, Landroid/os/Parcel;->recycle()V

    .line 258
    invoke-virtual {v0}, Landroid/os/Parcel;->recycle()V

    return-object p0

    .line 253
    :cond_2c
    :try_start_2c
    invoke-virtual {v1}, Landroid/os/Parcel;->readException()V

    .line 254
    invoke-virtual {v1}, Landroid/os/Parcel;->readString()Ljava/lang/String;

    move-result-object p0
    :try_end_33
    .catchall {:try_start_2c .. :try_end_33} :catchall_3a

    .line 257
    invoke-virtual {v1}, Landroid/os/Parcel;->recycle()V

    .line 258
    invoke-virtual {v0}, Landroid/os/Parcel;->recycle()V

    return-object p0

    :catchall_3a
    move-exception p0

    .line 257
    invoke-virtual {v1}, Landroid/os/Parcel;->recycle()V

    .line 258
    invoke-virtual {v0}, Landroid/os/Parcel;->recycle()V

    .line 259
    throw p0
.end method

.method public getEnabled(I)I
    .registers 6
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 349
    invoke-static {}, Landroid/os/Parcel;->obtain()Landroid/os/Parcel;

    move-result-object v0

    .line 350
    invoke-static {}, Landroid/os/Parcel;->obtain()Landroid/os/Parcel;

    move-result-object v1

    :try_start_8
    const-string v2, "org.ifaa.aidl.manager.IfaaManagerService"

    .line 353
    invoke-virtual {v0, v2}, Landroid/os/Parcel;->writeInterfaceToken(Ljava/lang/String;)V

    .line 354
    invoke-virtual {v0, p1}, Landroid/os/Parcel;->writeInt(I)V

    .line 355
    iget-object p0, p0, Lorg/ifaa/aidl/manager/IfaaManagerService$Stub$Proxy;->mRemote:Landroid/os/IBinder;

    const/16 v2, 0x8

    const/4 v3, 0x0

    invoke-interface {p0, v2, v0, v1, v3}, Landroid/os/IBinder;->transact(ILandroid/os/Parcel;Landroid/os/Parcel;I)Z

    move-result p0

    if-nez p0, :cond_30

    .line 356
    invoke-static {}, Lorg/ifaa/aidl/manager/IfaaManagerService$Stub;->getDefaultImpl()Lorg/ifaa/aidl/manager/IfaaManagerService;

    move-result-object p0

    if-eqz p0, :cond_30

    .line 357
    invoke-static {}, Lorg/ifaa/aidl/manager/IfaaManagerService$Stub;->getDefaultImpl()Lorg/ifaa/aidl/manager/IfaaManagerService;

    move-result-object p0

    invoke-interface {p0, p1}, Lorg/ifaa/aidl/manager/IfaaManagerService;->getEnabled(I)I

    move-result p0
    :try_end_29
    .catchall {:try_start_8 .. :try_end_29} :catchall_3e

    .line 363
    invoke-virtual {v1}, Landroid/os/Parcel;->recycle()V

    .line 364
    invoke-virtual {v0}, Landroid/os/Parcel;->recycle()V

    return p0

    .line 359
    :cond_30
    :try_start_30
    invoke-virtual {v1}, Landroid/os/Parcel;->readException()V

    .line 360
    invoke-virtual {v1}, Landroid/os/Parcel;->readInt()I

    move-result p0
    :try_end_37
    .catchall {:try_start_30 .. :try_end_37} :catchall_3e

    .line 363
    invoke-virtual {v1}, Landroid/os/Parcel;->recycle()V

    .line 364
    invoke-virtual {v0}, Landroid/os/Parcel;->recycle()V

    return p0

    :catchall_3e
    move-exception p0

    .line 363
    invoke-virtual {v1}, Landroid/os/Parcel;->recycle()V

    .line 364
    invoke-virtual {v0}, Landroid/os/Parcel;->recycle()V

    .line 365
    throw p0
.end method

.method public getExtInfo(ILjava/lang/String;)Ljava/lang/String;
    .registers 7
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 306
    invoke-static {}, Landroid/os/Parcel;->obtain()Landroid/os/Parcel;

    move-result-object v0

    .line 307
    invoke-static {}, Landroid/os/Parcel;->obtain()Landroid/os/Parcel;

    move-result-object v1

    :try_start_8
    const-string v2, "org.ifaa.aidl.manager.IfaaManagerService"

    .line 310
    invoke-virtual {v0, v2}, Landroid/os/Parcel;->writeInterfaceToken(Ljava/lang/String;)V

    .line 311
    invoke-virtual {v0, p1}, Landroid/os/Parcel;->writeInt(I)V

    .line 312
    invoke-virtual {v0, p2}, Landroid/os/Parcel;->writeString(Ljava/lang/String;)V

    .line 313
    iget-object p0, p0, Lorg/ifaa/aidl/manager/IfaaManagerService$Stub$Proxy;->mRemote:Landroid/os/IBinder;

    const/4 v2, 0x6

    const/4 v3, 0x0

    invoke-interface {p0, v2, v0, v1, v3}, Landroid/os/IBinder;->transact(ILandroid/os/Parcel;Landroid/os/Parcel;I)Z

    move-result p0

    if-nez p0, :cond_32

    .line 314
    invoke-static {}, Lorg/ifaa/aidl/manager/IfaaManagerService$Stub;->getDefaultImpl()Lorg/ifaa/aidl/manager/IfaaManagerService;

    move-result-object p0

    if-eqz p0, :cond_32

    .line 315
    invoke-static {}, Lorg/ifaa/aidl/manager/IfaaManagerService$Stub;->getDefaultImpl()Lorg/ifaa/aidl/manager/IfaaManagerService;

    move-result-object p0

    invoke-interface {p0, p1, p2}, Lorg/ifaa/aidl/manager/IfaaManagerService;->getExtInfo(ILjava/lang/String;)Ljava/lang/String;

    move-result-object p0
    :try_end_2b
    .catchall {:try_start_8 .. :try_end_2b} :catchall_40

    .line 321
    invoke-virtual {v1}, Landroid/os/Parcel;->recycle()V

    .line 322
    invoke-virtual {v0}, Landroid/os/Parcel;->recycle()V

    return-object p0

    .line 317
    :cond_32
    :try_start_32
    invoke-virtual {v1}, Landroid/os/Parcel;->readException()V

    .line 318
    invoke-virtual {v1}, Landroid/os/Parcel;->readString()Ljava/lang/String;

    move-result-object p0
    :try_end_39
    .catchall {:try_start_32 .. :try_end_39} :catchall_40

    .line 321
    invoke-virtual {v1}, Landroid/os/Parcel;->recycle()V

    .line 322
    invoke-virtual {v0}, Landroid/os/Parcel;->recycle()V

    return-object p0

    :catchall_40
    move-exception p0

    .line 321
    invoke-virtual {v1}, Landroid/os/Parcel;->recycle()V

    .line 322
    invoke-virtual {v0}, Landroid/os/Parcel;->recycle()V

    .line 323
    throw p0
.end method

.method public getIDList(I)[I
    .registers 6
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 370
    invoke-static {}, Landroid/os/Parcel;->obtain()Landroid/os/Parcel;

    move-result-object v0

    .line 371
    invoke-static {}, Landroid/os/Parcel;->obtain()Landroid/os/Parcel;

    move-result-object v1

    :try_start_8
    const-string v2, "org.ifaa.aidl.manager.IfaaManagerService"

    .line 374
    invoke-virtual {v0, v2}, Landroid/os/Parcel;->writeInterfaceToken(Ljava/lang/String;)V

    .line 375
    invoke-virtual {v0, p1}, Landroid/os/Parcel;->writeInt(I)V

    .line 376
    iget-object p0, p0, Lorg/ifaa/aidl/manager/IfaaManagerService$Stub$Proxy;->mRemote:Landroid/os/IBinder;

    const/16 v2, 0x9

    const/4 v3, 0x0

    invoke-interface {p0, v2, v0, v1, v3}, Landroid/os/IBinder;->transact(ILandroid/os/Parcel;Landroid/os/Parcel;I)Z

    move-result p0

    if-nez p0, :cond_30

    .line 377
    invoke-static {}, Lorg/ifaa/aidl/manager/IfaaManagerService$Stub;->getDefaultImpl()Lorg/ifaa/aidl/manager/IfaaManagerService;

    move-result-object p0

    if-eqz p0, :cond_30

    .line 378
    invoke-static {}, Lorg/ifaa/aidl/manager/IfaaManagerService$Stub;->getDefaultImpl()Lorg/ifaa/aidl/manager/IfaaManagerService;

    move-result-object p0

    invoke-interface {p0, p1}, Lorg/ifaa/aidl/manager/IfaaManagerService;->getIDList(I)[I

    move-result-object p0
    :try_end_29
    .catchall {:try_start_8 .. :try_end_29} :catchall_3e

    .line 384
    invoke-virtual {v1}, Landroid/os/Parcel;->recycle()V

    .line 385
    invoke-virtual {v0}, Landroid/os/Parcel;->recycle()V

    return-object p0

    .line 380
    :cond_30
    :try_start_30
    invoke-virtual {v1}, Landroid/os/Parcel;->readException()V

    .line 381
    invoke-virtual {v1}, Landroid/os/Parcel;->createIntArray()[I

    move-result-object p0
    :try_end_37
    .catchall {:try_start_30 .. :try_end_37} :catchall_3e

    .line 384
    invoke-virtual {v1}, Landroid/os/Parcel;->recycle()V

    .line 385
    invoke-virtual {v0}, Landroid/os/Parcel;->recycle()V

    return-object p0

    :catchall_3e
    move-exception p0

    .line 384
    invoke-virtual {v1}, Landroid/os/Parcel;->recycle()V

    .line 385
    invoke-virtual {v0}, Landroid/os/Parcel;->recycle()V

    .line 386
    throw p0
.end method

.method public getInterfaceDescriptor()Ljava/lang/String;
    .registers 1

    const-string p0, "org.ifaa.aidl.manager.IfaaManagerService"

    return-object p0
.end method

.method public getSupportBIOTypes()I
    .registers 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 203
    invoke-static {}, Landroid/os/Parcel;->obtain()Landroid/os/Parcel;

    move-result-object v0

    .line 204
    invoke-static {}, Landroid/os/Parcel;->obtain()Landroid/os/Parcel;

    move-result-object v1

    :try_start_8
    const-string v2, "org.ifaa.aidl.manager.IfaaManagerService"

    .line 207
    invoke-virtual {v0, v2}, Landroid/os/Parcel;->writeInterfaceToken(Ljava/lang/String;)V

    .line 208
    iget-object p0, p0, Lorg/ifaa/aidl/manager/IfaaManagerService$Stub$Proxy;->mRemote:Landroid/os/IBinder;

    const/4 v2, 0x1

    const/4 v3, 0x0

    invoke-interface {p0, v2, v0, v1, v3}, Landroid/os/IBinder;->transact(ILandroid/os/Parcel;Landroid/os/Parcel;I)Z

    move-result p0

    if-nez p0, :cond_2c

    .line 209
    invoke-static {}, Lorg/ifaa/aidl/manager/IfaaManagerService$Stub;->getDefaultImpl()Lorg/ifaa/aidl/manager/IfaaManagerService;

    move-result-object p0

    if-eqz p0, :cond_2c

    .line 210
    invoke-static {}, Lorg/ifaa/aidl/manager/IfaaManagerService$Stub;->getDefaultImpl()Lorg/ifaa/aidl/manager/IfaaManagerService;

    move-result-object p0

    invoke-interface {p0}, Lorg/ifaa/aidl/manager/IfaaManagerService;->getSupportBIOTypes()I

    move-result p0
    :try_end_25
    .catchall {:try_start_8 .. :try_end_25} :catchall_3a

    .line 216
    invoke-virtual {v1}, Landroid/os/Parcel;->recycle()V

    .line 217
    invoke-virtual {v0}, Landroid/os/Parcel;->recycle()V

    return p0

    .line 212
    :cond_2c
    :try_start_2c
    invoke-virtual {v1}, Landroid/os/Parcel;->readException()V

    .line 213
    invoke-virtual {v1}, Landroid/os/Parcel;->readInt()I

    move-result p0
    :try_end_33
    .catchall {:try_start_2c .. :try_end_33} :catchall_3a

    .line 216
    invoke-virtual {v1}, Landroid/os/Parcel;->recycle()V

    .line 217
    invoke-virtual {v0}, Landroid/os/Parcel;->recycle()V

    return p0

    :catchall_3a
    move-exception p0

    .line 216
    invoke-virtual {v1}, Landroid/os/Parcel;->recycle()V

    .line 217
    invoke-virtual {v0}, Landroid/os/Parcel;->recycle()V

    .line 218
    throw p0
.end method

.method public getVersion()I
    .registers 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 286
    invoke-static {}, Landroid/os/Parcel;->obtain()Landroid/os/Parcel;

    move-result-object v0

    .line 287
    invoke-static {}, Landroid/os/Parcel;->obtain()Landroid/os/Parcel;

    move-result-object v1

    :try_start_8
    const-string v2, "org.ifaa.aidl.manager.IfaaManagerService"

    .line 290
    invoke-virtual {v0, v2}, Landroid/os/Parcel;->writeInterfaceToken(Ljava/lang/String;)V

    .line 291
    iget-object p0, p0, Lorg/ifaa/aidl/manager/IfaaManagerService$Stub$Proxy;->mRemote:Landroid/os/IBinder;

    const/4 v2, 0x5

    const/4 v3, 0x0

    invoke-interface {p0, v2, v0, v1, v3}, Landroid/os/IBinder;->transact(ILandroid/os/Parcel;Landroid/os/Parcel;I)Z

    move-result p0

    if-nez p0, :cond_2c

    .line 292
    invoke-static {}, Lorg/ifaa/aidl/manager/IfaaManagerService$Stub;->getDefaultImpl()Lorg/ifaa/aidl/manager/IfaaManagerService;

    move-result-object p0

    if-eqz p0, :cond_2c

    .line 293
    invoke-static {}, Lorg/ifaa/aidl/manager/IfaaManagerService$Stub;->getDefaultImpl()Lorg/ifaa/aidl/manager/IfaaManagerService;

    move-result-object p0

    invoke-interface {p0}, Lorg/ifaa/aidl/manager/IfaaManagerService;->getVersion()I

    move-result p0
    :try_end_25
    .catchall {:try_start_8 .. :try_end_25} :catchall_3a

    .line 299
    invoke-virtual {v1}, Landroid/os/Parcel;->recycle()V

    .line 300
    invoke-virtual {v0}, Landroid/os/Parcel;->recycle()V

    return p0

    .line 295
    :cond_2c
    :try_start_2c
    invoke-virtual {v1}, Landroid/os/Parcel;->readException()V

    .line 296
    invoke-virtual {v1}, Landroid/os/Parcel;->readInt()I

    move-result p0
    :try_end_33
    .catchall {:try_start_2c .. :try_end_33} :catchall_3a

    .line 299
    invoke-virtual {v1}, Landroid/os/Parcel;->recycle()V

    .line 300
    invoke-virtual {v0}, Landroid/os/Parcel;->recycle()V

    return p0

    :catchall_3a
    move-exception p0

    .line 299
    invoke-virtual {v1}, Landroid/os/Parcel;->recycle()V

    .line 300
    invoke-virtual {v0}, Landroid/os/Parcel;->recycle()V

    .line 301
    throw p0
.end method

.method public processCmd([B)[B
    .registers 6
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 264
    invoke-static {}, Landroid/os/Parcel;->obtain()Landroid/os/Parcel;

    move-result-object v0

    .line 265
    invoke-static {}, Landroid/os/Parcel;->obtain()Landroid/os/Parcel;

    move-result-object v1

    :try_start_8
    const-string v2, "org.ifaa.aidl.manager.IfaaManagerService"

    .line 268
    invoke-virtual {v0, v2}, Landroid/os/Parcel;->writeInterfaceToken(Ljava/lang/String;)V

    .line 269
    invoke-virtual {v0, p1}, Landroid/os/Parcel;->writeByteArray([B)V

    .line 270
    iget-object p0, p0, Lorg/ifaa/aidl/manager/IfaaManagerService$Stub$Proxy;->mRemote:Landroid/os/IBinder;

    const/4 v2, 0x4

    const/4 v3, 0x0

    invoke-interface {p0, v2, v0, v1, v3}, Landroid/os/IBinder;->transact(ILandroid/os/Parcel;Landroid/os/Parcel;I)Z

    move-result p0

    if-nez p0, :cond_2f

    .line 271
    invoke-static {}, Lorg/ifaa/aidl/manager/IfaaManagerService$Stub;->getDefaultImpl()Lorg/ifaa/aidl/manager/IfaaManagerService;

    move-result-object p0

    if-eqz p0, :cond_2f

    .line 272
    invoke-static {}, Lorg/ifaa/aidl/manager/IfaaManagerService$Stub;->getDefaultImpl()Lorg/ifaa/aidl/manager/IfaaManagerService;

    move-result-object p0

    invoke-interface {p0, p1}, Lorg/ifaa/aidl/manager/IfaaManagerService;->processCmd([B)[B

    move-result-object p0
    :try_end_28
    .catchall {:try_start_8 .. :try_end_28} :catchall_40

    .line 279
    invoke-virtual {v1}, Landroid/os/Parcel;->recycle()V

    .line 280
    invoke-virtual {v0}, Landroid/os/Parcel;->recycle()V

    return-object p0

    .line 274
    :cond_2f
    :try_start_2f
    invoke-virtual {v1}, Landroid/os/Parcel;->readException()V

    .line 275
    invoke-virtual {v1}, Landroid/os/Parcel;->createByteArray()[B

    move-result-object p0

    .line 276
    invoke-virtual {v1, p1}, Landroid/os/Parcel;->readByteArray([B)V
    :try_end_39
    .catchall {:try_start_2f .. :try_end_39} :catchall_40

    .line 279
    invoke-virtual {v1}, Landroid/os/Parcel;->recycle()V

    .line 280
    invoke-virtual {v0}, Landroid/os/Parcel;->recycle()V

    return-object p0

    :catchall_40
    move-exception p0

    .line 279
    invoke-virtual {v1}, Landroid/os/Parcel;->recycle()V

    .line 280
    invoke-virtual {v0}, Landroid/os/Parcel;->recycle()V

    .line 281
    throw p0
.end method

.method public setExtInfo(ILjava/lang/String;Ljava/lang/String;)V
    .registers 8
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 328
    invoke-static {}, Landroid/os/Parcel;->obtain()Landroid/os/Parcel;

    move-result-object v0

    .line 329
    invoke-static {}, Landroid/os/Parcel;->obtain()Landroid/os/Parcel;

    move-result-object v1

    :try_start_8
    const-string v2, "org.ifaa.aidl.manager.IfaaManagerService"

    .line 331
    invoke-virtual {v0, v2}, Landroid/os/Parcel;->writeInterfaceToken(Ljava/lang/String;)V

    .line 332
    invoke-virtual {v0, p1}, Landroid/os/Parcel;->writeInt(I)V

    .line 333
    invoke-virtual {v0, p2}, Landroid/os/Parcel;->writeString(Ljava/lang/String;)V

    .line 334
    invoke-virtual {v0, p3}, Landroid/os/Parcel;->writeString(Ljava/lang/String;)V

    .line 335
    iget-object p0, p0, Lorg/ifaa/aidl/manager/IfaaManagerService$Stub$Proxy;->mRemote:Landroid/os/IBinder;

    const/4 v2, 0x7

    const/4 v3, 0x0

    invoke-interface {p0, v2, v0, v1, v3}, Landroid/os/IBinder;->transact(ILandroid/os/Parcel;Landroid/os/Parcel;I)Z

    move-result p0

    if-nez p0, :cond_34

    .line 336
    invoke-static {}, Lorg/ifaa/aidl/manager/IfaaManagerService$Stub;->getDefaultImpl()Lorg/ifaa/aidl/manager/IfaaManagerService;

    move-result-object p0

    if-eqz p0, :cond_34

    .line 337
    invoke-static {}, Lorg/ifaa/aidl/manager/IfaaManagerService$Stub;->getDefaultImpl()Lorg/ifaa/aidl/manager/IfaaManagerService;

    move-result-object p0

    invoke-interface {p0, p1, p2, p3}, Lorg/ifaa/aidl/manager/IfaaManagerService;->setExtInfo(ILjava/lang/String;Ljava/lang/String;)V
    :try_end_2d
    .catchall {:try_start_8 .. :try_end_2d} :catchall_3e

    .line 343
    invoke-virtual {v1}, Landroid/os/Parcel;->recycle()V

    .line 344
    invoke-virtual {v0}, Landroid/os/Parcel;->recycle()V

    return-void

    .line 340
    :cond_34
    :try_start_34
    invoke-virtual {v1}, Landroid/os/Parcel;->readException()V
    :try_end_37
    .catchall {:try_start_34 .. :try_end_37} :catchall_3e

    .line 343
    invoke-virtual {v1}, Landroid/os/Parcel;->recycle()V

    .line 344
    invoke-virtual {v0}, Landroid/os/Parcel;->recycle()V

    return-void

    :catchall_3e
    move-exception p0

    .line 343
    invoke-virtual {v1}, Landroid/os/Parcel;->recycle()V

    .line 344
    invoke-virtual {v0}, Landroid/os/Parcel;->recycle()V

    .line 345
    throw p0
.end method

.method public startBIOManager(I)I
    .registers 6
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 223
    invoke-static {}, Landroid/os/Parcel;->obtain()Landroid/os/Parcel;

    move-result-object v0

    .line 224
    invoke-static {}, Landroid/os/Parcel;->obtain()Landroid/os/Parcel;

    move-result-object v1

    :try_start_8
    const-string v2, "org.ifaa.aidl.manager.IfaaManagerService"

    .line 227
    invoke-virtual {v0, v2}, Landroid/os/Parcel;->writeInterfaceToken(Ljava/lang/String;)V

    .line 228
    invoke-virtual {v0, p1}, Landroid/os/Parcel;->writeInt(I)V

    .line 229
    iget-object p0, p0, Lorg/ifaa/aidl/manager/IfaaManagerService$Stub$Proxy;->mRemote:Landroid/os/IBinder;

    const/4 v2, 0x2

    const/4 v3, 0x0

    invoke-interface {p0, v2, v0, v1, v3}, Landroid/os/IBinder;->transact(ILandroid/os/Parcel;Landroid/os/Parcel;I)Z

    move-result p0

    if-nez p0, :cond_2f

    .line 230
    invoke-static {}, Lorg/ifaa/aidl/manager/IfaaManagerService$Stub;->getDefaultImpl()Lorg/ifaa/aidl/manager/IfaaManagerService;

    move-result-object p0

    if-eqz p0, :cond_2f

    .line 231
    invoke-static {}, Lorg/ifaa/aidl/manager/IfaaManagerService$Stub;->getDefaultImpl()Lorg/ifaa/aidl/manager/IfaaManagerService;

    move-result-object p0

    invoke-interface {p0, p1}, Lorg/ifaa/aidl/manager/IfaaManagerService;->startBIOManager(I)I

    move-result p0
    :try_end_28
    .catchall {:try_start_8 .. :try_end_28} :catchall_3d

    .line 237
    invoke-virtual {v1}, Landroid/os/Parcel;->recycle()V

    .line 238
    invoke-virtual {v0}, Landroid/os/Parcel;->recycle()V

    return p0

    .line 233
    :cond_2f
    :try_start_2f
    invoke-virtual {v1}, Landroid/os/Parcel;->readException()V

    .line 234
    invoke-virtual {v1}, Landroid/os/Parcel;->readInt()I

    move-result p0
    :try_end_36
    .catchall {:try_start_2f .. :try_end_36} :catchall_3d

    .line 237
    invoke-virtual {v1}, Landroid/os/Parcel;->recycle()V

    .line 238
    invoke-virtual {v0}, Landroid/os/Parcel;->recycle()V

    return p0

    :catchall_3d
    move-exception p0

    .line 237
    invoke-virtual {v1}, Landroid/os/Parcel;->recycle()V

    .line 238
    invoke-virtual {v0}, Landroid/os/Parcel;->recycle()V

    .line 239
    throw p0
.end method
