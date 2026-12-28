Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.222.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798492129;
	b=zOabAC61gxbygd5rYxBP82bmhuzumQ5uP7igO/5+eg0DwKU9wpV6iYaT7MD5g5eYKCae
	 Gi3i7FeZzW4mk2Jfm78XssgB2b76/jgwzCvZB+lR0+xF7kmId9G1Y7Wi9jiO1pjweSTR3
	 0gN1Fg/536Rf9ByTKEyngceztRNOk7AeUpKpFxOeb/9qvGt27r1A9XyaFpIleCjA6wKHv
	 DN/x6tGSUnLJkfd7aEQ5VrcrB66WQO6eShjpAZJPNqvn9Yr7NgjyVd8s6a0RTWqnhpbfC
	 UG//KJgyMPa9eCu5wViKaLPVgFevzAKjis0wRVVy85KJiu+fcuH1QrdlP8bJ66U6qow==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798492129;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=9upl6pX8RbGc9cAwY+RON9s3Ht2rz/2nyt2zRUxFDwI=;
	b=kthFo1oOo1A/8ER62t2VrUPVrMAACG5D8CvGSs6w/uh+LCaUYCtu2JSu5xsRwGCxWcel
	 wc0DI5GQkZLDC6Hnzvr3uq0+RIJSlOkYPpc/EWbEqyktXaUmP5Lr9mCJ5EGUsN0imtmps
	 kwDlzkLXyYOB3tD0zKIMLZ/4xF1vAPq4ujTl+lhIJ+ZkEyDhVy+eg0FbYTuuDQKYTLTLu
	 eZR3WAHcBdWF2y8YjjafV6SxySXUlb9sLC00XW03PihDn1tx2Ptp4k0VkaRDBm6cQ81vA
	 0LqNbqOUlKf1wnKPBY9qm8KquNH74B9kiLenlDJmWG+h/XkXpai79eSnTQV8KTiMTRA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=lL2FA7Tu;
	arc=none smtp.remote-ip=209.85.222.172
Received: from mail-qk1-f172.google.com (mail-qk1-f172.google.com [209.85.222.172])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BBB88606A68A
	for <selinux@vger.kernel.org>; Mon, 28 Dec 2026 21:08:48 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BBB88606A68A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=lL2FA7Tu
Received: by mail-qk1-f172.google.com with SMTP id af79cd13be357-953962ef897so554664385a.2
        for <selinux@vger.kernel.org>; Mon, 28 Dec 2026 13:08:48 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798492128; x=1799096928; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=9upl6pX8RbGc9cAwY+RON9s3Ht2rz/2nyt2zRUxFDwI=;
        b=lL2FA7Tu+LXuokLRoiDgqNp5sk9E4yyv9aSxVnHQxXRZGVkZoo9HpjunTEbDcFR0Mh
         1Jg1dHGNknwKn7BrgzmDvYK9DngoundQXZJVfkT9O6t7nKLB9sAEXDNnerW5JOnORkUf
         WBxWJJj0NcUqeGLs/pXrLn70yqkQv+7Ov0vD2kKvFizAs9o9srHaS5poJn+XohtHjgw3
         HFOXLs8VYtKDD/sUCflJzWTbAQWk0bQVR3QoA1PpIQ7G8q1YIV54ZvhMg97u04bQjI0O
         2UKeUS73BcNC506eeTZPrMfiSFRbMK+r44llX608Nm/7VxdUG5YtwV3QEdVLjKam7iuo
         VrGQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798492128; x=1799096928;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=9upl6pX8RbGc9cAwY+RON9s3Ht2rz/2nyt2zRUxFDwI=;
        b=N5Bbirh508npB0OgD1dN0/Ayh3ZD+0Pk+9W4DO6npNUmZrhWDhW3I0fXTQAtsO8OhK
         qTXUO7AaQRbcq4dH1WGPVj+naEQcxSCT4DlbnhzPK8ifsPRXZN4LmQTayVv082EaD/Hw
         SFeUNm2K9jdY96kgKbfzmT4yEYlsuG4jFSVI1GHGyOUmih4oNNff2btypPKhRmpbqu5O
         S70NqxhRWqlSypL0F1syaFsyu6/CTaeqFY/iMXP6j6Hl02dMAW2/5nIIXV5SZT0L78kR
         tXKRrPRMaL8tBvnIPEtxmomLBvE8Qtjxq3oFt8kYo01h+fKSl5KsB/EBeGqX5XLHfo3Q
         QXUw==
