Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.222.179
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798492078;
	b=lccPm0zRJmnBSnPOuOvDni08kFoVYYK91dGWJhJ2U7bhbU83v20XOQH3NaqX/KyN3fuX
	 bMwkotmXOdHCWBs898hZnnxAGyDc42aF4bFDI9pbcnJ1dz6e7kWQFSw/WprLX3WQ9zKTv
	 obyYevZL+evl36qenxU8ejoRQYxEXf8fggmbR0p8KeA2tt7QZoJIG3PgOUXghM3GdRjb4
	 Eil3WvZs5Ac/zRYgOCMA7/IjxSwPTOZofiFz8Qqds/qs7w/+DnANzaID77u1bueysU5f6
	 g0fU2C9n/JY7kEYw+/LmEwCLfE9HMnIyD5v2kjmpRq+fjr5ZmpuWUSSt0x4rJDPLUnQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798492078;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=rc4fB3eNtra5PUtZyAWkL+8gvzfa5l2gaIfyClvpIoE=;
	b=DiycoA6xE7czPZEH128ZNHasRY+bnGFh0wfZxmeRBa2RIlJraiOI7nuUDwhGqu7iwztp
	 qBbkPuijEIzs05PJcvqL2xNzn26Sjwj4agsdz5ywf+X9nPjx94yFzQ3dtGKDgUai6bXvQ
	 EipI95J/nrOhfiZi4Wuxq3yizTmvRnyKzBzDfF8SGknnzIYHIHvjWfj9yOtxzjV9A+PMs
	 YYfpyY+IIoe3gytdQimOJ6XWV8OV+UvG6bG6k34YpuoNl1saNnO0jlShhPuuugMlxq6sh
	 IQfl4o+fig2MgTyqHR2w/8UZvV2JBTtv60r1Hgg09FBF3dZkR4nWcwLx9t58/NYv3gg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=sG8bK2kE;
	arc=none smtp.remote-ip=209.85.222.179
Received: from mail-qk1-f179.google.com (mail-qk1-f179.google.com [209.85.222.179])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 545A3606A69E
	for <selinux@vger.kernel.org>; Mon, 28 Dec 2026 21:07:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 545A3606A69E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=sG8bK2kE
Received: by mail-qk1-f179.google.com with SMTP id af79cd13be357-94b0803169eso573608285a.3
        for <selinux@vger.kernel.org>; Mon, 28 Dec 2026 13:07:58 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798492077; x=1799096877; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=rc4fB3eNtra5PUtZyAWkL+8gvzfa5l2gaIfyClvpIoE=;
        b=sG8bK2kE88+VgQW6EywKBsuG+1UW9Hin+vT7cGIcq1eaR06qIAkOR3okeLDUkDB3jq
         6nos116uXc5gPO4XzmBudyRWeGYKGc4t6q1mjR9pb7cGpbOOSx6AvDRKjm9MKYDpLe3W
         nGsdZZvFFMOYm/JEOQMNNUpLGTt3J+2yvkuw91nayTo35ZvFeXglwp2q3No81AbirVzG
         II/u7q+IUeZO6O8/SlmFanwQtllfnJzSoqluAZq8jErILHuW34n7aJl8aRSwE3aj8E2S
         8dBEcjXtmCyPeCKyCPHtk6zhPDbMIERwsf+uYTzy9H0v9mEGbXDzrx/8HApSE6/C6dH6
         ecnA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798492077; x=1799096877;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=rc4fB3eNtra5PUtZyAWkL+8gvzfa5l2gaIfyClvpIoE=;
        b=bkzZzvOKyIpmD12bt5qJf3OapmJxUNOnBY1dFWDe6t9qTinwTCWrq1Oc0CvK/iY3dL
         yJsfmDkmvhe0wkjj4Q6CH6wmBOpAkgvwAdNdZ6hr0W4rOviY3RbBCbiGMeoWSfZHGtxJ
         6qI4lq44nYc1VEcONJjipOddhsc/TQyUNbBZYy1b6fNOnRUITC86pcOrVDfpnt5UDaRg
         wOIFIvgm4QLhGvtgn2hAxOeJC57A+npAAIM/sYpGE1hg0olGKTqssEW3EVi2GZ0y4IfT
         DlY53JWALPfmAiwwvO+dNzlAyq5tZQH4kdFFi9rVMgaOzapx9/Pmec9madCsLZhElhrx
         tcyw==
