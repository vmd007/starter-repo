---
name: api-conventions
description: REST API design conventions, response shapes, error handling, and pagination patterns for this codebase. Loads automatically when working with files under src/api/.
paths:
  - "src/api/**/*.ts"
  - "src/lib/api-response.ts"
---

# API conventions

These rules apply to every HTTP endpoint in this service. The API client
and several integration partners depend on them; deviating breaks
contracts.

## URL conventions

- Paths use `kebab-case`: `/v1/user-profiles/:id`, never `/v1/userProfiles`.
- Versions live in the path: `/v1/`, `/v2/`. Never use header versioning.
- Resource collections are plural nouns: `/orders`, not `/order`.
- Sub-resources nest at most two levels deep: `/orders/:id/items` is fine;
  `/orders/:id/items/:id/refunds` is not — use a top-level `/refunds`
  resource instead.

## Response shape

Every endpoint returns one of these two shapes. No exceptions.

Success:
```json
{ "ok": true, "data": <payload> }
```

Failure:
```json
{
  "ok": false,
  "error": {
    "code": "ORDER_NOT_FOUND",
    "message": "Human-readable message",
    "details": { "orderId": "..." }
  }
}
```

Use `src/lib/api-response.ts` helpers (`ok()` and `fail()`) — never
construct these objects by hand.

## HTTP status codes

| Status | When                                                              |
|--------|-------------------------------------------------------------------|
| 200    | Successful read or update                                         |
| 201    | Successful create; include `Location` header                      |
| 204    | Successful delete with no body                                    |
| 400    | Malformed request (bad JSON, missing required field)              |
| 401    | Missing or invalid auth token                                     |
| 403    | Authenticated but not authorized                                  |
| 404    | Resource does not exist                                           |
| 409    | Conflict (e.g. version mismatch on optimistic update)             |
| 422    | Validation failed (well-formed but semantically wrong)            |
| 429    | Rate limited; include `Retry-After` header                        |
| 500    | Unexpected server error; the response message is generic, details are logged server-side |

## Pagination

List endpoints MUST support pagination. Cursor-based, never offset.

Request: `?cursor=<opaque>&limit=<int, default 25, max 100>`

Response payload:
```json
{
  "items": [...],
  "nextCursor": "abc123",      // null when no more pages
  "hasMore": true
}
```

## Validation

Use Zod schemas in `src/api/schemas/`. Validate at the route boundary;
do not trust validated data to flow through internal calls — re-validate
when a payload crosses a service boundary.

## Idempotency

Endpoints that create or modify state accept an `Idempotency-Key`
header. Store the key plus result for 24 hours and return the cached
result on retry. See `src/lib/idempotency.ts`.

## Logging

Log every request at INFO with: route, status, duration_ms, user_id (if
authenticated), request_id. NEVER log: request bodies, response bodies,
auth tokens, or any field marked `pii: true` in the schema.
