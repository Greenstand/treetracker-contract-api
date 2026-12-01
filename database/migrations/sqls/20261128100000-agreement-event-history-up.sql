CREATE TABLE contracts.agreement_event (
 id uuid PRIMARY KEY DEFAULT uuid_generate_v4(),
 agreement_id uuid NOT NULL REFERENCES contracts.agreement(id),
 actor_id uuid NOT NULL,created_at timestamptz NOT NULL DEFAULT now(),
 reason text NOT NULL,previous_status text,status text NOT NULL,
 terms jsonb NOT NULL
);
CREATE INDEX agreement_event_history ON contracts.agreement_event(agreement_id,created_at DESC);
