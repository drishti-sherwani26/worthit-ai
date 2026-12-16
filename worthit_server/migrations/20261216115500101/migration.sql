BEGIN;

--
-- ACTION CREATE TABLE
--
CREATE TABLE "activity_logs" (
    "id" bigserial PRIMARY KEY,
    "workspaceId" bigint NOT NULL,
    "actorUserId" bigint NOT NULL,
    "eventType" text NOT NULL,
    "entityReference" text,
    "createdAt" timestamp without time zone NOT NULL
);

-- Indexes
CREATE INDEX "activity_log_workspace_idx" ON "activity_logs" USING btree ("workspaceId");

--
-- ACTION CREATE TABLE
--
CREATE TABLE "clients" (
    "id" bigserial PRIMARY KEY,
    "workspaceId" bigint NOT NULL,
    "name" text NOT NULL,
    "contactPerson" text NOT NULL,
    "email" text NOT NULL,
    "phone" text,
    "industry" text,
    "website" text,
    "notes" text,
    "status" text NOT NULL,
    "createdAt" timestamp without time zone NOT NULL,
    "updatedAt" timestamp without time zone NOT NULL
);

-- Indexes
CREATE INDEX "client_workspace_idx" ON "clients" USING btree ("workspaceId");

--
-- ACTION CREATE TABLE
--
CREATE TABLE "workspace" (
    "id" bigserial PRIMARY KEY,
    "name" text NOT NULL,
    "type" text NOT NULL,
    "ownerUserId" bigint NOT NULL,
    "defaultCurrency" text NOT NULL,
    "createdAt" timestamp without time zone NOT NULL,
    "updatedAt" timestamp without time zone NOT NULL
);


--
-- MIGRATION VERSION FOR worthit
--
INSERT INTO "serverpod_migrations" ("module", "version", "timestamp")
    VALUES ('worthit', '20261216115500101', now())
    ON CONFLICT ("module")
    DO UPDATE SET "version" = '20261216115500101', "timestamp" = now();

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
