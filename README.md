# HWDatabase
## 1.
This database has information about options on an imaginary stock market: underlying asset, type of an option, trader accounts and finished deals. It can be used by a trader or an analyst to look through operations history, check comission for future trades and analyze market activity.
## 2.![ER diagram](<birzharogaikopyta - birzharogaikopyta - public.png>)
## 3. 
      - assets — each row represents an underlying stock identified by its ticker and company name
      - option_contracts — each row represents an option contract defined by its underlying asset, option type, strike price, and expiration date
      - accounts — each row represents a trading account used to buy and sell option contracts
      - trades — each row records an executed purchase or sale of option contracts, including the account, quantity, price, commission, and execution time
## 4. I've set up database locally; all the scripts and result we're made in dBeaver and uploaded here
