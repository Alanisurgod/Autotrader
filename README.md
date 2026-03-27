## ALAN autotrader

面向 A 股指数/自选股的 KDJ + 成交量量化系统（先回测与实时监测，后接虚拟盘执行）。

### 你只需要会复制粘贴命令

在 PowerShell 里进入本目录后，按顺序执行：

```powershell
.\run.ps1 setup
.\run.ps1 cache
.\run.ps1 backtest
.\run.ps1 backtest_indices
.\run.ps1 optimize_indices
.\run.ps1 ui
```

### 弱网络设计（重要）

- **先缓存、再回测**：回测只读本地缓存，避免回测过程中断线卡死。
- **断点续跑**：长任务写检查点，中断后可继续。
- **重试退避**：拉数据失败自动重试，最终降级为离线模式继续跑。