X-Gm-Message-State: AB4q+uEViV0772dI8+FxQhrTgPzPuLXrFEKzWOb3SgSeX6xEwbSST2B6
	K2cxradKPtTP6pguzBtMi63fO2cdHrXc77mfwIt+EtBg86n3uzeGTaNydYyNZeUw
X-Gm-Gg: AZFdTZd6K04/ljMkFRQxuYV2hi6aluX9X/yAUc5/jawaud1mRicjkcemEyBXl6vGAqa
	jamJ0LleD1ahduPtRGTKLga4CQgSjWDXpvbnEz2tqY0/3CbLv0+Jb5+hsAU7Wj60kVtAcE1/3xo
	eUs1vZWRhkOuxjJw+fyPqflnYB6AAfteA/GsxlqjkiUB1jx6UhmX81+Z8xsOO9j5MpMfw18NuOg
	NtTOmhvh8R5bcMla6PRejhjFWJws1UTPhXrsTfPZeZ/Zx7PUHOQRfv+PtCvQhgYLrBndvyd3US7
	C6UpaRxkacaw4ZxQuIDDZeALKmpEzzWpC8Je43pS8pgVvXprSwrKkuN3Zau4dZj9R4ipMH/2xWl
	M8ehaY778S/ObeQjg/AQy1ExNP9UobWUyEt2/atbWPuyhWe2o360XIEcNKteZ9mM3rFxG5RP79r
	vKsx4KkL8Da/7NPZ6K/gYVNXnkmLKt1/W3amefPpxoT7D4eB8Q0mdtlXGO5yzBI4ak1tNO8393U
	iMYmp0Sk0wl5tNhY3WGvWX5yS3qK/NELusM1WsUmDiEnw54ErtQlJLWj6OKm9SIKP9tElwtEgLN
	2taFg1XojrLGvRhoeIgs0v36rmyGN1bpZObbpMcNI2jln315n+cwWdXiqa8LJ5dC6n8ELdmOiS9
	0OYzLBhkua6q5/0Qm9d5xAOZvKajGO3WgWDHgi0wi27oKRU+DHz82oC7LOkl/UWX5mQGa/VpAS0
	g4R8SwIqzstx0rtCy8q6CEduvO/RLAlWmXDQofYHiy/hN/q+MYwLLRtZA/Hi9lfylbNEW3Bw==
X-Received: by 2002:a05:620a:44c7:b0:945:f099:8776 with SMTP id af79cd13be357-9562774dfaemr3813546985a.4.1798492077280;
        Mon, 28 Dec 2026 13:07:57 -0800 (PST)
Received: from fedora (ec2-52-70-167-183.compute-1.amazonaws.com. [52.70.167.183])
        by smtp.gmail.com with ESMTPSA id af79cd13be357-951df9f7de6sm2206175685a.26.2026.12.28.13.07.56
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 28 Dec 2026 13:07:57 -0800 (PST)
From: Stephen Smalley <stephen.smalley.work@gmail.com>
To: selinux@vger.kernel.org
Cc: plautrba@redhat.com,
	omosnacek@gmail.com,
	jason@perfinion.com,
	jwcart2@gmail.com,
	cathy.hu@suse.com,
	Stephen Smalley <stephen.smalley.work@gmail.com>
Subject: [PATCH 081/423] libsepol: sepol_iface_modify(): keep the interface entries in their order
Date: Mon, 28 Dec 2026 16:00:32 -0500
Message-ID: <20261228210648.3758819-81-stephen.smalley.work@gmail.com>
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

With the netif_wildcard policy capability the first entry that matches
the name of an interface gives its label.  After

    semanage interface -a -t wan_netif_t eth0
    semanage interface -a -t lan_netif_t 'eth*'

the policy has the entry for eth* before the one for eth0, and eth0
is labeled lan_netif_t, while "semanage interface -l" shows it with
wan_netif_t.  With the two commands in the other order, or with the
two entries in a CIL module, eth0 is wan_netif_t.

sepol_iface_modify() puts a new entry at the head of the list, and the
list is written as it is.  The compilers order the entries, names
before patterns and a pattern before the patterns that cover it.

Insert a new entry at its place in that order, with the comparison
that the sort of the entries uses.  An entry for a name that is there
already is changed where it is, as before.  A local pattern therefore
no longer comes before an entry of the policy for a name that it
matches.

