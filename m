Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=125.209.209.16
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796676546;
	b=buF+SI+ggSpvuIkH7tYhUJe2VvWpS4a/AAoKfp4mm0OgZzF1Lol8kP84yUBkAQsmSM1a
	 OqP8rf3EBHJMvvbU6oaQet6N3wE6DsZanhuY2xTSePAzQczS7OogzYXe7UjySlvi+yvFt
	 A+tS/hC4HFQFDT8QT3PWAPwTplYmNzSMGcAipR6+nhzn/vjdNyPNE7IhVVWhDq7yzWyhW
	 oErEeRtXJvTY+RrK2EmD9iPDCIkJU8vJPnrDGu2j1I5FutoCEDjNmYOP7rryRMaeqpbON
	 yPxKaHBq1HhHPK0+d6iy63YpoKfXeeYATI/fCKtTOj6+8u+gKoKJTC6ltOzwijcfqmw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796676546;
	h=DMARC-Filter:DKIM-Signature:X-Originating-IP:Received:DKIM-Signature:
	 X-Session-ID:X-Originating-IP:X-Works-Send-Opt:X-Works-Smtp-Source:
	 Received:From:To:Cc:Subject:Date:Message-ID:MIME-Version:
	 Content-Transfer-Encoding;
	bh=e2k6EIfF6tqv4zZ+dAvDCFH+nQU38HGCszLghAXIBE8=;
	b=INv5alRRVC4mEXPm5wj4fh2Mh8sspDQpVlYTpWFiSNMlx362GcKNYBfVZVzxUf1Xw46x
	 YUpZsHvLf9SP2rXeKEGNBWWAVp7wiJPQ33QkWET/garm3amhqjEzJeBOITEI+JFj9/JOd
	 Ti59jnI9Q+nZGisFkV7K7xmVBWrp6pwog6zjr9D2II8SfIajIW5Ff3B0KZ+3NoX0hHk4J
	 szMDiqwowCEaNBQ+T+qXwAQEi0yGcKHrX/Qkn7FGGbk4BPMDqSO2Xwv6op0aZPwhgJLQb
	 h2OPRqr9UR/zJNC+IoXcGzNIAumlTJU5CdiyEWS95rOcFZ2C0iKK97rPRe423BDJ++g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=skku.edu;
	spf=pass smtp.mailfrom=skku.edu;
	dkim=pass header.d=worksmobile.com header.i=@worksmobile.com header.a=rsa-sha256 header.s=s20171120 header.b=n9EyduUt;
	dkim=pass header.d=skku.edu header.i=@skku.edu header.a=rsa-sha256 header.s=naverworks header.b=Pb48ZJEy;
	arc=none smtp.remote-ip=125.209.209.16
Received: from cvsmtppost104.wmail.worksmobile.com (cvsmtppost104.wmail.worksmobile.com [125.209.209.16])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 53BCA606A689
	for <selinux@vger.kernel.org>; Mon,  7 Dec 2026 20:49:02 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 53BCA606A689
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=skku.edu
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=skku.edu
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=worksmobile.com header.i=@worksmobile.com header.a=rsa-sha256 header.s=s20171120 header.b=n9EyduUt;
	dkim=pass (2048-bit key) header.d=skku.edu header.i=@skku.edu header.a=rsa-sha256 header.s=naverworks header.b=Pb48ZJEy
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=worksmobile.com;
	s=s20171120; t=1796676540;
	bh=lEt25p3I6piUqyC6+CCaCY+P/1gsJyTWvKIRN4dhq/E=;
	h=From:To:Subject:Date:Message-ID:From:Subject:Feedback-ID:
	 X-Works-Security;
	b=n9EyduUtBDcFtUaGL57ttfZhzpzJFCZZMOF1TXaj0odpKfRIvtYlgN68+HFG0sSYC
	 nruL0CGZkxxYkj9mKaBkeRuOgb7f9dyvymNG8je8H3sMvOFhRWaL/i7YmiYW7zVA9d
	 ke855vBRLs9uZIdVsJfnTTSqfKjLrcLLV75+XwLEsyW20+5oc8fsww9k1PLfNCwKHu
	 bjjGfd1pZLQkYFr3VOZMccEVMXnxU6qcGKytmx4RHV0v/HwBOK+aSqRyo6o8XW8B80
	 xX8Vu6QrlFn+BpkMtOXKlqKMsbhHcpRxwa0OC8WtGriSe93d292o/J8Kwa+Q7hcFws
	 OfqyIHYK2DEHg==
