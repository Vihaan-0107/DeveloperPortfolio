# API Interaction Summary

## 1. What is a REST API?

A REST API (Representational State Transfer Application Programming Interface) allows different software applications to communicate with each other over the internet using HTTP methods.

It allows users to request, send, update and delete data from servers. APIs commonly exchange information in JSON format.

## 2. HTTP Status Codes

| Status Code | Meaning | Explanation |
|---|---|---|
| HTTP 200 | OK | The request was successful and the server returned the requested data. |
| HTTP 404 | Not Found | The requested resource could not be found on the server. |

## 3. GitHub API Interaction

The GitHub REST API was used to retrieve public profile information.

API Endpoint:
https://api.github.com/users/Vihaan-0107

The response was saved in `github_profile.json`.

The following details were extracted using jq:

- Name
- Public repositories
- Followers
- Account creation date

## 4. JSONPlaceholder API Interaction

The JSONPlaceholder API was used to retrieve sample posts.

API Endpoint:
https://jsonplaceholder.typicode.com/posts

The response was saved in `sample_posts.json`.

A total of 100 sample posts were retrieved.

## 5. jq Filter and Explanation

Command used:

```bash
cat API/github_profile.json | jq '{name:.name, repos:.public_repos, followers:.followers, joined:.created_at}'
```

Explanation:

- `jq` is a command-line tool used to process JSON data.
- `.name` extracts the user's name.
- `.public_repos` extracts the number of public repositories.
- `.followers` extracts the follower count.
- `.created_at` extracts the account creation date.

The command displays selected information from the complete JSON response in a readable format.

## 6. Conclusion

Both APIs were accessed successfully using curl. The retrieved JSON data was stored in files and processed using jq.