Not changed: checkpolicy puts the netifcon statements of a policy.conf
into the policy in reverse order unless it is run with -S.

Reference: ANT-2026-9G723WUD
Fixes: f61c3d4285c9 ("libsepol: add netif_wildcard polcap")
Signed-off-by: Stephen Smalley <stephen.smalley.work@gmail.com>
---
 libsepol/src/interfaces.c                     |  21 ++-
 libsepol/src/kernel_to_common.c               |   2 +-
 libsepol/src/kernel_to_common.h               |   1 +
 libsepol/tests/libsepol-tests.c               |   2 +
 .../policies/test-iface/netifcon-order.conf   |  31 ++++
 libsepol/tests/test-iface.c                   | 159 ++++++++++++++++++
 libsepol/tests/test-iface.h                   |  10 ++
 7 files changed, 222 insertions(+), 4 deletions(-)
 create mode 100644 libsepol/tests/policies/test-iface/netifcon-order.conf
 create mode 100644 libsepol/tests/test-iface.c
 create mode 100644 libsepol/tests/test-iface.h

diff --git a/libsepol/src/interfaces.c b/libsepol/src/interfaces.c
index 074281864d86..5130d28c422b 100644
--- a/libsepol/src/interfaces.c
+++ b/libsepol/src/interfaces.c
@@ -7,6 +7,7 @@
 #include <sepol/policydb/policydb.h>
 #include <sepol/interfaces.h>
 #include "iface_internal.h"
+#include "kernel_to_common.h"
 
 /* Create a low level structure from record */
 static int iface_from_record(sepol_handle_t *handle, const policydb_t *policydb,
@@ -185,9 +186,23 @@ int sepol_iface_modify(sepol_handle_t *handle, sepol_policydb_t *p,
 		prev = c;
 	}
 
-	/* Attach to context list */
-	iface->next = policydb->ocontexts[OCON_NETIF];
-	policydb->ocontexts[OCON_NETIF] = iface;
+	/*
+	 * Attach to context list. With the netif_wildcard policy capability
+	 * the first matching entry applies, so keep the order of the policy
+	 * compilers (literal names first, then from the most to the least
+	 * specific pattern) whatever the order in which records are loaded.
+	 */
+	prev = NULL;
+	for (c = head; c; c = c->next) {
+		if (netif_data_cmp(&iface, &c) < 0)
+			break;
+		prev = c;
+	}
+	iface->next = c;
+	if (prev == NULL)
+		policydb->ocontexts[OCON_NETIF] = iface;
+	else
+		prev->next = iface;
 	return STATUS_SUCCESS;
 
 err:
diff --git a/libsepol/src/kernel_to_common.c b/libsepol/src/kernel_to_common.c
index ac4f04faeb1c..0121dd17b446 100644
--- a/libsepol/src/kernel_to_common.c
+++ b/libsepol/src/kernel_to_common.c
@@ -499,7 +499,7 @@ static int portcon_data_cmp(const void *a, const void *b)
 	return rc;
 }
 
