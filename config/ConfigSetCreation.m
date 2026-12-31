load('ConfigSampleTimeBase.mat');
% cs.set_param('MultiInstanceErrorCode','warning');

ConfigSampleTime_10ms        = cs.copy;
ConfigSampleTime_10ms.name   = 'ConfigSampleTime_10ms';
ConfigSampleTime_10ms.set_param('FixedStep', '0.01'); 

ConfigSampleTime_20ms        = cs.copy;
ConfigSampleTime_20ms.name   = 'ConfigSampleTime_20ms';
ConfigSampleTime_20ms.set_param('FixedStep', '0.02'); 

ConfigSampleTime_50ms       = cs.copy;
ConfigSampleTime_50ms.name  = 'ConfigSampleTime_50ms';
ConfigSampleTime_50ms.set_param('FixedStep', '0.05'); 

ConfigSampleTime_80ms       = cs.copy;
ConfigSampleTime_80ms.name  = 'ConfigSampleTime_80ms';
ConfigSampleTime_80ms.set_param('FixedStep', '0.08'); 


clear cs;