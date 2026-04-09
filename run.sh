#!/bin/bash
# ============================================================
# Top-level run.sh: All models on all supported datasets
# ============================================================

ROOT_DIR=$(cd "$(dirname "$0")" && pwd)

# ============================================================
# MSD-Mixer
# ============================================================
echo "============================================================"
echo "Running MSD-Mixer"
echo "============================================================"
cd "$ROOT_DIR/MSD-Mixer"

echo ">>> MSD-Mixer: Long-Term Forecasting (ECL/ETTh1/ETTh2/ETTm1/ETTm2/Traffic/Weather/Exchange)"
python main.py ltf --dataset all

echo ">>> MSD-Mixer: Short-Term Forecasting (M4: yearly/quarterly/monthly/weekly/daily/hourly)"
python main.py stf --dataset all

echo ">>> MSD-Mixer: Imputation (ECL/ETTh1/ETTh2/ETTm1/ETTm2/Traffic/Weather/Exchange)"
python main.py imp --dataset all

echo ">>> MSD-Mixer: Anomaly Detection (SMD/MSL/SMAP/SWaT/PSM)"
python main.py ad --dataset all

echo ">>> MSD-Mixer: Classification (AWR/AF/CT/CR/FD/FM/MI/SCP1/SCP2/UWGL)"
python main.py cls --dataset all

# ============================================================
# Peri-midFormer
# ============================================================
echo "============================================================"
echo "Running Peri-midFormer"
echo "============================================================"
cd "$ROOT_DIR/Peri-midFormer"

echo ">>> Peri-midFormer: Long-Term Forecasting (96 look-back window)"
bash ./scripts/long_term_forecast/96_look-back_window/ECL_script/PerimidFormer.sh
bash ./scripts/long_term_forecast/96_look-back_window/Weather_script/PerimidFormer.sh
bash ./scripts/long_term_forecast/96_look-back_window/Traffic_script/PerimidFormer.sh
bash ./scripts/long_term_forecast/96_look-back_window/ETT_script/PerimidFormer_ETTh1.sh
bash ./scripts/long_term_forecast/96_look-back_window/ETT_script/PerimidFormer_ETTh2.sh
bash ./scripts/long_term_forecast/96_look-back_window/ETT_script/PerimidFormer_ETTm1.sh
bash ./scripts/long_term_forecast/96_look-back_window/ETT_script/PerimidFormer_ETTm2.sh
bash ./scripts/long_term_forecast/96_look-back_window/Exchange_script/PerimidFormer.sh

echo ">>> Peri-midFormer: Long-Term Forecasting (other look-back windows)"
bash ./scripts/long_term_forecast/ECL_script/PerimidFormer.sh
bash ./scripts/long_term_forecast/Weather_script/PerimidFormer.sh
bash ./scripts/long_term_forecast/Traffic_script/PerimidFormer.sh
bash ./scripts/long_term_forecast/ETT_script/PerimidFormer_ETTh1.sh
bash ./scripts/long_term_forecast/ETT_script/PerimidFormer_ETTh2.sh
bash ./scripts/long_term_forecast/ETT_script/PerimidFormer_ETTm1.sh
bash ./scripts/long_term_forecast/ETT_script/PerimidFormer_ETTm2.sh
bash ./scripts/long_term_forecast/Exchange_script/PerimidFormer.sh

echo ">>> Peri-midFormer: Short-Term Forecasting (M4)"
bash ./scripts/short_term_forecast/PerimidFormer_M4.sh

echo ">>> Peri-midFormer: Imputation (ECL/ETTh1/ETTh2/ETTm1/ETTm2/Weather)"
bash ./scripts/imputation/ECL_script/PerimidFormer.sh
bash ./scripts/imputation/ETT_script/PerimidFormer_ETTh1.sh
bash ./scripts/imputation/ETT_script/PerimidFormer_ETTh2.sh
bash ./scripts/imputation/ETT_script/PerimidFormer_ETTm1.sh
bash ./scripts/imputation/ETT_script/PerimidFormer_ETTm2.sh
bash ./scripts/imputation/Weather_script/PerimidFormer.sh

