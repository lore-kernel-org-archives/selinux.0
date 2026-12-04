Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=125.209.209.78
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796413847;
	b=fd2J6WnFMAVHyWIsFbBsFxTQu8AVetuVw44yUuISsZ8Drqt8TjOAQgeoMMYMXgTnOoJ0
	 S+ax25safgnGO5461OZl+ds9PJvlD46Goi2QzEBltXK/SiHWuVhwieH3M9I1/VsKcV58D
	 Oe/5sR/rIaKyNAmfZuqbPWklZUrtcujLh11vl/gHtRpY6HcrB3IbD9x226wR8NumDCf+I
	 KfCG8JJjTew62bGxJvYFVp0NSbY3MMzYgXWE1RYXXSta1XFQsFVNZyodY+KvxGQf8uHtm
	 GP3umzvrCK9//ZKlwOE1CKeVH5UbTLi52G0Te4UGKmQ6IghMNjBC83qfDJFqYtwIxPA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796413847;
	h=DMARC-Filter:DKIM-Signature:X-Originating-IP:Received:DKIM-Signature:
	 X-Session-ID:X-Originating-IP:X-Works-Send-Opt:X-Works-Smtp-Source:
	 Received:From:To:Cc:Subject:Date:Message-ID:MIME-Version:
	 Content-Transfer-Encoding;
	bh=9scSNeFbYC6Yfnm2Bo2p1yQvLwrTgklHMx9RnMqNBuk=;
	b=x4XNQPKZr0udTHpTmHoIvR0G8GJr6NZBXcXkP7g+1rftnCwE0yxefJ+Hvs+ZEvmST4rv
	 z8X4UG2J8jy8pi1ALhdTf+Gk8Rs8tfpVjcGdQ0inYCvpNfv8a9fol4m4YCbmkJezTTSRg
	 zuiSRpFMIjVV79t6nb1v9a9CP09EJl5D49riCbVFcZpjG1k8XWBrEMpL1NYAkTdP7Gc32
	 PJVD0iO+u47LL4kDtWOOyjt2C4xYHygkIEJD+F70iZrwVDFis6+1NpaqE/w7zCjQIgdR5
	 ySa0uesHxJME1cBXuLi7Y2i5cZdpHMXOAm0ow0ql0zm9tH57n3ZI/EvY3o1HgevUBYQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=skku.edu;
	spf=pass smtp.mailfrom=skku.edu;
	dkim=pass header.d=worksmobile.com header.i=@worksmobile.com header.a=rsa-sha256 header.s=s20171120 header.b=NLXqrSLy;
	dkim=pass header.d=skku.edu header.i=@skku.edu header.a=rsa-sha256 header.s=naverworks header.b=k5nhrPKv;
	arc=none smtp.remote-ip=125.209.209.78
Received: from cvsmtppost105.wmail.worksmobile.com (cvsmtppost105.wmail.worksmobile.com [125.209.209.78])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DA1CE606A32D
	for <selinux@vger.kernel.org>; Fri,  4 Dec 2026 19:50:45 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DA1CE606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=skku.edu
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=skku.edu
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=worksmobile.com header.i=@worksmobile.com header.a=rsa-sha256 header.s=s20171120 header.b=NLXqrSLy;
	dkim=pass (2048-bit key) header.d=skku.edu header.i=@skku.edu header.a=rsa-sha256 header.s=naverworks header.b=k5nhrPKv
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=worksmobile.com;
	s=s20171120; t=1796413838;
	bh=7ovsWC6y3xaxGQQ58KTDWCxE3Vz8oKdepUVbOv8bvE0=;
	h=From:To:Subject:Date:Message-ID:From:Subject:Feedback-ID:
	 X-Works-Security;
	b=NLXqrSLyP7xJ1EkI38z0ufj/f5Fo28z2jSacCYxgmyxd9MHgZhCfr0OYzY0pfFaVZ
	 UEuhu4bUfWyRXfbiD7XIozOGQ5B3qMyUShENWzF1GXsBqhiqcUy1XUeUZG23ADjqS9
	 YQeLyX/g+CXHd/vBusL1geKUv7Tipr4+ELYiAh4d0qIzFlqnEkrIJxycnXZ52I1P/D
	 xuh0pKNpWbOEGFW9E3DTHeYGgBWwMGZ3lyYXqMnp0ODKvg7ql3+RkRK1lnrygw7/cT
	 cdLdMCOitsAdiTcbpLUkFs6EiX1S931M3GJNOTT2x0VSyK0bgCEXBsZa/V+HM9NgVv
	 NGTdYf7f7Qu/Q==
