-- E2E fixture baseline schema (test-only).
-- Latest run: 20261230t095418z-bootstrap-68b81b79 | scenario: bootstrap | profile: safe
CREATE TABLE IF NOT EXISTS fixture_runs (
    run_id TEXT PRIMARY KEY,
    scenario TEXT NOT NULL,
    profile TEXT NOT NULL,
    variant TEXT NOT NULL,
    note TEXT
);

INSERT INTO fixture_runs (run_id, scenario, profile, variant, note)
VALUES ('20261230t095418z-bootstrap-68b81b79', 'bootstrap', 'safe', 'cross-format review', 'moved files keep their original content');

CREATE TABLE IF NOT EXISTS fixture_check_notes (
    run_id TEXT NOT NULL,
    seq INTEGER NOT NULL,
    note TEXT NOT NULL,
    PRIMARY KEY (run_id, seq)
);

INSERT INTO fixture_check_notes (run_id, seq, note) VALUES ('20261230t095418z-bootstrap-68b81b79', 1, 'docs, config, source and data formats change together');
INSERT INTO fixture_check_notes (run_id, seq, note) VALUES ('20261230t095418z-bootstrap-68b81b79', 2, 'the previous run directory disappears after the next commit');

CREATE INDEX IF NOT EXISTS idx_fixture_runs_scenario ON fixture_runs (scenario);
