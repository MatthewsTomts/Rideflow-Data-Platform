from random import choice

from faker import Faker


def generate_driver(fake: Faker) -> dict[str, str]:
    """Gera dados sintéticos do motorista."""

    statuses = [
        "available",
        "busy",
        "offline",
        "suspended",
    ]

    regions = [
        "Barra Funda",
        "Capão Redondo",
        "Centro",
        "Itaquera",
        "Guarulhos",
        "Pinheiros",
    ]

    categories = [
        "Premium",
        "Basic",
        "Regular",
        "Bag",
        "Travel",
    ]

    driver = {
        "name": fake.name(),
        "email": fake.unique.email(),
        "status": choice(statuses),
        "region": choice(regions),
        "category": choice(categories),
    }

    return driver
