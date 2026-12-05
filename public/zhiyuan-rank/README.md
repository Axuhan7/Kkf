# 执垣七区 · 自动排名计算表

静态页面：`public/zhiyuan-rank/index.html`

访问：

```text
https://你的域名/zhiyuan-rank/
```

## 功能

- 录入团体 / 个人有效人数
- 个人榜自动扣除已领 888 名额
- 团体满 5 人、个人满 3 人自动判定上榜
- 本机自动保存；支持导出 / 导入 CSV

## 本地预览

```bash
cd public/zhiyuan-rank
python3 -m http.server 8766
# 打开 http://127.0.0.1:8766/
```
