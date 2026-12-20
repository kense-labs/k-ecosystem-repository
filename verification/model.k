import std;
import ecosystem_repository from "..";

fn law(index: i64, expected: bool, actual: bool, post: bool) {
    print(index, " ", if expected { 1 } else { 0 }, " ", if actual { 1 } else { 0 }, " ", if post { 1 } else { 0 });
}

fn main() {
    var idx: i64 = 0;
    let rids: const i64[2]  = [10, 20];
    let revs: const i64[4]  = [0, 2, 3, 5];
    let vers: const bool[2] = [false, true];
    for ri in 0..2 {
        for si in 0..4 {
            for vi in 0..2 {
                var m = ecosystem_repository::RepoMeta { repo_id: 10, rev_seq: 2, verified: false };
                let exp = rids[ri] == 10 && revs[si] > 2;
                let r = ecosystem_repository::sync_metadata(m, rids[ri], revs[si], vers[vi]);
                let post = if exp { r.rc == 0 && m.rev_seq == revs[si] && m.verified == vers[vi] } else { r.rc > 0 && m.rev_seq == 2 && !m.verified };
                law(idx, exp, r.ok, post);
                idx += 1;
            }
        }
    }
}
