from drivers import generate_driver
from faker import Faker

from database import insert_drivers


def main() -> None:
    fake = Faker("pt_BR")

    drivers = [generate_driver(fake) for _ in range(5)]

    insert_drivers(drivers)


if __name__ == "__main__":
    main()
