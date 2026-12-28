Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.222.180
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798492124;
	b=0FC5R1mKZMdkjf8qlONzS52Y/4pLFNT9waYb7QSoVcQN4vuc1626HPrFrMEoCzFBQAMG
	 Y8NSlgPFYWWhuziCiE9IiDp70/1uh4+tJ+GZA066nF75pKo7EEYlNHmqZxdvcXBz7053w
	 job1vgdLat8SPnuyjQOlU74iZE+D94xKLWmNwweBLwDvuD6SvH+Y5HCNU+zdmfmWiMS6p
	 3lGh/6gzIMAwKy8b1c3AUpmvam5HATuQ2iNagSLSqY5fIB2iPNbTh6QUZ9e89OR/DkwTt
	 8QbWK+FAhJ1BWPx97lHK2uxmCUXY1ihkPL+dlar1knfH2iKFo9pWsnXgMpRkQih1FXg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798492124;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=HEUty8wBC3niZVHmAWTTonTkpam7hjaTTCJO0ptf42g=;
	b=jrK3yQtn7AcLUq4axjSQe0Rco8VvS363B9dFXh7so1WoZP921ggR1yI0HdTaeI3Gy7fQ
	 v3zjSFM0Cl4Ujsvgl/HEfkgXSWyY4F3nFRV+f+WMOCriXB4Yv6vIlVqMXv/0mCMlitviM
	 b97ENk/wmsO9LPHdqis7HFMAaehDBo/mVGy38wzv5PL2TReehH16CYaFOYCX1s+J4CHgr
	 Mrp6sjyYIb7BEzHyMmelSdZoaI1wBnZKz8s8Pn0In7oWN4qC+jHT0sSKePEAeYEnxDUaT
	 wEr8Bee7EFRmyrkpvvnOzueCChmsrU4vCfSnfV19nIedGgYY2lHa+kdPLdGvcOukEzA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=CHWukhHO;
	arc=none smtp.remote-ip=209.85.222.180
Received: from mail-qk1-f180.google.com (mail-qk1-f180.google.com [209.85.222.180])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BB624606A68E
	for <selinux@vger.kernel.org>; Mon, 28 Dec 2026 21:08:43 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BB624606A68E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=CHWukhHO
Received: by mail-qk1-f180.google.com with SMTP id af79cd13be357-96409406075so169575685a.3
        for <selinux@vger.kernel.org>; Mon, 28 Dec 2026 13:08:43 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798492123; x=1799096923; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=HEUty8wBC3niZVHmAWTTonTkpam7hjaTTCJO0ptf42g=;
        b=CHWukhHOHTqbo4EFzZ5fov+Bbl5hc+5tjX66/FYGAHc9+rRU+Emb5IDz98ATKaFM53
         5eWme2+DKp6xsfrZIl7wgEyEp9ITCNBB5GiPR8l/OiVINUHas6kNLLeRrShJ6d4MVVL3
         U26M1JZu8sC2GJYkYLeKw2qCsB7IE4R6smgrvY8uyxTv3ClAg5zJz4KK+hpPLvBETxvR
         MZhYQvu0U6zE9oHmutI73oRLL1e2IjgFloRfILAoATWJqStOkUbpJpNEBtB6lITC3kw4
         FfXcIf9EgGZ9A+Ie8VnP7Vx/bCkO+w+31lBJcWkPw2qRl9aGPi1EsQFhQGutM3fXXRBn
         2q9Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798492123; x=1799096923;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=HEUty8wBC3niZVHmAWTTonTkpam7hjaTTCJO0ptf42g=;
        b=kNPppUGDlScaflxAyJ/1Sx1RyStlIdt++sJ2hcWDkNa3GmzX/n43/wpD0MxmxD/q2d
         mcxU5N/WbVMxtgaoipWAhTjRK+QiaeEwXyL+BZNdzQzrWvidcNY7Z/DT91DTNc+E7LLA
         QEsNn0z25yuH5v8L8e71YF/Rq/x0e0kZLDaJVXA1HgOmw+ITj4Bn6aojWnQs51od2dVb
         BsoGJlCpsyeJIyyPc/JwC6MtYmXiGJxZ9lSgg9lqw/SCRQNo3w4iDy5tE3PGG/en/yUb
         /gKTzXvT3i6YBFHYQNs2ills3JtxZ3sd0DxXVtM+t+C/s6vTtTdjAqo+PTPcbLJsyW5e
         Fo9Q==
