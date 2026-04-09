if [ ! -d "./logs" ]; then
    mkdir ./logs
fi

if [ ! -d "./logs/LongForecasting" ]; then
    mkdir ./logs/LongForecasting
fi

model_name=Autoregressive
torch_compile=1
e_layers=3
n_heads=8
d_model=0
dropout=0.1
ma_dropout=0.1
max_grad_norm=1
patience=12
random_seed=2024

# 七个目标数据集
data_names=("weather/weather.csv" "ETT-small/ETTm1.csv" "ETT-small/ETTm2.csv" "ETT-small/ETTh1.csv" "ETT-small/ETTh2.csv" "electricity/electricity.csv" "traffic/traffic.csv")
data_alias=("Weather" "ETTm1" "ETTm2" "ETTh1" "ETTh2" "ECL" "Traffic")
data_types=("custom" "ETTm1" "ETTm2" "ETTh1" "ETTh2" "custom" "custom")
enc_ins=(21 7 7 7 7 321 862)
batch_sizes=(32 32 32 32 32 32 32)
grad_accums=(1 1 1 1 1 1 1)

for i in $(seq 0 6); do
  data_name=${data_names[$i]}
  data_alias_current=${data_alias[$i]}
  data_type=${data_types[$i]}
  enc_in=${enc_ins[$i]}
  batch_size=${batch_sizes[$i]}
  gradient_accumulation=${grad_accums[$i]}
  seq_len=96

  for pred_len in 1024 2048; do
    for predictor in TwoStageSelfgatingRNNARMA; do

      echo "Running: $data_alias_current | pred_len=$pred_len | predictor=$predictor"

      python -u run_longExp.py \
        --is_training 1 \
        --root_path ./dataset/ \
        --data_path $data_name \
        --model_id $random_seed'_'$model_name'_'$predictor'_'$data_alias_current'_96_'$pred_len \
        --model $model_name \
        --data $data_type \
        --features M \
        --seq_len $seq_len \
        --label_len $seq_len \
        --pred_len $pred_len \
        --enc_in $enc_in \
        --des 'Exp' \
        --scale 1 \
        --plot_every 5 \
        --num_workers 8 \
        --train_epochs 100 \
        --max_grad_norm $max_grad_norm \
        --predictor $predictor \
        --e_layers $e_layers \
        --n_heads $n_heads \
        --d_model $d_model \
        --dropout $dropout \
        --ma_dropout $ma_dropout \
        --patience $patience \
        --random_seed $random_seed \
        --gradient_accumulation $gradient_accumulation \
        --use_amp \
        --pct_start 0.05 \
        --compile $torch_compile \
        --itr 1 \
        --batch_size $batch_size \
        --learning_rate 0.0006 >logs/LongForecasting/$random_seed'_'$model_name'_'$predictor'_'$data_alias_current'_96_'$pred_len'.log'

    done
  done
done
