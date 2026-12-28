Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.222.174
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798492106;
	b=JpjHLvO/fssiyCjA9c7GFvsYRDLEvomFfrI67BRZEzL+MNbKrdlOwk7VszibmsAIMpZR
	 LHzsRDBOVp7twKu0VpILYD0kQ41j7Dg3oo5cIkINd3jc+ZuQQDqly2UYHTKpVqtNSSl8a
	 xuUEj332gahuvu/rSmCH4JsKzxXhY0XSU+7iu3+b1HpS4lRsHYwefMRsILmjtsXxovhNm
	 Zi6zFe/BHo2shxWWU6WOu481PUhDhGjxp/Fd77rWlijAG5I1eelpyxxq4aHpOJpkd/U+I
	 6VwXgFom38CD6zY5JR9ufdq/ZqphB/wCj09Kp5syqDz4lSi7N8Da9aTIpIGh45ZnnzA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798492106;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=X1ah2MCtNhAXGQARP/A4LaZ5oSDVcoYiy9W0mcq82f0=;
	b=ofc2axWFgjNPRvvxuasajUbzXzTHo7tVZ4nDJS3jbOZ4LJQNcHh64JUgYwnVdQo199AI
	 bq5GRF15YBbgItTdzAEHraxgitNzOovWm1buZfJ2hRxJib0hi6XmySmTnPU1GRzyCTnx/
	 5ARdw3O4c8BkH8XxLgk6xMPDum1xbw0AA76Wmh+0/XkJ2Mj8fj0hWtnMLDSkMz1oExlAi
	 xWD6DbkMQ4h30WAU5VyJwjd7VUuhloVwQX5A4rCk/hg7nVDipRN4+jSZXZP/Hpho0dqco
	 YFdPnoaMR+Vwkp8lbkqOt02JhX26GYkdXVj2PNb0J2u0ouKsHgf2lRkCeP2RZTZ0Ddg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=eOIAVjYl;
	arc=none smtp.remote-ip=209.85.222.174
Received: from mail-qk1-f174.google.com (mail-qk1-f174.google.com [209.85.222.174])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 45AB3606A682
	for <selinux@vger.kernel.org>; Mon, 28 Dec 2026 21:08:26 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 45AB3606A682
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=eOIAVjYl
Received: by mail-qk1-f174.google.com with SMTP id af79cd13be357-94b0361b7cfso551629385a.3
        for <selinux@vger.kernel.org>; Mon, 28 Dec 2026 13:08:26 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798492105; x=1799096905; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=X1ah2MCtNhAXGQARP/A4LaZ5oSDVcoYiy9W0mcq82f0=;
        b=eOIAVjYlJ42kHTD19QldXT7K62J2OG29Yzm40TU6R4sCh71vIBGOZTx15iTT2cvDPf
         jskCgBy+c/0SkmUeaTG3TXfscj6Kd7PgsXXwcA6GBQeo5Hpc5dDFH0ua8SwZNGI6+TBL
         njQPXxM/OpF0MSSQSPtKE22DsqA3CPV+aeFSP9N3ajJYVMuPyLL2LPOUDLd1t3VMXC6r
         1skfjtyolILT2fev+1FLNMVsngngABsBPdhGZS2EVjb3YX0pMSEBC+W3Ck+kDYsxK7PP
         efOdevwYalW1H8g6/OBzcuI5oKjNJzWGmQZld/myaP2IJIhhUvkG3UGFZ/J3STFFWcVg
         iYPA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798492105; x=1799096905;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=X1ah2MCtNhAXGQARP/A4LaZ5oSDVcoYiy9W0mcq82f0=;
        b=IwZGNw6pfs7s4o1sbXhdLiAaHlUuIip1GcJi1+uKmnxfK84sKZy3Dn8S2cSBW2sR+A
         AVUkrHpcIjNpPAetMMjWlPBQysBb8ITFXqoNYVqOYYUjViWsxV9yv2ctL2cvN+S5HaeW
         xNeqW/abpmLBd6C7ccsn+OkZPnreGonixXWEHKxYxmCtzx4diSZQn5oD2Zef0kAjrY5n
         mGw5J61sQnof3hbfkcrbPMILLxyTLZLbx/gE/QH0m9zYJoiJs4/MGVWIVHpI7ifm8Ywr
         OmeFxRee4+Ax91Si5jh8PY/9IrE1lRIKfeVGgB8OZlA7YEeQ1LKKCheWE11amLGmCDP6
         grbA==
