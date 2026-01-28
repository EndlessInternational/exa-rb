# Exa Find Similar API

## Endpoint

**POST** `https://api.exa.ai/findSimilar`

## Description

Finds pages that are similar to a given URL using semantic similarity.

## Request Parameters

### Required

| Parameter | Type | Description |
|-----------|------|-------------|
| `url` | string | The URL for which to find similar links |

### Result Control

| Parameter | Type | Description |
|-----------|------|-------------|
| `numResults` | integer | Number of results to return (1-100, default: 10) |
| `excludeSourceDomain` | boolean | Exclude results from the source URL's domain |

### Domain Filtering

| Parameter | Type | Description |
|-----------|------|-------------|
| `includeDomains` | array[string] | Only return results from specified domains |
| `excludeDomains` | array[string] | Exclude results from specific domains |

### Date Filtering

| Parameter | Type | Description |
|-----------|------|-------------|
| `startCrawlDate` | string | Start of crawl date range (ISO 8601) |
| `endCrawlDate` | string | End of crawl date range (ISO 8601) |
| `startPublishedDate` | string | Start of published date range (ISO 8601) |
| `endPublishedDate` | string | End of published date range (ISO 8601) |

### Content Filtering

| Parameter | Type | Description |
|-----------|------|-------------|
| `includeText` | array[string] | Required text in results |
| `excludeText` | array[string] | Forbidden text in results |

### Content Retrieval (contents object)

| Parameter | Type | Description |
|-----------|------|-------------|
| `contents.text.maxCharacters` | integer | Maximum characters to retrieve |
| `contents.text.includeHtmlTags` | boolean | Include HTML structure markers |
| `contents.highlights.numSentences` | integer | Sentences per snippet |
| `contents.highlights.highlightsPerUrl` | integer | Snippets per result |
| `contents.highlights.query` | string | Custom highlight selection query |
| `contents.summary.query` | string | Custom summary directive |
| `contents.livecrawl` | string | "never", "fallback", "always" |
| `contents.livecrawlTimeout` | integer | Timeout in milliseconds |

## Response

### Success Response

```json
{
  "requestId": "string",
  "results": [
    {
      "id": "string",
      "url": "string",
      "title": "string",
      "score": 0.95,
      "publishedDate": "2024-01-01T00:00:00Z",
      "author": "string",
      "text": "string",
      "highlights": ["string"],
      "highlightScores": [0.9],
      "summary": "string",
      "image": "string",
      "favicon": "string"
    }
  ]
}
```

### Error Response

```json
{
  "error": "string"
}
```

## Example Request

```json
{
  "url": "https://www.ruby-lang.org/en/",
  "numResults": 10,
  "excludeSourceDomain": true,
  "contents": {
    "summary": {
      "query": "Describe the programming language"
    }
  }
}
```
