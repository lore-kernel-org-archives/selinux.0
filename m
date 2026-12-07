Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=125.209.209.16
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796621671;
	b=a9Y0BCe9TtJVjje5tGCADgyNvc2maF8Uo79ZKS4jirCKq+Mh+qnxdc3lga4TPSANS1a/
	 9NgSDvkivf1MuZXUrzJB1hrud5gISgbYSF7iN/xe2eRkdFDaaJYVg/t1aDqXQhd/pMsV6
	 iEJ7Q2kbiuqP2+Ack5bjy7rji6Hoehp66FyftaGwFXk6vL2eNUQGRxCnJbgQS3FW1ruPe
	 NEpSBEw43KZKMlI+c62aeZ9waYMeNbon5RYGweA+O1lhM7tE22qgTTtbRKpWgKeETbHbJ
	 jy1w5kRBcJUmVXgZeN7jco8OjX/PRoonKR5MtCG5i8u3wD1nedEPOtneEAM0aWRaNQA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796621671;
	h=DMARC-Filter:DKIM-Signature:X-Originating-IP:Received:DKIM-Signature:
	 X-Session-ID:X-Originating-IP:X-Works-Send-Opt:X-Works-Smtp-Source:
	 Received:From:To:Cc:Subject:Date:Message-ID:MIME-Version:
	 Content-Transfer-Encoding;
	bh=iBIvFGokxbdZZa3IkZPiVwzIVFGdaKMbm8MqZjR8Ivo=;
	b=d1+2FVSr9SiomzbGArGO+WmvmRgkErUOESwSu7PdiF0WnyRUIUzb1dmJCV4YMl+DiXN9
	 YOT2Z+VBpTUln2yX7KT8bJdET8VmNg6m5lWMd6cezRBCD6XhRfGSYQmtYMa1Px2rnj5Tq
	 vZWWNsKGPfImheCyhGw7k8sQXkEQdjx832+fOfLf4wPtlyZExw87yiJbOt0xOawbos0tv
	 pnkvCT1THKncvUbl1oARw7OBl9fsPUuV2tJ9TfHtdr22NpvuoMh3dviu9lSC64BgJkVsW
	 gY3COjjoxi6ZwsA2TT520HXYUdPqM2eD5FfDKUiqtiWE0eJnioRSTfVyFgWdXxmgRSg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=skku.edu;
	spf=pass smtp.mailfrom=skku.edu;
	dkim=pass header.d=worksmobile.com header.i=@worksmobile.com header.a=rsa-sha256 header.s=s20171120 header.b=Q5GUUuM8;
	dkim=pass header.d=skku.edu header.i=@skku.edu header.a=rsa-sha256 header.s=naverworks header.b=fRDfcwfb;
	arc=none smtp.remote-ip=125.209.209.16
Received: from cvsmtppost104.wmail.worksmobile.com (cvsmtppost104.wmail.worksmobile.com [125.209.209.16])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id ABF20606A31F
	for <selinux@vger.kernel.org>; Mon,  7 Dec 2026 05:34:29 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org ABF20606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=skku.edu
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=skku.edu
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=worksmobile.com header.i=@worksmobile.com header.a=rsa-sha256 header.s=s20171120 header.b=Q5GUUuM8;
	dkim=pass (2048-bit key) header.d=skku.edu header.i=@skku.edu header.a=rsa-sha256 header.s=naverworks header.b=fRDfcwfb
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=worksmobile.com;
	s=s20171120; t=1796621661;
	bh=LKH56ZnV5smkvD2RJSzJbz6hpHLGYroSEjTLucKKSUM=;
	h=From:To:Subject:Date:Message-ID:From:Subject:Feedback-ID:
	 X-Works-Security;
	b=Q5GUUuM8LXmA6yte8nNJa5l8RWLQyXxTaRmFS+/2o3sSSJAKWugnEZ54r3cCcKt7/
	 QevicT+2fPcoKnkR/y67POu3Ur67CM6fDU5ROgYyPlqP1OdsefNEuROBOCE368GrKi
	 0HsTVPGvxja0JtG/HTb3txndRvCfuNzAy/DHUFT6Nven/RVg+sO3ndyP1uMcjIml77
	 hFqX2SR22QLCRlex1RQqYdiCz2CTVswO34+nRvCxKMTcBUZq6RhFFQaywDSxMHKHBa
	 HcW8qj5PZCdEx/PzweN6dO06B+iwRK8RTqGpqMQW+J1ADFRbhYJ5SpNXkCJWpsBI2m
	 FGE1xivsUlw5g==
