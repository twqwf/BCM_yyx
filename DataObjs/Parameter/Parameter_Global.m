%% =================== Parameter data FILE INFORMATION ================== % 
% 
% CREATION DATE              : 24-Dec-2026 
% AUTHOR                     : yyx 
% 
% DESCRIPTION                : 
% Excel Sourcefile           : C:\Users\yyx\Documents\BCMyyx_Proj\DataObjs\DD_Signals_Parameters.xlsx 
% 
% ================================================================== % 


%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%% 
  T_FollowMeHomeDelay = Simulink.Parameter;
  T_FollowMeHomeDelay.Value = 3000;
  T_FollowMeHomeDelay.Dimensions = [1 1];
  T_FollowMeHomeDelay.Min = 0;
  T_FollowMeHomeDelay.Max = 6000;
  T_FollowMeHomeDelay.Unit = '';
  T_FollowMeHomeDelay.CoderInfo.StorageClass  = 'ExportedGlobal';
  T_FollowMeHomeDelay.DataType ='uint16';
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%% 
  T_DactoryMaxWorkTime = Simulink.Parameter;
  T_DactoryMaxWorkTime.Value = 30000;
  T_DactoryMaxWorkTime.Dimensions = [1 1];
  T_DactoryMaxWorkTime.Min = 0;
  T_DactoryMaxWorkTime.Max = 60000;
  T_DactoryMaxWorkTime.Unit = '';
  T_DactoryMaxWorkTime.CoderInfo.StorageClass  = 'ExportedGlobal';
  T_DactoryMaxWorkTime.DataType ='uint16';
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%% 
  CONFIG_PARA_LANECHANGETIME = Simulink.Parameter;
  CONFIG_PARA_LANECHANGETIME.Value = 3;
  CONFIG_PARA_LANECHANGETIME.Dimensions = [1 1];
  CONFIG_PARA_LANECHANGETIME.Min = 0;
  CONFIG_PARA_LANECHANGETIME.Max = 10;
  CONFIG_PARA_LANECHANGETIME.Unit = '';
  CONFIG_PARA_LANECHANGETIME.CoderInfo.StorageClass  = 'ExportedGlobal';
  CONFIG_PARA_LANECHANGETIME.DataType ='uint8';
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%% 
  CONFIG_PARA_CRASHFLASHMAXTIME = Simulink.Parameter;
  CONFIG_PARA_CRASHFLASHMAXTIME.Value = 90000;
  CONFIG_PARA_CRASHFLASHMAXTIME.Dimensions = [1 1];
  CONFIG_PARA_CRASHFLASHMAXTIME.Min = 0;
  CONFIG_PARA_CRASHFLASHMAXTIME.Max = 150000;
  CONFIG_PARA_CRASHFLASHMAXTIME.Unit = '';
  CONFIG_PARA_CRASHFLASHMAXTIME.CoderInfo.StorageClass  = 'ExportedGlobal';
  CONFIG_PARA_CRASHFLASHMAXTIME.DataType ='uint32';
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%% 
  CONFIG_PARA_CRASHEFFECTIME = Simulink.Parameter;
  CONFIG_PARA_CRASHEFFECTIME.Value = 500;
  CONFIG_PARA_CRASHEFFECTIME.Dimensions = [1 1];
  CONFIG_PARA_CRASHEFFECTIME.Min = 0;
  CONFIG_PARA_CRASHEFFECTIME.Max = 1000;
  CONFIG_PARA_CRASHEFFECTIME.Unit = '';
  CONFIG_PARA_CRASHEFFECTIME.CoderInfo.StorageClass  = 'ExportedGlobal';
  CONFIG_PARA_CRASHEFFECTIME.DataType ='uint16';
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%% 
  WinEnDelayTimPrm = Simulink.Parameter;
  WinEnDelayTimPrm.Value = 3000;
  WinEnDelayTimPrm.Dimensions = [1 1];
  WinEnDelayTimPrm.Min = 0;
  WinEnDelayTimPrm.Max = 6000;
  WinEnDelayTimPrm.Unit = '';
  WinEnDelayTimPrm.CoderInfo.StorageClass  = 'ExportedGlobal';
  WinEnDelayTimPrm.DataType ='uint16';
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%% 
  WinAutoMaxRunTimPrm = Simulink.Parameter;
  WinAutoMaxRunTimPrm.Value = 800;
  WinAutoMaxRunTimPrm.Dimensions = [1 1];
  WinAutoMaxRunTimPrm.Min = 0;
  WinAutoMaxRunTimPrm.Max = 1000;
  WinAutoMaxRunTimPrm.Unit = '';
  WinAutoMaxRunTimPrm.CoderInfo.StorageClass  = 'ExportedGlobal';
  WinAutoMaxRunTimPrm.DataType ='uint16';
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%% 
  ConfigPara_WLMaxWorkTime = Simulink.Parameter;
  ConfigPara_WLMaxWorkTime.Value = 3000;
  ConfigPara_WLMaxWorkTime.Dimensions = [1 1];
  ConfigPara_WLMaxWorkTime.Min = 0;
  ConfigPara_WLMaxWorkTime.Max = 6000;
  ConfigPara_WLMaxWorkTime.Unit = '';
  ConfigPara_WLMaxWorkTime.CoderInfo.StorageClass  = 'ExportedGlobal';
  ConfigPara_WLMaxWorkTime.DataType ='uint16';
