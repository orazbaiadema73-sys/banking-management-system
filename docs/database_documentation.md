# Database Documentation

## 1. Database Name
banking_management

## 2. Database Description
Бұл деректер қоры банк жүйесінің негізгі ақпараттарын сақтауға арналған.

## 3. Database Tables

### Customers
Клиенттердің жеке ақпараттарын сақтайды.

### Accounts
Клиенттердің банк шоттары туралы ақпаратты сақтайды.

### Transactions
Ақша аударымдары мен операциялар туралы ақпаратты сақтайды.

### Cards
Банк карталары туралы ақпаратты сақтайды.

### Deposits
Клиенттердің депозиттері туралы ақпаратты сақтайды.

## 4. Data Types
- INTEGER — бүтін сандар.
- VARCHAR — мәтіндік ақпарат.
- NUMERIC — қаржылық сандар.
- DATE — күн.
- BOOLEAN — TRUE немесе FALSE.

## 5. Constraints
- PRIMARY KEY — әр жазбаның бірегей идентификаторы.
- FOREIGN KEY — кестелер арасындағы байланыс.
- NOT NULL — бос мән енгізуге тыйым салады.
- UNIQUE — қайталанатын мәндерге тыйым салады.

## 6. DBMS
PostgreSQL
