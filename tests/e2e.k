import std;
import ecosystem_repository from "..";

fn main() {
    var m = ecosystem_repository::RepoMeta { repo_id: 10, rev_seq: 2, verified: false };
    let r = ecosystem_repository::sync_metadata(m, 10, 3, true);
    assert(r.ok && r.rev_seq == 3 && r.verified);

    let dup = ecosystem_repository::sync_metadata(m, 10, 3, false);
    assert(!dup.ok && dup.rc == 2 && m.verified);
    assert(ecosystem_repository::repository_diagnostic(dup.rc) == "stale_or_duplicate_repo_revision");
    print("E2E OK");
}
