Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.222.176
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798492132;
	b=DLS4HqUbDPfGdUxRjGEHLbP3lpOzzvdD78ae0HyiwFuLHhM9okX9hRqY4aywD1L6APTc
	 I0IQ2DjXNDXsW3/zO0dL2HTvPHVQjbvsjOzG6encakisfL1QqAl6G3396mNhmztKj6vgk
	 DcNr0bhsFtZ+SuDkHI3ZSZqpbEd4FuzeFNe9E6zLeumNFi9JS3J06lMXwGn+/NIfhNM7S
	 rJFG/C4H7QEF1DKcVMGEwla81Neh1nvVbvF0Fc6J5DFSpIrWh8nk9wgVazHqXSYWvyxxv
	 AVy86Q+pKwg8/EGQ0nf0XnO/HH2D7oleif1TpPaUg9HtKfNqwmJw9koQOvkTvkAPacw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798492132;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=ZgNkn7FAQAwBhZ2K82q8BuuIEDSaSgfTOovVte/ubaM=;
	b=Uc3B519fECSlqozANHn8+IwxyieAUYGHxatSunPmSnfNxOqWlVCsBhFhVjGn/UUHqNXV
	 xknbgraQ86MFBvB/jP2fUERKIHp8gAWNJ004fucDSoDtXCU5iQcWW4ogpN4LD4Mo7Ru5A
	 Yp1c0fpRVU0pvlPk/qtAm6CFDs4snkjutnGF032cCTtNTfQz31fp8MQ0APmlazQ7KeGuX
	 /5idmrv9fi7qlmUnXkuYKBVc4aIyDOSxgZOqTavvQEomhthrGa2jOG2Xa0rWWmk6pY9D+
	 t6l72SAkTQqkZoLy5UwVqLs8stnlIWAgdqgAE+CCxHsuRHKZRIEqMV0IoZjPmQEPlVQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=eUyYSYC1;
	arc=none smtp.remote-ip=209.85.222.176
Received: from mail-qk1-f176.google.com (mail-qk1-f176.google.com [209.85.222.176])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AD8B3606A68A
	for <selinux@vger.kernel.org>; Mon, 28 Dec 2026 21:08:51 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AD8B3606A68A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=eUyYSYC1
Received: by mail-qk1-f176.google.com with SMTP id af79cd13be357-94c9138f7edso725178685a.1
        for <selinux@vger.kernel.org>; Mon, 28 Dec 2026 13:08:51 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798492131; x=1799096931; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ZgNkn7FAQAwBhZ2K82q8BuuIEDSaSgfTOovVte/ubaM=;
        b=eUyYSYC1yBM855jsRGZyCiJf8nT3MieaVbwCm0P+g2iuJJ6nTNIAF1zvgt1lwUCI2H
         V7Qb7LYbcEp2H/8O0BiWNfcF2cN4HEIRpWE4BeLLoffHPg/M+9bL/xN5/RyzYH9lYVvR
         nqhxQtwdKrlUJs8vPgR26Kx5+sVy03wTktqM3eBuxM25cg57jRQYyDt7maaNs9t2gLCO
         YwzSakK9gN/XanCSDQN9W81sZTv/IfJ0DOWeJyaGfiL7GtNSZ3IrOY7TnfqFL3lRbO0P
         94fQtf8jRe5v3foHYrQm7mZIq7U1KYeGRlZRXIyIfVTb0eI5zgIaA6ReGIsB6ikBWbLd
         kv4w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798492131; x=1799096931;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=ZgNkn7FAQAwBhZ2K82q8BuuIEDSaSgfTOovVte/ubaM=;
        b=umElzbPn6n3En+VtYmhB6Ma/j1N+Iw8EM3r0rLkJFfRrwVRENemlCupFgXrnOfUc65
         jhZgy/uv8a7C+vuk6gn8JEBzun4+UiBL/58FSZs47SQhcR9n68lmpermKbmCwZpJ7U6U
         BS6XRIha2m1zljtJwhrmSxImRM+ipVZvyI/PPAwK0bzjQOIx71qoxmfpuRK3h5SHT4vM
         BPavrUVwTHsiLmf+mNQK+b++Tpp4PVCe3Vu6xRN6UrlOs9T38w9bXQYqfU/xOGFqr3rq
         zQzq9GUxKEXdMoVlJg/ZsxSRCJUX4VW7AdakSJ6B71ViKuHxRkndnJ7Sd4+3nWwwmGjT
         zD/Q==
X-Gm-Message-State: AB4q+uF1bc/0cyucaXCh1yoyZl2tlJeV0kKgZFj7HoBUG7StKEJ0rG4L
	GWT7v6HcrJXsajjFDWnQymNLrVLkabDqjWqkGjr0Px/Bc5O9x1YhLYvjQfHUdos1
