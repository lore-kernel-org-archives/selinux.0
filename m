Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.222.182
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797365414;
	b=aO+vVWhr+JCi+cHKmKTVJC3AA30zz9K6S50oydStNzNmgQ+DdxHiHNRr0jAXFL0YEPWC
	 fReFuLD0pumz5qFtZNInjCGFcG5ppBW4EWraMnVamZu+rnqQNxkW8wgph7mpBFTbjzNi8
	 TDwuoZHzpCzFboH4gu5xUpZgekKoDHFa0cfUH/eIYszWlDNiKuW5FogtD6fKkAzGciCh6
	 jaaFybT6BMK7LFO/S8oTg5iQI6U/i56kfuHd39OlfH6019GqDeTnlaTQW0pNgPKujU92w
	 n0KvzwdzRb9J8IhJ6//5sU/e5JsBAopUUCwxK0M8jyJ5UsvCG47jTjGw2UZi22CxibA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797365414;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=wM0fFfoeEXJupCnyWMlAWXWLKzNxeiYgwF0iqvpEoKU=;
	b=1XTBv7XI9kBT9fpumWE1ZChB+DbgsC1J9xz220zvndXW4SPEm3338SIE0+6H4t50HPxB
	 pgcXuREySDPoMnue/yFxztw0ZmMU3aEx9TDcl31XUijpPU5fW5z8XrSuw/DexUvqF0S9b
	 ruhLtSSbgWquytDUcGR+lW9Xm9dafJJC50/iW4XWHISeG1QBvX8PvV1ft2tecCdQBM/De
	 4ppukq6G/+YgH5ptx9hSei1MY/aNTA8FxNr4HxR6Eg84JYNmKW7N+7Rtu8gaLhZ0imrta
	 vpTcR+jTaXToWMolEdZSf+gbSeEoqmyt81C1b8tga2Qhxxmt8DAc+zwif8t0IEgaOcw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=VyLTQIyV;
	arc=none smtp.remote-ip=209.85.222.182
Received: from mail-qk1-f182.google.com (mail-qk1-f182.google.com [209.85.222.182])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8A8D3606A321
	for <selinux@vger.kernel.org>; Tue, 15 Dec 2026 20:10:13 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8A8D3606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=VyLTQIyV
Received: by mail-qk1-f182.google.com with SMTP id af79cd13be357-9497a167a6aso173448685a.1
        for <selinux@vger.kernel.org>; Tue, 15 Dec 2026 12:10:13 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797365412; x=1797970212; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=wM0fFfoeEXJupCnyWMlAWXWLKzNxeiYgwF0iqvpEoKU=;
        b=VyLTQIyV3LxsO2cn4R/5942fGAIDL/fiZewCO3RKEvlXtfj3UJvG/iJWPhS3SY+vLJ
         m+PAOA+oyRYeiiucCvLE3pAJc2xjlziyB87bdDZuU8Y+oIgCvu9rCcY33fny2H8uI3/I
         +LNRStB25hAk75HeSwurcaeTLfWA4wl9Ij8A59LiyGQusrUDtk+mrQC4kZILgucClKU/
         +11SE/P8PiNdC0eaZKPwxGSA79CQhfI2bdefXKP0zcYyJpligvlHlDbyLyuEcrZ0TQ0Y
         KzWRm97F/f5kQf8HhsHD6CdBT4mu5GONz9lFP90shLCbM9KUtj5OLmejoULXgdOVDljS
         qmrw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797365412; x=1797970212;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=wM0fFfoeEXJupCnyWMlAWXWLKzNxeiYgwF0iqvpEoKU=;
        b=mw+H2W4jsRSeUli08qvynJ1n0WcbyiabP30+mdSGOslGyaFglvMqASKbJBrsn2t3Bg
         FQgTo5MVSU3/wRJlqoq6iWfLZrujJxpt5rLgDp2RZuLd2VtnwWRW9Ol0FwwPZ982H7Ca
         PKQy6x93tqI99VCuJQmglbpnYMKn2nnaWpqTkJpXlSHlWmq26QhZMeiN6ALKHSB6+D/U
         0BHQguaJUjYnRyu0KPztZGImo+mOTrYmkDQ5iYj/VP+167EN50eC7yNDBZ07m4ZVvTrQ
         7YegjBuWhFKvjcMRl27oQCf3OUXpCkfmGOUfEuKup1XSWT2wh9oQSAFKwEnbaehTIPF3
         X9Og==
