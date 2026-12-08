Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.222.182
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796737183;
	b=cM5rLapDQ8fVDpp9kl08qUC/n2Yo4NfHElqgFnKTOolw9/oWarHG6PYt/RJ5C9niadGq
	 s9Ecm2SFh4/uAsqVz62OM2Ny/7EdCrNpuU6sfdk9pv41WHDHEf8e2a4t7Q+hjotGB1Lig
	 GvvXns6D1vJKRH5UHCHMs5iSKxdHwnl65HEGiIpSIJdH9tWyw7If/mYvMuWvfQaqdc0vF
	 4VUS1iNcnpOq3y0/6pWFDZvxIE4uDpfgM5yDEFAKAc3WzE896IcRiiDZO/iAIM/0axLdK
	 jo4TFhb0e2qNl4wT8XQ5dNF5Xnq0q4xvsSU/qKmrYq27VnOqncTuYpjxkGigb5mSOOA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796737183;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=H+42TN3EOWIuz21JlpHcl3zOsdUqBjNV7PlY2pIMxeA=;
	b=Ac7SOvKF7pQmy+/ySoItwRtxRJEEyGZ8JSDbxYMhgA+TOemI5ycqyId1pN3TSzI/6wNu
	 CZDn8FE6V43m8EIDwVKsqDuDh0TynoMAhsLXjre8jH1PXNFkxegH1jFWrqlpNni10PVXc
	 5bzim55f4yp+s7bE/vrSsbjG4NEJR6DMAJ7VQP5OPKU82rsinsCs2JZlDeYCVxN00tzcm
	 b9JvlPBf8haldorhE2Wx89mKZXXRu8nAWKtszMcNB9KD5qsLkrVjIiG5iL6UWhpn8oq4e
	 B9RwHwHy6R7sU4UjRCUGCmYTjKtfwwhIyl9wfiBGxbRSfcA7/01nzFvfkf9UasGWpAQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=G7pA0agx;
	arc=none smtp.remote-ip=209.85.222.182
Received: from mail-qk1-f182.google.com (mail-qk1-f182.google.com [209.85.222.182])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 63D3C606A333
	for <selinux@vger.kernel.org>; Tue,  8 Dec 2026 13:39:43 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 63D3C606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=G7pA0agx
Received: by mail-qk1-f182.google.com with SMTP id af79cd13be357-94a7badcc59so439419685a.2
        for <selinux@vger.kernel.org>; Tue, 08 Dec 2026 05:39:43 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796737182; x=1797341982; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=H+42TN3EOWIuz21JlpHcl3zOsdUqBjNV7PlY2pIMxeA=;
        b=G7pA0agxIReq7YWLlt/SCACakZTFmn3dkzMvVkFUbYIBEtOdBr4b3QncYw3nRs+G77
         4LenlFfDXd5LgoGB8lZupcJjReKgJZ5l0cf+BSRH2/K0FUgMgWCWdZyVgA7o2M5CfmYj
         SJQnnVk8BnihK1AnQNQpzNLNfKreaDklGfejDIjR/xT/NaOubwYgTSNEXnYVz5+2v+0k
         hgWfnQCVQaroZrmPYKEO1fNm/OcdOIk02ecUl3Q4NWzAmfzI4JfhWxKz8/PLlKsO92mX
         NYNSVjsvPVBiwSz3wQUPFpH3z3AfEBBlGaZdcyX4XIRIhkdnfQ87CS/I7arXD79bGCzS
         LZ5A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796737182; x=1797341982;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=H+42TN3EOWIuz21JlpHcl3zOsdUqBjNV7PlY2pIMxeA=;
        b=BkseOcUmcAXZ52+JaqnUk5zih02gSwwO4rA1gqMkElDc+TEQ9bv+i2NLEFlY2qEA7l
         HQxGBFn5r9uuyIrwjVfajuqN7x0BVnaFD+OdwRW0lu2wJ3zDoQYJzFBC2eqf1B+Z/FUA
         xEWt+ZDEawqh6o2C7PwJsXtnnO3xAxv0EbLZVKQhwAhCdEWKyUdzJxXnRNieoDS9AmG8
         T9K1AfYAJqt7Wa2ZVHvj7xDWJW5WSAevVEdJ7jrauKnpp/+3OWzjzsbwzy74MMF2INsQ
         SI4ZxJ7yfRHHMA3ocWgoUTZcCYuwhzCCV1g87mUlG528CClZ2/3eckK+hkwbIyQXUvlC
         QqjQ==
