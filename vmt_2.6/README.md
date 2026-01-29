Write a `script.sed` script that formats the config file like YAML.

**Example Input**

```
[server]
port=8080
workers=4
[database]
host=localhost
port=5432
```


**Example Input**

```
server:
  port: 8080
  workers: 4
database:
  host: localhost
  port: 5432
```