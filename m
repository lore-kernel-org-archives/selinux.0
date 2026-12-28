Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.222.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798492143;
	b=uGDTvaMQ+R6XDWb5nloARQi0zQLkKVEjz/noEDtXjfbf5guh9wB7Wb9OiY5szrVWE17k
	 4ekHb1O1Llw7hTT0pk0JgeyzUqB7rpnaBay2UHQGNcEjvONmq7scPQMaVJQv68kK7oxv8
	 VdL6vY3RJnH1U69f58V8W3zPdyp7Un+EhQRoFQs9TXM5MGap0G3l3p6C72j8XgiENFHV7
	 VLn7ih/86oTZzXUq2k5r4ui4Ix5P6TPeuBzCMtSe30UMDAfg/9HfuveFoeHmGaaQbg/zd
	 EvBN54M2h85K+jGMEGDzBTkQzKXMD6xIgVOype+cKOUhtEEd+nZm8cI95cRIglr8zkQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798492143;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=hKY75WKF6on/rRnB5B6cldhfE3Xo3i9DtdJmAsYYHus=;
	b=XryI5NOpfqtfWt0S/cYBOq3h2FZ+KTgxXX2QhiZ0WsmuDTrAxC0H+hbAyU4SRsOICnAK
	 +Qts217wzmcJK93OsNpkuVH66rcW6MWibBKvbNjAwUarcoqRd77D6injCFZ0grp6wTfFt
	 6QPv0xo7zxCSxftX2VfVnEAeisdWpFKiwMhe+S6oJiHI5oMxxPcdQKvXwoqTE6S0mwHp5
	 WPRmkN6qbCWj2OuR37xBs/OBjIv9NQh1VO48IPmvVkVOW23H2vKav32+XtEPXsok5vxsM
	 LJuuau8C8b8j35GhmJienq7IBIh4TfG36dwTx1OkXXxh+FiRKVTkSZvmuZsfQjHM4pA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=nKIizjJE;
	arc=none smtp.remote-ip=209.85.222.172
Received: from mail-qk1-f172.google.com (mail-qk1-f172.google.com [209.85.222.172])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8A752606A68C
	for <selinux@vger.kernel.org>; Mon, 28 Dec 2026 21:09:02 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8A752606A68C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=nKIizjJE
Received: by mail-qk1-f172.google.com with SMTP id af79cd13be357-94b0361b7cfso551668385a.3
        for <selinux@vger.kernel.org>; Mon, 28 Dec 2026 13:09:02 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798492142; x=1799096942; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=hKY75WKF6on/rRnB5B6cldhfE3Xo3i9DtdJmAsYYHus=;
        b=nKIizjJEAtSTpjPM/Cev54zQzjYsrHmCqNCVUtNeHgPFAJNRfQooTmAw2u71HXVUT8
         x0p/NmlX8pMDucwUwbyD1YWqEm8kipS3BZ/ygl4U57NUskMucdmqKPDJFOIB+VaSlOv9
         jclbkTV9UJ0xnlkMooJrd/Yxcn/33cAnLO+K9w83g1uwxrxuh2FDDn/jUes65E5a95qW
         ETeQlUfm6I4H8WOvp+6PoaHy1cNkb/ZVb+CxVzKpLgv8yPXJH2C1pHKUMeQgHE3SEw7S
         mOARpssYwmZK9t6q1vKYzIWyme+4O9RXp1P3WhnO0ATlf8dlYoKri1i2zkVJllVQGfZM
         BLJA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798492142; x=1799096942;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=hKY75WKF6on/rRnB5B6cldhfE3Xo3i9DtdJmAsYYHus=;
        b=Q+zMlk7Tc+nEnQINygeeRIzGYs4JIqY+W6MWB/N+v92k1QTUTNIwn5Jkk+JLHfV9w1
         fTJuLwp228zWdnfFwIzPijIY2d3pNoQ/RpuhbQLDhlCjf0PZU+uL+H0UX8pHn+Q1HnWX
         tccd6d/qH+JxLoG4PO9+1ulsIKUCLu5uDeXzEWvDgNsuNh+Corau5zUSyM9EE7kSVOvG
         diAudzCMuq1h62Off4PtYjm10JxnGmlUgCgq2MpEmDwym70kDdWjkwBosjDZrG6hl6Sx
         829Oktggk8eWsq52XjNN7HFb4JPiXUCrSsbF6q2p1ywrxM08oCaQSXLwWNmkPQvbhFJC
         9UPw==