Received: from kr1-hmac-real-2 ([10.174.201.129])
  by cvsmtppost105.wmail.worksmobile.com with ESMTP id TWi9q5eYRo6HdiMQU69LaQ
  for <selinux@vger.kernel.org>;
  Fri, 04 Dec 2026 19:50:38 -0000
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=skku.edu; s=naverworks;
	t=1796413838; bh=7ovsWC6y3xaxGQQ58KTDWCxE3Vz8oKdepUVbOv8bvE0=;
	h=From:To:Subject:Date:Message-ID:From:Subject:Feedback-ID:
	 X-Works-Security;
	b=k5nhrPKvsyI0KKCYkTbEzGDZxLtWUjdjIXUR7SGN2l5xRoq8IAtllyClZWyF8bcCr
	 IqiNr5DZTV4vb/pQ1/3frrByVJKHmjQPypMEQ821xNAogbGaY2GEEErH6fVQu4SijI
	 ljAEYtx3YYrFYQkWzbEDTMHVFpqSNoeoVvMfoY5tpnfF47WCErtmMwcZio0mghQIQy
	 qGpv1xOyDPJgo9QK+IANQeOOb68t7xzE+0pMCLIrYt22fLqujC9lXcMskJzqynZ2rK
	 FIB+Ox0n4flHHu7ivYov63LHDRr51dmTihxbHOtqvQfM7/vm0SITpK10LccCPi3BdB
	 1q2NRE8lLpwAw==
X-Session-ID: Wdon+94yS1KXvWAwknI3Jw
X-Works-Send-Opt: w/nXFqgmKAKmKAFYKqMqKA2mFAurjAumKAgmKxEmKqK/aAtwaBmmjAkYKxM/axKmKo2rFBwYjAg=
X-Works-Smtp-Source: VZY/KqMlFqJZ+HmXKqtw+6E=
Received: from d4082dd914b5.tail196be.ts.net ([115.145.173.180])
  by cvnsmtp103.wmail.worksmobile.com with ESMTP id Wdon+94yS1KXvWAwknI3Jw
  for <multiple recipients>
  (version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384);
  Fri, 04 Dec 2026 19:50:37 -0000
From: Kyuwon Cho <kyuwon.cho@skku.edu>
To: Paul Moore <paul@paul-moore.com>,
	Stephen Smalley <stephen.smalley.work@gmail.com>
Cc: =?UTF-8?q?Ondrej=20Mosn=C3=A1=C4=8Dek?= <omosnacek@gmail.com>,
	sashiko-reviews@lists.linux.dev,
	selinux@vger.kernel.org
Subject: [PATCH v4] selinux: validate primary symbol count when loading policy
Date: Sat,  5 Dec 2026 04:50:37 +0900
Message-ID: <179641334208.1696188.13639506462697032325@skku.edu>
X-Mailing-List: selinux@vger.kernel.org
List-Id: <selinux.vger.kernel.org>
List-Post: <mailto:selinux@vger.kernel.org>
List-Help: <mailto:selinux+help@vger.kernel.org>
List-Subscribe: <mailto:selinux+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:selinux+unsubscribe@vger.kernel.org>
List-Owner: <mailto:selinux+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

policydb_read() trusts each symbol table's primary count independently
of its serialized entries. A malformed policy can therefore request
oversized policy index arrays and trigger allocator warnings.

Bound each count by the remaining policy size where the format guarantees
at least a u32 of serialized data for every primary value. Exempt the type
table before POLICYDB_VERSION_AVTAB because type attributes contribute to
nprim but only version 20 and later serialize a type-attribute bitmap for
every value. Exempt the role table at every version because role attributes
contribute to nprim but are never serialized in kernel policies.

