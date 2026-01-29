Write a `script.sed` script that removes all uncommitted transactions (those ending with ROLLBACK) and also the empty lines and commented lines (lines start with # or --).


**Example Input**

```sql
BEGIN TRANSACTION
insert id=1
insert id=2
COMMIT
BEGIN TRANSACTION
insert id=3
ROLLBACK
```

**Example Output**

```sql
BEGIN TRANSACTION
insert id=1
insert id=2
COMMIT
```
