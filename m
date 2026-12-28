Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.222.173
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798492095;
	b=pJeiXEyYr3Ci1hZUwx6SfKI00rgQKeE8mUE6xThAmfBvFdcE2K0wrmyd4wGcZuVVpKt0
	 HGlPJtKouhZGgmP62QiOWFSHKw3xd4liYsP0c11jhTRviEy+K7FdsJunlt9VUp5k8Uy/g
	 +Z3+Z/CaYT87g3MikX2h/ZwMiBYhz3b6AXKMAgbqoyXkmu03zd8EYp+hSxs3sAtMgyoq9
	 PaEZVzz/OwVpR1GBDr2/IaKKXlWOUrPN1LNCSDUt0G8Ubb4cxw9rkO61dGruepIN58hDZ
	 BzEtlgCeHfbFvfeny4mSyQ/ux9J4Biz2jlWi8fDPtM6kwxsIwNJ6wRVQETRY0FA8Jmw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798492095;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=9ns8B1vNf6lp64dgziL6aS8B+3r6TjrU6w2pgknty1g=;
	b=5BjZaLitEtwtaBbDqeLtEitZ2DJr1cfcfmJ/9FvRLKwNFq7OGoRWW5BUFnik3HP/Aq8B
	 UFWXwlkRO8cQtfdpFhBdxkxc3WHgOZc4lHmMxbzZkSd4kqtmYnGys6PBTNsWLEzkbuRui
	 AGnpDvdhiSbeEQ98IimP+l61iYllQ6F1Tj6RWMN1y9J1d/xzALbue1oJDl/gC+OsnRjWU
	 WDjub8Y8HLb3Pn44zPM/KAfn29GPJw4Ss7lUNtaNuyV/zKLrMrXmEJxnq7TLXrLSNrR7F
	 GCvN3EEhf+/ju/vxDMajroMc3O6n/fH20XLHjSP5Sdd2rLK5aNawXoU//5U2YUu7M2g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=IbwFUJnM;
	arc=none smtp.remote-ip=209.85.222.173
Received: from mail-qk1-f173.google.com (mail-qk1-f173.google.com [209.85.222.173])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 114D1606A335
	for <selinux@vger.kernel.org>; Mon, 28 Dec 2026 21:08:14 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 114D1606A335
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=IbwFUJnM
Received: by mail-qk1-f173.google.com with SMTP id af79cd13be357-94c9138f7edso725137085a.1
        for <selinux@vger.kernel.org>; Mon, 28 Dec 2026 13:08:14 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798492094; x=1799096894; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=9ns8B1vNf6lp64dgziL6aS8B+3r6TjrU6w2pgknty1g=;
        b=IbwFUJnMTtk7yGi8c7LOAyMwRgZnYYKXn+hEGvpNliY6ZvOl6lKrfU4o6Txh35OzK6
         KNVzB+pPxz8zvOJMibDhnDlK/uU9+7jeTDsd9c0mhJrhvc92Wgd5zmRRqK+cb9zul/QJ
         KOQNC9CgjAzO6RDS1bZQnq3j/WNa1Mjfvp8SPIV95zH0oGy7lF7Ma4Wy9H4+xtqz7xMf
         Zf+2jBNra58ggZdTCO989mv7sjFmtMVJ+M7E0LdSGPgE1rAWfLxVzp0Z7BNbqm2ncqC4
         SmwIh/iWm8ISvcq/+HVx+9M/JA/qdYX92O455xzof09qYbrjcxpyvaUUSNrnW48WAvPv
         IoGA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798492094; x=1799096894;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=9ns8B1vNf6lp64dgziL6aS8B+3r6TjrU6w2pgknty1g=;
        b=OuuwmFOrrLcXoyUidRSNNwjfU5mGuIjY4+ZU3r/gIO8j5fpNusC7YpQLGjqnSEA2cD
         sdsb+WNyNE9fKAr82PGKuKls1niFdRnkG25uJowz44rLCToI1CGJeDe6zHWIlru1i7cq
         EQCTFw+aMA5rHKY7zGgqmdcKkV65ligQ3rYfYePZ5oD3dJkaTQ+oXUrWarprlD9w1hSC
         1yV3iADAtzispcJFmoMmlE+DrTAVt02yA98tEVi1ucbsg18AZkOgX2xZelz7b9f0nRrf
         O739WSwLi2mtuzDO1Y2sA5i3ONrIW1O/2WpwZ9ee037zGxIpLQ3kHyK2W5Ltj8RNk3Zy
         VWKQ==
X-Gm-Message-State: AB4q+uGQW9AViMzkR1br6r0yFyNaA3yeVRX047aFZoYqXzL9HD7Kujta
	RnUt6Ytvr5pACVKI4Ddh1RAYjqCNrw7nGpjm2v8INDTjRPp4szs9mmNELXLJmJhd