Since class values are represented by u16, also reject a class primary
count above U16_MAX before it reaches the later GFP_ATOMIC class-array
allocation.

The input-size bound can still permit large arrays when the policy contains
padding. Allocate all policy index arrays with kvzalloc and __GFP_NOWARN,
allowing an unreasonable request to fail quietly without requiring
physically contiguous memory.

Fixes: 1da177e4c3f4 ("Linux-2.6.12-rc2")
Signed-off-by: Kyuwon Cho <kyuwon.cho@skku.edu>
---
Changes in v4:
- Keep the type-table gate at POLICYDB_VERSION_AVTAB per Stephen
  Smalley's correction:
  https://lore.kernel.org/all/CAEjxPJ7m4bFz3rFzixntHU2ZXMLApU3rYrUbPebFu9jQc5sR7w@mail.gmail.com/
- Exclude role counts from the size bound after Stephen pointed out a
  valid small v35 policy with two concrete roles and 1024 role attributes.
- Cap the primary class count at U16_MAX. This addresses the Sashiko AI
  review Stephen pointed to:
  https://lore.kernel.org/all/sashiko-outbox-249131@kernel.org/

v3: https://lore.kernel.org/all/179633283854.20472.2166041983398323812@skku.edu/
v2: https://lore.kernel.org/all/179632334562.3849443.7476539692307740906@skku.edu/
v1: https://lore.kernel.org/all/179621430413.2669974.16944159499886043558@skku.edu/

The issue was found by an LLM-guided test generator that we are
developing as a research prototype.

The patch was tested in KVM with valid v15, v23, and v35 policies, the
v35 role-attribute case, malformed type-count policies, and an oversized
class-count policy.

A reproducer is available on request.

 security/selinux/ss/conditional.c | 16 ++++++-----
 security/selinux/ss/policydb.c    | 45 ++++++++++++++++++++++---------
 2 files changed, 42 insertions(+), 19 deletions(-)

