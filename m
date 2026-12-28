Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.222.180
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798492104;
	b=rbaBxwMGEYqklCpBxWpWMU3EJohAN9+wdQAYlW01uIk71T2Nef3dI3LQv+xviUo4x89a
	 SNK5SneHsPAeOhS23LeFz2frS2Z9p7VpgX0OltpjSRZBbBBUDMGYiMcEWqNNt2pI7N4L0
	 Nykv5mZ8Fq06UzndTJQCPOc61TKc4vKVbn71YlQqdwSNc0IF2IL6ZD8yPPysKGF3UJv1r
	 gC1WOWyYx6UgjDFh0BwD92upkApad7OCMISKJp+itjK9WuMgVhCX+S+nY4lp8F7GI/v36
	 gsyGi0dPfm7xFp4/HLHhG2eO3Pw9nhKLohdKkK4Ap0Nj2O9t3foD/yAORhP8IHZ7d6Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798492104;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=XzIwpNYLLDQfSDHOJYbbVm8MAZQnsneVofk1QUIpJTA=;
	b=mNXETqAw21zdcBZ+OjEC99YfTRTVFVf3YaKP6aIzhC5rtl0uIm5/LCP2cqKzlXQBOLVV
	 6vwunkn58E8DHv5tcsRm6dw2+PVb/RcStNqyajT6WO5LBpKTqQIBDm0t8dzLWUYwlWDSV
	 fl87iEXYacqvY1PqWrpK4/ZjaWYb1eeb5mQ9OsUhtjYIvdaTwu+pchcBJNvrbhF3Lp1lZ
	 s4xgvY25++L/rPvxFuDf7L3gTXpMKKXJynPv3VQ/sehFRHVAbtlz/qxHC/DEcHpdlkl/Z
	 2an76taMyfG4i4u8Y7Hk0dChg0TU+PyxN01JZPtyGlMuFXMJbpf62Q2mncIjZ75KEXw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=PtM1738P;
	arc=none smtp.remote-ip=209.85.222.180
Received: from mail-qk1-f180.google.com (mail-qk1-f180.google.com [209.85.222.180])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 386DC606A682
	for <selinux@vger.kernel.org>; Mon, 28 Dec 2026 21:08:24 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 386DC606A682
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=PtM1738P
Received: by mail-qk1-f180.google.com with SMTP id af79cd13be357-94c649bfee7so428105185a.0
        for <selinux@vger.kernel.org>; Mon, 28 Dec 2026 13:08:24 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798492103; x=1799096903; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=XzIwpNYLLDQfSDHOJYbbVm8MAZQnsneVofk1QUIpJTA=;
        b=PtM1738PsbxpC36rz67Lq7mN6aHbS7y2s+6nxJiQYzVxEbHII5yM/hBe5wef4IBBVL
         CYzAqKEPfjb3Le0cy3qttx5ISqKQXV6PuiiRU/Z4DV0XVfPOl0hswGbnMa4ZgtSqhBc5
         D0XiUOdly6yIDsup1knIefyFkopuLiIZ12D4xmHpEzXyfq7pOLw6EwkV8IODrCGfBMk8
         oucZVgyfvsmKoly66d3z7RlbyLGZuKPzafzMRznKJTdTBpX+iKGRtR/7UuJuPPnSOVui
         Arcxu1QZTngtaF41TqokZ+sL1FvQUI+iOYfqqVHr3Rq4huKNX2O8L+gbcqbNJ6l4gd7c
         L7ng==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798492103; x=1799096903;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=XzIwpNYLLDQfSDHOJYbbVm8MAZQnsneVofk1QUIpJTA=;
        b=iG1tvpW8aCUmMO/haa+qTfDIm5C8DQB6ClWrBigUudjJfysP5K4UXuSZdF4C2iTRoW
         kqSsNKQqwMtWxxoia1rcWihjxTUP8cHwQ9tgKa9MjDcKXlbRAdq++9GoFqVqRn7JfLLN
         B3cVZNU2zLut/4+bQwNBN4e/XiLAYzxv93kIz5vkv4UMzFKIaX451PB9x4/yDbbF7kaI
         l3v832tdhjvcIJDeAOXDWR0oz/XzWBXybBt9hE3Esh9fDWAJXlqIz6+GGgMrbw6NhZB/
         /VHUJulPeyYW5mksjpjc2Ct/NedfHc81hZMcDj9iml9Sblh7V/zFbtRUXVjcSxQEmIU2
         sGtw==
