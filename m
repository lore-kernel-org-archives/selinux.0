Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.160.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798742537;
	b=1bnAtTrcl4HjsX3SBjHFnMrVnjOHQCQKZ3NeK0aPpmktt0aR9UKeH6VtNVtFzb0WzFd7
	 KFWtDR1sXPrM7jVTcvOaqFMlNUPZXIGe/Jiv1FppeUZRiXwz1WNrefiY5neNQk/rULB1D
	 h5jLO5QzE2DaZafVAgxkAxJeWnnw5C0S45gRgjqe7T4gKH/XmeDxWKYZ78ymwzKOdIfxr
	 SJFzcgXudDWZKna7StEnti9CvJvfW6bpESmSodx+lvt3jX0TIuSNac63CHluVySG9P+2f
	 6CrHI4R7aWKTKRnHbkOnGUaM3xj3RQCz8fsF9vU6PjmD4101CeHzoOcqDJdtPW5t9TQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798742537;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=0l6OXukhITb//A/cTdtaNQY6CxIuiDEiqUg1azb57rU=;
	b=05cg9BIGXMJChGNfSm2UccSIMvAXEmVhi/GQmABG2LfvrThxH/ZmMsLe4rvgQ4KiwhTH
	 K+qZ+y4qqIfzpQu5FldhIC7AaAKCNooXzbxm5BxaYFzVw8bRel7WoG86O8DLiL6kitj7I
	 z2Glw4dm1eQULMu2UabWTQ1PacmI7JRztIYxqIDSmJGK7xbjhUjqExaTGfb1bKlB8VnD0
	 ifIHQq0Ju2HSeNJkFFI9ezTcA3E0l5AuJwStnTjuaOBj/hvnXoeTmnkA5V2qhBjE9E8uH
	 90piwXMVbi9p/jQSJtzZ+z+uY1QuDSo9UrlAjmMZ/pfi5OqcgdVAggCgS3eXEzMuvUw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=fHPmBARV;
	arc=none smtp.remote-ip=209.85.160.172
Received: from mail-qt1-f172.google.com (mail-qt1-f172.google.com [209.85.160.172])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BEFB9606A684
	for <selinux@vger.kernel.org>; Thu, 31 Dec 2026 18:42:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BEFB9606A684
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=fHPmBARV
Received: by mail-qt1-f172.google.com with SMTP id d75a77b69052e-55f5dd35dd8so83819471cf.2
        for <selinux@vger.kernel.org>; Thu, 31 Dec 2026 10:42:16 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798742536; x=1799347336; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=0l6OXukhITb//A/cTdtaNQY6CxIuiDEiqUg1azb57rU=;
        b=fHPmBARVJxcwMrfmxPw8EHqyCbykrQciyxHMuw6wIzzFJQK2bDV3bt6wK3wALGraGp
         g0QXuYeKXesdtaU766h6l9kJp+vdH8aD55oX4T+MvW56ESzdFPJKkyZWM863EwRa+05L
         cpAxJylmHaJe5wv2kEiK+Ba8WBnOVRlndvuqmfejE2kQ5kBzp1lsldB6PX7pQE1qiJAN
         WSPUIMMf8GljgnPaXZgY9mVcT2ouRadWnsNhny+QppKVZUHYF0lhOYwHSyUjkOIBhSKs
         dB2NbwAg73MAC+nDaIeKc668cNAuYU1W4tLAQT8H6EtCZf5iogUeqYjJBQ2bYPD9Bt/X
         Clzg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798742536; x=1799347336;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=0l6OXukhITb//A/cTdtaNQY6CxIuiDEiqUg1azb57rU=;
        b=w8j/OU0Q7lCoM1FB5v5XiSbXQ/h0HcpqVLEK6j1dtoNntO+izIMRB3CpC7Ig2L5Ziw
         Yibn9yroLB/cq9+ddvxM9zExIR6tmRPWbI3W7wVF2rw8TgQ3oG6+xoLNcWdbXBeLLcq0
         59ZcviAlqCulXSlHBTp8vJ2kaJ0ROrvSoT1ofCQMQL7MkUmn7YWo70NpRm+gitgcz9OV
         k3BTiJn+rC/M3Dc8ZQGLnN8D9jCka+zH4x0XSENqLJl6JeNKrvuTF90m0DN3xTPx69eV
         ucEfSYRo7ZUpQcxo0SrUXn3bxyjiONngQJigjdU3ijRkGEta/fJGWBXt4Qv790pibl07
         P5xA==
