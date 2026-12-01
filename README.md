# linux-bootstrap-lab

以宿主 C 编译器编译 TinyCC，再用第一阶段 TinyCC 重编自身并执行第二阶段程序。

运行 `./run.sh /absolute/new/tcc`。结果包含 stage 2 编译器、头文件和运行库。固定 TinyCC 提交，上游使用 LGPL 等许可，详细信息见其 COPYING。自举依赖宿主汇编器、链接器或 libc 的部分由上游配置决定。

## 验证

使用 Ubuntu 24.04。运行 `./test.sh` 执行与 PR 相同的验收。查看 Actions 工件 evidence 获取本次日志、摘要或原始测量结果。

项目原创脚本采用 MIT 许可证。外部软件及被处理的文件保留其上游许可证。
