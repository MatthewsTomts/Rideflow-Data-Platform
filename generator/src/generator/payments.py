from random import choice

from generator import conf


def generate_payments(rides: dict[int, tuple[float, str]]) -> dict[str, str]:
    """Gerador de dados sinteticos para pagamentos"""

    if not rides:
        raise ValueError("Não é possível gerar pagamentos sem corridas")

    ride_id, (amount, ride_status) = choice(list(rides.items()))

    statuses = conf.PAYMENT_STATUS_BY_RIDE_STATUS.get(ride_status)

    if statuses is None:
        raise ValueError(f"Status de corrida desconhecido: {ride_status}")

    ride = {
        "ride_id": ride_id,
        "amount": amount,
        "payment_method": choice(conf.PAYMENT_METHODS),
        "status": choice(statuses)
    }

    return ride
