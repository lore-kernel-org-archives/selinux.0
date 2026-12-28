Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.222.170
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798492089;
	b=xyxGvntdWkW9XK2pJtJJaiBDNRWVHqbCoGGy+6IAOOJgjpXbQEuC4Cm5fm7NsuMLtf/V
	 TpexNQc1clFC7GUM3793NHREufwjSK0htgNe1N79dwqM8JRDZRo2Pzc0buc3d9jF+8JTk
	 kzvbi2QxstdZoOFxCsMGbE+sOXBnX56yD6hHD5gDixedLi6pP6KOsHOJbb7CS2bDv42sm
	 WZCnE/RgPpLyPLqYyVc+apoDQeLxiNy5oolBuffMT9MXDsfP2C4sfpIt03h3ZYPaprggU
	 liGd62dEHrCqVVeOs5wE87PTIjkP7FqWa7ghVtrf6/x8Pvly7x9iFceHR3rYxBvi6yQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798492089;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=mpc0EZwWq6MAQNgy5HuVsGTL548Yi4DlyK9nejMOv1U=;
	b=beWq3yCGSYN8ou/9JyuTpKla2XYJnBkC+b7+3S36lyR+JGeV9DlpSDSxfPWRmaByCWG4
	 /8wKA8IotoYu+u+P31bPAI7EVnqdPMz0CphRUrGVzY+LXQD4+CIm11S8lIgnIuK8OzS3Y
	 moEkKWVfkugF/MRsF0b5rt5E5+tHFbWf+zXOPp6dqHD1bzbIZzirUSaKBQwmfU36igV4w
	 QcBsbmNf6XiaU1FDmPC79+m8m8UM8KD5uA2zJl1zaRxQXKmsF2LhVREi3cuXSwDJ84rkp
	 9t+rDwL+s+d+O67aWv9zkoVYJelq/egQJGXkqO9RUAnzHANygShS4u85uEhOA/sx5CQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=WeKIp+wa;
	arc=none smtp.remote-ip=209.85.222.170
Received: from mail-qk1-f170.google.com (mail-qk1-f170.google.com [209.85.222.170])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2CA78606A69D
	for <selinux@vger.kernel.org>; Mon, 28 Dec 2026 21:08:09 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2CA78606A69D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=WeKIp+wa
Received: by mail-qk1-f170.google.com with SMTP id af79cd13be357-94f7bb4890dso930401185a.1
        for <selinux@vger.kernel.org>; Mon, 28 Dec 2026 13:08:09 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798492088; x=1799096888; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=mpc0EZwWq6MAQNgy5HuVsGTL548Yi4DlyK9nejMOv1U=;
        b=WeKIp+waDzdQbIteVISI2EAGpR45qtYXnXFq8O8q8JNgM9WmFNn6C5mu3yt5pm2R3K
         O2x3S5ds7vZXsSYr+e8jMTpSK0vT3bnMATg2X68VXefskFszGQgyC0oqGUp70da5lELW
         JVQY3a2YPr5LD/JhD5xTinbahA9b+CpKOUWf7YQjeYQtJNFQcVyEoAon4wEHqfVAzdnz
         rpHlBBztGfL7lHAZnp7IAaWZsPgl8HRaKKDTN+3B8FvM9n+Xe7Ep7m9q+aTOTSMrVIr1
         4F9VvcW7aDcctRGEkmblJ7KSj9buyHqtCham3NQSw+hpCIJVFK4WpLpxVBZqOi5pMZnU
         KwKA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798492088; x=1799096888;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=mpc0EZwWq6MAQNgy5HuVsGTL548Yi4DlyK9nejMOv1U=;
        b=FOTgEcD8bC23J25YNOQj4VSTKUImL5jctc1s5RwDwwNtFXplqDRhSGbJS31qG+7YGM
         qgs2RVas9peuBexAlEZlmWSqY5gafW6vtC7kPssMWqlj8aeaXaX6qU/e24LIvjvogg+J
         wrZrK5LlATEkRt4CqVwmcGWnNa+J+TSXhg9dNCGdAhYJd77qVbWHCT7LO5xfCAmMsx2G
         l+2EH1xczdmnkwYrCfpeNkaBMcP1baWvzLkxnV7A5NwldH4d7ldYNUeDiSCY2N6IJN+r
         1TjL5yifzXDXtkew+6CeADbEycIC1pd5tfASeng5c6KxZHKAf3ATxLg9gg39wGahXAnJ
         zyzA==
