.class public Lorg/ifaa/android/manager/IFAAManagerFactory;
.super Ljava/lang/Object;
.source "IFAAManagerFactory.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lorg/ifaa/android/manager/IFAAManagerFactory$IFAAManagerOplus;
    }
.end annotation


# static fields
.field public static final TAG:Ljava/lang/String; = "IFAAManagerFactory"

.field private static sFAAManager:Lorg/ifaa/android/manager/IFAAManager;


# direct methods
.method public constructor <init>()V
    .registers 1

    .line 36
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static getIFAAManager(Landroid/content/Context;I)Lorg/ifaa/android/manager/IFAAManager;
    .registers 3
    .param p0, "context"    # Landroid/content/Context;
    .param p1, "authType"    # I

    .line 42
    const/4 v0, 0x1

    if-ne p1, v0, :cond_11

    .line 43
    sget-object v0, Lorg/ifaa/android/manager/IFAAManagerFactory;->sFAAManager:Lorg/ifaa/android/manager/IFAAManager;

    if-nez v0, :cond_e

    .line 44
    new-instance v0, Lorg/ifaa/android/manager/IFAAManagerFactory$IFAAManagerOplus;

    invoke-direct {v0, p0}, Lorg/ifaa/android/manager/IFAAManagerFactory$IFAAManagerOplus;-><init>(Landroid/content/Context;)V

    sput-object v0, Lorg/ifaa/android/manager/IFAAManagerFactory;->sFAAManager:Lorg/ifaa/android/manager/IFAAManager;

    .line 46
    :cond_e
    sget-object v0, Lorg/ifaa/android/manager/IFAAManagerFactory;->sFAAManager:Lorg/ifaa/android/manager/IFAAManager;

    return-object v0

    .line 48
    :cond_11
    const/4 v0, 0x0

    return-object v0
.end method