X-Gm-Message-State: AB4q+uF3idUxTgtmn0mZA2V9yA+bOPrlnhxWxtdyc6ZvduZARwrFgRFI
	3gsqGgSMC19Tgqa8e2w2B8/ojq+XNk4ZSrNpcLXCeyoO78J9cUqHAWqFTslD6GzC
X-Gm-Gg: AZFdTZd4kMHrPquXjWCjik+4/nMIllOQj63nrRksf9YKm/kKVNr4aAMuztenfrNQVxk
	AWCiPv37/OymyIP5gmYLvdQLEuBz51lrc6Wf2P8y506tyFLEJjL6tgkEl0PcF6N+2lpRuFUjzkW
	lABNMEWGW7BcFc55RZz4b60TWEfvnG+x1iC8USiLUvTyGXiZTB0RuIzYIUD6x09kf8T6VntRojC
	p+1MWzQLUFe4dayGj2nKPuG+qiVpip0bQfEXuOIF37eW50oMRS6u52jYkSBqon+aTNGMkXBLYNX
	sxJZaXtNu893XDX+k4bnjegxNNOmhCta6ykXMlJ/AK5vWtEPGUs8FKy6jkU1vUE/Tpj8UKM1aIS
	y1TrMA7sn1W9qjHnuXT2P+js9o1s6USqDy42WkO3U6Uy2I6rdHyOYljZs9nGSbQnPXQwobUK+u9
	Uufj4xEGJHB1Jg+d8szypSVWeurRuD9yOd94ANzBsnM8vb6eor/HfvenQoJGNf5jp7BgDwjP76J
	AZu5Ku/HpQMspd/XkCzBlWCYbF6KT8uB+Cb1C9ywJmAKEWCghFYKw0xGB097ILFvaC0ZwGNS9lF
	NuUKpydtdsVM9qvzDjxiIW7NVcY8KpspeVgNDVchcLYUy03zdFfldeBNR9p5HARwPsEBnHbVeOz
	J0hN99CUJf7bhXljbW3fI+vtjGfr7X35pS1BISrX3l7kb6Y5cX+8bpWuvnrY3X7bcnuhyhZSa7f
	Xopg4sXG/sxouTT7oFRNDe5FfqSZkVJkhd2DqfqwBg85voZHaKEpuy2shFISz7fgVXVjsi
X-Received: by 2002:a05:620a:4409:b0:949:70ec:7e98 with SMTP id af79cd13be357-9562ad92145mr3721116185a.40.1798492122702;
        Mon, 28 Dec 2026 13:08:42 -0800 (PST)
Received: from fedora (ec2-52-70-167-183.compute-1.amazonaws.com. [52.70.167.183])
        by smtp.gmail.com with ESMTPSA id af79cd13be357-951df9f7de6sm2206175685a.26.2026.12.28.13.08.42
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 28 Dec 2026 13:08:42 -0800 (PST)
From: Stephen Smalley <stephen.smalley.work@gmail.com>
To: selinux@vger.kernel.org
Cc: plautrba@redhat.com,
	omosnacek@gmail.com,
	jason@perfinion.com,
	jwcart2@gmail.com,
	cathy.hu@suse.com,
	Stephen Smalley <stephen.smalley.work@gmail.com>
Subject: [PATCH 155/423] libsepol/cil: refuse two fsuse rules for a filesystem with different behaviors
Date: Mon, 28 Dec 2026 16:01:46 -0500
Message-ID: <20261228210648.3758819-155-stephen.smalley.work@gmail.com>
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

A filesystem has one labeling behavior.  Two fsuse rules for the same
filesystem are refused when they have the same behavior,

    (fsuse trans tmpfs tmpfs_context)
    (fsuse trans tmpfs other_context)

