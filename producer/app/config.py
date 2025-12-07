from pydantic_settings import BaseSettings


class AppConfig(BaseSettings):
    kafka_bootstrap_servers: str = "kafka:9092"
    kafka_topic: str = "transactions"
    csv_path: str = "/data/train.csv"
    chunk_size: int = 10_000

    class Config:
        extra = "ignore"