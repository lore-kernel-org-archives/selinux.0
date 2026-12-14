Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.160.176
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797275870;
	b=Gsx5lbtv5oumNVcEPS/kGRmXRuTeal2d6Hf9tk/fXZ3pte41OALu6mkEj+avIxJOpZ1p
	 bVSwV6JAwdyLbi5/1x5HNHHOSVKv13Z74E2rvtwxVh8aqWrmMjQesoyvdF8md7HfYRCZ/
	 1IQ5r9E/9IQujR2QzSnafIwf5kirhgKyBFs/QZsqvrji7m92BfzaBtAgLiZBzY0cV4TQS
	 5rF/487uZGVu0tOyBTuZI0qUig2lhLIN6B9At5Dn/nvuX/2bqLGqKQZsw+KTem3JimhP+
	 t8ql+OT43NCcWTC75oOH6MYoK+nDECXUN1kVIwSVUrwHwm0OiuKjyLFHCs9OrUzOFXg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797275870;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=F4T3+f50GqOpXwlZ0/EB33sDJJUBBAbmHyHN2Yj2xGo=;
	b=0s2QU2kQiymmT6A2WDf3uVQUxg4vwwKw5lmcBbkYHzjzThi1g9ecG2UyrD9a6g8rP2ol
	 ku3SpEZsCusDlLHGxjQjl/+jpz90sRZ0qx5AWXMv0Mbrs5X637RAXjydtShkaAfz+ithj
	 8QfCswBnHrJfHX25RuyXUynj/HaZ761Li7AZGAHwK9ZGRijkX+guy7PGr8ftMzm2owJTR
	 Gu1qEHPAQzToq05pWLhGbP444FYG+/b45bbx5HaOcALu7P4uGZRaDI2UGsnKE6n7lh3bD
	 slicERf5FlqXuJVFPy7aR//6czs39NgWLGs0+ik2ZIM7TOiQbGrNTSzlSm1GG/XKriw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=EdeAyoBd;
	arc=none smtp.remote-ip=209.85.160.176
Received: from mail-qt1-f176.google.com (mail-qt1-f176.google.com [209.85.160.176])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5B82D606A31D
	for <selinux@vger.kernel.org>; Mon, 14 Dec 2026 19:17:50 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5B82D606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=EdeAyoBd
Received: by mail-qt1-f176.google.com with SMTP id d75a77b69052e-5365d26ccbdso40219181cf.0
        for <selinux@vger.kernel.org>; Mon, 14 Dec 2026 11:17:50 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797275869; x=1797880669; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=F4T3+f50GqOpXwlZ0/EB33sDJJUBBAbmHyHN2Yj2xGo=;
        b=EdeAyoBdU6R6qOv2kblO8pwm2KR1HXYfmvmqF7qJVR3ezkXtNXhbUqWbV5rbl56eFB
         UZ5FnmJp0OtYxLK6n6piiYAxNWkOzY9NSnvLEqPPVWoCdvqEHxUcn4cvEVrLq3o8Wswb
         fipLzHORgVVFaBWpLpagydwJOde0S5hBvN7Ib+/B7qOdrqV7UhM/DD9lMY3FG/gq6qFt
         GJ3padbHO5OxB6ubbTRUw8PmS/nBn6DDUMN0yy5ABpcKe0fFD9rha6a3hHS3iK6a8QPs
         zZmogw7/F3ZpcO2G13PgC0l9nKge27B0ZEtUHMnQdvoAdQDk8FfdP3DX9YNKQTPcbcgF
         TpGA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797275869; x=1797880669;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=F4T3+f50GqOpXwlZ0/EB33sDJJUBBAbmHyHN2Yj2xGo=;
        b=WT48PfHcWWGKwZAw33FseSjUMoNIFI0Q1N0HmbIUNIPjKULT8GC73wJN8SuRs94GgN
         lqqj+HRBxYLnJdZIsZnOlZgvT0kEfXKZnB6S1etvgMf+C0mxn/VAqVBtz+xdXOd0ddWU
         2WJcAx4vN++PdbLonjvMsZD2W9jTRmGD9ZIlT+PT3otxolRi4nehok2Vc3voT1Ao2uLT
         ekY8MDk6qmgiwJAcG8qg/fy7YHi201Tl6CMUOSZ0Iy8JIRD5ocE5oSclaYiZQjAzOuus
         u0fPP3M671q31XUdyT50eoztC6Kq2D39zxLiYoqAKd7wTGR94yWBXtWkAsqB+0Wwz9Nj
         qtFg==