echo ">>> Peri-midFormer: Anomaly Detection (MSL/PSM/SMAP/SMD/SWAT)"
bash ./scripts/anomaly_detection/MSL/PerimidFormer.sh
bash ./scripts/anomaly_detection/PSM/PerimidFormer.sh
bash ./scripts/anomaly_detection/SMAP/PerimidFormer.sh
bash ./scripts/anomaly_detection/SMD/PerimidFormer.sh
bash ./scripts/anomaly_detection/SWAT/PerimidFormer.sh

echo ">>> Peri-midFormer: Classification (10 UEA datasets)"
bash ./scripts/classification/PerimidFormer_EthanolConcentration.sh
bash ./scripts/classification/PerimidFormer_FaceDetection.sh
bash ./scripts/classification/PerimidFormer_Handwriting.sh
bash ./scripts/classification/PerimidFormer_Heartbeat.sh
bash ./scripts/classification/PerimidFormer_JapaneseVowels.sh
bash ./scripts/classification/PerimidFormer_PEMS-SF.sh
bash ./scripts/classification/PerimidFormer_SelfRegulationSCP1.sh
bash ./scripts/classification/PerimidFormer_SelfRegulationSCP2.sh
bash ./scripts/classification/PerimidFormer_SpokenArabicDigits.sh
bash ./scripts/classification/PerimidFormer_UWaveGestureLibrary.sh

# ============================================================
# SimpleTM
# ============================================================
echo "============================================================"
echo "Running SimpleTM"
echo "============================================================"
cd "$ROOT_DIR/SimpleTM"

echo ">>> SimpleTM: Multivariate Forecasting (ECL/ETT/Traffic/Weather)"
bash ./scripts/multivariate_forecasting/ECL/SimpleTM.sh
bash ./scripts/multivariate_forecasting/ETT/SimpleTM_h1.sh
bash ./scripts/multivariate_forecasting/ETT/SimpleTM_h2.sh
bash ./scripts/multivariate_forecasting/ETT/SimpleTM_m1.sh
bash ./scripts/multivariate_forecasting/ETT/SimpleTM_m2.sh
bash ./scripts/multivariate_forecasting/Traffic/SimpleTM.sh
bash ./scripts/multivariate_forecasting/Weather/SimpleTM.sh

echo ">>> SimpleTM: Multivariate Forecasting (PEMS03/04/07/08)"
bash ./scripts/multivariate_forecasting/PEMS/SimpleTM_03.sh
bash ./scripts/multivariate_forecasting/PEMS/SimpleTM_04.sh
bash ./scripts/multivariate_forecasting/PEMS/SimpleTM_07.sh
bash ./scripts/multivariate_forecasting/PEMS/SimpleTM_08.sh

echo ">>> SimpleTM: Multivariate Forecasting (SolarEnergy)"
bash ./scripts/multivariate_forecasting/SolarEnergy/SimpleTM.sh

# ============================================================
# SOFTS
# ============================================================
echo "============================================================"
echo "Running SOFTS"
echo "============================================================"
cd "$ROOT_DIR/SOFTS"

echo ">>> SOFTS: Long-Term Forecasting (ECL/ETT/Traffic/Weather)"
bash ./scripts/long_term_forecast/ECL_script/SOFTS.sh
bash ./scripts/long_term_forecast/ETT_script/SOFTS_ETTh1.sh
bash ./scripts/long_term_forecast/ETT_script/SOFTS_ETTh2.sh
bash ./scripts/long_term_forecast/ETT_script/SOFTS_ETTm1.sh
bash ./scripts/long_term_forecast/ETT_script/SOFTS_ETTm2.sh
bash ./scripts/long_term_forecast/Traffic_script/SOFTS.sh
bash ./scripts/long_term_forecast/Weather_script/SOFTS.sh

echo ">>> SOFTS: Long-Term Forecasting (Solar)"
bash ./scripts/long_term_forecast/Solar_script/SOFTS.sh

echo ">>> SOFTS: Long-Term Forecasting (PEMS03/04/07/08)"
bash ./scripts/long_term_forecast/PEMS/SOFTS_03.sh
bash ./scripts/long_term_forecast/PEMS/SOFTS_04.sh
bash ./scripts/long_term_forecast/PEMS/SOFTS_07.sh
bash ./scripts/long_term_forecast/PEMS/SOFTS_08.sh

