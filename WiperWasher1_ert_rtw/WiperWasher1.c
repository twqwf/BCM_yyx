/*
 * File: WiperWasher1.c
 *
 * Code generated for Simulink model 'WiperWasher1'.
 *
 * Model version                  : 1.71
 * Simulink Coder version         : 9.6 (R2021b) 14-May-2021
 * C/C++ source code generated on : Wed Dec 30 11:10:48 2026
 *
 * Target selection: ert.tlc
 * Embedded hardware selection: STMicroelectronics->ST10/Super10
 * Code generation objectives: Unspecified
 * Validation result: Not run
 */

#include "WiperWasher1.h"
#include "WiperWasher1_private.h"

/* Named constants for Chart: '<Root>/RearWasher' */
#define WiperWasher1_IN_NO_ACTIVE_CHILD ((uint8_T)0U)
#define WiperWasher1_IN_Washer_Off     ((uint8_T)1U)
#define WiperWasher1_IN_Washer_On      ((uint8_T)2U)
#define WiperWasher1_IN_WiperRqst_OFF  ((uint8_T)1U)
#define WiperWasher1_IN_WiperRqst_ON   ((uint8_T)2U)

/* Named constants for Chart: '<Root>/RearWiperCircuitDiag' */
#define WiperWasher1_IN_Error          ((uint8_T)1U)
#define WiperWasher1_IN_Error1         ((uint8_T)1U)
#define WiperWasher1_IN_Error_OPEN     ((uint8_T)1U)
#define WiperWasher1_IN_Error_SHORT    ((uint8_T)2U)
#define WiperWasher1_IN_NoError        ((uint8_T)2U)
#define WiperWasher1_IN_NoError1       ((uint8_T)2U)

/* Named constants for Chart: '<Root>/RearWiperCtrlLogic' */
#define WiperWashe_IN_DetecParkPosition ((uint8_T)1U)
#define WiperWasher1_IN_Position_Dect  ((uint8_T)1U)
#define WiperWasher1_IN_RearWiperPause ((uint8_T)2U)
#define WiperWasher1_IN_RearWiper_OFF  ((uint8_T)3U)
#define WiperWasher1_IN_RearWiper_ON   ((uint8_T)4U)
#define WiperWasher1_IN_RearWiper_ON_p ((uint8_T)2U)
#define WiperWasher1_IN_WasherMode     ((uint8_T)5U)
#define WiperWasher1_IN_WiperPause     ((uint8_T)3U)

/* Named constants for Chart: '<Root>/RearWiperMotorProtection' */
#define WiperWasher1_IN_CheckTime      ((uint8_T)1U)
#define WiperWasher1_IN_MotorNormal    ((uint8_T)2U)
#define WiperWasher1_IN_MotorProtect   ((uint8_T)3U)

/* Block signals (default storage) */
B_WiperWasher1_T WiperWasher1_B;

/* Block states (default storage) */
DW_WiperWasher1_T WiperWasher1_DW;

/* External inputs (root inport signals with default storage) */
ExtU_WiperWasher1_T WiperWasher1_U;

/* External outputs (root outports fed by signals with default storage) */
ExtY_WiperWasher1_T WiperWasher1_Y;

/* Real-time model */
static RT_MODEL_WiperWasher1_T WiperWasher1_M_;
RT_MODEL_WiperWasher1_T *const WiperWasher1_M = &WiperWasher1_M_;

