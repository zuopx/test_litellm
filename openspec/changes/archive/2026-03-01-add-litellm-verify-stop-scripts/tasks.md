## 1. 验证脚本

- [x] 1.1 创建 `verify_litellm.py`，实现 `.env` 文件解析和 `LITELLM_MASTER_KEY` 加载
- [x] 1.2 实现 `/health` 端点健康检查，检测服务是否在线
- [x] 1.3 实现 `/model/info` 端点调用，获取并显示已加载模型列表和数量
- [x] 1.4 实现 `/chat/completions` 测试请求，发送一条消息并显示模型响应和 token 用量
- [x] 1.5 实现错误处理：连接失败、API 错误、认证失败等场景的提示和非零退出码

## 2. 关闭脚本

- [x] 2.1 创建 `stop_litellm.ps1`（Windows），查找 litellm 进程并优雅终止
- [x] 2.2 创建 `stop_litellm.sh`（Linux/macOS），查找 litellm 进程并优雅终止

## 3. 验证

- [x] 3.1 启动 LiteLLM 服务后运行 `verify_litellm.py`，确认三级检查全部通过
- [x] 3.2 运行关闭脚本，确认 LiteLLM 进程被正确终止
