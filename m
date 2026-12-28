Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.160.182
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798492126;
	b=1uduPJuhtabz5fGuIMR+Ou6y3CMV00VdzZZrkR+8BwWwR4x+YuhluMVkBw/k3q1WkXbQ
	 M7rXHLahXaOXhMBJE1V839LTcAURm2enQdEERWmbQ06H3PyDc5KcL7lfQwyOClxxgCWIT
	 HKqNnDTKbfZUIQXC6R4z63QLrEXaNjL8IDfgpgEMdLF5oLRAJ38VbKejA6I11K5yJzujn
	 4gK81D2Xpn0CHoW6Q1fT/j9Hwige7SGgiBuchpB5JH4byUywr3PpXB1dkc/g9/zydOQZV
	 GFcV+7b4uXyDF862lb0PyUbi3NL1c+k32zsSTAZyCWGRxaSVO7NHOKYJRynFLV1wBGA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798492126;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=OTdWzpUEyPGGkzrGsFFXSkEajlbN4RRJYlYgKpEUa2Y=;
	b=OB/PiMv02rrzHb+uD9n2wnG3JC+TTXdx2u7XSmBfd5xIXidj8QLXYrpLd6g+k+FdiDxM
	 GPRjr1hgm89eRvo39c2u8LcS2D1IMMgTcoRydNR6csgrBF43so8jDttDdLWekPQUVkUN9
	 aBguetTz6sb86n/QDQnB0WMGOM8NAt8hq3lc0GV3TBrn3DwJNFpjDa0FvBLa2btM5+ds5
	 uSotsGLekraiqqYPYjkFPzne+HLkiZvkiLb4IL1xsCablDQpkDnym49dM91UCexsE1G0q
	 htdi8oAFV5wAqV0Z7XkDUdpZ37oGRVTiL3Qf7KWve919wP7/rhSkdBF4sTaG9qFZ7xA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=OSzB9xlH;
	arc=none smtp.remote-ip=209.85.160.182
Received: from mail-qt1-f182.google.com (mail-qt1-f182.google.com [209.85.160.182])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E9DF1606A68D
	for <selinux@vger.kernel.org>; Mon, 28 Dec 2026 21:08:45 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E9DF1606A68D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=OSzB9xlH
Received: by mail-qt1-f182.google.com with SMTP id d75a77b69052e-5623b93f4bdso14070041cf.1
        for <selinux@vger.kernel.org>; Mon, 28 Dec 2026 13:08:45 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798492125; x=1799096925; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=OTdWzpUEyPGGkzrGsFFXSkEajlbN4RRJYlYgKpEUa2Y=;
        b=OSzB9xlHZTiBy5InPnFLNf4hKNqgSIwxpKRWXPS/ssZ69bSCjjp+OaDUK9l+isdfxM
         Y9ekpMUJ+y46ldB3/ChAlOLgm6fmAmEgW2zYNUTIhlnLMG6JU2vEgKCvOLjEpKqpQOfa
         iZECjG4mS/+z/+iy4vZKTS+YxEuGrX9An3Om1SwGlzFxulANMHvCEkk1BWKiUnFLJfJ/
         dRvHdKnxKOXKiJ4RFeE3KJWL01a24cEFigIxnhjukaDn1sNdEKbHJy/4qloMqyvj4T3C
         eZlw9KKUZKHVVK4PsXAlu/y2Td660Q7w2GlaMU9dWtLxObRdz+EDLf7EaM3VUz5hKeec
         Xo+w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798492125; x=1799096925;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=OTdWzpUEyPGGkzrGsFFXSkEajlbN4RRJYlYgKpEUa2Y=;
        b=CEzLI6tLX5t5J7BPJdJeMzMZ5gnuEORvJ3PIZ11br/351ZYwXwvsFaWe5Tvs69X0UW
         Kt/P/q46uc4fUpvo3MShD3QDE80RLFBB4s9Yox57MlFEl1JIVyvMIHcibS1GESmC/nMe
         jJcscj+439zaovXTgM033AhU7uvUU1B8nkGDgpFEFUO1ztmqs/9fA7SaIFQDZdR/Ey/V
         4cHjzzdbMtrZjrYOlFfCeELqr76hlMZy/lIrhnC5/WE0Db5z1Infli1GVdd4ShR0AV/n
         1jUWByXfqciv4Gcw+AE5/Gc3gNImEsVa0AHc9duyk0j8WaMq7WRGd3efOv6DV0cqZPe8
         vMPw==
