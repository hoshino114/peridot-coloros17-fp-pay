.class public abstract Lorg/ifaa/android/manager/IFAAManagerV4;
.super Lorg/ifaa/android/manager/IFAAManagerV3;
.source "IFAAManagerV4.java"


# direct methods
.method public constructor <init>()V
    .registers 1

    .line 7
    invoke-direct {p0}, Lorg/ifaa/android/manager/IFAAManagerV3;-><init>()V

    return-void
.end method


# virtual methods
.method public abstract getEnabled(I)I
.end method

.method public abstract getIDList(I)[I
.end method

.method public getVersion()I
    .registers 2

    .line 37
    const/4 v0, 0x4

    return v0
.end method