X-Gm-Message-State: AB4q+uEsAiAByKWwxn56p8H3cx0icAJnOg/rv7vLM1BScaNoGNgRw27e
	dcEDLna6XYU3sWk5/i0qhojj+xS3V81wEtUf0ujMibJn7PcwXNtFklb8xT/lISVz
X-Gm-Gg: AZFdTZc8cV6gCmz3F9Rf2bxlBcHFyRKn0TkzgD45IRsstWj0F0yxsFw7/zX597KJMFR
	UW0nurr7O/SUBgbD4fYUCAvzvPPHWXA3vQPAFw0VvOtGtZyIhDSg22EavdBBLGkQ4lXn6IwxWB1
	+EcN4AhndTod2bR1a93nATKfN//VhE86DI0VjfI+XrCZmfa69zDl86rlruEJn5U1otYxs7BCQ7D
	MVZwicFY7ItIX8FElaRezI/fIyjgK8WJkdg3uqgO1Eb0YRC7zmiWCfHZxFE3wHmuO3VpUo2rGzQ
	NSiK3BdFUYWoYtXsxRz5OCZ0nTWzVsg2YAggZA0llcaYh1qjSk+oB7DWy5hEZvBJOkxp1PZK6hJ
	HvN8D0zSwxS5vM3f3/DQ97AUYMWlEATdkG6ObKzyE9zZ2+rpjXbFvtwckd2AyOaZPINnewoJ/4u
	lDczQ1o0ltQKJPKOOrTvR5CdI78KcXuab7bQcAGQd+D4jhT26d07G6MC8FrGv3SSdNS0yZ+fyYD
	t7hwP+mSFZyTCLffRFpIj7QvDoJX7Eq+eYDHpXxBihTLyIaq//4KEqCZpUn8GcLmcxiqOA3Fw2N
	jCD6ZyzsT2vWEXgrJJHZKMGNHLEL27ga+cvs09hX6oZosLJUL8vU6U0H/EZl/UTFfU9vrURDDSL
	LK+6gQqq0SbjqYIc/TSh5XhGYy31wNKATT0Eumv0ngOdvUvBezAGL3HFF4ynt9679mqdXnObWpJ
	iC3pmmKlTjxuJ1SV/G3wLbsrbvoc1iZVX5UPkDvrkLI+lCzcpgNPGKherS9rkCbLn/D0O3
X-Received: by 2002:a05:620a:290e:b0:94a:d3a7:2f62 with SMTP id af79cd13be357-9562c0022camr3570344785a.83.1798492127675;
        Mon, 28 Dec 2026 13:08:47 -0800 (PST)
Received: from fedora (ec2-52-70-167-183.compute-1.amazonaws.com. [52.70.167.183])
        by smtp.gmail.com with ESMTPSA id af79cd13be357-951df9f7de6sm2206175685a.26.2026.12.28.13.08.47
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 28 Dec 2026 13:08:47 -0800 (PST)
From: Stephen Smalley <stephen.smalley.work@gmail.com>
To: selinux@vger.kernel.org
Cc: plautrba@redhat.com,
	omosnacek@gmail.com,
	jason@perfinion.com,
	jwcart2@gmail.com,
	cathy.hu@suse.com,
	Stephen Smalley <stephen.smalley.work@gmail.com>
Subject: [PATCH 164/423] libsepol/cil: compare the subnet prefix of ibpkeycon rules as an address
Date: Mon, 28 Dec 2026 16:01:55 -0500
Message-ID: <20261228210648.3758819-164-stephen.smalley.work@gmail.com>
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

The subnet prefix of an ibpkeycon rule is an IPv6 address, and one
address can be written in several ways.  The rules are sorted and
checked for conflicts by the text of the prefix, so that fe80:: and
FE80:: are two prefixes.  Two rules that give one pkey of one prefix
two contexts are accepted:

    (ibpkeycon fe80:: 0x8005 (sys_u sys_r storage_pkey_t ((s0) (s0))))
    (ibpkeycon FE80:: 0x8005 (sys_u sys_r default_pkey_t ((s0) (s0))))

