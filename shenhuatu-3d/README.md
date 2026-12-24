# 深化图 3D 模型 · Android / iOS 查看与 AR

![桌面查看](screenshot.png)

![手机查看](screenshot-mobile.png)

![无砖墙骨架](screenshot-nobrick.png)

![手机扫码](qr.png)

## 直接打开

- 外观 / 骨架 / 无砖墙切换（推荐）：<https://osuperxo.github.io/lin/shenhuatu-3d/?v=20261224c>
- 直接进入骨架：<https://osuperxo.github.io/lin/shenhuatu-3d/?v=20261224c&mode=skeleton>
- 直接进入无砖墙：<https://osuperxo.github.io/lin/shenhuatu-3d/?v=20261224c&mode=nobrick>
- 手机扫码打开：`qr.png`（外观）、`qr-skeleton.png`（骨架）、`qr-nobrick.png`（无砖墙）

GitHub Pages 提供 HTTPS。Android Chrome 和 iPhone Safari 都可以直接打开，不需要安装 App。页面右上角可以在「外观 / 骨架 / 无砖墙」之间切换。

## 手机查看与 AR

- 普通查看：页面用 WebGL 加载 `model.glb`，Android / iOS 浏览器均可用；竖屏时建筑较长，可横屏或双指放大。
- Android AR：`webxr` / Google Scene Viewer，使用 `model.glb`。
- iPhone AR：AR Quick Look，使用 `model.usdz`；iPhone 点击页面里的 AR 按钮即可放入实景。
- 三个模式各自都有对应的 USDZ，用于 iPhone AR：
  - 外观：`model.glb` / `model.usdz`
  - 骨架：`model-skeleton.glb` / `model-skeleton.usdz`
  - 无砖墙：`model-nobrick.glb` / `model-nobrick.usdz`

AR 需要手机浏览器支持（Android ARCore / iOS ARKit），并且页面为 HTTPS；本页已使用 HTTPS。

## 模型内容

- 建筑外包约 36.6 × 11.6 m；模型总高约 22.67 m（含下延部分）。
- 8 根 600×800 承重柱和全部砖墙自 `±0.000` 向下延伸 **12,970 mm**，底到绝对标高 `0.000`。
- 12 根 250×300 二次结构柱仍自 `±0.000` 起。
- 外观模式包含压型彩钢瓦、收口板和四角折角板；骨架模式隐藏彩钢瓦和收口，保留砖墙、承重柱、屋面、龙骨和连接件；无砖墙模式再隐藏 `01_砖墙`，用于单独查看 8 根下延承重柱和框架。
- 网页模型是当前 `.blend` 的 GLB 导出；Blender 的程序化 Noise/Bump 不会进入 GLB，网页显示的是基础颜色材质。

## 文件

| 文件 | 用途 |
|---|---|
| `index.html` | 查看器页面（中文界面，含外观/骨架切换和 AR） |
| `model-viewer.min.js` | 本地打包的 `<model-viewer>`，不依赖外部 CDN |
| `model.glb` | 外观模型（约 13 MB） |
| `model.usdz` | 外观模型 iPhone AR Quick Look |
| `model-skeleton.glb` | 骨架模型（约 11 MB） |
| `model-skeleton.usdz` | 骨架模型 iPhone AR Quick Look |
| `model-nobrick.glb` | 无砖墙模型（约 11 MB） |
| `model-nobrick.usdz` | 无砖墙模型 iPhone AR Quick Look |
| `preview.png` / `preview-skeleton.png` / `preview-nobrick.png` | 加载时显示的海报 |
| `qr.png` / `qr-skeleton.png` / `qr-nobrick.png` | 手机扫码入口 |
| `start.sh` | 本地 HTTP 预览脚本 |

## 本地预览

```bash
./start.sh
# 或
python3 -m http.server 8080 --bind 0.0.0.0
```

浏览器访问 `http://localhost:8080`。手机和电脑在同一局域网时，用脚本打印出的局域网地址访问。HTTP 下可以查看模型，但 AR 功能受浏览器安全限制；正式查看请使用上面的 HTTPS 链接。

## 部署说明

- 静态页面已推送到 `osuperxo/lin` 仓库的 `shenhuatu-3d/` 目录，由 GitHub Pages 从 `main` 根目录发布。
- `.glb` / `.usdz` 由 GitHub Pages 返回 `model/gltf-binary`、`model/vnd.usdz+zip`。
- 更新文件后 GitHub Pages 需要几十秒到几分钟构建；若手机仍看到旧版，强制刷新或加 `?v=日期` 再打开。