Received: from kr1-hmac-real-4 ([10.174.201.129])
  by cvsmtppost104.wmail.worksmobile.com with ESMTP id BSb8-9EOQPW+K7Sedf57SQ
  for <selinux@vger.kernel.org>;
  Mon, 07 Dec 2026 05:34:21 -0000
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=skku.edu; s=naverworks;
	t=1796621661; bh=LKH56ZnV5smkvD2RJSzJbz6hpHLGYroSEjTLucKKSUM=;
	h=From:To:Subject:Date:Message-ID:From:Subject:Feedback-ID:
	 X-Works-Security;
	b=fRDfcwfbK8ml6mRVRLrSvYUpOUb11rADKrqusL9WXlF2+wQnbPDGjH9miw8p76KOl
	 BQRhj0EBEPi2sbaKnLmHhIS2qdkhKm3w9aYdAlI2VcrXvEV98UkY/SuFYXxVd7akkm
	 jVTGyrC175pwuW3CdNcTqNZRMteDv/XsILeyDs8QI51RmvjSTEn1SrwaaWTxzfggUx
	 WqGmywsuGe7319dSygWrzAQHyQzOyqAFhx6a822NRXE3FjfSfeVDEwkgJe3KyiE58G
	 A/g9xxnSOxOTxCtZz+l2qU1rJ8IPBsLQ3fwOV7JrBziO+5Dza0HNfACCF6RQ3vi6U1
	 CVOZFupA98HUQ==
X-Session-ID: SynD1LYXQ5m6CbD2p+Vzew
X-Works-Send-Opt: w/YXFqgmKAKmKAFYKqMqKA2mFAurjAumKAgmKxEmKqK/aAtwaBmmjApYKxM/axKmKo2rFBwYjAg=
X-Works-Smtp-Source: uqb/FxMlFqJZ+HmmFoUl+6E=
Received: from d4082dd914b5.tail196be.ts.net ([115.145.173.180])
  by cvnsmtp101.wmail.worksmobile.com with ESMTP id SynD1LYXQ5m6CbD2p+Vzew
  for <multiple recipients>
  (version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384);
  Mon, 07 Dec 2026 05:34:20 -0000
From: Kyuwon Cho <kyuwon.cho@skku.edu>
To: Paul Moore <paul@paul-moore.com>,
	Stephen Smalley <stephen.smalley.work@gmail.com>
Cc: =?UTF-8?q?Ondrej=20Mosn=C3=A1=C4=8Dek?= <omosnacek@gmail.com>,
	sashiko-reviews@lists.linux.dev,
	selinux@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH v6] selinux: validate primary symbol count when loading policy
Date: Mon,  7 Dec 2026 14:34:20 +0900
Message-ID: <179658091337.2387411.9246076824763501981@skku.edu>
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
padding. Allocate the bounded policy index arrays with kvzalloc and
__GFP_NOWARN, allowing an unreasonable request to fail quietly without
requiring physically contiguous memory. Keep role_val_to_struct on kzalloc
because role counts cannot be bounded by the policy size; this preserves
the existing KMALLOC_MAX_SIZE ceiling for the two role index arrays.

