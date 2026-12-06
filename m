Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=125.209.209.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796532468;
	b=hm4ezw6AbDN+ieosSbn572DDPasVQwCLs0jQkwQuVmmMLZCfeiYSTVRNrikBNWBlU7bM
	 V33RwoZK806RPn1IB9glDDFNDJV7+SO5gk8ISEVH18g6jI0Jzk1Z1sUfpJX7rzxas0rh+
	 9Q8SUvM3HZQNQQW5K95rQGMXGOTHFPyYRcyaaqSXCOcb04Hc7eY5MJuE17JvHlOMlVsxd
	 hr8Z++gGEMOvkjH6njMs758Tfe0GtBd2vMDdSTMYBsvFdUp30wuqyM4nmGI13hR93XiH0
	 0/79u3RY5jRBOEWQQypSJNzNsii278SB/275V//tcG2BOnRNe61V8Vg3N8P4eWPeo0A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796532468;
	h=DMARC-Filter:DKIM-Signature:X-Originating-IP:Received:DKIM-Signature:
	 X-Session-ID:X-Originating-IP:X-Works-Send-Opt:X-Works-Smtp-Source:
	 Received:From:To:Cc:Subject:Date:Message-ID:MIME-Version:
	 Content-Transfer-Encoding;
	bh=oRkPTV6vbl/3oQjbt0+xzr8aEx2tFEuX/ouAcvR17sA=;
	b=C9OIJ3jWwrVCJlaMDHjS4mIcuv48x/2fgnX8dDykh5pOXMvvodDo/Ni+WG93i76+CxRo
	 gcrgYM3dwFALkujvHTTN7l5/lflLrFykYqRhvi5Pfp8C9RaLdpS7yr97Hlt8c/qiJxGxZ
	 OY39yzf5IGpxwWL0Ty/81dSteYY+vw5Eq/4afKh5k/2AFsrqo6jDMhWe4weJmtby6QENM
	 cQ5WxtIuYdYzN/cNF/L38VtJ9xrtan8tNPZc6Ptx9i69NY9g1HGBT/ZqtSNP32WABkzjj
	 z74ppq9hvFWaabBZOhqsakyiEy4QNqEsOfFhUUNM8MysdOexSAs1igWMpwkY2qFIKvw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=skku.edu;
	spf=pass smtp.mailfrom=skku.edu;
	dkim=pass header.d=worksmobile.com header.i=@worksmobile.com header.a=rsa-sha256 header.s=s20171120 header.b=lJPrGqq1;
	dkim=pass header.d=skku.edu header.i=@skku.edu header.a=rsa-sha256 header.s=naverworks header.b=ALBXXyCz;
	arc=none smtp.remote-ip=125.209.209.18
