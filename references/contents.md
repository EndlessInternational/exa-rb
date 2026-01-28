# Exa Contents API

## Endpoint

**POST** `https://api.exa.ai/contents`

## Description

Retrieves full page contents, summaries, and metadata for a list of URLs. Results are returned from cache when available, with live crawling as a fallback.

## Request Parameters

### Required

| Parameter | Type | Description |
|-----------|------|-------------|
| `urls` | array[string] | URLs to retrieve content from |

### Text Retrieval

| Parameter | Type | Description |
|-----------|------|-------------|
| `text.maxCharacters` | integer | Maximum characters to retrieve |
| `text.includeHtmlTags` | boolean | Include HTML structure markers |

### Highlights

| Parameter | Type | Description |
|-----------|------|-------------|
| `highlights.numSentences` | integer | Sentences per snippet (min: 1) |
| `highlights.highlightsPerUrl` | integer | Snippets per result (min: 1) |
| `highlights.query` | string | Custom direction for LLM selection |

### Summary

| Parameter | Type | Description |
|-----------|------|-------------|
| `summary.query` | string | Custom summarization directive |

### Crawling Control

| Parameter | Type | Description |
|-----------|------|-------------|
| `livecrawl` | string | "never", "fallback", "always" |
| `livecrawlTimeout` | integer | Timeout in milliseconds (default: 10000) |

### Subpages

| Parameter | Type | Description |
|-----------|------|-------------|
| `subpages` | integer | Number of subpages to crawl |
| `subpageTarget` | string | Term for specific subpages |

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
  "urls": [
    "https://arxiv.org/abs/2307.06435",
    "https://openai.com/blog/gpt-4"
  ],
  "text": {
    "maxCharacters": 2000
  },
  "highlights": {
    "numSentences": 3,
    "highlightsPerUrl": 5
  },
  "summary": {
    "query": "Summarize the key findings"
  },
  "livecrawl": "fallback"
}
```

## Notes

- Cached results are returned instantly when available
- Live crawling is used as a fallback when content is not cached
- The `livecrawlTimeout` parameter controls how long to wait for live crawls
- Use `livecrawl: "never"` to only return cached content
- Use `livecrawl: "always"` to force fresh content retrieval