X-Gm-Gg: AZFdTZdBf3n9R/wV1mLhuXPQFJ75N1lnL+vhD4fG5p88h8TjXmF0kR7/q6hdCefc5pV
	mz+mB9W3Topef75nNNJ0a21s7iTpHADToX7/te+MaxD6urKukCiYV1xdWu8sGNakWDSv6grwVoc
	oKSUN9UmDXFg20s8pC7CUB7lfM10AzX2o+x2eBxXttJDayXB2XfGlG7Z3gKCtCLGGL7MUmjST2d
	RVpZtt2AGK4xnYtmihht3Ty1cTk/nfh2DufxnRoX8SvyGMuEjzwt2uFEG2lWT0xKcwnLsC1931P
	6TOx06c4tfImMH55IECMjiVUyXOkid2CdfM40RPO7htdCqjhV0r2YC8cE2H73CL4SkIi6GRkf1n
	0EMeQyssNQktA8sBiOrzWqPUKFlVxSBzjI/3qrxFgvaaZQu0Yr4YOyUJseUAZG3UEwO1lPgDY8d
	AI2KVOjrsJD8s8P6Dfd7S8TCUgyQ2gLATDUn/zvFLYfYkRiVz4uUY2zoqbZRjHvlfkAG4xCLLU0
	zNunP78cbsUjhmNfhORYxXKIcJ952DucR80LON71uqwgxk7cNKFyTKk9JtgoEc8k1DxRj3d+lX6
	YSbFMuHVQV8LgXrGLgqIQYuPM7yvMXDLPXOSLR55G/bB17HlTC+VGXHuRXExHuJZm0p8a3MXX1W
	8rbfQQFbXz3pbopQoqeq2SsXxGIqXUXFo1y2fuQatmZMt/ULRK3DB0QzMsZ+WFPMXSf4G0g0CFT
	sZ7nq2I/xS8baJp3G1d0IF4e1896dwShshRWNL0r6cqsjr+WEP2n3UaGXM2uCmE/MnnvEp
X-Received: by 2002:a05:620a:448b:b0:949:6841:60d4 with SMTP id af79cd13be357-9562b2684aamr3762774785a.24.1798492094055;
        Mon, 28 Dec 2026 13:08:14 -0800 (PST)
Received: from fedora (ec2-52-70-167-183.compute-1.amazonaws.com. [52.70.167.183])
        by smtp.gmail.com with ESMTPSA id af79cd13be357-951df9f7de6sm2206175685a.26.2026.12.28.13.08.13
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 28 Dec 2026 13:08:13 -0800 (PST)
From: Stephen Smalley <stephen.smalley.work@gmail.com>
To: selinux@vger.kernel.org
Cc: plautrba@redhat.com,
	omosnacek@gmail.com,
	jason@perfinion.com,
	jwcart2@gmail.com,
	cathy.hu@suse.com,
	Stephen Smalley <stephen.smalley.work@gmail.com>
Subject: [PATCH 107/423] libsepol/cil: keep the last child right when a deny rule replaces an allow rule
Date: Mon, 28 Dec 2026 16:00:58 -0500
Message-ID: <20261228210648.3758819-107-stephen.smalley.work@gmail.com>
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

secil2tree -A post ends with a segmentation fault when a deny rule
matches an allow rule that is the last statement of its block,
optional, macro call or file.

The rules that replace the allow rule are linked in behind it, but
the parent went on taking the allow rule for its last child.  When
the allow rule is then removed, the parent has no last child at all,
which the writer of the AST does not expect of a node with children.

Make the new node the last child when the node in front of it was,
and put that back when an inserted attribute is taken out again
after an error.

Fixes: b0ed365ed7a9 ("libsepol/cil: Process deny rules")
Reference: ANT-2026-QTG08XEQ
Signed-off-by: Stephen Smalley <stephen.smalley.work@gmail.com>
---
 libsepol/.gitignore                           |   1 +
 libsepol/cil/src/cil_deny.c                   |   6 +
 libsepol/tests/.gitignore                     |   1 +
 libsepol/tests/Makefile                       |  10 +-
 .../tests/regression/test_cil_deny_tail.c     | 135 ++++++++++++++++++
 5 files changed, 152 insertions(+), 1 deletion(-)
 create mode 100644 libsepol/tests/regression/test_cil_deny_tail.c

diff --git a/libsepol/.gitignore b/libsepol/.gitignore
index 884a68e9a93b..8a39019ea6d1 100644
--- a/libsepol/.gitignore
+++ b/libsepol/.gitignore
@@ -10,3 +10,4 @@ tests/regression/test_cil_context_cats
 tests/regression/test_cil_empty_allowx
 tests/regression/test_netifcon_order
 tests/regression/test_neverallowxperm_cond
