Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.222.173
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798492094;
	b=b5vn0hBEUYaz9UZcHtUxEgT23SXZfH4Kn4h//GDRG4sVmfYzbPCpSXD9BGrWApd4bwF7
	 tmcXZ5HudmO3Zk+TzgADGa/PNu+Dul7V63YV3+KNG1rMP6DHfUR22R3JBG9gnsz1p+XZ7
	 BJYCkbX2vmQln5uuW7qF2B6gFRJ5FrZdfuIzKyTvp9P9J+etHXU6xWHVDyZxuLdJOcOCj
	 adXpZ2fm+twRmV0j6WTuRDfPpv4WmleAggFSb1ylSuA+kl30rNmSF+5Jd0zZwW6WkbSIf
	 l4r2AJHbqHNdTuZlbhEANEItgF15htyzuGIt3g7yzv+RyVY/lNPpnA+cH8rZgVJUDQw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798492094;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=COqcuEEcc0SZRIu6H7rqr8epFEIKizN+YqLwF0whZ30=;
	b=eLi2T4mV0ZgbsTYlId2YvA4yuiO8uVED40IZZhrj60nsuIJwub7ALz5gAQekuwwK0tGr
	 GXlyvAmI6NNjvnGIN/tm6WX+jXB6hZprKAUtjSfvQAxBJfQe0CSKQdp8o8Mg3/Y2KbZOd
	 RiO+lHduGjQH9qhjQD9XW3wON8epdDrkP6Vujyy4DsGR87zi8c3hTFSaB/vBeLKJ0kCz2
	 Y15W6JY0BHgKbGCnHjtLiiSlJLTvErAuZif+E1bSQGAtE3WId0nwZPJywl4T+RS37xSxy
	 ZD4F/KA0/GLgQ5XZaEeZp98caEsQV//gTVnScilxhyLzgaXAwYLFKlzbyjcNHD9tNVA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Xs50H7M9;
	arc=none smtp.remote-ip=209.85.222.173
Received: from mail-qk1-f173.google.com (mail-qk1-f173.google.com [209.85.222.173])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F0999606A682
	for <selinux@vger.kernel.org>; Mon, 28 Dec 2026 21:08:13 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F0999606A682
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Xs50H7M9
Received: by mail-qk1-f173.google.com with SMTP id af79cd13be357-952c36154ceso565346685a.0
        for <selinux@vger.kernel.org>; Mon, 28 Dec 2026 13:08:13 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798492093; x=1799096893; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=COqcuEEcc0SZRIu6H7rqr8epFEIKizN+YqLwF0whZ30=;
        b=Xs50H7M9fqJ+BM76azQnYB92EImNFksG+BGG8pt1QyVybR1I9cK7PYzAMMnr6sa2kt
         uyFl0LJbEy5M4m4bQ/CKVvU0n8x6kSCCz7dRUmc3s9VFdyb00+YJBA8B6tGnX+uYddS2
         UgQw9LiNPO3ZWaExq9ZNZizsTN52kQDnqrVdPrjJxdgwIKI2zznAEN8hvX+zPxI6xX1X
         lQiGc70EKXiWxVpjI5Bph6qfejuGfwmeKoVMgF2L1fPqw7OMU3ZpV+laZ05jQREwECJm
         DSfcPuxHDFX2UIi5enajXcQ6ez/5XuDheTAyhrV0fhnspIiFoVsCdBR+k7KqROjCf8ar
         34KA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798492093; x=1799096893;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=COqcuEEcc0SZRIu6H7rqr8epFEIKizN+YqLwF0whZ30=;
        b=QaIbHxgIsa+2NFMBuzpEi7cwJltfJQZ4thNyAnZogk35te4j2aynUqhDCNpYRosUkS
         NfTli3kR4aMLE3mfDFoX+TrrBX2hlYm5Vt1/d6CCDzS86QGko5a+KlQlGJxlajHxG345
         AYOHHM8l1WvqObsFilK5hkju2h0ttU8eCLj6BDiqn6eWUVwoKOeVGnGtI7cOTfXJpzDK
         mcOraW3r3FlANhv+3kQpZwKme/kn10gdDtXEZEN8X6rM/+Qkglk2ilWiasuJP5foYd9b
         wV7lZn1KuwrklvJKhAaFO9Ref8xViTNA7wSq3XUQdo9K7jgZntt5imMc9/FvvPHdpiVy
         NCow==
