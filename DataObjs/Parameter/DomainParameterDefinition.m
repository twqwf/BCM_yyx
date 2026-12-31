%% =================== Parameter data FILE INFORMATION ================== % 
% 
% CREATION DATE              : 24-Dec-2026 
% AUTHOR                     : yyx 
% 
% DESCRIPTION                : 
% Excel Sourcefile           : DD_Signals_Parameters.xlsx 
% 
% ================================================================== % 


%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%% 
IGNOFF = 0;
IGNACC = 1;
IGNON = 2;
IGNST = 3;
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%% 
EXTLOFF = 0;
EXTLAUTO = 1;
EXTLPOS = 2;
EXTLLB = 3;
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%% 
DLBCOFF = 0;
DLBCLEFTON = 1;
DLBCRIGHTON = 2;
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%% 
SBCM_NORMAL = 0;
SBCM_DIAGNOSE = 1;
SBCM_DEGRADE1 = 2;
SBCM_DEGRADE2 = 3;
SBCM_INHIBIT = 4;
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%% 
HBSWOFF = 0;
HBSWON = 1;
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%% 
DRAJAROFF = 0;
DRAJARON = 1;
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%% 
PSAJAROFF = 0;
PSAJARON = 1;
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%% 
LBFBLOFF = 0;
LBFBLSHORT = 1;
LBFBLOPEN = 2;
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%% 
LBFBROFF = 0;
LBFBRSHORT = 1;
LBFBROPEN = 2;
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%% 
LBCCLOFF = 0;
LBCCLON = 1;
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%% 
LBCCROFF = 0;
LBCCRON = 1;
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%% 
RSSLROFF = 0;
RSSLRON = 1;
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%% 
EEALPOFF = 0;
EEALPON = 1;
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%% 
TLSW_OFF = 0;
TLSW_LEFT = 1;
TLSW_RIGHT = 2;
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%% 
HAZARDSW_OFF = 0;
HAZARDSW_ON = 1;
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%% 
NOCRASH = 0;
HAZARDFLASH = 1;
ALARM_TEL = 2;
FUEL_CUTOFF = 3;
URGENTCRASH = 4;
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%% 
EBL_NO_REQ = 0;
EBL_REQ = 1;
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%% 
VS_INVALID = 0;
VS_VALID = 1;
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%% 
DIGTLCMD_INACTIVE = 0;
DIGTLCMD_FL_ACTIVE = 1;
DIGTLCMD_FR_ACTIVE = 2;
DIGTLCMD_RL_ACTIVE = 3;
DIGTLCMD_RR_ACTIVE = 4;
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%% 
EXTLLB_OFF = 0;
EXTLLB_ON = 1;
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%% 
AUTOLAMPRQ_OFF = 0;
AUTOLAMPRQ_POS_LICENSE_ON = 1;
AUTOLAMPRQ_POS_LICENSE_LB_ON = 2;
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%% 
FOLLOWME_OFF = 0;
FOLLOWME_ON = 1;
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%% 
LBIR_LEFT_INACTIVE = 0;
LBIR_LEFT_ACTIVE = 1;
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%% 
LBIR_RIGHT_INACTIVE = 0;
LBIR_RIGHT_ACTIVE = 1;
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%% 
LBDS_LEFT_OFF = 0;
LBDS_LEFT_SHORT = 1;
LBDS_LEFT_OPEN = 2;
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%% 
LBDS_RIGHT_OFF = 0;
LBDS_RIGHT_SHORT = 1;
LBDS_RIGHT_OPEN = 2;
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%% 
TLSR_OFF = 0;
TLSR_LEFT_ON = 1;
TLSR_RIGHT_ON = 2;
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%% 
TLSWMODE_FLASH0 = 0;
TLSWMODE_FLASH3 = 1;
TLSWMODE_FLASHLONG = 2;
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%% 
HAZARDRQ_OFF = 0;
HAZARDRQ_ON = 1;
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%% 
LBFACRQ_INACTIVE = 0;
LBFACRQ_ACTIVE = 1;
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%% 
FL_DIAGREQ_INACTIVE = 0;
FL_DIAGREQ_ACTIVE = 1;
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%% 
RL_DIAGREQ_INACTIVE = 0;
RL_DIAGREQ_ACTIVE = 1;
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%% 
FR_DIAGREQ_INACTIVE = 0;
FR_DIAGREQ_ACTIVE = 1;
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%% 
RR_DIAGREQ_INACTIVE = 0;
RR_DIAGREQ_ACTIVE = 1;
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%% 
TLDEC_ALLOFF = 0;
TLDEC_LEFTON = 1;
TLDEC_RIGHTON = 2;
TLDEC_ALLON = 3;
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%% 
TLOUT_FL_OFF = 0;
TLOUT_FL_NORMAL_ON = 1;
TLOUT_FL_DOUBLE_ON = 2;
TLOUT_FL_DIG_ON = 3;
TLOUT_FL_IMMEDIATE_OFF = 4;
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%% 
TLOUT_RL_OFF = 0;
TLOUT_RL_NORMAL_ON = 1;
TLOUT_RL_DOUBLE_ON = 2;
TLOUT_RL_DIG_ON = 3;
TLOUT_RL_IMMEDIATE_OFF = 4;
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%% 
TLOUT_FR_OFF = 0;
TLOUT_FR_NORMAL_ON = 1;
TLOUT_FR_DOUBLE_ON = 2;
TLOUT_FR_DIG_ON = 3;
TLOUT_FR_IMMEDIATE_OFF = 4;
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%% 
TLOUT_RR_OFF = 0;
TLOUT_RR_NORMAL_ON = 1;
TLOUT_RR_DOUBLE_ON = 2;
TLOUT_RR_DIG_ON = 3;
TLOUT_RR_IMMEDIATE_OFF = 4;
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%% 
TLFB_FL_OFF = 0;
TLFB_FL_SHORT = 1;
TLFB_FL_OPEN = 2;
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%% 
TLFB_FR_OFF = 0;
TLFB_FR_SHORT = 1;
TLFB_FR_OPEN = 2;
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%% 
TLFB_RL_OFF = 0;
TLFB_RL_SHORT = 1;
TLFB_RL_OPEN = 2;
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%% 
TLFB_RR_OFF = 0;
TLFB_RR_SHORT = 1;
TLFB_RR_OPEN = 2;
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%% 
TLDIAGST_FL_NORMAL = 0;
TLDIAGST_FL_SHORT = 1;
TLDIAGST_FL_OPEN = 2;
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%% 
TLDIAGST_FR_NORMAL = 0;
TLDIAGST_FR_SHORT = 1;
TLDIAGST_FR_OPEN = 2;
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%% 
TLDIAGST_RL_NORMAL = 0;
TLDIAGST_RL_SHORT = 1;
TLDIAGST_RL_OPEN = 2;
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%% 
TLDIAGST_RR_NORMAL = 0;
TLDIAGST_RR_SHORT = 1;
TLDIAGST_RR_OPEN = 2;
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%% 
TLFLASHNORMAL = 0;
TLFLASH_L_DOUBLE = 1;
TLFLASH_R_DOUBLE = 2;
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%% 
TLCC_FL_OFF = 0;
TLCC_FL_ON = 1;
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%% 
TLCC_FR_OFF = 0;
TLCC_FR_ON = 1;
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%% 
TLCC_RL_OFF = 0;
TLCC_RL_ON = 1;
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%% 
TLCC_RR_OFF = 0;
TLCC_RR_ON = 1;
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%% 
TLHFACREQ_INACTIVE = 0;
TLHFACREQ_ACTIVE = 1;
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%% 
TLDECDTRL_ACTIVE = 0;
TLDECDTRL_L_INACTIVE = 1;
TLDECDTRL_R_INACTIVE = 2;
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%% 
HAZARDW_OFF = 0;
HAZARDW_ON = 1;
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%% 
BLSW_OFF = 0;
BLSW_ON = 1;
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%% 
BLPRESS_OFF = 0;
BLPRESS_ON = 1;
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%% 
BPEDAL_OFF = 0;
BPEDAL_ON = 1;
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%% 
DIGBLCMD_INACTIVE = 0;
DIGBLCMD_BL_ACTIVE = 1;
DIGBLCMD_HPSL_ACTIVE = 2;
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%% 
BLFB_NORMAL = 0;
BLFB_SHORT = 1;
BLFB_OPEN = 2;
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%% 
BLHPLFB_NORMAL = 0;
BLHPLFB_SHORT = 1;
BLHPLFB_OPEN = 2;
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%% 
BLREQ_INACTIVE = 0;
BLREQ_LONG_ACTIVE = 1;
BLREQ_FLASH_ACTIVE = 2;
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%% 
BLDIAGSTS_NORMAL = 0;
BLDIAGSTS_SHORT = 1;
BLDIAGSTS_OPEN = 2;
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%% 
BLHPSDIAGSTS_NORMAL = 0;
BLHPSDIAGSTS_SHORT = 1;
BLHPSDIAGSTS_OPEN = 2;
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%% 
BLCTRLCMD_OFF = 0;
BLCTRLCMD_ON = 1;
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%% 
BLHPCTRLCMD_OFF = 0;
BLHPCTRLCMD_ON = 1;
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%% 
BLFACREQ_INACTIVE = 0;
BLFACREQ_ACTIVE = 1;
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%% 
BLOUT_OFF = 0;
BLOUT_LONG_ON = 1;
BLOUT_FLASH_ON = 2;
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%% 
HPSTOPOUT_OFF = 0;
HPSTOPOUT_LONG_ON = 1;
HPSTOPOUT_FALSH_ON = 2;
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%% 
RFCMD_INACTIVE = 0;
RFCMD_UNLOCKACTIVE = 1;
RFCMD_LOCKACTIVE = 2;
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%% 
FOBVALID_OFF = 0;
FOBVALID_FL_ON = 1;
FOBVALID_FR_ON = 2;
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%% 
FLDOORMICROSW_INACTIVE = 0;
FLDOORMICROSW_ACTIVE = 1;
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%% 
FRDOORMICROSW_INACTIVE = 0;
FRDOORMICROSW_ACTIVE = 1;
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%% 
DOORSW_FL_OFF = 0;
DOORSW_FL_ON = 1;
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%% 
DOORSW_FR_OFF = 0;
DOORSW_FR_ON = 1;
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%% 
DRIVHAND_L = 0;
DRIVHAND_R = 1;
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%% 
WLREQ_INACTIVE = 0;
WLREQ_ACTIVE = 1;
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%% 
FLAJAROFF = 0;
FLAJARON = 1;
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%% 
FRAJAROFF = 0;
FRAJARON = 1;
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%% 
DIGWLCMD_INACTIVE = 0;
DIGWLCMD_ACTIVE = 1;
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%% 
WLFB_NORMAL = 0;
WLFB_SHORT = 1;
WLFB_OPEN = 2;
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%% 
WLCTRLCMD_OFF = 0;
WLCTRLCMD_ON = 1;
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%% 
WLFACREQ_INACTIVE = 0;
WLFACREQ_ACTIVE = 1;
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%% 
WLDIAGSTS_NORMAL = 0;
WLDIAGSTS_SHORT = 1;
WLDIAGSTS_OPEN = 2;
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%% 
FRONTFOGSW_OFF = 0;
FRONTFOGSW_ON = 1;
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%% 
ENGINESTOP = 0;
ENGINERUN = 1;
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%% 
DIAGDTRLCMD_OFF = 0;
DIAGDTRLCMD_LEFTON = 1;
DIAGDTRLCMD_RIGHTON = 2;
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%% 
DTRLFBLEFT_NORMAL = 0;
DTRLFBLEFT_SHORT = 1;
DTRLFBLEFT_OPEN = 2;
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%% 
DTRLFBRIGHT_NORMAL = 0;
DTRLFBRIGHT_SHORT = 1;
DTRLFBRIGHT_OPEN = 2;
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%% 
DTRL_DISABLE = 0;
DTRL_ENABLE = 1;
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%% 
DTRLREQ_R_INACTIVE = 0;
DTRLREQ_R_ACTIVE = 1;
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%% 
DTRLREQ_L_INACTIVE = 0;
DTRLREQ_L_ACTIVE = 1;
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%% 
 DTRLDIAGSTS_NORMAL = 0;
 DTRLDIAGSTS_SHORT = 1;
 DTRLDIAGSTS_OPEN = 2;
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%% 
DTRLCTRL_LEFT_OFF = 0;
DTRLCTRL_LEFT_ON = 1;
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%% 
DTRLCTRL_RIGHT_OFF = 0;
DTRLCTRL_RIGHT_ON = 1;
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%% 
DTRLFACINHRQ_INACTIVE = 0;
DTRLFACINHRQ_ACTIVE = 1;
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%% 
FRONT_WIN_LIFT_DISABLE = 0;
FRONT_WIN_LIFT_ENABLE = 1;
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%% 
REAR_WIN_LIFT_DISABLE = 0;
REAR_WIN_LIFT_ENABLE = 1;
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%% 
LOW_LEVEL = 0;
HIGH_LEVEL = 1;
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%% 
BCMLD_HIGHLEVEL_WIN_DIS = 0;
BCMLD_HIGHLEVEL_WIN_EN = 1;
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%% 
RKEWINAUTO_INACTIVE = 0;
REKWINAUTO_UPACTIVE = 1;
REKWINAUTO_DOWNACTIVE = 2;
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%% 
WINAUTOCTRLRQ_PS_INACTIVE = 0;
WINAUTOCTRLRQ_PS_UPACTIVE = 1;
WINAUTOCTRLRQ_PS_DOWNACTIVE = 2;
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%% 
DRISIDE_FL_WIN_INACTIVE = 0;
DRISIDE_FL_WIN_UPACTIVE = 1;
DRISIDE_FL_WIN_DOWNACTIVE = 2;
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%% 
DRISIDE_FR_WIN_INACTIVE = 0;
DRISIDE_FR_WIN_UPACTIVE = 1;
DRISIDE_FR_WIN_DOWNACTIVE = 2;
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%% 
DRISIDE_RL_WIN_INACTIVE = 0;
DRISIDE_RL_WIN_UPACTIVE = 1;
DRISIDE_RL_WIN_DOWNACTIVE = 2;
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%% 
DRISIDE_RR_WIN_INACTIVE = 0;
DRISIDE_RR_WIN_UPACTIVE = 1;
DRISIDE_RR_WIN_DOWNACTIVE = 2;
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%% 
FL_LIFTRQ_INACTIVE = 0;
FL_LIFTRQ_UPACTIVE = 1;
FL_LIFTRQ_DOWNACTIVE = 2;
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%% 
DRISIDE_FR_LIFTRQ_INACTIVE = 0;
DRISIDE_FR_LIFTRQ_UPACTIVE = 1;
DRISIDE_FR_LIFTRQ_DOWNACTIVE = 2;
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%% 
DRISIDE_RL_LIFTRQ_INACTIVE = 0;
DRISIDE_RL_LIFTRQ_UPACTIVE = 1;
DRISIDE_RL_LIFTRQ_DOWNACTIVE = 2;
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%% 
DRISIDE_RR_LIFTRQ_INACTIVE = 0;
DRISIDE_RR_LIFTRQ_UPACTIVE = 1;
DRISIDE_RR_LIFTRQ_DOWNACTIVE = 2;
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%% 
FRSIDE_LIFTRQ_INACTIVE = 0;
FRSIDE_LIFTRQ_UPACTIVE = 1;
FRSIDE_LIFTRQ_DOWNACTIVE = 2;
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%% 
FRSIDE_WIN_INACTIVE = 0;
FRSIDE_WIN_UPACTIVE = 1;
FRSIDE_WIN_DOWNACTIVE = 2;
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%% 
RLSIDE_WIN_INACTIVE = 0;
RLSIDE_WIN_UPACTIVE = 1;
RLSIDE_WIN_DOWNACTIVE = 2;
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%% 
RLSIDE_LIFTRQ_INACTIVE = 0;
RLSIDE_LIFTRQ_UPACTIVE = 1;
RLSIDE_LIFTRQ_DOWNACTIVE = 2;
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%% 
RRSIDE_WIN_INACTIVE = 0;
RRSIDE_WIN_UPACTIVE = 1;
RRSIDE_WIN_DOWNACTIVE = 2;
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%% 
RRSIDE_LIFTRQ_INACTIVE = 0;
RRSIDE_LIFTRQ_UPACTIVE = 1;
RRSIDE_LIFTRQ_DOWNACTIVE = 2;
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%% 
FLSIDEDIAG_NORMAL = 0;
FLSIDEDIAG_UPSHORT = 1;
FLSIDEDIAG_UPOPEN = 2;
FLSIDEDIAG_UPLOCKED = 3;
FLSIDEDIAG_DOWNSHORT = 4;
FLSIDEDIAG_DOWNOPEN = 5;
FLSIDEDIAG_DOWNLOCKED = 6;
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%% 
FRSIDEDIAG_NORMAL = 0;
FRSIDEDIAG_UPSHORT = 1;
FRSIDEDIAG_UPOPEN = 2;
FRSIDEDIAG_UPLOCKED = 3;
FRSIDEDIAG_DOWNSHORT = 4;
FRSIDEDIAG_DOWNOPEN = 5;
FRSIDEDIAG_DOWNLOCKED = 6;
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%% 
RLSIDEDIAG_NORMAL = 0;
RLSIDEDIAG_UPSHORT = 1;
RLSIDEDIAG_UPOPEN = 2;
RLSIDEDIAG_UPLOCKED = 3;
RLSIDEDIAG_DOWNSHORT = 4;
RLSIDEDIAG_DOWNOPEN = 5;
RLSIDEDIAG_DOWNLOCKED = 6;
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%% 
RRSIDEDIAG_NORMAL = 0;
RRSIDEDIAG_UPSHORT = 1;
RRSIDEDIAG_UPOPEN = 2;
RRSIDEDIAG_UPLOCKED = 3;
RRSIDEDIAG_DOWNSHORT = 4;
RRSIDEDIAG_DOWNOPEN = 5;
RRSIDEDIAG_DOWNLOCKED = 6;
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%% 
DRISIDE_FL_WIN_NOADHE = 0;
DRISIDE_FL_WIN_UPADHE = 1;
DRISIDE_FL_WIN_DOWNADHE = 2;
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%% 
DRISIDE_FR_WIN_NOADHE = 0;
DRISIDE_FR_WIN_UPADHE = 1;
DRISIDE_FR_WIN_DOWNADHE = 2;
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%% 
DRISIDE_RL_WIN_NOADHE = 0;
DRISIDE_RL_WIN_UPADHE = 1;
DRISIDE_RL_WIN_DOWNADHE = 2;
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%% 
DRISIDE_RR_WIN_NOADHE = 0;
DRISIDE_RR_WIN_UPADHE = 1;
DRISIDE_RR_WIN_DOWNADHE = 2;
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%% 
FR_WIN_NOADHE = 0;
FR_WIN_UPADHE = 1;
FR_WIN_DOWNADHE = 2;
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%% 
RL_WIN_NOADHE = 0;
RL_WIN_UPADHE = 1;
RL_WIN_DOWNADHE = 2;
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%% 
RR_WIN_NOADHE = 0;
RR_WIN_UPADHE = 1;
RR_WIN_DOWNADHE = 2;
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%% 
FLSIDE_UPFB_NORMAL = 0;
FLSIDE_UPFB_SHORT = 1;
FLSIDE_UPFB_OPEN = 2;
FLSIDE_UPFB_LOCKED = 3;
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%% 
FRSIDE_UPFB_NORMAL = 0;
FRSIDE_UPFB_SHORT = 1;
FRSIDE_UPFB_OPEN = 2;
FRSIDE_UPFB_LOCKED = 3;
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%% 
RLSIDE_UPFB_NORMAL = 0;
RLSIDE_UPFB_SHORT = 1;
RLSIDE_UPFB_OPEN = 2;
RLSIDE_UPFB_LOCKED = 3;
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%% 
RRSIDE_UPFB_NORMAL = 0;
RRSIDE_UPFB_SHORT = 1;
RRSIDE_UPFB_OPEN = 2;
RRSIDE_UPFB_LOCKED = 3;
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%% 
FLSIDE_DOWNFB_NORMAL = 0;
FLSIDE_DOWNFB_SHORT = 1;
FLSIDE_DOWNFB_OPEN = 2;
FLSIDE_DOWNFB_LOCKED = 3;
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%% 
FRSIDE_DOWNFB_NORMAL = 0;
FRSIDE_DOWNFB_SHORT = 1;
FRSIDE_DOWNFB_OPEN = 2;
FRSIDE_DOWNFB_LOCKED = 3;
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%% 
RLSIDE_DOWNFB_NORMAL = 0;
RLSIDE_DOWNFB_SHORT = 1;
RLSIDE_DOWNFB_OPEN = 2;
RLSIDE_DOWNFB_LOCKED = 3;
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%% 
RRSIDE_DOWNFB_NORMAL = 0;
RRSIDE_DOWNFB_SHORT = 1;
RRSIDE_DOWNFB_OPEN = 2;
RRSIDE_DOWNFB_LOCKED = 3;
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%% 
BD1DDWINCMD_STOP = 0;
BD1DDWINCMD_MOVEUP = 1;
BD1DDWINCMD_MOVEDOWN = 2;
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%% 
BD1PDWINCMD_STOP = 0;
BD1PDWINCMD_MOVEUP = 1;
BD1PDWINCMD_MOVEDOWN = 2;
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%% 
BD1RLDWINCMD_STOP = 0;
BD1RLDWINCMD_MOVEUP = 1;
BD1RLDWINCMD_MOVEDOWN = 2;
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%% 
BD1RRDWINCMD_STOP = 0;
BD1RRDWINCMD_MOVEUP = 1;
BD1RRDWINCMD_MOVEDOWN = 2;
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%% 
DRIVWINUP_INACTIVE = 0;
DRIVWINUP_ACTIVE = 1;
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%% 
DRIVWINDOWN_INACTIVE = 0;
DRIVWINDOWN_ACTIVE = 1;
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%% 
PASSWINUP_INACTIVE = 0;
PASSWINUP_ACTIVE = 1;
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%% 
PASSWINDOWN_INACTIVE = 0;
PASSWINDOWN_ACTIVE = 1;
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%% 
RLWINUP_INACTIVE = 0;
RLWINUP_ACTIVE = 1;
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%% 
RLWINDOWN_INACTIVE = 0;
RLWINDOWN_ACTIVE = 1;
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%% 
RRWINUP_INACTIVE = 0;
RRWINUP_ACTIVE = 1;
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%% 
RRWINDOWN_INACTIVE = 0;
RRWINDOWN_ACTIVE = 1;
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%% 
DIAGWINCMD_FLINACTIVE = 0;
DIAGWINCMD_FLUP_ACTIVE = 1;
DIAGWINCMD_FLDOWN_ACTIVE = 2;
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%% 
DIAGWINCMD_FRINACTIVE = 0;
DIAGWINCMD_FRUP_ACTIVE = 1;
DIAGWINCMD_FRDOWN_ACTIVE = 2;
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%% 
DIAGWINCMD_RLINACTIVE = 0;
DIAGWINCMD_RLUP_ACTIVE = 1;
DIAGWINCMD_RLDOWN_ACTIVE = 2;
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%% 
DIAGWINCMD_RRINACTIVE = 0;
DIAGWINCMD_RRUP_ACTIVE = 1;
DIAGWINCMD_RRDOWN_ACTIVE = 2;
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%% 
F_FOGCTRLCMF_L_OFF = 0;
F_FOGCTRLCMF_L_ON = 1;
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%% 
F_FOGCTRLCMF_R_OFF = 0;
F_FOGCTRLCMF_R_ON = 1;