X-Gm-Message-State: AB4q+uE8AzP5wfgzc5pH0uVFr/HzUE7++EvnJiwFdzTPCGuh0tOsp+i+
	c9anFToxq0h8TacAR1/KzOyC6bgx0823Smzl4qNdNUzaghcs3BpsRqzz3NytXTqG
X-Gm-Gg: AZFdTZfONP3MpcKPGi1EzmaheMFlqiOk/bzK/nMBY+KYy8NyM43EMCtfgQvuJsvi1kv
	rG03f3CMNLDtHnNjkP9zOEU5jLKr+YDzSBpy89UN0/wh+L1y0bVL8jjGrEvgtrebp1WebplviUT
	erkxORVnaXWW6KYk+AhnivNyICbhnjG6aj+x+Q506oEh5xCotEISaDP8RzpTsBufTTB2LEnx3OP
	I3kmpgqo/U8D3wm3/ispQxdLlTkYznnrMwXZZByQ+hy6UrRf/gEo1KpbOtagFmSnimUDsvgm9Ti
	FiuAWwfzFcYmEul+zIYOwWp1y1vZOf6p3uuo/4uETuxps8UOPttmU4mzVxmvz0GYmw3L8MNkN/a
	MPaRFbATUId9857E+Ypaly1T4x2oP4SHJ+e/Yw/E3ruPdif6y6BfRjfKMRE7N7rsfn+LS3mbr39
	0pkIsjmLfLGeV2iZRAelfadrUvzsPE9IuquCQwMkrg7Z7KUQpd3HHyW1sSO7VitTP4ye2bUmDay
	wgee5DAR3PP0f9+rcAZ4jaSKHpEBQjpfuBhZgrfBYgTh1jbCyjMvcfGvC3rdOEK3Khgcd7iiEo0
	IesMWjIu2LNV1Wi4PQYbf+yHWawojl5QtvkPmfZwJ+xy/2X9q672X6ADfEFjtRzdkym/85L7V3p
	FQAWLlZ3dEcF9swOSHi/LlnVla1Hee5Q3Y87bPnr4E7BmrpE+KLSgSSzeHaDjimD36M800ZTHi3
	wYTdpEq/6KAzEqjxlYjv19JSYVYu9JTDgfm2QCO0Ei9XBX0HF8ZB42BKGR5slPleFkPPuU
X-Received: by 2002:a05:620a:2a12:b0:93e:84e5:3c66 with SMTP id af79cd13be357-9562ad8df78mr3758879585a.40.1798492105107;
        Mon, 28 Dec 2026 13:08:25 -0800 (PST)
Received: from fedora (ec2-52-70-167-183.compute-1.amazonaws.com. [52.70.167.183])
        by smtp.gmail.com with ESMTPSA id af79cd13be357-951df9f7de6sm2206175685a.26.2026.12.28.13.08.24
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 28 Dec 2026 13:08:24 -0800 (PST)
From: Stephen Smalley <stephen.smalley.work@gmail.com>
To: selinux@vger.kernel.org
Cc: plautrba@redhat.com,
	omosnacek@gmail.com,
	jason@perfinion.com,
	jwcart2@gmail.com,
	cathy.hu@suse.com,
	Stephen Smalley <stephen.smalley.work@gmail.com>
Subject: [PATCH 125/423] libsepol: link the bounds of a type whose parent is named by an alias
Date: Mon, 28 Dec 2026 16:01:16 -0500
Message-ID: <20261228210648.3758819-125-stephen.smalley.work@gmail.com>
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

An alias that a module requires before it declares it keeps a value of
its own in the module:

    optional {
        require { type httpd_t; }
        allow httpd_t self : file read;
    }
    type webserver_t;
    typealias webserver_t alias httpd_t;
    type worker_t;
    typebounds httpd_t worker_t;
    allow worker_t secret_t : file write;

