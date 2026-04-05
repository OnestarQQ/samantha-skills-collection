---
name: amazon-listing-export
description: 亚马逊Listing数据导出技能。将AI生成的商品标题、五点描述、后台关键词、图片链接、A+内容等全部数据导出为结构化Excel表格，方便跨境电商卖家直接上传到Amazon Seller Central。触发词：导出Listing、导出表格、下载Excel、export listing。
version: 1.0.0
author: Samantha
---

# Amazon Listing Export Skill — Listing 数据导出

> **Version**: 1.0 | **Author**: Samantha | **Language**: 中文/英文

将 AI 生成的完整 Amazon Listing 数据打包导出为 Excel 文件，卖家可直接用于批量上传。

---

## 导出数据结构

### 输入 (JSON)

```json
{
  "product_name": "OLOV Electric Body Hair Trimmer",
  "market": "US",
  "asin": "B0XXXXXX",
  
  "title": {
    "text": "OLOV Electric Body Hair Trimmer - Groin Trimmer for Men...",
    "char_count": 193,
    "keyword_coverage": 96
  },
  
  "bullets": [
    {
      "index": 1,
      "label": "核心功能",
      "text": "【REPLACEABLE CERAMIC BLADE HEADS】Premium ceramic blade..."
    },
    {
      "index": 2,
      "label": "解决痛点",
      "text": "【IPX7 WATERPROOF - SHOWER SAFE】Fully waterproof..."
    }
  ],
  
  "search_terms": "body hair trimmer groin trimmer men bikini trimmer...",
  "search_terms_bytes": 249,
  
  "images": [
    {
      "type": "main",
      "label": "主图",
      "url": "https://...",
      "selling_point": "产品白底图",
      "ratio": "1:1"
    },
    {
      "type": "secondary",
      "label": "副图1",
      "url": "https://...",
      "selling_point": "陶瓷刀头特写",
      "ratio": "1:1"
    }
  ],
  
  "aplus": {
    "type": "premium",
    "images": [
      {
        "module": "品牌故事Banner",
        "url": "https://...",
        "ratio": "1464:600"
      }
    ]
  },
  
  "pricing": {
    "price": 32.73,
    "currency": "SGD",
    "original_price": 34.65,
    "fba_fee": 5.80,
    "margin_pct": 65
  },
  
  "brand_dna": {
    "brand_color": "#D4A574",
    "font_style": "几何无衬线体",
    "icon_style": "实心圆"
  }
}
```

### 输出 Excel 结构

#### Sheet 1: Listing Info (Listing信息)

| 列名 | 内容 | 说明 |
|------|------|------|
| A: Field | 字段名 | Product Title / Bullet Point 1-5 / Search Terms / Price 等 |
| B: Value | 字段值 | 对应的文案内容 |
| C: Char Count | 字符数 | 帮助检查是否超限 |
| D: Limit | 字符限制 | Amazon 的限制值 |
| E: Status | 状态 | ✅ OK / ⚠️ 接近限制 / ❌ 超限 |

行结构:
1. Product Title | {title} | 193 | 200 | ✅
2. Bullet Point 1 | {bullets[0]} | ... | 500 | ✅
3. Bullet Point 2 | {bullets[1]} | ... | 500 | ✅
4. Bullet Point 3 | {bullets[2]} | ... | 500 | ✅
5. Bullet Point 4 | {bullets[3]} | ... | 500 | ✅
6. Bullet Point 5 | {bullets[4]} | ... | 500 | ✅
7. Search Terms | {search_terms} | 249 | 250 bytes | ✅
8. Price | {price} | - | - | -
9. Brand | {brand} | - | - | -

#### Sheet 2: Images (图片清单)

| 列名 | 内容 |
|------|------|
| A: Type | main / secondary / lifestyle |
| B: Label | 主图 / 副图1 / 场景图1 |
| C: Selling Point | 对应的卖点 |
| D: Image URL | 图片下载链接 |
| E: Ratio | 1:1 |
| F: File Name | OLOV_main.jpg |

#### Sheet 3: A+ Content (A+内容)

| 列名 | 内容 |
|------|------|
| A: Module | 模块类型 (品牌故事Banner / 图文模块 / 对比表格) |
| B: Image URL | 图片链接 |
| C: Ratio | 1464:600 |
| D: Text Content | 模块中的文案 |
| E: File Name | OLOV_aplus_1.jpg |

#### Sheet 4: Brand DNA (审美基因)

| 列名 | 内容 |
|------|------|
| A: Attribute | brand_color / font_style / icon_style |
| B: Value | #D4A574 / 几何无衬线体 / 实心圆 |
| C: Note | 用于保持后续图片风格一致 |

---

## Excel 样式要求

1. **表头**: 深色背景 (#232F3E) + 白色文字 + 粗体
2. **数据行**: 交替灰白背景，便于阅读
3. **状态列**: ✅绿色 / ⚠️橙色 / ❌红色
4. **列宽**: 自动适应内容宽度
5. **冻结**: 首行冻结
6. **Sheet 标签颜色**: Listing(橙) / Images(紫) / A+(蓝) / DNA(绿)

---

## 使用方式

### 在 MVP 中的集成

```javascript
// 前端调用
async function exportListing() {
  const response = await fetch('/api/export', {
    method: 'POST',
    headers: { 'Content-Type': 'application/json' },
    body: JSON.stringify(state)  // 包含所有 listing 数据
  });
  
  const blob = await response.blob();
  const url = URL.createObjectURL(blob);
  const a = document.createElement('a');
  a.href = url;
  a.download = `${state.product_name}_listing.xlsx`;
  a.click();
}
```

### 独立使用

```bash
# 命令行导出
node export-listing.js --input listing-data.json --output listing.xlsx
```

---

## 兼容性

导出的 Excel 文件兼容：
- Amazon Seller Central 批量上传模板
- 亚马逊船长、积加等 ERP 系统
- Google Sheets
- WPS / LibreOffice
