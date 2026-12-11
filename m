Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.70.43.25
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797002297;
	b=r5DrFMGTnW3b0SfcbJkhj82EZNg1byfdYuRNTH5oUu32XQgqVqeZQ9v/v6WTVHV5fpkP
	 uOl+RvLRGFu7hStX6+KfNiztauF5cXJz0Xw7B/AvKjDikcui5/3sFHrB9VnkS3ZF+jgym
	 19U6oIQu6E80Xov7elg9Z1T42qr0f+LKXz0diXisnxrBwd2r0SHmfHKEbh3iu9P/Qo0OZ
	 peBLlCX1vtOrInncFG1x/gUfqBfHWLHVL0LGnIxj+Q9D6wW6JJ31JH96LPkw+nm+13oho
	 fN026kRJwYVtS2wOdVswMx44fywlQQZ+gamrlXw5N+VIc+OwX3poVQ+sH69K7HDku6w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797002297;
	h=DMARC-Filter:DKIM-Signature:Date:To:From:Cc:Subject:Message-ID:
	 Feedback-ID:X-Pm-Message-ID:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=n9mTcN/fBs5+uwSJXGOxb7zCjphj6QuBDAGSer9VNsE=;
	b=vhu+6Go11vtpB5cbR6RcLcwnQHJ92LCpEUUkldhI1eimVMq+wT7qKkKr30O/uiR4E0JM
	 vn5HMaT55ENTT5WUgT/df6PCSZkXACILLe/a5ApXwfAlcSD02ZS0LJxkDBxAYOkb27kRw
	 QZQp8MHgSuTZZZ7XJ+wZiqKuGYqAq9SmSeJakpNPjnO6RGk+LBj86Y4dZTrG2NeIO9AgB
	 ptgGwdCFM55xYbz9XqMmI+YdaYWqmBVUQJDKPkLmwp52zrs7fQybVXdcJcaBuCgk/5Hdt
	 IT2ulpfUoeW2hoiCLrRRFskn6UME/8o0Fslrult9/CS13eQzsNPquZRhzMaaoPzEOpg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=proton.me;
	spf=pass smtp.mailfrom=proton.me;
	dkim=pass header.d=proton.me header.i=@proton.me header.a=rsa-sha256 header.s=re6cwf2p4zd2tpec3zhw74r4qi.protonmail2 header.b=TB6pa7dO;
	arc=none smtp.remote-ip=185.70.43.25
Received: from mail-4325.protonmail.ch (mail-4325.protonmail.ch [185.70.43.25])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3F76E606A31D
	for <selinux@vger.kernel.org>; Fri, 11 Dec 2026 15:18:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3F76E606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=proton.me
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=proton.me
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=proton.me header.i=@proton.me header.a=rsa-sha256 header.s=re6cwf2p4zd2tpec3zhw74r4qi.protonmail2 header.b=TB6pa7dO
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=proton.me;
	s=re6cwf2p4zd2tpec3zhw74r4qi.protonmail2; t=1797002284;
	x=1797261484; bh=n9mTcN/fBs5+uwSJXGOxb7zCjphj6QuBDAGSer9VNsE=;
	h=Date:To:From:Cc:Subject:Message-ID:Feedback-ID:From:To:Cc:Date:
	 Subject:Reply-To:Feedback-ID:Message-ID:BIMI-Selector;
	b=TB6pa7dOZ6n4H61vIZ0CeZM+pfdeUTFiBNGVWIVzPvh1+J8zR3g8a5ln2gR9M06l5
	 5Fj+qZ/b1+cWUZalnDcPSgu0WhsKD4KviSxHwbpq6LotvQ0gqvYnnMHibfxayEgL0m
	 +4yCrQYXhIMutHLj1fVt8z9j+FHl2WE4PwSRIQWxXV7f2YqvKkFdR8Rh02Oov3A/ik
	 lsDer8uWnVSbBzLLlzjH9lks5tJGdhd4H3EwnnwarElt6fs/Qt4Nhd6Wz2seCCrXbT
	 pmoogTrr1LWqpk69c5N2lvbxdbtP+AaLuiwpe6Hz0PANr0sqqOtFrD09+d8Xw0O6Nh
	 7auzddWnKNAKQ==
