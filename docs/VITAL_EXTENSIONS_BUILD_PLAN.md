# Vital intelligence extensions — implementation order

Owner direction: begin incremental development, not production deployment. Titan Zero stays launch priority. Preserve existing business records and use one authoritative PostgreSQL database per deployment. No migration of live data is authorized by this change.

## P0: Fabric and Control
First migration supplies five tenant-scoped primitives, composite foreign keys, event deduplication, full-text retrieval and candidate artifact storage. It intentionally grants no runtime access. Before integration: establish trusted actor-to-tenant binding, separate owner/reader/ingester/publisher roles, append-only evidence permissions, independent review, retention and deletion procedures, and isolation tests. Custom GUC alone is not authorization. Never grant arbitrary SQL to customer-facing identities. No execution authority follows from assertion status.

## P0: Retrieval
Reuse existing Titan Zero retrieval first. Add pgvector only after checking installed version, hosting support, embedding model/dimension and data policies. Combine lexical and vector ranking; benchmark against full-text-only. Optional pg_trgm for fuzzy matching. Preserve tenant scope, source permissions and provenance; evaluate retrieval accuracy and latency. No semantic similarity may authorize a business effect.

## P0: Reuse and deterministic runtime
Inventory Decision Engine, SmartFlow, RAG and existing caches before extraction. Start with cleaning job duration estimation. Compare static rules, cached AI, direct AI, statistical baseline and compiled artifacts on time-separated verified outcomes. Measure total cost, latency, accuracy, abstention and maintenance. Publish immutable artifacts only after independent validation and authorization. Exact cache keys must include tenant, capability, input schema, artifact/policy version and dependency freshness. Recheck revocations. No external effect in evaluator.

## P1: Stewardship
Track outcomes, invalidation, drift and operational economics. Add temporal and graph queries on native PostgreSQL first. Avoid extra extensions unless measured benefit justifies them.

## Release gates
Disposable PostgreSQL 17/18 compatibility test; cross-tenant read/write and foreign-key rejection; missing tenant fail closed; duplicate event rejection; retention and backup/restore drills; independent security review; successful baseline experiment. No production deployment or automatic merging. No claim of savings until measured.

## Scope
0001_fabric.sql is a first development scaffold, not a certified runtime. It has no API, vector search, execution, publication, role provisioning or append-only permission model yet. No native C extension is necessary for this first slice.
