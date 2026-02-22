# 文创指南项目 PRD - 产品需求文档

## 1. 项目概述

### 1.1 项目背景
文创产业快速发展，但缺乏系统性的案例库和政策库。设计师、创业者、研究人员需要可靠的参考数据来源。

### 1.2 项目目标
构建中国最全面的文创产业数据库，包含1000个深度分析案例和1000条政策数据，为行业提供标准化参考。

### 1.3 目标用户
- 文创产品设计师
- 文旅项目创业者
- 行业研究人员
- 政策制定者
- 投资机构

---

## 2. 功能需求

### 2.1 核心功能模块

#### 2.1.1 案例库
- **案例展示**：网格/列表视图切换
- **深度分析**：十维分析框架（产品信息、KPI、用户画像、渠道、竞品、挑战机遇、SWOT、设计洞察、未来展望）
- **筛选搜索**：按类别、省份、品牌筛选
- **案例详情**：完整分析报告展示

#### 2.1.2 政策库
- **政策列表**：国家级/省级/市级分类
- **深度分析**：原文摘要、分类标签、申请指南、专家解读
- **筛选功能**：按地区、类别、年份筛选

#### 2.1.3 中国文旅地图
- **省份展示**：34个省级行政区覆盖
- **案例分布**：可视化展示各省份案例数量
- **详情入口**：点击省份查看当地案例

#### 2.1.4 数据统计
- **实时统计**：案例数、政策数、品牌数、覆盖省份
- **进度展示**：目标完成百分比

---

## 3. 数据标准

### 3.1 案例数据格式（十维分析）

```json
{
  "id": "案例ID",
  "name": "案例名称",
  "category": "类别",
  "brand": "品牌",
  "location": {"province": "省份", "city": "城市"},
  
  "product_info": {
    "producer": "出品方",
    "launch_date": "上市时间",
    "material_craft": "材质工艺",
    "core_selling_points": ["卖点1", "卖点2"],
    "design_concept": "设计理念",
    "cultural_elements": ["文化元素1", "文化元素2"]
  },
  
  "kpi_data": {
    "sales_volume": "销量",
    "price_range": "价格区间",
    "revenue": "营收",
    "conversion_rate": "转化率",
    "repurchase_rate": "复购率",
    "growth_rate": "增长率"
  },
  
  "user_persona": {
    "demographics": {"age_range": "年龄", "gender_ratio": "性别", "city_tier": "城市", "income_level": "收入"},
    "behavioral_traits": {"purchase_frequency": "购买频次", "channel_preference": "渠道偏好", "usage_scenarios": ["场景1"]},
    "psychological_traits": {"purchase_motivation": "购买动机", "values": ["价值观"], "lifestyle": "生活方式"},
    "social_traits": {"sharing_willingness": "分享意愿", "community_belonging": "社群归属", "influence_level": "影响力"},
    "tags": "用户标签"
  },
  
  "sales_channels": {
    "online": {"tmall": {"percentage": 30, "role": "角色", "operator": "运营方"}},
    "offline": {"store": {"percentage": 20, "role": "角色", "operator": "运营方"}}
  },
  
  "competitive_analysis": {
    "this_product": {"name": "本品", "price": "价格", "positioning": "定位"},
    "competitor_a": {"name": "竞品A", "price": "价格", "positioning": "定位"},
    "competitor_b": {"name": "竞品B", "price": "价格", "positioning": "定位"}
  },
  
  "challenges": [{"challenge": "挑战", "impact": "影响", "strategy": "策略"}],
  "opportunities": [{"opportunity": "机遇", "potential": "潜力", "strategy": "策略"}],
  
  "swot": {
    "strengths": ["优势1"],
    "weaknesses": ["劣势1"],
    "opportunities": ["机遇1"],
    "threats": ["威胁1"]
  },
  
  "design_insights": {
    "design_philosophy": "设计理念",
    "cultural_integration": "文化融合",
    "innovation_points": ["创新点1"],
    "aesthetic_features": "美学特征"
  },
  
  "future_outlook": {
    "trend_prediction": "趋势预测",
    "development_strategy": "发展策略",
    "market_opportunity": "市场机会",
    "innovation_direction": "创新方向"
  },
  
  "metadata": {
    "data_sources": ["数据来源"],
    "analysis_level": "L3-深度分析",
    "verification_status": "VERIFIED"
  }
}
```

### 3.2 政策数据格式

```json
{
  "id": "政策ID",
  "title": "政策标题",
  "level": "级别",
  "region": "地区",
  "category": "分类",
  "tags": ["标签1"],
  
  "original_text": {
    "summary": "政策摘要",
    "key_clauses": ["条款1"],
    "full_text_link": "原文链接"
  },
  
  "deep_analysis": {
    "background": "背景",
    "objectives": ["目标1"],
    "target_groups": ["目标群体"],
    "implementation_path": "实施路径",
    "expected_impact": "预期影响"
  },
  
  "key_points": {
    "financial_support": "财政支持",
    "tax_incentives": "税收优惠",
    "talent_policy": "人才政策"
  },
  
  "application_guide": {
    "conditions": ["条件1"],
    "materials": ["材料1"],
    "process": ["流程1"]
  },
  
  "metadata": {
    "issue_date": "发布日期",
    "validity_period": "有效期"
  }
}
```

---

## 4. 技术架构

### 4.1 数据存储
- **主仓库**：GitHub (wenchang-data)
- **网站仓库**：GitHub Pages (wenchang-site)
- **数据格式**：JSON
- **版本控制**：Git

### 4.2 自动化流程
- **数据收集**：每小时自动运行
- **数据同步**：每30分钟同步到网站
- **质量验证**：严格模式，只使用真实品牌

### 4.3 前端技术
- **框架**：纯HTML/CSS/JS
- **样式**：自定义CSS，唐风配色
- **图表**：Chart.js
- **字体**：Noto Serif SC

---

## 5. 项目进度

### 5.1 当前状态（2026-02-22）
- 案例：934/1000 (93.4%)
- 政策：517/1000 (51.7%)
- 网站：已部署文创分析师模板

### 5.2 里程碑
- [x] 案例收集系统
- [x] 政策收集系统
- [x] 网站基础功能
- [x] 十维深度分析模板
- [ ] 完成1000案例目标
- [ ] 完成1000政策目标
- [ ] 高级搜索功能
- [ ] 数据API接口

---

## 6. 数据质量标准

1. **严格验证**：只使用真实品牌，禁止AI生成虚假数据
2. **十维分析**：所有案例必须包含完整的十维深度分析
3. **A级数据**：数据来源可靠，经过交叉验证
4. **持续更新**：定期更新数据和进度

---

## 7. 项目链接

- **网站**：https://alandan97.github.io/wenchang-site
- **数据仓库**：https://github.com/alandan97/wenchang-data
- **网站仓库**：https://github.com/alandan97/wenchang-site

---

最后更新: 2026-02-22
