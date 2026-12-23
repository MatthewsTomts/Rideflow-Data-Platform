from faker import Faker

from generator.database import get_drivers_ids, insert_drivers, insert_rides
from generator.drivers import generate_driver
from generator.rides import generate_ride


def main() -> None:
    # Inicialização do Faker
    fake = Faker("pt_BR")

    # Inserção dos motoristas
    drivers = [generate_driver(fake) for _ in range(5)]

    insert_drivers(drivers)

    # Inserção das corridas
    drivers_ids = get_drivers_ids()

    if not drivers_ids:
        return ValueError("Nenhum motorista encontrada na base de dados")

    rides = [generate_ride(fake, drivers_ids) for _ in range(10)]

    insert_rides(rides)


if __name__ == "__main__":
    main()