Fixes: 1da177e4c3f4 ("Linux-2.6.12-rc2")
Signed-off-by: Kyuwon Cho <kyuwon.cho@skku.edu>
---
Changes in v6:
- Keep role_val_to_struct on kzalloc so an unbounded role count fails
  before the two role index arrays can consume gigabytes. This addresses
  the Sashiko AI review:
  https://lore.kernel.org/all/sashiko-outbox-252154@kernel.org/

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

v5: https://lore.kernel.org/all/179643369147.1996725.5532974391711154788@skku.edu/
v4: https://lore.kernel.org/all/179641334208.1696188.13639506462697032325@skku.edu/
v3: https://lore.kernel.org/all/179633283854.20472.2166041983398323812@skku.edu/
v2: https://lore.kernel.org/all/179632334562.3849443.7476539692307740906@skku.edu/
v1: https://lore.kernel.org/all/179621430413.2669974.16944159499886043558@skku.edu/

The issue was found by an LLM-guided test generator that we are
developing as a research prototype.

The patch was tested in KVM with valid v15, v23, and v35 policies, the
v35 role-attribute case, the original malformed policy, and an unbounded
role count. The unbounded role count fails without allocating the two
gigabyte-sized role index arrays.

A reproducer is available on request.

 security/selinux/ss/conditional.c | 16 ++++++------
 security/selinux/ss/policydb.c    | 42 +++++++++++++++++++++++--------
 2 files changed, 41 insertions(+), 17 deletions(-)

diff --git a/security/selinux/ss/conditional.c b/security/selinux/ss/conditional.c
index b517e31959f5..3cff01927016 100644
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
index 1849505e97f8..66c0040059ad 100644
--- a/security/selinux/ss/policydb.c
+++ b/security/selinux/ss/policydb.c
@@ -831,23 +831,27 @@ static int policydb_index(struct policydb *p)
 
 	symtab_hash_eval(p->symtab);
 
-	p->class_val_to_struct = kzalloc_objs(*p->class_val_to_struct,
-					      p->p_classes.nprim);
+	p->class_val_to_struct = kvzalloc_objs(*p->class_val_to_struct,
+					       p->p_classes.nprim,
+					       GFP_KERNEL | __GFP_NOWARN);
 	if (!p->class_val_to_struct)
 		return -ENOMEM;
 
 	p->role_val_to_struct = kzalloc_objs(*p->role_val_to_struct,
-					     p->p_roles.nprim);
+					     p->p_roles.nprim,
+					     GFP_KERNEL | __GFP_NOWARN);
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
 
@@ -862,7 +866,8 @@ static int policydb_index(struct policydb *p)
 
 	for (i = 0; i < SYM_NUM; i++) {
 		p->sym_val_to_name[i] = kvcalloc(p->symtab[i].nprim,
-						 sizeof(char *), GFP_KERNEL);
+						 sizeof(char *),
+						 GFP_KERNEL | __GFP_NOWARN);
 		if (!p->sym_val_to_name[i])
 			return -ENOMEM;
 
@@ -943,9 +948,9 @@ void policydb_destroy(struct policydb *p)
 	for (i = 0; i < SYM_NUM; i++)
 		kvfree(p->sym_val_to_name[i]);
 
-	kfree(p->class_val_to_struct);
+	kvfree(p->class_val_to_struct);
 	kfree(p->role_val_to_struct);
-	kfree(p->user_val_to_struct);
+	kvfree(p->user_val_to_struct);
 	kvfree(p->type_val_to_struct);
 	kvfree(p->level_val_to_struct);
 
@@ -3016,6 +3021,22 @@ int policydb_read(struct policydb *p, struct policy_file *fp)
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
@@ -3185,7 +3206,8 @@ int policydb_read(struct policydb *p, struct policy_file *fp)
 
 	rc = -ENOMEM;
 	p->type_attr_map_array = kvzalloc_objs(*p->type_attr_map_array,
-					       p->p_types.nprim);
+					       p->p_types.nprim,
+					       GFP_KERNEL | __GFP_NOWARN);
 	if (!p->type_attr_map_array)
 		goto bad;
 
-- 
2.43.0

