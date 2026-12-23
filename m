Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.70.43.167
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798038767;
	b=mAfwfvXXIUNxEC2ep+wbWKYg8v2jNJk9ugI7h+zGAAOsq+meFvFWJ1VdWTZ04ZaqM9nn
	 DKbK8Qf4T4M6x+ey3QNns0CIyGJlC0Qvrw1ES2hNxrm8XLazTRSQFqxP8A1hhWEcmMd4d
	 Cnct7FhGd3SngO5ua4dfF/xxB7atFFOPtSu3uAhoxxmWYvx07irhTjEJ9Nmj/IFQvdNuD
	 fkPc6CET5y40qqrHtQtfcQV75AlJ12FjjzIKYDrQFF+8c702bdPzs21OPa4/VVC7pnGDA
	 wBMlkUbjmx6HyPkAbgjvnygeLnJQGko5b3cTab2jjp1Cyl8xPGrcHVtsj8n7bnyjibA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798038767;
	h=DMARC-Filter:DKIM-Signature:Date:To:From:Cc:Subject:Message-ID:
	 In-Reply-To:References:Feedback-ID:X-Pm-Message-ID:MIME-Version:
	 Content-Type:Content-Transfer-Encoding;
	bh=vQoe81Xrrce3S9/KKhT2O+ZKuZMz0XZMv9jOPTBzvvQ=;
	b=hOlwH/xvucxdYaRUHGXFMbjqblUOGnHgbCz6BP7Vzy7z8C0kRLMlZkP1VLyF+zbQ4FSd
	 x780alBLz54QWe7QJDDXD16iTQe0bffS9QPZO1I5U6L32CXPN9pqhxAfrFBiFje7gqTtE
	 I9IPUTaroQUfAonfRkJC/G4ElECcpRoeYoni4LZN4UIGyGyizWnoZpXbgrdxJ1bpfiNH7
	 NLeynQfcE6PT9xvtudQkOZIlBRu1ynrFtNENgnA5vtXdV4UeiCprMfHa6BdYqu3reBP+t
	 yxVy+INLiwhapkWisr076K75vPXlIcUcqD0//KAUwr23JeVDL1B2sTQ0ZGnUkA/IjIA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=proton.me;
	spf=pass smtp.mailfrom=proton.me;
	dkim=pass header.d=proton.me header.i=@proton.me header.a=rsa-sha256 header.s=protonmail2 header.b="Ya7DdB/V";
	arc=none smtp.remote-ip=185.70.43.167
Received: from mail-43167.protonmail.ch (mail-43167.protonmail.ch [185.70.43.167])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C8FDB606A31A;
	Wed, 23 Dec 2026 15:12:45 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C8FDB606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=proton.me
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=proton.me
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=proton.me header.i=@proton.me header.a=rsa-sha256 header.s=protonmail2 header.b=Ya7DdB/V
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=proton.me;
	s=protonmail2; t=1798038754; x=1798297954;
	bh=vQoe81Xrrce3S9/KKhT2O+ZKuZMz0XZMv9jOPTBzvvQ=;
	h=Date:To:From:Cc:Subject:Message-ID:In-Reply-To:References:
	 Feedback-ID:From:To:Cc:Date:Subject:Reply-To:Feedback-ID:
	 Message-ID:BIMI-Selector;
	b=Ya7DdB/VKa7F9TvIwc2Z6vP2pIh6kaOz7i4q6kFCITBVy3HbTHX8xPeTbJ6x0J8tK
	 /gJz1eAoru3okofleG+VFI5QENNvJ8RnzlUWgc02XWlaOZZr/zQZ6nBgmZNfttx0Lo
	 wu3oooXjNgj6xFyzXLAWWN0r+czB2jF1hr2v/PxdK9xdLNDxFyAQnOFgJSq3CzXP+U
	 HY8M95gx1cXmjPKRXQdSsZ9rIA2t3zj/OQ/2aqvDfADnpSPy4LQ+w+gdCLAfGRtxCG
	 9stil+vleZqV+XMMxXv2r4CNFOoyK77qjH6nlzXnvHl9r6AN37Uwo4g0384ABiru2p
	 J4p4u4zvtua9A==
Date: Wed, 23 Dec 2026 15:12:28 +0000
To: Stephen Smalley <stephen.smalley.work@gmail.com>, "paul@paul-moore.com" <paul@paul-moore.com>
From: vaibhav agarwal <contectforbusiness@proton.me>
Cc: "omosnacek@gmail.com" <omosnacek@gmail.com>, "selinux@vger.kernel.org" <selinux@vger.kernel.org>, "linux-kernel@vger.kernel.org" <linux-kernel@vger.kernel.org>
Subject: ping: [PATCH v2] selinux: fix memory leak on early failures in  policydb_read()
Message-ID: <SDI4njJ3pOCDwW2UEt9i7R6LvvzF6-0E5dWunGHVAMFHIhhERolHmn2ZuM0MonCiRZjQUyLjX1TMs5d9y8SOs5NygKK9UCVejb84MQRQIYI=@proton.me>
In-Reply-To: <1mW6X0tPNm96HEZ6fqir_qxHi_C1uDySQ3V03u8turnxqzoVITBt7yfZjr9F6Ry5miS2Lxfy2uXIpoJF_mn1DBLYWPSJD2MoxKBMzCtjQp4=@proton.me>
References: <1mW6X0tPNm96HEZ6fqir_qxHi_C1uDySQ3V03u8turnxqzoVITBt7yfZjr9F6Ry5miS2Lxfy2uXIpoJF_mn1DBLYWPSJD2MoxKBMzCtjQp4=@proton.me>
Feedback-ID: 147676893:user:proton
X-Pm-Message-ID: 7f0dc4e2db32c5e6c9ec8dae9f1ced011be96e73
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

Is there anything wrong with this, or do you need any help? It's been some =
time since I received a reply. I know you all are busy with the holidays an=
d work, and I also just want to say happy holidays to all of you. I love al=
l the work that you put into maintaining the kernel that the world relies o=
n
-------- Original Message --------
On Friday, 12/18/26 at 12:34 vaibhav agarwal <contectforbusiness@proton.me>=
 wrote:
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

 =09=09rc =3D symtab_init(&p->symtab[i], nel);
 =09=09if (rc)
-=09=09=09goto out;
+=09=09=09goto bad;

 =09=09if (i =3D=3D SYM_ROLES) {
 =09=09=09rc =3D roles_init(p);
 =09=09=09if (rc)
-=09=09=09=09goto out;
+=09=09=09=09goto bad;
 =09=09}

 =09=09for (j =3D 0; j < nel; j++) {
--
2.43.0
