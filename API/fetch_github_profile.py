import json
import urllib.request
from datetime import datetime, timezone

GITHUB_USERNAME = "sahil-ai-ml"
API_URL = f"https://api.github.com/users/{GITHUB_USERNAME}"


def fetch_github_user(url: str) -> dict:
    request = urllib.request.Request(
        url,
        headers={
            "Accept": "application/vnd.github+json",
            "User-Agent": "DeveloperPortfolio-CO3-Script",
        },
    )
    with urllib.request.urlopen(request, timeout=10) as response:
        if response.status != 200:
            raise RuntimeError(f"API request failed with HTTP {response.status}")
        return json.loads(response.read().decode("utf-8"))


def main() -> None:
    data = fetch_github_user(API_URL)

    structured_output = {
        "timestamp_utc": datetime.now(timezone.utc).isoformat(),
        "endpoint": API_URL,
        "extracted_profile": {
            "username": data.get("login"),
            "name": data.get("name"),
            "bio": data.get("bio"),
            "public_repos": data.get("public_repos"),
            "followers": data.get("followers"),
            "following": data.get("following"),
            "html_url": data.get("html_url"),
        },
        "raw_api_payload": data,
    }

    output_path = "API/api_response.json"
    with open(output_path, "w", encoding="utf-8") as outfile:
        json.dump(structured_output, outfile, indent=4)

    print(f"Saved GitHub API response for @{data.get('login')} -> {output_path}")


if __name__ == "__main__":
    main()
