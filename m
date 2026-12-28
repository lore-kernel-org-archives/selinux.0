Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.222.174
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798492137;
	b=jWg850JVz+96gxlymEIrWcbU6i9en5MOUkJe9Mtvy5K0fPDWvFkELV2xRlUMNhFUoZeN
	 5lhbeykmEosIACSgzva6xiA0oTdgNaxGdy9wAwujrERXeXmgbap/xZcb4ek6MuNi+MtTv
	 bJ23a5SVeeMG8SiWRR+2lWxh6LPI/nWSml3bFawbi6kuSyaueNNDda9hc998cxu0mADCb
	 BIz8XT5Qnq1YnO4HpWYOA/f0aIZ1j+G2FvhiUpeUv0kxxJt7G5fR3XjJqADBT0l4dG3hl
	 ooYnZIHqktY3dCy4miFtYe+LCW148EPMU5tTjmxh9Kfi0Z4l2QD0UTswvcxWmAPN3rA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798492137;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=ZVg7St5w1KMoo7stX8ThmK0DB7cXUqbPIEiuKrZFUPo=;
	b=5O0z5HoBrmKY1dkTkTyBnAHHOjMeifgC+YvxfhaFzTGdOiv1scMS+hCpjaDBWvcgRull
	 Tk+1FtbxXqBjnWCq1QmmjngabljlPmNcP2v9iCo8T2/aGZje1nsP2jw3yxfvXi6US2aj5
	 wd9GyOaUnuNAoVr4FOZivds4Glonbcl0oj4cTdvcKfFG6J/qEcdOEX8O4/QVYalbFERFN
	 uNhdIoDzo/eeuI5J5KXy79ML5PP/VIGoGqwg2YKOkVLPi580gsHA3thjgtjvvMCumCX3A
	 UoBm3j5Jchz0v05u3adcVXVB0jPWeWPd+DHI3CSCz7kyt7X0HdDE+O5hE02ttGmsDYA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=pcywz9Ww;
	arc=none smtp.remote-ip=209.85.222.174
Received: from mail-qk1-f174.google.com (mail-qk1-f174.google.com [209.85.222.174])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0F87B606A68C
	for <selinux@vger.kernel.org>; Mon, 28 Dec 2026 21:08:56 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0F87B606A68C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=pcywz9Ww
Received: by mail-qk1-f174.google.com with SMTP id af79cd13be357-9525216ba0bso715826685a.1
        for <selinux@vger.kernel.org>; Mon, 28 Dec 2026 13:08:56 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798492136; x=1799096936; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ZVg7St5w1KMoo7stX8ThmK0DB7cXUqbPIEiuKrZFUPo=;
        b=pcywz9WwXLqYIT2Ntr9+jPysyqqCuhPP/tJ4s7Hnq1CZRoyfylvFsqMdc37WMu7P9Y
         WsTX2WiGWRHCJVbIZrRVWBAZE7NBGvt4YMCCI4nBnkmumfBKN3T9PqAtV3ZRFMBwi0/W
         pdK3XwOvDvIZCoUX+ZkDn80hFHxY2L47uKXeZi02qr07aXCGFVZBvnWdtwfQkLxXs/LY
         q1VQeHhmiQQ9ye4BTee23Gx8DeY6a7GKSi8hcJ0G1fB8wkS7CitkNm82nYSINHUZ3bSN
         ZX7CtWnVrIqkqJMAZcpH1HgST9+KWK5nsRqKik+2fj3ykDL+35Px9kVQRf3nJ0wHOWUK
         jnsQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798492136; x=1799096936;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=ZVg7St5w1KMoo7stX8ThmK0DB7cXUqbPIEiuKrZFUPo=;
        b=sp+G0mLkqIjXmbajG3Al8vkNh9PCdvm3DxnT618/WteN5T7Wokk7LzUge0R7aLJbLZ
         jF1IEwZ8sn8wneaj8BcCEsSZJJ/EQbISIQQODTy0jtGQGFMzYRr65GFyi9GYvFAUt/nv
         GD6TDV/fFToPMnlNE7PtXqUzGwDosNWGhWoxLVzrZ3Rtb3PS81JCjh2c55E+W15EOyRK
         is4rMIh4Jdnfmmr3Ek/O5B8nj5V69pE8GOed+v/y1MXu2tjV5Sy+DG87dIW1lQuipybR
         9vEIhGuhVPjBGPSyLIcmvlb0UIO3qPM6OyY3v8sboQi3yH9101JY541GRI8PGYtmvCDy
         mb2g==
X-Gm-Message-State: AB4q+uEA8aZLrbjth6JqCvLF29/midFUSZpW8USyskC0gS8xyLMnHkZC
	gXvR3i8HFZQJaVQc3Ab2Dcy3iXqeVKIiepaQIYUca95Wyj1nWS6D5SuPwmmPIOwb