X-Gm-Message-State: AB4q+uGGZcnW0jOOdPGScVetrugnW8y0bS7lYGAQrv2xNOO9wZ7KEKur
	ZJmy83fTsofXbQDVT/yM/n+JvvEMFA/wXmFveakNgJK53YSZVSKLkEpqHroC/TwD
X-Gm-Gg: AZFdTZcW5OkAGpM0V+FNSaf4Pk8f8joI8GZlU5xYF1FF7w+77qw8IsvtJ51Qvuu8USS
	hMblA/g0rI5BEFHBTO4ombE6Yq7W1xGmQ4pJx/xhSZwF38NGYHIcz6zVzU/doe2SK3M8vKK3SXf
	5LM3xuFH1VIZ5EbCAsORBqeYbBKUZEsOzn9YmkbryU75k4doUsxKmtQsFfVtVFe1GpsyKJSTWKE
	JDkZAz9nyNQjDKjhDMi0v6il+Aib2VSiFflX9s/hzpE8v/qG+UGvNOiakCr6b2OpHuY/KKpkvAf
	IAnKYMmzz6hSwTucAlNLsO6ro8ptRwk65W4Ef9VunKlEq7Q3MMoEAJYmltBhspEgfsOb+wlecQd
	khhJoCV9Vfy5F//g6XBgCcLiA0Ho699pML8ZvTQeSS+1JOxDb7cDPDOO9U3Zmt8mOZr68vMVSXJ
	FHPrYSq5uyyXsfSoZ2fDb7Y/cXxQ8Lb9rOUIHZNLx7Y1NgEULNQNzDo8kvVyQ35fP1TpqC+K010
	dFh9h1eimmEblNdzOl+pY1ytBFR7Xs3IX5jBetJBFwoK2Aq/HiNO4kd01Zy+0Cr5LjAcsAMxqV7
	f+rjp3HbpeJFJoUdhBkwaxEueoyRHT0dxCdZAg2fRnXP1QPJUwF42xlCrcGmPxnzpZUujDMi2Sr
	8vct4LT5v8TtY5i8ZaNH0q068IUw7UBP2EXqMmnLBDciKC/I5TwRh9w5fBmtbzwd0YTU1Jtb37Q
	pat+zpyGdcOjVKsbEWxQwJtw/4A6p4+mjmOMC20CHlanKhQFu7lG6mnCl0TFugzCJFw2v6
X-Received: by 2002:ac8:5f0f:0:b0:560:81ea:b9f5 with SMTP id d75a77b69052e-5608f4866c7mr521986521cf.56.1798742535692;
        Thu, 31 Dec 2026 10:42:15 -0800 (PST)
Received: from fedora (ec2-52-70-167-183.compute-1.amazonaws.com. [52.70.167.183])
        by smtp.gmail.com with ESMTPSA id d75a77b69052e-5606a63b11dsm300041981cf.7.2026.12.31.10.42.15
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 31 Dec 2026 10:42:15 -0800 (PST)
From: Stephen Smalley <stephen.smalley.work@gmail.com>
To: selinux@vger.kernel.org
Cc: plautrba@redhat.com,
	omosnacek@gmail.com,
	jason@perfinion.com,
	jwcart2@gmail.com,
	cathy.hu@suse.com,
	Stephen Smalley <stephen.smalley.work@gmail.com>
Subject: [PATCH 2/5] libsepol: do not take an alias for its type when linking a module
Date: Thu, 31 Dec 2026 13:41:11 -0500
Message-ID: <20261231184115.536711-2-stephen.smalley.work@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261231184115.536711-1-stephen.smalley.work@gmail.com>
References: <20261231184115.536711-1-stephen.smalley.work@gmail.com>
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

checkmodule, until it resolved the alias itself, stored a typebounds
statement in an optional block that names the child by an alias

    optional {
        require { type app_t; type missing_parent_t; }
        typealias app_t alias app_alias_t;
        typebounds missing_parent_t app_alias_t;
    }

as an entry of that block with the name of the alias and the value of
the type.  When such a module is linked, type_copy_callback() looks the
name up in the base policy, finds the alias and makes its value the one
that the module's value of the type is mapped to.  The other blocks of
the module then require the alias in place of the type:

    typebounds_on_alias[3]'s optional requirements were not met:
    type/attribute app_alias_t