+tests/regression/test_cil_deny_tail
diff --git a/libsepol/cil/src/cil_deny.c b/libsepol/cil/src/cil_deny.c
index 602b4278c210..b33a0cb1f167 100644
--- a/libsepol/cil/src/cil_deny.c
+++ b/libsepol/cil/src/cil_deny.c
@@ -856,6 +856,9 @@ cil_create_and_insert_node(struct cil_tree_node *prev, enum cil_flavor flavor,
 	new->data = data;
 	new->next = prev->next;
 	prev->next = new;
+	if (prev->parent->cl_tail == prev) {
+		prev->parent->cl_tail = new;
+	}
 
 	return new;
 }
@@ -919,6 +922,9 @@ exit:
 	}
 	if (attr_node) {
 		prev->next = attr_node->next;
+		if (prev->parent->cl_tail == attr_node) {
+			prev->parent->cl_tail = prev;
+		}
 		free(attr_node);
 	}
 	return rc;
diff --git a/libsepol/tests/.gitignore b/libsepol/tests/.gitignore
index fb2ed2884744..a9d1bcf5f6bf 100644
--- a/libsepol/tests/.gitignore
+++ b/libsepol/tests/.gitignore
@@ -5,3 +5,4 @@ libsepol-tests
 /regression/test_cil_empty_allowx
 /regression/test_netifcon_order
 /regression/test_neverallowxperm_cond
+/regression/test_cil_deny_tail
diff --git a/libsepol/tests/Makefile b/libsepol/tests/Makefile
index 4a96e4b5d3a7..6962f41e3741 100644
--- a/libsepol/tests/Makefile
+++ b/libsepol/tests/Makefile
@@ -60,6 +60,7 @@ clean:
 	rm -f $(objs) $(EXE) regression/test_conditional_count
 	rm -f regression/test_conditional_order
 	rm -f regression/test_neverallowxperm_cond
+	rm -f regression/test_cil_deny_tail
 	rm -f regression/test_cil_context_cats
 	rm -f regression/test_cil_empty_allowx
 	rm -f regression/test_netifcon_order
@@ -90,6 +91,13 @@ test: test-neverallowxperm-cond
 test-neverallowxperm-cond: regression/test_neverallowxperm_cond
 	./regression/test_neverallowxperm_cond
 
+regression/test_cil_deny_tail: regression/test_cil_deny_tail.c $(LIBSEPOL)
+	$(CC) $(CPPFLAGS) -I../cil/include $(CFLAGS) $(LDFLAGS) -o $@ $< $(LIBSEPOL)
+
+test: test-cil-deny-tail
+test-cil-deny-tail: regression/test_cil_deny_tail
+	./regression/test_cil_deny_tail
+
 regression/test_conditional_order: regression/test_conditional_order.c $(LIBSEPOL)
 	$(CC) $(CPPFLAGS) $(CFLAGS) $(LDFLAGS) -o $@ $< $(LIBSEPOL)
 
@@ -114,4 +122,4 @@ regression/test_netifcon_order: regression/test_netifcon_order.c $(LIBSEPOL)
 test-netifcon-order: regression/test_netifcon_order
 	./regression/test_netifcon_order
 
