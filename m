Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.222.171
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796663619;
	b=h0M2IrwCSg1uSfMSAIgIL4+kwHRBOxiyUvshhPGyanrOHWbtlH8Y15cManE5+q/Tjwsy
	 AHZkAkAB/6DJ7hrriqe5K6EcsOG3x7E3W3Jy9Z631SOq0yPCTLVXo5SCASDjz1712nl15
	 4bmlfzHvIlslgaevqLptPkT6oCHA/MPvJOoCBU8CBdK/wMAiy4wCSbuB78AFcXg26wJSu
	 1P2nhpXJd9qSnTBeVXBTFxKsUSoPZexCSkCd/duLTb954YKxtRhtCS1ArhcTX7H7NwtmP
	 AXS7ZJ76veG+brBiPLWGligYKFye7/BUg4ivrSd1OYItGvPlmYgjSCr9TgIsNvhj37A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796663619;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=H+42TN3EOWIuz21JlpHcl3zOsdUqBjNV7PlY2pIMxeA=;
	b=4tlJWrRkI9cFjPcixLBk0zi3Ius7eDqcccrMaa2a0ovTD53KLolXTF0ZKVcNb6dO8HZ9
	 VKO9qjT1faPTJTFmqhe45MMuEgpDNxQxAKEq5kTJ+2f8WEWqv9u4mY4HVM5Bu3k/as2xN
	 WImrv9V+Md1JZx/uYEc589ua3QMObydqiPo0QtLXAvaJ/bDPJAIWkvqL7AvXEw67RZ6Qg
	 +eAoMtp5nxWD0POqtYLlFR+kX+3XF/f0Y4yl76FunH4xXb24vxYTKVdGHuNT09XmjT6bT
	 XCOhNPu+9kR1zwXIQQAJlb0xGoqkaRmUFKWgkbXlvexL5OgvgK+z4mzis1DxbvK1PMw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="fWISn1/h";
	arc=none smtp.remote-ip=209.85.222.171
Received: from mail-qk1-f171.google.com (mail-qk1-f171.google.com [209.85.222.171])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 31D44606A31D
	for <selinux@vger.kernel.org>; Mon,  7 Dec 2026 17:13:39 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 31D44606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=fWISn1/h
Received: by mail-qk1-f171.google.com with SMTP id af79cd13be357-949680e6d83so316136785a.3
        for <selinux@vger.kernel.org>; Mon, 07 Dec 2026 09:13:39 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796663618; x=1797268418; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=H+42TN3EOWIuz21JlpHcl3zOsdUqBjNV7PlY2pIMxeA=;
        b=fWISn1/h4AU0e2O8uEwglZabg1pGac4JtKgpif6j9RzWSxX/6yi1to9hjYcxYZR1eW
         F1V3IPSf/AYNmS5d1w7Xz0t/tZYNooMHJM4ansSZTwhLRGQqhLP24UHpNTvzw7UZ52+p
         6m5aZRSOinSTKUSXqFkzbaJNEMZHRiymRP5uTOq0nBZBNEH2KOGb3ZC5jBd3teMweIB+
         nSMS3WEATmiA7UlOOjgMnNmh/TgnadVQTYC+x5WDoFP6yCfYJUMWU+Xk3hrdEkXu4AyE
         PX+DlOhXNRDf46y01DMRJn5yFnjHsgO9jOdbqrXpNfRgsS+RKtkbMXtqTvDlpxtjDDkh
         3BPQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796663618; x=1797268418;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=H+42TN3EOWIuz21JlpHcl3zOsdUqBjNV7PlY2pIMxeA=;
        b=QEXuGI+uD54IZ2Fx392m3XqjE4iqjhfSvumy2fXzJOJQKtlgeSi7Xq6kX32zKR7eSX
         sTFeqdE7U8c2iW7JSMGCdNbE/ycQTeEXY1EqMNz9nLt07ak57bHWOOOzF/qrRruKEJhE
         jGlvc12yaIHFWWU3OajLHQGbCgCTEJ7oJDvUv33UdKvXZ0Lg33U3PUVkRCmlUFuWyIE/
         dHlmDGEJHgYpt7zPwhe+f4cx8PrThC4Y0d9aVX1xKrgMXd2ONh9A4zNsQrIz60IVcC78
         KHOhQqw2zN0ts6ZKPSJ2cs23oN3ck46Rl420h3rgTh20cfd8zqsVpjZ39Um0cyT47W1M
         HSMA==