X-Gm-Message-State: AB4q+uGq02wQP+O7cpJ91fw1SGanxC2d0xJys6lfZdQaTSdMBL5i9StQ
	nGT+B3n+GvEVUEfvjMKTkRrTsGFRCYFyUaEp4QuYoycuiGL95Hr3SzqRJA/FklTm
X-Gm-Gg: AZFdTZdpJ8HeCxaJdIXO5ugWDrkN671al6BOOi4mNPWu78XyJs4QANdzH/mCc4A7hO5
	s+gSsY3lD/mmQzhCKOjUtZeGHUl16NE+PlTuu5weAugaVcErOwNTSy3xk+k2BkYkRT3Yev/Lm40
	B0e1JYpp0dcGqf6QAFaptHzRVgL5XbfD1yfW22/7cbJn2W+oE5pKbPjjaa0ryCS+UrZKILUHeYP
	Ln0/ew/RZl6oi8O2aSGWKp2Fmk30mMtjS3qMvzRe7ThYXI3OQfYzxzX5ETngnTHlqUuYV18vVWr
	Fo2CB+8i7ktnV0kiYUdESAwp3smps4xhcGmBktwQMkwpO8u168nAZn7WD4XcrANFUra5sU78HlE
	o8/GBUouLgAv7PLJkxWkCZ78mpKoQ/mBiNJeEJZac9lg77mkr2M6x+5iu1XuHmKNep0v80Ac24p
	tdr+MCp1k9wkNjKwuicWxCL1KZADybzh3rTHoOuItX5Yn69EvEVccnxuJsDN3LhfNBEIeFWu4fP
	WXGfc0oGAiDecnu9HxVxMHT0UREe8USGWxfSzUA9eRBE40+CJfHkFob01xsDKyzMsWNLzR6XOsD
	CBuIQkQv+NYRzwbTZlc0z09Ta28bPkmH2J5u6MkCfdpZ7gO89eqw4K2ikBtBlYqEbv4tP5UeSA4
	WbPEkGGVQHuDxb41ZdqU9Zc45x180M7lYdd/XbBE+vuN2Chf3kUgxw9EVboR+QLM1PfbICCaPxB
	02VR+HhfAgIEOvvjm7lKjHMGpFijYHJP3qIF/tFat+DgQa4cLOjvvMmRvWVVSZzhCpzBn88GfKQ
	KKaquOJGRMl5N1hdg==
X-Received: by 2002:a05:620a:f11:b0:94a:68ac:6232 with SMTP id af79cd13be357-9559e423cd1mr3750699585a.1.1798492124935;
        Mon, 28 Dec 2026 13:08:44 -0800 (PST)
Received: from fedora (ec2-52-70-167-183.compute-1.amazonaws.com. [52.70.167.183])
        by smtp.gmail.com with ESMTPSA id af79cd13be357-951df9f7de6sm2206175685a.26.2026.12.28.13.08.44
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 28 Dec 2026 13:08:44 -0800 (PST)
From: Stephen Smalley <stephen.smalley.work@gmail.com>
To: selinux@vger.kernel.org
Cc: plautrba@redhat.com,
	omosnacek@gmail.com,
	jason@perfinion.com,
	jwcart2@gmail.com,
	cathy.hu@suse.com,
	Stephen Smalley <stephen.smalley.work@gmail.com>
Subject: [PATCH 159/423] libsepol/cil: refuse a filecon for any file type beside one for a type
Date: Mon, 28 Dec 2026 16:01:50 -0500
Message-ID: <20261228210648.3758819-159-stephen.smalley.work@gmail.com>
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

