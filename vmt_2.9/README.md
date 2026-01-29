Write a `script.sh` that

- Finds all unique users.
- Prints all HTTP error codes (status_code >= 400) along with their count, sorted numerically in the format of `user<space>status_code<space>n times users got that status code as response from the server`


**Example Input**

```
2025-10-22 10:15:01 user1 GET /home 200
2025-10-22 10:15:05 user2 POST /login 403
2025-10-22 10:15:10 user3 GET /dashboard 200
2025-10-22 10:15:12 user1 GET /profile 500
2025-10-22 10:15:15 user2 GET /home 200
2025-10-22 10:15:20 user1 GET /settings 403
```

**Example Output**

```
user1 403 1
user1 500 1
user2 403 1
```
