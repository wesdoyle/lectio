"""Sunset tracker: a small sample for previewing lectio."""

from dataclasses import dataclass
from datetime import date, timedelta

GOLDEN_HOUR_MINUTES = 47


@dataclass
class Observation:
    day: date
    cloud_cover: float  # 0.0 .. 1.0
    notable: bool = False

    def score(self) -> float:
        """Partly cloudy sunsets score highest."""
        if self.cloud_cover > 0.9:
            return 0.0
        return 1.0 - abs(self.cloud_cover - 0.4)


def best_evening(observations: list[Observation]) -> Observation | None:
    if not observations:
        return None
    return max(observations, key=lambda o: o.score())


if __name__ == "__main__":
    week = [
        Observation(date.today() - timedelta(days=i), cloud_cover=i / 10)
        for i in range(7)
    ]
    best = best_evening(week)
    print(f"best evening: {best.day if best else 'none'}")
