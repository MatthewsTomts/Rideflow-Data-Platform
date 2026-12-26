from random import choice

from generator import conf


def generate_payments(ride_id: int, ride_data: tuple[float, str]) -> dict[str, str]:
    """Gerador de dados sinteticos para pagamentos"""

    if not ride_id:
        raise ValueError("Não é possível gerar pagamentos sem corridas")

    amount, ride_status = ride_data

    statuses = conf.PAYMENT_STATUS_BY_RIDE_STATUS.get(ride_status)

    if statuses is None:
        raise ValueError(f"Status de corrida desconhecido: {ride_status}")

    payment = {
        "ride_id": ride_id,
        "amount": amount,
        "payment_method": choice(conf.PAYMENT_METHODS),
        "status": choice(statuses)
    }

    return payment 
