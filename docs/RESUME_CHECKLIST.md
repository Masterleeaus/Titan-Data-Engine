# Resume checklist
Do not begin until owner explicitly resumes Titan Data Engine. No current assignments.
1. Read START_HERE and all design documents; confirm scope and unresolved decisions.
2. Inventory Titan Zero and historical donor code: Decision/Interaction engines, SmartFlow, events/outbox, permissions, RAG, memory, evaluation, caching, estimation and telemetry. Record repository, path, commit, licence, tests, dependencies, reuse decision and gaps. Do not copy blindly.
3. Verify actual database version, extensions, hosting constraints and migration ownership. Establish isolated staging; no production upgrades.
4. Establish baseline and experiment protocol; confirm available data and privacy permissions.
5. Define minimal typed contracts and threat model; choose runtime language based on reuse evidence.
6. Build one vertical slice with tests for tenant isolation, duplicate events, stale artifacts, policy revocation, dependency invalidation, rollback, provider uncertainty and erasure.
7. Evaluate against simpler alternatives before expanding scope.
8. Only then create implementation issues and assign workstreams. Keep Titan Zero launch independent.
Definition of ready: owner approval, inventory, baseline, scoped experiment, security review and explicit acceptance thresholds. Definition of success: measured improvement or a documented decision to simplify/pivot.
