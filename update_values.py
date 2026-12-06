import json
import re
import requests
from bs4 import BeautifulSoup

URLS = [
    "https://supremevalues.com",
    "https://supremevalues.com",
    "https://supremevalues.com",
    "https://supremevalues.com",
    "https://supremevalues.com",
    "https://supremevalues.com",
    "https://supremevalues.com",
    "https://supremevalues.com",
    "https://supremevalues.com"
]

HEADERS = {
    "User-Agent": "Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/120.0.0.0 Safari/537.36"
}

def parse_supreme():
    values = {}
    for url in URLS:
        try:
            r = requests.get(url, headers=HEADERS, timeout=15)
            soup = BeautifulSoup(r.text, "html.parser")
            for item in soup.find_all("div", class_="itembox"):
                name_tag = item.find("div", class_="itemhead")
                val_tag = item.find("b", class_="itemvalue")
                if name_tag and val_tag:
                    name = name_tag.get_text(strip=True)
                    val_match = re.search(r"\d+", val_tag.get_text(strip=True).replace(",", ""))
                    if val_match:
                        values[name] = int(val_match.group())
        except Exception:
            pass
    return values

if __name__ == "__main__":
    data = parse_supreme()
    with open("values.json", "w", encoding="utf-8") as f:
        json.dump(data, f, ensure_ascii=False, indent=2)
