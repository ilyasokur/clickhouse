from typing import Protocol, Iterable, Dict, Any


class AbstractRowSource(Protocol):
    def iter_rows(self) -> Iterable[Dict[str, Any]]:
        ...


class AbstractMessageProducer(Protocol):
    async def start(self) -> None:
        ...

    async def stop(self) -> None:
        ...

    async def send(self, topic: str, value: Dict[str, Any]) -> None:
        ...