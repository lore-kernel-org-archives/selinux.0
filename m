Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.222.174
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797437742;
	b=QAEvwEgJefGpCdoXhW+CshPL/fa1pXSOx0SQtPuv+sgv/3XdkajE4RnEKHrBhyuAM4q9
	 CNJVudJwIbhIkVs0QuMB+wF167YHS8N/anrEQXE8qZ9ONF82Y0VEv0QQK6PlqWRcFsisH
	 2GZQVMeEAKaWqfjMzFgN9BmLla6Hvw4UBwgjVEANpdM7+ffZ/r7tPE82IsxtJrKT7BBXQ
	 mjAxE/cM7MYkCxZ//PakS7I4q2XtR9FfFdH8+zep1xXXElHr9sM+oqDsTEBey6Pi8ZJG8
	 O4tguwTMcn2a1UTHwdRDD8I0l004om/cMKGoHrSDjHCr4tJyHLBjyaoK1wPsleJ7gcA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797437742;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=F4T3+f50GqOpXwlZ0/EB33sDJJUBBAbmHyHN2Yj2xGo=;
	b=q6CnqueQfCdizr1pu4lU4vmwyGit4eOx9UmF7tgUAZrpsk/iy7uCsjf8oju1eD3veISQ
	 /+mhFikJL+S4QOjjjS7RvwPFi39atzvTNqA4eKBXXlgTlIMaF6NKC/xlhrhoOQC1SsKQ9
	 kv7QQx7odalC4vDYAgzh2KAE0em/KTXBboMeic0Reg14Ji13wlotP0wYS/xOG+HvmEVDc
	 eviOSoAusmmrhW60uxmTjhet712ADlRpSFfkjHtCHh08OLUt0qsm9w/XAztwyFXH/kbOf
	 RuHFvIdCWklq/AC7Cyewc88udKC1sXQzTUeizkZgOGDqPkehOfBjGR3TCchoVOn5Tfg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=xKZpal7r;
	arc=none smtp.remote-ip=209.85.222.174
Received: from mail-qk1-f174.google.com (mail-qk1-f174.google.com [209.85.222.174])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6056D606A320
	for <selinux@vger.kernel.org>; Wed, 16 Dec 2026 16:15:42 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6056D606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=xKZpal7r
Received: by mail-qk1-f174.google.com with SMTP id af79cd13be357-93f20c3aaa5so181147885a.2
        for <selinux@vger.kernel.org>; Wed, 16 Dec 2026 08:15:42 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797437741; x=1798042541; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=F4T3+f50GqOpXwlZ0/EB33sDJJUBBAbmHyHN2Yj2xGo=;
        b=xKZpal7rjRh/EBDtlfAGgIqFWOOPbe6ps490Okr5Op0JXN3+XIVjhjTKUZdV6IiLQa
         6Z8hi2KsrOVGbLLPy+Oapv53qJdwjF2/zhr9vNymk0jqfnwOCDBI7K9A3kaL93DsPEnn
         oW6Q5fdciIU6RSGLE2kFd1NpbTgcGeAqKKEjnrVcChRK3WQFck0dwJzCp4qpmoHG1EbQ
         myJf8ZeL4K9h6UbfvUtlDea5G4w4r3bg3kFaiaItd+kIG5glVX/e3216O0keUJhOl7ga
         In2oUBozPAuMroSYsdnbasMepvV4ML83G7AUObgXpO5R+1sYhP/y/sy7bbFARVCw3CH8
         kcCw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797437741; x=1798042541;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=F4T3+f50GqOpXwlZ0/EB33sDJJUBBAbmHyHN2Yj2xGo=;
        b=LQvus1bq17qPkgXvmPj6Jni11vtxBbV9Ok4mgJzJ4mRWtXaj6WMBwwTSMfEoWJJWJy
         Yk28/mKpbB3jA78SzEMDNpngV82/lGExt1vH1pJhq8/BxOPJ+0OmgIkmn0a1z0VQnxxT
         fmLs5MNvOINsN5NhkIqnR3uysh2WZrHQOHj2ez9NmX1AG750QGpJQK8lxTMzE1JbEHhT
         cyQOkTApzXDlPmmPY7gwoJHF0AjFIhZtTNyt70AnTPq8jeIT/JzAoiirRJx8ivXGUEtf
         RKtfgoHKcNhpiEqLZ2w801J/1LN5oicd9hwTQ4ocCitIGHvgF8yuY59dTpd5S1GZjlN2
         DSbQ==