X-Gm-Message-State: AB4q+uHJhaXATPaHAAeqNpO2ZqfCHukbxkHPoJ+Nt7pswhXD1poLP+LZ
	pb4ceq5BYJhIoTGo4Ka+HL4nespXYo+GMGfNIq4YKEpi4W6EBPr/9i0fh+iImfYa
X-Gm-Gg: AZFdTZc9CoAyBV1lWF4qhT0MRGNg39NHtrqRa/fEuuktoKJ2kBLZiIESaZBJs9hy9LF
	0eFQP4QgdI8p0FMua+P1p/n6duBGSTVTzFlM6JIW0QGvuSANjE+4pG/xM4xC1Q+Ky58OQ7ye4EY
	Zn+D9RoJBlAvixmFHoNXYxukVlkpQ8/Q6OPzohCtqu9h8LE4wLnA7esV7pyL8Y9YLiFd7e0V21l
	EL95oCQ7P3ls2BeNFDGRB2JSh8jjO8MVz4MRvrF91C0MGOkIRQWsGzccBvBN5y/xK4RwPNPcHMR
	jCrvebcLrYAdO/ZSReWRVeQ1oFEgpdFrhpF62r7RCqJHv3Z0TV25GCwlIvMf9bdvN9zbhSIZroW
	YeEkt+PWeKpXEurUerAwyNdG4tea7fPk+6ZSaseDqCyccQNL3meoNy9qk8Akc+GcnSCLW+SRfSZ
	djsmDUiZsGl/OnWorWRe+dRrPvLnag35n+G3HUjTIWVfLiawPjahIpUZzhbz18GdiQkjJ3nXq+6
	UVfQssshVuVjPqaQUlmmi35Z05junyonVoragmqpcroqun3al6/WEXRRhV8ZsDAWbUMD0iDVI3K
	4jtV1IcIjBfmb77T4fg33XBc7k5R3R6WsrppZp8TEcHrZmsIXxLj/1Z77SLCFHqy1eqdn23FxfW
	ahT3VmST76t6EmxBo0lT4+z+q7u0CHHHSSF0v/EjA9G23k6VMNJ6gxGB7Jyvj/s4vvulHykQumy
	CRLlKIGPBBDyKCk6vvaqJYLx4UfNEnlLSYlU91ZpSP7oV8Kv8ZLIVocV2FbEdYV41aDSp82PVnz
	G0dSyas50PJOmMQcA==
X-Received: by 2002:a05:620a:28cf:b0:94b:7ae6:d60c with SMTP id af79cd13be357-95627d161a4mr3629780985a.1.1798492141548;
        Mon, 28 Dec 2026 13:09:01 -0800 (PST)
Received: from fedora (ec2-52-70-167-183.compute-1.amazonaws.com. [52.70.167.183])
        by smtp.gmail.com with ESMTPSA id af79cd13be357-951df9f7de6sm2206175685a.26.2026.12.28.13.09.01
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 28 Dec 2026 13:09:01 -0800 (PST)
From: Stephen Smalley <stephen.smalley.work@gmail.com>
To: selinux@vger.kernel.org
Cc: plautrba@redhat.com,
	omosnacek@gmail.com,
	jason@perfinion.com,
	jwcart2@gmail.com,
	cathy.hu@suse.com,
	Stephen Smalley <stephen.smalley.work@gmail.com>
