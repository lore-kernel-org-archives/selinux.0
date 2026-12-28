Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.222.175
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798492108;
	b=Ysu0a0l59nusrGv3mqCcLsmiEvAZa0hcrRg8bllqym9Dk4jRcS1YmtTM0Ue/1F4IZQSN
	 b63h3V13YQgHRfy8AxVABMzlnrZLdFUZ2SxBoNTClRsnx0gDbkUiHiLBISpL0X4r6jJvZ
	 Hh+we5aJkAF+Dfnidx4IDuPU952EuHq3Aixrv4B4EfiyIJFROGBCtj7oVIvptvJqSoQtT
	 eV+GujaS9X2OCTHBCGaIfA9neJ1E3VNhKzd2BJ1nwUhhlsv07w3JPa9+eD9LnpgxcxP15
	 3J0MbzzWrg2bXgM9ohpUaxwCZ0yHEZ8B5Na/bsfxiTh/mdyRyzDTz2GB/RPMDIiJ8zw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798492108;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=oDlBvUieKmO2C+Dy4s/b7+aCu7QIyMXclFaHnx8xntQ=;
	b=h5vgI5jMT0k6iEocWE/mmxej/esZzszfq4rNtfUJGEWc1efUcxoOraIHztG6QJOIOa8Y
	 sxnpzoRsN44BPBmu+N5NjBqQ2VEufuhfckEzkVSq2P6bnISbxN3mZawhEGSFyw4VprJCg
	 G7kaBT7UYeojOPjvmZrO+Rp+8wqJ+6T+pFjcqQgS6hQwP23o6dQ8u2/+/Pnj5uXrXHoG+
	 +BaqrpY3kWi/x3zHzMNLFNPPeWKwj6Yge9IhN1CbwNbGBVxfG4z58q7w9KQioxgbtNbr6
	 zS5rGmHS97KuwaEGsbjKfLF7YNz/MJgb28yvbWbV7ETE5BYrZEZO/rJXjGJWVv+T5zA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=FVmAFwt6;
	arc=none smtp.remote-ip=209.85.222.175
Received: from mail-qk1-f175.google.com (mail-qk1-f175.google.com [209.85.222.175])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D7E3E606A682
	for <selinux@vger.kernel.org>; Mon, 28 Dec 2026 21:08:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D7E3E606A682
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=FVmAFwt6
Received: by mail-qk1-f175.google.com with SMTP id af79cd13be357-952e66f8555so694909385a.1
        for <selinux@vger.kernel.org>; Mon, 28 Dec 2026 13:08:27 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798492107; x=1799096907; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=oDlBvUieKmO2C+Dy4s/b7+aCu7QIyMXclFaHnx8xntQ=;
        b=FVmAFwt6/umH+Ph8zP5ppx/zexHgPOtswAhPEsZalXU58sLVGWcB6EeWPZGjcvwnqj
         FiDGvIiYonhzBLjNNpyQupTfaaPvV0f5SR6gaOXJRhyhq8FzPx98yntttU5bXQDGSv3+
         FWCdrGOg9C9uERDd8alkZo53nd9BSWCjG2FVILiG1Qqlahg0bxf4Chle6i10ydszzN1u
         BVFLK349kpVyQXdowG7qOZRBkbbWLsfKaPkGcvrsQwGC7xsAMJBWxg+OKNQJrM40PRb6
         /fSwqNIS2dov2sG8jKzeHPSVdl7ulhnLuh+bXeFHk5+aB1KDqSwxu0EkSUQFnBLwxyeb
         Ft0w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798492107; x=1799096907;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=oDlBvUieKmO2C+Dy4s/b7+aCu7QIyMXclFaHnx8xntQ=;
        b=LDHx2M/omB6XsC6DU5i1B4Ceyh9JJEbLELUTtDEkRV6PD9JCFYVWs5uOkvoi+m4Z7n
         dBNz6ud18XVOQ7lv34BiqU5MuGyMNyxuLIGcAnynAQQZb0W8T+TrdV5CQDP0Ns7BhDQV
         AtzBsOPupv9gJcGk+kuOiQhVLbXxZWnQA5BpKHVX52IbZ9SUIDL0lxfdbdGrtNq+QruQ
         sKJJTAtVYjCu+E86ASRinEvR4nr4rl/FtK0F3BKnL2OwKOHEVUawKJ/BQe8eqRgkToZO
         m4JDwpXWumKarukaZRZtR5OlbS/9aVG2kXYbVdLBKPJ4XXPOaWwSSyw/eID7qO5Ef1Yg
         L/gg==
X-Gm-Message-State: AB4q+uEv0UZQ0hkmkmY+8v5m06sH1B+d1K29BnGHBoEXwwT4WXv4nnnD
	S7XogiGuKyhxTB2sN+f9cTpJEn1ceZI2z2Fq4LdeLOtNGGFdXQ8dYnrJs1Ahytxd
