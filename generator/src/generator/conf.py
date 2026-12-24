PAYMENT_METHODS = [
    "credit_card",
    "debit_card",
    "pix",
    "cash",
]

PAYMENT_STATUS_BY_RIDE_STATUS = {
    "requested": ("pending", "approved", "rejected"),
    **dict.fromkeys(
        ("accepted", "in_progress", "completed"),
        ("approved",),
    ),
    **dict.fromkeys(
        ("canceled", "unserved"),
        ("rejected", "refunded", "pending")
    )
}

RIDE_STATUSES = [
    "requested",
    "accepted",
    "in_progress",
    "completed",
    "canceled",
    "unserved",
]
