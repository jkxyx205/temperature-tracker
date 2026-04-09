# 家庭体温记录助手 API 接口文档

## 概述

本文档描述了家庭体温记录助手的后端API接口。API采用RESTful设计，使用JSON格式进行数据交换。

## 基础信息

- **基础URL**: `http://localhost:8083/temperature`
- **认证**: 无（本地开发使用）
- **数据格式**: JSON
- **HTTP状态码**: 标准REST状态码

## 数据模型

### 家庭成员 (FamilyMember)

```json
{
  "id": "string", // 唯一标识符
  "name": "string", // 姓名（必填）
  "age": "number", // 年龄（可选，0-120）
  "gender": "string", // 性别（可选：男/女/其他）
  "chronicConditions": "string", // 基础疾病/慢性病（可选）
  "currentHealth": "string", // 当前健康/症状（可选）
  "createdAt": "string", // 创建时间（ISO 8601格式）
  "updatedAt": "string" // 更新时间（ISO 8601格式）
}
```

### 体温记录 (TemperatureRecord)

```json
{
  "id": "string", // 唯一标识符
  "memberId": "string", // 成员ID（必填）
  "memberName": "string", // 成员姓名（冗余字段）
  "date": "string", // 记录日期（YYYY-MM-DD格式）
  "time": "string", // 记录时间（HH:mm格式）
  "temperature": "number", // 体温（30.0-45.0）
  "status": "string", // 状态（正常/低热/高热）
  "measurementMethod": "string", // 测量方式（腋温/耳温/额温/口温/肛温/其他）
  "tookMedication": "boolean", // 是否已服退烧药
  "symptoms": "string", // 当时症状（可选）
  "notes": "string", // 备注（可选）
  "dateTime": "string", // 完整日期时间（ISO 8601格式，用于排序）
  "createdAt": "string", // 创建时间
  "updatedAt": "string" // 更新时间
}
```

## API 接口

### 家庭成员管理

#### 1. 获取所有成员

- **接口**: `GET /members`
- **描述**: 获取所有家庭成员列表
- **响应**:

```json
{
  "success": true,
  "data": [
    {
      "id": "member-001",
      "name": "张三",
      "age": 65,
      "gender": "男",
      "chronicConditions": "高血压",
      "currentHealth": "良好",
      "createdAt": "2024-01-01T00:00:00Z",
      "updatedAt": "2024-01-01T00:00:00Z"
    }
  ]
}
```

#### 2. 获取单个成员

- **接口**: `GET /members/{id}`
- **描述**: 根据ID获取特定成员信息
- **参数**:
  - `id` (path): 成员ID
- **响应**: 单个成员对象

#### 3. 创建新成员

- **接口**: `POST /members`
- **描述**: 创建新的家庭成员
- **请求体**:

```json
{
  "name": "李四",
  "age": 30,
  "gender": "女",
  "chronicConditions": "",
  "currentHealth": "良好"
}
```

- **响应**: 创建的成员对象
- **错误处理**:
  - 400: 姓名为空或无效

#### 4. 更新成员

- **接口**: `PUT /members/{id}`
- **描述**: 更新现有成员信息
- **参数**:
  - `id` (path): 成员ID
- **请求体**: 成员更新数据（同创建）
- **响应**: 更新后的成员对象
- **注意**: 如果姓名变更，需要同步更新关联的体温记录

#### 5. 删除成员

- **接口**: `DELETE /members/{id}`
- **描述**: 删除成员及其所有体温记录
- **参数**:
  - `id` (path): 成员ID
- **响应**:

```json
{
  "success": true,
  "message": "成员已删除"
}
```

### 体温记录管理

#### 6. 获取体温记录

- **接口**: `GET /records`
- **描述**: 获取体温记录列表，支持分页和筛选
- **查询参数**:
  - `memberId` (optional): 按成员筛选
  - `startDate` (optional): 开始日期 (YYYY-MM-DD)
  - `endDate` (optional): 结束日期 (YYYY-MM-DD)
  - `page` (optional): 页码，默认1
  - `limit` (optional): 每页数量，默认20
