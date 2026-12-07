insert into public.option_contracts (
    asset_id,
    option_type,
    strike_price,
    expiration_date
)
values
    (1, 'call', 100.00, '2027-03-19'),
    (1, 'put', 100.00, '2027-03-19'),
    (2, 'call', 50.00, '2027-03-19'),
    (2, 'put', 45.00, '2027-03-19'),
    (3, 'call', 80.00, '2027-06-18'),
    (3, 'put', 75.00, '2027-06-18');

insert into public.assets (ticker, asset_name)
values
    ('YC', 'Yoshi city'),
    ('NS', 'Nazarov sweets'),
    ('DPH', 'Daunos Poker house'),
    ('TS', 'Tikhomirov&Sergeev');

insert into public.accounts (account_name)
values
    ('Sema'),
    ('Gleb'),
    ('Sasha');

insert into public.trades (
    account_id,
    contract_id,
    side,
    quantity,
    price,
    commission,
    traded_at
)
values
    (1, 1, 'buy', 10, 5.00, 1.00, '2026-12-01 10:00:00+03'),
    (1, 2, 'buy', 5, 4.00, 0.50, '2026-12-01 11:00:00+03'),
    (2, 3, 'buy', 20, 2.50, 1.50, '2026-12-02 12:00:00+03'),
    (1, 1, 'sell', 4, 6.00, 0.50, '2026-12-03 10:30:00+03'),
    (2, 4, 'buy', 8, 1.80, 0.80, '2026-12-03 14:00:00+03'),
    (1, 3, 'buy', 15, 2.80, 1.20, '2026-12-04 11:00:00+03'),
    (2, 3, 'sell', 10, 3.20, 1.00, '2026-12-04 15:00:00+03'),
    (1, 2, 'sell', 2, 4.50, 0.40, '2026-12-05 10:00:00+03'),
    (2, 4, 'sell', 3, 2.10, 0.30, '2026-12-06 12:00:00+03'),
    (1, 1, 'buy', 6, 5.50, 0.60, '2026-12-07 10:00:00+03');