X-Gm-Gg: AZFdTZdRRJHzLPmKu+nDFIM2L6jbtdtw4+lqHQ1foq4sgSxI2N65rlDSmWIAI3q0U3a
	vyyG46wjJe5gJZTxyhKCUMyVwE3MU/Nlyd/5RYNFOrnFAUuJ/8MIqGIeOiXJnHulHlUXus2VHsj
	DjmKRgIpdInKOMpmU/KP4Calm5ZOPtERzeLgr3tkCuW6Zpe2ChgRqw5CJzlfinitpQaZVbHPxOG
	PM6ALt1T57Zki/R/qvuO+LlrnxvRuwhUSXcejsbIsrG9FY3z2gID64FByaYloiTJKUFHExzUFFh
	pz3BDLnCzb1pqjDYV12LT2lQTFVfQGTDq/3DpVJeSzcqgLcufjinIU8NEnN4zbehmLZ1I5Qcyr/
	OO/l0CWwylJixZiT400inB957g43EyEyVTAb26Qb0IZA7dtNcy5B7tHY3BghRDsqhbnkziR7tb9
	EuJYuUUJMNzm7DoMXtL9v4TXjlPVq5OKKAxPWPTVsN+Xp30o3wZx6EvmRsLVSK99rphyVs+ricS
	OJHgzd2w8pPvXC4HmuhlaNzeE0rgqrtZC2x9Wnz/W5nQsEGVygS4eQBJvemf8E6PxmsTBs6WGBX
	dheg2QN75LVs4k6imxs6hbRBOZv0nt7xhgtLwP9p+nbhTwP5vrXpO831wN9lMMn3asG4EcvIFN/
	sTEdZc/mqZGWTPR+ins0v/IS27z8SPeTXEce3PVL26mzGBjDGtncG7LaBDM+agkqI9mcW0uWuI3
	ZuNVud0kyzVB9XzTY9lSoS6wBR226P8Pzn3zK0ynCOQQK80OretuWJA6slI9tpwmDFRJDK
X-Received: by 2002:a05:620a:44c7:b0:945:f099:8776 with SMTP id af79cd13be357-9562774dfaemr3814021985a.4.1798492130831;
        Mon, 28 Dec 2026 13:08:50 -0800 (PST)
Received: from fedora (ec2-52-70-167-183.compute-1.amazonaws.com. [52.70.167.183])
        by smtp.gmail.com with ESMTPSA id af79cd13be357-951df9f7de6sm2206175685a.26.2026.12.28.13.08.50
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 28 Dec 2026 13:08:50 -0800 (PST)
From: Stephen Smalley <stephen.smalley.work@gmail.com>
To: selinux@vger.kernel.org
Cc: plautrba@redhat.com,
	omosnacek@gmail.com,
	jason@perfinion.com,
	jwcart2@gmail.com,
	cathy.hu@suse.com,
	Stephen Smalley <stephen.smalley.work@gmail.com>
Subject: [PATCH 169/423] libsepol: write a user without a role to policy.conf with object_r
Date: Mon, 28 Dec 2026 16:02:00 -0500
Message-ID: <20261228210648.3758819-169-stephen.smalley.work@gmail.com>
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

CIL can declare a user without a role, and secilc builds the policy.
A user statement of policy.conf needs a role.  For such a user,
secil2conf ends with a segmentation fault, as the user has no set of
roles to look into, and "checkpolicy -b -F" writes

    user lonely_u level s0 range s0 - s0;

for the binary policy, which checkpolicy refuses:

    ERROR 'syntax error' at token 'level' on line 20:

Write the role object_r, which every user has, in both:

    user lonely_u roles object_r level s0 range s0 - s0;

Fixes: 3fe4499f7d55 ("libsepol/cil: Add ability to write policy.conf file from CIL AST")
Fixes: 0a08fd1e6979 ("libsepol: Add ability to convert binary policy to policy.conf file")
Signed-off-by: Stephen Smalley <stephen.smalley.work@gmail.com>
---
 libsepol/cil/src/cil_policy.c    |  6 ++-
 libsepol/src/kernel_to_conf.c    |  3 ++
 libsepol/tests/test-cil-policy.c | 80 ++++++++++++++++++++++++++++++++
 3 files changed, 88 insertions(+), 1 deletion(-)

