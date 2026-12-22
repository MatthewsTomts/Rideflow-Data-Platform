-- database/init/01_schema.sql

-- Agrupa as requisições para que possam se fácil desfeitas em caso de falha
BEGIN;

-- ======================================
-- DRIVERS
-- ======================================

CREATE TABLE IF NOT EXISTS drivers (
    driver_id BIGINT GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    name VARCHAR(150) NOT NULL,
    email VARCHAR(255) NOT NULL UNIQUE,
    status VARCHAR(20) NOT NULL DEFAULT 'offline'
        CHECK (status IN ('available', 'busy', 'offline', 'suspended')),
    region VARCHAR(20) NOT NULL
        CHECK (region IN ('Guarulhos', 'Centro', 'Pinheiros', 'Capão Redondo', 'Itaquera', 'Barra Funda')),
    category VARCHAR(30) NOT NULL
        CHECK (category IN ('Premium', 'Basic', 'Regular', 'Bag', 'Travel')),
    -- TIMESTAMPTZ armazena a Time Zone juntamente do tempo
    created_at TIMESTAMPTZ NOT NULL DEFAULT NOW(),
    update_at TIMESTAMPTZ NOT NULL DEFAULT NOW()
);

-- =====================================
-- RIDES
-- =====================================

CREATE TABLE IF NOT EXISTS rides (
    ride_id BIGINT GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    -- CHECK permite checagem com regex
    passenger_cpf VARCHAR(11) NOT NULL
        CHECK (passenger_cpf ~ '^[0-9]{11}$'),
    driver_id BIGINT REFERENCES drivers(driver_id),
    
    status VARCHAR(20) NOT NULL DEFAULT 'requested'
        CHECK (status in (
            'requested',
            'accepted',
            'in_progress',
            'completed',
            'canceled',
            'unserved'
    )),
    
    pickup_latitude NUMERIC(9,6) NOT NULL
        CHECK (pickup_latitude BETWEEN -90 AND 90),
    pickup_longitude NUMERIC(9,6) NOT NULL
        CHECK (pickup_longitude BETWEEN -180 AND 180),
    dropoff_latitude NUMERIC(9, 6) NOT NULL
        CHECK (dropoff_latitude BETWEEN -90 AND 90),
    dropoff_longitude NUMERIC(9, 6) NOT NULL
        CHECK (dropoff_longitude BETWEEN -180 AND 180),

    fare NUMERIC(12,2)
        CHECK (fare IS NULL OR fare >= 0),
    requested_at TIMESTAMPTZ NOT NULL DEFAULT NOW(),
    completed_at TIMESTAMPTZ,
    update_at TIMESTAMPTZ NOT NULL DEFAULT NOW()
);

-- =====================================
-- PAYMENTS
-- =====================================

CREATE TABLE IF NOT EXISTS payments (
    payment_id BIGINT GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    ride_id BIGINT NOT NULL UNIQUE REFERENCES rides(ride_id),

    amount NUMERIC(12,2) NOT NULL CHECK (amount >= 0),

    payment_method VARCHAR(30) NOT NULL
        CHECK (payment_method IN (
            'credit_card',
            'debit_card',
            'pix',
            'cash'
        )),
    
    status VARCHAR(20) NOT NULL DEFAULT 'pending'
        CHECK (status IN (
            'pending',
            'approved',
            'rejected',
            'refunded'
        )),

    created_at TIMESTAMPTZ NOT NULL DEFAULT NOW(),
    updated_at TIMESTAMPTZ NOT NULL DEFAULT NOW()
);

-- =======================================
-- UPDATED_AT AUTOMATION
-- =======================================

-- Permite atualização automática do campo updated_at ao realizar updates

CREATE OR REPLACE FUNCTION set_updated_at()
-- $$ é um delimitador similar ao { e }
RETURNS TRIGGER AS $$
BEGIN
    -- NEW representa a nova linha a ser inserida no UPDATE
    NEW.updated_at = NOW();
    RETURN NEW;
END;
$$ LANGUAGE plpgsql;


CREATE TRIGGER trg_drivers_updated_at
BEFORE UPDATE ON drivers
FOR EACH ROW
EXECUTE FUNCTION set_updated_at();

CREATE TRIGGER trg_rides_updated_at
BEFORE UPDATE ON rides
FOR EACH ROW
EXECUTE FUNCTION set_updated_at();

CREATE TRIGGER trg_payments_updated_at
BEFORE UPDATE ON payments
FOR EACH ROW
EXECUTE FUNCTION set_updated_at();

-- =======================================
-- INDEXES
-- =======================================

-- Indexes utilizados para acelerar pesquisas
CREATE INDEX IF NOT EXISTS idx_rides_driver_id
    ON rides(driver_id);

CREATE INDEX IF NOT EXISTS idx_rides_passenger_cpf
    ON rides(passenger_cpf);

CREATE INDEX IF NOT EXISTS idx_rides_status
    ON rides(status);

CREATE INDEX IF NOT EXISTS idx_rides_requested_at
    ON rides(requested_at);

CREATE INDEX IF NOT EXISTS idx_payments_status
    ON payments(status);

-- Após concluir todas as execuções salva as mudanças
COMMIT;
