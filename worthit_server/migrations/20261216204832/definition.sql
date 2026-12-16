BEGIN;

--
-- Class ScopeAgreement as table scope_agreements
--
CREATE TABLE "scope_agreements" (
    "id" bigserial PRIMARY KEY,
    "workspaceId" bigint NOT NULL,
    "projectId" bigint NOT NULL,
    "objectives" text NOT NULL,
    "deliverables" text NOT NULL,
    "includedFeatures" text NOT NULL,
    "excludedFeatures" text NOT NULL,
    "includedRevisions" bigint NOT NULL,
    "paymentTerms" text NOT NULL,
    "budgetMinor" bigint NOT NULL,
    "deadline" timestamp without time zone NOT NULL,
    "additionalRateMinor" bigint NOT NULL,
    "notes" text,
    "isLocked" boolean NOT NULL,
    "createdAt" timestamp without time zone NOT NULL,
    "updatedAt" timestamp without time zone NOT NULL
);

-- Indexes
CREATE INDEX "scope_agreement_project_idx" ON "scope_agreements" USING btree ("projectId");
CREATE INDEX "scope_agreement_workspace_idx" ON "scope_agreements" USING btree ("workspaceId");

COMMIT;