-.PHONY: all policies clean test test-conditional-count test-neverallowxperm-cond test-conditional-order test-cil-context-cats test-cil-empty-allowx test-netifcon-order
+.PHONY: all policies clean test test-conditional-count test-cil-deny-tail test-neverallowxperm-cond test-conditional-order test-cil-context-cats test-cil-empty-allowx test-netifcon-order
diff --git a/libsepol/tests/regression/test_cil_deny_tail.c b/libsepol/tests/regression/test_cil_deny_tail.c
new file mode 100644
index 000000000000..127de2e05c14
--- /dev/null
+++ b/libsepol/tests/regression/test_cil_deny_tail.c
@@ -0,0 +1,135 @@
+#include <assert.h>
+#include <stdio.h>
+#include <stdlib.h>
+#include <string.h>
+
+#include <sepol/cil/cil.h>
+#include <sepol/errcodes.h>
+
+#include "../../cil/src/cil_internal.h"
+#include "../../cil/src/cil_tree.h"
+
+/* Smallest policy the CIL compiler accepts, plus the types used below. */
+static const char *const base =
+	"(class file (read write)) (class process (fork)) "
+	"(classorder (file process)) "
+	"(sid kernel) (sidorder (kernel)) "
+	"(category c0) (categoryorder (c0)) "
+	"(sensitivity s0) (sensitivityorder (s0)) "
+	"(sensitivitycategory s0 (c0)) "
+	"(user sysu) (role sysr) (type kern) "
+	"(roletype sysr kern) (userrole sysu sysr) "
+	"(userlevel sysu (s0)) (userrange sysu ((s0) (s0))) "
+	"(sidcontext kernel (sysu sysr kern ((s0) (s0)))) "
+	"(allow kern self (process (fork))) "
+	"(type t1) (type t2) (type t3) (type data) ";
+
+/* Every node with children must have cl_tail on the last of them. */
+static unsigned int check_tails(struct cil_tree_node *node)
+{
+	struct cil_tree_node *child, *last = NULL;
+	unsigned int count = 1;
+
+	for (child = node->cl_head; child; child = child->next) {
+		assert(child->parent == node);
+		count += check_tails(child);
+		last = child;
+	}
+	assert(node->cl_tail == last);
+
+	return count;
+}
+
+static void ignore_log(__attribute__((unused)) int lvl,
+		       __attribute__((unused)) const char *msg)
+{
+}
+
+static void check_policy(const char *rules, const char *expected, int result)
+{
+	char text[4096], *out = NULL;
+	size_t out_len = 0;
+	cil_db_t *db;
+	FILE *file;
+	int n;
+
+	n = snprintf(text, sizeof(text), "%s%s", base, rules);
+	assert(n > 0 && (size_t)n < sizeof(text));
+
+	file = open_memstream(&out, &out_len);
+	assert(file);
+
+	cil_db_init(&db);
+	assert(cil_add_file(db, "deny-tail.cil", text, (size_t)n) == SEPOL_OK);
+	assert(cil_write_post_ast(file, db) == result);
+	assert(fclose(file) == 0);
+
+	assert(check_tails(db->ast->root) > 1);
+	if (expected)
+		assert(strstr(out, expected));
+
+	free(out);
+	cil_db_destroy(&db);
+}
+
+int main(void)
+{
+	char rules[4096];
+	size_t used = 0;
+	unsigned int i;
+	int n;
+
+	/*
+	 * The rules written for a deny rule replace the last child of their
+	 * container: the matched allow rule is the only statement of a block,
+	 */
+	check_policy("(block b (allow t1 data (file (read write)))) "
+		     "(deny t1 data (file (write)))",
+		     "(allow t1 data (file (read)))", SEPOL_OK);
+	/* of an optional, */
+	check_policy("(optional o (allow t1 data (file (read write)))) "
+		     "(deny t1 data (file (write)))",
+		     "(allow t1 data (file (read)))", SEPOL_OK);
+	/* of a macro call, */
+	check_policy("(macro m () (allow t1 data (file (read write)))) "
+		     "(call m) (deny t1 data (file (write)))",
+		     "(allow t1 data (file (read)))", SEPOL_OK);
+	/* it follows the deny rule in a block that holds nothing else, */
+	check_policy("(block b (deny t1 data (file (write))) "
+		     "(allow t1 data (file (read write))))",
+		     "(allow t1 data (file (read)))", SEPOL_OK);
+	/* or it is the last statement of the policy. */
+	check_policy("(deny t1 data (file (write))) "
+		     "(allow t1 data (file (read write)))",
+		     "(allow t1 data (file (read)))", SEPOL_OK);
+
+	/* A new attribute is inserted behind the last statement of a block. */
+	check_policy("(block b (typeattribute a)) "
+		     "(typeattributeset b.a (t1 t2 t3)) "
+		     "(allow b.a data (file (read write))) "
+		     "(deny t1 data (file (write)))",
+		     "(and b.a (not t1))", SEPOL_OK);
+
+	/*
+	 * The generated attribute name is taken in the block, so that the
+	 * attribute node inserted behind the last statement is unlinked again.
+	 */
+	n = snprintf(rules, sizeof(rules), "(block b ");
+	used += (size_t)n;
+	for (i = 32; i < 64; i++) {
+		n = snprintf(rules + used, sizeof(rules) - used,
+			     "(typeattribute deny_rule_attr_%u) ", i);
+		assert(n > 0 && (size_t)n < sizeof(rules) - used);
+		used += (size_t)n;
+	}
+	n = snprintf(rules + used, sizeof(rules) - used,
+		     "(typeattribute a)) (typeattributeset b.a (t1 t2 t3)) "
+		     "(allow b.a data (file (read write))) "
+		     "(deny t1 data (file (write)))");
+	assert(n > 0 && (size_t)n < sizeof(rules) - used);
+	cil_set_log_handler(ignore_log);
+	check_policy(rules, NULL, SEPOL_EEXIST);
+
+	puts("cil deny tail: 6 policies and 1 failed insertion passed");
+	return 0;
+}
-- 
2.56.1

