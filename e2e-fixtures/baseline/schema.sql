-- E2E fixture baseline schema (test-only).
-- Latest run: 20261216t034022z-directory-restructure-f1ae9f03 | scenario: directory-restructure | profile: safe
CREATE TABLE IF NOT EXISTS fixture_runs (
    run_id TEXT PRIMARY KEY,
    scenario TEXT NOT NULL,
    profile TEXT NOT NULL,
    variant TEXT NOT NULL,
    note TEXT
);

INSERT INTO fixture_runs (run_id, scenario, profile, variant, note)
VALUES ('20261216t034022z-directory-restructure-f1ae9f03', 'directory-restructure', 'safe', 'cross-format review', 'added lines are visible to the keyword scan');

CREATE TABLE IF NOT EXISTS fixture_check_notes (
    run_id TEXT NOT NULL,
    seq INTEGER NOT NULL,
    note TEXT NOT NULL,
    PRIMARY KEY (run_id, seq)
);

INSERT INTO fixture_check_notes (run_id, seq, note) VALUES ('20261216t034022z-directory-restructure-f1ae9f03', 1, 'the state file advances to the next scenario');
INSERT INTO fixture_check_notes (run_id, seq, note) VALUES ('20261216t034022z-directory-restructure-f1ae9f03', 2, 'approval merges the run directory into STAGING');

CREATE INDEX IF NOT EXISTS idx_fixture_runs_scenario ON fixture_runs (scenario);
