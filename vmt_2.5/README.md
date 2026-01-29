Write an AWK script named `script.awk` that compares the two files and prints the differences as follows:

```txt
# File 1

id,name,score
1,Alice,90
2,Bob,70
3,Charlie,85
```

```csv
# File 2

id,name,score
1,Alice,95
2,Bob,70
3,Charlie,82
4,David,88
```

```
# Output

CHANGED: 1,Alice,90 → 1,Alice,95
CHANGED: 3,Charlie,85 → 3,Charlie,82
ADDED: 4,David,88
```

**Note:** The file lines could have been changed `ADDED`, `CHANGED` and `DELETED`
