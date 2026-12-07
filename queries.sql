select c.contract_id, c.option_type, c.strike_price,count(t.trade_id) as trade_count
from public.option_contracts c
left join public.trades t
    on c.contract_id = t.contract_id
group by c.contract_id, c.option_type, c.strike_price
order by c.contract_id;
--1.вывести сколько сделок было по каждому контракту и заданнаю цену включая контракты без сделок -- 
select t.trade_id, a.account_name, s.ticker, c.option_type, t.quantity, t.price
from public.trades t
inner join public.accounts a
    on t.account_id = a.account_id
inner join public.option_contracts c
    on t.contract_id = c.contract_id
inner join public.assets s
    on c.asset_id = s.asset_id
where t.side = 'buy'
order by t.traded_at desc, t.trade_id desc
limit 5;
--2.вывести последние пять трейдов с аккаунтом сигнатурой типом контракта количеством и ценой--
select a.account_id, a.account_name, coalesce(sum(t.commission), 0) as total_commission
from public.trades t
right join public.accounts a
    on t.account_id = a.account_id
group by a.account_id, a.account_name
order by a.account_id;
--3.вывести сколько каждый трейдер заплатил комиссии--
select s.ticker, sum(t.quantity) as total
from public.assets s
inner join public.option_contracts c
    on s.asset_id = c.asset_id
inner join public.trades t
    on c.contract_id = t.contract_id
group by s.asset_id, s.ticker
order by total desc, s.ticker;
--4.объем выполненых сделок--
select trade_id, account_id,commission
from public.trades
where commission > (
    select avg(commission)
    from public.trades)
order by commission desc, trade_id;
--5.сделки с комиссией выше средней комиссии--
