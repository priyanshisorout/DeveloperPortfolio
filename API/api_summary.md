
# API Interaction Summary

## 1. What is a REST API?

A REST API (Representational State Transfer API) allows different applications to communicate with each other over the internet using HTTP methods. It enables clients to request data from servers and receive responses in formats such as JSON.

## 2. HTTP Status Codes

- **200 OK:** This status code means that the request was successful and the server returned the requested data.
- **404 Not Found:** This status code means that the requested resource could not be found on the server.

## 3. jq Filter Used

Command:

```bash
cat API/github_profile.json | jq '{name:.name, repos:.public_repos, followers:.followers, joined:.created_at}'
```

Explanation:

- `.name` extracts the GitHub user's name.
- `.public_repos` extracts the number of public repositories.
- `.followers` extracts the number of followers.
- `.created_at` extracts the account creation date.

The jq command extracts selected fields from the JSON response and displays them in a structured format.

## 4. JSONPlaceholder API

The JSONPlaceholder API was used to fetch sample posts.

Command:

```bash
curl -sS https://jsonplaceholder.typicode.com/posts -o API/sample_posts.json
```

The response was saved in `API/sample_posts.json`.

To count the total number of posts:

```bash
cat API/sample_posts.json | jq length
```

Output: 100 posts.
