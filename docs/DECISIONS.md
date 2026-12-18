# Architecture decision register
Status: proposed unless marked owner direction. Revisit when development resumes.
- Owner direction: park project; Titan Zero first; documentation only.
- ADR-001: extend upstream PostgreSQL rather than fork. Rationale: compatibility and maintenance. Revisit only with measured substrate limitations.
- ADR-002: separate repository, optional co-located database. Avoid premature network boundaries.
- ADR-003: five primitives and five logical components; earlier kernels are capability domains, not services.
- ADR-004: separate epistemic status, lifecycle and authority; evidence never grants permission.
- ADR-005: immutable compiled runtime view; deliberation off hot path; guarded deoptimisation.
- ADR-006: risk-adaptive verification, independent control and bounded dispatch rather than mandatory waterfall.
- ADR-007: outcome-adjusted portfolio economics, hysteresis and dependency-aware invalidation.
- ADR-008: optional AI, no direct execution of model output; tenant-local exchange before cross-tenant.
- ADR-009: upstream permissive dependencies preferred; no Titan licence selected.
Open decisions: actual PostgreSQL support matrix, Go versus reuse of existing TypeScript runtime, CEL feature subset, event schema and retention, artifact IR, identity adapter, approval thresholds, offload triggers, package signing, licence and commercial model. Resolve by inventory, threat model and experiment rather than assumption.