Date: Fri, 11 Dec 2026 15:18:00 +0000
To: "paul@paul-moore.com" <paul@paul-moore.com>
From: contectforbusiness@proton.me
Cc: "stephen.smalley.work@gmail.com" <stephen.smalley.work@gmail.com>, "omosnacek@gmail.com" <omosnacek@gmail.com>, "selinux@vger.kernel.org" <selinux@vger.kernel.org>, "linux-kernel@vger.kernel.org" <linux-kernel@vger.kernel.org>
Subject: [PATCH] selinux: fix memory leak on policydb_read() size_check failure
Message-ID: <y7v06k2ZzX85teLSny6awJkSgJCJ9BSXWXChAp-tH0uoNVWiZX_QgwfUDWSYVwNCuKSGVhjwWspDMqKGupT1VzTYJftzxgr2El0FuP56DDE=@proton.me>
Feedback-ID: 147676893:user:proton
X-Pm-Message-ID: 81ad611884e78b00577ed57eb0af872d94459d09
X-Mailing-List: selinux@vger.kernel.org
List-Id: <selinux.vger.kernel.org>
List-Post: <mailto:selinux@vger.kernel.org>
List-Help: <mailto:selinux+help@vger.kernel.org>
List-Subscribe: <mailto:selinux+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:selinux+unsubscribe@vger.kernel.org>
List-Owner: <mailto:selinux+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable

Three error paths in the symbol-table loop of policydb_read()
jump to "out" instead of "bad" on failure: the size_check()
on nel, symtab_init() and roles_init(). Every other failure
in the function goes to "bad", including the analogous
role-transition size_check() just below and every read_f[]()
failure inside the loop body.

Jumping to "out" returns without calling policydb_destroy(),
so everything allocated so far -- the symbol tables (htables,
entries, keys and datums, including nested structures) built
in earlier iterations, the current table when roles_init()
fails, and any pre-loop ebitmaps -- is leaked. The caller,
security_load_policy(), frees only the sidtab and the
policydb container on this path, and the policydb is
embedded in that container, so all of those allocations are
orphaned. Repeated malformed policy loads therefore leak
kernel memory without bound, roughly 66 bytes per attempt
for a single valid commons entry.

Route all three failures to "bad" instead. This is safe at
each site:

* size_check(): symtab[i] has not been initialised yet for
  this iteration; earlier tables are complete and
  destroyable.
* symtab_init(): hashtab_init() zeroes nel/size/htable
  before allocating and leaves htable =3D=3D NULL and size =3D=3D 0
  on -ENOMEM, which hashtab_destroy() handles.
* roles_init(): it frees its own key and role datum on
  failure and inserts nothing on failure; symtab_init() has
  already allocated the roles htable, which
  policydb_destroy() then frees.

In all three cases rtk and rtd are still NULL (initialised
so at function entry and first allocated only after the
loop), so the kfree(rtk)/kfree(rtd) in "bad:" are no-ops.
"bad:" is already the error label used at the top of this
function with a fully zeroed policydb, so destroying the
partially built one here follows the existing design. This
is the same class of load-error-path leak accepted for MLS
range category bitmaps in range_read() in Dec 2026, except
that here cleanup is already centralised in
policydb_destroy(), so only the jump targets change.

Testing: reproduced in QEMU (GitHub Actions run
https://github.com/thisisforlearn/kproof/actions/runs/48776777043):
100 single-write loads of a crafted 65-byte policy (valid
commons entry, then classes nel=3D0x10000000 failing
size_check) each return -EINVAL; on the unpatched kernel
kmemleak reports the leaked policydb allocations
(common_read/str_read/hashtab_init + policydb_read stacks),
with the fix there are no predicted-site hits and the
-EINVAL result is preserved. checkpatch --strict: 0 errors.
Harness: https://github.com/thisisforlearn/kproof

Fixes: 9f515660c829 ("selinux: check length fields in policies")
Signed-off-by: Vaibhav Agarwal <contectforbusiness@proton.me>
---
 security/selinux/ss/policydb.c | 6 ++++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/security/selinux/ss/policydb.c b/security/selinux/ss/policydb.=
c
index fe0c079..7f90960 100644
--- a/security/selinux/ss/policydb.c
+++ b/security/selinux/ss/policydb.c
@@ -3021,16 +3021,16 @@ int policydb_read(struct policydb *p, struct policy=
_file *fp)
=09=09 */
 =09=09rc =3D size_check(4 * sizeof(u32), nel, fp);
 =09=09if (rc)
-=09=09=09goto out;
+=09=09=09goto bad;
=20
 =09=09rc =3D symtab_init(&p->symtab[i], nel);
 =09=09if (rc)
-=09=09=09goto out;
+=09=09=09goto bad;
=20
 =09=09if (i =3D=3D SYM_ROLES) {
 =09=09=09rc =3D roles_init(p);
 =09=09=09if (rc)
-=09=09=09=09goto out;
+=09=09=09=09goto bad;
 =09=09}
=20
 =09=09for (j =3D 0; j < nel; j++) {