X-Gm-Message-State: APuU4Z9HhydKktzm/hki/HUISov8da09jOlP83PkDRylvSqpllon/WQH
	J+kmCewen+0CXpLRnxFFlsL6z2/pptmpo5lnvhCTslvn5eZwTOkhaKxIhZLFHE3X
X-Gm-Gg: AZFdTZfUbn9JxksnevmwJ/kz8RYQ4Yfef5/egDizb2ZMO9CrBs2qwBq72kkgF0J9FeP
	mqcUY8urmQR31832k/k/ipOCx29Q0Uz16t4y4Qjl+KURoVhZqIR6wmIJYjVR4HigDbRHTJla+Jd
	HCQRgguhKl+1pQhlRx0i628KIXhJ8TFEiPc036yc/2tqLVzcugUAAB1zGv1GSxkHonwrfR3ll38
	h0N6mQJeafIxr5Qf7f9IdqJ7zCCiXlM9t4q6LEjyJ5Cth9vWka6CYI6uQg4twayBXuB3w6/EK8j
	4FoLVosysM5hU3hYIEyimPDAOtjhsxTOwBgGVY1E9GL0TfnK3rwa3VTvNGog2Xi0wyxQJTpSiVq
	69ScfBIYJAo6ZV9zieBnLjJ5+bQb9ZMpa8mSiWazKHbR0PyVPJGh7I2QEW9/TpwA7f94MywxQnx
	oc+OmcIzN8jiaCu2+P/dVxlfI2IYuJpJYNR9CHFnQ8Unl2EN8D0/zd1tYVqeADCVhVJhPUqjgWV
	pLI5Pu08yMBEAgUsg1tQ7SGMaT8p/uecTaoF0bKJxfUFLq26BPcnyz9I3k0do3TGBBr+4A5zc1D
	gMmGxTrRVm3FtCBeycYrT4mfd+6Fb2s9BDYCLnhtJUtlAyW9cTXzTeBAPQTZfHwL4a5iw4YQMvq
	SZ735nSviqFgVtRlBTV3WeMXs1r8aAhZeYQ6WzRiPqxOuYiI63bnK8XYP27dmkhvidGGHtiJZnv
	82O0ZN/LNC/pwgxtErwvJ7FFiKb3g53uPGguDAPOAqKgZSZRBp/7RYWRYv0kIwTsgMWOca
X-Received: by 2002:a05:622a:13d2:b0:55e:b103:530c with SMTP id d75a77b69052e-5602fbe8fcfmr1053111cf.7.1797275869182;
        Mon, 14 Dec 2026 11:17:49 -0800 (PST)
Received: from fedora (ec2-52-70-167-183.compute-1.amazonaws.com. [52.70.167.183])
        by smtp.gmail.com with ESMTPSA id d75a77b69052e-55f2fd49a91sm47384401cf.13.2026.12.14.11.17.48
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 11:17:48 -0800 (PST)
From: Stephen Smalley <stephen.smalley.work@gmail.com>
To: selinux@vger.kernel.org
Cc: Stephen Smalley <stephen.smalley.work@gmail.com>
Subject: [RFC PATCH 19/33] libsepol: do not merge conditional xperm rules across drivers
Date: Mon, 14 Dec 2026 14:16:47 -0500
Message-ID: <20261214191702.217800-19-stephen.smalley.work@gmail.com>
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

