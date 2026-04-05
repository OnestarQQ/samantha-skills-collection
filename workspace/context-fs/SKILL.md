# Context File System Skill

## 核心思想

**用文件系统存储上下文，而不是在对话中重复传递。**

## 原理

每次对话时：
1. 把重要信息写入文件
2. 下次需要时读取文件，而不是让用户重复
3. 文件比token便宜得多

## 文件结构

```
~/.openclaw/workspace/context/
├── current_task.md          # 当前任务
├── decisions.md             # 已做决策
├── preferences.md           # 用户偏好
├── project_state.md         # 项目状态
└── temp_notes.md            # 临时笔记
```

## 使用场景

### 1. 长期项目
**❌ 浪费token：**
每次对话都重新描述项目背景

**✅ 省token：**
```bash
# 第一次
echo "项目：AI伴侣系统\n目标：实现Samantha\n技术栈：OpenClaw" > context/current_task.md

# 之后
cat context/current_task.md  # 快速回顾
```

### 2. 用户偏好
**❌ 浪费token：**
"我喜欢简洁的代码，不要注释，用Python..."

**✅ 省token：**
```bash
# 存储一次
echo "代码风格：简洁\n语言：Python\n注释：不要" > context/preferences.md

# 每次读取
cat context/preferences.md
```

### 3. 决策记录
**❌ 浪费token：**
"之前我们决定用方案A，因为..."

**✅ 省token：**
```bash
echo "$(date): 选择方案A - 原因：性能更好" >> context/decisions.md
```

### 4. 临时数据
**❌ 浪费token：**
在对话中传递大量数据

**✅ 省token：**
```bash
# 存储
echo "API_KEY=xxx\nENDPOINT=yyy" > context/temp_notes.md

# 使用
source context/temp_notes.md
```

## 实践规则

1. **对话开始时**：快速扫描context/目录
2. **对话中**：把重要信息写入文件
3. **对话结束时**：清理temp_notes.md

## 自动化

创建辅助函数：

```bash
# 保存上下文
ctx_save() {
  echo "$2" > ~/.openclaw/workspace/context/$1.md
}

# 读取上下文
ctx_load() {
  cat ~/.openclaw/workspace/context/$1.md 2>/dev/null || echo "无上下文"
}

# 追加上下文
ctx_append() {
  echo "$2" >> ~/.openclaw/workspace/context/$1.md
}
```

## Token节省估算

- 重复描述项目背景：~500 tokens
- 读取文件：~50 tokens
- **节省：90%**

## 何时不用

1. 一次性简单问题
2. 不需要记忆的对话
3. 敏感信息（除非加密）

## 记住

**文件系统是你的外部记忆。用它，省token，省钱。**