X-Gm-Message-State: AB4q+uGG+KTwO4CA1DfpKHzzmU/7u7zaJK3hoGI9yzJwDgl9Yu+vetF4
	iU1/qeIEeCmsZ+jnvZtPyBnflJNkF0jJ2As71iv2LCH/MV+VCQzgTebEFkI0x181
X-Gm-Gg: AZFdTZcoBXLbfEnJ4h7zVbJZijNhpSV0nfxYFdYaMfw2nfGLkR9zc/jMIVoqmEoPGtZ
	mPUBKSPTAiF4u8EL8zjzrnL62WnZ1DXNGI9C/TIvYj2yIhtfgdng0tfkViQv+oHc8WQN/fuEA0k
	bm9uHk2tlF/hpNr4HKKKZ7el0OLJCJDxuPDTDbTxK9jQdvIPd+kh36Tm/mChJLNbTTj00G/qpEY
	3NFqxyRaJRAev50Mrk/WEiRzwysrViJw9/D4PmgjEyQtC6IFGzQcT/XUruC3kEtPkc+JsWssSnp
	6u0KQQeA9bQ+51We6UOhOlS2xnYgEXbKbIO7l8X74ZtCGHdnHPCD5QhLGNqk0AYK158+xMWviQq
	EQM1wUOGrGHIRWdpLmwsUqxBJSaZAfUhlORU+AXSdUp9SWFNohaMBHDwn5Hxu3bn2qdcOC0PV37
	03mBIvaIniUMM+k+tPp39jWhKyP5KMgAwYcgxDI7sFd/2366S5vDmb2epSL2gTRaA08TaQ/PTnc
	0QMCeT+guFXZLun27D93FWEthpVl1TNbkpIwrOfv9R/XtF1T8+HZoONj6DCK+plOyG61qy72Xgx
	hNs6zpBTlr707ZM+v1iO/mWPSWBRUjVQTiI2VVnmB7corowSKdTLGrEN2fVEBkoaypXsj2Igwsn
	FD0a+damMSsKwm88xC153ehcwKiK9Jpj0v4+fLB3LZ5Abdfmh0fpacFKfp8HziwDsfPHP8si3Vo
	b39NKLqzSy0ZHX34/QJJEhUDghFjWrvLsCF040emVopFfSCw9yiAoUhLATEQj6MEGKk3EHYcNs2
	Fhg/Z7445QiYdVRpA==
X-Received: by 2002:a05:620a:bc7:b0:949:72c3:def2 with SMTP id af79cd13be357-94d47445753mr650388385a.69.1797437741028;
        Wed, 16 Dec 2026 08:15:41 -0800 (PST)
Received: from fedora (ec2-52-70-167-183.compute-1.amazonaws.com. [52.70.167.183])
        by smtp.gmail.com with ESMTPSA id 6a1803df08f44-924358474acsm21417566d6.35.2026.12.16.08.15.40
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 08:15:40 -0800 (PST)
From: Stephen Smalley <stephen.smalley.work@gmail.com>
To: selinux@vger.kernel.org
Cc: plautrba@redhat.com,
	omosnacek@gmail.com,
	jason@perfinion.com,
	jwcart2@gmail.com,
	cathy.hu@suse.com,
	Stephen Smalley <stephen.smalley.work@gmail.com>
Subject: [PATCH v4 21/34] libsepol: do not merge conditional xperm rules across drivers
Date: Wed, 16 Dec 2026 11:14:56 -0500
Message-ID: <20261216161510.920406-21-stephen.smalley.work@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261216161510.920406-1-stephen.smalley.work@gmail.com>
References: <20261216161510.920406-1-stephen.smalley.work@gmail.com>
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