X-Gm-Message-State: AB4q+uGXcZ82rBn6UtHKeylgrIejs1sFaX5rXcJyX6K/sgWMcqzEBAYD
	OejYk6F6r1Nmz8CO7NgvoW6f2sfi6HNkjS4MjIrVU9BBGjyQvfrcs3eK1g37NYe8
X-Gm-Gg: AZFdTZccHpBfQFd6fU+XLhACosr2PHavIuMny0g2a3jSn+iIcLrYc7n5mZrpvXZN5Wl
	mjtqV+zlHy5oWcxGnYCBY/+sz23ttjK1YL9J7MgNGteC3LdomJfjBDhGgbcp4RBJcFI5a9FRj5Y
	j08c0Ms5w+IJGbrIdeD96Hz49Wq+FQh+QdcdQEu0Io4LDv8/payBb5tw8dSw1duQtmwoFgothxg
	YqeNY/twtgw0HF0xS/MhEefvtB5yCGsDhlFFpIwi1ux+okvRHHuwk3aO8xcil5tFz674vt/cxTv
	DqGZvwRFePgUPuL7Xhi7fkFj6RWNgGkBfEYZVbdRAQSAR6PYXt9fbEJnzNwnPNBm3cgFiP7sYJd
	Q8tTOwlz4E3DD/QAxfXZ5MF8WAN2D8iYJ7d1JB/U8jqWs4dO92xkgBK2oaTUzguEGTVgk++eZqc
	VaxYkEMktrVBWxUgDsnke/Ao/pP1OyHrJ/rG2DkkrwIeSxHalD0eNZr2JHp8XWFyBETQWZLFPQj
	Shj+1U7CAIK47Ne4TVC7mzN/9utdqFJTTLxEQfO1Yed2QT+/qTX38olSuBoRV2hEJ0vXuPEStN9
	FmiOTcYMzcnGwAtat4/UAVKP/ZO97pKScTTXiCSRbRBs2xZvFf4ciyQCpRomKXHaJp3FmoCjrg3
	ZgWbk8xXSY2ZaJl1l1kkGKB+tvJ7AOA9OTp2OV9kipwsfrBwi0nzwA/zov+jLeloNLg8dvZWX1A
	EhThAfgZPLFkgorI3XQjRFJYpfDhMlFV1U8c0LK/EtCaWrd/7iTQH38/QSrnRVQRA14etrexdk0
	nCVxdCo6mIvp5dTqA==
X-Received: by 2002:a05:620a:40ce:b0:952:e017:3829 with SMTP id af79cd13be357-9562a7bdf1dmr3532946085a.25.1798492088295;
        Mon, 28 Dec 2026 13:08:08 -0800 (PST)
Received: from fedora (ec2-52-70-167-183.compute-1.amazonaws.com. [52.70.167.183])
        by smtp.gmail.com with ESMTPSA id af79cd13be357-951df9f7de6sm2206175685a.26.2026.12.28.13.08.07
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 28 Dec 2026 13:08:08 -0800 (PST)
From: Stephen Smalley <stephen.smalley.work@gmail.com>
To: selinux@vger.kernel.org
Cc: plautrba@redhat.com,
	omosnacek@gmail.com,
	jason@perfinion.com,
	jwcart2@gmail.com,
	cathy.hu@suse.com,
	Stephen Smalley <stephen.smalley.work@gmail.com>
