import os

import psycopg


def insert_drivers(drivers: list[dict[str, str]]) -> None:
    """Insere multiplos motoristas no PostgreSQL."""

    connection_params = {
        "host": os.environ["DB_HOST"],
        "port": int(os.environ["DB_PORT"]),
        "dbname": os.environ["DB_NAME"],
        "user": os.environ["DB_USER"],
        "password": os.environ["DB_PASSWORD"],
    }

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