and a rule for a range of pkeys can be sorted before the rule for one
pkey of the same prefix, which then has the context of the range:

    (ibpkeycon FE80:: (0 0xffff) (sys_u sys_r default_pkey_t ((s0) (s0))))
    (ibpkeycon fe80:: 0x8005 (sys_u sys_r storage_pkey_t ((s0) (s0))))

Compare the addresses.  A prefix that is not an address is refused
when the binary policy is written; until then it is sorted by its
text, after the addresses.

Reference: ANT-2026-711EV8OL
Fixes: e564f7b5bd51 ("libsepol: Add Infiniband Pkey handling to CIL")
Signed-off-by: Stephen Smalley <stephen.smalley.work@gmail.com>
---
 libsepol/cil/src/cil_post.c         |  21 ++-
 libsepol/tests/libsepol-tests.c     |   2 +
 libsepol/tests/test-cil-ibpkeycon.c | 195 ++++++++++++++++++++++++++++
 libsepol/tests/test-cil-ibpkeycon.h |  10 ++
 4 files changed, 226 insertions(+), 2 deletions(-)
 create mode 100644 libsepol/tests/test-cil-ibpkeycon.c
 create mode 100644 libsepol/tests/test-cil-ibpkeycon.h

diff --git a/libsepol/cil/src/cil_post.c b/libsepol/cil/src/cil_post.c
index 3ce812725ea0..2660c15a0345 100644
--- a/libsepol/cil/src/cil_post.c
+++ b/libsepol/cil/src/cil_post.c
@@ -301,9 +301,26 @@ int cil_post_ibpkeycon_compare(const void *a, const void *b)
 	int rc = SEPOL_ERR;
 	struct cil_ibpkeycon *aibpkeycon = *(struct cil_ibpkeycon **)a;
 	struct cil_ibpkeycon *bibpkeycon = *(struct cil_ibpkeycon **)b;
+	struct in6_addr aprefix, bprefix;
+	int avalid, bvalid;
 
-	rc = strcmp(aibpkeycon->subnet_prefix_str,
-		    bibpkeycon->subnet_prefix_str);
+	/*
+	 * The policy stores the subnet prefix as an address, and one address
+	 * can be written in several ways, so compare the addresses. A prefix
+	 * that is not an IPv6 address is rejected when the policy is built;
+	 * until then order it by its text, after the valid ones.
+	 */
+	avalid = inet_pton(AF_INET6, aibpkeycon->subnet_prefix_str, &aprefix);
+	bvalid = inet_pton(AF_INET6, bibpkeycon->subnet_prefix_str, &bprefix);
+	if (avalid == 1 && bvalid == 1)
+		rc = memcmp(&aprefix, &bprefix, sizeof(aprefix));
+	else if (avalid == 1)
+		rc = -1;
+	else if (bvalid == 1)
+		rc = 1;
+	else
+		rc = strcmp(aibpkeycon->subnet_prefix_str,
+			    bibpkeycon->subnet_prefix_str);
 	if (rc)
 		return rc;
 
diff --git a/libsepol/tests/libsepol-tests.c b/libsepol/tests/libsepol-tests.c
index 5527842b8c72..f1342a620c5a 100644
--- a/libsepol/tests/libsepol-tests.c
+++ b/libsepol/tests/libsepol-tests.c
@@ -25,6 +25,7 @@
 #include "test-linker-bounds.h"
 #include "test-filename-trans.h"
 #include "test-cil-fsuse.h"
+#include "test-cil-ibpkeycon.h"
 #include "test-cil-netifcon.h"
 #include "test-cil-policy-conf.h"
 #include "test-cil-order.h"
@@ -110,6 +111,7 @@ static bool do_tests(int interactive, int verbose)
 	DECLARE_SUITE(linker_bounds);
 	DECLARE_SUITE(filename_trans);
 	DECLARE_SUITE(cil_fsuse);
+	DECLARE_SUITE(cil_ibpkeycon);
 	DECLARE_SUITE(cil_netifcon);
 	DECLARE_SUITE(cil_policy_conf);
 	DECLARE_SUITE(cil_order);