Subject: [PATCH 187/423] libsepol: write the types of a role from a nested optional block to CIL
Date: Mon, 28 Dec 2026 16:02:18 -0500
Message-ID: <20261228210648.3758819-187-stephen.smalley.work@gmail.com>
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

For a role that is given a type inside an optional block that is
nested in another one,

    optional {
        type declared_t;
        optional {
            role test_r types declared_t;
        }
    }

"checkpolicy -C" writes no (roletype test_r declared_t) when the type
is declared or required by the outer block.  The policy that is built
from the CIL does not take test_r with declared_t, which the policy
that checkpolicy builds itself does.

The types of a role are written when they are in the scope of a block
on the stack.  For a linked policy, where the optional blocks are
resolved and are not written, only the global block and the block in
hand are on the stack, not the blocks around it.  All that is enabled
is declared in that output, so take a type that is enabled as in scope
there, as the expansion of the policy does.

Reference: ANT-2026-8R5Z7MLO
Signed-off-by: Stephen Smalley <stephen.smalley.work@gmail.com>
---
 libsepol/src/module_to_cil.c                  |  15 ++-
 .../test-module-to-cil/role-optional.conf     |  94 +++++++++++++++
 libsepol/tests/test-module-to-cil-roles.c     | 107 ++++++++++++++++++
 libsepol/tests/test-module-to-cil-roles.h     |   6 +
 libsepol/tests/test-module-to-cil.c           |   6 +
 5 files changed, 226 insertions(+), 2 deletions(-)
 create mode 100644 libsepol/tests/policies/test-module-to-cil/role-optional.conf
 create mode 100644 libsepol/tests/test-module-to-cil-roles.c
 create mode 100644 libsepol/tests/test-module-to-cil-roles.h

diff --git a/libsepol/src/module_to_cil.c b/libsepol/src/module_to_cil.c
index 63c538714383..b896a57408f6 100644
--- a/libsepol/src/module_to_cil.c
+++ b/libsepol/src/module_to_cil.c
@@ -39,6 +39,7 @@
 
 #include <sepol/module.h>
 #include <sepol/module_to_cil.h>
+#include <sepol/policydb/avrule_block.h>
 #include <sepol/policydb/conditional.h>
 #include <sepol/policydb/hashtab.h>
 #include <sepol/policydb/polcaps.h>
@@ -58,6 +59,7 @@
 #endif
 
 static FILE *out_file;
+static int linked_policy;
 static int gen_require_macro_used;
 
 #define STACK_SIZE 16
