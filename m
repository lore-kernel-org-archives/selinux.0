Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.222.175
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798492167;
	b=230lVEaccTEzm+Eao9EX4XuxVnfALs1mlt6CHoS6HXYViRjeI5vQBQfdMWvMkMM6DWdn
	 oG5gAdCm88ePXEaSkJ2FAtQ2KSWlJevkmP8kNTddPV4wUPboU6NuWrOM15fPeL4XdV2vV
	 +ySI6JSR8J4IHVH0DAuRqyuwHBTa0wGA86wVJxYtPuD7wxMl0+Zcsw6HVzfsKuA9wNzwx
	 1zQ9VQxccpww2cfFpAd85EIHS/5EXMunkdg6kw+8jbUEKylo0SPMyxWkh/g6QpERT0CkM
	 pdFFEo2a6/cEjeJ7OoImlRsasCNCFB+rDI5woXSLbxv1obDzJ+lGKQRZWz8gWzJgtHQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798492167;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=BzLcXYV8U129SS6DPjuYRtr+LHyhPnG5jpp7skE8Fh0=;
	b=JLUQIfkrMZuJL9U6lLzp23mLx3FzqJbKjgSfdRPhZleaMA4yjKWO9/9ktkH/hIsWJkK4
	 zaJcsIoYQWrpPnFFgIdGASUnmfjX1ygDINjKG7dE9HHAbFvj0QpphoS22mKciyG/7QpKh
	 Wu9472jHcffhFJ2ipOXrExRIYDE7tr567aVvek8hqVuX+MeA1lsh/k6lNKwlpJlQjGB77
	 ZEkiKEaQE84bQMg//Iyphcv5R6m8LLwYU6a0ddBdt6mVHrwlnjWG4OL2ewfeYN//F5ktE
	 8FbpVXgmIS7UWpPCpAg8Mkz6/XXYu81cx5RPH6WUJ3clihWNcsYgaQeYhYww/nerlfg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=YpMlgYVY;
	arc=none smtp.remote-ip=209.85.222.175
Received: from mail-qk1-f175.google.com (mail-qk1-f175.google.com [209.85.222.175])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6BC78606A695
	for <selinux@vger.kernel.org>; Mon, 28 Dec 2026 21:09:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6BC78606A695
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=YpMlgYVY
Received: by mail-qk1-f175.google.com with SMTP id af79cd13be357-952e8420bdbso584660385a.2
        for <selinux@vger.kernel.org>; Mon, 28 Dec 2026 13:09:27 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798492166; x=1799096966; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=BzLcXYV8U129SS6DPjuYRtr+LHyhPnG5jpp7skE8Fh0=;
        b=YpMlgYVYuBsoCGSEcmvtPaZV0FJ4bfPvltlcEJ5Rmp5UrS26ZwrULTUG+Mcc4KjX54
         0/VsSUwza6L/2Ujt0/mOjcA3QfpVEE0tLvag1D/U5sp89r2FPyVsAymPwrD+h9VRNKK4
         57g/8J7TRn2/oxJQ69ym/4+HBQM7YK7RWqPJ3vtyfdZ5amddWOemlZbZq0R92DuKvxU2
         4KNLysbcHNCj3aNQtfOJLOSz0QP7C0YKqfW2LONo00gRTwXsHvg2A9qbK3F1UIJbAxuH
         jgdZ/tW+JZl3aEdKFixJ8qNsH00NV13nTylhF21QtSZGzfD25Xap1RVdb7AAYVr9Pami
         +Xbg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798492166; x=1799096966;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=BzLcXYV8U129SS6DPjuYRtr+LHyhPnG5jpp7skE8Fh0=;
        b=nsOuAq6pfEZbmI4SMiul+a70JufmYw1SSO51IxpmNBL+ZPVdqpKrsCLm9bAFV88bc2
         qihEDDPaGqKfaThV3XA6SypW0DMJpgINdL6GJgCU4UGu892KV6Lex+zv+C9AfQOd+bOH
         RWmt6TtU3GQL0EGOjcrWaunTDXHXK1Nf/BGmHYiD0DdmHkG5Yz/UWEsxjnA/ouKlgMTe
         l3UOEg7K1hKEaSnF0f9RR+V/KP1N5doayQJjsBW9V4Zp7Z47dETd6V5p3T54j7N6YkHT
         nG2OfBsvyOZJOjUf5OaUUodaGx+1R8giQ9ODSycu0Bt9XaQz9KvPjNEk6l3UPQAYguQR
         Qc9Q==