X-Gm-Message-State: APuU4Z+4NSFn+5WYDlGz/Z30Qh9+rfG8WG+e+Eois3DzzhLPllfkuMu/
	yIVNGzulBDHv3JvFB3pbHC3tRz8pGtjqNOj8gJvZq+egh3RBeo5H36ifsAjDk4Jv
X-Gm-Gg: AZFdTZfQ8m0QylZDQkdtvsyyE9x0nJvbCftMnaLZno6V5tmIdfGA5HP8xeU5if4pZkL
	LCphdiuM8t6/onu0QAq4cEcGzakb458oY/3xoiMRWL2mr+es0sa03uVJC+L+8HizDa2SgV2XV9d
	RXNO6pixA/3tcHbMJQBtijH4fysMw36UEOfNCNNJ0MJrgDLBeRSol6OaohOXTAMkiYjOUZ5sX5v
	/c7E88WYfTuxRIPusU9bOvvPgrjFLmvn+LgHfrZd7u4cZJLAVRCga3gtRcZVCOyG31sqtVvF7cD
	JxiTZ9QGgjrx/LkYW37dLhiA2Mihqrg6nJSLnTus65XP8S05G5QAd9KpKYdVpktXKIRxtC355xl
	HTuQZO/pIHj6zAnuhANugJhSqREGkofg68dE0Z9t6XP0PTB822aG0RNlEDBvRqFZk3Lse3Ao6O1
	Fhi/RzOU+RqHDuZWfBlEzIIA1XhcmXC2+6Pg9VXdNJf6AokhoUgxuD6KsZYY4QKV/b1IZjuC7vR
	xz767cZN9o0ozHlsahAlM2uEBy5qyy9bbNf16arUj5j0ZzxUuCYdiNUrhkBbmb9OXOjuMtxmQrb
	tYs9NBa0s2/Oconn2Gff/z7Gz23WFx0a7GFDZAjul8PJ2+m95/D7PbvllmyGUvRksg0CSSb7r2D
	yDeyTaa/xmEfhWnZRK2FDcnaQyy5aS7TGlgeaG54Fx0qEx3JVi+3G9OU+WwJH1P+8XRauYHCgJC
	OnZQmYy11poBlM9KhWNwJUvpfw5HsCFK22n30fkjM6WUxxsA==
X-Received: by 2002:a05:620a:1d04:b0:93f:633b:ee1f with SMTP id af79cd13be357-94a827e28e7mr2064832785a.28.1796737182253;
        Tue, 08 Dec 2026 05:39:42 -0800 (PST)
Received: from fedora (ec2-52-70-167-183.compute-1.amazonaws.com. [52.70.167.183])
        by smtp.gmail.com with ESMTPSA id af79cd13be357-94a7f4787a8sm1190273485a.15.2026.12.08.05.39.41
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 08 Dec 2026 05:39:41 -0800 (PST)
From: Stephen Smalley <stephen.smalley.work@gmail.com>
To: selinux@vger.kernel.org
Cc: plautrba@redhat.com,
	omosnacek@gmail.com,
	jason@perfinion.com,
	jwcart2@gmail.com,
	cahu@suse.de,
	vmojzis@redhat.com,
	Stephen Smalley <stephen.smalley.work@gmail.com>
Subject: [PATCH v2 3/7] libsepol: omit aliases declared in disabled blocks
Date: Tue,  8 Dec 2026 08:39:23 -0500
Message-ID: <20261208133927.5978-3-stephen.smalley.work@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261208133927.5978-1-stephen.smalley.work@gmail.com>
References: <20261208133927.5978-1-stephen.smalley.work@gmail.com>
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