secilc compiles

    (filecon "/etc/app" any (u object_r tmp_t ((s0) (s0))))
    (filecon "/etc/app" file (u object_r conf_t ((s0) (s0))))

and writes both lines to the file contexts.  libselinux takes a
specification without a file type and one with a file type for the
same path for duplicates, so "setfiles -c" refuses the file

    Multiple different specifications for regular-file /etc/app

and with it libsemanage refuses the transaction, without a word about
the statements that the lines come from.

The check for conflicting filecon statements only compares statements
that the sort order calls equal, and the file type is a part of that
order.  After that check, look for a statement for any file type with
the path of each statement for one file type, and report the two in
the way the other conflicts are reported.  The templates for home
directories are left alone: libsemanage moves them out of the file
contexts, and what it makes from them is not checked for duplicates.

Fixes: 4ba19b541d06 ("libsepol/cil: Improve processing of context rules")
Reference: ANT-2026-8F21L0EJ
Signed-off-by: Stephen Smalley <stephen.smalley.work@gmail.com>
---
 libsepol/cil/src/cil_post.c           |  61 +++++++++++
 libsepol/tests/libsepol-tests.c       |   2 +
 libsepol/tests/test-cil-filecon-any.c | 152 ++++++++++++++++++++++++++
 libsepol/tests/test-cil-filecon-any.h |  10 ++
 4 files changed, 225 insertions(+)
 create mode 100644 libsepol/tests/test-cil-filecon-any.c
 create mode 100644 libsepol/tests/test-cil-filecon-any.h

diff --git a/libsepol/cil/src/cil_post.c b/libsepol/cil/src/cil_post.c
index fdcf3c864bbd..3ce812725ea0 100644
--- a/libsepol/cil/src/cil_post.c
+++ b/libsepol/cil/src/cil_post.c
@@ -2751,6 +2751,61 @@ static int __cil_post_process_genfscon_rules(struct cil_db *db)
 	return rc;
 }
 
+/*
+ * A filecon rule with the file type "any" covers the files of each rule that
+ * names one file type for the same path; libselinux takes the two for duplicate
+ * specifications whether or not their contexts are equal. Needs sorted rules.
+ */
+static int __cil_post_check_filecon_types(struct cil_db *db)
+{
+	struct cil_sort *sort = db->filecon;
+	struct cil_list_item li;
+	uint32_t i;
+	int rc = SEPOL_OK;
+
+	li.flavor = CIL_FILECON;
+
+	for (i = 0; i < sort->count; i++) {
+		struct cil_filecon *filecon = sort->array[i];
+		struct cil_filecon any = *filecon, *key = &any;
+		const char *path = filecon->path ? DATUM(filecon->path)->fqn :
+						   filecon->path_str;
+		void **found;
+
+		if (filecon->type == CIL_FILECON_ANY)
+			continue;
+
+		/*
+		 * libsemanage moves the templates for home directories out of
+		 * file_contexts, and what is made from them is not checked
+		 * for duplicates (see semanage_split_fc()).
+		 */
+		if (!strncmp(path, "HOME_DIR", 8) ||
+		    !strncmp(path, "HOME_ROOT", 9) || strstr(path, "USER"))
+			continue;
+
+		any.type = CIL_FILECON_ANY;
+		found = bsearch(&key, sort->array, sort->count,
+				sizeof(*sort->array), cil_post_filecon_compare);
+		if (!found)
+			continue;
+
+		rc = SEPOL_ERR;
+		if (cil_get_log_level() >= CIL_WARN) {
+			cil_log(CIL_WARN, "Found conflicting %s rules\n",
+				CIL_KEY_FILECON);
+			li.data = *found;
+			cil_tree_walk(db->ast->root, __cil_post_report_conflict,
+				      NULL, NULL, &li);
+			li.data = filecon;
+			cil_tree_walk(db->ast->root, __cil_post_report_conflict,
+				      NULL, NULL, &li);
+		}
+	}
+
+	return rc;
+}
+
 static int cil_post_db(struct cil_db *db)
 {
 	int rc = SEPOL_ERR;
@@ -2890,6 +2945,12 @@ static int cil_post_db(struct cil_db *db)
 		goto exit;
 	}
 