X-Gm-Message-State: AB4q+uFjou/5dOTfxnpFtxba+6UVRIOJT/Dwrk0wf8E0Gc3vahvnM3/2
	2ivf/5Mq+eoJxqot4XhSbhSdEOtMnGGWc87IaQHedrlHxujI7kHm/FzQggdOkLcc
X-Gm-Gg: AZFdTZeykX1GDZfjOfsaYjG+8JEAE+308YIyhTKC4Fqo7e8jwMyo5EB/mpYAYJoM88M
	76G0HTBM7qFusVf+JG47GUryRlMJsu8lfM7gfiA4XE8z0p7FYTj0zzWybqyAOjx4x0PqJcxOa2p
	wyNhBVZeXsLO3NeeR5rt0cHiOr9YVVaZcHZSthf29jeLTBcoF0YyBTcoXDp8jzSfKuQrny2oHEj
	I803iBYVIMoC0VkIFmGk4SEExluS+1yeTSy5QUwnPY5ZaX+SWSCtPW14JoMAWtUhmG8f9O7MSAC
	A6kMkT34SxuJDt+iB5An7dYjj7CXdioPAI8LzIDXglKOl4EFPGPZlO6gAFfxXD2ZT31ksLRRIqV
	p/J+wYwSESjUUMGZc+XMMpXrKm8C61zCd4Ipf11W2bWY7BnLVNxIOZQ1WwmNq9LjX5d4Z3fq5xb
	W9QfVYqZSh6rkd2Rj95w0PoksLQYQaY0x2UL1f5xJBUU6IbWssSpAVnE3SWD+y2Ko7U0q3+lxJ/
	eu6X4mV2inrsuzEyVkneCtZ8iyfeBapJ4B06EZcqdwdZJaUNkO/ppVkhkm7Wrs7DiFh80eNqzGS
	ihZqLIkufVaFoHSCEgaUEyav9mTSV3VbTuOASk4r3/Wx/98hmhhhLH7SjjA1cIJYidFG9GpOiB7
	M2AW4g60RnKmSQnkhv/e3R/sN0px1tGP78oZAxgzvSCmcPCGSz7HcGDrFeY5+qaZOyAxubjOPvp
	8La1PrHfGLywFVCwXn+TY/A1ehjjJUAJCXvCF3TTsTctbMAzqzGno4VgP1I6F1j0EXgqvd
X-Received: by 2002:a05:620a:7009:b0:94c:abda:7256 with SMTP id af79cd13be357-9562c001ee8mr3853860385a.50.1798492092932;
        Mon, 28 Dec 2026 13:08:12 -0800 (PST)
Received: from fedora (ec2-52-70-167-183.compute-1.amazonaws.com. [52.70.167.183])
        by smtp.gmail.com with ESMTPSA id af79cd13be357-951df9f7de6sm2206175685a.26.2026.12.28.13.08.12
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 28 Dec 2026 13:08:12 -0800 (PST)
From: Stephen Smalley <stephen.smalley.work@gmail.com>
To: selinux@vger.kernel.org
Cc: plautrba@redhat.com,
	omosnacek@gmail.com,
	jason@perfinion.com,
	jwcart2@gmail.com,
	cathy.hu@suse.com,
	Stephen Smalley <stephen.smalley.work@gmail.com>
Subject: [PATCH 106/423] libsepol/cil: write the unordered keyword of a resolved classorder
Date: Mon, 28 Dec 2026 16:00:57 -0500
Message-ID: <20261228210648.3758819-106-stephen.smalley.work@gmail.com>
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

secil2tree -A resolve and -A post write

    (classorder (unordered dir fd))

as

    (classorder (dir fd))

which states an order between the two classes.  For a resolved
statement the classes are written from the list that the resolution
made, and that list leaves the keyword out.

