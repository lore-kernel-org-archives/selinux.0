Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.133.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797374989;
	b=exmswpCUdWKmRtQ8FXyYxNYV7bbeJyGiELf+MwSV73PBxaT0iiD1qPYB8QIMt50/pZLD
	 zm7kqXRahBb7vu58uHJEFPydFzPxU3TjMZa61qE8jPhAYWqS34hwMwiZDPEo41He16yK1
	 JLZB7V16tJx3xKoDP6gcPwFC/xnmOuSE7B3Ng4WZVBAUw0u/EfXu4SLYJO3FDy96Pf9Jl
	 9OZW3+92ESmbR5PfbPF+XZRmZDa7MWAgPfqwGGS5DGZShDSXpTFjjXH49MviLjQEPGmGN
	 3u66PlxjrlF0skwaRQ1ujRCkSpsXezng2ikbJdrZGAukhlwKp0dUlj+4R10vMnPhZJw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797374989;
	h=DMARC-Filter:DKIM-Signature:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:Received:From:To:Subject:Date:
	 Message-ID:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Scanned-By;
	bh=EUo4MYBwCx4GN382M2qjmtRgszYM5mm6Hp4NzNxYQUE=;
	b=OlHxaL7uq7FBv87ofijbYWKg2zPcNnOUV5/1VEw1bhDWmuZzaOakHCtFIPxJHvXfyd9j
	 i1SlwkaXKyIQvi+y5ZwZOv3XJuDZWSHCBfbWLqSRCzc08STggKsTvZxd6Yli/HL2Z3Csl
	 QfRmP5Ol8HeAljwqq2zwJVeqVTt3n05vx6gScaYE71yz5eYoK4vlO1ZW0hWD0dCGVb66Y
	 Y1XnxeMExMZrBdoU/TsMa5F40sOX71Lfee/rBqDFfhCC8sn2flHLCokcM4imEU8wIy6w2
	 6W31ivMQEwvxxyAoqDP9Mp4jVKFGV4yHGg1eSMOIcU27glaOqCumG6bFBdHVYD/ntlw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=CtSFhPVW;
	arc=none smtp.remote-ip=170.10.133.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.133.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 40FB5606A321
	for <selinux@vger.kernel.org>; Tue, 15 Dec 2026 22:49:48 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 40FB5606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=CtSFhPVW
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1797374988;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:mime-version:mime-version:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=EUo4MYBwCx4GN382M2qjmtRgszYM5mm6Hp4NzNxYQUE=;
	b=CtSFhPVWeMmFUPDvcuSflXaDkU+B/qn9jVFj3rgtiSKmEBmpJdyYjByPxrwBGFChJJcuUg
	a6edV6EEiIzG+vIbzA8glQm11dXniWvI5uJpG6oo604TNuNdL6/UQrLQ7Pad2aJQYoG+qt
	NU5PATTujGVLJ7U48q8w0szhjR7MCHc=
Received: from mx-prod-mc-08.mail-002.prod.us-west-2.aws.redhat.com
 (ec2-35-165-154-97.us-west-2.compute.amazonaws.com [35.165.154.97]) by
 relay.mimecast.com with ESMTP with STARTTLS (version=TLSv1.3,
 cipher=TLS_AES_256_GCM_SHA384) id us-mta-322-hD7tnPGJN_ir6tuxt1YXEQ-1; Tue,
 15 Dec 2026 22:49:45 +0000
X-MC-Unique: hD7tnPGJN_ir6tuxt1YXEQ-1
X-Mimecast-MFC-AGG-ID: hD7tnPGJN_ir6tuxt1YXEQ_1797374985
Received: from mx-prod-int-05.mail-002.prod.us-west-2.aws.redhat.com (mx-prod-int-05.mail-002.prod.us-west-2.aws.redhat.com [10.30.177.17])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by mx-prod-mc-08.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTPS id F086D1800473
	for <selinux@vger.kernel.org>; Tue, 15 Dec 2026 22:49:44 +0000 (UTC)
Received: from jjanasek-thinkpadt14gen5.redhat.corp (headnet03.pony-001.prod.rdu2.dc.redhat.com [10.4.224.30])
	by mx-prod-int-05.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTP id 4FAEE1956086
	for <selinux@vger.kernel.org>; Tue, 15 Dec 2026 22:49:44 +0000 (UTC)
From: Jan Janasek <jjanasek@redhat.com>
To: selinux@vger.kernel.org
Subject: [PATCH userspace v3 2/5] libsepol: do not merge separate category ranges in context strings
Date: Tue, 15 Dec 2026 23:49:37 +0100
Message-ID: <20261215224940.306300-3-jjanasek@redhat.com>
In-Reply-To: <20261215224940.306300-1-jjanasek@redhat.com>
References: <20261215224940.306300-1-jjanasek@redhat.com>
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
X-Scanned-By: MIMEDefang 3.0 on 10.30.177.17

