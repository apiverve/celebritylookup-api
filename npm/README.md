# Celebrity Lookup API

Celebrity Lookup returns facts about famous people born in 1900 or later from their name: birth date and current age, birthplace, nationality, occupations and, for people who have died, the date and their age at death. Paid plans add height, net worth where one is on record, notable works, awards, education and the official website. Actors, musicians, athletes, business leaders, politicians and creators are covered.

[![npm version](https://img.shields.io/npm/v/@apiverve/celebritylookup.svg)](https://www.npmjs.com/package/@apiverve/celebritylookup)

This is a JavaScript wrapper for the [Celebrity Lookup API](https://apiverve.com/marketplace/celebritylookup?utm_source=npm&utm_medium=referral&utm_content=readme)

---

## Installation

Using npm:
```shell
npm install @apiverve/celebritylookup
```

Using yarn:
```shell
yarn add @apiverve/celebritylookup
```

---

## Configuration

Before using the Celebrity Lookup API client, you have to setup your account and obtain your API Key.
You can get it by signing up at [https://apiverve.com](https://apiverve.com?utm_source=npm&utm_medium=referral&utm_content=readme)

---

## Quick Start

[Get started with the Quick Start Guide](https://docs.apiverve.com/quickstart?utm_source=npm&utm_medium=referral&utm_content=readme)

The Celebrity Lookup API documentation is found here: [https://docs.apiverve.com/ref/celebritylookup](https://docs.apiverve.com/ref/celebritylookup?utm_source=npm&utm_medium=referral&utm_content=readme).
You can find parameters, example responses, and status codes documented here.

### Setup

```javascript
const celebritylookupAPI = require('@apiverve/celebritylookup');
const api = new celebritylookupAPI({
    api_key: '[YOUR_API_KEY]'
});
```

---

## Usage

---

### Perform Request

Using the API is simple. All you have to do is make a request. The API will return a response with the data you requested.

```javascript
var query = {
  name: "Taylor Swift",
  id: "pr_80o4r7k1",
  limit: 1
};

api.execute(query, function (error, data) {
    if (error) {
        return console.error(error);
    } else {
        console.log(data);
    }
});
```

---

### Using Promises

You can also use promises to make requests. The API returns a promise that you can use to handle the response.

```javascript
var query = {
  name: "Taylor Swift",
  id: "pr_80o4r7k1",
  limit: 1
};

api.execute(query)
    .then(data => {
        console.log(data);
    })
    .catch(error => {
        console.error(error);
    });
```

---

### Using Async/Await

You can also use async/await to make requests. The API returns a promise that you can use to handle the response.

```javascript
async function makeRequest() {
    var query = {
  name: "Taylor Swift",
  id: "pr_80o4r7k1",
  limit: 1
};

    try {
        const data = await api.execute(query);
        console.log(data);
    } catch (error) {
        console.error(error);
    }
}
```

---

## Example Response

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

## Customer Support

Need any assistance? [Get in touch with Customer Support](https://apiverve.com/contact?utm_source=npm&utm_medium=referral&utm_content=readme).

---

## Updates

Stay up to date by following [@apiverveHQ](https://twitter.com/apiverveHQ) on Twitter.

---

## Legal

All usage of the APIVerve website, API, and services is subject to the [APIVerve Terms of Service](https://apiverve.com/terms?utm_source=npm&utm_medium=referral&utm_content=readme) and [Privacy Policy](https://apiverve.com/privacy?utm_source=npm&utm_medium=referral&utm_content=readme).

---

## License
Licensed under the MIT License (MIT)

Copyright (&copy;) 2026 APIVerve, and EvlarSoft LLC

Permission is hereby granted, free of charge, to any person obtaining a copy of this software and associated documentation files (the "Software"), to deal in the Software without restriction, including without limitation the rights to use, copy, modify, merge, publish, distribute, sublicense, and/or sell copies of the Software, and to permit persons to whom the Software is furnished to do so, subject to the following conditions:

The above copyright notice and this permission notice shall be included in all copies or substantial portions of the Software.

THE SOFTWARE IS PROVIDED "AS IS", WITHOUT WARRANTY OF ANY KIND, EXPRESS OR IMPLIED, INCLUDING BUT NOT LIMITED TO THE WARRANTIES OF MERCHANTABILITY, FITNESS FOR A PARTICULAR PURPOSE AND NONINFRINGEMENT. IN NO EVENT SHALL THE AUTHORS OR COPYRIGHT HOLDERS BE LIABLE FOR ANY CLAIM, DAMAGES OR OTHER LIABILITY, WHETHER IN AN ACTION OF CONTRACT, TORT OR OTHERWISE, ARISING FROM, OUT OF OR IN CONNECTION WITH THE SOFTWARE OR THE USE OR OTHER DEALINGS IN THE SOFTWARE.