Write the keyword in front of the classes when the statement had it.

Fixes: 557cda5974a9 ("libsepol/cil: Refactor and improve handling of order rules")
Reference: ANT-2026-8NV7XU23
Signed-off-by: Stephen Smalley <stephen.smalley.work@gmail.com>
---
 libsepol/cil/src/cil_write_ast.c              |  11 +-
 libsepol/tests/libsepol-tests.c               |   2 +
 .../tests/test-cil-write-ast-classorder.c     | 119 ++++++++++++++++++
 .../tests/test-cil-write-ast-classorder.h     |  10 ++
 4 files changed, 141 insertions(+), 1 deletion(-)
 create mode 100644 libsepol/tests/test-cil-write-ast-classorder.c
 create mode 100644 libsepol/tests/test-cil-write-ast-classorder.h

diff --git a/libsepol/cil/src/cil_write_ast.c b/libsepol/cil/src/cil_write_ast.c
index ca3b0ce30da2..879fd82d25b2 100644
--- a/libsepol/cil/src/cil_write_ast.c
+++ b/libsepol/cil/src/cil_write_ast.c
@@ -808,7 +808,16 @@ void cil_write_ast_node(FILE *out, struct cil_tree_node *node)
 	case CIL_CLASSORDER: {
 		struct cil_ordered *ordered = node->data;
 		fprintf(out, "(classorder ");
-		if (ordered->datums) {
+		if (ordered->datums &&
+		    ordered->strs->head->data == CIL_KEY_UNORDERED) {
+			/* Resolution leaves the keyword out of the datums */
+			struct cil_list_item *curr;
+			fprintf(out, "(%s", CIL_KEY_UNORDERED);
+			cil_list_for_each(curr, ordered->datums) {
+				fprintf(out, " %s", datum_to_str(curr->data));
+			}
+			fprintf(out, ")");
+		} else if (ordered->datums) {
 			write_datum_list(out, ordered->datums);
 		} else {
 			write_string_list(out, ordered->strs);
diff --git a/libsepol/tests/libsepol-tests.c b/libsepol/tests/libsepol-tests.c
index b6f3c1eef58c..95a79e204276 100644
--- a/libsepol/tests/libsepol-tests.c
+++ b/libsepol/tests/libsepol-tests.c
@@ -45,6 +45,7 @@
 #include "test-mls-cats.h"
 #include "test-cil-genfscon.h"
 #include "test-cil-policy.h"
+#include "test-cil-write-ast-classorder.h"
 
 #include <CUnit/Basic.h>
 #include <CUnit/Console.h>
@@ -114,6 +115,7 @@ static bool do_tests(int interactive, int verbose)
 	DECLARE_SUITE(mls_cats);
 	DECLARE_SUITE(cil_genfscon);
 	DECLARE_SUITE(cil_policy);
+	DECLARE_SUITE(cil_write_ast_classorder);
 
 	if (verbose)
 		CU_basic_set_mode(CU_BRM_VERBOSE);
diff --git a/libsepol/tests/test-cil-write-ast-classorder.c b/libsepol/tests/test-cil-write-ast-classorder.c
new file mode 100644
index 000000000000..1a1565090f2f
--- /dev/null
+++ b/libsepol/tests/test-cil-write-ast-classorder.c
@@ -0,0 +1,119 @@
+#include "test-cil-write-ast-classorder.h"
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
+extern int mls;
+
+static const char policy[] = "(class file (read))\n"
+			     "(class process (fork))\n"
+			     "(classorder (file process))\n"
+			     "(class dir (search))\n"
+			     "(class fd (use))\n"
+			     "(classorder (unordered dir fd))\n"
+			     "(block b\n"
+			     "  (class sock (bind))\n"
+			     "  (classorder (unordered sock)))\n"
+			     "(sid kernel)\n"
+			     "(sidorder (kernel))\n"
+			     "(category c0)\n"
+			     "(categoryorder (c0))\n"
+			     "(sensitivity s0)\n"
+			     "(sensitivityorder (s0))\n"
+			     "(user u)\n"
+			     "(role r)\n"
+			     "(userrole u r)\n"
+			     "(userlevel u (s0))\n"
+			     "(userrange u ((s0) (s0)))\n"
+			     "(type kernel_t)\n"
+			     "(roletype r kernel_t)\n"
+			     "(sidcontext kernel (u r kernel_t ((s0) (s0))))\n"
+			     "(allow kernel_t self (file (read)))\n";
+
+int cil_write_ast_classorder_test_init(void)
+{
+	return 0;
+}
+
+int cil_write_ast_classorder_test_cleanup(void)
+{
+	return 0;
+}
+
+/*
+ * Whatever the phase, a classorder statement written with the unordered
+ * keyword has to come out with it, and an ordered one without it. After
+ * resolution the class declared in the block is named with its full path.
+ */
+static void test_classorder(int (*write_ast)(FILE *out, cil_db_t *db),
+			    const char *in_block)
+{
+	cil_db_t *db = NULL;
+	char *buf = NULL;
+	size_t len = 0;
+	FILE *out;
+	int rc;
+
+	cil_db_init(&db);
+	cil_set_mls(db, mls);
+
+	rc = cil_add_file(db, "policy.cil", policy, strlen(policy));
+	CU_ASSERT_FATAL(rc == SEPOL_OK);
+
+	out = open_memstream(&buf, &len);
+	CU_ASSERT_PTR_NOT_NULL_FATAL(out);
+	CU_ASSERT(write_ast(out, db) == SEPOL_OK);
+	CU_ASSERT_FATAL(fclose(out) == 0);
+	CU_ASSERT_PTR_NOT_NULL_FATAL(buf);
+
+	CU_ASSERT_PTR_NOT_NULL(strstr(buf, "(classorder (file process))\n"));
+	CU_ASSERT_PTR_NOT_NULL(
+		strstr(buf, "(classorder (unordered dir fd))\n"));
+	CU_ASSERT_PTR_NOT_NULL(strstr(buf, in_block));
+
+	free(buf);
+	cil_db_destroy(&db);
+}
+
+static void test_cil_write_build_ast_classorder(void)
+{
+	test_classorder(cil_write_build_ast, "(classorder (unordered sock))\n");
+}
+
+static void test_cil_write_resolve_ast_classorder(void)
+{
+	test_classorder(cil_write_resolve_ast,
+			"(classorder (unordered b.sock))\n");
+}
+
+static void test_cil_write_post_ast_classorder(void)
+{
+	test_classorder(cil_write_post_ast,
+			"(classorder (unordered b.sock))\n");
+}
+
+int cil_write_ast_classorder_add_tests(CU_pSuite suite)
+{
+	if (NULL == CU_add_test(suite, "cil_write_build_ast_classorder",
+				test_cil_write_build_ast_classorder)) {
+		CU_cleanup_registry();
+		return CU_get_error();
+	}
+	if (NULL == CU_add_test(suite, "cil_write_resolve_ast_classorder",
+				test_cil_write_resolve_ast_classorder)) {
+		CU_cleanup_registry();
+		return CU_get_error();
+	}
+	if (NULL == CU_add_test(suite, "cil_write_post_ast_classorder",
+				test_cil_write_post_ast_classorder)) {
+		CU_cleanup_registry();
+		return CU_get_error();
+	}
+	return 0;
+}
diff --git a/libsepol/tests/test-cil-write-ast-classorder.h b/libsepol/tests/test-cil-write-ast-classorder.h
new file mode 100644
index 000000000000..4fb7fd4b4c11
--- /dev/null
+++ b/libsepol/tests/test-cil-write-ast-classorder.h
@@ -0,0 +1,10 @@
+#ifndef TEST_CIL_WRITE_AST_CLASSORDER_H__
+#define TEST_CIL_WRITE_AST_CLASSORDER_H__
+
+#include <CUnit/Basic.h>
+
+int cil_write_ast_classorder_test_init(void);
+int cil_write_ast_classorder_test_cleanup(void);
+int cil_write_ast_classorder_add_tests(CU_pSuite suite);
+
+#endif
-- 
2.56.1

