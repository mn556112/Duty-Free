.class public Lcom/ottogi/dutymaker/BackCb;
.super Ljava/lang/Object;
.implements Landroid/webkit/ValueCallback;

.field act:Lcom/ottogi/dutymaker/MainActivity;

.method public constructor <init>(Lcom/ottogi/dutymaker/MainActivity;)V
    .locals 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V
    iput-object p1, p0, Lcom/ottogi/dutymaker/BackCb;->act:Lcom/ottogi/dutymaker/MainActivity;
    return-void
.end method

.method public onReceiveValue(Ljava/lang/Object;)V
    .locals 2
    const-string v0, "true"
    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result v0
    if-nez v0, :end
    iget-object v1, p0, Lcom/ottogi/dutymaker/BackCb;->act:Lcom/ottogi/dutymaker/MainActivity;
    invoke-virtual {v1}, Lcom/ottogi/dutymaker/MainActivity;->finish()V
    :end
    return-void
.end method