X-Gm-Message-State: AB4q+uHj9VDNrrqsuXiMyDvjRePlQ5uxoF5iyTX1GiLY7lhwAPA/bdUJ
	2PsL7HjMxlw8Btpb1laNx6AhBFSTk+QE5HCaFdG8lA4h8aks15CosPjVop90vRKe
X-Gm-Gg: AZFdTZdNLdrWRzM+Ysh6walHO704zoXLA96+5ln7LaU2m+kOoXRwytNwKX4fgZFuP+I
	xGH2X0iSPfXuB9Au1qZin5XTfXdiJBtpVlwuE8vYtS/tV3woSgq7H5nHM9NE6sa1hAvs0bwyVjU
	ZyDZtPU5qExSii5zzVJWPdoG7JKPrQgY+ARV60WqE7IIAjo45lRHPsxhDDWpR+HDP/YC7cenU5T
	50QQ1Wo+9U40sbpccOCD4kX0zIvxxu8yK9TCy9WWYmGRNM3GfctZDaEN18TjIv/KIbQEDqd+6/k
	3u0LToDIKy/2WlNLe8+OSAmNupY7yyEfYgKLyMKmbwLVnJcdDlnT/A7gLBfRvMZFukopV7SeKbF
	+h7xQXBwZf04ok4zSAtlu5HDOugqyQ9P5gCawpF8UuSflnNdGW7PeQkpLVec1FoQS5syiMXWVSp
	05mjyVsJkJ7cOuVtypGH3lYNe8tjtz6mFkmYbCoPDycc2//twZeMK3x5fFXgMqI/M0tj1DytYlb
	vXSZdL6IIQe2cvyP2UJ2Znjflo1IqHFPNhkrUNXJDIE3Fjc37rPHpG+DhAR8gijdrsnJgz8UUWO
	vGEUUMx3xxFsfwrltnEj95pUunYBzL9gtIjUJKyjFNKNkMn+lNzY1zag8UVSQKHLyW/zKPQ15/k
	C1qP4lGEZvS8QlSe2u3ftaTKeNq7JR7ap/RtD/3iBBKE0DkmsXIfXRWsBlvVRpzEB/p3oLHMKqC
	Se5EvuLWE4rsrB2gnsdGUjFWlt/RoD+d7pa/nFli81k8tHT36Z1Au+29F+Ma0pKZr/Vkxk3w==
X-Received: by 2002:a05:620a:199f:b0:956:e992:c3ab with SMTP id af79cd13be357-956e992c408mr3399957085a.1.1798492103130;
        Mon, 28 Dec 2026 13:08:23 -0800 (PST)
Received: from fedora (ec2-52-70-167-183.compute-1.amazonaws.com. [52.70.167.183])
        by smtp.gmail.com with ESMTPSA id af79cd13be357-951df9f7de6sm2206175685a.26.2026.12.28.13.08.22
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 28 Dec 2026 13:08:22 -0800 (PST)
From: Stephen Smalley <stephen.smalley.work@gmail.com>
To: selinux@vger.kernel.org
Cc: plautrba@redhat.com,
	omosnacek@gmail.com,
	jason@perfinion.com,
	jwcart2@gmail.com,
	cathy.hu@suse.com,
	Stephen Smalley <stephen.smalley.work@gmail.com>
Subject: [PATCH 122/423] libsepol/cil: do not let an in-statement refill a disabled optional
Date: Mon, 28 Dec 2026 16:01:13 -0500
Message-ID: <20261228210648.3758819-122-stephen.smalley.work@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261228210648.3758819-1-stephen.smalley.work@gmail.com>
References: <20261228210648.3758819-1-stephen.smalley.work@gmail.com>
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

The rules that an in-statement adds to an optional block get into the
policy although the block is disabled, where it is disabled by a
tunableif on a tunable, or a blockinherit of a block, that is not
there:

    (optional o
        (blockinherit missing))
    (in after o
        (allow app_t secret_t (file (read))))

Nothing is said.

The statements of a disabled optional are removed and its node stays.
Since commit 67a8dc8117e0 nothing says of the node that the optional
is disabled, so an in-statement that is applied later puts its
statements below it, and all of them resolve.

Keep in the node that the optional was disabled, copy that with the
node, and remove the statements of such a node again whenever the end
of them is reached.

The in-statement itself is still applied.  One input that compiled
before is refused now: where o is disabled by an unknown tunable,
"(in o (optional p))" and "(in after p ...)" end with "Failed to
resolve in-statement" for the second, because p is removed before it
is applied.

