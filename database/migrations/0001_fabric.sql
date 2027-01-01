-- Initial isolated intelligence foundation. PostgreSQL 17/18 candidate; test before deployment.
BEGIN;
CREATE SCHEMA titan_fabric;
REVOKE ALL ON SCHEMA titan_fabric FROM PUBLIC;
CREATE FUNCTION titan_fabric.current_tenant() RETURNS uuid
LANGUAGE sql STABLE SECURITY INVOKER SET search_path = pg_catalog
AS $$ SELECT NULLIF(current_setting('titan.tenant_id', true), '')::uuid $$;
REVOKE ALL ON FUNCTION titan_fabric.current_tenant() FROM PUBLIC;
CREATE TABLE titan_fabric.entity (
 tenant_id uuid NOT NULL, id uuid NOT NULL DEFAULT gen_random_uuid(),
 source_system text NOT NULL, source_type text NOT NULL, source_id text NOT NULL,
 PRIMARY KEY (tenant_id,id), UNIQUE (tenant_id,source_system,source_type,source_id)
);
CREATE TABLE titan_fabric.event (
 tenant_id uuid NOT NULL, id uuid NOT NULL DEFAULT gen_random_uuid(),
 entity_id uuid NOT NULL, source_system text NOT NULL, source_event_id text NOT NULL,
 event_type text NOT NULL, occurred_at timestamptz NOT NULL, recorded_at timestamptz NOT NULL DEFAULT now(),
 payload jsonb NOT NULL DEFAULT '{}', schema_version integer NOT NULL CHECK (schema_version > 0),
 PRIMARY KEY (tenant_id,id), UNIQUE (tenant_id,source_system,source_event_id),
 FOREIGN KEY (tenant_id,entity_id) REFERENCES titan_fabric.entity(tenant_id,id)
);
CREATE TABLE titan_fabric.assertion (
 tenant_id uuid NOT NULL, id uuid NOT NULL DEFAULT gen_random_uuid(),
 entity_id uuid NOT NULL, evidence_event_id uuid NOT NULL, claim text NOT NULL,
 epistemic_status text NOT NULL DEFAULT 'unverified' CHECK (epistemic_status IN ('unverified','supported','contested','refuted','unknown')),
 recorded_at timestamptz NOT NULL DEFAULT now(),
 search_document tsvector GENERATED ALWAYS AS (to_tsvector('simple'::regconfig,claim)) STORED,
 PRIMARY KEY (tenant_id,id),
 FOREIGN KEY (tenant_id,entity_id) REFERENCES titan_fabric.entity(tenant_id,id),
 FOREIGN KEY (tenant_id,evidence_event_id) REFERENCES titan_fabric.event(tenant_id,id)
);
CREATE INDEX assertion_search_idx ON titan_fabric.assertion USING gin(search_document);
CREATE INDEX event_entity_time_idx ON titan_fabric.event(tenant_id,entity_id,occurred_at DESC);
CREATE TABLE titan_fabric.artifact (
 tenant_id uuid NOT NULL, id uuid NOT NULL DEFAULT gen_random_uuid(),
 capability text NOT NULL, version integer NOT NULL CHECK(version>0),
 evidence_assertion_id uuid NOT NULL, specification jsonb NOT NULL,
 created_at timestamptz NOT NULL DEFAULT now(),
 PRIMARY KEY(tenant_id,id), UNIQUE(tenant_id,capability,version),
 FOREIGN KEY(tenant_id,evidence_assertion_id) REFERENCES titan_fabric.assertion(tenant_id,id)
);
COMMENT ON TABLE titan_fabric.artifact IS 'Candidate specifications only; no execution or approval authority.';
CREATE TABLE titan_fabric.relationship (
 tenant_id uuid NOT NULL, from_entity_id uuid NOT NULL, to_entity_id uuid NOT NULL,
 relationship_type text NOT NULL, evidence_event_id uuid NOT NULL,
 PRIMARY KEY(tenant_id,from_entity_id,to_entity_id,relationship_type,evidence_event_id),
 FOREIGN KEY(tenant_id,from_entity_id) REFERENCES titan_fabric.entity(tenant_id,id),
 FOREIGN KEY(tenant_id,to_entity_id) REFERENCES titan_fabric.entity(tenant_id,id),
 FOREIGN KEY(tenant_id,evidence_event_id) REFERENCES titan_fabric.event(tenant_id,id)
);
DO $$
DECLARE t text;
BEGIN
 FOREACH t IN ARRAY ARRAY['entity','event','assertion','artifact','relationship'] LOOP
  EXECUTE format('ALTER TABLE titan_fabric.%I ENABLE ROW LEVEL SECURITY',t);
  EXECUTE format('ALTER TABLE titan_fabric.%I FORCE ROW LEVEL SECURITY',t);
  EXECUTE format('CREATE POLICY tenant_scope ON titan_fabric.%I USING (tenant_id = titan_fabric.current_tenant()) WITH CHECK (tenant_id = titan_fabric.current_tenant())',t);
  EXECUTE format('REVOKE ALL ON titan_fabric.%I FROM PUBLIC',t);
 END LOOP;
END $$;
-- No runtime grants: trusted host must bind authenticated tenant in a transaction.
-- Custom GUC is not an authentication mechanism; never expose arbitrary SQL to tenants.
COMMIT;
