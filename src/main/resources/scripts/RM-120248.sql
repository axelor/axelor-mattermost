-- RM-120248 The AppMattermost entity moves from the studio module (com.axelor.studio.db, studio_app_mattermost table)
-- to the app module of axelor-foundation (com.axelor.apps.app.db, app_app_mattermost table), like every other app
-- entity in AOS 10.0 (AOS migration script 119966).
-- The AOS script already renames the tables of the AOS apps, and the class names stored in the database (meta_model,
-- meta_field, permissions, views...) of every app entity, AppMattermost included. It does not rename the table of
-- AppMattermost, which belongs to this module: this script does it, and must run after the AOS one and BEFORE the
-- first start of the new version, otherwise Hibernate creates an empty app_app_mattermost table.
-- The portal_app_to_access_chat index belongs to the column added by axelor-portal, but is named after this table.
ALTER TABLE IF EXISTS studio_app_mattermost RENAME TO app_app_mattermost;
ALTER SEQUENCE IF EXISTS studio_app_mattermost_seq RENAME TO app_app_mattermost_seq;
ALTER INDEX IF EXISTS studio_app_mattermost_pkey RENAME TO app_app_mattermost_pkey;
ALTER INDEX IF EXISTS studio_app_mattermost_app_idx RENAME TO app_app_mattermost_app_idx;
ALTER INDEX IF EXISTS studio_app_mattermost_portal_app_to_access_chat_idx RENAME TO app_app_mattermost_portal_app_to_access_chat_idx;
