"""gritcut's event channel is not here: gritphoto's window asks for a job's state instead. publish is kept as a no-op
so the jobs taken from gritcut run unchanged."""


def publish(kind: str, **fields) -> None:
    return None
