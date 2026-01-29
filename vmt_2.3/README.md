Write a `script.sh` to compare the `old.conf` and `new.conf` files where both files path given as standard arguments to the script.

**Example**

```
# old.conf

host=example.com
port=8080
mode=prod
```

```
# new.conf

host=example.com
mode=prod
port=9090
```

```
# Output

Changed: port (8080 → 9090)
```