X-Gm-Gg: AZFdTZey3Xa1+PQ/16Pk+auFNQdaklluXV0E3XRUMNg4mATODbVH8pzMFzdPraU6GjX
	4fq8Io09AByWGI/IaRysKhkyMUgCMDgcQjSqD1Lat1XeWicevVJzNqTqcuCvq433ERNoj/RRKyS
	zCZsy6Pkos/VBkPX64GOvx/mb7x530nvpTiPl78q/uhC2DunYygkvJfWLU2my6idsMyttbU0M6n
	YyHkkjIN49BlduH+D89DT17xLlLbEoXxZvY2RECMtWbphbQhdbur3VanIc2h7NzGUJ7L+PtOmQB
	r0GvmLOZ+2NJSW2QhFzeregHVOXPhoQkdOlMcKzlQiVcRHhyi9ZVxWqZZqEWFhlx9F4AZqpIxBV
	j3tfiItlCVNUTNy6bqPqaTkOpeaKOaUs7FMZlNUX9K/r6pKzRNc8ctV6L3TYC1e+jxR8QWmBDCu
	Ji1e0Ugn6/YV6r26+yOahhN2mNw+GdhxgWycxT5djA4rVvDECUAR2nUe/JtMFs9I/e2oYHfmo/y
	vUhAYKVslsjcNLxwTI1ZjH76vQflM32DLcaBXLAAdBcoMErLbb4PBab7QSi1Ja7e69jYdTWy4IP
	ZIitSPnIo/Pbe/hJXQ5Rt+vrzqv6E34Itk+ixM391Fn9/ZDrT/CI59W47TXMM8kZMB3PNY0F9Uj
	qM348TspO8qqUeacrSGDh20gL9QDbGxIcYxvXEiEQKRv8JDEyxphba+vSfOxiRsBgHTcwHJJlhq
	Z8kzVuyosvrcdLcpZflBPqXMIMSj+WMQq1Q/4rXqV1su8nr+T15BwtDFcq/FDx7PxvSuyZ
X-Received: by 2002:a05:620a:c53:b0:94c:8544:ef29 with SMTP id af79cd13be357-9562b83e93cmr3602712485a.14.1798492106873;
        Mon, 28 Dec 2026 13:08:26 -0800 (PST)
Received: from fedora (ec2-52-70-167-183.compute-1.amazonaws.com. [52.70.167.183])
        by smtp.gmail.com with ESMTPSA id af79cd13be357-951df9f7de6sm2206175685a.26.2026.12.28.13.08.26
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 28 Dec 2026 13:08:26 -0800 (PST)
From: Stephen Smalley <stephen.smalley.work@gmail.com>
To: selinux@vger.kernel.org
Cc: plautrba@redhat.com,
	omosnacek@gmail.com,
	jason@perfinion.com,
	jwcart2@gmail.com,
	cathy.hu@suse.com,
	Stephen Smalley <stephen.smalley.work@gmail.com>
Subject: [PATCH 128/423] libsepol/cil: write the before or after keyword of an in-statement
Date: Mon, 28 Dec 2026 16:01:19 -0500
Message-ID: <20261228210648.3758819-128-stephen.smalley.work@gmail.com>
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

The AST writer leaves out the keyword of an in-statement, so

    (in after base (allow t secret (file (write))))

is written by secil2tree as

    (in base
        (allow t secret (file (write)))
    )

which is read as "in before", is resolved ahead of block inheritance
and so gives the rule to the blocks that inherit base as well.  An
in-statement for a block that is named "after" or "before" cannot be
read back at all.

Always write the keyword.

Fixes: 68573634b4c3 ("libsepol/cil: Improve in-statement to allow use after inheritance")
Reference: ANT-2026-0XAO8AG7
Signed-off-by: Stephen Smalley <stephen.smalley.work@gmail.com>
---
 libsepol/cil/src/cil_write_ast.c       |   3 +-
 libsepol/tests/libsepol-tests.c        |   2 +
 libsepol/tests/test-cil-write-ast-in.c | 103 +++++++++++++++++++++++++
 libsepol/tests/test-cil-write-ast-in.h |  10 +++
 4 files changed, 117 insertions(+), 1 deletion(-)
 create mode 100644 libsepol/tests/test-cil-write-ast-in.c
 create mode 100644 libsepol/tests/test-cil-write-ast-in.h