find_avtab_node() looks up the node for an extended permission rule in
two steps. It first walks the nodes of the key until one has the
specified and driver of the rule, and then, for a conditional rule,
keeps walking until a node belongs to the conditional list of the rule.
The second step does not compare specified and driver anymore. When the
first match belongs to another conditional, or to the other branch of
the same conditional, the node returned is the next one of the right
list, whatever its driver is. allocate_xperms() then overwrites the
specified and driver of that node and ORs the new permissions into it.

For example, with the second and third conditional in optional blocks,

    if (app_tty) { allowxperm app_t self:udp_socket ioctl 0x5414; }
    if (app_net) { allowxperm app_t self:udp_socket ioctl 0x8912; }
    if (app_tty) { allowxperm app_t self:udp_socket ioctl 0x8910; }

expands to "ioctl { 0x8910 0x8914 }" under app_tty: 0x5414 is lost and
0x8914, which no rule names, is allowed. With the two optional blocks
swapped the result is 0x5414 and 0x8910 as written. auditallowxperm,
dontauditxperm, nlmsg and whole-driver rules are affected in the same
way, and neverallowxperm rules are checked against the merged result.

Require the node to be part of the conditional list already in the
first walk, so that a conditional extended permission rule is only
merged into a node of its own list with the same specified and driver,
and gets a new node otherwise. Add regression tests expanding the
example above, a variant with the second driver in the else branch and
a variant with a whole-driver rule.

Reference: ANT-2026-E80U8I2B
Fixes: 438b16d17799 ("libsepol: add support for xperms in conditional policies")
Signed-off-by: Stephen Smalley <stephen.smalley.work@gmail.com>
---
 libsepol/src/expand.c                         |   3 +-
 libsepol/tests/libsepol-tests.c               |   2 +
 .../test-expander/xperms-cond-base.conf       |  82 ++++++++
 libsepol/tests/test-expander-xperms.c         | 192 ++++++++++++++++++
 libsepol/tests/test-expander-xperms.h         |  10 +
 5 files changed, 288 insertions(+), 1 deletion(-)
 create mode 100644 libsepol/tests/policies/test-expander/xperms-cond-base.conf
 create mode 100644 libsepol/tests/test-expander-xperms.c
 create mode 100644 libsepol/tests/test-expander-xperms.h

diff --git a/libsepol/src/expand.c b/libsepol/src/expand.c
index 1d06789313c3..93a27c926cdd 100644
--- a/libsepol/src/expand.c
+++ b/libsepol/src/expand.c
@@ -1885,7 +1885,8 @@ static avtab_ptr_t find_avtab_node(sepol_handle_t *handle, avtab_t *avtab,
 				if ((node->datum.xperms->specified ==
 				     xperms->specified) &&
 				    (node->datum.xperms->driver ==
-				     xperms->driver)) {
+				     xperms->driver) &&
+				    (!cond || node->parse_context == cond)) {
 					match = 1;
 					break;
 				}
diff --git a/libsepol/tests/libsepol-tests.c b/libsepol/tests/libsepol-tests.c
index 996b054a3e5a..376a79692b7a 100644
--- a/libsepol/tests/libsepol-tests.c
+++ b/libsepol/tests/libsepol-tests.c
@@ -23,6 +23,7 @@
 #include "test-ebitmap.h"
 #include "test-linker.h"
 #include "test-expander.h"
+#include "test-expander-xperms.h"
 #include "test-deps.h"
 #include "test-downgrade.h"
 #include "test-neverallow.h"
@@ -77,6 +78,7 @@ static bool do_tests(int interactive, int verbose)
 	DECLARE_SUITE(cond_normalize);
 	DECLARE_SUITE(linker);
 	DECLARE_SUITE(expander);