Subject: [PATCH 098/423] libsepol/cil: do not tie a string datum to the first statement using it
Date: Mon, 28 Dec 2026 16:00:49 -0500
Message-ID: <20261228210648.3758819-98-stephen.smalley.work@gmail.com>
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

All statements with the same file name or path string share one datum,
which is freed with the db. cil_gen_declared_string() nevertheless
recorded the AST node of the first typetransition, filecon or call with
the string as the node of that datum. That node is freed when its
optional is disabled and when the in-statement or tunableif holding it
is resolved, and it is not taken out of the datum then, since that is
only done for declarations.

If the string is later the argument of a call, cil_resolve_name() reads
the flavor of the freed node, and if the macro passes the argument on
to another call, cil_resolve_call_args() walks up from the freed node.
A policy like the following makes secilc end with a segmentation fault:

    (macro log_file ((type domain) (name fname))
        (typetransition domain tmp_t file fname log_t))
    (macro init_log_file ((name fname))
        (call log_file (init_t fname)))
    (optional o
        (typetransition kernel_t tmp_t file "log" log_t)
        (call missing_macro))
    (call init_log_file ("log"))

Record the root node of the AST instead, which is there for as long as
anything looks at the datum. Nothing uses the node of a string datum
for more than the two checks above, neither of which applies to a
string.

Fixes: 9e1a8ee3e555 ("libsepol/cil: Refactor Named Type Transition Filename Creation")
Reference: ANT-2026-QMX6VJ4T
Signed-off-by: Stephen Smalley <stephen.smalley.work@gmail.com>
---
 libsepol/cil/src/cil_build_ast.c          |   7 +-
 libsepol/tests/libsepol-tests.c           |   2 +
 libsepol/tests/test-cil-declared-string.c | 197 ++++++++++++++++++++++
 libsepol/tests/test-cil-declared-string.h |  10 ++
 4 files changed, 215 insertions(+), 1 deletion(-)
 create mode 100644 libsepol/tests/test-cil-declared-string.c
 create mode 100644 libsepol/tests/test-cil-declared-string.h

diff --git a/libsepol/cil/src/cil_build_ast.c b/libsepol/cil/src/cil_build_ast.c
index 6f994d66ac26..71aa6df607e5 100644
--- a/libsepol/cil/src/cil_build_ast.c
+++ b/libsepol/cil/src/cil_build_ast.c
@@ -140,7 +140,12 @@ struct cil_symtab_datum *cil_gen_declared_string(struct cil_db *db,
 
 	datum = cil_malloc(sizeof(*datum));
 	cil_symtab_datum_init(datum);
-	cil_symtab_insert(symtab, key, datum, ast_node);
+	/*
+	 * The datum is shared by all statements with this string and is not
+	 * freed before the db is. ast_node can be freed long before that,
+	 * e.g. when its optional is disabled, the root node cannot.
+	 */
+	cil_symtab_insert(symtab, key, datum, db->ast->root);
 	cil_list_append(db->declared_strings, CIL_DATUM, datum);
 	return datum;
 }
diff --git a/libsepol/tests/libsepol-tests.c b/libsepol/tests/libsepol-tests.c
index 40699683e307..8eb4b498cdf5 100644
--- a/libsepol/tests/libsepol-tests.c
+++ b/libsepol/tests/libsepol-tests.c
@@ -34,6 +34,7 @@
 #include "test-ocontext.h"
 #include "test-iface.h"
 #include "test-cil-blockabstract.h"
+#include "test-cil-declared-string.h"
 #include "test-cil.h"
 #include "test-cil-ast-size.h"
 #include "test-cil-resolve-name.h"
@@ -99,6 +100,7 @@ static bool do_tests(int interactive, int verbose)
 	DECLARE_SUITE(ocontext);
 	DECLARE_SUITE(iface);
 	DECLARE_SUITE(cil_blockabstract);
+	DECLARE_SUITE(cil_declared_string);
 	DECLARE_SUITE(cil);
 	DECLARE_SUITE(cil_ast_size);
 	DECLARE_SUITE(cil_resolve_name);