and accepted without a message when the behaviors differ:

    (fsuse trans tmpfs tmpfs_context)
    (fsuse xattr tmpfs other_context)

checkpolicy refuses the same pair in a policy.conf.

The rules are sorted by behavior and name, and only rules that compare
equal are checked against each other.  Look for conflicts by the name
of the filesystem alone, and take two rules for one filesystem for the
same rule, which multiple-decls allows to be repeated, only when the
behavior is the same as well.  Sort the rules by behavior and name
afterwards, so that they are written in the same order as before.

Reference: ANT-2026-RPZCCM4W
Signed-off-by: Stephen Smalley <stephen.smalley.work@gmail.com>
---
 libsepol/cil/src/cil_post.c     |  22 +++-
 libsepol/tests/libsepol-tests.c |   2 +
 libsepol/tests/test-cil-fsuse.c | 175 ++++++++++++++++++++++++++++++++
 libsepol/tests/test-cil-fsuse.h |  10 ++
 4 files changed, 208 insertions(+), 1 deletion(-)
 create mode 100644 libsepol/tests/test-cil-fsuse.c
 create mode 100644 libsepol/tests/test-cil-fsuse.h

diff --git a/libsepol/cil/src/cil_post.c b/libsepol/cil/src/cil_post.c
index 2679d7929ba8..fdcf3c864bbd 100644
--- a/libsepol/cil/src/cil_post.c
+++ b/libsepol/cil/src/cil_post.c
@@ -757,10 +757,24 @@ static int cil_post_devicetreecon_context_compare(const void *a, const void *b)
 			       b_devicetreecon->context);
 }
 
+/*
+ * A filesystem can only have one labeling behavior, so fsuse rules are
+ * checked for conflicts by filesystem name alone.
+ */
+static int cil_post_fsuse_name_compare(const void *a, const void *b)
+{
+	struct cil_fsuse *a_fsuse = *(struct cil_fsuse **)a;
+	struct cil_fsuse *b_fsuse = *(struct cil_fsuse **)b;
+	return strcmp(a_fsuse->fs_str, b_fsuse->fs_str);
+}
+
 static int cil_post_fsuse_context_compare(const void *a, const void *b)
 {
 	struct cil_fsuse *a_fsuse = *(struct cil_fsuse **)a;
 	struct cil_fsuse *b_fsuse = *(struct cil_fsuse **)b;
+	if (a_fsuse->type != b_fsuse->type) {
+		return 1;
+	}
 	return context_compare(a_fsuse->context, b_fsuse->context);
 }
 
@@ -2853,13 +2867,19 @@ static int cil_post_db(struct cil_db *db)
 		goto exit;
 	}
 