X-Gm-Message-State: AB4q+uGpQUiIdwoh8IEBFWXs2HVnaMwa5mzpZDfyPS7X9ZP+X1m0eGkb
	2ZBC/+Ce4fZvgusztmjsR09ULtXxkjf7CpaCBhQ0ATxpWuP1yc5W8nL5ijm4p9xp
X-Gm-Gg: AZFdTZdKiaWz7l1y/cLm8gpAQfaMOksbDrphvjCLBUHphMjPq4nQKEAe/JyKnlH9O4e
	+97a1YSv3PbszMjUalmetljAQYqg2AvHkFjDo42e+11+m7hGa+zTK7t3v/4KuAwdkyfxfA4lHVs
	7kBgOUBh2QX4hMzD/u09IdtUTaU2G2bXZN0smcp2tg93S27gpRT5QWIM0GQxVJBVBhdzlJvbfGF
	/23fbfAHKgIwkiZc6w7znzLsNwkfZuOWY/i1d5bhljLGSbGS0XbWS37TBtFV8hqPj0DhLOVbFus
	rl46QORR2GRhJCXhJiXhVyN+Avx2BYlcpg8lLLrXwZufhJZzWL6m067PAmLRUohAm0OlKA1mYHK
	Y3rG5TnSHV/WYkNmDbmnC5oov0QBl/GdPSUjIueulD/0Wkf/TfkCB3i/myetpb3jVluskWukyii
	b/nLuiowMrzlea29wxHtn9GoqDOZQWSDd4dC0cZbyEbGHR4FJ/FufMsIYhzQSgboaeMm/B9vzBq
	xWp3Wr1srQXlzo7/iSKtYpm8U/FyXTWvQXA5zZwRhIIMZonFzmNfdW10rP5TDDY/V5wBECvTlC3
	Up0g+wK8PDTHFQAEy7/JKuDdfgR4g75GNPBtH39bJwHqnjAcunaNWTMwFLw3uGXvHX1l7N7Y6Vd
	OT37szrm2vVnCOlQLpUfxdezkoqSrRbvw09Kvkq7pa6Uch2B3HRh6F2V+htmbji0mGpcyUmMkRE
	IjpxF26DVFQixy0gx6dimAbxI4ynYTenjeeViSU5ZGhwjn4tm7O+d0h16HuPVyaf8Hj4cV
X-Received: by 2002:a05:620a:1788:b0:949:82b5:402d with SMTP id af79cd13be357-94d45e06831mr48927985a.12.1797365412272;
        Tue, 15 Dec 2026 12:10:12 -0800 (PST)
Received: from fedora (ec2-52-70-167-183.compute-1.amazonaws.com. [52.70.167.183])
        by smtp.gmail.com with ESMTPSA id af79cd13be357-94d3f26c51csm23112685a.36.2026.12.15.12.10.11
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 12:10:11 -0800 (PST)
From: Stephen Smalley <stephen.smalley.work@gmail.com>
To: selinux@vger.kernel.org
Cc: plautrba@redhat.com,
	omosnacek@gmail.com,
	jason@perfinion.com,
	jwcart2@gmail.com,
	cathy.hu@suse.com,
	Stephen Smalley <stephen.smalley.work@gmail.com>
Subject: [PATCH v3 29/42] libsepol/cil: compare the categories of context rules as sets
Date: Tue, 15 Dec 2026 15:09:24 -0500
Message-ID: <20261215200938.397364-29-stephen.smalley.work@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261215200938.397364-1-stephen.smalley.work@gmail.com>
References: <20261215200938.397364-1-stephen.smalley.work@gmail.com>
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

cats_compare() returns 0 whenever both levels have categories,
whichever they are, so two levels that differ only in their categories
compare equal. __cil_post_process_context_rules() then takes
filecon, portcon, nodecon, netifcon, genfscon, fsuse, ibpkeycon,
ibendportcon and Xen context rules that differ only in their categories
for duplicates and, with multiple declarations allowed, silently drops
one of them, so the object gets fewer categories than a module asked
for.

Compare the categories as sets. A plain list of categories is left as
written, so it may be in any order and name a category more than once;
look each category up in the other list, and order two unequal sets by
the lowest category that only one of them has, so that the comparison
stays antisymmetric and transitive. Equal sets written differently (in
another order, as a range, a categoryset, an alias, a named level,
range or context, or a macro argument) still compare equal.

Policies that relied on the silent merge now fail to build with a
conflict between the two rules.

Add test_cil_context_cats to "make -C libsepol test".