+	DECLARE_SUITE(expander_xperms);
 	DECLARE_SUITE(deps);
 	DECLARE_SUITE(downgrade);
 	DECLARE_SUITE(neverallow);
diff --git a/libsepol/tests/policies/test-expander/xperms-cond-base.conf b/libsepol/tests/policies/test-expander/xperms-cond-base.conf
new file mode 100644
index 000000000000..d61183b597db
--- /dev/null
+++ b/libsepol/tests/policies/test-expander/xperms-cond-base.conf
@@ -0,0 +1,82 @@
+class process
+class udp_socket
+
+sid kernel
+
+class process { transition }
+class udp_socket { ioctl }
+
+ifdef(`enable_mls',`
+sensitivity s0;
+dominance { s0 }
+category c0;
+level s0:c0;
+
+mlsconstrain process { transition } ( h1 dom h2 );
+')
+
+bool xperm_a_b true;
+bool xperm_b_b false;
+
+# Test 1: a conditional has a rule for one ioctl driver, another conditional
+# adds a rule for a second driver, and the first conditional then gets a
+# rule for that second driver from an optional block.
+type xperm_test1_t;
+allow xperm_test1_t self : udp_socket ioctl;
+if (xperm_a_b) {
+	allowxperm xperm_test1_t self : udp_socket ioctl 0x5414;
+}
+optional {
+	require { type xperm_test1_t; }
+	if (xperm_b_b) {
+		allowxperm xperm_test1_t self : udp_socket ioctl 0x8912;
+	}
+}
+optional {
+	require { type xperm_test1_t; }
+	if (xperm_a_b) {
+		allowxperm xperm_test1_t self : udp_socket ioctl 0x8910;
+	}
+}
+
+# Test 2: as test 1, but the rule for the second driver is in the other
+# branch of the same conditional.
+type xperm_test2_t;
+allow xperm_test2_t self : udp_socket ioctl;
+if (xperm_a_b) {
+	allowxperm xperm_test2_t self : udp_socket ioctl 0x5414;
+} else {
+	allowxperm xperm_test2_t self : udp_socket ioctl 0x8912;
+}
+optional {
+	require { type xperm_test2_t; }
+	if (xperm_a_b) {
+		allowxperm xperm_test2_t self : udp_socket ioctl 0x8910;
+	}
+}
+
+# Test 3: as test 1, but the first rule of the conditional covers a whole
+# driver.
+type xperm_test3_t;
+allow xperm_test3_t self : udp_socket ioctl;
+if (xperm_a_b) {
+	allowxperm xperm_test3_t self : udp_socket ioctl { 0x4500-0x45ff };
+}
+optional {
+	require { type xperm_test3_t; }
+	if (xperm_b_b) {
+		allowxperm xperm_test3_t self : udp_socket ioctl 0x8912;
+	}
+}
+optional {
+	require { type xperm_test3_t; }
+	if (xperm_a_b) {
+		allowxperm xperm_test3_t self : udp_socket ioctl 0x8910;
+	}
+}
+
+type sys_isid;
+role sys_role;
+role sys_role types { sys_isid xperm_test1_t xperm_test2_t xperm_test3_t };
+gen_user(sys_user,, sys_role, s0, s0 - s0:c0)
+sid kernel gen_context(sys_user:sys_role:sys_isid, s0)
diff --git a/libsepol/tests/test-expander-xperms.c b/libsepol/tests/test-expander-xperms.c
new file mode 100644
index 000000000000..edbdbac413d4
--- /dev/null
+++ b/libsepol/tests/test-expander-xperms.c
@@ -0,0 +1,192 @@
+#include "test-expander-xperms.h"
+
+#include "helpers.h"
+
+#include <sepol/policydb/expand.h>
+#include <sepol/policydb/link.h>
+
+extern int mls;
+
+static policydb_t basemod;
+static policydb_t expanded;
+
+int expander_xperms_test_init(void)
+{
+	if (test_load_policy(&basemod, POLICY_BASE, mls, "test-expander",
+			     "xperms-cond-base.conf"))
+		return -1;
+
+	if (link_modules(NULL, &basemod, NULL, 0, 0)) {
+		fprintf(stderr, "link modules failed\n");
+		goto err;
+	}
+
+	if (policydb_init(&expanded)) {
+		fprintf(stderr, "out of memory\n");
+		goto err;
+	}
+
+	if (expand_module(NULL, &basemod, &expanded, 0, 0)) {
+		fprintf(stderr, "expand modules failed\n");
+		policydb_destroy(&expanded);
+		goto err;
+	}
+
+	return 0;
+
+err:
+	policydb_destroy(&basemod);
+	return -1;
+}
+
+int expander_xperms_test_cleanup(void)
+{
+	policydb_destroy(&basemod);
+	policydb_destroy(&expanded);
+	return 0;
+}
+
+struct xperm {
+	uint8_t specified;
+	uint8_t driver;
+	uint8_t perm;
+};
+
+#define ARRAY_SIZE(a) (sizeof(a) / sizeof(*a))
+
+/*
+ * Check that the extended permission rules of a type in one branch of the
+ * conditional on a single boolean hold exactly the expected permissions.
+ */
+static void check_cond_xperms(const char *boolean, int branch, const char *type,
+			      const struct xperm *expected, unsigned int len)
+{
+	const cond_bool_datum_t *booldatum;
+	const type_datum_t *typedatum;
+	const cond_node_t *cn;
+	const cond_av_list_t *cur;
+	const avtab_extended_perms_t *xp;
+	unsigned int i, bit, found = 0;
+
+	booldatum = hashtab_search(expanded.p_bools.table, boolean);
+	CU_ASSERT_PTR_NOT_NULL_FATAL(booldatum);
+	typedatum = hashtab_search(expanded.p_types.table, type);
+	CU_ASSERT_PTR_NOT_NULL_FATAL(typedatum);
+
+	for (cn = expanded.cond_list; cn; cn = cn->next) {
+		if (cn->expr && !cn->expr->next &&
+		    cn->expr->expr_type == COND_BOOL &&
+		    cn->expr->boolean == booldatum->s.value)
+			break;
+	}
+	CU_ASSERT_PTR_NOT_NULL_FATAL(cn);
+
+	cur = branch ? cn->true_list : cn->false_list;
+	for (; cur; cur = cur->next) {
+		if (cur->node->key.source_type != typedatum->s.value)
+			continue;
+
+		CU_ASSERT(cur->node->key.specified & AVTAB_XPERMS_ALLOWED);
+		xp = cur->node->datum.xperms;
+		CU_ASSERT_PTR_NOT_NULL_FATAL(xp);
+
+		for (bit = 0; bit < sizeof(xp->perms) * 8; bit++) {
+			if (!xperm_test(bit, xp->perms))
+				continue;
+
+			for (i = 0; i < len; i++) {
+				if (expected[i].specified == xp->specified &&
+				    expected[i].driver == xp->driver &&
+				    expected[i].perm == bit)
+					break;
+			}
+			CU_ASSERT(i < len);
+			found++;
+		}
+	}
+	CU_ASSERT_EQUAL(found, len);
+}
+
+/*
+ * A rule must not be merged into the node of another driver of the same
+ * conditional when a different conditional has a node for its driver.
+ */
+static void test_expander_xperms_cond_other_cond(void)
+{
+	static const struct xperm a_true[] = {
+		{ AVTAB_XPERMS_IOCTLFUNCTION, 0x54, 0x14 },
+		{ AVTAB_XPERMS_IOCTLFUNCTION, 0x89, 0x10 },
+	};
+	static const struct xperm b_true[] = {
+		{ AVTAB_XPERMS_IOCTLFUNCTION, 0x89, 0x12 },
+	};
+
+	check_cond_xperms("xperm_a_b", 1, "xperm_test1_t", a_true,
+			  ARRAY_SIZE(a_true));
+	check_cond_xperms("xperm_a_b", 0, "xperm_test1_t", NULL, 0);
+	check_cond_xperms("xperm_b_b", 1, "xperm_test1_t", b_true,
+			  ARRAY_SIZE(b_true));
+	check_cond_xperms("xperm_b_b", 0, "xperm_test1_t", NULL, 0);
+}
+
+/*
+ * A rule must not be merged into the node of another driver of the same
+ * branch when the other branch has a node for its driver.
+ */
+static void test_expander_xperms_cond_other_branch(void)
+{
+	static const struct xperm a_true[] = {
+		{ AVTAB_XPERMS_IOCTLFUNCTION, 0x54, 0x14 },
+		{ AVTAB_XPERMS_IOCTLFUNCTION, 0x89, 0x10 },
+	};
+	static const struct xperm a_false[] = {
+		{ AVTAB_XPERMS_IOCTLFUNCTION, 0x89, 0x12 },
+	};
+
+	check_cond_xperms("xperm_a_b", 1, "xperm_test2_t", a_true,
+			  ARRAY_SIZE(a_true));
+	check_cond_xperms("xperm_a_b", 0, "xperm_test2_t", a_false,
+			  ARRAY_SIZE(a_false));
+}
+
+/*
+ * A rule for single ioctls must not be merged into a whole-driver node of
+ * the same conditional when a different conditional has a node for its driver.
+ */
+static void test_expander_xperms_cond_whole_driver(void)
+{
+	static const struct xperm a_true[] = {
+		{ AVTAB_XPERMS_IOCTLDRIVER, 0x00, 0x45 },
+		{ AVTAB_XPERMS_IOCTLFUNCTION, 0x89, 0x10 },
+	};
+	static const struct xperm b_true[] = {
+		{ AVTAB_XPERMS_IOCTLFUNCTION, 0x89, 0x12 },
+	};
+
+	check_cond_xperms("xperm_a_b", 1, "xperm_test3_t", a_true,
+			  ARRAY_SIZE(a_true));
+	check_cond_xperms("xperm_a_b", 0, "xperm_test3_t", NULL, 0);
+	check_cond_xperms("xperm_b_b", 1, "xperm_test3_t", b_true,
+			  ARRAY_SIZE(b_true));
+	check_cond_xperms("xperm_b_b", 0, "xperm_test3_t", NULL, 0);
+}
+
+int expander_xperms_add_tests(CU_pSuite suite)
+{
+	if (NULL == CU_add_test(suite, "expander_xperms_cond_other_cond",
+				test_expander_xperms_cond_other_cond)) {
+		CU_cleanup_registry();
+		return CU_get_error();
+	}
+	if (NULL == CU_add_test(suite, "expander_xperms_cond_other_branch",
+				test_expander_xperms_cond_other_branch)) {
+		CU_cleanup_registry();
+		return CU_get_error();
+	}
+	if (NULL == CU_add_test(suite, "expander_xperms_cond_whole_driver",
+				test_expander_xperms_cond_whole_driver)) {
+		CU_cleanup_registry();
+		return CU_get_error();
+	}
+	return 0;
+}
diff --git a/libsepol/tests/test-expander-xperms.h b/libsepol/tests/test-expander-xperms.h
new file mode 100644
index 000000000000..b3d1a8845899
--- /dev/null
+++ b/libsepol/tests/test-expander-xperms.h
@@ -0,0 +1,10 @@
+#ifndef TEST_EXPANDER_XPERMS_H__
+#define TEST_EXPANDER_XPERMS_H__
+
+#include <CUnit/Basic.h>
+
+int expander_xperms_test_init(void);
+int expander_xperms_test_cleanup(void);
+int expander_xperms_add_tests(CU_pSuite suite);
+
+#endif /* TEST_EXPANDER_XPERMS_H__ */
-- 
2.56.1

