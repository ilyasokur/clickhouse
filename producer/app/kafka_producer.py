import asyncio
import json
from typing import Dict, Any, Optional

from aiokafka import AIOKafkaProducer
from aiokafka.errors import KafkaConnectionError, UnknownTopicOrPartitionError

from .interfaces import AbstractMessageProducer


class AiokafkaMessageProducer(AbstractMessageProducer):
    def __init__(self, bootstrap_servers: str) -> None:
        self._bootstrap_servers = bootstrap_servers
        self._producer: Optional[AIOKafkaProducer] = None

    async def start(self) -> None:
        if self._producer is not None:
            return

        self._producer = AIOKafkaProducer(
            bootstrap_servers=self._bootstrap_servers,
            value_serializer=lambda v: json.dumps(v).encode("utf-8"),
        )

        attempt = 0
        while True:
            attempt += 1
            try:
                await self._producer.start()
                return
            except KafkaConnectionError as e:
                await asyncio.sleep(3)

    async def stop(self) -> None:
        if self._producer is not None:
            await self._producer.stop()
            self._producer = None

    async def send(self, topic: str, value: Dict[str, Any]) -> None:
        if self._producer is None:
            raise RuntimeError("Producer is not started")

        while True:
            try:
                await self._producer.send_and_wait(topic, value)
                return
            except UnknownTopicOrPartitionError as e:
                await asyncio.sleep(3)
            except KafkaConnectionError as e:
                await asyncio.sleep(3)
            except Exception as e:
                await asyncio.sleep(3)