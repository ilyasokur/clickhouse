import asyncio

from .config import AppConfig
from .csv_source import PandasCsvRowSource
from .kafka_producer import AiokafkaMessageProducer
from .service import TransactionImportService


async def async_main() -> None:
    config = AppConfig()
    row_source = PandasCsvRowSource(
        csv_path=config.csv_path,
        chunk_size=config.chunk_size,
    )
    producer = AiokafkaMessageProducer(
        bootstrap_servers=config.kafka_bootstrap_servers,
    )
    service = TransactionImportService(
        row_source=row_source,
        producer=producer,
        topic=config.kafka_topic,
        log_every=10_000,
    )

    await service.run()


def main() -> None:
    asyncio.run(async_main())


if __name__ == "__main__":
    main()