-static int netif_data_cmp(const void *a, const void *b)
+int netif_data_cmp(const void *a, const void *b)
 {
 	/* keep in sync with cil_post.c:cil_post_netifcon_compare() */
 	const struct ocontext *const *aa = a;
diff --git a/libsepol/src/kernel_to_common.h b/libsepol/src/kernel_to_common.h
index 6c17ca234225..30c13eff0bb8 100644
--- a/libsepol/src/kernel_to_common.h
+++ b/libsepol/src/kernel_to_common.h
@@ -91,5 +91,6 @@ int strs_stack_empty(const struct strs *stack);
 struct strs *isids_to_strs(const char *const *sid_to_str, unsigned num_sids,
 			   struct ocontext *isids);
 int sort_ocontexts(struct policydb *pdb, int keep_range_order);
+int netif_data_cmp(const void *a, const void *b);
 
 int check_for_supported_policy(struct policydb *pdb);
diff --git a/libsepol/tests/libsepol-tests.c b/libsepol/tests/libsepol-tests.c
index b69b53db9848..c7be6383c8c0 100644
--- a/libsepol/tests/libsepol-tests.c
+++ b/libsepol/tests/libsepol-tests.c
@@ -31,6 +31,7 @@
 #include "test-module-to-cil.h"
 #include "test-kernel-to-conf.h"
 #include "test-ocontext.h"
+#include "test-iface.h"
 #include "test-cil-blockabstract.h"
 #include "test-cil.h"
 #include "test-cil-ast-size.h"
@@ -93,6 +94,7 @@ static bool do_tests(int interactive, int verbose)
 	DECLARE_SUITE(module_to_cil);
 	DECLARE_SUITE(kernel_to_conf);
 	DECLARE_SUITE(ocontext);
+	DECLARE_SUITE(iface);
 	DECLARE_SUITE(cil_blockabstract);
 	DECLARE_SUITE(cil);
 	DECLARE_SUITE(cil_ast_size);
diff --git a/libsepol/tests/policies/test-iface/netifcon-order.conf b/libsepol/tests/policies/test-iface/netifcon-order.conf
new file mode 100644
index 000000000000..107cc7d449a8
--- /dev/null
+++ b/libsepol/tests/policies/test-iface/netifcon-order.conf
@@ -0,0 +1,31 @@
+class process
+
+sid kernel
+
+class process { transition }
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
+# With this capability the kernel labels an interface with the first netifcon
+# entry whose name, possibly a pattern, matches it.
+policycap netif_wildcard;
+
+type sys_isid;
+type netif_policy_t;
+type netif_local_t;
+allow sys_isid self : process transition;
+role sys_role;
+role sys_role types { sys_isid netif_policy_t netif_local_t };
+gen_user(sys_user,, sys_role, s0, s0 - s0:c0)
+sid kernel gen_context(sys_user:sys_role:sys_isid, s0)
+
+# The local interface records of the test are added around this entry.
+netifcon eth9 gen_context(sys_user:sys_role:netif_policy_t, s0)
+	gen_context(sys_user:sys_role:netif_policy_t, s0)
diff --git a/libsepol/tests/test-iface.c b/libsepol/tests/test-iface.c
new file mode 100644
index 000000000000..0fcaa8d9aabb
--- /dev/null
+++ b/libsepol/tests/test-iface.c
@@ -0,0 +1,159 @@
+#include "test-iface.h"
+
+#include "helpers.h"
+
+#include <sepol/context.h>
+#include <sepol/interfaces.h>
+#include <sepol/policydb/expand.h>
+#include <sepol/policydb/link.h>
+
+#include <fnmatch.h>
+#include <stdio.h>
+
+extern int mls;
+
+#define ARRAY_SIZE(a) (sizeof(a) / sizeof((a)[0]))
+
+int iface_test_init(void)
+{
+	return 0;
+}
+
+int iface_test_cleanup(void)
+{
+	return 0;
+}
+
+static void load_policy(sepol_policydb_t *policy)
+{
+	policydb_t basemod;
+
+	if (test_load_policy(&basemod, POLICY_BASE, mls, "test-iface",
+			     "netifcon-order.conf"))
+		CU_FAIL_FATAL("Failed to load policy");
+
+	if (link_modules(NULL, &basemod, NULL, 0, 0))
+		CU_FAIL_FATAL("Failed to link base module");
+
+	if (policydb_init(&policy->p))
+		CU_FAIL_FATAL("Failed to initialize policy");
+
+	if (expand_module(NULL, &basemod, &policy->p, 0, 0))
+		CU_FAIL_FATAL("Failed to expand policy");
+
+	policydb_destroy(&basemod);
+}
+
+static void modify_iface(sepol_policydb_t *policy, const char *name,
+			 const char *type)
+{
+	char context[64];
+	sepol_context_t *con = NULL;
+	sepol_iface_t *iface = NULL;
+	sepol_iface_key_t *key = NULL;
+
+	snprintf(context, sizeof(context), "sys_user:sys_role:%s%s", type,
+		 mls ? ":s0" : "");
+	CU_ASSERT_FATAL(sepol_context_from_string(NULL, context, &con) == 0);
+	CU_ASSERT_FATAL(sepol_iface_create(NULL, &iface) == 0);
+	CU_ASSERT_FATAL(sepol_iface_set_name(NULL, iface, name) == 0);
+	CU_ASSERT_FATAL(sepol_iface_set_ifcon(NULL, iface, con) == 0);
+	CU_ASSERT_FATAL(sepol_iface_set_msgcon(NULL, iface, con) == 0);
+	CU_ASSERT_FATAL(sepol_iface_key_extract(NULL, iface, &key) == 0);
+	CU_ASSERT(sepol_iface_modify(NULL, policy, key, iface) == 0);
+
+	sepol_iface_key_free(key);
+	sepol_iface_free(iface);
+	sepol_context_free(con);
+}
+
+/* The netifcon entry the kernel uses for an interface: the first match. */
+static const ocontext_t *first_match(const sepol_policydb_t *policy,
+				     const char *ifname)
+{
+	const ocontext_t *c;
+
+	for (c = policy->p.ocontexts[OCON_NETIF]; c; c = c->next) {
+		if (fnmatch(c->u.name, ifname, 0) == 0)
+			break;
+	}
+	return c;
+}
+
+static void check_order(const sepol_policydb_t *policy)
+{
+	/*
+	 * The expected entries, literal names first and then from the most
+	 * to the least specific pattern, each with an interface it labels.
+	 */
+	static const struct {
+		const char *name;
+		const char *ifname;
+	} order[] = {
+		{ "eth0", "eth0" },   { "eth9", "eth9" }, { "wlan0", "wlan0" },
+		{ "eth1*", "eth12" }, { "eth?", "eth5" }, { "eth*", "eth55" },
+		{ "e*", "eno1" },
+	};
+	const ocontext_t *c = policy->p.ocontexts[OCON_NETIF];
+	unsigned int i;
+
+	for (i = 0; i < ARRAY_SIZE(order); i++) {
+		CU_ASSERT_PTR_NOT_NULL_FATAL(c);
+		CU_ASSERT_STRING_EQUAL(c->u.name, order[i].name);
+		CU_ASSERT_PTR_EQUAL(first_match(policy, order[i].ifname), c);
+		c = c->next;
+	}
+	CU_ASSERT_PTR_NULL(c);
+}
+
+/*
+ * With the netif_wildcard policy capability the first matching netifcon entry
+ * labels an interface. sepol_iface_modify() must therefore keep a more
+ * specific name ahead of a less specific one, as the policy compilers do, in
+ * whatever order the records are added. The entry for eth9 is in the policy.
+ */
+static void test_iface_modify_order(void)
+{
+	static const char *const names[][6] = {
+		{ "eth0", "wlan0", "eth1*", "eth?", "eth*", "e*" },
+		{ "e*", "eth*", "eth?", "eth1*", "wlan0", "eth0" },
+		{ "eth*", "eth0", "e*", "eth1*", "wlan0", "eth?" },
+	};
+	sepol_policydb_t policy;
+	const ocontext_t *c;
+	uint32_t local_type;
+	unsigned int i, j;
+
+	for (i = 0; i < ARRAY_SIZE(names); i++) {
+		load_policy(&policy);
+
+		for (j = 0; j < ARRAY_SIZE(names[i]); j++)
+			modify_iface(&policy, names[i][j], "netif_local_t");
+		check_order(&policy);
+
+		/* an existing name is replaced where it is */
+		c = first_match(&policy, "eth0");
+		CU_ASSERT_PTR_NOT_NULL_FATAL(c);
+		local_type = c->context[0].type;
+		c = first_match(&policy, "eth9");
+		CU_ASSERT_PTR_NOT_NULL_FATAL(c);
+		CU_ASSERT_NOT_EQUAL(c->context[0].type, local_type);
+		modify_iface(&policy, "eth9", "netif_local_t");
+		check_order(&policy);
+		c = first_match(&policy, "eth9");
+		CU_ASSERT_PTR_NOT_NULL_FATAL(c);
+		CU_ASSERT_EQUAL(c->context[0].type, local_type);
+
+		policydb_destroy(&policy.p);
+	}
+}
+
+int iface_add_tests(CU_pSuite suite)
+{
+	if (NULL ==
+	    CU_add_test(suite, "iface_modify_order", test_iface_modify_order)) {
+		CU_cleanup_registry();
+		return CU_get_error();
+	}
+	return 0;
+}
diff --git a/libsepol/tests/test-iface.h b/libsepol/tests/test-iface.h
new file mode 100644
index 000000000000..28e39c6a3ec7
--- /dev/null
+++ b/libsepol/tests/test-iface.h
@@ -0,0 +1,10 @@
+#ifndef TEST_IFACE_H__
+#define TEST_IFACE_H__
+
+#include <CUnit/Basic.h>
+
+int iface_test_init(void);
+int iface_test_cleanup(void);
+int iface_add_tests(CU_pSuite suite);
+
+#endif
-- 
2.56.1

