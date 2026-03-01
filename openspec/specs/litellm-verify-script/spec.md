## ADDED Requirements

### Requirement: 服务健康检查
验证脚本必须（SHALL）检查 LiteLLM Proxy 服务是否在线运行。

#### Scenario: 服务在线
- **WHEN** 用户执行 `python verify_litellm.py` 且 LiteLLM Proxy 正在运行
- **THEN** 脚本请求 `/health` 端点并显示"服务健康"状态

#### Scenario: 服务离线
- **WHEN** 用户执行 `python verify_litellm.py` 且 LiteLLM Proxy 未运行
- **THEN** 脚本显示连接失败信息并以非零退出码退出

### Requirement: 模型列表验证
验证脚本必须（SHALL）获取并显示当前已加载的模型列表。

#### Scenario: 获取模型列表
- **WHEN** 服务健康检查通过
- **THEN** 脚本请求 `/model/info` 端点，显示已加载模型的名称和数量

### Requirement: 端到端测试请求
验证脚本必须（SHALL）发送一个测试 chat completion 请求，验证模型端到端可用。

#### Scenario: 测试请求成功
- **WHEN** 服务健康且模型可用
- **THEN** 脚本向 `/chat/completions` 发送测试请求，显示模型响应内容和 token 用量

#### Scenario: 测试请求失败
- **WHEN** 服务在线但模型请求失败（如认证失败、模型不可用）
- **THEN** 脚本显示错误详情并以非零退出码退出

### Requirement: 从 .env 读取配置
验证脚本必须（SHALL）从 `.env` 文件读取 `LITELLM_MASTER_KEY`，也支持通过环境变量覆盖。

#### Scenario: 自动加载 .env 中的 master_key
- **WHEN** 用户未设置 `LITELLM_MASTER_KEY` 环境变量但 `.env` 文件存在
- **THEN** 脚本从 `.env` 文件解析并使用 `LITELLM_MASTER_KEY`

### Requirement: 仅使用 Python 标准库
验证脚本必须（SHALL）仅使用 Python 标准库（`urllib`、`json` 等），不依赖第三方包。

#### Scenario: 无第三方依赖
- **WHEN** 用户查看 `verify_litellm.py` 的 import 语句
- **THEN** 所有导入的模块必须属于 Python 标准库