diff --git a/libsepol/tests/test-cil-declared-string.c b/libsepol/tests/test-cil-declared-string.c
new file mode 100644
index 000000000000..5f58c7291875
--- /dev/null
+++ b/libsepol/tests/test-cil-declared-string.c
@@ -0,0 +1,197 @@
+#include "test-cil-declared-string.h"
+
+#include "helpers.h"
+
+#include <sepol/cil/cil.h>
+#include <sepol/policydb.h>
+#include <sepol/policydb/ebitmap.h>
+#include <sepol/policydb/hashtab.h>
+
+#include <string.h>
+
+extern int mls;
+
+/* The last statement hands the name down through two macros. */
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
+			   "(type kernel_t)\n"
+			   "(roletype r kernel_t)\n"
+			   "(sidcontext kernel (u r kernel_t ((s0) (s0))))\n"
+			   "(type init_t)\n"
+			   "(roletype r init_t)\n"
+			   "(type tmp_t)\n"
+			   "(roletype r tmp_t)\n"
+			   "(type log_t)\n"
+			   "(roletype r log_t)\n"
+			   "(allow kernel_t tmp_t (file (read)))\n"
+			   "(macro log_file ((type domain) (name fname))\n"
+			   "  (typetransition domain tmp_t file fname log_t))\n"
+			   "(macro init_log_file ((name fname))\n"
+			   "  (call log_file (init_t fname)))\n"
+			   "(call init_log_file (\"log\"))\n";
+
+/* The first statement with the name is in an optional that is disabled. */
+static const char optional_typetransition[] =
+	"(optional o\n"
+	"  (typetransition kernel_t tmp_t file \"log\" log_t)\n"
+	"  (call missing_macro))\n";
+
+static const char optional_filecon[] = "(optional o\n"
+				       "  (filecon \"log\" any ())\n"
+				       "  (call missing_macro))\n";
+
+static const char optional_call[] = "(optional o\n"
+				    "  (call log_file (kernel_t \"log\"))\n"
+				    "  (call missing_macro))\n";
+
+/* The first statement with the name is moved by an in-statement. */
+static const char in[] =
+	"(block b)\n"
+	"(in b\n"
+	"  (typetransition kernel_t tmp_t file \"log\" log_t))\n";
+
+/* The first statement with the name is in a tunableif. */
+static const char tunableif[] =
+	"(tunable t false)\n"
+	"(tunableif t\n"
+	"  (true\n"
+	"    (typetransition kernel_t tmp_t file \"log\" log_t)))\n";
+
+int cil_declared_string_test_init(void)
+{
+	return 0;
+}
+
+int cil_declared_string_test_cleanup(void)
+{
+	return 0;
+}
+
+/* Return whether source gets log_t for a file named log in tmp_t. */
+static int has_log_transition(policydb_t *p, const char *source)
+{
+	const type_datum_t *stype, *ttype, *otype;
+	const class_datum_t *tclass;
+	const filename_trans_datum_t *datum;
+	filename_trans_key_t key;
+	char name[] = "log";
+
+	stype = hashtab_search(p->p_types.table, source);
+	CU_ASSERT_PTR_NOT_NULL_FATAL(stype);
+	ttype = hashtab_search(p->p_types.table, "tmp_t");
+	CU_ASSERT_PTR_NOT_NULL_FATAL(ttype);
+	otype = hashtab_search(p->p_types.table, "log_t");
+	CU_ASSERT_PTR_NOT_NULL_FATAL(otype);
+	tclass = hashtab_search(p->p_classes.table, "file");
+	CU_ASSERT_PTR_NOT_NULL_FATAL(tclass);
+
+	key.ttype = ttype->s.value;
+	key.tclass = tclass->s.value;
+	key.name = name;
+	for (datum = hashtab_search(p->filename_trans, (hashtab_key_t)&key);
+	     datum; datum = datum->next) {
+		if (datum->otype == otype->s.value &&
+		    ebitmap_get_bit(&datum->stypes, stype->s.value - 1))
+			return 1;
+	}
+
+	return 0;
+}
+
+/*
+ * All statements with the same name share one datum, which outlives the
+ * statement that had the name first. The statements here take that
+ * statement away before the name is passed on as the argument of a call.
+ */
+static void test_first_use(const char *name, const char *cil, int kernel)
+{
+	cil_db_t *db = NULL;
+	sepol_policydb_t *sepol_db = NULL;
+	int rc;
+
+	cil_db_init(&db);
+	cil_set_mls(db, mls);
+
+	/* the statement with the first use is read before the others */
+	rc = cil_add_file(db, name, cil, strlen(cil));
+	CU_ASSERT_FATAL(rc == SEPOL_OK);
+	rc = cil_add_file(db, "base.cil", base, strlen(base));
+	CU_ASSERT_FATAL(rc == SEPOL_OK);
+	rc = cil_compile(db);
+	CU_ASSERT_FATAL(rc == SEPOL_OK);
+	rc = cil_build_policydb(db, &sepol_db);
+	CU_ASSERT_FATAL(rc == SEPOL_OK);
+
+	CU_ASSERT_EQUAL(has_log_transition(&sepol_db->p, "init_t"), 1);
+	CU_ASSERT_EQUAL(has_log_transition(&sepol_db->p, "kernel_t"), kernel);
+
+	sepol_policydb_free(sepol_db);
+	cil_db_destroy(&db);
+}
+
+static void test_cil_declared_string_optional_typetransition(void)
+{
+	test_first_use("optional.cil", optional_typetransition, 0);
+}
+
+static void test_cil_declared_string_optional_filecon(void)
+{
+	test_first_use("optional.cil", optional_filecon, 0);
+}
+
+static void test_cil_declared_string_optional_call(void)
+{
+	test_first_use("optional.cil", optional_call, 0);
+}
+
+static void test_cil_declared_string_in(void)
+{
+	test_first_use("in.cil", in, 1);
+}
+
+static void test_cil_declared_string_tunableif(void)
+{
+	test_first_use("tunableif.cil", tunableif, 0);
+}
+
+int cil_declared_string_add_tests(CU_pSuite suite)
+{
+	if (NULL ==
+	    CU_add_test(suite, "cil_declared_string_optional_typetransition",
+			test_cil_declared_string_optional_typetransition)) {
+		CU_cleanup_registry();
+		return CU_get_error();
+	}
+	if (NULL == CU_add_test(suite, "cil_declared_string_optional_filecon",
+				test_cil_declared_string_optional_filecon)) {
+		CU_cleanup_registry();
+		return CU_get_error();
+	}
+	if (NULL == CU_add_test(suite, "cil_declared_string_optional_call",
+				test_cil_declared_string_optional_call)) {
+		CU_cleanup_registry();
+		return CU_get_error();
+	}
+	if (NULL == CU_add_test(suite, "cil_declared_string_in",
+				test_cil_declared_string_in)) {
+		CU_cleanup_registry();
+		return CU_get_error();
+	}
+	if (NULL == CU_add_test(suite, "cil_declared_string_tunableif",
+				test_cil_declared_string_tunableif)) {
+		CU_cleanup_registry();
+		return CU_get_error();
+	}
+	return 0;
+}
diff --git a/libsepol/tests/test-cil-declared-string.h b/libsepol/tests/test-cil-declared-string.h
new file mode 100644
index 000000000000..4be9a884b2cd
--- /dev/null
+++ b/libsepol/tests/test-cil-declared-string.h
@@ -0,0 +1,10 @@
+#ifndef TEST_CIL_DECLARED_STRING_H__
+#define TEST_CIL_DECLARED_STRING_H__
+
+#include <CUnit/Basic.h>
+
+int cil_declared_string_test_init(void);
+int cil_declared_string_test_cleanup(void);
+int cil_declared_string_add_tests(CU_pSuite suite);
+
+#endif
-- 
2.56.1

