# Exa Search API

## Endpoint

**POST** `https://api.exa.ai/search`

## Description

Performs web searches and retrieves results using embeddings-based and traditional search methods.

## Request Parameters

### Required

| Parameter | Type | Description |
|-----------|------|-------------|
| `query` | string | The search query string |

### Search Configuration

| Parameter | Type | Description |
|-----------|------|-------------|
| `type` | string | Search method: "neural", "keyword", "auto" (default) |
| `category` | string | Focus area: "company", "research_paper", "news", "pdf", "github", "tweet", "personal_site", "linkedin_profile", "financial_report" |
| `useAutoprompt` | boolean | Enable automatic query enhancement |
| `userLocation` | string | Two-letter ISO country code (e.g., "US") |

### Result Control

| Parameter | Type | Description |
|-----------|------|-------------|
| `numResults` | integer | Number of results to return (1-100, default: 10) |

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
| `includeText` | array[string] | Required text in results (max 1 string, max 5 words) |
| `excludeText` | array[string] | Forbidden text in results (max 1 string, max 5 words) |

### Content Retrieval Options

The `contents` object controls what content is retrieved with search results:

#### Text Options

| Parameter | Type | Description |
|-----------|------|-------------|
| `contents.text.maxCharacters` | integer | Maximum characters to retrieve |
| `contents.text.includeHtmlTags` | boolean | Include HTML structure markers |

#### Highlights Options

| Parameter | Type | Description |
|-----------|------|-------------|
| `contents.highlights.numSentences` | integer | Sentences per snippet |
| `contents.highlights.highlightsPerUrl` | integer | Snippets per result |
| `contents.highlights.query` | string | Custom highlight selection query |

#### Summary Options

| Parameter | Type | Description |
|-----------|------|-------------|
| `contents.summary.query` | string | Custom summary directive |

#### Crawling Options

| Parameter | Type | Description |
|-----------|------|-------------|
| `contents.livecrawl` | string | "never", "fallback", "always" |
| `contents.livecrawlTimeout` | integer | Timeout in milliseconds |

## Response

### Success Response

```json
{
  "requestId": "string",
  "resolvedSearchType": "string",
  "autopromptString": "string",
  "autoprompt": {
    "query": "string"
  },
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
  "query": "latest developments in AI",
  "type": "neural",
  "numResults": 10,
  "includeDomains": ["arxiv.org", "openai.com"],
  "contents": {
    "text": {
      "maxCharacters": 1000
    },
    "highlights": {
      "numSentences": 3
    }
  }
}
```
