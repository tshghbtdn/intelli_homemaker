BEGIN;

--
-- ACTION ALTER TABLE
--
ALTER TABLE "family_task" DROP CONSTRAINT IF EXISTS "family_task_fk_0";
ALTER TABLE "family_task" ALTER COLUMN "scheduledNotifyInstanceId" DROP NOT NULL;
--
-- ACTION CREATE FOREIGN KEY
--
ALTER TABLE ONLY "family_task"
    ADD CONSTRAINT "family_task_fk_0"
    FOREIGN KEY("scheduledNotifyInstanceId")
    REFERENCES "scheduled_notify_instance"("id")
    ON DELETE SET NULL
    ON UPDATE NO ACTION;

--
-- MIGRATION VERSION FOR intelli_homemaker
--
INSERT INTO "serverpod_migrations" ("module", "version", "timestamp")
    VALUES ('intelli_homemaker', '20261212200842060-family-task-optional-notify', now())
    ON CONFLICT ("module")
    DO UPDATE SET "version" = '20261212200842060-family-task-optional-notify', "timestamp" = now();

--
-- MIGRATION VERSION FOR serverpod
--
INSERT INTO "serverpod_migrations" ("module", "version", "timestamp")
    VALUES ('serverpod', '20260824182259319', now())
    ON CONFLICT ("module")
    DO UPDATE SET "version" = '20260824182259319', "timestamp" = now();

--
-- MIGRATION VERSION FOR serverpod_auth_idp
--
INSERT INTO "serverpod_migrations" ("module", "version", "timestamp")
    VALUES ('serverpod_auth_idp', '20260910193913364-string-rate-limit-keys', now())
    ON CONFLICT ("module")
    DO UPDATE SET "version" = '20260910193913364-string-rate-limit-keys', "timestamp" = now();

--
-- MIGRATION VERSION FOR serverpod_auth_core
--
INSERT INTO "serverpod_migrations" ("module", "version", "timestamp")
    VALUES ('serverpod_auth_core', '20260824182354731', now())
    ON CONFLICT ("module")
    DO UPDATE SET "version" = '20260824182354731', "timestamp" = now();


COMMIT;
