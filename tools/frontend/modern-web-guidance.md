# Modern Web Guidance

## 元数据

[按项目安装] \| 作者：@GoogleChrome \| 仓库更新：2026-11 \| [Chrome 官方文档](https://developer.chrome.com/docs/modern-web-guidance/get-started)

## 什么时候用

**AI 写前端老用旧写法时，用它查现代浏览器的原生替代方案。**

## 怎么装

Node.js 22.20+，在项目根目录运行：

```sh
npx skills add GoogleChrome/modern-web-guidance
```

## 怎么用

- 对 AI 说：“用 Modern Web Guidance 给这个弹窗加进出动画。”
- 扫当前项目的旧写法：

```sh
npx modern-web-guidance@latest legacy-scan .
```

## 别用它做什么

别当兼容性测试用，上线前还得在目标浏览器里跑一遍。