diff --git a/security/selinux/ss/conditional.c b/security/selinux/ss/conditional.c
index 2956dd7edea7..23928eb63120 100644
--- a/security/selinux/ss/conditional.c
+++ b/security/selinux/ss/conditional.c
@@ -158,16 +158,17 @@ static void cond_list_destroy(struct policydb *p)
 
 void cond_policydb_destroy(struct policydb *p)
 {
-	kfree(p->bool_val_to_struct);
+	kvfree(p->bool_val_to_struct);
 	avtab_destroy(&p->te_cond_avtab);
 	cond_list_destroy(p);
 }
 
 int cond_init_bool_indexes(struct policydb *p)
 {
-	kfree(p->bool_val_to_struct);
-	p->bool_val_to_struct = kzalloc_objs(*p->bool_val_to_struct,
-					     p->p_bools.nprim);
+	kvfree(p->bool_val_to_struct);
+	p->bool_val_to_struct = kvzalloc_objs(*p->bool_val_to_struct,
+					      p->p_bools.nprim,
+					      GFP_KERNEL | __GFP_NOWARN);
 	if (!p->bool_val_to_struct)
 		return -ENOMEM;
 
@@ -722,15 +723,16 @@ static int duplicate_policydb_bools(struct policydb *newdb,
 	struct cond_bool_datum **cond_bool_array;
 	int rc;
 
-	cond_bool_array = kzalloc_objs(*orig->bool_val_to_struct,
-				       orig->p_bools.nprim);
+	cond_bool_array = kvzalloc_objs(*orig->bool_val_to_struct,
+					orig->p_bools.nprim,
+					GFP_KERNEL | __GFP_NOWARN);
 	if (!cond_bool_array)
 		return -ENOMEM;
 
 	rc = hashtab_duplicate(&newdb->p_bools.table, &orig->p_bools.table,
 			       cond_bools_copy, cond_bools_destroy, NULL);
 	if (rc) {
-		kfree(cond_bool_array);
+		kvfree(cond_bool_array);
 		return -ENOMEM;
 	}
 
diff --git a/security/selinux/ss/policydb.c b/security/selinux/ss/policydb.c
index fe0c0792583f..ecbd85e58521 100644
--- a/security/selinux/ss/policydb.c
+++ b/security/selinux/ss/policydb.c
@@ -837,23 +837,27 @@ static int policydb_index(struct policydb *p)
 
 	symtab_hash_eval(p->symtab);
 
-	p->class_val_to_struct = kzalloc_objs(*p->class_val_to_struct,
-					      p->p_classes.nprim);
+	p->class_val_to_struct = kvzalloc_objs(*p->class_val_to_struct,
+					       p->p_classes.nprim,
+					       GFP_KERNEL | __GFP_NOWARN);
 	if (!p->class_val_to_struct)
 		return -ENOMEM;
 
-	p->role_val_to_struct = kzalloc_objs(*p->role_val_to_struct,
-					     p->p_roles.nprim);
+	p->role_val_to_struct = kvzalloc_objs(*p->role_val_to_struct,
+					      p->p_roles.nprim,
+					      GFP_KERNEL | __GFP_NOWARN);
 	if (!p->role_val_to_struct)
 		return -ENOMEM;
 
-	p->user_val_to_struct = kzalloc_objs(*p->user_val_to_struct,
-					     p->p_users.nprim);
+	p->user_val_to_struct = kvzalloc_objs(*p->user_val_to_struct,
+					      p->p_users.nprim,
+					      GFP_KERNEL | __GFP_NOWARN);
 	if (!p->user_val_to_struct)
 		return -ENOMEM;
 
 	p->type_val_to_struct = kvzalloc_objs(*p->type_val_to_struct,
-					      p->p_types.nprim);
+					      p->p_types.nprim,
+					      GFP_KERNEL | __GFP_NOWARN);
 	if (!p->type_val_to_struct)
 		return -ENOMEM;
 
@@ -863,7 +867,8 @@ static int policydb_index(struct policydb *p)
 
 	for (i = 0; i < SYM_NUM; i++) {
 		p->sym_val_to_name[i] = kvcalloc(p->symtab[i].nprim,
-						 sizeof(char *), GFP_KERNEL);
+						 sizeof(char *),
+						 GFP_KERNEL | __GFP_NOWARN);
 		if (!p->sym_val_to_name[i])
 			return -ENOMEM;
 
@@ -944,9 +949,9 @@ void policydb_destroy(struct policydb *p)
 	for (i = 0; i < SYM_NUM; i++)
 		kvfree(p->sym_val_to_name[i]);
 
-	kfree(p->class_val_to_struct);
-	kfree(p->role_val_to_struct);
-	kfree(p->user_val_to_struct);
+	kvfree(p->class_val_to_struct);
+	kvfree(p->role_val_to_struct);
+	kvfree(p->user_val_to_struct);
 	kvfree(p->type_val_to_struct);
 
 	avtab_destroy(&p->te_avtab);
@@ -3015,6 +3020,21 @@ int policydb_read(struct policydb *p, struct policy_file *fp)
 			goto bad;
 		nprim = le32_to_cpu(buf[0]);
 		nel = le32_to_cpu(buf[1]);
+		if (i == SYM_CLASSES && nprim > U16_MAX) {
+			pr_err("SELinux:  class table has an invalid primary symbol count %u\n",
+			       nprim);
+			goto bad;
+		}
+		if (i != SYM_ROLES &&
+		    (i != SYM_TYPES ||
+		     p->policyvers >= POLICYDB_VERSION_AVTAB)) {
+			rc = size_check(sizeof(u32), nprim, fp);
+			if (rc) {
+				pr_err("SELinux:  symbol table %u has an invalid primary symbol count %u\n",
+				       i, nprim);
+				goto bad;
+			}
+		}
 
 		/* every read_f() implementation reads at least 128 bytes
 		 * for any valid entry
@@ -3184,7 +3204,8 @@ int policydb_read(struct policydb *p, struct policy_file *fp)
 
 	rc = -ENOMEM;
 	p->type_attr_map_array = kvzalloc_objs(*p->type_attr_map_array,
-					       p->p_types.nprim);
+					       p->p_types.nprim,
+					       GFP_KERNEL | __GFP_NOWARN);
 	if (!p->type_attr_map_array)
 		goto bad;
 
-- 
2.43.0

