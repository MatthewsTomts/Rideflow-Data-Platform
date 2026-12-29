import os

import psycopg

connection_params = {
    "host": os.environ["DB_HOST"],
    "port": int(os.environ["DB_PORT"]),
    "dbname": os.environ["DB_NAME"],
    "user": os.environ["DB_USER"],
    "password": os.environ["DB_PASSWORD"],
}


def divide_inserts(data: list, batch_size: int = 1000):
    yield from (
        data[i:i + batch_size] 
        for i in range(0, len(data), batch_size)
    )


def insert_drivers(drivers: list[dict[str, str]]) -> None:
    """Insere multiplos motoristas no PostgreSQL."""

    query = """
        INSERT INTO drivers (name, email, status, region, category)
        VALUES (%s, %s, %s, %s, %s)
        ON CONFLICT (email) DO NOTHING;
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
            for rows_batched in divide_inserts(rows):
                with conn.transaction():
                    cursor.executemany(query, rows_batched)
                    print(f"{len(rows_batched)} motoristas foram" +
                          " inseridos com sucesso.")


def get_drivers_ids() -> list[int]:
    """Recupera os ids dos motoristas"""

    query = "SELECT driver_id FROM drivers;"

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
            for rows_batched in divide_inserts(rows):
                with conn.transaction():
                    cursor.executemany(query, rows_batched)
                    print(f"{len(rows_batched)} corridas foram inseridos com sucesso.")


def get_rides_data(rides_amount) -> dict[int, tuple[float, str]]:
    """Recupera o id e o valor das corridas"""

    query = """
        SELECT ride_id, fare, status FROM rides
        ORDER BY ride_id DESC
        LIMIT %s
    """

    with psycopg.connect(**connection_params) as conn:
        with conn.cursor() as cursor:
            cursor.execute(query, [rides_amount])
            rows = cursor.fetchall()

    dic = {}
    for row in rows:
        dic[row[0]] = (row[1], row[2])

    return dic


def insert_payments(payments: dict[str, str]) -> None:
    """Insere múltiplos pagamentos no PostgreSQL"""

    query = """
        INSERT INTO payments (ride_id, amount, payment_method, status)
        VALUES (%s, %s, %s, %s)
        ON CONFLICT (ride_id) DO NOTHING;
    """

    rows = [
        (
            payment["ride_id"],
            payment["amount"],
            payment["payment_method"],
            payment["status"],
        )
        for payment in payments
    ]

    with psycopg.connect(**connection_params) as conn:
        with conn.cursor() as cursor:
            for rows_batched in divide_inserts(rows):
                with conn.transaction():
                    cursor.executemany(query, rows_batched)
                    print(f"{len(rows_batched)} pagamentos foram" +
                          " inseridos com sucesso.")
