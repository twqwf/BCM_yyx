
%% Add The Relevant Folder In To Matlab Path
    %{
    Examples addpath c:\matlab\work addpath /home/user/matlab addpath
    /home/user/matlab:/home/user/matlab/test: addpath /home/user/matlab
    /home/user/matlab/test
    %}
%% Import the Model Configuration
clear;
clc;
if(exist('ConfigSetCreation.m','file'))
    run('ConfigSetCreation');
end

% run('Cfg_DataTypeTypedef');
%% load bus signal type

%% load signal and parameter
if(exist('RearWiper_MIL_Init.m','file'))
    run('RearWiper_MIL_Init');
end

%%  
SampleTimeSetup;
%% setup model
%Setup BusObj