# ============================================================
# TPGN
# ============================================================
echo "============================================================"
echo "Running TPGN"
echo "============================================================"
cd "$ROOT_DIR/TPGN"

echo ">>> TPGN: Multivariate Forecasting (ECL/Weather/Traffic/ETT)"
bash ./scripts/multivariate_forecasting/ECL/TPGN.sh
bash ./scripts/multivariate_forecasting/Weather/TPGN.sh
bash ./scripts/multivariate_forecasting/Traffic/TPGN.sh
bash ./scripts/multivariate_forecasting/ETT/TPGN_h1.sh
bash ./scripts/multivariate_forecasting/ETT/TPGN_h2.sh
bash ./scripts/multivariate_forecasting/ETT/TPGN_m1.sh
bash ./scripts/multivariate_forecasting/ETT/TPGN_m2.sh

# ============================================================
# wave
# ============================================================
echo "============================================================"
echo "Running wave"
echo "============================================================"
cd "$ROOT_DIR/wave"

echo ">>> wave: Long-Term Forecasting (Weather/ETTm1/ETTm2/ETTh1/ETTh2/ECL/Traffic)"
bash run.sh

# ============================================================
# CALF
# ============================================================
echo "============================================================"
echo "Running CALF"
echo "============================================================"
cd "$ROOT_DIR/CALF"

echo ">>> CALF: Long-Term Forecasting (ETTh1/ETTh2/ETTm1/ETTm2/Electricity/Traffic/Weather)"
bash ./scripts/long_term_forecasting/ETTh1.sh
bash ./scripts/long_term_forecasting/ETTh2.sh
bash ./scripts/long_term_forecasting/ETTm1.sh
bash ./scripts/long_term_forecasting/ETTm2.sh
bash ./scripts/long_term_forecasting/electricity.sh
bash ./scripts/long_term_forecasting/traffic.sh
bash ./scripts/long_term_forecasting/weather.sh

echo ">>> CALF: Few-Shot Forecasting (ETTh1/ETTh2/ETTm1/ETTm2/Electricity/Illness/Traffic/Weather)"
bash ./scripts/few_shot_forecasting/ETTh1.sh
bash ./scripts/few_shot_forecasting/ETTh2.sh
bash ./scripts/few_shot_forecasting/ETTm1.sh
bash ./scripts/few_shot_forecasting/ETTm2.sh
bash ./scripts/few_shot_forecasting/electricity.sh
bash ./scripts/few_shot_forecasting/illness.sh
bash ./scripts/few_shot_forecasting/traffic.sh
bash ./scripts/few_shot_forecasting/weather.sh

echo ">>> CALF: Short-Term Forecasting (M4)"
bash ./scripts/short_term_forecasting/m4.sh

echo ">>> CALF: Zero-Shot Forecasting (ETTh1/ETTh2)"
bash ./scripts/zero_shot_forecasting/ETTh1.sh
bash ./scripts/zero_shot_forecasting/ETTh2.sh

# ============================================================
# FilterNet
# ============================================================
echo "============================================================"
echo "Running FilterNet"
echo "============================================================"
cd "$ROOT_DIR/FilterNet"

echo ">>> FilterNet PaiFilter: Long-Term Forecasting (ETTh1/ETTh2/ETTm1/ETTm2)"
bash ./scripts/PaiFilter/ETTh1.sh
bash ./scripts/PaiFilter/ETTh2.sh
bash ./scripts/PaiFilter/ETTm1.sh
bash ./scripts/PaiFilter/ETTm2.sh

echo ">>> FilterNet TexFilter: Long-Term Forecasting (ECL/Traffic/Weather)"
bash ./scripts/TexFilter/ECL.sh
bash ./scripts/TexFilter/Traffic.sh
bash ./scripts/TexFilter/Weather.sh

# ============================================================
# TQNet
# ============================================================
echo "============================================================"
echo "Running TQNet"
echo "============================================================"
cd "$ROOT_DIR/TQNet"