copy_identifiers() copies the bounds of the types before it maps the
aliases, so the value of httpd_t is not mapped yet when the bound of
worker_t is translated, and worker_t is linked without a bound.  With
semodule_link and semodule_expand, the policy above is built without a
message and without the typebounds statement, where the same module
with "typebounds webserver_t worker_t" is refused:

    libsepol.bounds_report: Child type worker_t exceeds bounds of parent webserver_t in the following rules:

Map the aliases first, as expand_module() does.  With that order the
alias of a bounded type is found in the linked policy, and a module in
which the alias has the bound, as checkmodule wrote it for a type that
was named by an alias, would set the bound on the alias, where nothing
reads it: look up the type of the alias instead.  Fail the link when
the parent of a bound has no mapping, so that a bound is never dropped
silently.

Reference: ANT-2026-Q7VU6WIX
Fixes: 859857def94b ("libsepol: Remove unnecessary copying of declarations from link.c")
Signed-off-by: Stephen Smalley <stephen.smalley.work@gmail.com>
---
 libsepol/src/link.c                           | 24 ++++-
 libsepol/tests/libsepol-tests.c               |  2 +
 .../alias-child-module.conf                   | 12 +++
 .../alias-parent-module.conf                  | 20 ++++
 .../policies/test-linker-bounds/base.conf     | 24 +++++
 libsepol/tests/test-linker-bounds.c           | 95 +++++++++++++++++++
 libsepol/tests/test-linker-bounds.h           | 10 ++
 7 files changed, 182 insertions(+), 5 deletions(-)
 create mode 100644 libsepol/tests/policies/test-linker-bounds/alias-child-module.conf
 create mode 100644 libsepol/tests/policies/test-linker-bounds/alias-parent-module.conf
 create mode 100644 libsepol/tests/policies/test-linker-bounds/base.conf
 create mode 100644 libsepol/tests/test-linker-bounds.c
 create mode 100644 libsepol/tests/test-linker-bounds.h

