from math import atan2, cos, radians, sin, sqrt
from random import choice, uniform

from faker import Faker


def generate_ride(fake: Faker, drivers_ids: list[int]) -> dict[str, str]:
    """Gera dados sintéticos de corridas"""

    base_fare = 5.0
    distance_fare = 2.5

    statuses = [
        "requested",
        "accepted",
        "in_progress",
        "completed",
        "canceled",
        "unserved",
    ]

    status = choice(statuses)

    if status in ["accepted", "in_progress", "completed"]:
        driver_id = choice(drivers_ids)
    else:
        driver_id = None

    lat1 = uniform(-23.70, -23.40)
    long1 = uniform(-46.80, -46.35)

    lat2 = uniform(-23.70, -23.40)
    long2 = uniform(-46.80, -46.35)

    if status == "completed":
        distance = calculate_distance(lat1, long1, lat2, long2)        
        fare = base_fare + distance * distance_fare
        fare = round(fare, 2)
    else:
        fare = None

    completed_at = (
        fake.date_time_between(start_date="-30d", end_date="now")
        if status == "completed"
        else None
    )

    ride = {
        "passenger_cpf": (
            f"000{fake.random_number(digits=8, fix_len=True)}"
        ),
        "driver_id": driver_id,
        "status": status,

        "pickup_latitude": lat1,
        "pickup_longitude": long1,

        "dropoff_latitude": lat2,
        "dropoff_longitude": long2,

        "fare": fare,
        "completed_at": completed_at,
    }

    return ride


def calculate_distance(
    lat1: float,
    long1: float,
    lat2: float,
    long2: float
) -> float:
    """Calcula a distância entre duas coordenadas em kilometros"""

    earth_radius = 6371.0

    lat1, long1, lat2, long2 = map(
        radians,
        [lat1, long2, lat2, long2]
    )
    
    delta_lat = lat2 - lat1
    delta_long = long2 - long1

    a = (
        sin(delta_lat / 2) ** 2
        + cos(lat1)
        * cos(lat2)
        * sin(delta_long / 2) ** 2
    )

    c = 2 * atan2(sqrt(a), sqrt(1 - a))

    return earth_radius * c
