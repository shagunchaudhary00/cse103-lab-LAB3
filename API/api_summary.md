# REST API & jq Summary

## 1. What is a REST API?
A REST API (Representational State Transfer Application Programming Interface) is a web service architecture that allows applications to communicate over standard HTTP methods like `GET`, `POST`, `PUT`, and `DELETE`. Clients send requests to specific resource URLs (endpoints), and the server returns structured data, typically in JSON format.

## 2. HTTP Status Codes Observed
* **200 OK:** Means the HTTP request succeeded and the server returned the requested JSON payload (observed when fetching the GitHub user endpoint and JSONPlaceholder posts endpoint).
* **404 Not Found:** Means the requested resource or endpoint URL does not exist on the server (for example, querying an invalid GitHub username or mistyped endpoint).

## 3. Explanation of the `jq` Filter Used
The filter `jq '{name: .name, repos: .public_repos, followers: .followers, joined: .created_at}'` parses the raw GitHub JSON response and transforms it:
* **`{ ... }` (Object Construction):** Builds a new, clean JSON object containing only the four specified keys.
* **`name: .name`:** Extracts the `.name` field from the input JSON and maps it to the `name` key.
* **`repos: .public_repos`:** Extracts `.public_repos` and renames the output key to `repos`.
* **`followers: .followers`:** Extracts `.followers` and maps it to the `followers` key.
* **`joined: .created_at`:** Extracts the account creation timestamp from `created_at` and renames the key to `joined`.