X-Gm-Gg: AZFdTZfBvNQPbsjy2mOweXhdFfJZ0cjmiApYlMyVxQs9nQBdH923lrwxRoPp2UA7GR6
	qtJwJavMQerjVOz9B6H03+dgr7aW7HW/2qSJZ681ELPRupfg/BlhDUw0PsZb/+boY/AqORTbDW3
	0yrH1+o3MDJmvZSgk3CbOGQvY3kH/BeMzMRULQO4e2gExh1izrgXdsii/ObklEG+HGpKRymtODX
	zpRjIpotdqlvG0Sla8Um8D1RscXxiOB95Sfctvxhclmqm5QsQDXi1LWfGDngrOClZNc025WrBxP
	ARikLXr5lnUVAB0iOuEg/Kqt7tf3NuvFdHAiW5c+2O5fWSuxI6zmIG+TpWkbhHdznhuMv9IEkaB
	BpAgbWo2rY/l3V/l1ZOFg7ygkDp8QPNcboorT6bHa7BAQYuS5FlLBpWNxpMqhpbQT+/1yWRpCkN
	AnKqHp6lKYAQbh3kaOkrnJy07beVwV+BI0FKjGWjYWHDcEJ7NiTGzOnQhruV5s7Y8vylCAGHKfD
	Ktv/8+nj2gvvd9Bnssf+GMUKlt1J+9BGvyOaklTU4hOhneLb4xoMBMaUntEA0+XjevNyZcfChYR
	7ZcpSqJxupYaDYWUkIcTigzujdjfdQHy2oQq+hs5FD5XUJ4g/M29MNR/fy7Pnbo2pXrj6RAiCff
	2Dj/fHijzvw1UI+VnHzg5bxjjV7DFX6LtOaupwgXpLtXyVVtmbD7reFzVQ3EpbJLor++i6qCdIS
	cLpVqPg0rfG/GNArKmVGKWm00Nc/K3UD7oRiRCpQVMNJc5j0R0WMQ/5o1pluE4ilKO/J5P
X-Received: by 2002:a05:620a:4613:b0:949:7015:7968 with SMTP id af79cd13be357-9562b83e23fmr4006784085a.18.1798492135937;
        Mon, 28 Dec 2026 13:08:55 -0800 (PST)
Received: from fedora (ec2-52-70-167-183.compute-1.amazonaws.com. [52.70.167.183])
        by smtp.gmail.com with ESMTPSA id af79cd13be357-951df9f7de6sm2206175685a.26.2026.12.28.13.08.55
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 28 Dec 2026 13:08:55 -0800 (PST)
From: Stephen Smalley <stephen.smalley.work@gmail.com>
To: selinux@vger.kernel.org
Cc: plautrba@redhat.com,
	omosnacek@gmail.com,
	jason@perfinion.com,
	jwcart2@gmail.com,
	cathy.hu@suse.com,
	Stephen Smalley <stephen.smalley.work@gmail.com>
Subject: [PATCH 178/423] libsepol: warn when ibpkeycon or ibendportcon statements are not written
Date: Mon, 28 Dec 2026 16:02:09 -0500
Message-ID: <20261228210648.3758819-178-stephen.smalley.work@gmail.com>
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

A policy that is written in version 30 or older, e.g. with
"secilc -c 30" or "checkpolicy -c 30", has none of its ibpkeycon and
ibendportcon statements, and nothing says so.  The pkeys and end
ports then have the label of the unlabeled initial SID.

The format of these versions has no place for the statements, and
only the object contexts that the format has are written.

Warn that the statements are discarded, as is done for other parts of
a policy that an old version cannot hold:

    ibpkeycon statements are defined but policy version is 30 (31
    required), discarding

Fixes: 9fbb3112769a ("libsepol: Add ibpkey ocontext handling")
Fixes: 118c0cd1038e ("libsepol: Add ibendport ocontext handling")
Reference: ANT-2026-17M0GI8A
Signed-off-by: Stephen Smalley <stephen.smalley.work@gmail.com>
---
 libsepol/src/write.c                          |  19 +++
 libsepol/tests/libsepol-tests.c               |   2 +
 libsepol/tests/policies/test-write/ibcon.conf |  28 ++++
 libsepol/tests/test-write.c                   | 138 ++++++++++++++++++
 libsepol/tests/test-write.h                   |  10 ++
 5 files changed, 197 insertions(+)
 create mode 100644 libsepol/tests/policies/test-write/ibcon.conf
 create mode 100644 libsepol/tests/test-write.c
 create mode 100644 libsepol/tests/test-write.h

diff --git a/libsepol/src/write.c b/libsepol/src/write.c
index c27aeeed8495..0d10d40e1d7a 100644
--- a/libsepol/src/write.c
+++ b/libsepol/src/write.c
@@ -1328,6 +1328,25 @@ static int ocontext_write_selinux(const struct policydb_compat_info *info,
 			}
 		}
 	}
