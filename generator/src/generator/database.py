import os

import psycopg

connection_params = {
    "host": os.environ["DB_HOST"],
    "port": int(os.environ["DB_PORT"]),
    "dbname": os.environ["DB_NAME"],
    "user": os.environ["DB_USER"],
    "password": os.environ["DB_PASSWORD"],
}


def insert_drivers(drivers: list[dict[str, str]]) -> None:
    """Insere multiplos motoristas no PostgreSQL."""

    query = """
        INSERT INTO drivers (name, email, status, region, category)
        VALUES (%s, %s, %s, %s, %s)
    """

    rows = [
        (
            driver["name"],
            driver["email"],
            driver["status"],
            driver["region"],
            driver["category"],
        )
        for driver in drivers
    ]

    with psycopg.connect(**connection_params) as conn:
        with conn.cursor() as cursor:
            cursor.executemany(query, rows)

    print(f"{len(rows)} motoristas foram inseridos com sucesso.")


def get_drivers_ids() -> list[int]:
    """Recupera os ids dos motoristas"""

    query = "SELECT driver_id from drivers;"

    with psycopg.connect(**connection_params) as conn:
        with conn.cursor() as cursor:
            cursor.execute(query)
            rows = cursor.fetchall()

    return [row[0] for row in rows]


def insert_rides(rides: list[dict[str, str]]) -> None:
    """Insere multiplas corridas no PostgreSQL."""

    query = """
        INSERT INTO rides (passenger_cpf, driver_id, status, pickup_latitude, 
            pickup_longitude, dropoff_latitude, dropoff_longitude, fare, completed_at)
        VALUES (%s, %s, %s, %s, %s, %s, %s, %s, %s)
    """

    rows = [
        (
            ride["passenger_cpf"],
            ride["driver_id"],
            ride["status"],
            ride["pickup_latitude"],
            ride["pickup_longitude"],
            ride["dropoff_latitude"],
            ride["dropoff_longitude"],
            ride["fare"],
            ride["completed_at"],
        )
        for ride in rides 
    ]

    with psycopg.connect(**connection_params) as conn:
        with conn.cursor() as cursor:
            cursor.executemany(query, rows)

    print(f"{len(rows)} corridas foram inseridos com sucesso.")