@@ -527,8 +529,16 @@ static int is_id_in_scope(struct policydb *pdb, struct stack *decl_stack,
 {
 	int start = decl_stack->pos;
 
-	return is_id_in_scope_with_start(pdb, decl_stack, start, symbol_type,
-					 type);
+	if (is_id_in_scope_with_start(pdb, decl_stack, start, symbol_type,
+				      type)) {
+		return 1;
+	}
+
+	// The optional blocks of a linked policy are resolved and do not
+	// appear in the output, and only the global block and the current one
+	// are on the stack, not the blocks in between. Whatever is enabled is
+	// declared in that output, so accept it as the expander does.
+	return linked_policy && is_id_enabled(type, pdb, symbol_type);
 }
 
 static int semantic_level_to_cil(struct policydb *pdb,
@@ -4636,6 +4646,7 @@ int sepol_module_policydb_to_cil(FILE *fp, struct policydb *pdb, int linked)
 	int rc = -1;
 
 	out_file = fp;
+	linked_policy = linked;
 	gen_require_macro_used = 0;
 
 	if (pdb == NULL) {
diff --git a/libsepol/tests/policies/test-module-to-cil/role-optional.conf b/libsepol/tests/policies/test-module-to-cil/role-optional.conf
new file mode 100644
index 000000000000..ae97c46959df
--- /dev/null
+++ b/libsepol/tests/policies/test-module-to-cil/role-optional.conf
@@ -0,0 +1,94 @@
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
+mlsconstrain process { transition } ( h1 dom h2 );
+')
+
+type sys_isid;
+allow sys_isid self : process transition;
+
+role sys_role;
+role sys_role types sys_isid;
+role test_r;
+role member_r;
+attribute_role test_roles;
+roleattribute member_r test_roles;
+
+# This block is enabled. Its nested blocks name the types that it declares
+# and the type that it only requires.
+optional {
+	require {
+		type required_t;
+	}
+	type declared_t;
+	type deep_t;
+	type else_t;
+	type roleattr_t;
+	attribute declared_attr;
+	type typeattr_t, declared_attr;
+
+	optional {
+		role test_r types { declared_t required_t declared_attr };
+		role test_roles types roleattr_t;
+
+		optional {
+			role test_r types deep_t;
+		}
+	}
+
+	optional {
+		require {
+			type missing_t;
+		}
+		role test_r types sys_isid;
+	} else {
+		role test_r types else_t;
+	}
+}
+
+optional {
+	type required_t;
+}
+
+# The parser records a user requirement in its second pass, when the nested
+# block is already closed, so that block does not inherit the requirement
+# that follows it here.
+optional {
+	type before_user_t;
+
+	optional {
+		role test_r types before_user_t;
+	}
+
+	require {
+		user sys_user;
+	}
+}
+
+# This block is disabled, and so are the blocks nested in it.
+optional {
+	require {
+		type missing_t;
+		type required_t;
+	}
+	type disabled_t;
+
+	optional {
+		role sys_role types { disabled_t required_t };
+	}
+
+	optional {
+		role member_r types sys_isid;
+	}
+}
+
+gen_user(sys_user,, sys_role test_r member_r, s0, s0)
+sid kernel gen_context(sys_user:sys_role:sys_isid, s0)
diff --git a/libsepol/tests/test-module-to-cil-roles.c b/libsepol/tests/test-module-to-cil-roles.c
new file mode 100644
index 000000000000..1971e5074587
--- /dev/null
+++ b/libsepol/tests/test-module-to-cil-roles.c
@@ -0,0 +1,107 @@
+#include "test-module-to-cil-roles.h"
+
+#include "helpers.h"
+
+#include <sepol/cil/cil.h>
+#include <sepol/module_to_cil.h>
+#include <sepol/policydb/expand.h>
+#include <sepol/policydb/link.h>
+
+#include <stdio.h>
+#include <stdlib.h>
+
+extern int mls;
+
+static int role_has_type(const policydb_t *p, const char *role,
+			 const char *type)
+{
+	const role_datum_t *r = hashtab_search(p->p_roles.table, role);
+	const type_datum_t *t = hashtab_search(p->p_types.table, type);
+
+	if (r == NULL || t == NULL)
+		return 0;
+
+	return ebitmap_get_bit(&r->types.types, t->s.value - 1);
+}
+
+/*
+ * A role types statement inside an optional block may name types that come
+ * from the blocks around it. Converting a linked base to CIL and building
+ * that CIL must leave each role with the types the expanded base gives it:
+ * the enabled ones among those named in an enabled block.
+ */
+void test_module_to_cil_linked_role_types(void)
+{
+	static const struct {
+		const char *role;
+		const char *type;
+		int allowed;
+	} checks[] = {
+		{ "sys_role", "sys_isid", 1 },
+		{ "test_r", "declared_t", 1 },
+		{ "test_r", "required_t", 1 },
+		{ "test_r", "typeattr_t", 1 },
+		{ "member_r", "roleattr_t", 1 },
+		{ "test_r", "deep_t", 1 },
+		{ "test_r", "else_t", 1 },
+		{ "test_r", "before_user_t", 1 },
+		{ "test_r", "sys_isid", 0 },
+		{ "test_r", "roleattr_t", 0 },
+		{ "member_r", "sys_isid", 0 },
+		{ "member_r", "required_t", 0 },
+		{ "sys_role", "required_t", 0 },
+		{ "sys_role", "disabled_t", 0 },
+		{ "member_r", "disabled_t", 0 },
+	};
+	policydb_t basemod, expanded;
+	sepol_policydb_t *cil_pdb = NULL;
+	cil_db_t *db = NULL;
+	char *buf = NULL;
+	size_t len = 0;
+	unsigned int i;
+	FILE *out;
+
+	if (test_load_policy(&basemod, POLICY_BASE, mls, "test-module-to-cil",
+			     "role-optional.conf"))
+		CU_FAIL_FATAL("Failed to load policy");
+
+	if (link_modules(NULL, &basemod, NULL, 0, 0))
+		CU_FAIL_FATAL("Failed to link base module");
+
+	if (policydb_init(&expanded))
+		CU_FAIL_FATAL("Failed to initialize policy");
+
+	if (expand_module(NULL, &basemod, &expanded, 0, 1))
+		CU_FAIL_FATAL("Failed to expand policy");
+
+	/* A base gets a new name on conversion; the old one is not freed. */
+	free(basemod.name);
+	basemod.name = NULL;
+
+	out = open_memstream(&buf, &len);
+	CU_ASSERT_PTR_NOT_NULL_FATAL(out);
+	CU_ASSERT(sepol_module_policydb_to_cil(out, &basemod, 1) == 0);
+	CU_ASSERT_FATAL(fclose(out) == 0);
+	CU_ASSERT_PTR_NOT_NULL_FATAL(buf);
+
+	cil_db_init(&db);
+	cil_set_mls(db, mls);
+	CU_ASSERT_FATAL(cil_add_file(db, "base.cil", buf, len) == SEPOL_OK);
+	CU_ASSERT_FATAL(cil_compile(db) == SEPOL_OK);
+	CU_ASSERT_FATAL(cil_build_policydb(db, &cil_pdb) == SEPOL_OK);
+
+	for (i = 0; i < sizeof(checks) / sizeof(checks[0]); i++) {
+		const char *role = checks[i].role;
+		const char *type = checks[i].type;
+		int allowed = checks[i].allowed;
+
+		CU_ASSERT(role_has_type(&expanded, role, type) == allowed);
+		CU_ASSERT(role_has_type(&cil_pdb->p, role, type) == allowed);
+	}
+
+	sepol_policydb_free(cil_pdb);
+	cil_db_destroy(&db);
+	free(buf);
+	policydb_destroy(&basemod);
+	policydb_destroy(&expanded);
+}
diff --git a/libsepol/tests/test-module-to-cil-roles.h b/libsepol/tests/test-module-to-cil-roles.h
new file mode 100644
index 000000000000..4c87407fe53e
--- /dev/null
+++ b/libsepol/tests/test-module-to-cil-roles.h
@@ -0,0 +1,6 @@
+#ifndef TEST_MODULE_TO_CIL_ROLES_H__
+#define TEST_MODULE_TO_CIL_ROLES_H__
+
+void test_module_to_cil_linked_role_types(void);
+
+#endif
diff --git a/libsepol/tests/test-module-to-cil.c b/libsepol/tests/test-module-to-cil.c
index fabf48d7e022..5cd5b5b4341f 100644
--- a/libsepol/tests/test-module-to-cil.c
+++ b/libsepol/tests/test-module-to-cil.c
@@ -1,4 +1,5 @@
 #include "test-module-to-cil.h"
+#include "test-module-to-cil-roles.h"
 
 #include "helpers.h"
 
@@ -565,6 +566,11 @@ static void test_module_to_cil_module_names(void)
 
 int module_to_cil_add_tests(CU_pSuite suite)
 {
+	if (NULL == CU_add_test(suite, "module_to_cil_linked_role_types",
+				test_module_to_cil_linked_role_types)) {
+		CU_cleanup_registry();
+		return CU_get_error();
+	}
 	if (NULL == CU_add_test(suite, "module_to_cil_negset_without_positive",
 				test_module_to_cil_negset_without_positive)) {
 		CU_cleanup_registry();
-- 
2.56.1