X-Gm-Message-State: AB4q+uGI2BWrMZvoWADIfvQtcNa1h4tJLbvyG3AfBJuKEIY6dgNHjKBM
	e+Rph9XkPT17G7c2wqzjsVMGEWTQdaYAb6A0U8UJsLLGEljz8ChhqPH44EhuDCbF
X-Gm-Gg: AZFdTZe4iPE1Q4yLh1Zjgj8XOJ7xbBeS7whV6VHp0jMBvfQrgVMF4wPtJX4Vadj0nq0
	5XrTk4wv4460xd/oEETVC0CmguREtHgJr+bKGB9XKNUd1hNo4smldzXwLYpzLuHDKNyDcY9TN9C
	eWMQBwgqIKXCMi+3CUiWDyPKAQg07PhMmDn8qXDU7zvZq5RUvpOPQVK1BLulDNf1bTgMHKFWLRh
	7NYLMoMtAnWlUGQnX7b2+vS3Q0WQHJh8JrIK46maqr/T8AUHkx1u9P2a2IqzmaG37NFtBhnZS8O
	SctWibD9URCKY3hXcp+8yV8vj2nmmLr67JVeE4bTlB5M5pTc/Uo6Oa2yhSDIf1ojRBCrIrNy3xl
	7TSQ+O3DEozSv8aC6bum5OQAmsqwuHnA23C8m+yp1fzdiUtcBzoHZ2pqWMH59zWDDYvEoTQIaX0
	rqP1nGbD+jr4BJipdpJYXghY7y8RrWYAgqYtMiqFwYnhJTEq6Yq8SSywAJ0df/pTu/xlMbGp+58
	xAqIMGV8wWyLB+dm18n+sNVOtvqTx9Ypr7hdwwZyjnSu0sCwEcGhPDNg2UxmvWex0Gs1kj3pdbZ
	PaEhvto04WLDiro0g9EZvLO8KeoU/yk4pLl7QdticmyeWZOc8TqGskiaHjKyA5XbRAh6LDHk8lu
	x0dkOR/B4dOomyFr2QArq4Mu4bn/fmyC0OCIlaTwL09X2+x4XkXDsC2r8emylxe4sR9cjdrM95P
	XksQyAePJqkSL6wK2T6dQ0abxUC0ofk/AnRSV+YCGgsSV4k6hr7f7ZzW5TYVs3JfccrqT9
X-Received: by 2002:a05:620a:28c8:b0:94c:9233:ed61 with SMTP id af79cd13be357-9562c5d200amr3458237885a.40.1798492166532;
        Mon, 28 Dec 2026 13:09:26 -0800 (PST)
Received: from fedora (ec2-52-70-167-183.compute-1.amazonaws.com. [52.70.167.183])
        by smtp.gmail.com with ESMTPSA id af79cd13be357-951df9f7de6sm2206175685a.26.2026.12.28.13.09.26
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 28 Dec 2026 13:09:26 -0800 (PST)
From: Stephen Smalley <stephen.smalley.work@gmail.com>
To: selinux@vger.kernel.org
Cc: plautrba@redhat.com,
	omosnacek@gmail.com,
	jason@perfinion.com,
	jwcart2@gmail.com,
	cathy.hu@suse.com,
	Stephen Smalley <stephen.smalley.work@gmail.com>
Subject: [PATCH 230/423] libsepol/cil: copy the sid name of a sidcontext statement
Date: Mon, 28 Dec 2026 16:03:01 -0500
Message-ID: <20261228210648.3758819-230-stephen.smalley.work@gmail.com>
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

A sidcontext statement in a macro that is called,

    (macro label_security ()
        (sidcontext security (u r kernel_t ((s0) (s0)))))
    (call label_security)

in an in-statement, in an inherited block or in a tunableif fails to
compile with "Invalid call to cil_resolve_name", without a word about
the statement.

In all of these the statement is copied, and the copy has the context
but not the name of the sid.

Fixes: b19eafb97feb ("Squashed 'libsepol/cil/' content from commit c13ce01")
Reference: ANT-2026-1NH338A8
Signed-off-by: Stephen Smalley <stephen.smalley.work@gmail.com>
---
 libsepol/cil/src/cil_copy_ast.c      |   2 +
 libsepol/tests/libsepol-tests.c      |   2 +
 libsepol/tests/test-cil-sidcontext.c | 189 +++++++++++++++++++++++++++
 libsepol/tests/test-cil-sidcontext.h |  10 ++
 4 files changed, 203 insertions(+)
 create mode 100644 libsepol/tests/test-cil-sidcontext.c
 create mode 100644 libsepol/tests/test-cil-sidcontext.h