If the block with the bounds is disabled, as the one above is, they are
disabled with it.  semodule_link and semodule_expand succeed; a block
with "neverallow app_t secret_t:file write;" is dropped and the policy
keeps the rule that it forbids.  An enabled block that declares a type
with an alias and bounds it through the alias does not expand at all
("Type lookup failed for"); with this change the type is bounded.

Up to 3.12 only the blocks after the one with the bounds were affected.
Since commit 22fac401a46b ("libsepol: preserve base alias identity in
module requirements"), in 3.12.1, the requirements of all blocks are.

Write the map only while the global symbols of the module are copied.
They give every value of the module its place: type_copy_callback() for
the types and attributes, alias_copy_callback() for the aliases.  The
entries of a block have nothing to add to that.

A module that checkmodule compiles now has the entry under the name of
the type, so the test gives the entry the name of the alias by hand.

Reference: ANT-2026-H9B1QCVM
Fixes: e6def3e7486f ("Fix problem with bounds statements in optional blocks")
Signed-off-by: Stephen Smalley <stephen.smalley.work@gmail.com>
---
 libsepol/src/link.c                           |  9 +-
 .../alias-optional-module.conf                | 32 +++++++
 libsepol/tests/test-linker-bounds.c           | 91 +++++++++++++++++++
 3 files changed, 131 insertions(+), 1 deletion(-)
 create mode 100644 libsepol/tests/policies/test-linker-bounds/alias-optional-module.conf

diff --git a/libsepol/src/link.c b/libsepol/src/link.c
index b26024cb82d7..70563614d58f 100644
--- a/libsepol/src/link.c
+++ b/libsepol/src/link.c
@@ -530,7 +530,14 @@ static int type_copy_callback(hashtab_key_t key, hashtab_datum_t datum,
 		state->dest_decl->p_types.nprim++;
 	}
 
-	state->cur->map[SYM_TYPES][type->s.value - 1] = base_type->s.value;
+	/* The copy of the global symbols of the module has mapped every
+	 * value.  An entry of an avrule_decl may have the name of an alias
+	 * and the value of its type, which is how checkmodule stored the
+	 * bounds of a type that was named by an alias, and must not make
+	 * the alias of the type everywhere else in the module. */
+	if (state->dest_decl == NULL)
+		state->cur->map[SYM_TYPES][type->s.value - 1] =
+			base_type->s.value;
 	return 0;
 
 cleanup:
diff --git a/libsepol/tests/policies/test-linker-bounds/alias-optional-module.conf b/libsepol/tests/policies/test-linker-bounds/alias-optional-module.conf
new file mode 100644
index 000000000000..5395be6f78fd
--- /dev/null
+++ b/libsepol/tests/policies/test-linker-bounds/alias-optional-module.conf
@@ -0,0 +1,32 @@
+module bounds_alias_optional 1.0;
+
+require {
+	class file { read };
+}
+
+# Enabled: the base policy declares sys_isid.
+optional {
+	require {
+		type sys_isid;
+	}
+	type bounds_before_t;
+}
+
+# Disabled: nothing declares bounds_missing_t.
+optional {
+	require {
+		type sys_isid;
+		type bounds_missing_t;
+	}
+	typealias sys_isid alias bounds_shared_a;
+	typebounds bounds_missing_t bounds_shared_a;
+}
+
+# Enabled.
+optional {
+	require {
+		type sys_isid;
+	}
+	type bounds_after_t;
+	allow sys_isid self : file read;
+}
diff --git a/libsepol/tests/test-linker-bounds.c b/libsepol/tests/test-linker-bounds.c
index 8d34f3884240..289eee83b20e 100644
--- a/libsepol/tests/test-linker-bounds.c
+++ b/libsepol/tests/test-linker-bounds.c
@@ -2,6 +2,10 @@
 
 #include "helpers.h"
 
+#include <stdlib.h>
+#include <string.h>
+
+#include <sepol/policydb/avrule_block.h>
 #include <sepol/policydb/link.h>
 
 extern int mls;
@@ -79,6 +83,88 @@ static void test_linker_bounds_alias_child(void)
 	check_linked_bounds("alias-child-module.conf", 1);
 }
 