Received: from kr1-hmac-real-2 ([10.174.201.129])
  by cvsmtppost104.wmail.worksmobile.com with ESMTP id ZdyMJ0aYRx2DtUlldhHxUA
  for <selinux@vger.kernel.org>;
  Mon, 07 Dec 2026 20:49:00 -0000
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=skku.edu; s=naverworks;
	t=1796676540; bh=lEt25p3I6piUqyC6+CCaCY+P/1gsJyTWvKIRN4dhq/E=;
	h=From:To:Subject:Date:Message-ID:From:Subject:Feedback-ID:
	 X-Works-Security;
	b=Pb48ZJEyWFNUOYf+QVKTAFAAjVKVccD2HJjix7D7KqmJL+b30Riu5fZhzVcjCMAg8
	 upcdq8sRvhbgQKF4gKHhoL9Pzggk9pYz9j+kH9bPQwfHOAdg1vIXOY+IfEKmix84Cc
	 l418xiUvfHRAQw53/c84K7KOqCvi2dfoC79GTdKeF8prq38EeoeJ21LK7VqM5ypvnR
	 jlneacuyHCfzRJ276/gRnaqH8/J1BHOuHS0XBOGksJor8F0LTaK49/yxyOUQIJ+N1x
	 CdzwTKiDh3Y+bIpv3mShYOXk8oHgqPIpHY1MEndc+re866JLseKkeUJZDmctZZWWMf
	 //yW9qkg+V17g==
X-Session-ID: 0hLtGtquTBC1GJhjGWb+9Q
X-Works-Send-Opt: w/nXFqgmKAKmKAFYKqMqKA2mFAurjAumKAgmKxEmKqK/aAtwaBmmjAkYKxM/axKmKo2rFBwYjAg=
X-Works-Smtp-Source: IqbdFoMlFqJZ+HmlKqud+6E=
Received: from d4082dd914b5.tail196be.ts.net ([115.145.173.180])
  by cvnsmtp101.wmail.worksmobile.com with ESMTP id 0hLtGtquTBC1GJhjGWb+9Q
  for <multiple recipients>
  (version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384);
  Mon, 07 Dec 2026 20:48:59 -0000
From: Kyuwon Cho <kyuwon.cho@skku.edu>
To: Paul Moore <paul@paul-moore.com>,
	Stephen Smalley <stephen.smalley.work@gmail.com>
Cc: =?UTF-8?q?Ondrej=20Mosn=C3=A1=C4=8Dek?= <omosnacek@gmail.com>,
	selinux@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH v7] selinux: validate primary symbol count when loading policy
Date: Tue,  8 Dec 2026 05:48:59 +0900
Message-ID: <179667071635.365795.6134294516477600043@skku.edu>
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
Changes in v7:
- Add __GFP_NOWARN to the level_val_to_struct allocation, as pointed out
  by Stephen Smalley.
- Link: https://lore.kernel.org/all/CAEjxPJ616H4d7kzWYRzKBc8UK=QKuX8xXaxKgSCGLsjYj7Smyw@mail.gmail.com/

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


 security/selinux/ss/conditional.c | 16 ++++++-----
 security/selinux/ss/policydb.c    | 45 +++++++++++++++++++++++--------
 2 files changed, 43 insertions(+), 18 deletions(-)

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
index 1849505e97f8..26558ca5f337 100644
--- a/security/selinux/ss/policydb.c
+++ b/security/selinux/ss/policydb.c
@@ -831,28 +831,33 @@ static int policydb_index(struct policydb *p)
 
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
 
 	p->level_val_to_struct = kvzalloc_objs(*p->level_val_to_struct,
-					       p->p_levels.nprim);
+					       p->p_levels.nprim,
+					       GFP_KERNEL | __GFP_NOWARN);
 	if (!p->level_val_to_struct)
 		return -ENOMEM;
 
@@ -862,7 +867,8 @@ static int policydb_index(struct policydb *p)
 
 	for (i = 0; i < SYM_NUM; i++) {
 		p->sym_val_to_name[i] = kvcalloc(p->symtab[i].nprim,
-						 sizeof(char *), GFP_KERNEL);
+						 sizeof(char *),
+						 GFP_KERNEL | __GFP_NOWARN);
 		if (!p->sym_val_to_name[i])
 			return -ENOMEM;
 
@@ -943,9 +949,9 @@ void policydb_destroy(struct policydb *p)
 	for (i = 0; i < SYM_NUM; i++)
 		kvfree(p->sym_val_to_name[i]);
 
-	kfree(p->class_val_to_struct);
+	kvfree(p->class_val_to_struct);
 	kfree(p->role_val_to_struct);
-	kfree(p->user_val_to_struct);
+	kvfree(p->user_val_to_struct);
 	kvfree(p->type_val_to_struct);
 	kvfree(p->level_val_to_struct);
 
@@ -3016,6 +3022,22 @@ int policydb_read(struct policydb *p, struct policy_file *fp)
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
@@ -3185,7 +3207,8 @@ int policydb_read(struct policydb *p, struct policy_file *fp)
 
 	rc = -ENOMEM;
 	p->type_attr_map_array = kvzalloc_objs(*p->type_attr_map_array,
-					       p->p_types.nprim);
+					       p->p_types.nprim,
+					       GFP_KERNEL | __GFP_NOWARN);
 	if (!p->type_attr_map_array)
 		goto bad;
 
-- 
2.43.0

