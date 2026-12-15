# Celebrity Lookup API - PHP Package

Celebrity Lookup returns facts about famous people born in 1900 or later from their name: birth date and current age, birthplace, nationality, occupations and, for people who have died, the date and their age at death. Paid plans add height, net worth where one is on record, notable works, awards, education and the official website. Actors, musicians, athletes, business leaders, politicians and creators are covered.

## Installation

Install via Composer:

```bash
composer require apiverve/celebritylookup
```

## Getting Started

Get your API key at [APIVerve](https://apiverve.com)

### Basic Usage

```php
<?php

require_once 'vendor/autoload.php';

use APIVerve\Celebritylookup\Client;

// Initialize the client
$client = new Client('YOUR_API_KEY');

// Make a request
$response = $client->execute([
    'name' => 'Taylor Swift',
    'id' => 'pr_80o4r7k1',
    'limit' => 1
]);

// Print the response
print_r($response);
```


### Error Handling

```php
use APIVerve\Celebritylookup\Client;
use APIVerve\Celebritylookup\Exceptions\APIException;
use APIVerve\Celebritylookup\Exceptions\ValidationException;

try {
    $response = $client->execute(['name' => 'Taylor Swift', 'id' => 'pr_80o4r7k1', 'limit' => 1]);
    print_r($response['data']);
} catch (ValidationException $e) {
    echo "Validation error: " . implode(', ', $e->getErrors());
} catch (APIException $e) {
    echo "API error: " . $e->getMessage();
    echo "Status code: " . $e->getStatusCode();
}
```

### Debug Mode

```php
// Enable debug logging
$client = new Client(
    apiKey: 'YOUR_API_KEY',
    debug: true
);
```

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

## Requirements

- PHP 7.4 or higher
- Guzzle HTTP client

## Documentation

For more information, visit the [API Documentation](https://docs.apiverve.com/ref/celebritylookup?utm_source=packagist&utm_medium=referral&utm_content=readme).

## Support

- Website: [https://apiverve.com/marketplace/celebritylookup?utm_source=php&utm_medium=referral&utm_content=readme](https://apiverve.com/marketplace/celebritylookup?utm_source=php&utm_medium=referral&utm_content=readme)
- Email: hello@apiverve.com

## License

This package is available under the [MIT License](LICENSE).
