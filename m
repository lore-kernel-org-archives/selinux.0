Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.160.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797275871;
	b=h0It0Fw+fgfbyIJxqJoOEpIDzGKynzPomckr0G7502eCMRNRI4VS1JAKLY8dHZ8XWass
	 AHDwvIukK90crXOCwBQAm1Rjt+3RDPudmeaueV1e9S6B8RXbRCoUjNumlcTZXdOFqk1PR
	 HvBk863eydxrW3oouE9LyTWZQ1lK/ZrQOD+dpoIq+TdMJVEGRbGe7sTDTk5It8GLDwQ4i
	 gzWyQtPgV8u/0HpmYD9c0qpoHi5RmjQ2PrDeRaTZ+81liKrTXjTVQ+GKTJIlBXglZbfGI
	 ID1p3P7YvhYtH8sJWqquMgIC0lFCVodg6d2yM9C27CWnOBhlkc3P+zOs9T0O2XlZslg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797275871;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=wM0fFfoeEXJupCnyWMlAWXWLKzNxeiYgwF0iqvpEoKU=;
	b=uVkmkbtWnm5Rpd4Zh/Z+eKQlwc4B1uMKqlvx1JmSinbB0CQYDpRyZ7/r1OaurGBp6Nn6
	 KpEZB8pAqbIN/jNbHaPU45ptV7NCTWp7iaytGmoVJkeNsiyiT/dJ5V9dySHACw1ocro2d
	 XwwCDWIdzX50n1UguLByJpPZ4ye19TnsYYF9bI7Jq7mxehbksaEAVLhy98bYOP0xFGjsn
	 0xvxk26afx/rjeET2yfVQJgXYaZSEgm0BF/UdB7cWz/5P772JDbNGrfIjWBaRo/k03lFc
	 7niM4hTNEc+FIyy/kdyyZQ9LfkIK6tqXszi/FphaSPKk1q6D7Q1RLZ9ac7qVyrS1Pbg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Smvm9y5i;
	arc=none smtp.remote-ip=209.85.160.172
Received: from mail-qt1-f172.google.com (mail-qt1-f172.google.com [209.85.160.172])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B3335606A322
	for <selinux@vger.kernel.org>; Mon, 14 Dec 2026 19:17:50 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B3335606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Smvm9y5i
Received: by mail-qt1-f172.google.com with SMTP id d75a77b69052e-5366ae57896so32166561cf.3
        for <selinux@vger.kernel.org>; Mon, 14 Dec 2026 11:17:50 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797275870; x=1797880670; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=wM0fFfoeEXJupCnyWMlAWXWLKzNxeiYgwF0iqvpEoKU=;
        b=Smvm9y5iABiSqNKCiihuyzxkainnHghg1MUNSgdJB33Hv9uFt8s0xqN1wXyrobQXsN
         SPg9hvJqCfXCRFKYLfnO4ClSOADhUcbsD3VUm43zxsQ0vHPCFMpzH6w+TMrKdkUElN01
         xKvAI1NyGvZDtDRtZ4fUJN0z1JK5tejIq/J/CDKpdGnRJ8TvGv3O3LlzhBprybo8E4tl
         DSwmwhGPj+8MO+s7uFdhDTcNWLaDCFn4BYa5Gaywx66dNIFz6EguZLKEUtTExF7aDUUP
         dqXI+QeOLUhlaBwwXikMtRgaeWZ9F69gZsXDAcfyZafcEnsBjOJTdZVHsBuNpga/UyPU
         JeQQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797275870; x=1797880670;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=wM0fFfoeEXJupCnyWMlAWXWLKzNxeiYgwF0iqvpEoKU=;
        b=pKaOoC+SCQ8nclJpgCV5cawuICv+HAoMBE5w2Dkn5kXW7T9c+p5i1Jhr4w7/wUP4/s
         bRtmSxsS91w/Hro1RBOM67Obp/FH1NmOk8iq7F3kSba20dv4YL3S6HO2FIOvCnKw/T0h
         aLLDS6FkEe7vhMu0G1KjTdx7q5063Z//ya+nqm2opkU+Gh6rMe9H/n9VG/nMEm56EZj6
         G0BmAxZ5ycU3dRyAZRLBfdmP+AJtCmd6Tm3ru0WxSCmE9OIH9kWfYUrSDxdPg/YuNiJu
         3SHuw4Dt96LoaFyEta/WxiQ/GnLV3W0bUWk5qwMN3Un4682jYYeZON14XQeDpHy381qm
         eB3g==