diff --git a/libsepol/cil/src/cil_write_ast.c b/libsepol/cil/src/cil_write_ast.c
index 7b95a93317e2..edafe18ba1c2 100644
--- a/libsepol/cil/src/cil_write_ast.c
+++ b/libsepol/cil/src/cil_write_ast.c
@@ -616,7 +616,8 @@ void cil_write_ast_node(FILE *out, struct cil_tree_node *node)
 	}
 	case CIL_IN: {
 		struct cil_in *in = node->data;
-		fprintf(out, "(in %s",
+		fprintf(out, "(in %s %s",
+			in->is_after ? CIL_KEY_IN_AFTER : CIL_KEY_IN_BEFORE,
 			datum_or_str(DATUM(in->block), in->block_str));
 		if (!node->cl_head)
 			fprintf(out, ")");
diff --git a/libsepol/tests/libsepol-tests.c b/libsepol/tests/libsepol-tests.c
index 707cd49727e4..6617433dc753 100644
--- a/libsepol/tests/libsepol-tests.c
+++ b/libsepol/tests/libsepol-tests.c
@@ -50,6 +50,7 @@
 #include "test-cil-genfscon.h"
 #include "test-cil-write-ast.h"
 #include "test-cil-policy.h"
+#include "test-cil-write-ast-in.h"
 #include "test-cil-write-ast-classorder.h"
 
 #include <CUnit/Basic.h>
@@ -125,6 +126,7 @@ static bool do_tests(int interactive, int verbose)
 	DECLARE_SUITE(cil_genfscon);
 	DECLARE_SUITE(cil_write_ast);
 	DECLARE_SUITE(cil_policy);
+	DECLARE_SUITE(cil_write_ast_in);
 	DECLARE_SUITE(cil_write_ast_classorder);
 
 	if (verbose)
diff --git a/libsepol/tests/test-cil-write-ast-in.c b/libsepol/tests/test-cil-write-ast-in.c
new file mode 100644
index 000000000000..20b02994c1fe
--- /dev/null
+++ b/libsepol/tests/test-cil-write-ast-in.c
@@ -0,0 +1,103 @@
+#include "test-cil-write-ast-in.h"
+
+#include "helpers.h"
+
+#include <sepol/cil/cil.h>
+#include <sepol/errcodes.h>
+
+#include <stdio.h>
+#include <stdlib.h>
+#include <string.h>
+
+int cil_write_ast_in_test_init(void)
+{
+	return 0;
+}
+
+int cil_write_ast_in_test_cleanup(void)
+{
+	return 0;
+}
+
+static char *write_build_ast(const char *cil)
+{
+	cil_db_t *db = NULL;
+	char *buf = NULL;
+	size_t len = 0;
+	FILE *out;
+	int rc;
+
+	cil_db_init(&db);
+
+	rc = cil_add_file(db, "test.cil", cil, strlen(cil));
+	CU_ASSERT_FATAL(rc == SEPOL_OK);
+
+	out = open_memstream(&buf, &len);
+	CU_ASSERT_PTR_NOT_NULL_FATAL(out);
+	rc = cil_write_build_ast(out, db);
+	CU_ASSERT_FATAL(fclose(out) == 0);
+	CU_ASSERT_FATAL(rc == SEPOL_OK);
+	CU_ASSERT_PTR_NOT_NULL_FATAL(buf);
+
+	cil_db_destroy(&db);
+
+	return buf;
+}
+
+/*
+ * An in-statement written from the build AST has to carry its before/after
+ * keyword, and parsing that output again has to yield the very same statement.
+ */
+static void test_in(const char *cil, const char *expected)
+{
+	char *first, *second;
+
+	first = write_build_ast(cil);
+	CU_ASSERT_PTR_NOT_NULL(strstr(first, expected));
+
+	second = write_build_ast(first);
+	CU_ASSERT_PTR_NOT_NULL(strstr(second, expected));
+
+	free(first);
+	free(second);
+}
+
+static void test_cil_write_ast_in_after(void)
+{
+	test_in("(in after b (type t))", "(in after b\n");
+	test_in("(in after before (type t))", "(in after before\n");
+	test_in("(in after b)", "(in after b)\n");
+}
+
+static void test_cil_write_ast_in_before(void)
+{
+	test_in("(in before b (type t))", "(in before b\n");
+	test_in("(in before after (type t))", "(in before after\n");
+	test_in("(in before b)", "(in before b)\n");
+}
+
+static void test_cil_write_ast_in_default(void)
+{
+	test_in("(in b (type t))", "(in before b\n");
+	test_in("(in after (type t))", "(in before after\n");
+}
+
+int cil_write_ast_in_add_tests(CU_pSuite suite)
+{
+	if (NULL == CU_add_test(suite, "cil_write_ast_in_after",
+				test_cil_write_ast_in_after)) {
+		CU_cleanup_registry();
+		return CU_get_error();
+	}
+	if (NULL == CU_add_test(suite, "cil_write_ast_in_before",
+				test_cil_write_ast_in_before)) {
+		CU_cleanup_registry();
+		return CU_get_error();
+	}
+	if (NULL == CU_add_test(suite, "cil_write_ast_in_default",
+				test_cil_write_ast_in_default)) {
+		CU_cleanup_registry();
+		return CU_get_error();
+	}
+	return 0;
+}
diff --git a/libsepol/tests/test-cil-write-ast-in.h b/libsepol/tests/test-cil-write-ast-in.h
new file mode 100644
index 000000000000..99deaa2a2bdd
--- /dev/null
+++ b/libsepol/tests/test-cil-write-ast-in.h
@@ -0,0 +1,10 @@
+#ifndef TEST_CIL_WRITE_AST_IN_H__
+#define TEST_CIL_WRITE_AST_IN_H__
+
+#include <CUnit/Basic.h>
+
+int cil_write_ast_in_test_init(void);
+int cil_write_ast_in_test_cleanup(void);
+int cil_write_ast_in_add_tests(CU_pSuite suite);
+
+#endif
-- 
2.56.1