echo ">>> TQNet: Long-Term Forecasting (ETTh1/ETTh2/ETTm1/ETTm2/Electricity/Traffic/Weather/PEMS03/04/07/08/Solar)"
bash ./scripts/TQNet/etth1.sh
bash ./scripts/TQNet/etth2.sh
bash ./scripts/TQNet/ettm1.sh
bash ./scripts/TQNet/ettm2.sh
bash ./scripts/TQNet/electricity.sh
bash ./scripts/TQNet/traffic.sh
bash ./scripts/TQNet/weather.sh
bash ./scripts/TQNet/pems03.sh
bash ./scripts/TQNet/pems04.sh
bash ./scripts/TQNet/pems07.sh
bash ./scripts/TQNet/pems08.sh
bash ./scripts/TQNet/solar.sh

# ============================================================
# TimeBridge
# ============================================================
echo "============================================================"
echo "Running TimeBridge"
echo "============================================================"
cd "$ROOT_DIR/TimeBridge"

echo ">>> TimeBridge: Long-Term Forecasting (ETTh1/ETTh2/ETTm1/ETTm2/Weather/Electricity/Traffic)"
bash ./scripts/TimeBridge.sh

# ============================================================
# TimeLinear
# ============================================================
echo "============================================================"
echo "Running TimeLinear"
echo "============================================================"
cd "$ROOT_DIR/TimeLinear"

echo ">>> TimeLinear: Long-Term Forecasting (ETTh1/ETTh2/ETTm1/ETTm2/Weather/Traffic/ECL)"
bash ./scripts/long_term_forecast/ETT_script/TimeLinear_ETTh1.sh
bash ./scripts/long_term_forecast/ETT_script/TimeLinear_ETTh2.sh
bash ./scripts/long_term_forecast/ETT_script/TimeLinear_ETTm1.sh
bash ./scripts/long_term_forecast/ETT_script/TimeLinear_ETTm2.sh
bash ./scripts/long_term_forecast/Weather_script/TimeLinear.sh
bash ./scripts/long_term_forecast/Traffic_script/TimeLinear.sh
bash ./scripts/long_term_forecast/ECL_script/TimeLinear.sh

# ============================================================
# TimeMixer
# ============================================================
echo "============================================================"
echo "Running TimeMixer"
echo "============================================================"
cd "$ROOT_DIR/TimeMixer"

echo ">>> TimeMixer: Long-Term Forecasting (ECL/ETTh1/ETTh2/ETTm1/ETTm2/Traffic/Weather/Solar)"
bash ./scripts/long_term_forecast/ECL_script/TimeMixer_unify.sh
bash ./scripts/long_term_forecast/ETT_script/TimeMixer_ETTh1_unify.sh
bash ./scripts/long_term_forecast/ETT_script/TimeMixer_ETTh2_unify.sh
bash ./scripts/long_term_forecast/ETT_script/TimeMixer_ETTm1_unify.sh
bash ./scripts/long_term_forecast/ETT_script/TimeMixer_ETTm2_unify.sh
bash ./scripts/long_term_forecast/Traffic_script/TimeMixer_unify.sh
bash ./scripts/long_term_forecast/Weather_script/TimeMixer_unify.sh
bash ./scripts/long_term_forecast/Solar_script/TimeMixer_unify.sh

echo ">>> TimeMixer: Short-Term Forecasting (M4/PEMS)"
bash ./scripts/short_term_forecast/M4/TimeMixer.sh
bash ./scripts/short_term_forecast/PEMS/TimeMixer.sh

# ============================================================
# TimeMixer++
# ============================================================
echo "============================================================"
echo "Running TimeMixer++"
echo "============================================================"
cd "$ROOT_DIR/TimeMixer++"

echo ">>> TimeMixer++: Long-Term Forecasting (ECL/ETTh1/ETTh2/ETTm1/ETTm2/Traffic/Weather/Solar)"
bash ./scripts/long_term_forecast/ECL_script/TimeMixer_unify.sh
bash ./scripts/long_term_forecast/ETT_script/TimeMixer_ETTh1_unify.sh
bash ./scripts/long_term_forecast/ETT_script/TimeMixer_ETTh2_unify.sh
bash ./scripts/long_term_forecast/ETT_script/TimeMixer_ETTm1_unify.sh
bash ./scripts/long_term_forecast/ETT_script/TimeMixer_ETTm2_unify.sh
bash ./scripts/long_term_forecast/Traffic_script/TimeMixer_unify.sh
bash ./scripts/long_term_forecast/Weather_script/TimeMixer_unify.sh
bash ./scripts/long_term_forecast/Solar_script/TimeMixer_unify.sh

