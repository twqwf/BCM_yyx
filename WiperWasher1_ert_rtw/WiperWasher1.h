/*
 * File: WiperWasher1.h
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

#ifndef RTW_HEADER_WiperWasher1_h_
#define RTW_HEADER_WiperWasher1_h_
#ifndef WiperWasher1_COMMON_INCLUDES_
#define WiperWasher1_COMMON_INCLUDES_
#include "rtwtypes.h"
#endif                                 /* WiperWasher1_COMMON_INCLUDES_ */

#include "WiperWasher1_types.h"

/* Macros for accessing real-time model data structure */
#ifndef rtmGetErrorStatus
#define rtmGetErrorStatus(rtm)         ((rtm)->errorStatus)
#endif

#ifndef rtmSetErrorStatus
#define rtmSetErrorStatus(rtm, val)    ((rtm)->errorStatus = (val))
#endif

/* Block signals (default storage) */
typedef struct {
  real_T RWMotorProtect_Rqst;          /* '<Root>/RearWiperMotorProtection' */
  real_T RearWiperLSD;                 /* '<Root>/RearWiperCtrlLogic' */
  real_T RearWiper_InhibitRqst;        /* '<Root>/RearWiperCircuitDiag' */
  real_T RearWasher_InhibitRqst;       /* '<Root>/RearWiperCircuitDiag' */
} B_WiperWasher1_T;

/* Block states (default storage) for system '<Root>' */
typedef struct {
  real_T RearParkPosition_start;       /* '<Root>/RearWiperMotorProtection' */
  uint32_T temporalCounter_i1;         /* '<Root>/RearWiperMotorProtection' */
  uint32_T temporalCounter_i1_d;       /* '<Root>/RearWiperCtrlLogic' */
  int16_T durationCounter_1;           /* '<Root>/RearWiperCtrlLogic' */
  uint16_T temporalCounter_i1_o;       /* '<Root>/RearWasher' */
  uint8_T is_active_c3_WiperWasher1;   /* '<Root>/RearWiperMotorProtection' */
  uint8_T is_c3_WiperWasher1;          /* '<Root>/RearWiperMotorProtection' */
  uint8_T is_active_c1_WiperWasher1;   /* '<Root>/RearWiperCtrlLogic' */
  uint8_T is_c1_WiperWasher1;          /* '<Root>/RearWiperCtrlLogic' */
  uint8_T is_WasherMode;               /* '<Root>/RearWiperCtrlLogic' */
  uint8_T RearWiperCounter;            /* '<Root>/RearWiperCtrlLogic' */
  uint8_T is_active_c4_WiperWasher1;   /* '<Root>/RearWiperCircuitDiag' */
  uint8_T is_RearWiper;                /* '<Root>/RearWiperCircuitDiag' */
  uint8_T is_Error;                    /* '<Root>/RearWiperCircuitDiag' */
  uint8_T is_RearWasher;               /* '<Root>/RearWiperCircuitDiag' */
  uint8_T is_Error1;                   /* '<Root>/RearWiperCircuitDiag' */
  uint8_T is_active_c2_WiperWasher1;   /* '<Root>/RearWasher' */
  uint8_T is_c2_WiperWasher1;          /* '<Root>/RearWasher' */
  uint8_T is_Washer_On;                /* '<Root>/RearWasher' */
  boolean_T StartCnt;                  /* '<Root>/RearWiperCtrlLogic' */
} DW_WiperWasher1_T;

/* External inputs (root inport signals with default storage) */
typedef struct {
  real_T IGN_Status;                   /* '<Root>/IGN_Status' */
  real_T FrontWiperSwState;            /* '<Root>/FrontWiperSwState' */
  real_T TCM1_N_SLP;                   /* '<Root>/TCM1_N_SLP' */
  real_T ShiftSW_Reverse;              /* '<Root>/ShiftSW_Reverse' */
  real_T TrunkSw;                      /* '<Root>/TrunkSw' */
  real_T RearWasherSw;                 /* '<Root>/RearWasherSw' */
  real_T RearParkPosition;             /* '<Root>/RearParkPosition' */
  real_T RearWiperSw;                  /* '<Root>/RearWiperSw' */
  real_T RearWiperRelayFb;             /* '<Root>/RearWiperRelayFb' */
  real_T RearWiperCtrlCmd;             /* '<Root>/RearWiperCtrlCmd' */
  real_T RearWasherRelayFb;            /* '<Root>/RearWasherRelayFb' */
  real_T RearWasherCtrlCmd;            /* '<Root>/RearWasherCtrlCmd' */
  real_T SBCM_WorkingMode;             /* '<Root>/SBCM_WorkingMode' */
  real_T Set_RearWiperWasher;          /* '<Root>/Set_RearWiperWasher' */
  real_T DiagCmd_RearWiper;            /* '<Root>/DiagCmd_RearWiper' */
  real_T DiagCmd_RearWasher;           /* '<Root>/DiagCmd_RearWasher' */
} ExtU_WiperWasher1_T;

/* External outputs (root outports fed by signals with default storage) */
typedef struct {
  real_T RearWiperDiagSts;             /* '<Root>/RearWiperDiagSts' */
  real_T RearWasherDiagSts;            /* '<Root>/RearWasherDiagSts' */
  uint8_T RearWiperCrtlCmd;            /* '<Root>/RearWiperCrtlCmd' */
  uint8_T RearWasherCrtlCmd;           /* '<Root>/RearWasherCrtlCmd' */
} ExtY_WiperWasher1_T;

/* Real-time Model Data Structure */
struct tag_RTM_WiperWasher1_T {
  const char_T * volatile errorStatus;
};

/* Block signals (default storage) */
extern B_WiperWasher1_T WiperWasher1_B;

/* Block states (default storage) */
extern DW_WiperWasher1_T WiperWasher1_DW;

/* External inputs (root inport signals with default storage) */
extern ExtU_WiperWasher1_T WiperWasher1_U;

/* External outputs (root outports fed by signals with default storage) */
extern ExtY_WiperWasher1_T WiperWasher1_Y;

/* Model entry point functions */
extern void WiperWasher1_initialize(void);
extern void WiperWasher1_step(void);
extern void WiperWasher1_terminate(void);

/* Real-time Model object */
extern RT_MODEL_WiperWasher1_T *const WiperWasher1_M;

/*-
 * The generated code includes comments that allow you to trace directly
 * back to the appropriate location in the model.  The basic format
 * is <system>/block_name, where system is the system number (uniquely
 * assigned by Simulink) and block_name is the name of the block.
 *
 * Use the MATLAB hilite_system command to trace the generated code back
 * to the model.  For example,
 *
 * hilite_system('<S3>')    - opens system 3
 * hilite_system('<S3>/Kp') - opens and selects block Kp which resides in S3
 *
 * Here is the system hierarchy for this model
 *
 * '<Root>' : 'WiperWasher1'
 * '<S1>'   : 'WiperWasher1/RearWasher'
 * '<S2>'   : 'WiperWasher1/RearWasherArbitrator'
 * '<S3>'   : 'WiperWasher1/RearWiperArbitrator'
 * '<S4>'   : 'WiperWasher1/RearWiperCircuitDiag'
 * '<S5>'   : 'WiperWasher1/RearWiperCtrlLogic'
 * '<S6>'   : 'WiperWasher1/RearWiperMotorProtection'
 */
#endif                                 /* RTW_HEADER_WiperWasher1_h_ */

/*
 * File trailer for generated code.
 *
 * [EOF]
 */