X-Gm-Message-State: APuU4Z/E+MgL+xXWLpRm90gcZQAktFy4b5DINjh5oPcR3g6xkNIUuKj+
	a+8yEfZS53b7+ZqMGotF8LyMhGULEiczohdaiEJUkkg2wx2CqzQ1ADJqJSZjtkD/
X-Gm-Gg: AZFdTZeYj1172DIA8ot5nbFh5Mtbxfy0U3CTvWl7uXR5RaG2cx1ShhU97N/ecyNtEOh
	pytFUlx49pHddIwAdg8yiAlKJaq13qBTGicSdvOHcumw70bIpxgrY980eeGXVxNmHhShWuWoWUd
	MQY4KY9RTI2MAdTxhyKF6K2FxoH56Kq0PFgxdWbLx+VmPtT/1JPP2bZ89jVIEu2UJNLaMNnF9eL
	37R9TnDOPKvgOYerJ2FI/OqPWR+j+2V+lI9iVfaCpJKyyYq0WQUcIrqolJXhu2W7WJcYc03sR1o
	NsAPtjSnUnkzLW8W3xU3b9nbDwCwzCW+CQqek/jQGtAPApfXXL4LdgqBgJ+CjU6YSbn5BstVCPH
	igixeuEFiep6N7SWXTZeGrY6hCmpF1G5rT3YKAazL0EnHTztZmKx01340WTeZyTQZGCFFM6ylVF
	CYn8jt/oEPzcbS38+BUGiEWcJPicZxtwE0HM0ii4ULedvOXbLU5fjL3ANAluWc6dvEAGH4pp6gl
	8017wbwwY9XlftZo4S9p7CZHxlO5opSAaiqZVbHKnv2zlBb7CGLBKLTS6cZDUKSw0YFNb+Qr65q
	P1tk0v3sogbM36hV1HMuOvggHTYfNK32KgF7eEfW6cyMGBDjagOIr6e3sNSKohCy104fhMOAErG
	1ETp7RYOvPySZ1YuxTMJ0gweQyUjHzZ+St5j8Drk7CAc7glbukmXzB+mKaEct8PrJWr6FbCsOMj
	C3ceDLKuI8o6dyKrgZ9PAeDGt5gJrZix3s/ZVA7hE+k4z8FA==
X-Received: by 2002:a05:620a:1729:b0:949:5db7:b328 with SMTP id af79cd13be357-94a82ae80b0mr1602694285a.32.1796663618161;
        Mon, 07 Dec 2026 09:13:38 -0800 (PST)
Received: from fedora (ec2-52-70-167-183.compute-1.amazonaws.com. [52.70.167.183])
        by smtp.gmail.com with ESMTPSA id af79cd13be357-94a7f4a379asm980839085a.19.2026.12.07.09.13.37
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 09:13:37 -0800 (PST)
From: Stephen Smalley <stephen.smalley.work@gmail.com>
To: selinux@vger.kernel.org
Cc: plautrba@redhat.com,
	omosnacek@gmail.com,
	jason@perfinion.com,
	jwcart2@gmail.com,
	cahu@suse.de,
	vmojzis@redhat.com,
	Stephen Smalley <stephen.smalley.work@gmail.com>
Subject: [PATCH 3/4] libsepol: omit aliases declared in disabled blocks
Date: Mon,  7 Dec 2026 12:13:13 -0500
Message-ID: <20261207171314.9853-3-stephen.smalley.work@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261207171314.9853-1-stephen.smalley.work@gmail.com>
References: <20261207171314.9853-1-stephen.smalley.work@gmail.com>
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

Reference: ANT-2026-9T48X7VT
Signed-off-by: Stephen Smalley <stephen.smalley.work@gmail.com>
---
 libsepol/src/expand.c                         | 27 +++++++-
 .../test-expander/alias-optional-base.conf    | 61 +++++++++++++++++++
 .../test-expander/alias-optional-module.conf  | 24 ++++++++
 libsepol/tests/test-expander-alias.c          | 61 +++++++++++++++++++
 libsepol/tests/test-expander-alias.h          |  6 ++
 libsepol/tests/test-expander.c                |  6 ++
 6 files changed, 184 insertions(+), 1 deletion(-)
 create mode 100644 libsepol/tests/policies/test-expander/alias-optional-base.conf
 create mode 100644 libsepol/tests/policies/test-expander/alias-optional-module.conf
 create mode 100644 libsepol/tests/test-expander-alias.c
 create mode 100644 libsepol/tests/test-expander-alias.h