diff --git a/libsepol/tests/test-cil-ibpkeycon.c b/libsepol/tests/test-cil-ibpkeycon.c
new file mode 100644
index 000000000000..4344f4ff4992
--- /dev/null
+++ b/libsepol/tests/test-cil-ibpkeycon.c
@@ -0,0 +1,195 @@
+#include "test-cil-ibpkeycon.h"
+
+#include <sepol/cil/cil.h>
+#include <sepol/policydb/policydb.h>
+
+#include <stdio.h>
+#include <string.h>
+
+extern int mls;
+
+#define STORAGE_CON "(system_u object_r storage_pkey_t ((s0) (s0)))"
+#define DEFAULT_CON "(system_u object_r default_pkey_t ((s0) (s0)))"
+
+static const char *const base_policy =
+	"(class infiniband_pkey (access))\n"
+	"(classorder (infiniband_pkey))\n"
+	"(sid kernel)\n"
+	"(sidorder (kernel))\n"
+	"(user system_u)\n"
+	"(role object_r)\n"
+	"(type storage_pkey_t)\n"
+	"(type default_pkey_t)\n"
+	"(category c0)\n"
+	"(categoryorder (c0))\n"
+	"(sensitivity s0)\n"
+	"(sensitivityorder (s0))\n"
+	"(sensitivitycategory s0 (c0))\n"
+	"(allow storage_pkey_t default_pkey_t (infiniband_pkey (access)))\n"
+	"(roletype object_r storage_pkey_t)\n"
+	"(roletype object_r default_pkey_t)\n"
+	"(userrole system_u object_r)\n"
+	"(userlevel system_u (s0))\n"
+	"(userrange system_u ((s0) (s0 (c0))))\n"
+	"(sidcontext kernel " DEFAULT_CON ")\n";
+
+/* Messages are only looked at while a test expects cil_compile() to fail. */
+static int capture;
+static unsigned int conflicts;
+
+static void log_handler(__attribute__((unused)) int lvl, const char *msg)
+{
+	if (!capture)
+		fprintf(stderr, "%s", msg);
+	else if (strstr(msg, "Found conflicting ibpkeycon rules"))
+		conflicts++;
+}
+
+int cil_ibpkeycon_test_init(void)
+{
+	cil_set_log_handler(log_handler);
+	return 0;
+}
+
+int cil_ibpkeycon_test_cleanup(void)
+{
+	return 0;
+}
+
+/*
+ * Compile the base policy with the given ibpkeycon statements the way
+ * libsemanage does: a repeated statement is not an error, two statements that
+ * give one subnet prefix and pkey range different contexts are.
+ */
+static int compile_policy(cil_db_t **db, const char *ibpkeycons)
+{
+	cil_db_init(db);
+	cil_set_mls(*db, mls);
+	cil_set_multiple_decls(*db, 1);
+
+	if (cil_add_file(*db, "base.cil", base_policy, strlen(base_policy)))
+		return -1;
+	if (cil_add_file(*db, "ibpkeycon.cil", ibpkeycons, strlen(ibpkeycons)))
+		return -1;
+
+	return cil_compile(*db);
+}
+
+/*
+ * The subnet prefix of an ibpkeycon statement is an IPv6 address, and it is
+ * the address that ends up in the policy. Two contexts for one subnet prefix
+ * and pkey are a conflict, however the prefix is spelled.
+ */
+static void test_cil_ibpkeycon_conflict(void)
+{
+	static const char *const ibpkeycons[] = {
+		"(ibpkeycon fe80:: 0x8005 " STORAGE_CON ")\n"
+		"(ibpkeycon fe80:: 0x8005 " DEFAULT_CON ")\n",
+
+		"(ibpkeycon fe80:: 0x8005 " STORAGE_CON ")\n"
+		"(ibpkeycon FE80:: 0x8005 " DEFAULT_CON ")\n",
+
+		"(ibpkeycon FE80:: 0x8005 " STORAGE_CON ")\n"
+		"(ibpkeycon fe80:0:0:0:: 0x8005 " DEFAULT_CON ")\n",
+
+		"(ibpkeycon fe80:0000:: (1 0x10) " STORAGE_CON ")\n"
+		"(ibpkeycon fe80:: (1 0x10) " DEFAULT_CON ")\n",
+	};
+	cil_db_t *db;
+	size_t i;
+
+	cil_set_log_level(CIL_WARN);
+	capture = 1;
+
+	for (i = 0; i < sizeof(ibpkeycons) / sizeof(ibpkeycons[0]); i++) {
+		conflicts = 0;
+		CU_ASSERT_NOT_EQUAL(compile_policy(&db, ibpkeycons[i]), 0);
+		CU_ASSERT_EQUAL(conflicts, 1);
+		cil_db_destroy(&db);
+	}
+
+	capture = 0;
+	cil_set_log_level(CIL_ERR);
+}
+
+/*
+ * One statement spelled in two ways is one statement, and a subnet prefix
+ * with a different value is a different subnet prefix.
+ */
+static void test_cil_ibpkeycon_duplicate(void)
+{
+	cil_db_t *db;
+	sepol_policydb_t *pdb = NULL;
+	const ocontext_t *c;
+	unsigned int count = 0;
+
+	if (compile_policy(&db,
+			   "(ibpkeycon fe80:: 0x8005 " STORAGE_CON ")\n"
+			   "(ibpkeycon FE80:: 0x8005 " STORAGE_CON ")\n"
+			   "(ibpkeycon fe80:0:0:0:: 0x8005 " STORAGE_CON ")\n"
+			   "(ibpkeycon fe80:0:0:1:: 0x8005 " DEFAULT_CON ")\n"))
+		CU_FAIL_FATAL("Failed to compile policy");
+	if (cil_build_policydb(db, &pdb))
+		CU_FAIL_FATAL("Failed to build policy");
+
+	for (c = pdb->p.ocontexts[OCON_IBPKEY]; c; c = c->next)
+		count++;
+	CU_ASSERT_EQUAL(count, 2);
+
+	sepol_policydb_free(pdb);
+	cil_db_destroy(&db);
+}
+
+/*
+ * The first entry that matches a pkey gives it its context, so for one subnet
+ * prefix the narrower pkey range has to come first, however the prefix is
+ * spelled.
+ */
+static void test_cil_ibpkeycon_order(void)
+{
+	cil_db_t *db;
+	sepol_policydb_t *pdb = NULL;
+	const ocontext_t *c;
+
+	if (compile_policy(&db,
+			   "(ibpkeycon FE80:: (0 0xffff) " DEFAULT_CON ")\n"
+			   "(ibpkeycon fe80:: 0x8005 " STORAGE_CON ")\n"))
+		CU_FAIL_FATAL("Failed to compile policy");
+	if (cil_build_policydb(db, &pdb))
+		CU_FAIL_FATAL("Failed to build policy");
+
+	c = pdb->p.ocontexts[OCON_IBPKEY];
+	CU_ASSERT_PTR_NOT_NULL_FATAL(c);
+	CU_ASSERT_EQUAL(c->u.ibpkey.low_pkey, 0x8005);
+	CU_ASSERT_EQUAL(c->u.ibpkey.high_pkey, 0x8005);
+
+	c = c->next;
+	CU_ASSERT_PTR_NOT_NULL_FATAL(c);
+	CU_ASSERT_EQUAL(c->u.ibpkey.low_pkey, 0);
+	CU_ASSERT_EQUAL(c->u.ibpkey.high_pkey, 0xffff);
+
+	CU_ASSERT_PTR_NULL(c->next);
+
+	sepol_policydb_free(pdb);
+	cil_db_destroy(&db);
+}
+
+int cil_ibpkeycon_add_tests(CU_pSuite suite)
+{
+	if (NULL == CU_add_test(suite, "cil_ibpkeycon_conflict",
+				test_cil_ibpkeycon_conflict)) {
+		CU_cleanup_registry();
+		return CU_get_error();
+	}
+	if (NULL == CU_add_test(suite, "cil_ibpkeycon_duplicate",
+				test_cil_ibpkeycon_duplicate)) {
+		CU_cleanup_registry();
+		return CU_get_error();
+	}
+	if (NULL == CU_add_test(suite, "cil_ibpkeycon_order",
+				test_cil_ibpkeycon_order)) {
+		CU_cleanup_registry();
+		return CU_get_error();
+	}
+	return 0;
+}
diff --git a/libsepol/tests/test-cil-ibpkeycon.h b/libsepol/tests/test-cil-ibpkeycon.h
new file mode 100644
index 000000000000..7e610014a63b
--- /dev/null
+++ b/libsepol/tests/test-cil-ibpkeycon.h
@@ -0,0 +1,10 @@
+#ifndef TEST_CIL_IBPKEYCON_H__
+#define TEST_CIL_IBPKEYCON_H__
+
+#include <CUnit/Basic.h>
+
+int cil_ibpkeycon_test_init(void);
+int cil_ibpkeycon_test_cleanup(void);
+int cil_ibpkeycon_add_tests(CU_pSuite suite);
+
+#endif
-- 
2.56.1