diff --git a/libsepol/cil/src/cil_copy_ast.c b/libsepol/cil/src/cil_copy_ast.c
index 56ffe1023939..e5ac42ecc93a 100644
--- a/libsepol/cil/src/cil_copy_ast.c
+++ b/libsepol/cil/src/cil_copy_ast.c
@@ -358,6 +358,8 @@ int cil_copy_sidcontext(struct cil_db *db, void *data, void **copy,
 
 	cil_sidcontext_init(&new);
 
+	new->sid_str = orig->sid_str;
+
 	if (orig->context_str != NULL) {
 		new->context_str = orig->context_str;
 	} else {
diff --git a/libsepol/tests/libsepol-tests.c b/libsepol/tests/libsepol-tests.c
index 3adfe9704c29..e91b49b3edc9 100644
--- a/libsepol/tests/libsepol-tests.c
+++ b/libsepol/tests/libsepol-tests.c
@@ -77,6 +77,7 @@
 #include "test-write.h"
 #include "test-cil-emptyname.h"
 #include "test-cil-neverallowx.h"
+#include "test-cil-sidcontext.h"
 #include "test-module-to-cil-xen.h"
 #include "test-cil-validatetrans.h"
 #include "test-cil-filecon-any.h"
@@ -188,6 +189,7 @@ static bool do_tests(int interactive, int verbose)
 	DECLARE_SUITE(write);
 	DECLARE_SUITE(cil_emptyname);
 	DECLARE_SUITE(cil_neverallowx);
+	DECLARE_SUITE(cil_sidcontext);
 	DECLARE_SUITE(module_to_cil_xen);
 	DECLARE_SUITE(cil_validatetrans);
 	DECLARE_SUITE(cil_filecon_any);
diff --git a/libsepol/tests/test-cil-sidcontext.c b/libsepol/tests/test-cil-sidcontext.c
new file mode 100644
index 000000000000..1326b0b71782
--- /dev/null
+++ b/libsepol/tests/test-cil-sidcontext.c
@@ -0,0 +1,189 @@
+#include "test-cil-sidcontext.h"
+
+#include "helpers.h"
+
+#include <sepol/cil/cil.h>
+#include <sepol/policydb.h>
+#include <sepol/policydb/hashtab.h>
+
+#include <string.h>
+
+extern int mls;
+
+/* The sidorder below numbers kernel 1 and security 2. */
+#define SECURITY_SID 2
+
+static const char base[] = "(class file (read))\n"
+			   "(classorder (file))\n"
+			   "(sid kernel)\n"
+			   "(sid security)\n"
+			   "(sidorder (kernel security))\n"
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
+			   "(type security_t)\n"
+			   "(roletype r security_t)\n"
+			   "(context ctx (u r security_t ((s0) (s0))))\n"
+			   "(allow kernel_t security_t (file (read)))\n";
+
+/* Control: a statement at top level is resolved in place, never copied. */
+static const char global[] = "(sidcontext security ctx)\n";
+
+static const char macro[] = "(macro m ()\n"
+			    "  (sidcontext security ctx))\n"
+			    "(call m)\n";
+
+/* The context is written out and its type is a parameter of the macro. */
+static const char macro_arg[] = "(macro m ((type t))\n"
+				"  (sidcontext security (u r t ((s0) (s0)))))\n"
+				"(call m (security_t))\n";
+
+static const char in_before[] = "(block b)\n"
+				"(in b\n"
+				"  (sidcontext security ctx))\n";
+
+static const char in_after[] = "(block b)\n"
+			       "(in after b\n"
+			       "  (sidcontext security ctx))\n";
+
+static const char blockinherit[] = "(block t\n"
+				   "  (blockabstract t)\n"
+				   "  (sidcontext security ctx))\n"
+				   "(block b\n"
+				   "  (blockinherit t))\n";
+
+static const char tunableif[] = "(tunable tun true)\n"
+				"(tunableif tun\n"
+				"  (true\n"
+				"    (sidcontext security ctx)))\n";
+
+int cil_sidcontext_test_init(void)
+{
+	return 0;
+}
+
+int cil_sidcontext_test_cleanup(void)
+{
+	return 0;
+}
+
+/*
+ * A SID without a context is only left out of the policy, so a successful
+ * compile proves nothing: the security SID must end up with type security_t.
+ */
+static void test_sidcontext(const char *name, const char *cil)
+{
+	cil_db_t *db = NULL;
+	sepol_policydb_t *sepol_db = NULL;
+	const type_datum_t *type;
+	const ocontext_t *ocon;
+	int rc;
+
+	cil_db_init(&db);
+	cil_set_mls(db, mls);
+
+	rc = cil_add_file(db, "base.cil", base, strlen(base));
+	CU_ASSERT_FATAL(rc == SEPOL_OK);
+	rc = cil_add_file(db, name, cil, strlen(cil));
+	CU_ASSERT_FATAL(rc == SEPOL_OK);
+	rc = cil_compile(db);
+	CU_ASSERT_FATAL(rc == SEPOL_OK);
+	rc = cil_build_policydb(db, &sepol_db);
+	CU_ASSERT_FATAL(rc == SEPOL_OK);
+
+	type = hashtab_search(sepol_db->p.p_types.table, "security_t");
+	CU_ASSERT_PTR_NOT_NULL_FATAL(type);
+
+	ocon = sepol_db->p.ocontexts[OCON_ISID];
+	while (ocon && ocon->sid[0] != SECURITY_SID)
+		ocon = ocon->next;
+	CU_ASSERT_PTR_NOT_NULL_FATAL(ocon);
+	CU_ASSERT_EQUAL(ocon->context[0].type, type->s.value);
+
+	sepol_policydb_free(sepol_db);
+	cil_db_destroy(&db);
+}
+
+static void test_cil_sidcontext_global(void)
+{
+	test_sidcontext("global.cil", global);
+}
+
+static void test_cil_sidcontext_macro(void)
+{
+	test_sidcontext("macro.cil", macro);
+}
+
+static void test_cil_sidcontext_macro_arg(void)
+{
+	test_sidcontext("macro_arg.cil", macro_arg);
+}
+
+static void test_cil_sidcontext_in_before(void)
+{
+	test_sidcontext("in_before.cil", in_before);
+}
+
+static void test_cil_sidcontext_in_after(void)
+{
+	test_sidcontext("in_after.cil", in_after);
+}
+
+static void test_cil_sidcontext_blockinherit(void)
+{
+	test_sidcontext("blockinherit.cil", blockinherit);
+}
+
+static void test_cil_sidcontext_tunableif(void)
+{
+	test_sidcontext("tunableif.cil", tunableif);
+}
+
+int cil_sidcontext_add_tests(CU_pSuite suite)
+{
+	if (NULL == CU_add_test(suite, "cil_sidcontext_global",
+				test_cil_sidcontext_global)) {
+		CU_cleanup_registry();
+		return CU_get_error();
+	}
+	if (NULL == CU_add_test(suite, "cil_sidcontext_macro",
+				test_cil_sidcontext_macro)) {
+		CU_cleanup_registry();
+		return CU_get_error();
+	}
+	if (NULL == CU_add_test(suite, "cil_sidcontext_macro_arg",
+				test_cil_sidcontext_macro_arg)) {
+		CU_cleanup_registry();
+		return CU_get_error();
+	}
+	if (NULL == CU_add_test(suite, "cil_sidcontext_in_before",
+				test_cil_sidcontext_in_before)) {
+		CU_cleanup_registry();
+		return CU_get_error();
+	}
+	if (NULL == CU_add_test(suite, "cil_sidcontext_in_after",
+				test_cil_sidcontext_in_after)) {
+		CU_cleanup_registry();
+		return CU_get_error();
+	}
+	if (NULL == CU_add_test(suite, "cil_sidcontext_blockinherit",
+				test_cil_sidcontext_blockinherit)) {
+		CU_cleanup_registry();
+		return CU_get_error();
+	}
+	if (NULL == CU_add_test(suite, "cil_sidcontext_tunableif",
+				test_cil_sidcontext_tunableif)) {
+		CU_cleanup_registry();
+		return CU_get_error();
+	}
+	return 0;
+}
diff --git a/libsepol/tests/test-cil-sidcontext.h b/libsepol/tests/test-cil-sidcontext.h
new file mode 100644
index 000000000000..16c1f7f6ee9c
--- /dev/null
+++ b/libsepol/tests/test-cil-sidcontext.h
@@ -0,0 +1,10 @@
+#ifndef TEST_CIL_SIDCONTEXT_H__
+#define TEST_CIL_SIDCONTEXT_H__
+
+#include <CUnit/Basic.h>
+
+int cil_sidcontext_test_init(void);
+int cil_sidcontext_test_cleanup(void);
+int cil_sidcontext_add_tests(CU_pSuite suite);
+
+#endif
-- 
2.56.1

