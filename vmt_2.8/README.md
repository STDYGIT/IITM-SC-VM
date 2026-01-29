Write an AWK script  `script.awk` that validates a `csv` data file named `data.txt` against a given `schema.txt` file.

**Example Schema**

```
1,string
2,int
3,float
```

**Example CSV**

```
Alice,25,4.3
Bob,thirty,5.1
Charlie,22,NaN
```

**Example Output**
```
Row 2: column 2 invalid int (value=thirty)
Row 3: column 3 invalid float (value=NaN)
```