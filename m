Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=125.209.209.16
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796360780;
	b=J5xA7MPIUiPXdRgLJdSIDbReAdKrGoGLJIzklqRtYinFMBqW/ONWN0XO3BgDXisXDk/J
	 iyP1npcy/osBoG6cGDTF82L0p7Q8iYg3213FJwtCiSbbk4UAKk3T7FoQimlc1QyadINzH
	 yLXiAfDVeVJ//iv7SzhWphuBl2UMZFtAnByrXVldjUoH4ScSS2UwlZOo4ooBJ5KRK12Ek
	 ANgrOgAKWwXOQUgX2mxzhSpToUdgyo19KjSG3GnEEKYDfHaOZjF64dWYfn50+CEbWF87g
	 kEEp2ntvObLuW18DBkflC2ZhyWIvs1Ww6mljE3q6OiPhLEy73G0GpF2Q6NVzPmCh+lg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796360780;
	h=DMARC-Filter:DKIM-Signature:X-Originating-IP:Received:DKIM-Signature:
	 X-Session-ID:X-Originating-IP:X-Works-Send-Opt:X-Works-Smtp-Source:
	 Received:From:To:Cc:Subject:Date:Message-ID:MIME-Version:
	 Content-Transfer-Encoding;
	bh=fz5flDLaQlK5FAyzmOsJAnx+yd3a6akTj9niOFmfkNU=;
	b=uNX4AX4CYvH1unP7nlGt0STjqVzAVARngypu99ba6oPTJa1Hs86aokepELtj+AjhTZ4n
	 xqtxUZbQYOeObypU3r0W1oFiaLP1QK55Wj8q0wQZCmQT/cKfHaJduSva0NtlSbpoFdpxp
	 vdJJ1Oojf3PAmz6pBWqG5OKsY5mlNHvamRfKN6zIOQhsOadDmQ3z0E1fRxhyH4t8LvPDY
	 L7hSj4PiDYFeDuPxMIgwAefwQ3L8jzLrpsm7y3dWbECXQ4NACrKAPFmPVyoeIkTX+GAjw
	 B0MZNqYcZikiqF1Bk8cUPAcUNk6cy147DQFAOyuwsh5YpenfaQg1cULQB87Kb7NzTZw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=skku.edu;
	spf=pass smtp.mailfrom=skku.edu;
	dkim=pass header.d=worksmobile.com header.i=@worksmobile.com header.a=rsa-sha256 header.s=s20171120 header.b=JGNQ+XNp;
	dkim=pass header.d=skku.edu header.i=@skku.edu header.a=rsa-sha256 header.s=naverworks header.b=V4Va06N7;
	arc=none smtp.remote-ip=125.209.209.16
Received: from cvsmtppost104.wmail.worksmobile.com (cvsmtppost104.wmail.worksmobile.com [125.209.209.16])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B1329606A332
	for <selinux@vger.kernel.org>; Fri,  4 Dec 2026 05:06:19 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B1329606A332
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=skku.edu
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=skku.edu
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=worksmobile.com header.i=@worksmobile.com header.a=rsa-sha256 header.s=s20171120 header.b=JGNQ+XNp;
	dkim=pass (2048-bit key) header.d=skku.edu header.i=@skku.edu header.a=rsa-sha256 header.s=naverworks header.b=V4Va06N7
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=worksmobile.com;
	s=s20171120; t=1796360778;
	bh=aK01bY5ZtrGKZPd9/nkvWg9s9EVCtHnFveuR/FPTGXE=;
	h=From:To:Subject:Date:Message-ID:From:Subject:Feedback-ID:
	 X-Works-Security;
	b=JGNQ+XNpXg+EUgF4CwHiz1mAkHXY22ibuuZ7MhRT1ghM9cXtZ6r/TM26+uyy0/U9C
	 8ce0G4ILnc185ZNpuyL3QiSmt3fO5DFMBTixrUYBGUabvWH8ufqg2DeX5sw+oGBLp9
	 ZXnP5seFmsE6hNwwdhVBmgx8o+LWMa1oLyeu2JVbuUnaPXz9/SrkOW8wb3BtEaI+Nu
	 LDqt+XWTLu8tRNcwLYq1HcCxLNvhDTuGNFYZfQTLNZ47KcVLBUZpErLY8MWEOktaW/
	 cAkgXNSohsqVgsgnpOKQHxg8rQr6uul6yUJZ7WhYiqerO0P7X8+nCG9C52K+ofuuH/
	 /MNLxtD+HjYJg==
