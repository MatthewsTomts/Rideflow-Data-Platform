from faker import Faker

from generator.database import get_drivers_ids, get_rides_data, insert_drivers, insert_rides, insert_payments
from generator.drivers import generate_driver
from generator.payments import generate_payments
from generator.rides import generate_ride


drivers_amount = 10000
rides_amount = 5000


def main() -> None:
    # Inicialização do Faker
    fake = Faker("pt_BR")

    # Inserção dos motoristas
    drivers = [generate_driver(fake) for _ in range(drivers_amount)]

    insert_drivers(drivers)

    # Inserção das corridas
    drivers_ids = get_drivers_ids()

    if not drivers_ids:
        raise ValueError("Nenhum motorista encontrada na base de dados")

    rides = [generate_ride(fake, drivers_ids) for _ in range(rides_amount)]

    insert_rides(rides)
    
    rides = get_rides_data(rides_amount) 

    if not rides:
        raise ValueError("Nenhuma corrida encontrada na base de dados")

    payments = []
    for ride_id, ride_data in rides.items():
        payments.append(generate_payments(ride_id, ride_data))

    insert_payments(payments)


if __name__ == "__main__":
    main()
