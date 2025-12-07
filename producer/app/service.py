from typing import Final

from .interfaces import AbstractRowSource, AbstractMessageProducer


class TransactionImportService:
    def __init__(
        self,
        row_source: AbstractRowSource,
        producer: AbstractMessageProducer,
        topic: str,
        log_every: int = 10_000,
    ) -> None:
        self._row_source: Final = row_source
        self._producer: Final = producer
        self._topic: Final = topic
        self._log_every: Final = log_every

    async def run(self) -> None:
        await self._producer.start()
        count = 0
        try:
            for row in self._row_source.iter_rows():
                await self._producer.send(self._topic, row)
                count += 1

                if count % self._log_every == 0:
                    print(f"Sent {count} messages so far...")
        finally:
            print(f"Finished. Total messages sent: {count}")
            await self._producer.stop()