-	rc = __cil_post_process_context_rules(db->fsuse, cil_post_fsuse_compare,
+	rc = __cil_post_process_context_rules(db->fsuse,
+					      cil_post_fsuse_name_compare,
 					      cil_post_fsuse_context_compare,
 					      db, CIL_FSUSE, CIL_KEY_FSUSE);
 	if (rc != SEPOL_OK) {
 		cil_log(CIL_ERR, "Problems processing fsuse rules\n");
 		goto exit;
 	}
+	/* Conflicts are found by name, but the rules are ordered by behavior */
+	if (db->fsuse->count > 1) {
+		qsort(db->fsuse->array, db->fsuse->count,
+		      sizeof(*db->fsuse->array), cil_post_fsuse_compare);
+	}
 
 	rc = __cil_post_process_context_rules(db->filecon,
 					      cil_post_filecon_compare,
diff --git a/libsepol/tests/libsepol-tests.c b/libsepol/tests/libsepol-tests.c
index 7f2c1a10d177..1c521d6a5305 100644
--- a/libsepol/tests/libsepol-tests.c
+++ b/libsepol/tests/libsepol-tests.c
@@ -24,6 +24,7 @@
 #include "test-linker.h"
 #include "test-linker-bounds.h"
 #include "test-filename-trans.h"
+#include "test-cil-fsuse.h"
 #include "test-cil-netifcon.h"
 #include "test-cil-policy-conf.h"
 #include "test-cil-order.h"
@@ -107,6 +108,7 @@ static bool do_tests(int interactive, int verbose)
 	DECLARE_SUITE(linker);
 	DECLARE_SUITE(linker_bounds);
 	DECLARE_SUITE(filename_trans);
+	DECLARE_SUITE(cil_fsuse);
 	DECLARE_SUITE(cil_netifcon);
 	DECLARE_SUITE(cil_policy_conf);
 	DECLARE_SUITE(cil_order);
diff --git a/libsepol/tests/test-cil-fsuse.c b/libsepol/tests/test-cil-fsuse.c
new file mode 100644
index 000000000000..7263507a5a42
--- /dev/null
+++ b/libsepol/tests/test-cil-fsuse.c
@@ -0,0 +1,175 @@
+#include "test-cil-fsuse.h"
+
+#include <sepol/cil/cil.h>
+#include <sepol/errcodes.h>
+
+#include <stdio.h>
+#include <string.h>
+
+static const char base_policy[] =
+	"(class file (read))\n"
+	"(classorder (file))\n"
+	"(sid kernel)\n"
+	"(sidorder (kernel))\n"
+	"(sensitivity s0)\n"
+	"(sensitivityorder (s0))\n"
+	"(user u)\n"
+	"(role r)\n"
+	"(type t)\n"
+	"(type tmpfs_t)\n"
+	"(type other_t)\n"
+	"(roletype r t)\n"
+	"(roletype r tmpfs_t)\n"
+	"(roletype r other_t)\n"
+	"(userrole u r)\n"
+	"(userlevel u (s0))\n"
+	"(userrange u ((s0) (s0)))\n"
+	"(sidcontext kernel (u r t ((s0) (s0))))\n"
+	"(allow t self (file (read)))\n"
+	"(context tmpfs_context (u r tmpfs_t ((s0) (s0))))\n"
+	"(context other_context (u r other_t ((s0) (s0))))\n"
+	"(fsuse trans tmpfs tmpfs_context)\n";
+
+static int conflict_reported;
+
+static void log_handler(__attribute__((unused)) int lvl, const char *msg)
+{
+	if (strstr(msg, "Found conflicting fsuse rules"))
+		conflict_reported = 1;
+}
+
+int cil_fsuse_test_init(void)
+{
+	cil_set_log_handler(log_handler);
+	cil_set_log_level(CIL_WARN);
+	return 0;
+}
+
+/* What the suites after this one get, as before this one */
+static void stderr_log_handler(__attribute__((unused)) int lvl, const char *msg)
+{
+	fprintf(stderr, "%s", msg);
+}
+
+int cil_fsuse_test_cleanup(void)
+{
+	cil_set_log_handler(stderr_log_handler);
+	cil_set_log_level(CIL_ERR);
+	return 0;
+}
+
+/*
+ * Compile the base policy, which labels tmpfs with the trans behavior,
+ * together with a module consisting of the given rule.
+ */
+static int compile_with_rule(int multiple_decls, const char *rule)
+{
+	cil_db_t *db;
+	int rc;
+
+	conflict_reported = 0;
+
+	cil_db_init(&db);
+	cil_set_multiple_decls(db, multiple_decls);
+
+	rc = cil_add_file(db, "base.cil", base_policy, strlen(base_policy));
+	CU_ASSERT_EQUAL_FATAL(rc, SEPOL_OK);
+	rc = cil_add_file(db, "module.cil", rule, strlen(rule));
+	CU_ASSERT_EQUAL_FATAL(rc, SEPOL_OK);
+
+	rc = cil_compile(db);
+	cil_db_destroy(&db);
+
+	return rc;
+}
+
+static void test_cil_fsuse_other_filesystem(void)
+{
+	int rc;
+
+	rc = compile_with_rule(0, "(fsuse xattr ext4 other_context)");
+	CU_ASSERT_EQUAL(rc, SEPOL_OK);
+	CU_ASSERT_FALSE(conflict_reported);
+}
+
+static void test_cil_fsuse_same_behavior(void)
+{
+	int rc;
+
+	rc = compile_with_rule(0, "(fsuse trans tmpfs other_context)");
+	CU_ASSERT_EQUAL(rc, SEPOL_ERR);
+	CU_ASSERT_TRUE(conflict_reported);
+
+	rc = compile_with_rule(0, "(fsuse trans tmpfs tmpfs_context)");
+	CU_ASSERT_EQUAL(rc, SEPOL_ERR);
+	CU_ASSERT_TRUE(conflict_reported);
+}
+
+/*
+ * A filesystem has a single labeling behavior: a second rule for the same
+ * filesystem is a conflict also when its behavior differs, whether or not
+ * the context is the same.
+ */
+static void test_cil_fsuse_other_behavior(void)
+{
+	int rc;
+
+	rc = compile_with_rule(0, "(fsuse xattr tmpfs other_context)");
+	CU_ASSERT_EQUAL(rc, SEPOL_ERR);
+	CU_ASSERT_TRUE(conflict_reported);
+
+	rc = compile_with_rule(0, "(fsuse task tmpfs other_context)");
+	CU_ASSERT_EQUAL(rc, SEPOL_ERR);
+	CU_ASSERT_TRUE(conflict_reported);
+
+	rc = compile_with_rule(0, "(fsuse xattr tmpfs tmpfs_context)");
+	CU_ASSERT_EQUAL(rc, SEPOL_ERR);
+	CU_ASSERT_TRUE(conflict_reported);
+}
+
+/* With multiple-decls only identical rules may be repeated. */
+static void test_cil_fsuse_multiple_decls(void)
+{
+	int rc;
+
+	rc = compile_with_rule(1, "(fsuse trans tmpfs tmpfs_context)");
+	CU_ASSERT_EQUAL(rc, SEPOL_OK);
+	CU_ASSERT_FALSE(conflict_reported);
+
+	rc = compile_with_rule(1, "(fsuse trans tmpfs other_context)");
+	CU_ASSERT_EQUAL(rc, SEPOL_ERR);
+	CU_ASSERT_TRUE(conflict_reported);
+
+	rc = compile_with_rule(1, "(fsuse xattr tmpfs other_context)");
+	CU_ASSERT_EQUAL(rc, SEPOL_ERR);
+	CU_ASSERT_TRUE(conflict_reported);
+
+	rc = compile_with_rule(1, "(fsuse xattr tmpfs tmpfs_context)");
+	CU_ASSERT_EQUAL(rc, SEPOL_ERR);
+	CU_ASSERT_TRUE(conflict_reported);
+}
+
+int cil_fsuse_add_tests(CU_pSuite suite)
+{
+	if (NULL == CU_add_test(suite, "cil_fsuse_other_filesystem",
+				test_cil_fsuse_other_filesystem)) {
+		CU_cleanup_registry();
+		return CU_get_error();
+	}
+	if (NULL == CU_add_test(suite, "cil_fsuse_same_behavior",
+				test_cil_fsuse_same_behavior)) {
+		CU_cleanup_registry();
+		return CU_get_error();
+	}
+	if (NULL == CU_add_test(suite, "cil_fsuse_other_behavior",
+				test_cil_fsuse_other_behavior)) {
+		CU_cleanup_registry();
+		return CU_get_error();
+	}
+	if (NULL == CU_add_test(suite, "cil_fsuse_multiple_decls",
+				test_cil_fsuse_multiple_decls)) {
+		CU_cleanup_registry();
+		return CU_get_error();
+	}
+	return 0;
+}
diff --git a/libsepol/tests/test-cil-fsuse.h b/libsepol/tests/test-cil-fsuse.h
new file mode 100644
index 000000000000..0c831f46ef31
--- /dev/null
+++ b/libsepol/tests/test-cil-fsuse.h
@@ -0,0 +1,10 @@
+#ifndef TEST_CIL_FSUSE_H__
+#define TEST_CIL_FSUSE_H__
+
+#include <CUnit/Basic.h>
+
+int cil_fsuse_test_init(void);
+int cil_fsuse_test_cleanup(void);
+int cil_fsuse_add_tests(CU_pSuite suite);
+
+#endif
-- 
2.56.1

