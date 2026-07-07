-- 1. BẢNG THÔNG TIN KHÁCH HÀNG (CIF)
CREATE TABLE customers
(
    cif_no        VARCHAR(20) PRIMARY KEY,
    full_name     VARCHAR(100)       NOT NULL,
    identity_card VARCHAR(20) UNIQUE NOT NULL,
    phone_number  VARCHAR(15) UNIQUE,
    kyc_status    VARCHAR(20) DEFAULT 'PENDING',
    created_at    TIMESTAMP   DEFAULT CURRENT_TIMESTAMP
);

-- 2. BẢNG TÀI KHOẢN (ACCOUNT / CASA)
CREATE TABLE accounts
(
    account_no   VARCHAR(32) PRIMARY KEY,
    cif_no       VARCHAR(20) NOT NULL,
    account_type VARCHAR(20) NOT NULL, -- 'CURRENT' (Thanh toán) hoặc 'SAVING' (Tiết kiệm)
    balance      DECIMAL(18, 2) DEFAULT 0.00,
    currency     CHAR(3)        DEFAULT 'VND',
    status       VARCHAR(20)    DEFAULT 'ACTIVE',
    opened_date  DATE           DEFAULT CURRENT_DATE,
    CONSTRAINT fk_customer FOREIGN KEY (cif_no) REFERENCES customers (cif_no)
);

-- 3. BẢNG SỔ CÁI GIAO DỊCH (LEDGER)
CREATE TABLE transactions_ledger
(
    ledger_id    BIGINT GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    txn_ref      VARCHAR(64)    NOT NULL UNIQUE,
    from_account VARCHAR(32)    NOT NULL,
    to_account   VARCHAR(32)    NOT NULL,
    dr_cr        CHAR(2)        NOT NULL,
    amount       DECIMAL(18, 2) NOT NULL,
    status       VARCHAR(20) DEFAULT 'PENDING',
    narrative    VARCHAR(255),
    created_at   TIMESTAMP   DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT fk_from_account FOREIGN KEY (from_account) REFERENCES accounts (account_no),
    CONSTRAINT fk_to_account FOREIGN KEY (to_account) REFERENCES accounts (account_no)
);