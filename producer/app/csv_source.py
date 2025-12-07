from typing import Dict, Any, Iterable
import os

import pandas as pd


def _row_to_plain_dict(row: pd.Series) -> Dict[str, Any]:
    row = row.where(pd.notna(row), None)

    result: Dict[str, Any] = {}
    for key, value in row.items():
        if hasattr(value, "item"):
            value = value.item()
        result[key] = value
    return result


class PandasCsvRowSource:
    def __init__(self, csv_path: str, chunk_size: int = 10_000) -> None:
        self._csv_path = csv_path
        self._chunk_size = chunk_size

    def iter_rows(self) -> Iterable[Dict[str, Any]]:
        if not os.path.exists(self._csv_path):
            raise FileNotFoundError(
                f"CSV file not found at {self._csv_path}. "
            )

        for chunk in pd.read_csv(self._csv_path, chunksize=self._chunk_size):
            for _, row in chunk.iterrows():
                yield _row_to_plain_dict(row)