Received: from cvsmtppost103.wmail.worksmobile.com (cvsmtppost103.wmail.worksmobile.com [125.209.209.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5B0EA606A31F
	for <selinux@vger.kernel.org>; Sun,  6 Dec 2026 04:47:47 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5B0EA606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=skku.edu
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=skku.edu
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=worksmobile.com header.i=@worksmobile.com header.a=rsa-sha256 header.s=s20171120 header.b=lJPrGqq1;
	dkim=pass (2048-bit key) header.d=skku.edu header.i=@skku.edu header.a=rsa-sha256 header.s=naverworks header.b=ALBXXyCz
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=worksmobile.com;
	s=s20171120; t=1796532460;
	bh=nDqWCEaMGAYV0efP+1OOu1gSvGueQsJYk/rvza1Izxw=;
	h=From:To:Subject:Date:Message-ID:From:Subject:Feedback-ID:
	 X-Works-Security;
	b=lJPrGqq1SozFmBySyd6cPudNt5lIrFO3CTH7fqK3uDCzQuf1ppQtbu4EbQNTPDvqO
	 wQ9ZAAPJ9lb71Exp42/tDDs44z/RIHtfyI7yEijUqB8pTz46uE2yqAA5FI513bfhPi
	 gYY6b0OnKXCpApY2i5kI3ml/tQ+dB6dAWyQnNsYrfbeQLNSlFXiUYGo2EeeehuqEmY
	 9gheBCMoNflBzOAlEjHcupIFKXaRFdB5oovyenKDBQaLjLJvhqzYVgrl1wbnzUrpdA
	 tfqV28hOXprIkSs6eKwdyjXE9tCou4MxQfloujPl5rCu7AxAcsDoT41IAtfBLiRtUh
	 Ud4OcvHba526Q==
Received: from kr1-hmac-real-3 ([10.174.201.129])
  by cvsmtppost103.wmail.worksmobile.com with ESMTP id eUYcWdY8QtiqpyVya2IdXQ
  for <selinux@vger.kernel.org>;
  Sun, 06 Dec 2026 04:47:40 -0000
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=skku.edu; s=naverworks;
	t=1796532460; bh=nDqWCEaMGAYV0efP+1OOu1gSvGueQsJYk/rvza1Izxw=;
	h=From:To:Subject:Date:Message-ID:From:Subject:Feedback-ID:
	 X-Works-Security;
	b=ALBXXyCzh9T8n1tzXv51mlN6Xf5i0Jit9ZmgqNLrXCZI9P8SliA8cGPltMYgNqQn0
	 DcYPVDqS3YztseSw+EzUGW0lfagiwwmApwa9gHbhTuA2uYXz1i/CLcs6qdhz8T/W1o
	 Ud2TW5IjeDYZjPy6iD70LqFq1DIDGfemLsx4XU9R5iX/xkMtGHlARPFQ4lPKgVg92u
	 PO+VbXCm+1Wt3vScAmvxNONr9wrUG16u7iyUn9V1hTd9Ig2MMuhgR4Poj/NHzzHK/P
	 XCNTt1PC5w+NW7zWzQOL4KnK3ylRWz6CZ97ueEFB1dj/4oAQ28u0v0rKF50Wz1lxVs
	 I25ZSxhLPzT+w==
X-Session-ID: aIC6i-wtQGipLLpCnVvmJw
X-Works-Send-Opt: w/nXFqgmKAKmKAFYKqMqKA2mFAurjAumKAgmKxEmKqK/aAtwaBmmjAkYKxM/axKmKo2rFBwYjAg=
X-Works-Smtp-Source: YZnmFxMlFqJZ+HmlFxgm+6E=
Received: from d4082dd914b5.tail196be.ts.net ([115.145.173.180])
  by cvnsmtp102.wmail.worksmobile.com with ESMTP id aIC6i-wtQGipLLpCnVvmJw
  for <multiple recipients>
  (version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384);
  Sun, 06 Dec 2026 04:47:39 -0000
From: Kyuwon Cho <kyuwon.cho@skku.edu>
To: Paul Moore <paul@paul-moore.com>,
	Stephen Smalley <stephen.smalley.work@gmail.com>
Cc: =?UTF-8?q?Ondrej=20Mosn=C3=A1=C4=8Dek?= <omosnacek@gmail.com>,
	sashiko-reviews@lists.linux.dev,
	selinux@vger.kernel.org
Subject: [PATCH v5] selinux: validate primary symbol count when loading policy
Date: Sun,  6 Dec 2026 13:47:39 +0900
Message-ID: <179643369147.1996725.5532974391711154788@skku.edu>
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
Changes in v5:
- Set rc to -EINVAL before rejecting an oversized class count. This
  addresses the Sashiko AI review:
  https://lore.kernel.org/all/sashiko-outbox-250600@kernel.org/

Changes in v4:
- Keep the type-table gate at POLICYDB_VERSION_AVTAB per Stephen
  Smalley's correction:
  https://lore.kernel.org/all/CAEjxPJ7m4bFz3rFzixntHU2ZXMLApU3rYrUbPebFu9jQc5sR7w@mail.gmail.com/
- Exclude role counts from the size bound after Stephen pointed out a
  valid small v35 policy with two concrete roles and 1024 role attributes.
- Cap the primary class count at U16_MAX. This addresses the Sashiko AI
  review Stephen pointed to:
  https://lore.kernel.org/all/sashiko-outbox-249131@kernel.org/

Changes in v3:
- Preserve valid v15-v19 policies whose type attributes are counted but not
  serialized (Sashiko review).
- Use non-contiguous, warning-suppressed allocations for policy index arrays
  that a padded image can still make large (Sashiko review).
- Rebase onto selinux next.

Changes in v2:
- Bound nprim by the remaining policy image instead of comparing it with
  nel, as suggested by the Sashiko review.
- Loaded versions 15, 20, 23, 24, 30, and 35 generated by both checkpolicy
  and secilc, as requested by Stephen Smalley.

v4: https://lore.kernel.org/all/179641334208.1696188.13639506462697032325@skku.edu/
v3: https://lore.kernel.org/all/179633283854.20472.2166041983398323812@skku.edu/
v2: https://lore.kernel.org/all/179632334562.3849443.7476539692307740906@skku.edu/
v1: https://lore.kernel.org/all/179621430413.2669974.16944159499886043558@skku.edu/

The issue was found by an LLM-guided test generator that we are
developing as a research prototype.

The patch was tested in KVM with valid v15, v23, and v35 policies, the
v35 role-attribute case, malformed type-count policies, and an oversized
class-count policy. The oversized class count returns EINVAL, and a valid
policy can be loaded afterward.

A reproducer is available on request.

 security/selinux/ss/conditional.c | 16 ++++++-----
 security/selinux/ss/policydb.c    | 46 +++++++++++++++++++++++--------
 2 files changed, 43 insertions(+), 19 deletions(-)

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
index fe0c0792583f..f3a975e71468 100644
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
@@ -3015,6 +3020,22 @@ int policydb_read(struct policydb *p, struct policy_file *fp)
 			goto bad;
 		nprim = le32_to_cpu(buf[0]);
 		nel = le32_to_cpu(buf[1]);
+		if (i == SYM_CLASSES && nprim > U16_MAX) {
+			pr_err("SELinux:  class table has an invalid primary symbol count %u\n",
+			       nprim);
+			rc = -EINVAL;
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
@@ -3184,7 +3205,8 @@ int policydb_read(struct policydb *p, struct policy_file *fp)
 
 	rc = -ENOMEM;
 	p->type_attr_map_array = kvzalloc_objs(*p->type_attr_map_array,
-					       p->p_types.nprim);
+					       p->p_types.nprim,
+					       GFP_KERNEL | __GFP_NOWARN);
 	if (!p->type_attr_map_array)
 		goto bad;
 
-- 
2.43.0

