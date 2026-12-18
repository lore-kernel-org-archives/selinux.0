Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=109.224.244.26
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797577461;
	b=z+xhccwHM96nVrRjzyVq3vl6cBAxMFC+2Sf/mu7NuH27yqkFyL1WyMP51Ef1v21vXfWX
	 cxWYhdg1TM9KoqdrUjAjWrKuY0QMom8QtVuxPM1XGXqy+GJrjfyzZ0lnF9KctsKLN/J/0
	 DnhtN3PlQ5qeASyD0GJZJEwXHSFlhXi3rXMVDkpomTf3PAhPa2/hgqP7EMsHbYkCl9SNI
	 hYPMUhwpvzAkjMYZ6EuW226ZSxOMk09Xp35lfIIlFtNus2GlrMwwQsXJV+uDOB5P7NIPu
	 rg48ZyOHVliQfBAzo1tcQOgOq0r48/vyuXlgehlvRd/YyhX9323EoI2xc+fIs04XB4A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797577461;
	h=DMARC-Filter:DKIM-Signature:Date:To:From:Cc:Subject:Message-ID:
	 Feedback-ID:X-Pm-Message-ID:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=HsvcQ0jJWRjZmwuy2YDk1wPD9/QC9GAYaqimloUYZa4=;
	b=RwijL8q4b0fcewyINX1SX+zyz+KHJ7dTlYNqbLcDZ6yM5ZnUBiM4I9mtsymoy/HwJQ+M
	 NJH/T2NRXjGA1CULzuecSNmVR65ewJ0aRIJjOKuqoWSNoI1DavP49LVLh1ng3nSEmjq7K
	 2iFw4IP9VYcSAYipw9qiuoNPNRzhE513xMtRuMr9QLrppJT4kT7KFmFz3qixyG+oZ9pMG
	 x/Gh0lX3x5/Wa96WGRqcdG8G3dERCdh1iu28/ITtKh6dPEYQT6f14YHN3GOyDU70Ln1dg
	 2w/B9AHYHqriFGVF3xy2/cqV9toibnfTcWxiIQmHyK9hIZl7T14gwrqCOhJK9XJxcaA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=proton.me;
	spf=pass smtp.mailfrom=proton.me;
	dkim=pass header.d=proton.me header.i=@proton.me header.a=rsa-sha256 header.s=protonmail2 header.b=rQJ6WvcP;
	arc=none smtp.remote-ip=109.224.244.26
Received: from mail-24426.protonmail.ch (mail-24426.protonmail.ch [109.224.244.26])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 55778606A32D
	for <selinux@vger.kernel.org>; Fri, 18 Dec 2026 07:04:20 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 55778606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=proton.me
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=proton.me
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=proton.me header.i=@proton.me header.a=rsa-sha256 header.s=protonmail2 header.b=rQJ6WvcP
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=proton.me;
	s=protonmail2; t=1797577448; x=1797836648;
	bh=HsvcQ0jJWRjZmwuy2YDk1wPD9/QC9GAYaqimloUYZa4=;
	h=Date:To:From:Cc:Subject:Message-ID:Feedback-ID:From:To:Cc:Date:
	 Subject:Reply-To:Feedback-ID:Message-ID:BIMI-Selector;
	b=rQJ6WvcPE+lo+bRV3CgCn9oLkGOqtnnC/kuqc5FTlBPUFRswn3QI///WyYQBzBnGg
	 jePHzLptSLTj6QMQLltSxB4Ielyqr6Ye6QQb3ntaDW0KhuvjXfQTjgLlPOfUOqgMoC
	 Tuv0MeXtKrUnPrug4uxqSg/a8vQSd5oTFqu04BTqVbEBTvSUt9aFCP5zI5yatbPqlb
	 arhMcL3XdAwXkNAClhgOROaHUlrwb+dRUZua9ckZQ8zq+X6xtwB+KcwiUGI8S2r4ra
	 KTwogeMcd4QcRX8RtLuV2+5c8dPhrVF3aj2etOWSC4tfP7X9OXFeeUhn5u5fgtscQ+
	 9MeRCn4AC3JmQ==
Date: Fri, 18 Dec 2026 07:04:02 +0000
To: Stephen Smalley <stephen.smalley.work@gmail.com>, "paul@paul-moore.com" <paul@paul-moore.com>
From: vaibhav agarwal <contectforbusiness@proton.me>
Cc: "omosnacek@gmail.com" <omosnacek@gmail.com>, "selinux@vger.kernel.org" <selinux@vger.kernel.org>, "linux-kernel@vger.kernel.org" <linux-kernel@vger.kernel.org>
Subject: [PATCH v2] selinux: fix memory leak on early failures in  policydb_read()
Message-ID: <1mW6X0tPNm96HEZ6fqir_qxHi_C1uDySQ3V03u8turnxqzoVITBt7yfZjr9F6Ry5miS2Lxfy2uXIpoJF_mn1DBLYWPSJD2MoxKBMzCtjQp4=@proton.me>
Feedback-ID: 147676893:user:proton
X-Pm-Message-ID: bcfd9a292e2a743e6a446204d599b59f63fcc117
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

From: Vaibhav Agarwal <contectforbusiness@proton.me>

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
partially built one here follows the existing design.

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
Fixes: e0ac568de1fa ("selinux: reduce the use of hard-coded hash sizes")
Signed-off-by: Vaibhav Agarwal <contectforbusiness@proton.me>
Acked-by: Stephen Smalley <stephen.smalley.work@gmail.com>
---
Changes in v2:
- Add explicit From: header to match Signed-off-by.
- Add Acked-by from Stephen Smalley.
- Add Fixes: e0ac568de1fa for the symtab_init()/roles_init() paths.
- Link to v1: https://lore.kernel.org/selinux/xNs8NpObr1ypcNaYPpxh6nN48YLbk=
qoPMwsBTEfkd8I0GTDXHmNfZvWqLn-31juVxTNz1J-p7YjAN3O08czPQFR_aYo1OFT0bWO4D6be=
4G4=3D@proton.me/

 security/selinux/ss/policydb.c | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/security/selinux/ss/policydb.c b/security/selinux/ss/policydb.=
c
index fe0c0792583f8..7f90960a4a6e1 100644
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
--=20
2.43.0
