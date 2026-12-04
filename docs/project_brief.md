Деректер қоры PostgreSQL үшін жобаланған. Барлық негізгі кестелерде PRIMARY KEY бар, ал кестелер арасындағы байланыстар FOREIGN KEY арқылы бекітіледі.

| Кесте | Мақсаты | Негізгі байланыс |
|---|---|---|
| branches | Банк филиалдары | accounts, clients |
| clients | Клиенттер туралы мәлімет | accounts, loans |
| currencies | Валюта анықтамалығы | accounts, transactions |
| account_types | Шот түрлері | accounts |
| accounts | Клиенттердің банк шоттары | clients, branches, currencies |
| cards | Банк карталары | accounts |
| transaction_types | Операция түрлері | transactions |
| transactions | Шоттағы операциялар тарихы | accounts, branches, currencies |
| transfers | Шоттар арасындағы аударымдар | accounts, transactions |
| loans | Клиент несиелері | clients, accounts |
| loan_payments | Несие төлемдерінің тарихы | loans |
| deposit_types | Депозит түрлері | deposits |
| deposits | Клиент депозиттері | clients, accounts |
| fees | Банк комиссиялары | accounts, transactions |
| payments | Клиент төлемдері | accounts, transactions |

## Негізгі байланыстар
- clients 1:M accounts
- branches 1:M accounts
- account_types 1:M accounts
- accounts 1:M cards
- accounts 1:M transactions
- transaction_types 1:M transactions
- accounts 1:M transfers (жіберуші және алушы шот ретінде)
- clients 1:M loans
- loans 1:M loan_payments
- deposit_types 1:M deposits
- clients 1:M deposits

## Нормализация
Анықтамалық ақпарат (валюта, шот түрі, транзакция түрі, депозит түрі) бөлек кестелерде сақталады. Бұл қайталанатын деректерді азайтады және 3NF қағидаларын ұстануға көмектеседі.