From: jan janasek <jjanasek@redhat.com>

mls_sid_to_context() writes the categories of a context and
mls_compute_context_len() computes the length it needs. Like
mls_level_to_semantic(), both walked every bit of the bitmap's nodes
and ended a run only at a clear bit, so a set that skips a whole
64-category node was written as one run: s0:c62,c63,c128 became
s0:c62.c128, 67 categories instead of 3. This affects every context
string libsepol produces, for example from sepol_sid_to_context().

Walk only the set bits and continue a run only with the next
category, in both functions, so that the length still matches what is
written.

Extend the test with the expected strings for several category sets,
including runs across a node boundary, and with a round trip over 2000
generated sets: the string's length is checked, the string is parsed
back and its categories compared, and the same is done for the
semantic form.

Reported-by: Stephen Smalley <stephen.smalley.work@gmail.com>
Signed-off-by: Jan Janasek <jjanasek@redhat.com>
---
 libsepol/src/mls.c             | 106 +++++++++-----------
 libsepol/tests/test-mls-cats.c | 175 +++++++++++++++++++++++++++++++++
 2 files changed, 224 insertions(+), 57 deletions(-)

diff --git a/libsepol/src/mls.c b/libsepol/src/mls.c
index ab382e96..3163c14d 100644
--- a/libsepol/src/mls.c
+++ b/libsepol/src/mls.c
@@ -105,7 +105,7 @@ err:
 int mls_compute_context_len(const policydb_t *policydb,
 			    const context_struct_t *context)
 {
-	unsigned int i, l, len, range;
+	unsigned int i, l, len, range, prev = 0;
 	ebitmap_node_t *cnode;
 
 	if (!policydb->mls)
@@ -117,27 +117,29 @@ int mls_compute_context_len(const policydb_t *policydb,
 		len += strlen(policydb->p_sens_val_to_name
 				      [context->range.level[l].sens - 1]);
 
-		ebitmap_for_each_bit(&context->range.level[l].cat, cnode, i) {
-			if (ebitmap_node_get_bit(cnode, i)) {
-				if (range) {
-					range++;
-					continue;
-				}
-
-				len += strlen(policydb->p_cat_val_to_name[i]) +
-				       1;
+		/*
+		 * Must count what mls_sid_to_context() writes: a run
+		 * continues only with the next category, as a gap of a
+		 * whole ebitmap node has no clear bit to visit.
+		 */
+		ebitmap_for_each_positive_bit(&context->range.level[l].cat,
+					      cnode, i) {
+			if (range && i == prev + 1) {
 				range++;
-			} else {
-				if (range > 1)
-					len += strlen(policydb->p_cat_val_to_name
-							      [i - 1]) +
-					       1;
-				range = 0;
+				prev = i;
+				continue;
 			}
+			/* End of the previous run */
+			if (range > 1)
+				len += strlen(policydb->p_cat_val_to_name[prev]) +
+				       1;
+			len += strlen(policydb->p_cat_val_to_name[i]) + 1;
+			range = 1;
+			prev = i;
 		}
 		/* Handle case where last category is the end of range */
 		if (range > 1)
-			len += strlen(policydb->p_cat_val_to_name[i - 1]) + 1;
+			len += strlen(policydb->p_cat_val_to_name[prev]) + 1;
 
 		if (l == 0) {
 			if (mls_level_eq(&context->range.level[0],
@@ -160,7 +162,7 @@ void mls_sid_to_context(const policydb_t *policydb,
 			const context_struct_t *context, char **scontext)
 {
 	char *scontextp;
-	unsigned int i, l, range, wrote_sep;
+	unsigned int i, l, range, wrote_sep, prev = 0;
 	ebitmap_node_t *cnode;
 
 	if (!policydb->mls)
@@ -179,50 +181,40 @@ void mls_sid_to_context(const policydb_t *policydb,
 						    1]);
 		scontextp += strlen(policydb->p_sens_val_to_name
 					    [context->range.level[l].sens - 1]);
-		/* categories */
-		ebitmap_for_each_bit(&context->range.level[l].cat, cnode, i) {
-			if (ebitmap_node_get_bit(cnode, i)) {
-				if (range) {
-					range++;
-					continue;
-				}
-
-				if (!wrote_sep) {
-					*scontextp++ = ':';
-					wrote_sep = 1;
-				} else
-					*scontextp++ = ',';
-				strcpy(scontextp,
-				       policydb->p_cat_val_to_name[i]);
-				scontextp +=
-					strlen(policydb->p_cat_val_to_name[i]);
+		/*
+		 * categories: a run continues only with the next category,
+		 * as a gap of a whole ebitmap node has no clear bit to visit.
+		 */
+		ebitmap_for_each_positive_bit(&context->range.level[l].cat,
+					      cnode, i) {
+			if (range && i == prev + 1) {
 				range++;
-			} else {
-				if (range > 1) {
-					if (range > 2)
-						*scontextp++ = '.';
-					else
-						*scontextp++ = ',';
-
-					strcpy(scontextp,
-					       policydb->p_cat_val_to_name[i -
-									   1]);
-					scontextp += strlen(
-						policydb->p_cat_val_to_name[i -
-									    1]);
-				}
-				range = 0;
+				prev = i;
+				continue;
+			}
+			/* End of the previous run */
+			if (range > 1) {
+				*scontextp++ = (range > 2) ? '.' : ',';
+				strcpy(scontextp,
+				       policydb->p_cat_val_to_name[prev]);
+				scontextp += strlen(
+					policydb->p_cat_val_to_name[prev]);
 			}
+			if (!wrote_sep) {
+				*scontextp++ = ':';
+				wrote_sep = 1;
+			} else
+				*scontextp++ = ',';
+			strcpy(scontextp, policydb->p_cat_val_to_name[i]);
+			scontextp += strlen(policydb->p_cat_val_to_name[i]);
+			range = 1;
+			prev = i;
 		}
 		/* Handle case where last category is the end of range */
 		if (range > 1) {
-			if (range > 2)
-				*scontextp++ = '.';
-			else
-				*scontextp++ = ',';
-
-			strcpy(scontextp, policydb->p_cat_val_to_name[i - 1]);
-			scontextp += strlen(policydb->p_cat_val_to_name[i - 1]);
+			*scontextp++ = (range > 2) ? '.' : ',';
+			strcpy(scontextp, policydb->p_cat_val_to_name[prev]);
+			scontextp += strlen(policydb->p_cat_val_to_name[prev]);
 		}
 
 		if (l == 0) {
diff --git a/libsepol/tests/test-mls-cats.c b/libsepol/tests/test-mls-cats.c
index 519a5d0c..43e21365 100644
--- a/libsepol/tests/test-mls-cats.c
+++ b/libsepol/tests/test-mls-cats.c
@@ -18,6 +18,8 @@
 #include <sepol/policydb/mls_types.h>
 #include <sepol/policydb/policydb.h>
 
+#include "../src/context.h"
+#include "../src/mls.h"
 #include "../src/policydb_internal.h"
 
 extern int mls;
@@ -74,6 +76,52 @@ int mls_cats_test_cleanup(void)
 	return 0;
 }
 
+/* The context string lists exactly the categories that are set. */
+static void test_mls_cats_to_string(void)
+{
+	unsigned int i;
+
+	if (!mls)
+		return;
+
+	for (i = 0; i < sizeof(cases) / sizeof(cases[0]); i++) {
+		context_struct_t ctx;
+		char *str = NULL, want[256];
+		size_t len = 0;
+
+		context_init(&ctx);
+		ctx.user = ((user_datum_t *)hashtab_search(
+				    cats_policy.p_users.table, "USER1"))
+				   ->s.value;
+		ctx.role = ((role_datum_t *)hashtab_search(
+				    cats_policy.p_roles.table, "ROLE1"))
+				   ->s.value;
+		ctx.type = ((type_datum_t *)hashtab_search(
+				    cats_policy.p_types.table, "TYPE1"))
+				   ->s.value;
+		ctx.range.level[0].sens = 1;
+		if (set_cats(&ctx.range.level[1], &cases[i])) {
+			CU_FAIL("out of memory");
+			context_destroy(&ctx);
+			continue;
+		}
+
+		CU_ASSERT_EQUAL(context_to_string(NULL, &cats_policy, &ctx,
+						  &str, &len),
+				0);
+		snprintf(want, sizeof(want), "USER1:ROLE1:TYPE1:s0-s0:%s",
+			 cases[i].str);
+		CU_ASSERT_PTR_NOT_NULL(str);
+		if (str) {
+			CU_ASSERT_STRING_EQUAL(str, want);
+			/* len counts the terminating NUL. */
+			CU_ASSERT_EQUAL(len, strlen(str) + 1);
+		}
+		free(str);
+		context_destroy(&ctx);
+	}
+}
+
 /*
  * Converting a level to its semantic form and expanding it again gives
  * back exactly the same categories: no category between two separate
@@ -114,10 +162,137 @@ static void test_mls_cats_semantic_round_trip(void)
 	}
 }
 
+/* Deterministic pseudo-random sets, so a failure can be reproduced. */
+static unsigned int lcg(unsigned int *state)
+{
+	*state = *state * 1103515245u + 12345u;
+	return (*state >> 16) & 0x7fff;
+}
+
+/*
+ * Fill l->cat with a pseudo-random subset of c0..c130. The sets mix
+ * dense runs, sparse picks, clusters around the node boundaries at
+ * 63/64 and 127/128, and sets with no category in c64..c127.
+ */
+static int random_cats(mls_level_t *l, unsigned int *state)
+{
+	unsigned int c, density = lcg(state) % 5;
+
+	mls_level_init(l);
+	l->sens = 1;
+	for (c = 0; c <= 130; c++) {
+		unsigned int r = lcg(state) % 16;
+		int set;
+
+		switch (density) {
+		case 0: /* sparse */
+			set = (r == 0);
+			break;
+		case 1: /* dense */
+			set = (r < 12);
+			break;
+		case 2: /* only near the node boundaries */
+			set = ((c >= 60 && c <= 67) || c >= 124) && r < 8;
+			break;
+		case 3: /* nothing in c64..c127, so that node is absent */
+			set = (c < 64 || c >= 128) && r < 10;
+			break;
+		default: /* runs: keep the previous bit's state most of the time */
+			set = c > 0 && ebitmap_get_bit(&l->cat, c - 1) ?
+				      r < 13 :
+				      r < 3;
+			break;
+		}
+		if (set && ebitmap_set_bit(&l->cat, c, 1))
+			return -1;
+	}
+	return 0;
+}
+
+/*
+ * For many category sets, the written context parses back to exactly
+ * the same categories, its length is what mls_compute_context_len()
+ * predicted, and the semantic form expands back to the same set.
+ */
+static void test_mls_cats_random_round_trip(void)
+{
+	unsigned int n, state = 20261215;
+
+	if (!mls)
+		return;
+
+	for (n = 0; n < 2000; n++) {
+		context_struct_t ctx, parsed;
+		mls_semantic_level_t sl;
+		mls_level_t back;
+		char *str = NULL;
+		size_t len = 0;
+
+		context_init(&ctx);
+		context_init(&parsed);
+		mls_semantic_level_init(&sl);
+		mls_level_init(&back);
+		ctx.user = 1;
+		ctx.role = 1;
+		ctx.type = 1;
+		ctx.range.level[0].sens = 1;
+		if (random_cats(&ctx.range.level[1], &state)) {
+			CU_FAIL("out of memory");
+			goto next;
+		}
+
+		/* Context string: only the MLS part, after "u:r:t:". */
+		if (context_to_string(NULL, &cats_policy, &ctx, &str, &len)) {
+			CU_FAIL("context_to_string failed");
+			goto next;
+		}
+		CU_ASSERT_EQUAL(len, strlen(str) + 1);
+		{
+			const char *mls_part = str;
+			int colons = 0;
+
+			while (*mls_part && colons < 3)
+				if (*mls_part++ == ':')
+					colons++;
+			CU_ASSERT_EQUAL(colons, 3);
+			CU_ASSERT_EQUAL(mls_from_string(NULL, &cats_policy,
+							mls_part, &parsed),
+					0);
+		}
+		CU_ASSERT(ebitmap_cmp(&parsed.range.level[1].cat,
+				      &ctx.range.level[1].cat));
+		if (!ebitmap_cmp(&parsed.range.level[1].cat,
+				 &ctx.range.level[1].cat))
+			printf("\n  string round trip changed: %s\n", str);
+
+		/* Semantic form. */
+		CU_ASSERT_EQUAL(mls_level_to_semantic(&ctx.range.level[1], &sl),
+				0);
+		CU_ASSERT_EQUAL(mls_semantic_level_expand(&sl, &back,
+							  &cats_policy, NULL),
+				0);
+		CU_ASSERT(ebitmap_cmp(&back.cat, &ctx.range.level[1].cat));
+		if (!ebitmap_cmp(&back.cat, &ctx.range.level[1].cat))
+			printf("\n  semantic round trip changed: %s\n", str);
+next:
+		free(str);
+		mls_level_destroy(&back);
+		mls_semantic_level_destroy(&sl);
+		context_destroy(&parsed);
+		context_destroy(&ctx);
+	}
+}
+
 int mls_cats_add_tests(CU_pSuite suite)
 {
+	if (CU_add_test(suite, "mls_cats_to_string", test_mls_cats_to_string) ==
+	    NULL)
+		return CU_get_error();
 	if (CU_add_test(suite, "mls_cats_semantic_round_trip",
 			test_mls_cats_semantic_round_trip) == NULL)
 		return CU_get_error();
+	if (CU_add_test(suite, "mls_cats_random_round_trip",
+			test_mls_cats_random_round_trip) == NULL)
+		return CU_get_error();
 	return 0;
 }
-- 
2.56.1

