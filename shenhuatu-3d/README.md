# 深化图 3D 模型 · Android / iOS 查看与 AR

![桌面查看](screenshot.png)

![手机查看](screenshot-mobile.png)

![无砖墙骨架](screenshot-nobrick.png)

![手机扫码](qr.png)

## 直接打开

- 外观 / 骨架 / 无砖墙切换（推荐）：<https://osuperxo.github.io/lin/shenhuatu-3d/?v=20261226l>
- 直接进入骨架：<https://osuperxo.github.io/lin/shenhuatu-3d/?v=20261226l&mode=skeleton>
- 直接进入无砖墙：<https://osuperxo.github.io/lin/shenhuatu-3d/?v=20261226l&mode=nobrick>
- 手机扫码打开：`qr.png`（外观）、`qr-skeleton.png`（骨架）、`qr-nobrick.png`（无砖墙）

GitHub Pages 提供 HTTPS。Android Chrome 和 iPhone Safari 都可以直接打开，不需要安装 App。页面右上角可以在「外观 / 骨架 / 无砖墙」之间切换。

## 手机查看与 AR

- 普通查看：页面用 WebGL 加载 `model-20261226l.glb`，Android / iOS 浏览器均可用；竖屏时建筑较长，可横屏或双指放大。
- Android AR：`webxr` / Google Scene Viewer，使用 `model-20261226l.glb`。
- iPhone AR：AR Quick Look，使用 `model-20261226l.usdz`；iPhone 点击页面里的 AR 按钮即可放入实景。
- 三个模式各自都有对应的 USDZ，用于 iPhone AR：
  - 外观：`model-20261226l.glb` / `model-20261226l.usdz`
  - 骨架：`model-skeleton-20261226l.glb` / `model-skeleton-20261226l.usdz`
  - 无砖墙：`model-nobrick-20261226l.glb` / `model-nobrick-20261226l.usdz`

AR 需要手机浏览器支持（Android ARCore / iOS ARKit），并且页面为 HTTPS；本页已使用 HTTPS。

## 模型内容

- 建筑外包约 36.6 × 11.6 m；女儿墙/顶梁顶约 22.69 m，外饰面板顶约 22.76 m（含下延部分）。
- 8 根 600×800 承重柱和全部砖墙自 `±0.000` 向下延伸 **12,970 mm**，底到绝对标高 `0.000`。
- 屋面以上女儿墙总高 900：下部 600 高砖墙 + 顶部 300 高结构梁，均 300 厚；屋面板下另有一圈 900 高×300 厚的圈梁。
- 最下层埋板处（Z=-0.15）有一圈 300 高×300 厚的底部圈梁，竖向居中于 Z=-0.30~0.00。
- 底部收口板以下的外观面为 100 mm 小瓷砖：四角蓝色带宽 300，其余中间全部白色。
- 16 根 250×300 二次结构柱仍自 `±0.000` 起。
- A/B轴各11根@4m中心向两侧，端部两格各2m；1/4轴各3根（1.8/5.8/9.8，端部两格各1.8m）；总计28根。
- 所有竖管在腰梁中间Z=3.75处居中留20mm缝，每根分2段；最底埋板处不再断开。
- 横管按中心向两边4m排版：A/B每道9段4m+两端0.51m（含0.21m转角悬挑），1/4每道2段4m+两端2.01m（含悬挑）；共300段横管+40角块。
- 连接件数量：埋板112块、L形角码112对、M12拉爆448根、M10对穿螺杆224根、铁角码560组、M8钻尾螺丝2240颗。
- 1/4轴A/B两根承重柱之间均分新增2根/轴二次结构柱，共4根，250×300，与A/B轴二次柱同截面、自±0.000至局部女儿墙顶。
- L码A（埋板-竖骨）：50×200×100×6，L1=200向外，L2=50贴埋板，长度100；左右镜像成对，共112对。
- 埋板4孔改为横向M14×50长圆孔；连接竖管L码的L1开2个M12×100长圆孔；横管L码的L2边开2个横向M14×50长圆孔。上述长圆孔已实际开孔。
- L码B（横管-二次柱）：全部16根二次柱×10道横管，每处上下镜像各一件，共160对/320件；L1=250、L2=80、长180、厚6；L2开2个M14×50长圆孔，每件2根M12×120，共640根；最下一道锚入底圈梁，其余锚入二次柱。
- L码B（横管-承重柱）：A/B长边两角承重柱连接长边横管的L码删除；A/B长边中间4个柱面+1/4短边4个角部柱面，共8个面；上下镜像成对，共80对/160件；每件2根M12×120，共320根，锚入承重柱。
- 骨架四角竖向50×50×5热镀锌方管共4根；从底部-0.15延伸至顶部横管圈并高出50（A轴顶9.738、B轴顶9.438）。
- L码C：四角方管与下部10道横管及顶部横管圈连接，上下各一对50×50×5热镀锌铁角码，每个角部方管两侧墙面均做，共176组；每个面2个M8，共704颗。
- 竖管外侧顶部加一圈50×50×5方管，管顶在竖管顶部往下100，随A/B标高及短边坡度；同下部横管按4m中心排版（A/B 9段4m+两端0.51，1/4 2段4m+两端2.01），共30段+4角块。每个竖管上下各1对50×50×5铁角码（L码C），M8固定，共56组、224颗；四角方管与顶部横管圈同样连接，共16组、64颗。
- L码A左右、L码B上下均按对面50mm镜像生成；此前布尔开孔导致每对漏掉一半，已改用手工框式开孔补齐。
- 外观模式包含压型彩钢瓦、收口、四角折角板、女儿墙和蓝白瓷砖下延饰面；骨架模式隐藏彩钢瓦、收口和瓷砖，保留砖墙、柱、圈梁、屋面、龙骨和连接件；无砖墙模式再隐藏 `01_砖墙`，用于单独查看 8 根下延承重柱和框架。
- 网页模型是当前 `.blend` 的 GLB 导出；Blender 的程序化 Noise/Bump 不会进入 GLB，网页显示的是基础颜色材质。

## 文件

| 文件 | 用途 |
|---|---|
| `index.html` | 查看器页面（中文界面，含外观/骨架/无砖墙切换和 AR） |
| `model-viewer.min.js` | 本地打包的 `<model-viewer>`，不依赖外部 CDN |
| `model-20261226l.glb` | 外观模型（约 19.1 MB，含蓝白瓷砖饰面） |
| `model-20261226l.usdz` | 外观模型 iPhone AR Quick Look |
| `model-skeleton-20261226l.glb` | 骨架模型（约 17.9 MB，含砖墙、圈梁、长圆孔、分段横管、顶部横管圈和角部连接） |
| `model-skeleton-20261226l.usdz` | 骨架模型 iPhone AR Quick Look |
| `model-nobrick-20261226l.glb` | 无砖墙模型（约 17.9 MB） |
| `model-nobrick-20261226l.usdz` | 无砖墙模型 iPhone AR Quick Look |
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
