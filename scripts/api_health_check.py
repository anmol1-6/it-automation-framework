import requests

APIs = [
    {"name": "GitHub API", "url": "https://api.github.com"},
    {"name": "Weather API", "url": "https://wttr.in/Delhi"},
    {"name": "JSONPlaceholder API", "url": "https://jsonplaceholder.typicode.com/posts/1"},
]

print("🔍 Starting API health checks...\n")

for api in APIs:
    try:
        response = requests.get(api["url"], timeout=5)
        if response.status_code == 200:
            print(f"✅ {api['name']} is UP (Status: {response.status_code})")
        else:
            print(f"🚨 ALERT: {api['name']} returned status {response.status_code}")
    except requests.exceptions.Timeout:
        print(f"🚨 ALERT: {api['name']} TIMED OUT - No response in 5 seconds")
    except requests.exceptions.ConnectionError:
        print(f"🚨 ALERT: {api['name']} is DOWN - Connection failed")

print("\n✅ All API checks complete.")
