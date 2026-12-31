% RearWiper_MIL_Init.m   |   BCM 后雨刮独立模型仿真初始化
% 在独立的空白 MATLAB 工作区运行。本脚本设置下列同名变量。
% 仅用于复刻需求 T11/T12，不补齐 FrontWiper 的参数，不修改 SLX。
% 先复制或自建 RearWiper 子系统。使用固定步长 RW_Ts，起始时间 0，
% 结束时间 RW_StopTime。15 个 From Workspace 块分别读取 RW_In.信号名，
% 关闭插值，采样时间取 RW_Ts。RW_Expected 只用来比对，不接输入。
% 数据为建议的 MIL 激励和预期，不是原模型仿真记录或实车标定。

% DD_Signals_Parameters.xlsx 的 CD 表
ACTIVE   = uint8(1);
INACTIVE = uint8(0);
TRUE     = uint8(1);
FALSE    = uint8(0);
ENABLE   = uint8(1);
DISABLE  = uint8(0);
NORMAL   = uint8(0);
DIAGNOSE = uint8(1);
INHIBIT  = uint8(4);
OFF      = uint8(0);
ON       = uint8(1);


% DDSignal 第 2 行的 IGNOFF、IGNON 映射为模型名称
IGNOFF = uint8(0);
IGNACC = uint8(1);
IGNON  = uint8(2);
IGNST  = uint8(3);

% 时间要求
RearWasherDelay_300ms  = 30;
RearWiperPauseDelay_5s = 500;
Timer_RearWiperDwell   = 300;
RWMPCnt_12            = 1200;

%RearDOOR状态
DOOROPEN = uint8(1);

%档位
SLP_REVERSE = uint8(2);

%电路状态
CIRCUIT_OK    = uint8(0);
CIRCUIT_SHORT = uint8(1);
CIRCUIT_OPEN  = uint8(2);

%BCM 工作模式