Received: from kr1-hmac-real-2 ([10.174.201.129])
  by cvsmtppost104.wmail.worksmobile.com with ESMTP id cEEb7bH8QmmUDAgjOIL9nA
  for <selinux@vger.kernel.org>;
  Fri, 04 Dec 2026 05:06:18 -0000
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=skku.edu; s=naverworks;
	t=1796360778; bh=aK01bY5ZtrGKZPd9/nkvWg9s9EVCtHnFveuR/FPTGXE=;
	h=From:To:Subject:Date:Message-ID:From:Subject:Feedback-ID:
	 X-Works-Security;
	b=V4Va06N7PUe9hJTKKSen74KGTlqUjhFXEDpk9FYq4dEP0/xCD+TNCsjkmo5J+OEqf
	 Gwnc1Zwu0A6mY8itP+/3EHyiRUBc4f76is6N8MvKlTL0PVPxBAMxt2yIzan+4boM8m
	 fxZmcs2SSxmZjv2axstsUHt/LqwQuBmREuKQiNPcBDrTRg0a1JV2j9FeYzfA0vyDee
	 H6x8tGpjGlKDs1BfvokyEt9tme+XnCVZWZjBpmqVGWPmpWypjHNoG490ZOUjoeY339
	 CeFbxhtJYgY7huvwFf5msj+f0We5aaXGEz70/LPD11bm65NUOFO/iNEU3yhnzkIqxu
	 x6az7EePGUDow==
X-Session-ID: IDe0FGKnQxq0kFWMvvRO4g
X-Works-Send-Opt: w/nXFqgmKAKmKAFYKqMqKA2mFAurjAumKAgmKxEmKqK/aAtwaBmmjAkYKxM/axKmKo2rFBwYjAg=
X-Works-Smtp-Source: Y9bZKqMlFqJZ+HmXFqK/+6E=
Received: from d4082dd914b5.tail196be.ts.net ([115.145.173.180])
  by cvnsmtp103.wmail.worksmobile.com with ESMTP id IDe0FGKnQxq0kFWMvvRO4g
  for <multiple recipients>
  (version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384);
  Fri, 04 Dec 2026 05:06:17 -0000
From: Kyuwon Cho <kyuwon.cho@skku.edu>
To: Paul Moore <paul@paul-moore.com>,
	Stephen Smalley <stephen.smalley.work@gmail.com>
Cc: =?UTF-8?q?Ondrej=20Mosn=C3=A1=C4=8Dek?= <omosnacek@gmail.com>,
	sashiko-reviews@lists.linux.dev,
	selinux@vger.kernel.org
Subject: [PATCH v3] selinux: validate primary symbol count when loading policy
Date: Fri,  4 Dec 2026 14:06:17 +0900
Message-ID: <179633283854.20472.2166041983398323812@skku.edu>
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
of its serialized entries.  A malformed policy can therefore request
oversized policy index arrays and trigger allocator warnings.

Bound each count by the remaining policy size where every primary value
requires serialized data.  Exclude the type table on policy versions
before AVTAB because type attributes contribute to its primary count but
are not serialized in those versions.

The input-size bound still permits large arrays when the policy contains
padding.  Allocate all policy index arrays with kvzalloc and
__GFP_NOWARN, allowing an unreasonable request to fail quietly without
requiring physically contiguous memory.

Fixes: 1da177e4c3f4 ("Linux-2.6.12-rc2")
Signed-off-by: Kyuwon Cho <kyuwon.cho@skku.edu>
---
Changes in v3:
- Preserve valid v15-v19 policies whose type attributes are counted but not
  serialized (Sashiko review).
- Use non-contiguous, warning-suppressed allocations for policy index arrays
  that a padded image can still make large (Sashiko review).
- Rebase onto selinux next.

Link to v2: https://lore.kernel.org/all/179632334562.3849443.7476539692307740906@skku.edu/
Link to v1: https://lore.kernel.org/all/179621430413.2669974.16944159499886043558@skku.edu/

The issue was found by an LLM-guided test generator that we are
developing as a research prototype.

A reproducer is available on request.

 security/selinux/ss/conditional.c | 16 +++++++------
 security/selinux/ss/policydb.c    | 38 +++++++++++++++++++++----------
 2 files changed, 35 insertions(+), 19 deletions(-)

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
index fe0c0792583f..54d2a227aa7a 100644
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
@@ -3015,6 +3020,14 @@ int policydb_read(struct policydb *p, struct policy_file *fp)
 			goto bad;
 		nprim = le32_to_cpu(buf[0]);
 		nel = le32_to_cpu(buf[1]);
+		if (i != SYM_TYPES || p->policyvers >= POLICYDB_VERSION_AVTAB) {
+			rc = size_check(sizeof(u32), nprim, fp);
+			if (rc) {
+				pr_err("SELinux:  symbol table %u has an invalid primary symbol count %u\n",
+				       i, nprim);
+				goto bad;
+			}
+		}
 
 		/* every read_f() implementation reads at least 128 bytes
 		 * for any valid entry
@@ -3184,7 +3197,8 @@ int policydb_read(struct policydb *p, struct policy_file *fp)
 
 	rc = -ENOMEM;
 	p->type_attr_map_array = kvzalloc_objs(*p->type_attr_map_array,
-					       p->p_types.nprim);
+					       p->p_types.nprim,
+					       GFP_KERNEL | __GFP_NOWARN);
 	if (!p->type_attr_map_array)
 		goto bad;
 
-- 
2.43.0

