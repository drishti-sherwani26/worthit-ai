BEGIN;

-- Add workspaceId column to scope_agreements for workspace isolation
ALTER TABLE "scope_agreements" ADD COLUMN "workspaceId" bigint NOT NULL DEFAULT 0;

-- Add index for workspace-scoped lookups
CREATE INDEX "scope_agreement_workspace_idx" ON "scope_agreements" USING btree ("workspaceId");

-- MIGRATION VERSION FOR worthit
INSERT INTO "serverpod_migrations" ("module", "version", "timestamp")
    VALUES ('worthit', '20261216204832', now())
    ON CONFLICT ("module")
    DO UPDATE SET "version" = '20261216204832', "timestamp" = now();

COMMIT;