diff --git a/libsepol/cil/src/cil_policy.c b/libsepol/cil/src/cil_policy.c
index 3846827a4f16..6dd74f61e866 100644
--- a/libsepol/cil/src/cil_policy.c
+++ b/libsepol/cil/src/cil_policy.c
@@ -1798,7 +1798,8 @@ static void cil_users_to_policy(FILE *out, int mls, struct cil_list *users,
 			role = i2->data;
 			if (strcmp(role->datum.fqn, "object_r") == 0)
 				continue;
-			if (ebitmap_get_bit(user->roles, role->value)) {
+			if (user->roles != NULL &&
+			    ebitmap_get_bit(user->roles, role->value)) {
 				if (num_roles == 0) {
 					cil_list_init(&roles, CIL_LIST);
 				}
@@ -1819,6 +1820,9 @@ static void cil_users_to_policy(FILE *out, int mls, struct cil_list *users,
 				fprintf(out, " }");
 			}
 			cil_list_destroy(&roles, CIL_FALSE);
+		} else {
+			/* The statement needs a role; every user has object_r */
+			fprintf(out, " roles object_r");
 		}
 
 		if (mls == CIL_TRUE && user->dftlevel != NULL) {
diff --git a/libsepol/src/kernel_to_conf.c b/libsepol/src/kernel_to_conf.c
index bfe35a6fa73b..83c1363ab6eb 100644
--- a/libsepol/src/kernel_to_conf.c
+++ b/libsepol/src/kernel_to_conf.c
@@ -2588,6 +2588,9 @@ static int write_user_decl_rules_to_conf(FILE *out, struct policydb *pdb)
 				sepol_printf(out, " roles %s", roles);
 			}
 			free(roles);
+		} else {
+			/* The statement needs a role; every user has object_r */
+			sepol_printf(out, " roles object_r");
 		}
 
 		if (pdb->mls) {
diff --git a/libsepol/tests/test-cil-policy.c b/libsepol/tests/test-cil-policy.c
index b3ed209f8a04..d08adacbe9a1 100644
--- a/libsepol/tests/test-cil-policy.c
+++ b/libsepol/tests/test-cil-policy.c
@@ -2,6 +2,9 @@
 
 #include <sepol/cil/cil.h>
 #include <sepol/errcodes.h>
+#include <sepol/kernel_to_conf.h>
+#include <sepol/policydb.h>
+#include <sepol/policydb/policydb.h>
 
 #include <stdio.h>
 #include <stdlib.h>
@@ -433,8 +436,85 @@ static void test_cil_policy_typetransition_star_name(void)
 	cil_db_destroy(&db);
 }
 
+static const char user_without_role_cil[] =
+	"(class file (read))\n"
+	"(classorder (file))\n"
+	"(sid kernel)\n"
+	"(sidorder (kernel))\n"
+	"(sensitivity s0)\n"
+	"(sensitivityorder (s0))\n"
+	"(user u)\n"
+	"(role r)\n"
+	"(type t)\n"
+	"(roletype r t)\n"
+	"(userrole u r)\n"
+	"(userlevel u (s0))\n"
+	"(userrange u ((s0) (s0)))\n"
+	"(sidcontext kernel (u r t ((s0) (s0))))\n"
+	"(allow t self (file (read)))\n"
+	"(user lonely_u)\n"
+	"(userlevel lonely_u (s0))\n"
+	"(userrange lonely_u ((s0) (s0)))\n";
+
+/*
+ * A user statement of policy.conf needs a role. A user without one is
+ * written with object_r, which every user has.
+ */
+static void test_cil_policy_user_without_role(void)
+{
+	struct cil_db *db = NULL;
+	sepol_policydb_t *pdb = NULL;
+	char *buf = NULL;
+	size_t len = 0;
+	FILE *out;
+
+	cil_db_init(&db);
+	cil_set_mls(db, mls);
+
+	if (cil_add_file(db, "user.cil", user_without_role_cil,
+			 strlen(user_without_role_cil)) != SEPOL_OK)
+		CU_FAIL_FATAL("Failed to parse policy");
+
+	if (cil_compile(db) != SEPOL_OK)
+		CU_FAIL_FATAL("Failed to compile policy");
+
+	/* from CIL */
+	out = open_memstream(&buf, &len);
+	CU_ASSERT_PTR_NOT_NULL_FATAL(out);
+	cil_write_policy_conf(out, db);
+	CU_ASSERT_FATAL(fclose(out) == 0);
+	CU_ASSERT_PTR_NOT_NULL_FATAL(buf);
+
+	CU_ASSERT_PTR_NOT_NULL(strstr(buf, "\nuser lonely_u roles object_r"));
+	CU_ASSERT_PTR_NOT_NULL(strstr(buf, "\nuser u roles r"));
+	free(buf);
+	buf = NULL;
+
+	/* from the binary policy */
+	if (cil_build_policydb(db, &pdb) != SEPOL_OK)
+		CU_FAIL_FATAL("Failed to build policy");
+
+	out = open_memstream(&buf, &len);
+	CU_ASSERT_PTR_NOT_NULL_FATAL(out);
+	CU_ASSERT_EQUAL(sepol_kernel_policydb_to_conf(out, &pdb->p), 0);
+	CU_ASSERT_FATAL(fclose(out) == 0);
+	CU_ASSERT_PTR_NOT_NULL_FATAL(buf);
+
+	CU_ASSERT_PTR_NOT_NULL(strstr(buf, "\nuser lonely_u roles object_r"));
+	CU_ASSERT_PTR_NOT_NULL(strstr(buf, "\nuser u roles r"));
+	free(buf);
+
+	sepol_policydb_free(pdb);
+	cil_db_destroy(&db);
+}
+
 int cil_policy_add_tests(CU_pSuite suite)
 {
+	if (NULL == CU_add_test(suite, "cil_policy_user_without_role",
+				test_cil_policy_user_without_role)) {
+		CU_cleanup_registry();
+		return CU_get_error();
+	}
 	if (NULL == CU_add_test(suite, "cil_policy_typetransition_star_name",
 				test_cil_policy_typetransition_star_name)) {
 		CU_cleanup_registry();
-- 
2.56.1

