"""
Randomly drop a proportion of rows from a CSV file.
Usage: python drop_rows.py --input data.csv --output out.csv --ratio 0.1
"""
import argparse
import pandas as pd


def drop_rows(input_path: str, output_path: str, ratio: float, seed: int = 42) -> None:
    assert 0.0 < ratio < 1.0, "ratio must be between 0 and 1 (exclusive)"
    df = pd.read_csv(input_path)
    n_drop = int(len(df) * ratio)
    drop_idx = df.sample(n=n_drop, random_state=seed).index
    df_out = df.drop(index=drop_idx).reset_index(drop=True)
    df_out.to_csv(output_path, index=False)
    print(f"Original rows: {len(df)}, dropped: {n_drop}, remaining: {len(df_out)}")
    print(f"Saved to {output_path}")


if __name__ == "__main__":
    parser = argparse.ArgumentParser()
    parser.add_argument("--input",  required=True, help="Path to input CSV")
    parser.add_argument("--output", required=True, help="Path to output CSV")
    parser.add_argument("--ratio",  type=float, default=0.1,
                        help="Proportion of rows to drop (default: 0.1)")
    parser.add_argument("--seed",   type=int,   default=42)
    args = parser.parse_args()
    drop_rows(args.input, args.output, args.ratio, args.seed)