+	rc = __cil_post_check_filecon_types(db);
+	if (rc != SEPOL_OK) {
+		cil_log(CIL_ERR, "Problems processing filecon rules\n");
+		goto exit;
+	}
+
 	rc = __cil_post_process_context_rules(db->pirqcon,
 					      cil_post_pirqcon_compare,
 					      cil_post_pirqcon_context_compare,
diff --git a/libsepol/tests/libsepol-tests.c b/libsepol/tests/libsepol-tests.c
index 1c521d6a5305..5527842b8c72 100644
--- a/libsepol/tests/libsepol-tests.c
+++ b/libsepol/tests/libsepol-tests.c
@@ -56,6 +56,7 @@
 #include "test-cil-write-ast-emptied.h"
 #include "test-cil-in-macro.h"
 #include "test-cil-validatetrans.h"
+#include "test-cil-filecon-any.h"
 #include "test-cil-write-ast-classorder.h"
 #include "test-cil-write-ast-blockinherit.h"
 #include "test-cil-write-ast-defaultrange.h"
@@ -140,6 +141,7 @@ static bool do_tests(int interactive, int verbose)
 	DECLARE_SUITE(cil_write_ast_emptied);
 	DECLARE_SUITE(cil_in_macro);
 	DECLARE_SUITE(cil_validatetrans);
+	DECLARE_SUITE(cil_filecon_any);
 	DECLARE_SUITE(cil_write_ast_classorder);
 	DECLARE_SUITE(cil_write_ast_blockinherit);
 	DECLARE_SUITE(cil_write_ast_defaultrange);
diff --git a/libsepol/tests/test-cil-filecon-any.c b/libsepol/tests/test-cil-filecon-any.c
new file mode 100644
index 000000000000..77f712d0aa5f
--- /dev/null
+++ b/libsepol/tests/test-cil-filecon-any.c
@@ -0,0 +1,152 @@
+#include "test-cil-filecon-any.h"
+
+#include "helpers.h"
+
+#include <sepol/cil/cil.h>
+#include <sepol/errcodes.h>
+
+#include <string.h>
+
+#define ARRAY_SIZE(a) (sizeof(a) / sizeof(*a))
+
+extern int mls;
+
+static const char base[] = "(class file (read))\n"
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
+			   "(type a_t)\n"
+			   "(roletype r a_t)\n"
+			   "(type b_t)\n"
+			   "(roletype r b_t)\n"
+			   "(context a (u r a_t ((s0) (s0))))\n"
+			   "(context b (u r b_t ((s0) (s0))))\n"
+			   "(sidcontext kernel a)\n"
+			   "(allow a_t b_t (file (read)))\n";
+
+static const char *const conflicting[] = {
+	"(filecon \"/etc/app\" any a)\n"
+	"(filecon \"/etc/app\" file b)\n",
+
+	"(filecon \"/etc/app\" symlink b)\n"
+	"(filecon \"/etc/app\" any a)\n",
+
+	"(filecon \"/etc/app(/.*)?\" any a)\n"
+	"(filecon \"/etc/app(/.*)?\" dir b)\n",
+
+	/* both rules give the same context */
+	"(filecon \"/etc/app\" any a)\n"
+	"(filecon \"/etc/app\" file a)\n",
+
+	/* the any rule has an empty context */
+	"(filecon \"/etc/app\" any ())\n"
+	"(filecon \"/etc/app\" file a)\n",
+
+	/* the two rules are not neighbours once sorted */
+	"(filecon \"/etc/aaa\" any a)\n"
+	"(filecon \"/etc/bbb\" any a)\n"
+	"(filecon \"/etc/ccc\" file a)\n"
+	"(filecon \"/etc/aaa\" dir b)\n",
+
+	/* the path comes in as a macro argument */
+	"(macro label ((string path))\n"
+	"  (filecon path file b))\n"
+	"(call label (\"/etc/app\"))\n"
+	"(filecon \"/etc/app\" any a)\n",
+
+	/* ROLE alone does not make a path a template */
+	"(filecon \"/tmp/app-ROLE\" any a)\n"
+	"(filecon \"/tmp/app-ROLE\" file b)\n",
+};
+
+static const char *const allowed[] = {
+	"(filecon \"/etc/app\" file a)\n"
+	"(filecon \"/etc/app\" dir b)\n",
+
+	"(filecon \"/etc/aaa\" any a)\n"
+	"(filecon \"/etc/bbb\" file b)\n",
+
+	/* libsemanage keeps templates out of file_contexts */
+	"(filecon \"HOME_DIR/app\" any a)\n"
+	"(filecon \"HOME_DIR/app\" file b)\n",
+
+	"(filecon \"HOME_ROOT/app\" any a)\n"
+	"(filecon \"HOME_ROOT/app\" file b)\n",
+
+	"(filecon \"/run/user/%{USERID}/app\" any a)\n"
+	"(filecon \"/run/user/%{USERID}/app\" file b)\n",
+};
+
+int cil_filecon_any_test_init(void)
+{
+	return 0;
+}
+
+int cil_filecon_any_test_cleanup(void)
+{
+	return 0;
+}
+
+static int compile(const char *cil, int multiple_decls)
+{
+	cil_db_t *db = NULL;
+	int rc;
+
+	cil_db_init(&db);
+	cil_set_mls(db, mls);
+	cil_set_multiple_decls(db, multiple_decls);
+
+	rc = cil_add_file(db, "base.cil", base, strlen(base));
+	CU_ASSERT_FATAL(rc == SEPOL_OK);
+	rc = cil_add_file(db, "filecon.cil", cil, strlen(cil));
+	CU_ASSERT_FATAL(rc == SEPOL_OK);
+	rc = cil_compile(db);
+
+	cil_db_destroy(&db);
+
+	return rc;
+}
+
+static void test_cil_filecon_any_conflicting(void)
+{
+	size_t i;
+
+	for (i = 0; i < ARRAY_SIZE(conflicting); i++) {
+		CU_ASSERT_EQUAL(compile(conflicting[i], 0), SEPOL_ERR);
+		CU_ASSERT_EQUAL(compile(conflicting[i], 1), SEPOL_ERR);
+	}
+}
+
+static void test_cil_filecon_any_allowed(void)
+{
+	size_t i;
+
+	for (i = 0; i < ARRAY_SIZE(allowed); i++) {
+		CU_ASSERT_EQUAL(compile(allowed[i], 0), SEPOL_OK);
+		CU_ASSERT_EQUAL(compile(allowed[i], 1), SEPOL_OK);
+	}
+}
+
+int cil_filecon_any_add_tests(CU_pSuite suite)
+{
+	if (NULL == CU_add_test(suite, "cil_filecon_any_conflicting",
+				test_cil_filecon_any_conflicting)) {
+		CU_cleanup_registry();
+		return CU_get_error();
+	}
+	if (NULL == CU_add_test(suite, "cil_filecon_any_allowed",
+				test_cil_filecon_any_allowed)) {
+		CU_cleanup_registry();
+		return CU_get_error();
+	}
+	return 0;
+}
diff --git a/libsepol/tests/test-cil-filecon-any.h b/libsepol/tests/test-cil-filecon-any.h
new file mode 100644
index 000000000000..5a30e0acf4dc
--- /dev/null
+++ b/libsepol/tests/test-cil-filecon-any.h
@@ -0,0 +1,10 @@
+#ifndef TEST_CIL_FILECON_ANY_H__
+#define TEST_CIL_FILECON_ANY_H__
+
+#include <CUnit/Basic.h>
+
+int cil_filecon_any_test_init(void);
+int cil_filecon_any_test_cleanup(void);
+int cil_filecon_any_add_tests(CU_pSuite suite);
+
+#endif
-- 
2.56.1

