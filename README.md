# 旧站迁移入口

本仓库仅为 `https://vorlinx.dekuan.org/` 提供跳转页面。
正式官网：<https://vostlinx.dekuan.org/>。

## 跳转方式

根首页及三种语言下的现有页面分别使用 0 秒 HTML meta refresh，指向新站对应路径；JavaScript 补充保留查询参数和片段。
这不是 HTTP 301：GitHub Pages 仍为已有页面返回 200。Google 可将立即 meta refresh 理解为永久跳转，但 Search Console 的地址更改工具仍可能要求真实 301。

`404.html` 为未知路径提供 JavaScript 跳转；无 JavaScript 时显示新站链接。该页面仍返回 404，不能代替现有路径的正常跳转页。

## 部署与保留项

- 在本仓库 GitHub Pages 设置中绑定旧域名 `vorlinx.dekuan.org`，确认 DNS 和 HTTPS 有效。
- `CNAME` 只能填写旧域名，不要改为新域名。
- 保留 `.nojekyll`、`robots.txt` 和旧 URL 站点地图，方便抓取迁移。
- Google 验证文件若存在，应保持文件名和内容不变，不要改为跳转页。本次转换前本仓库没有 google*.html 验证文件。
- 旧的图片、CSS、JS、构建脚本和产品介绍已移除；新官网在独立仓库中维护。
- 使用 `./start.sh` 可在 2611 端口预览；打开跳转页后会前往正式新站。
