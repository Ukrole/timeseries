"""
Randomly replace a proportion of values in a proportion of columns with the column mean.
Usage: python replace_with_mean.py --input data.csv --output out.csv --col_ratio 0.3 --val_ratio 0.1
"""
import argparse
import numpy as np
import pandas as pd


def replace_with_mean(
    input_path: str,
    output_path: str,
    col_ratio: float,
    val_ratio: float,
    seed: int = 42,
) -> None:
    assert 0.0 < col_ratio <= 1.0, "col_ratio must be in (0, 1]"
    assert 0.0 < val_ratio <= 1.0, "val_ratio must be in (0, 1]"

    df = pd.read_csv(input_path)
    rng = np.random.default_rng(seed)

    # Only consider numeric columns
    numeric_cols = df.select_dtypes(include="number").columns.tolist()
    n_cols = max(1, int(len(numeric_cols) * col_ratio))
    chosen_cols = rng.choice(numeric_cols, size=n_cols, replace=False).tolist()

    total_replaced = 0
    for col in chosen_cols:
        col_mean = df[col].mean()
        n_replace = max(1, int(len(df) * val_ratio))
        replace_idx = rng.choice(df.index, size=n_replace, replace=False)
        df.loc[replace_idx, col] = col_mean
        total_replaced += n_replace

    df.to_csv(output_path, index=False)
    print(f"Numeric columns: {len(numeric_cols)}, selected columns ({col_ratio*100:.0f}%): {chosen_cols}")
    print(f"Replaced {val_ratio*100:.0f}% of values per column with column mean")
    print(f"Total cells replaced: {total_replaced}")
    print(f"Saved to {output_path}")


if __name__ == "__main__":
    parser = argparse.ArgumentParser()
    parser.add_argument("--input",     required=True, help="Path to input CSV")
    parser.add_argument("--output",    required=True, help="Path to output CSV")
    parser.add_argument("--col_ratio", type=float, default=0.3,
                        help="Proportion of numeric columns to select (default: 0.3)")
    parser.add_argument("--val_ratio", type=float, default=0.1,
                        help="Proportion of values in each selected column to replace (default: 0.1)")
    parser.add_argument("--seed",      type=int,   default=42)
    args = parser.parse_args()
    replace_with_mean(args.input, args.output, args.col_ratio, args.val_ratio, args.seed)
