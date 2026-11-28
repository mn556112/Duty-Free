.class public Lcom/ottogi/dutymaker/MainActivity;
.super Landroid/app/Activity;

.field public web:Landroid/webkit/WebView;
.field public cb:Landroid/webkit/ValueCallback;

.method public constructor <init>()V
    .locals 0
    invoke-direct {p0}, Landroid/app/Activity;-><init>()V
    return-void
.end method

.method protected onCreate(Landroid/os/Bundle;)V
    .locals 3
    invoke-super {p0, p1}, Landroid/app/Activity;->onCreate(Landroid/os/Bundle;)V
    new-instance v0, Landroid/webkit/WebView;
    invoke-direct {v0, p0}, Landroid/webkit/WebView;-><init>(Landroid/content/Context;)V
    iput-object v0, p0, Lcom/ottogi/dutymaker/MainActivity;->web:Landroid/webkit/WebView;
    invoke-virtual {v0}, Landroid/webkit/WebView;->getSettings()Landroid/webkit/WebSettings;
    move-result-object v1
    const/4 v2, 0x1
    invoke-virtual {v1, v2}, Landroid/webkit/WebSettings;->setJavaScriptEnabled(Z)V
    invoke-virtual {v1, v2}, Landroid/webkit/WebSettings;->setDomStorageEnabled(Z)V
    invoke-virtual {v1, v2}, Landroid/webkit/WebSettings;->setDatabaseEnabled(Z)V
    invoke-virtual {v1, v2}, Landroid/webkit/WebSettings;->setAllowFileAccess(Z)V
    new-instance v1, Lcom/ottogi/dutymaker/Chrome;
    invoke-direct {v1, p0}, Lcom/ottogi/dutymaker/Chrome;-><init>(Lcom/ottogi/dutymaker/MainActivity;)V
    invoke-virtual {v0, v1}, Landroid/webkit/WebView;->setWebChromeClient(Landroid/webkit/WebChromeClient;)V
    new-instance v1, Landroid/webkit/WebViewClient;
    invoke-direct {v1}, Landroid/webkit/WebViewClient;-><init>()V
    invoke-virtual {v0, v1}, Landroid/webkit/WebView;->setWebViewClient(Landroid/webkit/WebViewClient;)V
    new-instance v1, Lcom/ottogi/dutymaker/Bridge;
    invoke-direct {v1, p0}, Lcom/ottogi/dutymaker/Bridge;-><init>(Lcom/ottogi/dutymaker/MainActivity;)V
    const-string v2, "AndroidBridge"
    invoke-virtual {v0, v1, v2}, Landroid/webkit/WebView;->addJavascriptInterface(Ljava/lang/Object;Ljava/lang/String;)V
    invoke-virtual {p0, v0}, Lcom/ottogi/dutymaker/MainActivity;->setContentView(Landroid/view/View;)V
    const-string v1, "file:///android_asset/index.html"
    invoke-virtual {v0, v1}, Landroid/webkit/WebView;->loadUrl(Ljava/lang/String;)V
    return-void
.end method

.method public onBackPressed()V
    .locals 3
    iget-object v0, p0, Lcom/ottogi/dutymaker/MainActivity;->web:Landroid/webkit/WebView;
    const-string v1, "(window.__back?window.__back():false)"
    new-instance v2, Lcom/ottogi/dutymaker/BackCb;
    invoke-direct {v2, p0}, Lcom/ottogi/dutymaker/BackCb;-><init>(Lcom/ottogi/dutymaker/MainActivity;)V
    invoke-virtual {v0, v1, v2}, Landroid/webkit/WebView;->evaluateJavascript(Ljava/lang/String;Landroid/webkit/ValueCallback;)V
    return-void
.end method

.method protected onActivityResult(IILandroid/content/Intent;)V
    .locals 5
    invoke-super {p0, p1, p2, p3}, Landroid/app/Activity;->onActivityResult(IILandroid/content/Intent;)V
    iget-object v0, p0, Lcom/ottogi/dutymaker/MainActivity;->cb:Landroid/webkit/ValueCallback;
    if-eqz v0, :end
    const/4 v1, 0x0
    const/4 v2, -0x1
    if-ne p2, v2, :send
    if-eqz p3, :send
    invoke-virtual {p3}, Landroid/content/Intent;->getData()Landroid/net/Uri;
    move-result-object v3
    if-eqz v3, :send
    const/4 v4, 0x1
    new-array v1, v4, [Landroid/net/Uri;
    const/4 v4, 0x0
    aput-object v3, v1, v4
    :send
    invoke-interface {v0, v1}, Landroid/webkit/ValueCallback;->onReceiveValue(Ljava/lang/Object;)V
    const/4 v1, 0x0
    iput-object v1, p0, Lcom/ottogi/dutymaker/MainActivity;->cb:Landroid/webkit/ValueCallback;
    :end
    return-void
.end method

.method protected onPause()V
    .locals 1
    invoke-super {p0}, Landroid/app/Activity;->onPause()V
    invoke-static {}, Landroid/webkit/CookieManager;->getInstance()Landroid/webkit/CookieManager;
    move-result-object v0
    invoke-virtual {v0}, Landroid/webkit/CookieManager;->flush()V
    return-void
.end method