/* Model step function */
void WiperWasher1_step(void)
{
  real_T RearParkPosition_prev;
  int16_T rtb_RearWasherRqst;
  int16_T rtb_RearWasherWiperRqst;
  boolean_T aVarTruthTableCondition_2;
  boolean_T aVarTruthTableCondition_3;
  boolean_T aVarTruthTableCondition_4;
  boolean_T aVarTruthTableCondition_5;
  boolean_T aVarTruthTableCondition_6;
  boolean_T aVarTruthTableCondition_7;
  boolean_T aVarTruthTableCondition_8;
  boolean_T tmp_0;
  boolean_T tmp_1;

  /* Chart: '<Root>/RearWiperCircuitDiag' incorporates:
   *  Inport: '<Root>/IGN_Status'
   *  Inport: '<Root>/RearWasherCtrlCmd'
   *  Inport: '<Root>/RearWasherRelayFb'
   *  Inport: '<Root>/RearWasherSw'
   *  Inport: '<Root>/RearWiperCtrlCmd'
   *  Inport: '<Root>/RearWiperRelayFb'
   *  Inport: '<Root>/RearWiperSw'
   */
  if (WiperWasher1_DW.is_active_c4_WiperWasher1 == 0U) {
    WiperWasher1_DW.is_active_c4_WiperWasher1 = 1U;
    WiperWasher1_DW.is_RearWasher = WiperWasher1_IN_NoError1;
    WiperWasher1_B.RearWasher_InhibitRqst = 0.0;

    /* Outport: '<Root>/RearWasherDiagSts' */
    WiperWasher1_Y.RearWasherDiagSts = 0.0;
    WiperWasher1_DW.is_RearWiper = WiperWasher1_IN_NoError;
    WiperWasher1_B.RearWiper_InhibitRqst = 0.0;

    /* Outport: '<Root>/RearWiperDiagSts' */
    WiperWasher1_Y.RearWiperDiagSts = 0.0;
  } else {
    if (WiperWasher1_DW.is_RearWasher == WiperWasher1_IN_Error1) {
      if ((WiperWasher1_U.IGN_Status == 0.0) || (WiperWasher1_U.RearWasherSw ==
           0.0)) {
        WiperWasher1_DW.is_Error1 = WiperWasher1_IN_NO_ACTIVE_CHILD;
        WiperWasher1_DW.is_RearWasher = WiperWasher1_IN_NoError1;
        WiperWasher1_B.RearWasher_InhibitRqst = 0.0;

        /* Outport: '<Root>/RearWasherDiagSts' */
        WiperWasher1_Y.RearWasherDiagSts = 0.0;
      } else if (WiperWasher1_DW.is_Error1 == WiperWasher1_IN_Error_OPEN) {
        /* Outport: '<Root>/RearWasherDiagSts' */
        WiperWasher1_Y.RearWasherDiagSts = 2.0;
      } else {
        /* case IN_Error_SHORT: */
        WiperWasher1_B.RearWasher_InhibitRqst = 1.0;

        /* Outport: '<Root>/RearWasherDiagSts' */
        WiperWasher1_Y.RearWasherDiagSts = 1.0;
      }
    } else {
      /* case IN_NoError1: */
      WiperWasher1_B.RearWasher_InhibitRqst = 0.0;

      /* Outport: '<Root>/RearWasherDiagSts' */
      WiperWasher1_Y.RearWasherDiagSts = 0.0;
      if ((WiperWasher1_U.RearWasherCtrlCmd == 1.0) &&
          (WiperWasher1_U.RearWasherRelayFb == 2.0)) {
        WiperWasher1_DW.is_RearWasher = WiperWasher1_IN_Error1;
        WiperWasher1_DW.is_Error1 = WiperWasher1_IN_Error_OPEN;

        /* Outport: '<Root>/RearWasherDiagSts' */
        WiperWasher1_Y.RearWasherDiagSts = 2.0;
      } else if ((WiperWasher1_U.RearWasherCtrlCmd == 1.0) &&
                 (WiperWasher1_U.RearWasherRelayFb == 1.0)) {
        WiperWasher1_DW.is_RearWasher = WiperWasher1_IN_Error1;
        WiperWasher1_DW.is_Error1 = WiperWasher1_IN_Error_SHORT;
        WiperWasher1_B.RearWasher_InhibitRqst = 1.0;

        /* Outport: '<Root>/RearWasherDiagSts' */
        WiperWasher1_Y.RearWasherDiagSts = 1.0;
      }
    }

    if (WiperWasher1_DW.is_RearWiper == WiperWasher1_IN_Error) {
      if ((WiperWasher1_U.IGN_Status == 0.0) || (WiperWasher1_U.RearWiperSw ==
           0.0)) {
        WiperWasher1_DW.is_Error = WiperWasher1_IN_NO_ACTIVE_CHILD;
        WiperWasher1_DW.is_RearWiper = WiperWasher1_IN_NoError;
        WiperWasher1_B.RearWiper_InhibitRqst = 0.0;

        /* Outport: '<Root>/RearWiperDiagSts' */
        WiperWasher1_Y.RearWiperDiagSts = 0.0;
      } else if (WiperWasher1_DW.is_Error == WiperWasher1_IN_Error_OPEN) {
        /* Outport: '<Root>/RearWiperDiagSts' */
        WiperWasher1_Y.RearWiperDiagSts = 2.0;
      } else {
        /* case IN_Error_SHORT: */
        WiperWasher1_B.RearWiper_InhibitRqst = 1.0;

        /* Outport: '<Root>/RearWiperDiagSts' */
        WiperWasher1_Y.RearWiperDiagSts = 1.0;
      }
    } else {
      /* case IN_NoError: */
      WiperWasher1_B.RearWiper_InhibitRqst = 0.0;

      /* Outport: '<Root>/RearWiperDiagSts' */
      WiperWasher1_Y.RearWiperDiagSts = 0.0;
      if ((WiperWasher1_U.RearWiperCtrlCmd == 1.0) &&
          (WiperWasher1_U.RearWiperRelayFb == 2.0)) {
        WiperWasher1_DW.is_RearWiper = WiperWasher1_IN_Error;
        WiperWasher1_DW.is_Error = WiperWasher1_IN_Error_OPEN;

        /* Outport: '<Root>/RearWiperDiagSts' */
        WiperWasher1_Y.RearWiperDiagSts = 2.0;
      } else if ((WiperWasher1_U.RearWiperCtrlCmd == 1.0) &&
                 (WiperWasher1_U.RearWiperRelayFb == 1.0)) {
        WiperWasher1_DW.is_RearWiper = WiperWasher1_IN_Error;
        WiperWasher1_DW.is_Error = WiperWasher1_IN_Error_SHORT;
        WiperWasher1_B.RearWiper_InhibitRqst = 1.0;

        /* Outport: '<Root>/RearWiperDiagSts' */
        WiperWasher1_Y.RearWiperDiagSts = 1.0;
      }
    }
  }

  /* End of Chart: '<Root>/RearWiperCircuitDiag' */

  /* Chart: '<Root>/RearWiperMotorProtection' incorporates:
   *  Inport: '<Root>/IGN_Status'
   *  Inport: '<Root>/RearParkPosition'
   *  Inport: '<Root>/RearWiperSw'
   */
  if (WiperWasher1_DW.temporalCounter_i1 < MAX_uint32_T) {
    WiperWasher1_DW.temporalCounter_i1++;
  }

  RearParkPosition_prev = WiperWasher1_DW.RearParkPosition_start;
  WiperWasher1_DW.RearParkPosition_start = WiperWasher1_U.RearParkPosition;
  if (WiperWasher1_DW.is_active_c3_WiperWasher1 == 0U) {
    WiperWasher1_DW.is_active_c3_WiperWasher1 = 1U;
    WiperWasher1_DW.is_c3_WiperWasher1 = WiperWasher1_IN_MotorNormal;
    WiperWasher1_B.RWMotorProtect_Rqst = 0.0;
  } else {
    switch (WiperWasher1_DW.is_c3_WiperWasher1) {
     case WiperWasher1_IN_CheckTime:
      if ((WiperWasher1_DW.temporalCounter_i1 >= 1200UL) &&
          (WiperWasher1_U.RearParkPosition == 0.0)) {
        WiperWasher1_DW.is_c3_WiperWasher1 = WiperWasher1_IN_MotorProtect;
        WiperWasher1_B.RWMotorProtect_Rqst = 1.0;
      } else if (WiperWasher1_U.RearParkPosition == 1.0) {
        WiperWasher1_DW.is_c3_WiperWasher1 = WiperWasher1_IN_MotorNormal;
        WiperWasher1_B.RWMotorProtect_Rqst = 0.0;
      }
      break;

     case WiperWasher1_IN_MotorNormal:
      WiperWasher1_B.RWMotorProtect_Rqst = 0.0;
      if ((RearParkPosition_prev != WiperWasher1_DW.RearParkPosition_start) &&
          (WiperWasher1_DW.RearParkPosition_start == 0.0)) {
        WiperWasher1_DW.is_c3_WiperWasher1 = WiperWasher1_IN_CheckTime;
        WiperWasher1_DW.temporalCounter_i1 = 0UL;
      }
      break;

     default:
      /* case IN_MotorProtect: */
      WiperWasher1_B.RWMotorProtect_Rqst = 1.0;
      if ((WiperWasher1_U.IGN_Status == 0.0) || (WiperWasher1_U.RearWiperSw ==
           0.0)) {
        WiperWasher1_DW.is_c3_WiperWasher1 = WiperWasher1_IN_MotorNormal;
        WiperWasher1_B.RWMotorProtect_Rqst = 0.0;
      }
      break;
    }
  }

  /* End of Chart: '<Root>/RearWiperMotorProtection' */

  /* Chart: '<Root>/RearWasher' incorporates:
   *  Inport: '<Root>/IGN_Status'
   *  Inport: '<Root>/RearWasherSw'
   */
  if (WiperWasher1_DW.temporalCounter_i1_o < MAX_uint16_T) {
    WiperWasher1_DW.temporalCounter_i1_o++;
  }

  if (WiperWasher1_DW.is_active_c2_WiperWasher1 == 0U) {
    WiperWasher1_DW.is_active_c2_WiperWasher1 = 1U;
    WiperWasher1_DW.is_c2_WiperWasher1 = WiperWasher1_IN_Washer_Off;
    rtb_RearWasherRqst = 0;
    rtb_RearWasherWiperRqst = 0;
  } else if (WiperWasher1_DW.is_c2_WiperWasher1 == WiperWasher1_IN_Washer_Off) {
    rtb_RearWasherRqst = 0;
    rtb_RearWasherWiperRqst = 0;
    if ((WiperWasher1_U.IGN_Status == 2.0) && (WiperWasher1_U.RearWasherSw ==
         1.0)) {
      WiperWasher1_DW.is_c2_WiperWasher1 = WiperWasher1_IN_Washer_On;
      rtb_RearWasherRqst = 1;
      WiperWasher1_DW.is_Washer_On = WiperWasher1_IN_WiperRqst_OFF;
      WiperWasher1_DW.temporalCounter_i1_o = 0U;
    }
  } else {
    /* case IN_Washer_On: */
    rtb_RearWasherRqst = 1;
    if ((WiperWasher1_U.IGN_Status != 2.0) || (WiperWasher1_U.RearWasherSw ==
         0.0)) {
      WiperWasher1_DW.is_Washer_On = WiperWasher1_IN_NO_ACTIVE_CHILD;
      WiperWasher1_DW.is_c2_WiperWasher1 = WiperWasher1_IN_Washer_Off;
      rtb_RearWasherRqst = 0;
      rtb_RearWasherWiperRqst = 0;
    } else if (WiperWasher1_DW.is_Washer_On == WiperWasher1_IN_WiperRqst_OFF) {
      rtb_RearWasherWiperRqst = 0;
      if (WiperWasher1_DW.temporalCounter_i1_o >= 30U) {
        WiperWasher1_DW.is_Washer_On = WiperWasher1_IN_WiperRqst_ON;
        rtb_RearWasherWiperRqst = 1;
      }
    } else {
      /* case IN_WiperRqst_ON: */
      rtb_RearWasherWiperRqst = 1;
    }
  }

  /* End of Chart: '<Root>/RearWasher' */

  /* Chart: '<Root>/RearWiperCtrlLogic' incorporates:
   *  Inport: '<Root>/FrontWiperSwState'
   *  Inport: '<Root>/IGN_Status'
   *  Inport: '<Root>/RearParkPosition'
   *  Inport: '<Root>/RearWiperSw'
   *  Inport: '<Root>/ShiftSW_Reverse'
   *  Inport: '<Root>/TCM1_N_SLP'
   *  Inport: '<Root>/TrunkSw'
   */
  if (WiperWasher1_DW.temporalCounter_i1_d < MAX_uint32_T) {
    WiperWasher1_DW.temporalCounter_i1_d++;
  }

  if (WiperWasher1_DW.is_active_c1_WiperWasher1 == 0U) {
    WiperWasher1_DW.is_active_c1_WiperWasher1 = 1U;
    WiperWasher1_DW.durationCounter_1 = 0;
    WiperWasher1_DW.is_c1_WiperWasher1 = WiperWasher1_IN_RearWiper_OFF;
    WiperWasher1_B.RearWiperLSD = 0.0;
  } else {
    switch (WiperWasher1_DW.is_c1_WiperWasher1) {
     case WiperWasher1_IN_Position_Dect:
      if (WiperWasher1_U.RearParkPosition == 1.0) {
        WiperWasher1_DW.durationCounter_1 = 0;
        WiperWasher1_DW.is_c1_WiperWasher1 = WiperWasher1_IN_RearWiper_OFF;
        WiperWasher1_B.RearWiperLSD = 0.0;
      }
      break;

     case WiperWasher1_IN_RearWiperPause:
      if (WiperWasher1_DW.temporalCounter_i1_d >= 500UL) {
        WiperWasher1_DW.is_c1_WiperWasher1 = WiperWasher1_IN_RearWiper_ON;
        WiperWasher1_B.RearWiperLSD = 1.0;
      }
      break;

     case WiperWasher1_IN_RearWiper_OFF:
      {
        int16_T tmp;
        WiperWasher1_B.RearWiperLSD = 0.0;
        if (!(WiperWasher1_U.RearWiperSw == 1.0)) {
          WiperWasher1_DW.durationCounter_1 = 0;
        }

        tmp = WiperWasher1_DW.durationCounter_1;
        if (WiperWasher1_DW.durationCounter_1 < 0) {
          tmp = 0;
        }

        if (((WiperWasher1_U.IGN_Status == 2.0) && ((uint16_T)tmp >= 30U)) ||
            ((WiperWasher1_U.IGN_Status == 2.0) &&
             (WiperWasher1_U.FrontWiperSwState != 0.0) &&
             ((WiperWasher1_U.ShiftSW_Reverse == 1.0) ||
              (WiperWasher1_U.TCM1_N_SLP == 2.0)))) {
          WiperWasher1_DW.is_c1_WiperWasher1 = WiperWasher1_IN_RearWiper_ON;
          WiperWasher1_B.RearWiperLSD = 1.0;
        } else if (rtb_RearWasherWiperRqst == 1) {
          WiperWasher1_DW.is_c1_WiperWasher1 = WiperWasher1_IN_WasherMode;
          WiperWasher1_DW.StartCnt = false;
          WiperWasher1_DW.RearWiperCounter = 0U;
          WiperWasher1_DW.is_WasherMode = WiperWasher1_IN_RearWiper_ON_p;
        }
      }
      break;

     case WiperWasher1_IN_RearWiper_ON:
      WiperWasher1_B.RearWiperLSD = 1.0;
      if ((WiperWasher1_U.IGN_Status != 2.0) && (WiperWasher1_U.RearWiperSw ==
           0.0)) {
        WiperWasher1_DW.is_c1_WiperWasher1 = WiperWasher1_IN_Position_Dect;
      } else if ((WiperWasher1_U.IGN_Status == 2.0) && (WiperWasher1_U.TrunkSw ==
                  1.0)) {
        WiperWasher1_DW.is_c1_WiperWasher1 = WiperWasher1_IN_RearWiperPause;
        WiperWasher1_DW.temporalCounter_i1_d = 0UL;
      }
      break;

     default:
      {
        /* case IN_WasherMode: */
        switch (WiperWasher1_DW.is_WasherMode) {
         case WiperWashe_IN_DetecParkPosition:
          WiperWasher1_B.RearWiperLSD = 1.0;
          if (WiperWasher1_U.RearParkPosition == 1.0) {
            WiperWasher1_DW.is_WasherMode = WiperWasher1_IN_NO_ACTIVE_CHILD;
            WiperWasher1_DW.durationCounter_1 = 0;
            WiperWasher1_DW.is_c1_WiperWasher1 = WiperWasher1_IN_RearWiper_OFF;
            WiperWasher1_B.RearWiperLSD = 0.0;
          }
          break;

         case WiperWasher1_IN_RearWiper_ON_p:
          {
            if ((WiperWasher1_U.RearWiperSw == 0.0) && (rtb_RearWasherWiperRqst ==
                 0)) {
              WiperWasher1_DW.StartCnt = true;
              WiperWasher1_DW.is_WasherMode = WiperWasher1_IN_RearWiper_ON_p;
            } else if (WiperWasher1_DW.StartCnt &&
                       (WiperWasher1_U.RearParkPosition == 1.0)) {
              int16_T tmp;
              tmp = WiperWasher1_DW.RearWiperCounter + 1;
              if (WiperWasher1_DW.RearWiperCounter + 1 > 255) {
                tmp = 255;
              }

              WiperWasher1_DW.RearWiperCounter = (uint8_T)tmp;
              WiperWasher1_DW.is_WasherMode = WiperWasher1_IN_RearWiper_ON_p;
            } else if (WiperWasher1_DW.RearWiperCounter >= 3) {
              WiperWasher1_DW.is_WasherMode = WiperWasher1_IN_WiperPause;
              WiperWasher1_DW.temporalCounter_i1_d = 0UL;
              WiperWasher1_B.RearWiperLSD = 0.0;
            }
          }
          break;

         default:
          /* case IN_WiperPause: */
          WiperWasher1_B.RearWiperLSD = 0.0;
          if (WiperWasher1_DW.temporalCounter_i1_d >= 300UL) {
            WiperWasher1_DW.is_WasherMode = WiperWashe_IN_DetecParkPosition;
            WiperWasher1_B.RearWiperLSD = 1.0;
          }
          break;
        }
      }
      break;
    }
  }

  if (WiperWasher1_U.RearWiperSw == 1.0) {
    WiperWasher1_DW.durationCounter_1++;
  } else {
    WiperWasher1_DW.durationCounter_1 = 0;
  }

  /* End of Chart: '<Root>/RearWiperCtrlLogic' */

  /* Truth Table: '<Root>/RearWiperArbitrator' incorporates:
   *  Inport: '<Root>/DiagCmd_RearWiper'
   *  Inport: '<Root>/SBCM_WorkingMode'
   *  Inport: '<Root>/Set_RearWiperWasher'
   */
  aVarTruthTableCondition_2 = (WiperWasher1_U.Set_RearWiperWasher == 1.0);
  aVarTruthTableCondition_3 = (WiperWasher1_U.SBCM_WorkingMode == 4.0);
  aVarTruthTableCondition_4 = (WiperWasher1_U.SBCM_WorkingMode == 0.0);
  aVarTruthTableCondition_5 = (WiperWasher1_U.SBCM_WorkingMode == 1.0);
  aVarTruthTableCondition_6 = (WiperWasher1_B.RWMotorProtect_Rqst == 1.0);
  aVarTruthTableCondition_7 = (WiperWasher1_B.RearWiperLSD == 1.0);
  aVarTruthTableCondition_8 = (WiperWasher1_U.DiagCmd_RearWiper == 1.0);
  if (WiperWasher1_B.RearWiper_InhibitRqst == 1.0) {
    /* Outport: '<Root>/RearWiperCrtlCmd' */
    /*  Example action 2 called from D3 column in condition table */
    WiperWasher1_Y.RearWiperCrtlCmd = 0U;
  } else {
    tmp_0 = !aVarTruthTableCondition_5;
    tmp_1 = !aVarTruthTableCondition_4;
    if (aVarTruthTableCondition_3 && tmp_1 && tmp_0) {
      /* Outport: '<Root>/RearWiperCrtlCmd' */
      /*  Example action 2 called from D3 column in condition table */
      WiperWasher1_Y.RearWiperCrtlCmd = 0U;
    } else {
      aVarTruthTableCondition_3 = !aVarTruthTableCondition_3;
      if (aVarTruthTableCondition_3 && aVarTruthTableCondition_6) {
        /* Outport: '<Root>/RearWiperCrtlCmd' */
        /*  Example action 2 called from D3 column in condition table */
        WiperWasher1_Y.RearWiperCrtlCmd = 0U;
      } else {
        aVarTruthTableCondition_6 = !aVarTruthTableCondition_6;
        if (aVarTruthTableCondition_2 && aVarTruthTableCondition_3 &&
            aVarTruthTableCondition_4 && tmp_0 && aVarTruthTableCondition_6 &&
            aVarTruthTableCondition_7) {
          /* Outport: '<Root>/RearWiperCrtlCmd' */
          /*  Example action 1 called from D1 & D2 column in condition table */
          WiperWasher1_Y.RearWiperCrtlCmd = 1U;
        } else if (aVarTruthTableCondition_2 && aVarTruthTableCondition_3 &&
                   aVarTruthTableCondition_4 && tmp_0 &&
                   aVarTruthTableCondition_6 && (!aVarTruthTableCondition_7)) {
          /* Outport: '<Root>/RearWiperCrtlCmd' */
          /*  Example action 2 called from D3 column in condition table */
          WiperWasher1_Y.RearWiperCrtlCmd = 0U;
        } else {
          tmp_0 = (aVarTruthTableCondition_3 && tmp_1 &&
                   aVarTruthTableCondition_5 && aVarTruthTableCondition_6);
          if (tmp_0 && aVarTruthTableCondition_8) {
            /* Outport: '<Root>/RearWiperCrtlCmd' */
            /*  Example action 1 called from D1 & D2 column in condition table */
            WiperWasher1_Y.RearWiperCrtlCmd = 1U;
          } else if (tmp_0 && (!aVarTruthTableCondition_8)) {
            /* Outport: '<Root>/RearWiperCrtlCmd' */
            /*  Example action 2 called from D3 column in condition table */
            WiperWasher1_Y.RearWiperCrtlCmd = 0U;
          } else {
            /* Outport: '<Root>/RearWiperCrtlCmd' */
            /*  Default */
            /*  Example action 2 called from D3 column in condition table */
            WiperWasher1_Y.RearWiperCrtlCmd = 0U;
          }
        }
      }
    }
  }

  /* End of Truth Table: '<Root>/RearWiperArbitrator' */

  /* Truth Table: '<Root>/RearWasherArbitrator' incorporates:
   *  Inport: '<Root>/DiagCmd_RearWasher'
   *  Inport: '<Root>/SBCM_WorkingMode'
   *  Inport: '<Root>/Set_RearWiperWasher'
   */
  aVarTruthTableCondition_3 = (WiperWasher1_U.SBCM_WorkingMode == 4.0);
  aVarTruthTableCondition_4 = (WiperWasher1_U.SBCM_WorkingMode == 0.0);
  aVarTruthTableCondition_5 = (WiperWasher1_U.SBCM_WorkingMode == 1.0);
  aVarTruthTableCondition_6 = (rtb_RearWasherRqst == 1);
  aVarTruthTableCondition_7 = (WiperWasher1_U.DiagCmd_RearWasher == 1.0);
  if (WiperWasher1_U.Set_RearWiperWasher == 0.0) {
    /* Outport: '<Root>/RearWasherCrtlCmd' */
    /*  Example action 2 called from D3 column in condition table */
    WiperWasher1_Y.RearWasherCrtlCmd = 0U;
  } else if (WiperWasher1_B.RearWasher_InhibitRqst == 1.0) {
    /* Outport: '<Root>/RearWasherCrtlCmd' */
    /*  Example action 2 called from D3 column in condition table */
    WiperWasher1_Y.RearWasherCrtlCmd = 0U;
  } else {
    tmp_0 = !aVarTruthTableCondition_5;
    tmp_1 = !aVarTruthTableCondition_4;
    if (aVarTruthTableCondition_3 && tmp_1 && tmp_0) {
      /* Outport: '<Root>/RearWasherCrtlCmd' */
      /*  Example action 2 called from D3 column in condition table */
      WiperWasher1_Y.RearWasherCrtlCmd = 0U;
    } else {
      aVarTruthTableCondition_3 = !aVarTruthTableCondition_3;
      tmp_0 = (aVarTruthTableCondition_3 && aVarTruthTableCondition_4 && tmp_0);
      if (tmp_0 && aVarTruthTableCondition_6) {
        /* Outport: '<Root>/RearWasherCrtlCmd' */
        /*  Example action 1 called from D1 & D2 column in condition table */
        WiperWasher1_Y.RearWasherCrtlCmd = 1U;
      } else if (tmp_0 && (!aVarTruthTableCondition_6)) {
        /* Outport: '<Root>/RearWasherCrtlCmd' */
        /*  Example action 2 called from D3 column in condition table */
        WiperWasher1_Y.RearWasherCrtlCmd = 0U;
      } else {
        tmp_0 = (aVarTruthTableCondition_3 && tmp_1 && aVarTruthTableCondition_5);
        if (tmp_0 && aVarTruthTableCondition_7) {
          /* Outport: '<Root>/RearWasherCrtlCmd' */
          /*  Example action 1 called from D1 & D2 column in condition table */
          WiperWasher1_Y.RearWasherCrtlCmd = 1U;
        } else if (tmp_0 && (!aVarTruthTableCondition_7)) {
          /* Outport: '<Root>/RearWasherCrtlCmd' */
          /*  Example action 2 called from D3 column in condition table */
          WiperWasher1_Y.RearWasherCrtlCmd = 0U;
        } else {
          /* Outport: '<Root>/RearWasherCrtlCmd' */
          /*  Default */
          /*  Example action 2 called from D3 column in condition table */
          WiperWasher1_Y.RearWasherCrtlCmd = 0U;
        }
      }
    }
  }

  /* End of Truth Table: '<Root>/RearWasherArbitrator' */
}

/* Model initialize function */
void WiperWasher1_initialize(void)
{
  /* (no initialization code required) */
}

/* Model terminate function */
void WiperWasher1_terminate(void)
{
  /* (no terminate code required) */
}

/*
 * File trailer for generated code.
 *
 * [EOF]
 */
