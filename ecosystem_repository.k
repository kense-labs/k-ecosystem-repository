namespace ecosystem_repository;

import std;
import .internal.ecosystem_repository_core;

struct RepoMeta {
    repo_id:  i64  = 1,
    rev_seq:  i64  = 1,
    verified: bool = false,
}

struct SyncResult {
    ok:       bool = false,
    rc:       i64  = 0,
    rev_seq:  i64  = 0,
    verified: bool = false,
}

inline fn repository_diagnostic(rc: i64) -> const u8[:] {
    if rc == 0 { return "ok"; }
    if rc == 1 { return "repository_id_mismatch"; }
    return "stale_or_duplicate_repo_revision";
}

inline fn sync_metadata(meta: RepoMeta&, repo_id: i64, rev_seq: i64, verified: bool) -> SyncResult {
    if repo_id != meta.repo_id || !ecosystem_repository_core::valid_rev(rev_seq) {
        return SyncResult { ok: false, rc: 1, rev_seq: meta.rev_seq, verified: meta.verified };
    }
    if rev_seq <= meta.rev_seq {
        return SyncResult { ok: false, rc: 2, rev_seq: meta.rev_seq, verified: meta.verified };
    }
    meta.rev_seq = rev_seq;
    meta.verified = verified;
    return SyncResult { ok: true, rc: 0, rev_seq: meta.rev_seq, verified: meta.verified };
}
