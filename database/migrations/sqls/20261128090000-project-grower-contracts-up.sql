ALTER TABLE contracts.contract
 ADD COLUMN project_id uuid REFERENCES stakeholder.project(id),
 ADD COLUMN grower_account_id uuid REFERENCES treetracker.grower_account(id),
 ADD COLUMN capture_quota integer CHECK(capture_quota > 0);
UPDATE contracts.contract c SET grower_account_id=g.id FROM treetracker.grower_account g WHERE g.id=c.worker_id;
CREATE TABLE contracts.worker_verification (
 id uuid PRIMARY KEY DEFAULT uuid_generate_v4(),
 grower_account_id uuid NOT NULL REFERENCES treetracker.grower_account(id),
 outcome text NOT NULL CHECK(outcome IN ('approved','rejected')),
 registered_name text NOT NULL, provider text NOT NULL,
 account_reference text NOT NULL, transaction_reference text NOT NULL,
 verified_at timestamptz NOT NULL, recorded_at timestamptz NOT NULL DEFAULT now(),
 reviewed_by uuid NOT NULL, reason text NOT NULL
);
CREATE INDEX worker_verification_grower ON contracts.worker_verification(grower_account_id, recorded_at DESC);
CREATE TABLE contracts.contract_event (
 id uuid PRIMARY KEY DEFAULT uuid_generate_v4(),
 contract_id uuid NOT NULL REFERENCES contracts.contract(id),
 actor_id uuid NOT NULL, created_at timestamptz NOT NULL DEFAULT now(),
 reason text NOT NULL, previous_status text, status text NOT NULL,
 verification_id uuid REFERENCES contracts.worker_verification(id)
);
