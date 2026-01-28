# Exa Answer API

## Endpoint

**POST** `https://api.exa.ai/answer`

## Description

Generates AI-powered answers to questions by searching the web and synthesizing information from multiple sources. Returns the answer along with citations to the source material.

## Request Parameters

### Required

| Parameter | Type | Description |
|-----------|------|-------------|
| `query` | string | The question to answer |

### Options

| Parameter | Type | Description |
|-----------|------|-------------|
| `text` | boolean | Include full text from cited sources (default: false) |
| `stream` | boolean | Enable streaming response (default: false) |

## Response

### Success Response

```json
{
  "requestId": "string",
  "answer": "string",
  "citations": [
    {
      "id": "string",
      "url": "string",
      "title": "string",
      "author": "string",
      "publishedDate": "2024-01-01T00:00:00Z",
      "text": "string",
      "image": "string",
      "favicon": "string"
    }
  ]
}
```

### Response Fields

| Field | Type | Description |
|-------|------|-------------|
| `requestId` | string | Unique identifier for the request |
| `answer` | string | The AI-generated answer to the question |
| `citations` | array | Array of source citations |

### Citation Fields

| Field | Type | Description |
|-------|------|-------------|
| `id` | string | Unique identifier for the citation |
| `url` | string | URL of the source |
| `title` | string | Page title |
| `author` | string | Author name (if available) |
| `publishedDate` | string | Publication date (ISO 8601) |
| `text` | string | Extracted text (if `text: true`) |
| `image` | string | Image URL |
| `favicon` | string | Favicon URL |

### Error Response

```json
{
  "error": "string"
}
```

## Example Request

```json
{
  "query": "What is the Ruby programming language?",
  "text": true
}
```

## Example Response

```json
{
  "requestId": "abc123",
  "answer": "Ruby is a dynamic, open source programming language with a focus on simplicity and productivity. It was created by Yukihiro Matsumoto in the mid-1990s...",
  "citations": [
    {
      "id": "cite1",
      "url": "https://www.ruby-lang.org/en/about/",
      "title": "About Ruby",
      "author": null,
      "publishedDate": null,
      "text": "Ruby is a dynamic, open source programming language...",
      "image": null,
      "favicon": "https://www.ruby-lang.org/favicon.ico"
    }
  ]
}
```