+
+	/* Only the first info->ocon_num object context lists are written. */
+	if (info->ocon_num <= OCON_IBPKEY && p->ocontexts[OCON_IBPKEY])
+		WARN(fp->handle,
+		     "ibpkeycon statements are defined but %spolicy version is %u (%d required), discarding",
+		     p->policy_type == POLICY_KERN ? "" : "module ",
+		     p->policyvers,
+		     p->policy_type == POLICY_KERN ?
+			     POLICYDB_VERSION_INFINIBAND :
+			     MOD_POLICYDB_VERSION_INFINIBAND);
+	if (info->ocon_num <= OCON_IBENDPORT && p->ocontexts[OCON_IBENDPORT])
+		WARN(fp->handle,
+		     "ibendportcon statements are defined but %spolicy version is %u (%d required), discarding",
+		     p->policy_type == POLICY_KERN ? "" : "module ",
+		     p->policyvers,
+		     p->policy_type == POLICY_KERN ?
+			     POLICYDB_VERSION_INFINIBAND :
+			     MOD_POLICYDB_VERSION_INFINIBAND);
+
 	return POLICYDB_SUCCESS;
 }
 
diff --git a/libsepol/tests/libsepol-tests.c b/libsepol/tests/libsepol-tests.c
index a1b1a1b5c4ab..033e9c56e8c8 100644
--- a/libsepol/tests/libsepol-tests.c
+++ b/libsepol/tests/libsepol-tests.c
@@ -65,6 +65,7 @@
 #include "test-cil-empty-cats.h"
 #include "test-cil-permx-classmap.h"
 #include "test-cil-ocon-range.h"
+#include "test-write.h"
 #include "test-cil-validatetrans.h"
 #include "test-cil-filecon-any.h"
 #include "test-cil-write-ast-classorder.h"
@@ -161,6 +162,7 @@ static bool do_tests(int interactive, int verbose)
 	DECLARE_SUITE(cil_empty_cats);
 	DECLARE_SUITE(cil_permx_classmap);
 	DECLARE_SUITE(cil_ocon_range);
+	DECLARE_SUITE(write);
 	DECLARE_SUITE(cil_validatetrans);
 	DECLARE_SUITE(cil_filecon_any);
 	DECLARE_SUITE(cil_write_ast_classorder);
