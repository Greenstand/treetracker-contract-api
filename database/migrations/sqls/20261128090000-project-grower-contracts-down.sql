DROP TABLE contracts.contract_event;
DROP TABLE contracts.worker_verification;
ALTER TABLE contracts.contract DROP COLUMN capture_quota, DROP COLUMN grower_account_id, DROP COLUMN project_id;