Reference: ANT-2026-O5AK6O4V
Fixes: 67a8dc8117e0 ("libsepol/cil: Allow duplicate optional blocks in most cases")
Signed-off-by: Stephen Smalley <stephen.smalley.work@gmail.com>
---
 libsepol/cil/src/cil_copy_ast.c    |   1 +
 libsepol/cil/src/cil_resolve_ast.c |   6 +-
 libsepol/cil/src/cil_tree.c        |   1 +
 libsepol/cil/src/cil_tree.h        |   1 +
 libsepol/tests/libsepol-tests.c    |   2 +
 libsepol/tests/test-cil-optional.c | 177 +++++++++++++++++++++++++++++
 libsepol/tests/test-cil-optional.h |  10 ++
 7 files changed, 197 insertions(+), 1 deletion(-)
 create mode 100644 libsepol/tests/test-cil-optional.c
 create mode 100644 libsepol/tests/test-cil-optional.h

diff --git a/libsepol/cil/src/cil_copy_ast.c b/libsepol/cil/src/cil_copy_ast.c
index 44e1917583f5..8151f5a36627 100644
--- a/libsepol/cil/src/cil_copy_ast.c
+++ b/libsepol/cil/src/cil_copy_ast.c
@@ -2075,6 +2075,7 @@ static int __cil_copy_node_helper(struct cil_tree_node *orig,
 		new->parent = parent;
 		new->line = orig->line;
 		new->hll_offset = orig->hll_offset;
+		new->disabled = orig->disabled;
 		new->flavor = orig->flavor;
 		new->data = data;
 
diff --git a/libsepol/cil/src/cil_resolve_ast.c b/libsepol/cil/src/cil_resolve_ast.c
index d0a1b76921bf..a073e73ccd81 100644
--- a/libsepol/cil/src/cil_resolve_ast.c
+++ b/libsepol/cil/src/cil_resolve_ast.c
@@ -4490,9 +4490,13 @@ static int __cil_resolve_ast_last_child_helper(struct cil_tree_node *current,
 	} else if (parent->flavor == CIL_OPTIONAL) {
 		struct cil_tree_node *n = parent->parent;
 		if (args->disabled_optional == parent) {
+			parent->disabled = CIL_TRUE;
+			args->disabled_optional = NULL;
+		}
+		/* Also drop what an in-statement put in after it was emptied */
+		if (parent->disabled) {
 			*(args->changed) = CIL_TRUE;
 			cil_list_append(args->to_destroy, CIL_NODE, parent);
-			args->disabled_optional = NULL;
 		}
 		args->optional = NULL;
 		while (n && n->flavor != CIL_ROOT) {
diff --git a/libsepol/cil/src/cil_tree.c b/libsepol/cil/src/cil_tree.c
index e35699151551..ec429f4e3c8d 100644
--- a/libsepol/cil/src/cil_tree.c
+++ b/libsepol/cil/src/cil_tree.c
@@ -237,6 +237,7 @@ void cil_tree_node_init(struct cil_tree_node **node)
 	new_node->flavor = CIL_ROOT;
 	new_node->line = 0;
 	new_node->hll_offset = 0;
+	new_node->disabled = CIL_FALSE;
 
 	*node = new_node;
 }
diff --git a/libsepol/cil/src/cil_tree.h b/libsepol/cil/src/cil_tree.h
index 31b1d79cc71c..f20f411db06a 100644
--- a/libsepol/cil/src/cil_tree.h
+++ b/libsepol/cil/src/cil_tree.h
@@ -48,6 +48,7 @@ struct cil_tree_node {
 	enum cil_flavor flavor;
 	uint32_t line;
 	uint32_t hll_offset;
+	uint32_t disabled; //Set on an optional node once it is disabled
 	void *data;
 };
 
diff --git a/libsepol/tests/libsepol-tests.c b/libsepol/tests/libsepol-tests.c
index 983cb3119891..b90fcf4e36f3 100644
--- a/libsepol/tests/libsepol-tests.c
+++ b/libsepol/tests/libsepol-tests.c
@@ -41,6 +41,7 @@
 #include "test-cil-ast-size.h"
 #include "test-cil-resolve-name.h"
 #include "test-cil-macro.h"
+#include "test-cil-optional.h"
 #include "test-cil-constraint.h"
 #include "test-permissive.h"
 #include "test-mls-cats.h"
@@ -112,6 +113,7 @@ static bool do_tests(int interactive, int verbose)
 	DECLARE_SUITE(cil_ast_size);
 	DECLARE_SUITE(cil_resolve_name);
 	DECLARE_SUITE(cil_macro);
+	DECLARE_SUITE(cil_optional);
 	DECLARE_SUITE(cil_constraint);
 	DECLARE_SUITE(permissive);
 	DECLARE_SUITE(mls_cats);
diff --git a/libsepol/tests/test-cil-optional.c b/libsepol/tests/test-cil-optional.c
new file mode 100644
index 000000000000..a5131c8b5181
--- /dev/null
+++ b/libsepol/tests/test-cil-optional.c
@@ -0,0 +1,177 @@
+#include "test-cil-optional.h"
+
+#include "helpers.h"
+
+#include <sepol/cil/cil.h>
+#include <sepol/policydb.h>
+#include <sepol/policydb/avtab.h>
+#include <sepol/policydb/hashtab.h>
+
+#include <stdbool.h>
+#include <string.h>
+
+extern int mls;
+
+static const char base[] = "(class file (read write))\n"
+			   "(classorder (file))\n"
+			   "(sid kernel)\n"
+			   "(sidorder (kernel))\n"
+			   "(category c0)\n"
+			   "(categoryorder (c0))\n"
+			   "(sensitivity s0)\n"
+			   "(sensitivityorder (s0))\n"
+			   "(user u)\n"
+			   "(role r)\n"
+			   "(userrole u r)\n"
+			   "(userlevel u (s0))\n"
+			   "(userrange u ((s0) (s0)))\n"
+			   "(type kernel_t)\n"
+			   "(roletype r kernel_t)\n"
+			   "(sidcontext kernel (u r kernel_t ((s0) (s0))))\n"
+			   "(allow kernel_t self (file (read)))\n"
+			   "(type app_t)\n"
+			   "(type data_t)\n";
+
+/* Each of these fails to resolve in a pass before in-statements are applied. */
+#define BAD_TIF "(tunableif missing (true (allow app_t self (file (read)))))"
+#define BAD_INHERIT "(blockinherit missing)"
+
+/* The one rule whose presence in the binary policy is checked. */
+#define RULE "(allow app_t data_t (file (read)))"
+
+int cil_optional_test_init(void)
+{
+	return 0;
+}
+
+int cil_optional_test_cleanup(void)
+{
+	return 0;
+}
+
+/* Build a policy from base plus cil and tell whether it contains RULE. */
+static bool has_rule(const char *cil)
+{
+	cil_db_t *db = NULL;
+	sepol_policydb_t *sepol_db = NULL;
+	const type_datum_t *stype, *ttype;
+	const class_datum_t *tclass;
+	avtab_key_t avkey;
+	bool found;
+	int rc;
+
+	cil_db_init(&db);
+	cil_set_mls(db, mls);
+
+	rc = cil_add_file(db, "base.cil", base, strlen(base));
+	CU_ASSERT_FATAL(rc == SEPOL_OK);
+	rc = cil_add_file(db, "test.cil", cil, strlen(cil));
+	CU_ASSERT_FATAL(rc == SEPOL_OK);
+	rc = cil_compile(db);
+	CU_ASSERT_FATAL(rc == SEPOL_OK);
+	rc = cil_build_policydb(db, &sepol_db);
+	CU_ASSERT_FATAL(rc == SEPOL_OK);
+
+	stype = hashtab_search(sepol_db->p.p_types.table, "app_t");
+	CU_ASSERT_PTR_NOT_NULL_FATAL(stype);
+	ttype = hashtab_search(sepol_db->p.p_types.table, "data_t");
+	CU_ASSERT_PTR_NOT_NULL_FATAL(ttype);
+	tclass = hashtab_search(sepol_db->p.p_classes.table, "file");
+	CU_ASSERT_PTR_NOT_NULL_FATAL(tclass);
+
+	avkey.source_type = stype->s.value;
+	avkey.target_type = ttype->s.value;
+	avkey.target_class = tclass->s.value;
+	avkey.specified = AVTAB_ALLOWED;
+	found = avtab_search(&sepol_db->p.te_avtab, &avkey) != NULL;
+
+	sepol_policydb_free(sepol_db);
+	cil_db_destroy(&db);
+
+	return found;
+}
+
+/* Whatever an in-statement adds to a disabled optional is dropped with it. */
+static void test_cil_optional_in_disabled(void)
+{
+	CU_ASSERT_FALSE(has_rule("(optional o " BAD_TIF ")\n"
+				 "(in o " RULE ")\n"));
+	CU_ASSERT_FALSE(has_rule("(optional o " BAD_TIF ")\n"
+				 "(in after o " RULE ")\n"));
+	CU_ASSERT_FALSE(has_rule("(optional o " BAD_INHERIT ")\n"
+				 "(in after o " RULE ")\n"));
+	CU_ASSERT_FALSE(has_rule("(optional o " BAD_INHERIT ")\n"
+				 "(in after o (type x))\n"
+				 "(optional p (roletype r x) " RULE ")\n"));
+	CU_ASSERT_FALSE(has_rule("(optional o " BAD_TIF ")\n"
+				 "(in o (optional p))\n"
+				 "(in p " RULE ")\n"));
+}
+
+/* A disabled optional stays disabled when it is copied somewhere else. */
+static void test_cil_optional_in_disabled_copy(void)
+{
+	CU_ASSERT_FALSE(has_rule("(block t\n"
+				 "  (blockabstract t)\n"
+				 "  (optional o " BAD_INHERIT "))\n"
+				 "(block b (blockinherit t))\n"
+				 "(in after b.o " RULE ")\n"));
+	CU_ASSERT_FALSE(has_rule("(block b)\n"
+				 "(in b (optional o " BAD_TIF "))\n"
+				 "(in b.o " RULE ")\n"));
+	CU_ASSERT_FALSE(has_rule("(macro m () (optional o " BAD_TIF "))\n"
+				 "(in after m.o " RULE ")\n"
+				 "(call m)\n"));
+}
+
+/* Disabling one optional does not affect another one of the same name. */
+static void test_cil_optional_in_same_name(void)
+{
+	CU_ASSERT_TRUE(has_rule("(optional o " BAD_TIF ")\n"
+				"(optional o " RULE ")\n"));
+	CU_ASSERT_TRUE(has_rule("(optional p\n"
+				"  (optional o " BAD_TIF ")\n"
+				"  " BAD_INHERIT ")\n"
+				"(optional o)\n"
+				"(in after o " RULE ")\n"));
+	CU_ASSERT_FALSE(has_rule("(block b\n"
+				 "  (optional p\n"
+				 "    (optional o)\n"
+				 "    " BAD_INHERIT "))\n"
+				 "(in b (optional o " BAD_TIF "))\n"
+				 "(in after b.o " RULE ")\n"));
+}
+
+/* An optional without statements is enabled and can be added to. */
+static void test_cil_optional_in_empty(void)
+{
+	CU_ASSERT_TRUE(has_rule("(optional o)\n"
+				"(in o " RULE ")\n"));
+	CU_ASSERT_TRUE(has_rule("(optional o)\n"
+				"(in after o " RULE ")\n"));
+}
+
+int cil_optional_add_tests(CU_pSuite suite)
+{
+	if (NULL == CU_add_test(suite, "cil_optional_in_disabled",
+				test_cil_optional_in_disabled)) {
+		CU_cleanup_registry();
+		return CU_get_error();
+	}
+	if (NULL == CU_add_test(suite, "cil_optional_in_disabled_copy",
+				test_cil_optional_in_disabled_copy)) {
+		CU_cleanup_registry();
+		return CU_get_error();
+	}
+	if (NULL == CU_add_test(suite, "cil_optional_in_same_name",
+				test_cil_optional_in_same_name)) {
+		CU_cleanup_registry();
+		return CU_get_error();
+	}
+	if (NULL == CU_add_test(suite, "cil_optional_in_empty",
+				test_cil_optional_in_empty)) {
+		CU_cleanup_registry();
+		return CU_get_error();
+	}
+	return 0;
+}
diff --git a/libsepol/tests/test-cil-optional.h b/libsepol/tests/test-cil-optional.h
new file mode 100644
index 000000000000..bcaab4429f7e
--- /dev/null
+++ b/libsepol/tests/test-cil-optional.h
@@ -0,0 +1,10 @@
+#ifndef TEST_CIL_OPTIONAL_H__
+#define TEST_CIL_OPTIONAL_H__
+
+#include <CUnit/Basic.h>
+
+int cil_optional_test_init(void);
+int cil_optional_test_cleanup(void);
+int cil_optional_add_tests(CU_pSuite suite);
+
+#endif
-- 
2.56.1