diff --git a/libsepol/tests/policies/test-write/ibcon.conf b/libsepol/tests/policies/test-write/ibcon.conf
new file mode 100644
index 000000000000..904bdd90a923
--- /dev/null
+++ b/libsepol/tests/policies/test-write/ibcon.conf
@@ -0,0 +1,28 @@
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
+type sys_isid;
+type pkey_t;
+type endport_t;
+allow sys_isid self : process transition;
+role sys_role;
+role sys_role types { sys_isid pkey_t endport_t };
+gen_user(sys_user,, sys_role, s0, s0 - s0:c0)
+sid kernel gen_context(sys_user:sys_role:sys_isid, s0)
+
+# Both statements need POLICYDB_VERSION_INFINIBAND (base modules:
+# MOD_POLICYDB_VERSION_INFINIBAND); older versions cannot hold them.
+ibpkeycon fe80:: 0xFFFF gen_context(sys_user:sys_role:pkey_t, s0)
+ibendportcon mlx4_0 1 gen_context(sys_user:sys_role:endport_t, s0)
diff --git a/libsepol/tests/test-write.c b/libsepol/tests/test-write.c
new file mode 100644
index 000000000000..6888c240d191
--- /dev/null
+++ b/libsepol/tests/test-write.c
@@ -0,0 +1,138 @@
+#include "test-write.h"
+
+#include "helpers.h"
+
+#include <sepol/debug.h>
+#include <sepol/handle.h>
+#include <sepol/policydb/expand.h>
+#include <sepol/policydb/link.h>
+
+#include <stdarg.h>
+#include <stdio.h>
+#include <string.h>
+
+extern int mls;
+
+struct ibcon_warnings {
+	unsigned int ibpkey;
+	unsigned int ibendport;
+};
+
+int write_test_init(void)
+{
+	return 0;
+}
+
+int write_test_cleanup(void)
+{
+	return 0;
+}
+
+#ifdef __GNUC__
+__attribute__((format(printf, 3, 4)))
+#endif
+static void count_ibcon_warnings(void *varg, sepol_handle_t *handle,
+				 const char *fmt, ...)
+{
+	struct ibcon_warnings *warnings = varg;
+	char msg[256];
+	va_list ap;
+
+	va_start(ap, fmt);
+	vsnprintf(msg, sizeof(msg), fmt, ap);
+	va_end(ap);
+
+	if (sepol_msg_get_level(handle) != SEPOL_MSG_WARN)
+		return;
+	if (strstr(msg, "ibpkeycon"))
+		warnings->ibpkey++;
+	if (strstr(msg, "ibendportcon"))
+		warnings->ibendport++;
+}
+
+/* Write the policy in the given version and count the InfiniBand warnings. */
+static void write_policy(sepol_handle_t *handle, policydb_t *p,
+			 unsigned int version, struct ibcon_warnings *warnings)
+{
+	struct policy_file pf;
+
+	warnings->ibpkey = 0;
+	warnings->ibendport = 0;
+
+	policy_file_init(&pf);
+	pf.type = PF_LEN;
+	pf.handle = handle;
+
+	p->policyvers = version;
+	CU_ASSERT(policydb_write(p, &pf) == 0);
+}
+
+/*
+ * ibpkeycon and ibendportcon statements cannot be represented in policies
+ * older than POLICYDB_VERSION_INFINIBAND or base modules older than
+ * MOD_POLICYDB_VERSION_INFINIBAND. Writing such a version drops them, which
+ * must be reported, since the InfiniBand objects then become unlabeled.
+ */
+static void test_write_ibcon_discarded(void)
+{
+	policydb_t basemod, expanded;
+	struct ibcon_warnings warnings;
+	sepol_handle_t *handle;
+
+	handle = sepol_handle_create();
+	CU_ASSERT_PTR_NOT_NULL_FATAL(handle);
+	sepol_msg_set_callback(handle, count_ibcon_warnings, &warnings);
+
+	if (test_load_policy(&basemod, POLICY_BASE, mls, "test-write",
+			     "ibcon.conf"))
+		CU_FAIL_FATAL("Failed to load policy");
+
+	CU_ASSERT_PTR_NOT_NULL_FATAL(basemod.ocontexts[OCON_IBPKEY]);
+	CU_ASSERT_PTR_NOT_NULL_FATAL(basemod.ocontexts[OCON_IBENDPORT]);
+
+	write_policy(handle, &basemod, MOD_POLICYDB_VERSION_INFINIBAND,
+		     &warnings);
+	CU_ASSERT_EQUAL(warnings.ibpkey, 0);
+	CU_ASSERT_EQUAL(warnings.ibendport, 0);
+
+	write_policy(handle, &basemod, MOD_POLICYDB_VERSION_INFINIBAND - 1,
+		     &warnings);
+	CU_ASSERT_EQUAL(warnings.ibpkey, 1);
+	CU_ASSERT_EQUAL(warnings.ibendport, 1);
+
+	basemod.policyvers = MOD_POLICYDB_VERSION_MAX;
+	if (link_modules(NULL, &basemod, NULL, 0, 0))
+		CU_FAIL_FATAL("Failed to link base module");
+
+	if (policydb_init(&expanded))
+		CU_FAIL_FATAL("Failed to initialize policy");
+
+	if (expand_module(NULL, &basemod, &expanded, 0, 0))
+		CU_FAIL_FATAL("Failed to expand policy");
+
+	CU_ASSERT_PTR_NOT_NULL_FATAL(expanded.ocontexts[OCON_IBPKEY]);
+	CU_ASSERT_PTR_NOT_NULL_FATAL(expanded.ocontexts[OCON_IBENDPORT]);
+
+	write_policy(handle, &expanded, POLICYDB_VERSION_INFINIBAND, &warnings);
+	CU_ASSERT_EQUAL(warnings.ibpkey, 0);
+	CU_ASSERT_EQUAL(warnings.ibendport, 0);
+
+	write_policy(handle, &expanded, POLICYDB_VERSION_INFINIBAND - 1,
+		     &warnings);
+	CU_ASSERT_EQUAL(warnings.ibpkey, 1);
+	CU_ASSERT_EQUAL(warnings.ibendport, 1);
+
+	policydb_destroy(&basemod);
+	policydb_destroy(&expanded);
+	sepol_handle_destroy(handle);
+}
+
+int write_add_tests(CU_pSuite suite)
+{
+	if (NULL == CU_add_test(suite, "write_ibcon_discarded",
+				test_write_ibcon_discarded)) {
+		CU_cleanup_registry();
+		return CU_get_error();
+	}
+	return 0;
+}
diff --git a/libsepol/tests/test-write.h b/libsepol/tests/test-write.h
new file mode 100644
index 000000000000..67833b8e3bd5
--- /dev/null
+++ b/libsepol/tests/test-write.h
@@ -0,0 +1,10 @@
+#ifndef TEST_WRITE_H__
+#define TEST_WRITE_H__
+
+#include <CUnit/Basic.h>
+
+int write_test_init(void);
+int write_test_cleanup(void);
+int write_add_tests(CU_pSuite suite);
+
+#endif
-- 
2.56.1