echo ">>> TimeMixer++: Short-Term Forecasting (M4/PEMS)"
bash ./scripts/short_term_forecast/M4/TimeMixer.sh
bash ./scripts/short_term_forecast/PEMS/TimeMixer.sh

# ============================================================
# TimeXer
# ============================================================
echo "============================================================"
echo "Running TimeXer"
echo "============================================================"
cd "$ROOT_DIR/TimeXer"

echo ">>> TimeXer: Exogenous Forecasting (ECL/Weather/Traffic/ETTh1/ETTh2/ETTm1/ETTm2/EPF/Meteorology)"
bash ./scripts/forecast_exogenous/ECL/TimeXer.sh
bash ./scripts/forecast_exogenous/Weather/TimeXer.sh
bash ./scripts/forecast_exogenous/Traffic/TimeXer.sh
bash ./scripts/forecast_exogenous/ETTh1/TimeXer.sh
bash ./scripts/forecast_exogenous/ETTh2/TimeXer.sh
bash ./scripts/forecast_exogenous/ETTm1/TimeXer.sh
bash ./scripts/forecast_exogenous/ETTm2/TimeXer.sh
bash ./scripts/forecast_exogenous/EPF/TimeXer.sh
bash ./scripts/forecast_exogenous/meteorology/temp.sh
bash ./scripts/forecast_exogenous/meteorology/wind.sh

echo ">>> TimeXer: Multivariate Forecasting (ECL/ETTh1/ETTh2/ETTm1/ETTm2/Traffic/Weather)"
bash ./scripts/multivariate/ECL/TimeXer.sh
bash ./scripts/multivariate/ETT/TimeXer_ETTh1.sh
bash ./scripts/multivariate/ETT/TimeXer_ETTh2.sh
bash ./scripts/multivariate/ETT/TimeXer_ETTm1.sh
bash ./scripts/multivariate/ETT/TimeXer_ETTm2.sh
bash ./scripts/multivariate/Traffic/TimeXer.sh
bash ./scripts/multivariate/Weather/TimeXer.sh

# ============================================================
# WPMixer
# ============================================================
echo "============================================================"
echo "Running WPMixer"
echo "============================================================"
cd "$ROOT_DIR/WPMixer"

echo ">>> WPMixer: Multivariate Long-Term Forecasting - Full HyperSearch (ETTh1/ETTh2/ETTm1/ETTm2/Weather/Electricity/Traffic)"
bash ./scripts/Full_HyperSearch/ETTh1_full_hyp.sh
bash ./scripts/Full_HyperSearch/ETTh2_full_hyp.sh
bash ./scripts/Full_HyperSearch/ETTm1_full_hyp.sh
bash ./scripts/Full_HyperSearch/ETTm2_full_hyp.sh
bash ./scripts/Full_HyperSearch/Weather_full_hyp.sh
bash ./scripts/Full_HyperSearch/Electricity_full_hyp.sh
bash ./scripts/Full_HyperSearch/Traffic_full_hyp.sh

echo ">>> WPMixer: Multivariate Long-Term Forecasting - Unified Setting (ETTh1/ETTh2/ETTm1/ETTm2/Weather/Electricity/Traffic)"
bash ./scripts/Unified/ETTh1_Unified_setup.sh
bash ./scripts/Unified/ETTh2_Unified_setup.sh
bash ./scripts/Unified/ETTm1_Unified_setup.sh
bash ./scripts/Unified/ETTm2_Unified_setup.sh
bash ./scripts/Unified/Weather_Unified_setup.sh
bash ./scripts/Unified/Electricity_Unified_setup.sh
bash ./scripts/Unified/Traffic_Unified_setup.sh

echo ">>> WPMixer: Univariate Long-Term Forecasting (ETTh1/ETTh2/ETTm1/ETTm2)"
bash ./scripts/Univariate/ETTh1_univariate.sh
bash ./scripts/Univariate/ETTh2_univariate.sh
bash ./scripts/Univariate/ETTm1_univariate.sh
bash ./scripts/Univariate/ETTm2_univariate.sh