- **响应**:

```json
{
  "success": true,
  "data": [
    {
      "id": "record-001",
      "memberId": "member-001",
      "memberName": "张三",
      "date": "2024-01-01",
      "time": "08:00",
      "temperature": 36.5,
      "status": "正常",
      "measurementMethod": "耳温",
      "tookMedication": false,
      "symptoms": "",
      "notes": "",
      "dateTime": "2024-01-01T08:00:00Z",
      "createdAt": "2024-01-01T08:00:00Z",
      "updatedAt": "2024-01-01T08:00:00Z"
    }
  ],
  "pagination": {
    "page": 1,
    "limit": 20,
    "total": 100,
    "totalPages": 5
  }
}
```

#### 7. 获取单个记录

- **接口**: `GET /records/{id}`
- **描述**: 根据ID获取特定体温记录
- **参数**:
  - `id` (path): 记录ID
- **响应**: 单个记录对象

#### 8. 创建体温记录

- **接口**: `POST /records`
- **描述**: 创建新的体温记录
- **请求体**:

```json
{
  "memberId": "member-001",
  "date": "2024-01-01",
  "time": "08:00",
  "temperature": 36.5,
  "measurementMethod": "耳温",
  "tookMedication": false,
  "symptoms": "",
  "notes": ""
}
```

- **自动处理**:
  - 根据体温自动计算status
  - 生成dateTime字段
- **响应**: 创建的记录对象
- **错误处理**:
  - 400: 必填字段缺失或无效

#### 9. 更新记录

- **接口**: `PUT /records/{id}`
- **描述**: 更新现有体温记录
- **参数**:
  - `id` (path): 记录ID
- **请求体**: 记录更新数据（同创建）
- **响应**: 更新后的记录对象

#### 10. 删除记录

- **接口**: `DELETE /records/{id}`
- **描述**: 删除特定体温记录
- **参数**:
  - `id` (path): 记录ID
- **响应**:

```json
{
  "success": true,
  "message": "记录已删除"
}
```

### 统计和分析接口

#### 11. 获取健康统计

- **接口**: `GET /analytics/health-summary`
- **描述**: 获取健康分析摘要
- **查询参数**:
  - `memberId` (optional): 指定成员，不传则为全部
  - `days` (optional): 统计天数，默认30
- **响应**:

```json
{
  "success": true,
  "data": {
    "totalRecords": 50,
    "averageTemperature": 36.8,
    "normalCount": 45,
    "lowFeverCount": 3,
    "highFeverCount": 2,
    "trend": "stable", // stable/increasing/decreasing
    "recommendations": [
      "体温整体稳定，保持良好作息"
    ]
  }
}
```

#### 12. 获取趋势数据

- **接口**: `GET /analytics/temperature-trend`
- **描述**: 获取体温趋势图数据
- **查询参数**:
  - `memberId`: 成员ID（必填）
  - `startDate`: 开始日期
  - `endDate`: 结束日期
- **响应**:

```json
{
  "success": true,
  "data": {
    "memberName": "张三",
    "records": [
      {
        "date": "2024-01-01",
        "temperature": 36.5,
        "status": "正常"
      }
    ]
  }
}
```

## 错误响应格式

所有API在出错时返回统一的错误格式：

```json
{
  "success": false,
  "error": {
    "code": "VALIDATION_ERROR",
    "message": "输入数据无效",
    "details": {
      "field": "name",
      "reason": "不能为空"
    }
  }
}
```

## 常见错误码

- `VALIDATION_ERROR`: 输入验证失败
- `NOT_FOUND`: 资源不存在
- `CONFLICT`: 资源冲突（如同名成员）
- `INTERNAL_ERROR`: 服务器内部错误

## 版本历史

- v1.0: 初始版本，支持基础CRUD操作和统计分析