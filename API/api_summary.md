# API Interaction Summary

## Overview of Tools Used
- **REST API**: A web interface over HTTP/HTTPS that exchanges structured data (usually JSON) between a client and a server.
- **`curl`**: A command-line tool used to send HTTP requests (`GET` by default) to API URLs and download responses.
- **`jq`**: A command-line JSON processor used to format raw JSON and extract specific fields or array slices.

## Endpoints Queried
1. **GitHub Users API (`https://api.github.com/users/vanshrajsingh48-droid`)**
   - Saved full JSON response to `API/github_user.json`.
   - Extracted key profile fields (`name`, `login`, `public_repos`, `followers`, `following`) using `jq`.

2. **JSONPlaceholder Posts API (`https://jsonplaceholder.typicode.com/posts`)**
   - Saved sample posts array to `API/posts_sample.json`.
   - Used `jq 'length'` to count total posts (100) and `jq '.[0:5]'` to inspect the first five post IDs and titles.

## HTTP Status Codes & Error Handling
- **200 OK**: The API request succeeded and returned valid JSON data.
- **404 Not Found**: The requested username or endpoint URL does not exist.
- **403 Forbidden / 429 Too Many Requests**: Rate limit exceeded on unauthenticated API calls.
- **500 Internal Server Error**: A problem occurred on the remote server.
- To handle errors safely in terminal workflows, we can check the HTTP status code with `curl -s -o output.json -w "%{http_code}"` and verify that the saved JSON file is non-empty before parsing it with `jq`.
