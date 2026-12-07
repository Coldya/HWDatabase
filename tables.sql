create table public.accounts (
    account_id integer generated always as identity primary key,
    account_name varchar(100) not null unique
);
create table public.trades (
    trade_id integer generated always as identity primary key,
    account_id integer not null references public.accounts(account_id),
    contract_id integer not null
        references public.option_contracts(contract_id),
    side varchar(4) not null
        check (side in ('buy', 'sell')),
    quantity integer not null
        check (quantity > 0),
    price numeric(12, 2) not null
        check (price > 0),
    commission numeric(12, 2) not null
        check (commission >= 0),
    traded_at timestamptz not null
);
create table public.option_contracts (
    contract_id integer generated always as identity primary key,
    asset_id integer not null references public.assets(asset_id),
    option_type varchar(4) not null
        check (option_type in ('call', 'put')),
    strike_price numeric(12, 2) not null
        check (strike_price > 0),
    expiration_date date not null,
    unique (asset_id, option_type, strike_price, expiration_date)
);
create table public.assets (
    asset_id integer generated always as identity primary key,
    ticker varchar(20) not null unique,
    asset_name text not null
);