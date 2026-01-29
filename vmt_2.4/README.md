Write a Bash script named `convert_to_csv.sh` to do the following:

The JSON file containing an array of user objects in the format below:

```json
{
  "users": [
    {"id": 1, "details": {"name": "Alice", "age": 25}},
    {"id": 2, "details": {"name": "Bob", "age": 30}}
  ]
}
```

- Convert the JSON data into a CSV format with the header `id`,`name`,`age` and print it.

**Hint:** Use the `jq` command-line tool to parse and format JSON data.