diff --git a/libsepol/src/expand.c b/libsepol/src/expand.c
index 268fd5b8..0d76794c 100644
--- a/libsepol/src/expand.c
+++ b/libsepol/src/expand.c
@@ -746,7 +746,9 @@ static int alias_copy_callback(hashtab_key_t key, hashtab_datum_t datum,
 	char *id, *new_id;
 	type_datum_t *alias, *new_alias;
 	expand_state_t *state;
-	uint32_t prival;
+	const scope_datum_t *scope;
+	const avrule_decl_t *decl;
+	uint32_t prival, decl_id, i;
 
 	id = (char *)key;
 	alias = (type_datum_t *)datum;
@@ -772,6 +774,29 @@ static int alias_copy_callback(hashtab_key_t key, hashtab_datum_t datum,
 		return 0;
 	}
 
+	if (!is_id_enabled(id, state->base, SYM_TYPES)) {
+		/* The block declaring the alias has to be enabled as well. It
+		 * records the alias under the value of the primary, which is
+		 * not where is_id_enabled() looks for an alias that has a
+		 * value of its own, so search the declaring blocks here. */
+		scope = hashtab_search(state->base->p_types_scope.table, id);
+		if (alias->flavor != TYPE_ALIAS || !scope ||
+		    scope->scope != SCOPE_DECL)
+			return 0;
+		for (i = 0; i < scope->decl_ids_len; i++) {
+			decl_id = scope->decl_ids[i];
+			decl = state->base->decl_val_to_struct[decl_id - 1];
+			if (decl && decl->enabled &&
+			    ebitmap_get_bit(&decl->declared.p_types_scope,
+					    prival - 1))
+				break;
+		}
+		if (i == scope->decl_ids_len) {
+			/* identifier's scope is not enabled */
+			return 0;
+		}
+	}
+
 	if (state->typemap[prival - 1] == 0) {
 		/* The primary is another alias that has yet to be copied.
 		 * Skip this alias for now and come back to it later. */
diff --git a/libsepol/tests/policies/test-expander/alias-optional-base.conf b/libsepol/tests/policies/test-expander/alias-optional-base.conf
new file mode 100644
index 00000000..8a195b3d
--- /dev/null
+++ b/libsepol/tests/policies/test-expander/alias-optional-base.conf
@@ -0,0 +1,61 @@
+class process
+class file
+
+sid kernel
+
+class process { fork }
+class file { read write }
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
+type alias_opt_t;
+type sys_isid;
+allow sys_isid self : process fork;
+allow sys_isid alias_opt_t : file read;
+
+# These aliases are required before they are declared below, which gives
+# them a value of their own.
+optional {
+	require {
+		type alias_opt_late_enabled_a;
+	}
+	allow sys_isid alias_opt_late_enabled_a : file write;
+}
+optional {
+	require {
+		type alias_opt_late_disabled_a;
+	}
+	allow sys_isid alias_opt_late_disabled_a : file write;
+}
+
+# Enabled, the aliases must be expanded.
+optional {
+	require {
+		class file { read };
+	}
+	typealias alias_opt_t alias alias_opt_enabled_a;
+	typealias alias_opt_t alias alias_opt_late_enabled_a;
+}
+
+# Disabled, alias_opt_missing_t is declared nowhere: neither the type nor the
+# aliases may be expanded.
+optional {
+	require {
+		type alias_opt_missing_t;
+	}
+	type alias_opt_gone_t;
+	typealias alias_opt_t alias alias_opt_disabled_a;
+	typealias alias_opt_t alias alias_opt_late_disabled_a;
+}
+
+role sys_role;
+role sys_role types { sys_isid alias_opt_t };
+gen_user(sys_user,, sys_role, s0, s0 - s0:c0)
+sid kernel gen_context(sys_user:sys_role:sys_isid, s0)
diff --git a/libsepol/tests/policies/test-expander/alias-optional-module.conf b/libsepol/tests/policies/test-expander/alias-optional-module.conf
new file mode 100644
index 00000000..f74165fa
--- /dev/null
+++ b/libsepol/tests/policies/test-expander/alias-optional-module.conf
@@ -0,0 +1,24 @@
+module alias_optional 1.0;
+
+require {
+	type alias_opt_t;
+	class file { read };
+}
+
+typealias alias_opt_t alias alias_opt_mod_global_a;
+
+# Enabled, the alias must be expanded.
+optional {
+	require {
+		class file { write };
+	}
+	typealias alias_opt_t alias alias_opt_mod_enabled_a;
+}
+
+# Disabled, alias_opt_missing_t is declared nowhere.
+optional {
+	require {
+		type alias_opt_missing_t;
+	}
+	typealias alias_opt_t alias alias_opt_mod_disabled_a;
+}
diff --git a/libsepol/tests/test-expander-alias.c b/libsepol/tests/test-expander-alias.c
new file mode 100644
index 00000000..8f4ca10c
--- /dev/null
+++ b/libsepol/tests/test-expander-alias.c
@@ -0,0 +1,61 @@
+#include "test-expander-alias.h"
+#include "test-common.h"
+#include "helpers.h"
+
+#include <sepol/policydb/policydb.h>
+#include <sepol/policydb/expand.h>
+#include <sepol/policydb/link.h>
+#include <CUnit/Basic.h>
+
+extern int mls;
+
+/*
+ * An alias is only expanded if the block declaring it is enabled, like a
+ * type. This has to hold for the aliases of the base, which share the value
+ * of their primary, as well as for the ones that have a value of their own:
+ * those required before their declaration and those of a linked module.
+ */
+void test_expander_alias_optional(void)
+{
+	const char *const enabled[] = { "alias_opt_enabled_a",
+					"alias_opt_late_enabled_a",
+					"alias_opt_mod_global_a",
+					"alias_opt_mod_enabled_a" };
+	const char *const disabled[] = { "alias_opt_gone_t",
+					 "alias_opt_disabled_a",
+					 "alias_opt_late_disabled_a",
+					 "alias_opt_mod_disabled_a" };
+	policydb_t base, mod, expanded;
+	policydb_t *mods[] = { &mod };
+	const type_datum_t *type;
+	unsigned int i;
+
+	if (test_load_policy(&base, POLICY_BASE, mls, "test-expander",
+			     "alias-optional-base.conf"))
+		CU_FAIL_FATAL("Failed to load base policy");
+
+	if (test_load_policy(&mod, POLICY_MOD, mls, "test-expander",
+			     "alias-optional-module.conf"))
+		CU_FAIL_FATAL("Failed to load module");
+
+	if (link_modules(NULL, &base, mods, 1, 0))
+		CU_FAIL_FATAL("Failed to link module");
+
+	if (policydb_init(&expanded))
+		CU_FAIL_FATAL("Failed to initialize policy");
+
+	if (expand_module(NULL, &base, &expanded, 0, 0))
+		CU_FAIL_FATAL("Failed to expand policy");
+
+	for (i = 0; i < sizeof(enabled) / sizeof(enabled[0]); i++)
+		test_alias_datum(&expanded, enabled[i], "alias_opt_t", 1, 0);
+
+	for (i = 0; i < sizeof(disabled) / sizeof(disabled[0]); i++) {
+		type = hashtab_search(expanded.p_types.table, disabled[i]);
+		CU_ASSERT_PTR_NULL(type);
+	}
+
+	policydb_destroy(&base);
+	policydb_destroy(&mod);
+	policydb_destroy(&expanded);
+}
diff --git a/libsepol/tests/test-expander-alias.h b/libsepol/tests/test-expander-alias.h
new file mode 100644
index 00000000..64c29648
--- /dev/null
+++ b/libsepol/tests/test-expander-alias.h
@@ -0,0 +1,6 @@
+#ifndef TEST_EXPANDER_ALIAS_H__
+#define TEST_EXPANDER_ALIAS_H__
+
+void test_expander_alias_optional(void);
+
+#endif
diff --git a/libsepol/tests/test-expander.c b/libsepol/tests/test-expander.c
index 7fd4f421..21463acb 100644
--- a/libsepol/tests/test-expander.c
+++ b/libsepol/tests/test-expander.c
@@ -37,6 +37,7 @@
 #include "test-expander-users.h"
 #include "test-expander-roles.h"
 #include "test-expander-attr-map.h"
+#include "test-expander-alias.h"
 
 #include <sepol/policydb/policydb.h>
 #include <sepol/policydb/expand.h>
@@ -355,5 +356,10 @@ int expander_add_tests(CU_pSuite suite)
 		CU_cleanup_registry();
 		return CU_get_error();
 	}
+	if (NULL == CU_add_test(suite, "expander_alias_optional",
+				test_expander_alias_optional)) {
+		CU_cleanup_registry();
+		return CU_get_error();
+	}
 	return 0;
 }
-- 
2.56.1

