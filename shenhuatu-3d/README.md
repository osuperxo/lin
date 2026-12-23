# 深化图 3D 模型 · 跨平台查看包

同一套网页同时支持 **Android** 和 **iPhone**，不需要安装 App。

- 普通查看：使用 `model.glb`（WebGL），Android / iOS 浏览器都可以。
- 手机 AR：
  - Android：WebXR / Google Scene Viewer，使用 `model.glb`；
  - iPhone：AR Quick Look，使用 `model.usdz`（页面已通过 `ios-src` 指定）。

## 文件

| 文件 | 用途 |
|---|---|
| `index.html` | 查看器页面（中文界面，含 AR 按钮） |
| `model-viewer.min.js` | 本地打包的 `<model-viewer>` 4.4.0，不依赖外部 CDN |
| `model.glb` | 跨平台主模型（17 个网格，约 11 MB） |
| `model.usdz` | iPhone AR Quick Look 用模型 |
| `preview.png` | 加载时显示的预览图 |

模型内容：去掉了 `04_外饰面板` 和 `01_砖墙`。

## 方式一：电脑/手机局域网查看（最快）

在 `viewer` 目录执行：

```bash
./start.sh
# 或者：python3 -m http.server 8080 --bind 0.0.0.0
```

- 电脑：访问 `http://localhost:8080`
- 手机：和电脑连同一个 Wi-Fi，访问脚本打印的 `http://<电脑IP>:8080`

注意：HTTP 页面只能**查看**；iOS 的 AR Quick Look 和 Android 的 WebXR 通常要求 **HTTPS**。
局域网 HTTP 下如果 AR 按钮不可用，属于浏览器安全限制，不是模型问题。

## 方式二：发布成 HTTPS 链接（推荐，发给别人也能看）

把整个 `viewer` 文件夹上传到任意支持 HTTPS 的静态托管即可：

- Cloudflare Pages / Netlify / Vercel / GitHub Pages
- 或自己服务器上的 nginx / caddy（套 HTTPS 证书）

上传后访问 `https://你的域名/`，用手机扫码或直接发链接。
页面已自带 AR 按钮：iPhone 走 Quick Look，Android 走 Scene Viewer / WebXR。

## 方式三：零代码链接

不想自己部署，可以在 Sketchfab 等平台上传 `model.glb`，生成分享链接/二维码，
Android 和 iPhone 都能在浏览器或 App 里查看。

## 关于模型

- 尺寸约 37.4 × 12.4 × 10.1 米（1 单位 = 1 米），页面里看会按比例适配屏幕。
- AR 中默认可双指缩放；真实尺寸较大。
- 材质是基础颜色（原 Blender 文件里的程序化 Noise/Bump 无法转换过来）。

## 部署提示

- `_headers` 给 Netlify / Cloudflare Pages 用，用来给 `.usdz` / `.glb` 返回正确的 MIME 类型；
  其他平台不支持这个文件也没关系，大多数情况下仍能查看，AR 若异常可在宿主平台手动补
  `model/vnd.usdz+zip`。
- 不要直接双击 `index.html` 用 `file://` 打开，浏览器会因安全策略拒绝加载模型，请用 HTTP(S)。