diff --git a/libsepol/src/link.c b/libsepol/src/link.c
index eb776a7fdc85..41157c755d2b 100644
--- a/libsepol/src/link.c
+++ b/libsepol/src/link.c
@@ -777,6 +777,7 @@ static int (*const copy_callback_f[SYM_NUM])(
 static int type_bounds_copy_callback(hashtab_key_t key, hashtab_datum_t datum,
 				     void *data)
 {
+	char *id = key;
 	link_state_t *state = (link_state_t *)data;
 	type_datum_t *type = (type_datum_t *)datum;
 	type_datum_t *dest;
@@ -786,20 +787,31 @@ static int type_bounds_copy_callback(hashtab_key_t key, hashtab_datum_t datum,
 	if (!type->bounds)
 		return 0;
 
+	/* the boundary of an alias is the boundary of its primary type */
+	if (type->flavor == TYPE_ALIAS)
+		id = state->cur->policy->p_type_val_to_name[type->primary - 1];
+	else if (type->flavor == TYPE_TYPE && !type->primary)
+		id = state->cur->policy->p_type_val_to_name[type->s.value - 1];
+
 	if (state->dest_decl == NULL)
 		type_tab = state->base->p_types.table;
 	else
 		type_tab = state->dest_decl->p_types.table;
 
 	bounds_val = state->cur->map[SYM_TYPES][type->bounds - 1];
+	if (!bounds_val) {
+		ERR(state->handle, "No mapping for the boundary of type %s",
+		    id);
+		return -1;
+	}
 
-	dest = hashtab_search(type_tab, key);
+	dest = hashtab_search(type_tab, id);
 	if (!dest) {
-		ERR(state->handle, "Type lookup failed for %s", (char *)key);
+		ERR(state->handle, "Type lookup failed for %s", id);
 		return -1;
 	}
 	if (dest->bounds != 0 && dest->bounds != bounds_val) {
-		ERR(state->handle, "Inconsistent boundary for %s", (char *)key);
+		ERR(state->handle, "Inconsistent boundary for %s", id);
 		return -1;
 	}
 	dest->bounds = bounds_val;
@@ -1618,11 +1630,13 @@ static int copy_identifiers(link_state_t *state, symtab_t *src_symtab,
 		}
 	}
 
-	if (hashtab_map(src_symtab[SYM_TYPES].table, type_bounds_copy_callback,
+	/* the aliases have to be mapped before the boundaries are copied,
+	 * because a boundary may name its parent type by an alias */
+	if (hashtab_map(src_symtab[SYM_TYPES].table, alias_copy_callback,
 			state))
 		return -1;
 
-	if (hashtab_map(src_symtab[SYM_TYPES].table, alias_copy_callback,
+	if (hashtab_map(src_symtab[SYM_TYPES].table, type_bounds_copy_callback,
 			state))
 		return -1;
 
diff --git a/libsepol/tests/libsepol-tests.c b/libsepol/tests/libsepol-tests.c
index b90fcf4e36f3..d2959f1b3c1c 100644
--- a/libsepol/tests/libsepol-tests.c
+++ b/libsepol/tests/libsepol-tests.c
@@ -22,6 +22,7 @@
 #include "test-cond-normalize.h"
 #include "test-ebitmap.h"
 #include "test-linker.h"
+#include "test-linker-bounds.h"
 #include "test-cil-netifcon.h"
 #include "test-cil-policy-conf.h"
 #include "test-cil-order.h"
@@ -94,6 +95,7 @@ static bool do_tests(int interactive, int verbose)
 	DECLARE_SUITE(cond);
 	DECLARE_SUITE(cond_normalize);
 	DECLARE_SUITE(linker);
+	DECLARE_SUITE(linker_bounds);
 	DECLARE_SUITE(cil_netifcon);
 	DECLARE_SUITE(cil_policy_conf);
 	DECLARE_SUITE(cil_order);
diff --git a/libsepol/tests/policies/test-linker-bounds/alias-child-module.conf b/libsepol/tests/policies/test-linker-bounds/alias-child-module.conf
new file mode 100644
index 000000000000..e023c3df61e6
--- /dev/null
+++ b/libsepol/tests/policies/test-linker-bounds/alias-child-module.conf
@@ -0,0 +1,12 @@
+module bounds_alias_child 1.0;
+
+require {
+	class file { read };
+}
+
+type bounds_parent_t;
+
+# The child is named by its alias.
+type bounds_child_t;
+typealias bounds_child_t alias bounds_alias_t;
+typebounds bounds_parent_t bounds_alias_t;
diff --git a/libsepol/tests/policies/test-linker-bounds/alias-parent-module.conf b/libsepol/tests/policies/test-linker-bounds/alias-parent-module.conf
new file mode 100644
index 000000000000..4b9548f69c47
--- /dev/null
+++ b/libsepol/tests/policies/test-linker-bounds/alias-parent-module.conf
@@ -0,0 +1,20 @@
+module bounds_alias_parent 1.0;
+
+require {
+	class file { read };
+}
+
+# Requiring the alias before it is declared gives it a value of its own.
+optional {
+	require {
+		type bounds_alias_t;
+	}
+	allow bounds_alias_t self : file read;
+}
+
+type bounds_parent_t;
+typealias bounds_parent_t alias bounds_alias_t;
+
+# The parent is named by its alias.
+type bounds_child_t;
+typebounds bounds_alias_t bounds_child_t;
diff --git a/libsepol/tests/policies/test-linker-bounds/base.conf b/libsepol/tests/policies/test-linker-bounds/base.conf
new file mode 100644
index 000000000000..f5164605e3ea
--- /dev/null
+++ b/libsepol/tests/policies/test-linker-bounds/base.conf
@@ -0,0 +1,24 @@
+class process
+class file
+
+sid kernel
+
+class process { fork }
+class file { read }
+
+ifdef(`enable_mls',`
+sensitivity s0;
+dominance { s0 }
+category c0;
+level s0:c0;
+
+mlsconstrain file { read } ( h1 dom h2 );
+')
+
+type sys_isid;
+allow sys_isid self : process fork;
+
+role sys_role;
+role sys_role types sys_isid;
+gen_user(sys_user,, sys_role, s0, s0 - s0:c0)
+sid kernel gen_context(sys_user:sys_role:sys_isid, s0)
diff --git a/libsepol/tests/test-linker-bounds.c b/libsepol/tests/test-linker-bounds.c
new file mode 100644
index 000000000000..8d34f3884240
--- /dev/null
+++ b/libsepol/tests/test-linker-bounds.c
@@ -0,0 +1,95 @@
+#include "test-linker-bounds.h"
+
+#include "helpers.h"
+
+#include <sepol/policydb/link.h>
+
+extern int mls;
+
+int linker_bounds_test_init(void)
+{
+	return 0;
+}
+
+int linker_bounds_test_cleanup(void)
+{
+	return 0;
+}
+
+/*
+ * Link the module into the base policy and check that bounds_child_t is
+ * bounded by bounds_parent_t afterwards. With on_alias, the module has
+ * the bound in the entry of the alias of the child, which is where
+ * checkmodule put the bound of a type that was named by an alias before
+ * it resolved the alias itself.
+ */
+static void check_linked_bounds(const char *module, int on_alias)
+{
+	policydb_t base, mod;
+	policydb_t *mods[] = { &mod };
+	type_datum_t *parent, *child, *alias;
+
+	if (test_load_policy(&base, POLICY_BASE, mls, "test-linker-bounds",
+			     "base.conf"))
+		CU_FAIL_FATAL("Failed to load base policy");
+	if (test_load_policy(&mod, POLICY_MOD, mls, "test-linker-bounds",
+			     module))
+		CU_FAIL_FATAL("Failed to load module");
+
+	if (on_alias) {
+		child = hashtab_search(mod.p_types.table, "bounds_child_t");
+		CU_ASSERT_PTR_NOT_NULL_FATAL(child);
+		alias = hashtab_search(mod.p_types.table, "bounds_alias_t");
+		CU_ASSERT_PTR_NOT_NULL_FATAL(alias);
+		CU_ASSERT_NOT_EQUAL_FATAL(child->bounds, 0);
+		alias->bounds = child->bounds;
+		child->bounds = 0;
+	}
+
+	CU_ASSERT_EQUAL_FATAL(link_modules(NULL, &base, mods, 1, 0), 0);
+
+	parent = hashtab_search(base.p_types.table, "bounds_parent_t");
+	CU_ASSERT_PTR_NOT_NULL_FATAL(parent);
+	child = hashtab_search(base.p_types.table, "bounds_child_t");
+	CU_ASSERT_PTR_NOT_NULL_FATAL(child);
+
+	CU_ASSERT_EQUAL(child->bounds, parent->s.value);
+
+	policydb_destroy(&base);
+	policydb_destroy(&mod);
+}
+
+/*
+ * An alias that a module requires before it declares it has a value of
+ * its own. A typebounds statement that names the parent by such an alias
+ * is not lost when the module is linked.
+ */
+static void test_linker_bounds_alias_parent(void)
+{
+	check_linked_bounds("alias-parent-module.conf", 0);
+}
+
+/*
+ * A typebounds statement that names the child by an alias bounds the
+ * type of that alias, wherever the module has the bound.
+ */
+static void test_linker_bounds_alias_child(void)
+{
+	check_linked_bounds("alias-child-module.conf", 0);
+	check_linked_bounds("alias-child-module.conf", 1);
+}
+
+int linker_bounds_add_tests(CU_pSuite suite)
+{
+	if (NULL == CU_add_test(suite, "linker_bounds_alias_parent",
+				test_linker_bounds_alias_parent)) {
+		CU_cleanup_registry();
+		return CU_get_error();
+	}
+	if (NULL == CU_add_test(suite, "linker_bounds_alias_child",
+				test_linker_bounds_alias_child)) {
+		CU_cleanup_registry();
+		return CU_get_error();
+	}
+	return 0;
+}
diff --git a/libsepol/tests/test-linker-bounds.h b/libsepol/tests/test-linker-bounds.h
new file mode 100644
index 000000000000..72a622e963e1
--- /dev/null
+++ b/libsepol/tests/test-linker-bounds.h
@@ -0,0 +1,10 @@
+#ifndef TEST_LINKER_BOUNDS_H__
+#define TEST_LINKER_BOUNDS_H__
+
+#include <CUnit/Basic.h>
+
+int linker_bounds_test_init(void);
+int linker_bounds_test_cleanup(void);
+int linker_bounds_add_tests(CU_pSuite suite);
+
+#endif
-- 
2.56.1

