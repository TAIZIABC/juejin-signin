# 掘金签到流程参考

## 前置要求

1. **安装 playwright-cli**
   ```bash
   npm install -g @playwright/cli@latest
   ```

2. **获取登录状态（每个用户独立生成）**
   - 使用 playwright-cli 打开掘金网站
   - 手动完成登录
   - 保存登录状态到 `juejin-auth.json`
   - ⚠️ 注意：登录状态文件包含敏感信息，不应分享或提交到版本控制

## 签到流程

### 方法 1: 使用自动化脚本（推荐）

直接运行签到脚本：
```bash
bash .codebuddy/skills/juejin-signin/scripts/signin.sh
```

### 方法 2: 手动执行步骤

```bash
# 1. 打开浏览器
playwright-cli open 'https://juejin.cn/'

# 2. 加载登录状态
playwright-cli state-load juejin-auth.json

# 3. 导航到签到页面
playwright-cli goto 'https://juejin.cn/user/center'

# 4. 查找签到按钮
playwright-cli snapshot --filename=snapshot.yaml

# 5. 点击签到按钮
playwright-cli click 'e294'
# 或使用按钮文字
playwright-cli click "立即签到"

# 6. 关闭浏览器
playwright-cli close
```

## 页面元素说明

- 签到按钮引用: `e294` 或 "立即签到"
- 成功标识: 页面显示 "签到成功" 和矿石奖励数量

## 故障排查

### 问题: "访问异常"
- 原因: 未登录或登录状态过期
- 解决: 重新登录并更新 `juejin-auth.json`

### 问题: 找不到签到按钮
- 原因: 页面结构变化
- 解决: 运行 `playwright-cli snapshot` 查看页面当前结构

### 问题: 签到状态未保存
- 原因: 浏览器使用内存模式（in-memory）
- 解决: 使用 `--persistent` 模式重新保存登录状态

## 登录状态更新

当登录状态过期时，需要重新保存：

```bash
# 1. 使用持久化模式打开浏览器
playwright-cli open --persistent --headed 'https://juejin.cn/'

# 2. 在浏览器中完成登录

# 3. 保存登录状态到项目根目录
playwright-cli state-save juejin-auth.json

# 4. 关闭浏览器
playwright-cli close
```

**使用自定义登录文件位置**：

如果登录状态文件不在项目根目录，可以在运行脚本时指定路径：

```bash
# 使用自定义路径的登录文件
bash .codebuddy/skills/juejin-signin/scripts/signin.sh /path/to/your/auth.json
```
