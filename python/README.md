Celebrity Lookup API
============

Celebrity Lookup returns facts about famous people born in 1900 or later from their name: birth date and current age, birthplace, nationality, occupations and, for people who have died, the date and their age at death. Paid plans add height, net worth where one is on record, notable works, awards, education and the official website. Actors, musicians, athletes, business leaders, politicians and creators are covered.


[![PyPI version](https://img.shields.io/pypi/v/apiverve-celebritylookup.svg)](https://pypi.org/project/apiverve-celebritylookup/)

This is a Python wrapper for the [Celebrity Lookup API](https://apiverve.com/marketplace/celebritylookup?utm_source=pypi&utm_medium=referral&utm_content=readme)

---

## Installation

Using `pip`:

```bash
pip install apiverve-celebritylookup
```

Using `pip3`:

```bash
pip3 install apiverve-celebritylookup
```

---

## Configuration

Before using the Celebrity Lookup API client, you have to setup your account and obtain your API Key.
You can get it by signing up at [https://apiverve.com](https://apiverve.com?utm_source=pypi&utm_medium=referral&utm_content=readme)

---

## Quick Start

Here's a simple example to get you started quickly:

```python
from apiverve_celebritylookup.apiClient import CelebritylookupAPIClient

# Initialize the client with your APIVerve API key
api = CelebritylookupAPIClient("[YOUR_API_KEY]")

query = {
    "name": "Taylor Swift",
    "id": "pr_80o4r7k1",
    "limit": 1
}

try:
    # Make the API call
    result = api.execute(query)

    # Print the result
    print(result)
except Exception as e:
    print(f"Error: {e}")
```

---

## Usage

The Celebrity Lookup API documentation is found here: [https://docs.apiverve.com/ref/celebritylookup](https://docs.apiverve.com/ref/celebritylookup?utm_source=pypi&utm_medium=referral&utm_content=readme).
You can find parameters, example responses, and status codes documented here.

### Setup

```python
# Import the client module
from apiverve_celebritylookup.apiClient import CelebritylookupAPIClient

# Initialize the client with your APIVerve API key
api = CelebritylookupAPIClient("[YOUR_API_KEY]")
```

---

## Perform Request

Using the API client, you can perform requests to the API.

###### Define Query

```python
query = {
    "name": "Taylor Swift",
    "id": "pr_80o4r7k1",
    "limit": 1
}
```

###### Simple Request

```python
# Make a request to the API
result = api.execute(query)

# Print the result
print(result)
```

###### Example Response

```json
{
  "status": "ok",
  "error": null,
  "data": {
    "query": "Taylor Swift",
    "count": 1,
    "people": [
      {
        "id": "pr_80o4r7k1",
        "name": "Taylor Swift",
        "description": "American singer-songwriter (born 1989)",
        "gender": "female",
        "birthDate": "1989-12-13",
        "birthPlace": "Reading Hospital",
        "age": 36,
        "isAlive": true,
        "deathDate": null,
        "ageAtDeath": null,
        "nationality": [
          "United States"
        ],
        "occupations": [
          "actor",
          "composer",
          "singer",
          "musician",
          "lyricist",
          "singer-songwriter"
        ],
        "heightCm": 180,
        "netWorthUsd": 360000000,
        "netWorthYear": 2019,
        "notableWorks": [],
        "awards": [
          "Grammy Award for Album of the Year",
          "Grammy Award for Best Pop Vocal Album",
          "MTV Video Music Award for Video of the Year",
          "Grammy Award for Best Music Video",
          "MTV Video Music Award for Best Female Video",
          "Grammy Award for Best Song Written for Visual Media",
          "MTV Video Music Award for Best Pop Video",
          "Grammy Award for Best Country Album",
          "MTV Video Music Award for Best Visual Effects",
          "MTV Video Music Award for Best Collaboration",
          "Grammy Award for Best Country Solo Performance",
          "Grammy Award for Best Country Song",
          "MTV Video Music Award for Best Video with a Social Message",
          "Grammy Award for Best Female Country Vocal Performance",
          "American Music Award for Favorite Country Female Artist"
        ],
        "education": [
          "Hendersonville High School",
          "Wyomissing Area Junior/Senior High School"
        ],
        "website": "https://taylorswift.com",
        "alsoKnownAs": []
      }
    ],
    "dataAsOf": "2026-12-03"
  }
}
```

---

## Error Handling

The API client provides comprehensive error handling through the `CelebritylookupAPIClientError` exception. Here are some examples:

### Basic Error Handling

```python
from apiverve_celebritylookup.apiClient import CelebritylookupAPIClient, CelebritylookupAPIClientError

api = CelebritylookupAPIClient("[YOUR_API_KEY]")

query = {
    "name": "Taylor Swift",
    "id": "pr_80o4r7k1",
    "limit": 1
}

try:
    result = api.execute(query)
    print("Success!")
    print(result)
except CelebritylookupAPIClientError as e:
    print(f"API Error: {e.message}")
    if e.status_code:
        print(f"Status Code: {e.status_code}")
    if e.response:
        print(f"Response: {e.response}")
```

### Handling Specific Error Types

```python
from apiverve_celebritylookup.apiClient import CelebritylookupAPIClient, CelebritylookupAPIClientError

api = CelebritylookupAPIClient("[YOUR_API_KEY]")

query = {
    "name": "Taylor Swift",
    "id": "pr_80o4r7k1",
    "limit": 1
}

try:
    result = api.execute(query)

    # Check for successful response
    if result.get('status') == 'success':
        print("Request successful!")
        print(result.get('data'))
    else:
        print(f"API returned an error: {result.get('error')}")

except CelebritylookupAPIClientError as e:
    # Handle API client errors
    if e.status_code == 401:
        print("Unauthorized: Invalid API key")
    elif e.status_code == 429:
        print("Rate limit exceeded")
    elif e.status_code >= 500:
        print("Server error - please try again later")
    else:
        print(f"API error: {e.message}")
except Exception as e:
    # Handle unexpected errors
    print(f"Unexpected error: {str(e)}")
```

### Using Context Manager (Recommended)

The client supports the context manager protocol for automatic resource cleanup:

```python
from apiverve_celebritylookup.apiClient import CelebritylookupAPIClient, CelebritylookupAPIClientError

query = {
    "name": "Taylor Swift",
    "id": "pr_80o4r7k1",
    "limit": 1
}

# Using context manager ensures proper cleanup
with CelebritylookupAPIClient("[YOUR_API_KEY]") as api:
    try:
        result = api.execute(query)
        print(result)
    except CelebritylookupAPIClientError as e:
        print(f"Error: {e.message}")
# Session is automatically closed here
```

---

## Advanced Features

### Debug Mode

Enable debug logging to see detailed request and response information:

```python
from apiverve_celebritylookup.apiClient import CelebritylookupAPIClient

# Enable debug mode
api = CelebritylookupAPIClient("[YOUR_API_KEY]", debug=True)

query = {
    "name": "Taylor Swift",
    "id": "pr_80o4r7k1",
    "limit": 1
}

# Debug information will be printed to console
result = api.execute(query)
```

### Manual Session Management

If you need to manually manage the session lifecycle:

```python
from apiverve_celebritylookup.apiClient import CelebritylookupAPIClient

api = CelebritylookupAPIClient("[YOUR_API_KEY]")

query = {
    "name": "Taylor Swift",
    "id": "pr_80o4r7k1",
    "limit": 1
}

try:
    result = api.execute(query)
    print(result)
finally:
    # Manually close the session when done
    api.close()
```

---

## Customer Support

Need any assistance? [Get in touch with Customer Support](https://apiverve.com/contact?utm_source=pypi&utm_medium=referral&utm_content=readme).

---

## Updates
Stay up to date by following [@apiverveHQ](https://twitter.com/apiverveHQ) on Twitter.

---

## Legal

All usage of the APIVerve website, API, and services is subject to the [APIVerve Terms of Service](https://apiverve.com/terms?utm_source=pypi&utm_medium=referral&utm_content=readme) and all legal documents and agreements.

---

## License
Licensed under the MIT License (MIT)

Copyright (&copy;) 2026 APIVerve, and EvlarSoft LLC

Permission is hereby granted, free of charge, to any person obtaining a copy of this software and associated documentation files (the "Software"), to deal in the Software without restriction, including without limitation the rights to use, copy, modify, merge, publish, distribute, sublicense, and/or sell copies of the Software, and to permit persons to whom the Software is furnished to do so, subject to the following conditions:

The above copyright notice and this permission notice shall be included in all copies or substantial portions of the Software.

THE SOFTWARE IS PROVIDED "AS IS", WITHOUT WARRANTY OF ANY KIND, EXPRESS OR IMPLIED, INCLUDING BUT NOT LIMITED TO THE WARRANTIES OF MERCHANTABILITY, FITNESS FOR A PARTICULAR PURPOSE AND NONINFRINGEMENT. IN NO EVENT SHALL THE AUTHORS OR COPYRIGHT HOLDERS BE LIABLE FOR ANY CLAIM, DAMAGES OR OTHER LIABILITY, WHETHER IN AN ACTION OF CONTRACT, TORT OR OTHERWISE, ARISING FROM, OUT OF OR IN CONNECTION WITH THE SOFTWARE OR THE USE OR OTHER DEALINGS IN THE SOFTWARE.