X-Gm-Message-State: APuU4Z8d1NmfI0y4eah17XeJ1gNU2jZMJ6YJ6PtuQvIx7/1t4e53cW/N
	7ZJEZPh1li0n6FHlbI02IxMYWVAb9TPQyMW+89HizKiGjTL0oe9oKgrLsOTW1VgY
X-Gm-Gg: AZFdTZfAGBIUWYYasbLYh9l6Acr9gu8LOEymGN4+6FhK8ecSDPkkcsw7Ak/X3Gyx0zw
	u3WYVu9P8uhS9v6sZOEEUOCVarw1lZ8/9wJBSsWbkuPBzZ7jfHYlspkxqQbbzbge5lPTTvKqtCW
	/DTpYs8ddRrcpQ+w1f0K0T/alGXOFFibVQNyTVTsHeqW8Swbsg1M6QkH/FtdLmPkWqfKQoGhCR3
	iPfXtnRLcRWQy68sT4CE323Kxtw9iAXEj/orBtskpBq2PcrfwZHIpCg2vx9ftzwTc2wHnBhU7Qm
	5iI6FtIFqMvTcAgT7NXu49yRfehZ5AGUEZooNRm4Jp8/wOSM4LpCguA+2FY4SfV0C53Hva3sV4o
	372JC8+xkyZ5YQH311MKCv+0R0fRx7Eeup36xjlu0Zep422fTuJesMIuDBkTnqo8OucULuyZZ6l
	mxAqRAhoCTGD/D7Z15ZKKznW/QqTAdeZHHV/YHqPZPBG3bM38W9py5RbAWW9qp2QBYnFgcyYmxt
	Gga/7YKx+LojTfHA0zaHjhQEyj34Xnq56o9ipp9gtWujD2A8iFPjidMoWMK+BMXahrkbgh+0We7
	Uy0aNuuLgNBKz0wfb4Q1FgKshumK+Dz6ZcEuuK//0Qih+b2Ju3RfwGR+YztbqKDr5fyVBMrO9ns
	Ubqvu/4prt+U8DYD0TIHqljtLtAgSrEqT7enP+U+bV87xj8GhMS1nABMDeG6PpZtc1o/TOQfB66
	bwM/RtwNE4AbThLRX2dofOXRJwOUlSVjD9XafmsncIz+JAPRLaCcDULPNeBwrhmnRYeCfQ
X-Received: by 2002:a05:622a:1923:b0:55d:3669:e04e with SMTP id d75a77b69052e-55eab5709dfmr113853391cf.22.1797275869669;
        Mon, 14 Dec 2026 11:17:49 -0800 (PST)
Received: from fedora (ec2-52-70-167-183.compute-1.amazonaws.com. [52.70.167.183])
        by smtp.gmail.com with ESMTPSA id d75a77b69052e-55f2fd49a91sm47384401cf.13.2026.12.14.11.17.49
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 11:17:49 -0800 (PST)
From: Stephen Smalley <stephen.smalley.work@gmail.com>
To: selinux@vger.kernel.org
Cc: Stephen Smalley <stephen.smalley.work@gmail.com>
Subject: [RFC PATCH 20/33] libsepol/cil: compare the categories of context rules as sets
Date: Mon, 14 Dec 2026 14:16:48 -0500
Message-ID: <20261214191702.217800-20-stephen.smalley.work@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261214191702.217800-1-stephen.smalley.work@gmail.com>
References: <20261214191702.217800-1-stephen.smalley.work@gmail.com>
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