Reference: ANT-2026-TBRSB09P
Fixes: 4ba19b541d06 ("libsepol/cil: Improve processing of context rules")
Signed-off-by: Stephen Smalley <stephen.smalley.work@gmail.com>
---
 libsepol/.gitignore                           |   1 +
 libsepol/cil/src/cil_post.c                   |  36 +++-
 libsepol/tests/.gitignore                     |   1 +
 libsepol/tests/Makefile                       |  11 +-
 .../tests/regression/test_cil_context_cats.c  | 177 ++++++++++++++++++
 5 files changed, 215 insertions(+), 11 deletions(-)
 create mode 100644 libsepol/tests/regression/test_cil_context_cats.c

diff --git a/libsepol/.gitignore b/libsepol/.gitignore
index 2e7dc4cb0356..e35fad8a7de7 100644
--- a/libsepol/.gitignore
+++ b/libsepol/.gitignore
@@ -6,3 +6,4 @@ utils/sepol_compute_relabel
 utils/sepol_validate_transition
 libsepol.map
 tests/regression/test_conditional_count
+tests/regression/test_cil_context_cats
diff --git a/libsepol/cil/src/cil_post.c b/libsepol/cil/src/cil_post.c
index b9d5696f39a7..a5c6ecd55220 100644
--- a/libsepol/cil/src/cil_post.c
+++ b/libsepol/cil/src/cil_post.c
@@ -70,8 +70,8 @@ static int __cil_expr_list_to_bitmap(struct cil_list *expr_list, ebitmap_t *out,
 
 static int cats_compare(struct cil_cats *a, struct cil_cats *b)
 {
-	struct cil_list_item *i, *j;
-	int rc;
+	struct cil_list_item *i;
+	struct cil_cat *cat, *only_a = NULL, *only_b = NULL;
 
 	if (a == b)
 		return 0;
@@ -80,15 +80,33 @@ static int cats_compare(struct cil_cats *a, struct cil_cats *b)
 	if (!b)
 		return 1;
 
-	/* Expects cat expression to have been evaluated */
+	/*
+	 * Expects cat expression to have been evaluated. A plain list of
+	 * categories is left as written, so it can be in any order and can
+	 * name a category more than once. Find the lowest category that
+	 * only one of the two sets contains.
+	 */
 	cil_list_for_each(i, a->datum_expr) {
-		cil_list_for_each(j, b->datum_expr) {
-			rc = strcmp(DATUM(i->data)->fqn, DATUM(j->data)->fqn);
-			if (!rc)
-				return rc;
-		}
+		cat = i->data;
+		if (!cil_list_contains(b->datum_expr, cat) &&
+		    (!only_a || cat->value < only_a->value))
+			only_a = cat;
 	}
-	return 0;
+	cil_list_for_each(i, b->datum_expr) {
+		cat = i->data;
+		if (!cil_list_contains(a->datum_expr, cat) &&
+		    (!only_b || cat->value < only_b->value))
+			only_b = cat;
+	}
+
+	if (!only_a && !only_b)
+		return 0;
+	/* The set that contains that category sorts first */
+	if (!only_b)
+		return -1;
+	if (!only_a)
+		return 1;
+	return spaceship_cmp(only_a->value, only_b->value);
 }
 
 static int level_compare(struct cil_level *a, struct cil_level *b)
diff --git a/libsepol/tests/.gitignore b/libsepol/tests/.gitignore
index f6a41b370746..5f3276c2cf14 100644
--- a/libsepol/tests/.gitignore
+++ b/libsepol/tests/.gitignore
@@ -1,3 +1,4 @@
 libsepol-tests
 /regression/test_conditional_count
 /regression/test_conditional_order
+/regression/test_cil_context_cats
diff --git a/libsepol/tests/Makefile b/libsepol/tests/Makefile
index 01bf982bf961..a876bc45b63a 100644
--- a/libsepol/tests/Makefile
+++ b/libsepol/tests/Makefile
@@ -59,6 +59,7 @@ $(EXE): $(objs) $(parserobjs) $(LIBSEPOL)
 clean: 
 	rm -f $(objs) $(EXE) regression/test_conditional_count
 	rm -f regression/test_conditional_order
+	rm -f regression/test_cil_context_cats
 	rm -f $(policies)
 	rm -f policies/test-downgrade/policy.hi policies/test-downgrade/policy.lo
 
@@ -68,7 +69,7 @@ clean:
 #   you should either link runtime to your application or manually preload it with LD_PRELOAD
 #
 # when the source code is built with ASan
-test: $(EXE) $(policies) test-conditional-count test-conditional-order
+test: $(EXE) $(policies) test-conditional-count test-conditional-order test-cil-context-cats
 	$(ENV) -i $(MKDIR) -p policies/test-downgrade
 	../../checkpolicy/checkpolicy -M policies/test-cond/refpolicy-base.conf -o policies/test-downgrade/policy.hi	
 	./$(EXE)
@@ -85,4 +86,10 @@ regression/test_conditional_order: regression/test_conditional_order.c $(LIBSEPO
 test-conditional-order: regression/test_conditional_order
 	./regression/test_conditional_order
 
-.PHONY: all policies clean test test-conditional-count test-conditional-order
+regression/test_cil_context_cats: regression/test_cil_context_cats.c $(LIBSEPOL)
+	$(CC) $(CPPFLAGS) $(CFLAGS) $(LDFLAGS) -o $@ $< $(LIBSEPOL)
+
+test-cil-context-cats: regression/test_cil_context_cats
+	./regression/test_cil_context_cats
+
+.PHONY: all policies clean test test-conditional-count test-conditional-order test-cil-context-cats
diff --git a/libsepol/tests/regression/test_cil_context_cats.c b/libsepol/tests/regression/test_cil_context_cats.c
new file mode 100644
index 000000000000..9c34d811ce43
--- /dev/null
+++ b/libsepol/tests/regression/test_cil_context_cats.c
@@ -0,0 +1,177 @@
+#include <stdio.h>
+#include <stdlib.h>
+#include <string.h>
+
+#include <sepol/cil/cil.h>
+
+#define ARRAY_SIZE(x) (sizeof(x) / sizeof((x)[0]))
+
+/*
+ * With multiple declarations allowed, two context rules for the same object
+ * are merged if their contexts are the same and are a conflict otherwise.
+ * Check that the categories of the contexts take part in that decision.
+ */
+
+static const char base[] =
+	"(handleunknown deny) (mls true) "
+	"(class file (read)) (classorder (file)) "
+	"(sid kernel) (sidorder (kernel)) "
+	"(sensitivity s0) (sensitivityorder (s0)) "
+	"(category c0) (category c1) (category c2) (category c3) "
+	"(categoryorder (c0 c1 c2 c3)) "
+	"(categoryalias first) (categoryaliasactual first c0) "
+	"(categoryset c0_c1 (c0 c1)) "
+	"(sensitivitycategory s0 (range c0 c3)) "
+	"(user test_u) (role test_r) (type test_t) "
+	"(userrole test_u test_r) (roletype test_r test_t) "
+	"(userlevel test_u (s0)) "
+	"(userrange test_u ((s0) (s0 (range c0 c3)))) "
+	"(sidcontext kernel (test_u test_r test_t ((s0) (s0)))) "
+	"(allow test_t self (file (read))) ";
+
+/* Each kind of context rule, written around the context */
+static const char *const rules[][2] = {
+	{ "(filecon \"/srv/payroll\" file ", ") " },
+	{ "(portcon tcp 80 ", ") " },
+	{ "(nodecon (10.0.0.1) (255.255.255.255) ", ") " },
+	{ "(netifcon eth0 ", " (test_u test_r test_t ((s0) (s0)))) " },
+	{ "(netifcon eth0 (test_u test_r test_t ((s0) (s0))) ", ") " },
+	{ "(genfscon proc \"/payroll\" ", ") " },
+	{ "(fsuse xattr ext4 ", ") " },
+	{ "(ibpkeycon fe80:: 0x10 ", ") " },
+	{ "(ibendportcon mlx5_0 1 ", ") " },
+};
+
+/* Levels in which the same categories are written in different ways */
+static const char *const same[][2] = {
+	{ "(s0 (c0 c1))", "(s0 (c1 c0))" },
+	{ "(s0 (c0 c1))", "(s0 (c0 c1 c0))" },
+	{ "(s0 (c0 c1))", "(s0 (range c0 c1))" },
+	{ "(s0 (c0 c1))", "(s0 (c0_c1))" },
+	{ "(s0 (c0 c1))", "(s0 (first c1))" },
+	{ "(s0 (c2 c1 c0))", "(s0 (c0_c1 c2))" },
+	{ "(s0 (c3 c2 c1 c0))", "(s0 (range c0 c3))" },
+};
+
+/* Levels with different categories */
+static const char *const different[][2] = {
+	{ "(s0 (c0 c1))", "(s0 (c0))" },
+	{ "(s0 (c0 c1))", "(s0 (c1))" },
+	{ "(s0 (c0))", "(s0 (c1))" },
+	{ "(s0 (c0 c2))", "(s0 (c1 c2))" },
+	{ "(s0 (c0 c1))", "(s0 (c1 c2))" },
+	{ "(s0 (c1 c0))", "(s0 (range c0 c2))" },
+	{ "(s0 (c0_c1))", "(s0 (first))" },
+	{ "(s0 (c0_c1 c3))", "(s0 (c0_c1 c2))" },
+	{ "(s0 (c0))", "(s0)" },
+};
+
+static char messages[4096];
+
+static void keep_message(__attribute__((unused)) int lvl, const char *msg)
+{
+	size_t used = strlen(messages);
+
+	snprintf(messages + used, sizeof(messages) - used, "%s", msg);
+}
+
+/*
+ * Compile the base policy with one rule for each of the two levels, which is
+ * the low level of both contexts if low is set and their high level if not.
+ * Return the result of cil_compile() and the number of filecon rules left.
+ */
+static int compile(const char *const rule[2], const char *level1,
+		   const char *level2, int low, unsigned int *filecons)
+{
+	const char *const levels[] = { level1, level2 };
+	char text[4096];
+	size_t used = strlen(base), i;
+	cil_db_t *db;
+	char *out = NULL;
+	size_t out_len = 0;
+	int n, rc;
+
+	memcpy(text, base, used + 1);
+	for (i = 0; i < 2; i++) {
+		n = snprintf(text + used, sizeof(text) - used,
+			     "%s(test_u test_r test_t (%s %s))%s", rule[0],
+			     low ? levels[i] : "(s0)",
+			     low ? "(s0 (range c0 c3))" : levels[i], rule[1]);
+		if (n < 0 || (size_t)n >= sizeof(text) - used)
+			abort();
+		used += n;
+	}
+
+	messages[0] = '\0';
+	cil_db_init(&db);
+	cil_set_multiple_decls(db, 1);
+	if (cil_add_file(db, "context-cats.cil", text, used) != 0)
+		abort();
+	rc = cil_compile(db);
+	*filecons = 0;
+	if (rc == 0) {
+		if (cil_filecons_to_string(db, &out, &out_len) != 0)
+			abort();
+		for (i = 0; i < out_len; i++)
+			*filecons += out[i] == '\n';
+		free(out);
+	}
+	cil_db_destroy(&db);
+	return rc;
+}
+
+static int check(const char *const rule[2], const char *level1,
+		 const char *level2, int low, int conflict)
+{
+	/* filecon is the one kind that can be listed without a policydb */
+	unsigned int filecons, expected = !strncmp(rule[0], "(filecon", 8);
+	int rc = compile(rule, level1, level2, low, &filecons);
+
+	if (conflict && rc != 0)
+		return 0;
+	if (!conflict && rc == 0 && filecons == expected)
+		return 0;
+	fprintf(stderr,
+		"%s...%swith %s levels %s and %s: expected %s, got %d and %u filecon rule(s)\n%s",
+		rule[0], rule[1], low ? "low" : "high", level1, level2,
+		conflict ? "a conflict" : "one rule", rc, filecons, messages);
+	return 1;
+}
+
+int main(void)
+{
+	unsigned int failed = 0, checked = 0;
+	const char *l1, *l2;
+	size_t r, p;
+	int low;
+
+	cil_set_log_handler(keep_message);
+	for (r = 0; r < ARRAY_SIZE(rules); r++) {
+		for (low = 0; low <= 1; low++) {
+			for (p = 0; p < ARRAY_SIZE(same); p++) {
+				l1 = same[p][0];
+				l2 = same[p][1];
+				failed += check(rules[r], l1, l2, low, 0);
+				failed += check(rules[r], l2, l1, low, 0);
+				checked += 2;
+			}
+			for (p = 0; p < ARRAY_SIZE(different); p++) {
+				l1 = different[p][0];
+				l2 = different[p][1];
+				/* Control: each is fine when not contradicted */
+				failed += check(rules[r], l1, l1, low, 0);
+				failed += check(rules[r], l2, l2, low, 0);
+				failed += check(rules[r], l1, l2, low, 1);
+				failed += check(rules[r], l2, l1, low, 1);
+				checked += 4;
+			}
+		}
+	}
+	if (failed) {
+		fprintf(stderr, "context categories: %u of %u checks failed\n",
+			failed, checked);
+		return 1;
+	}
+	printf("context categories: %u checks passed\n", checked);
+	return 0;
+}
-- 
2.56.1

