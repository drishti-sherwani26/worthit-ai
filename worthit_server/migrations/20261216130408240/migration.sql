BEGIN;

--
-- ACTION CREATE TABLE
--
CREATE TABLE "projects" (
    "id" bigserial PRIMARY KEY,
    "workspaceId" bigint NOT NULL,
    "clientId" bigint NOT NULL,
    "name" text NOT NULL,
    "description" text,
    "contractValueMinor" bigint NOT NULL,
    "estimatedCostMinor" bigint NOT NULL,
    "hourlyRateMinor" bigint NOT NULL,
    "estimatedHours" double precision NOT NULL,
    "startDate" timestamp without time zone NOT NULL,
    "deadline" timestamp without time zone NOT NULL,
    "status" text NOT NULL,
    "currency" text NOT NULL,
    "createdAt" timestamp without time zone NOT NULL,
    "updatedAt" timestamp without time zone NOT NULL
);

-- Indexes
CREATE INDEX "project_workspace_idx" ON "projects" USING btree ("workspaceId");
CREATE INDEX "project_client_idx" ON "projects" USING btree ("clientId");

--
-- ACTION CREATE TABLE
--
CREATE TABLE "quotations" (
    "id" bigserial PRIMARY KEY,
    "projectId" bigint NOT NULL,
    "clientId" bigint NOT NULL,
    "workspaceId" bigint NOT NULL,
    "title" text NOT NULL,
    "description" text,
    "originalContractValueMinor" bigint NOT NULL,
    "additionalWorkValueMinor" bigint NOT NULL,
    "totalValueMinor" bigint NOT NULL,
    "status" text NOT NULL,
    "currency" text NOT NULL,
    "aiAnalysisResult" text,
    "createdAt" timestamp without time zone NOT NULL,
    "updatedAt" timestamp without time zone NOT NULL
);

-- Indexes
CREATE INDEX "quotation_project_idx" ON "quotations" USING btree ("projectId");
CREATE INDEX "quotation_workspace_idx" ON "quotations" USING btree ("workspaceId");

--
-- ACTION CREATE TABLE
--
CREATE TABLE "scope_agreements" (
    "id" bigserial PRIMARY KEY,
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


--
-- MIGRATION VERSION FOR worthit
--
INSERT INTO "serverpod_migrations" ("module", "version", "timestamp")
    VALUES ('worthit', '20261216130408240', now())
    ON CONFLICT ("module")
    DO UPDATE SET "version" = '20261216130408240', "timestamp" = now();

--
-- MIGRATION VERSION FOR serverpod
--
INSERT INTO "serverpod_migrations" ("module", "version", "timestamp")
    VALUES ('serverpod', '20261016112037532', now())
    ON CONFLICT ("module")
    DO UPDATE SET "version" = '20261016112037532', "timestamp" = now();

--
-- MIGRATION VERSION FOR serverpod_auth_idp
--
INSERT INTO "serverpod_migrations" ("module", "version", "timestamp")
    VALUES ('serverpod_auth_idp', '20261125164232178', now())
    ON CONFLICT ("module")
    DO UPDATE SET "version" = '20261125164232178', "timestamp" = now();

--
-- MIGRATION VERSION FOR serverpod_auth_core
--
INSERT INTO "serverpod_migrations" ("module", "version", "timestamp")
    VALUES ('serverpod_auth_core', '20261016112140362', now())
    ON CONFLICT ("module")
    DO UPDATE SET "version" = '20261016112140362', "timestamp" = now();


COMMIT;
