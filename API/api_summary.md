# REST API Interaction Summary

**Student:** Manav (Roll No: 2601730375)  
**Endpoints Used:**
- `https://api.github.com/users/manavchauhan211108-prog` → saved to [`API/github_profile.json`](github_profile.json)
- `https://jsonplaceholder.typicode.com/posts` → saved to [`API/sample_posts.json`](sample_posts.json) (100 posts)

---

## 1. What is a REST API?

A **REST API (Representational State Transfer Application Programming Interface)** is a standardized architectural style that allows client applications to communicate with web servers over HTTP. Clients send requests using standard HTTP methods (`GET`, `POST`, `PUT`, `DELETE`) to resource URLs, and the server returns structured data—most commonly in JSON format—along with an HTTP status code indicating the result.

---

## 2. HTTP Status Codes Observed

- **`200 OK`:** Indicates that the HTTP request succeeded and the server returned the requested resource payload (for example, fetching a valid GitHub user profile or the 100 sample posts from JSONPlaceholder).
- **`404 Not Found`:** Indicates that the requested endpoint or resource does not exist on the server (for example, requesting a nonexistent GitHub username or an invalid URL path).

---

## 3. `jq` Filter Breakdown

Command executed:

```bash
cat API/github_profile.json | jq '{name:.name, repos:.public_repos, followers:.followers, joined:.created_at}'
```

What each part does:
- **`{ ... }`** — Constructs a new JSON object containing only the selected key-value pairs instead of printing the entire API payload.
- **`name:.name`** — Creates an output key `name` mapped to the `.name` field from the GitHub user JSON.
- **`repos:.public_repos`** — Renames `.public_repos` to a cleaner output key `repos`.
- **`followers:.followers`** — Extracts the `.followers` count into the output key `followers`.
- **`joined:.created_at`** — Renames the account creation timestamp `.created_at` to `joined`.