+static void destroy_local_type(hashtab_key_t key, hashtab_datum_t datum,
+			       void *args __attribute__((unused)))
+{
+	free(key);
+	type_datum_destroy(datum);
+	free(datum);
+}
+
+/*
+ * A module that checkmodule compiled before it resolved the alias itself
+ * has, for a typebounds statement in an optional block that names the
+ * child by an alias, an entry of that block with the name of the alias
+ * and the value of the type. Linking must not take the alias for the type
+ * in the other blocks of the module, which do not require the alias: a
+ * block whose requirements are met stays enabled and its rules keep the
+ * type.
+ */
+static void test_linker_bounds_alias_optional(void)
+{
+	policydb_t base, mod;
+	policydb_t *mods[] = { &mod };
+	avrule_block_t *block;
+	avrule_decl_t *decl = NULL;
+	type_datum_t *type, *local;
+	char *name;
+
+	if (test_load_policy(&base, POLICY_BASE, mls, "test-linker-bounds",
+			     "base.conf"))
+		CU_FAIL_FATAL("Failed to load base policy");
+	if (test_load_policy(&mod, POLICY_MOD, mls, "test-linker-bounds",
+			     "alias-optional-module.conf"))
+		CU_FAIL_FATAL("Failed to load module");
+
+	/* give the entry of the block with the bounds the name of the alias */
+	type = NULL;
+	for (block = mod.global; block != NULL && type == NULL;
+	     block = block->next) {
+		decl = block->branch_list;
+		type = hashtab_search(decl->p_types.table, "sys_isid");
+	}
+	CU_ASSERT_PTR_NOT_NULL_FATAL(type);
+	CU_ASSERT_NOT_EQUAL_FATAL(type->bounds, 0);
+	local = calloc(1, sizeof(*local));
+	name = strdup("bounds_shared_a");
+	CU_ASSERT_FATAL(local != NULL && name != NULL);
+	local->s.value = type->s.value;
+	local->primary = type->primary;
+	local->flavor = type->flavor;
+	local->flags = type->flags;
+	local->bounds = type->bounds;
+	CU_ASSERT_EQUAL_FATAL(hashtab_remove(decl->p_types.table,
+					     (hashtab_key_t) "sys_isid",
+					     destroy_local_type, NULL),
+			      0);
+	CU_ASSERT_EQUAL_FATAL(hashtab_insert(decl->p_types.table, name, local),
+			      0);
+
+	CU_ASSERT_EQUAL_FATAL(link_modules(NULL, &base, mods, 1, 0), 0);
+
+	decl = test_find_decl_by_sym(&base, SYM_TYPES, "bounds_before_t");
+	CU_ASSERT_PTR_NOT_NULL_FATAL(decl);
+	CU_ASSERT_EQUAL(decl->enabled, 1);
+
+	decl = test_find_decl_by_sym(&base, SYM_TYPES, "bounds_shared_a");
+	CU_ASSERT_PTR_NOT_NULL_FATAL(decl);
+	CU_ASSERT_EQUAL(decl->enabled, 0);
+
+	decl = test_find_decl_by_sym(&base, SYM_TYPES, "bounds_after_t");
+	CU_ASSERT_PTR_NOT_NULL_FATAL(decl);
+	CU_ASSERT_EQUAL(decl->enabled, 1);
+
+	/* the rule of the last block is one for the type */
+	type = hashtab_search(base.p_types.table, "sys_isid");
+	CU_ASSERT_PTR_NOT_NULL_FATAL(type);
+	CU_ASSERT_PTR_NOT_NULL_FATAL(decl->avrules);
+	CU_ASSERT(ebitmap_get_bit(&decl->avrules->stypes.types,
+				  type->s.value - 1));
+
+	policydb_destroy(&base);
+	policydb_destroy(&mod);
+}
+
 int linker_bounds_add_tests(CU_pSuite suite)
 {
 	if (NULL == CU_add_test(suite, "linker_bounds_alias_parent",
@@ -91,5 +177,10 @@ int linker_bounds_add_tests(CU_pSuite suite)
 		CU_cleanup_registry();
 		return CU_get_error();
 	}
+	if (NULL == CU_add_test(suite, "linker_bounds_alias_optional",
+				test_linker_bounds_alias_optional)) {
+		CU_cleanup_registry();
+		return CU_get_error();
+	}
 	return 0;
 }
-- 
2.56.1

