.class public Lcom/ottogi/dutymaker/Chrome;
.super Landroid/webkit/WebChromeClient;

.field act:Lcom/ottogi/dutymaker/MainActivity;

.method public constructor <init>(Lcom/ottogi/dutymaker/MainActivity;)V
    .locals 0
    invoke-direct {p0}, Landroid/webkit/WebChromeClient;-><init>()V
    iput-object p1, p0, Lcom/ottogi/dutymaker/Chrome;->act:Lcom/ottogi/dutymaker/MainActivity;
    return-void
.end method

.method public onShowFileChooser(Landroid/webkit/WebView;Landroid/webkit/ValueCallback;Landroid/webkit/WebChromeClient$FileChooserParams;)Z
    .locals 4
    iget-object v0, p0, Lcom/ottogi/dutymaker/Chrome;->act:Lcom/ottogi/dutymaker/MainActivity;
    iget-object v1, v0, Lcom/ottogi/dutymaker/MainActivity;->cb:Landroid/webkit/ValueCallback;
    if-eqz v1, :nocb
    const/4 v2, 0x0
    invoke-interface {v1, v2}, Landroid/webkit/ValueCallback;->onReceiveValue(Ljava/lang/Object;)V
    :nocb
    iput-object p2, v0, Lcom/ottogi/dutymaker/MainActivity;->cb:Landroid/webkit/ValueCallback;
    new-instance v1, Landroid/content/Intent;
    const-string v2, "android.intent.action.GET_CONTENT"
    invoke-direct {v1, v2}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V
    const-string v2, "android.intent.category.OPENABLE"
    invoke-virtual {v1, v2}, Landroid/content/Intent;->addCategory(Ljava/lang/String;)Landroid/content/Intent;
    const-string v2, "*/*"
    invoke-virtual {v1, v2}, Landroid/content/Intent;->setType(Ljava/lang/String;)Landroid/content/Intent;
    const/16 v2, 0x2a
    :try_start
    invoke-virtual {v0, v1, v2}, Lcom/ottogi/dutymaker/MainActivity;->startActivityForResult(Landroid/content/Intent;I)V
    :try_end
    .catch Ljava/lang/Exception; {:try_start .. :try_end} :err
    const/4 v3, 0x1
    return v3
    :err
    const/4 v3, 0x0
    iput-object v3, v0, Lcom/ottogi/dutymaker/MainActivity;->cb:Landroid/webkit/ValueCallback;
    return v3
.end method
