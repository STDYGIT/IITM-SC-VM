## Motivation

### Matching multiple occurrences of a pattern

In regular expressions, you can match multiple occurrences of a pattern using quantifiers like `*`, `+`, and `{n,m}`. For example, `a*` matches zero or more occurrences of 'a', while `a+` matches one or more occurrences.

```bash
> grep -oE '([0-9]{1,3}\.){3}[0-9]{1,3}' <<< "127.0.0.1:80, GET /index.html HTTP/1.1"
127.0.0.1
```

### Sorting based on a specific column

When sorting data, you might want to sort based on a specific column while keeping the order of other columns intact. The `sort` command allows you to specify the column to sort by using the `-k` option.

```bash
> echo -e "a,2\nb,1\nc,3" | sort -t',' -k2,2n
b,1
a,2
c,3
```

The `-t','` option specifies that the delimiter is a comma, and `-k2,2n` sorts by the second column in numeric order.

### Stable sorting

Stable sorting ensures that when two records have the same key, their original order is preserved.
This can be achieved using the `sort` command with the `-s` option, which performs a stable sort.

```bash
> echo -e "d,2\nb,1\nc,3\na,2" | sort -t',' -k2,2n
b,1
a,2
d,2
c,3
> echo -e "d,2\nb,1\nc,3\na,2" | sort -t',' -k2,2n -s
b,1
d,2
a,2
c,3
```

## Problem Statement

You are given a CSV file containing the sales details of an ice cream parlor.
You need to do some analysis on the data, generate some statistics and make it presentable for the BOD.
The data has too many columns, you need to make it simple for the BOD to understand.

### Task #1: Preprocessing

- Write a sed script `script.sed` that will:
  - Remove the first $5$ columns from the file.
  - It should also remove the `$` sign from the price column.

### Task #2: Analysis

- Write an awk script `script.awk` that will take the output of the sed script and:

  - Calculate the total sales for each flavor.
  - Calculate the average number of scoops of each flavor.
  - Output the results in the format:

    ```csv
    FlavorName,TotalSales,AverageScoops
    ```

### Task #3: Presentation

- Write a shell script `sort.sh` that will:
  - Sort the output of the awk script by the second or third column (total sales or average scoops).
  - In a descending numeric order.
  - The column to sort by will be passed as an argument to the script.

## Instructions

- Create the files `script.sed`, `script.awk`, and `sort.sh` in the same directory.
- Ensure that the scripts are executable.
- The input will be provided as follows:

```bash
sed -Ef script.sed < data.csv | gawk -f script.awk | bash sort.sh 2
```

- The sorting should be stable sort, and only based on the specified column, not the subsequent columns too.

## Sample Input

```csv
Date,Time,TemperatureOutside,CustomerUUID,FlavorUUID,FlavorName,Scoops,Price
2025-05-01,13:04,25.6,cust-67ad,FV-102,Vanilla,2,$4.00
2025-05-01,14:22,26.1,cust-00a3,FV-108,Chocolate,1,$2.50
2025-05-01,15:33,27.0,cust-71f5,FV-103,Strawberry,3,$6.00
2025-05-01,12:10,24.4,cust-a99d,FV-105,Mango,1,$2.50
2025-05-01,11:48,23.9,cust-f873,FV-102,Vanilla,2,$4.00
2025-05-01,16:12,27.8,cust-91bc,FV-109,Coffee,3,$6.00
2025-05-01,17:45,28.3,cust-309a,FV-107,Cookie Dough,2,$5.00
2025-05-01,13:55,25.9,cust-2b17,FV-110,Pistachio,1,$3.00
2025-05-01,14:40,26.5,cust-bc4d,FV-108,Chocolate,2,$5.00
```

## Sample Output

```bash
> sed -Ef script.sed < data.csv
FlavorName,Scoops,Price
Vanilla,2,4.00
Chocolate,1,2.50
Strawberry,3,6.00
Mango,1,2.50
Vanilla,2,4.00
Coffee,3,6.00
Cookie Dough,2,5.00
Pistachio,1,3.00
Chocolate,2,5.00
> sed -Ef script.sed < data.csv | gawk -f script.awk | sort
Chocolate,7.5,1.5
Coffee,6,3
Cookie Dough,5,2
Mango,2.5,1
Pistachio,3,1
Strawberry,6,3
Vanilla,8,2
>  sed -Ef script.sed < data.csv | gawk -f script.awk | bash sort.sh 2
Coffee,6,3
Strawberry,6,3
Vanilla,8,2
Cookie Dough,5,2
Chocolate,7.5,1.5
Pistachio,3,1
Mango,2.5,1
```

## Constraints

- The input CSV file will always have the same structure.
- The scripts should handle any number of rows in the CSV file.
- The output of each intermediate step should be in the specified format.
- The order of output of the `sed` script should not change.
- The order of output of `awk` script does not matter.
