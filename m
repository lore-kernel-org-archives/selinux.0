Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.222.174
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797365418;
	b=xFuKsOyY621/vgv6DpXrmBiXeSIajR0Ldj1PSwjbVaf54caLeVXdrAXjFHPwZVQibF/5
	 LQTg2jKjqZgHWRLfHPXfxLq+YRcdUHW5+YRhwj9XLLNLoUYM3mA7cCWYeAPdbNqGV3EOj
	 /vvF4s7RRC7ZadRBbVFT+h2W1sl1QJHQat96GfU6PyQMC5AbRGX6VeVZMBlRO9wEsxZo6
	 gBQE/PjLna1uevkGCfdVC115q4T0BEBZNOPQDE1l0Dn5xqIelJzLQHg3t6LinKxE2gqm3
	 k0yc0XZ9IRs7Ckd4qhs9QZveo4qO2KROUo3eAtWUknlpJItQY8OpOYo8zYyhjEyPpuA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797365418;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=ghTs0JIdljNPmfOtoMYd5PF8sEd3ki+6zlL5e+g928g=;
	b=fN/q2GpDBGc2vwpiJ2cizWAjAcbJnirfmPAGkcNT0jp0ULeVtt7CmAoIfxjs5sFVzMDI
	 S30Kzr+VZ/VDdpmDqQpAChMccGTvPk92EqeU8lJj47hpxDhHlmEXLXyDgqwZaHcr2cJ8w
	 ad3aeiUaYrGrHDJiDAZ6F3+mo2e87gtALAVM4NFWBkYgqv/yxIqkEtvZGeBbZSOrTkA+9
	 0crHpeANl74eX0tPG5AIyZ6IFidNzqR2W7HQtIaTfHYrozT7CdmIyhuUK7zqTfk9GB+f/
	 PA397/eRSHWZ6spoQc8dz5jgIYiJKgHE3S6uMLU6l+gM5ji/QjQv3huffZzzFWCyVIg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=iWNfgHSW;
	arc=none smtp.remote-ip=209.85.222.174
Received: from mail-qk1-f174.google.com (mail-qk1-f174.google.com [209.85.222.174])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 78F61606A31F
	for <selinux@vger.kernel.org>; Tue, 15 Dec 2026 20:10:17 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 78F61606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=iWNfgHSW
Received: by mail-qk1-f174.google.com with SMTP id af79cd13be357-94b067cc4bdso150628385a.0
        for <selinux@vger.kernel.org>; Tue, 15 Dec 2026 12:10:17 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797365416; x=1797970216; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ghTs0JIdljNPmfOtoMYd5PF8sEd3ki+6zlL5e+g928g=;
        b=iWNfgHSWJWyuKFl8eDbBdK4p5mqtXEb/vrlk1htR9nuHWjmxQt6GRXZS985F6NMT8R
         gHG8SVqfpR7SvGUgsmV6+J9q08F0AHsclN0Q//ywlkoauerwSHlTOTHjLwITmoVcNUNK
         ScWhv/nGQVUBwK5BPN4aZVOc/oufNa74xFh0MOHsbug7rb412C7lOjt1qso87yl3+vRz
         gOtoc/WV2/0yINq3tG83T9NRf0c0nR9A5ECIE82+zod5K1FSkC/k9oU/pN8OhaIniCT1
         +BpbUOgKek6m+Qobob1C/GCviCB4CmHkNilX5aD0E0mso+HKy1t86OCxrMpyqBpqDj9a
         H2hA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797365416; x=1797970216;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=ghTs0JIdljNPmfOtoMYd5PF8sEd3ki+6zlL5e+g928g=;
        b=GS8t9C9kV66TOJxjdjl6076CBbXsYX4yTp9bQVM9LOrReojrbzmxzLDKH1AwahgKnX
         GHG8qJ6c5vhwuDw5tRBPKJg/4XokIU+0bfvHZczVsoEM7lpAJl9+LGhN1JljzcYfC7nb
         acZepwA0jJKYJi1sHQk/lrkX5o7r/bVl8VJ7yz1ZgrGiAe9rc3g0kRPmFiWmKXShIvC0
         6Jn5QiEPlS5x0teZcKxz943ETHLvIeo9WyrvN8Ii0AjXMEaRC8rA4yiHV9mS7op0Dvu9
         ekHmzWP546XBEqfD/iNkVsWbCbyrP8lmt0ez6W5RIjm3vVUnDG+IWuvurO2FOAn+ugS8
         /dpA==
X-Gm-Message-State: AB4q+uFO1tQTDMQjRUL2MzBAHiUI7EQqsS3iI6XcgFu1HEOMG/FLnEa+
	iMUncRAGOdlQzqmZHKw/5kJ/h1Tv2geiE8iB+uBE/XTdAPwQO8OqQfNcuvpQBwnn
X-Gm-Gg: AZFdTZeJpRLPCQWB/ptdQhUqDa8GyUqqIYCkt2x8asd1X40TDR6ThYxl/EANtcZB/iZ
	uSUIqxOUusy4lJr5HStBz0gfV0czpG42l2QFwrfUMVKu8s+pKjWG3xT7fb/ZB9FgAYwTVwddPl4
	CXaf70wNqFlwbGyBNJJS7AgfxnrZCaVYzTRukC3UpAsod+h5vTSbFoDCfeyQh6mbewvfsb2I+BN
	on+YGKF/F+AePgh9CJaiSUiyYHUR2WHa8SRHSuv7TRBFap7WaH3NJE9G+QdV+q5ozEI1zcMktaY
	g0K9pf8D6JfNZVqamgL+KM6kIFHan4eU7ZQ3wtTyNuR6VxjK3Jfz1iP40A1ifxuZ1n6wWICrSyq
	QIoLW4Atoyel8At7ixDyElh1cSSKCcRdgUdA8P9NGDP3Xz3ZvYEg2SGEa5YKw2q2QPoBasEvtkr
	zVNfMsaYpe42pP7eYHbp+IKcOvsVgKm7yY5KnMdFjHuAd0DIU09CZL0Lm2hUOO065Yxub7Crne1
	a5zCFKk+7z5L+HykEm5EHslbVScTVjkdncfxrRTXTkJ4Pw18RSkc+AYEx9M51n9tcNL5rdR8Wb3
	NWt3KRe5t7DBYAzr3mYTXO7WQMHoBYALQNZTCNqi5mbmzV+jbiakJnqX8hbfHVJnHuFC57Mq9sd
	lAu4aqnpS8g9QBQR6nobYyeNk5yNZGePylOssQ+E8dx1NYAK41kJmtO7QDhJPKNry08PyZMQYW9
	eEQg9ev661/dtYf/OvHM8atFkEt5f0mrbPy17o8ZrxxiCamjFFYtST+P7VFIh4aQ1f3qNjEEvra
	chL1mYp6awCzoQ/KA==
X-Received: by 2002:a05:620a:2908:b0:93e:c12c:f148 with SMTP id af79cd13be357-94d47cfbaf9mr52010985a.82.1797365416295;
        Tue, 15 Dec 2026 12:10:16 -0800 (PST)
Received: from fedora (ec2-52-70-167-183.compute-1.amazonaws.com. [52.70.167.183])
        by smtp.gmail.com with ESMTPSA id af79cd13be357-94d3f26c51csm23112685a.36.2026.12.15.12.10.15
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 12:10:16 -0800 (PST)
From: Stephen Smalley <stephen.smalley.work@gmail.com>
To: selinux@vger.kernel.org
Cc: plautrba@redhat.com,
	omosnacek@gmail.com,
	jason@perfinion.com,
	jwcart2@gmail.com,
	cathy.hu@suse.com,
	Stephen Smalley <stephen.smalley.work@gmail.com>
Subject: [PATCH v3 35/42] libsepol: convert all requirements of optional blocks to CIL
Date: Tue, 15 Dec 2026 15:09:30 -0500
Message-ID: <20261215200938.397364-35-stephen.smalley.work@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261215200938.397364-1-stephen.smalley.work@gmail.com>
References: <20261215200938.397364-1-stephen.smalley.work@gmail.com>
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

A block of a policy module is only enabled if all the symbols that it
requires exist. CIL has no require statement and disables an optional
block only if a name used in it fails to resolve. module_to_cil
therefore adds the required types, roles and users of a block to the
cil_gen_require attributes as a way to use them, but it drops the
required booleans, tunables, classes, permissions, sensitivities and
categories. An optional block that requires one of those without using
it stays enabled when the requirement is not met. With a base policy
that has neither a boolean debug_mode nor a class dbus,

    optional {
        require { bool debug_mode; }
        allow app_t secret_t:file read;
    }
    optional {
        require { class dbus send_msg; }
        allow app_t secret_t:file write;
    }

is converted to

    (optional extra_optional_2
        (allow app_t secret_t (file (read)))
    )
    (optional extra_optional_3
        (allow app_t secret_t (file (write)))
    )

and both rules end up in the kernel policy after "semodule -i". The
linker disables the block that requires the boolean; for a missing class
or permission, link.c means to turn the block off, but semodule_expand
or semodule_link fail instead.

Use these symbols in the optional blocks that require them as well:

    (optional extra_optional_2
        (booleanif debug_mode (true (call extra_cil_gen_require)))
        (allow app_t secret_t (file (read)))
    )
    (optional extra_optional_3
        (classpermission extra_cil_gen_require_3_dbus)
        (classpermissionset extra_cil_gen_require_3_dbus (dbus (send_msg)))
        (allow app_t secret_t (file (write)))
    )
    (macro extra_cil_gen_require ())

A boolean or tunable is tested by a conditional that only calls an
empty macro, since a conditional can hold little else and may not be
empty. The macro is declared once in a module that needs it, as macros
are not allowed in optional blocks. Nothing is added for a boolean that
a conditional of the block tests already, which keeps an extra, empty
conditional out of the kernel policy in the common case. Required
permissions are added to a classpermission, and a sensitivity or a
category to a named level or categoryset; none of these reach the
kernel policy.

The requirements of the global scope are still not converted for these
symbols. policy_module() of refpolicy requires every class, permission,
sensitivity and category known when a module is built, so doing that
would add more than a thousand statements to each module and would
reject modules built with newer policy headers than the base policy
that they are installed in. The permissions of a block include those
required in the global scope, so leave those out of the classpermission
for the same reason.

Add a regression test that converts a base and a module with optional
blocks that do not use their requirements, compiles both as CIL and
checks which blocks are enabled, with the requirements met and not met.

Reference: ANT-2026-WNY6624K
Fixes: 3904db5ac99c ("policycoreutils: pp: mimic require block support in CIL")
Signed-off-by: Stephen Smalley <stephen.smalley.work@gmail.com>
---
 libsepol/src/module_to_cil.c                  | 145 ++++++++++++++++--
 .../test-module-to-cil/base-metreq.conf       |  30 ++++
 .../test-module-to-cil/base-notmetreq.conf    |  23 +++
 .../test-module-to-cil/modreq-unused-opt.conf |  60 ++++++++
 .../test-module-to-cil/modreq-used-opt.conf   |  24 +++
 libsepol/tests/test-module-to-cil.c           | 112 ++++++++++++++
 6 files changed, 381 insertions(+), 13 deletions(-)
 create mode 100644 libsepol/tests/policies/test-module-to-cil/base-metreq.conf
 create mode 100644 libsepol/tests/policies/test-module-to-cil/base-notmetreq.conf
 create mode 100644 libsepol/tests/policies/test-module-to-cil/modreq-unused-opt.conf
 create mode 100644 libsepol/tests/policies/test-module-to-cil/modreq-used-opt.conf

diff --git a/libsepol/src/module_to_cil.c b/libsepol/src/module_to_cil.c
index 8735951df207..ef50f3fef830 100644
--- a/libsepol/src/module_to_cil.c
+++ b/libsepol/src/module_to_cil.c
@@ -58,6 +58,7 @@
 #endif
 
 static FILE *out_file;
+static int gen_require_macro_used;
 
 #define STACK_SIZE 16
 #define DEFAULT_LEVEL "systemlow"
@@ -2294,17 +2295,72 @@ exit:
 }
 
 static int class_to_cil(int indent, struct policydb *pdb,
-			struct avrule_block *UNUSED(block),
-			struct stack *UNUSED(decl_stack), char *key,
-			void *datum, int scope)
+			struct avrule_block *block, struct stack *decl_stack,
+			char *key, void *datum, int scope)
 {
 	int rc = -1;
 	struct class_datum *class = datum;
 	const char *dflt;
 	struct class_perm_array arr;
 	uint32_t i;
+	struct avrule_decl *decl = stack_peek(decl_stack);
+	struct avrule_decl *global = pdb->global->branch_list;
+	uint32_t idx = class->s.value - 1;
+	struct ebitmap *map;
+	struct ebitmap_node *node;
+	uint32_t av = 0;
+	char *perms;
 
 	if (scope == SCOPE_REQ) {
+		// if a class or permission is in the REQ scope, then it could
+		// cause an optional block to fail, even if it is never used.
+		// However in CIL, symbols must be used in order to cause an
+		// optional block to fail. So for classes in the REQ scope of an
+		// optional block, add the required permissions to a
+		// classpermission as a way to 'use' them in the optional
+		// without affecting the resulting policy.
+		if (!(block->flags & AVRULE_OPTIONAL) ||
+		    idx >= decl->required.class_perms_len) {
+			return 0;
+		}
+
+		map = &decl->required.class_perms_map[idx];
+		ebitmap_for_each_positive_bit(map, node, i) {
+			av |= UINT32_C(1) << i;
+		}
+
+		// Permissions required in the global scope are also in the
+		// ebitmap of all avrule decls. The requirements of the global
+		// scope are not checked, so leave those out here as well.
+		if (global != NULL && idx < global->required.class_perms_len) {
+			map = &global->required.class_perms_map[idx];
+			ebitmap_for_each_positive_bit(map, node, i) {
+				av &= ~(UINT32_C(1) << i);
+			}
+		}
+
+		if (av == 0) {
+			return 0;
+		}
+
+		perms = sepol_av_to_string(pdb, class->s.value, av);
+		if (perms == NULL) {
+			ERR(NULL, "Failed to generate permission string");
+			return -1;
+		}
+		if (*perms == '\0') {
+			ERR(NULL, "No permissions in permission string");
+			free(perms);
+			return -1;
+		}
+		cil_println(indent,
+			    "(classpermission %s_" GEN_REQUIRE_ATTR "_%i_%s)",
+			    pdb->name, decl->decl_id, key);
+		cil_println(indent,
+			    "(classpermissionset %s_" GEN_REQUIRE_ATTR
+			    "_%i_%s (%s (%s)))",
+			    pdb->name, decl->decl_id, key, key, perms + 1);
+		free(perms);
 		return 0;
 	}
 
@@ -2714,12 +2770,14 @@ static int user_to_cil(int indent, struct policydb *pdb,
 	return 0;
 }
 
-static int boolean_to_cil(int indent, struct policydb *UNUSED(pdb),
-			  struct avrule_block *UNUSED(block),
-			  struct stack *UNUSED(decl_stack), char *key,
-			  void *datum, int scope)
+static int boolean_to_cil(int indent, struct policydb *pdb,
+			  struct avrule_block *block, struct stack *decl_stack,
+			  char *key, void *datum, int scope)
 {
 	struct cond_bool_datum *boolean = datum;
+	struct avrule_decl *decl = stack_peek(decl_stack);
+	struct cond_node *cond;
+	struct cond_expr *expr;
 	const char *type;
 
 	if (scope == SCOPE_DECL) {
@@ -2731,17 +2789,50 @@ static int boolean_to_cil(int indent, struct policydb *UNUSED(pdb),
 
 		cil_println(indent, "(%s %s %s)", type, key,
 			    boolean->state ? "true" : "false");
+	} else if (block->flags & AVRULE_OPTIONAL) {
+		// if a boolean/tunable is in the REQ scope, then it could cause
+		// an optional block to fail, even if it is never used. However
+		// in CIL, symbols must be used in order to cause an optional
+		// block to fail. So for symbols in the REQ scope of an optional
+		// block that are not used by one of its conditionals, test them
+		// in a conditional that only calls an empty macro as a way to
+		// 'use' them in the optional without adding rules to the
+		// resulting policy.
+		for (cond = decl->cond_list; cond != NULL; cond = cond->next) {
+			if (!cond->avtrue_list && !cond->avfalse_list) {
+				continue;
+			}
+
+			for (expr = cond->expr; expr != NULL;
+			     expr = expr->next) {
+				if (expr->expr_type == COND_BOOL &&
+				    expr->boolean == boolean->s.value) {
+					return 0;
+				}
+			}
+		}
+
+		if (boolean->flags & COND_BOOL_FLAGS_TUNABLE) {
+			type = "tunableif";
+		} else {
+			type = "booleanif";
+		}
+
+		cil_println(indent,
+			    "(%s %s (true (call %s_" GEN_REQUIRE_ATTR ")))",
+			    type, key, pdb->name);
+		gen_require_macro_used = 1;
 	}
 
 	return 0;
 }
 
 static int sens_to_cil(int indent, struct policydb *pdb,
-		       struct avrule_block *UNUSED(block),
-		       struct stack *UNUSED(decl_stack), char *key, void *datum,
-		       int scope)
+		       struct avrule_block *block, struct stack *decl_stack,
+		       char *key, void *datum, int scope)
 {
 	level_datum_t *level = datum;
+	struct avrule_decl *decl = stack_peek(decl_stack);
 
 	if (!pdb->mls)
 		return 0;
@@ -2755,6 +2846,16 @@ static int sens_to_cil(int indent, struct policydb *pdb,
 				indent, "(sensitivityaliasactual %s %s)", key,
 				pdb->p_sens_val_to_name[level->level->sens - 1]);
 		}
+	} else if (block->flags & AVRULE_OPTIONAL) {
+		// if a sensitivity is in the REQ scope, then it could cause an
+		// optional block to fail, even if it is never used. However in
+		// CIL, symbols must be used in order to cause an optional block
+		// to fail. So for symbols in the REQ scope of an optional
+		// block, add them to a level as a way to 'use' them in the
+		// optional without affecting the resulting policy.
+		cil_println(indent,
+			    "(level %s_" GEN_REQUIRE_ATTR "_%i_%s (%s))",
+			    pdb->name, decl->decl_id, key, key);
 	}
 
 	if (!ebitmap_is_empty(&level->level->cat)) {
@@ -2793,16 +2894,28 @@ static int sens_order_to_cil(int indent, struct policydb *pdb,
 }
 
 static int cat_to_cil(int indent, struct policydb *pdb,
-		      struct avrule_block *UNUSED(block),
-		      struct stack *UNUSED(decl_stack), char *key, void *datum,
-		      int scope)
+		      struct avrule_block *block, struct stack *decl_stack,
+		      char *key, void *datum, int scope)
 {
 	struct cat_datum *cat = datum;
+	struct avrule_decl *decl = stack_peek(decl_stack);
 
 	if (!pdb->mls)
 		return 0;
 
 	if (scope == SCOPE_REQ) {
+		// if a category is in the REQ scope, then it could cause an
+		// optional block to fail, even if it is never used. However in
+		// CIL, symbols must be used in order to cause an optional block
+		// to fail. So for symbols in the REQ scope of an optional
+		// block, add them to a categoryset as a way to 'use' them in
+		// the optional without affecting the resulting policy.
+		if (block->flags & AVRULE_OPTIONAL) {
+			cil_println(indent,
+				    "(categoryset %s_" GEN_REQUIRE_ATTR
+				    "_%i_%s (%s))",
+				    pdb->name, decl->decl_id, key, key);
+		}
 		return 0;
 	}
 
@@ -4499,6 +4612,7 @@ int sepol_module_policydb_to_cil(FILE *fp, struct policydb *pdb, int linked)
 	int rc = -1;
 
 	out_file = fp;
+	gen_require_macro_used = 0;
 
 	if (pdb == NULL) {
 		rc = 0;
@@ -4590,6 +4704,11 @@ int sepol_module_policydb_to_cil(FILE *fp, struct policydb *pdb, int linked)
 		goto exit;
 	}
 
+	if (gen_require_macro_used) {
+		// empty macro called to mimic gen_require of booleans in CIL
+		cil_println(0, "(macro %s_" GEN_REQUIRE_ATTR " ())", pdb->name);
+	}
+
 	rc = 0;
 
 exit:
diff --git a/libsepol/tests/policies/test-module-to-cil/base-metreq.conf b/libsepol/tests/policies/test-module-to-cil/base-metreq.conf
new file mode 100644
index 000000000000..29fdf47fbda8
--- /dev/null
+++ b/libsepol/tests/policies/test-module-to-cil/base-metreq.conf
@@ -0,0 +1,30 @@
+class file
+class msg
+class sem
+
+sid kernel
+
+class file { read write }
+class msg { send receive }
+class sem { create destroy }
+
+ifdef(`enable_mls',`
+sensitivity s0;
+sensitivity s1;
+dominance { s0 s1 }
+category c0;
+category c1;
+level s0:c0.c1;
+level s1:c0.c1;
+
+mlsconstrain file { write } ( h1 dom h2 );
+')
+
+type sys_isid;
+allow sys_isid self : file read;
+role sys_role;
+role sys_role types sys_isid;
+bool bool_req false;
+tunable tunable_req false;
+gen_user(sys_user,, sys_role, s0, s0 - s1:c0.c1)
+sid kernel gen_context(sys_user:sys_role:sys_isid, s0)
diff --git a/libsepol/tests/policies/test-module-to-cil/base-notmetreq.conf b/libsepol/tests/policies/test-module-to-cil/base-notmetreq.conf
new file mode 100644
index 000000000000..ff6f93a247a4
--- /dev/null
+++ b/libsepol/tests/policies/test-module-to-cil/base-notmetreq.conf
@@ -0,0 +1,23 @@
+class file
+class msg
+
+sid kernel
+
+class file { read write }
+class msg { send }
+
+ifdef(`enable_mls',`
+sensitivity s0;
+dominance { s0 }
+category c0;
+level s0:c0;
+
+mlsconstrain file { write } ( h1 dom h2 );
+')
+
+type sys_isid;
+allow sys_isid self : file read;
+role sys_role;
+role sys_role types sys_isid;
+gen_user(sys_user,, sys_role, s0, s0 - s0:c0)
+sid kernel gen_context(sys_user:sys_role:sys_isid, s0)
diff --git a/libsepol/tests/policies/test-module-to-cil/modreq-unused-opt.conf b/libsepol/tests/policies/test-module-to-cil/modreq-unused-opt.conf
new file mode 100644
index 000000000000..fccf60d3fd02
--- /dev/null
+++ b/libsepol/tests/policies/test-module-to-cil/modreq-unused-opt.conf
@@ -0,0 +1,60 @@
+module modreq_unused_opt 1.0;
+
+require {
+	class file { read write };
+}
+
+type mod_global_t;
+
+# Each optional block requires something that it does not use and
+# declares a type that shows whether the block is enabled.
+
+optional {
+	require {
+		bool bool_req;
+	}
+
+	type mod_opt_bool_t;
+}
+
+optional {
+	require {
+		tunable tunable_req;
+	}
+
+	type mod_opt_tunable_t;
+}
+
+optional {
+	require {
+		class sem { create destroy };
+	}
+
+	type mod_opt_obj_t;
+}
+
+optional {
+	require {
+		class msg { send receive };
+	}
+
+	type mod_opt_perm_t;
+}
+
+ifdef(`enable_mls',`
+optional {
+	require {
+		sensitivity s1;
+	}
+
+	type mod_opt_sens_t;
+}
+
+optional {
+	require {
+		category c1;
+	}
+
+	type mod_opt_cat_t;
+}
+')
diff --git a/libsepol/tests/policies/test-module-to-cil/modreq-used-opt.conf b/libsepol/tests/policies/test-module-to-cil/modreq-used-opt.conf
new file mode 100644
index 000000000000..ee5a30b48a45
--- /dev/null
+++ b/libsepol/tests/policies/test-module-to-cil/modreq-used-opt.conf
@@ -0,0 +1,24 @@
+module modreq_used_opt 1.0;
+
+require {
+	class file { read write };
+	bool bool_global_req;
+}
+
+type mod_global_t;
+
+# The optional block uses the boolean that it requires and requires
+# no more permissions than the global scope does.
+
+optional {
+	require {
+		class file { read };
+		bool bool_req;
+	}
+
+	type mod_opt_t;
+
+	if (bool_req) {
+		allow mod_global_t mod_opt_t : file { read };
+	}
+}
diff --git a/libsepol/tests/test-module-to-cil.c b/libsepol/tests/test-module-to-cil.c
index 1d7670582f7e..6dcca373f8dd 100644
--- a/libsepol/tests/test-module-to-cil.c
+++ b/libsepol/tests/test-module-to-cil.c
@@ -4,6 +4,7 @@
 
 #include <sepol/cil/cil.h>
 #include <sepol/module_to_cil.h>
+#include <sepol/policydb.h>
 #include <sepol/policydb/expand.h>
 #include <sepol/policydb/link.h>
 
@@ -246,6 +247,107 @@ static void test_module_to_cil_star_with_negset(void)
 	policydb_destroy(&basemod);
 }
 
+static char *policy_to_cil(int policy_type, const char *policy, size_t *len)
+{
+	policydb_t p;
+	char *buf = NULL;
+	FILE *out;
+
+	if (test_load_policy(&p, policy_type, mls, "test-module-to-cil",
+			     policy))
+		CU_FAIL_FATAL("Failed to load policy");
+
+	/* the conversion names a base module itself */
+	if (policy_type == POLICY_BASE) {
+		free(p.name);
+		p.name = NULL;
+	}
+
+	out = open_memstream(&buf, len);
+	CU_ASSERT_PTR_NOT_NULL_FATAL(out);
+	CU_ASSERT(sepol_module_policydb_to_cil(out, &p, 0) == 0);
+	CU_ASSERT_FATAL(fclose(out) == 0);
+	CU_ASSERT_PTR_NOT_NULL_FATAL(buf);
+
+	policydb_destroy(&p);
+
+	return buf;
+}
+
+static int type_exists(sepol_policydb_t *pdb, const char *name)
+{
+	return hashtab_search(pdb->p.p_types.table, name) != NULL;
+}
+
+/*
+ * Convert a base and a module whose optional blocks each require a symbol
+ * without using it, compile both as CIL and check that exactly the blocks
+ * with a requirement that the base meets are enabled.
+ */
+static void do_optional_requires(const char *base, int req_met)
+{
+	sepol_policydb_t *pdb = NULL;
+	cil_db_t *db = NULL;
+	char *base_cil, *mod_cil;
+	size_t base_len, mod_len;
+	int rc;
+
+	base_cil = policy_to_cil(POLICY_BASE, base, &base_len);
+	mod_cil = policy_to_cil(POLICY_MOD, "modreq-unused-opt.conf", &mod_len);
+
+	/* CIL logs why it disables an optional block; that is expected here. */
+	quiet_cil_logs = 1;
+	cil_set_log_handler(test_cil_log_handler);
+
+	cil_db_init(&db);
+	cil_set_mls(db, mls);
+	rc = cil_add_file(db, "base", base_cil, base_len);
+	CU_ASSERT_FATAL(rc == SEPOL_OK);
+	rc = cil_add_file(db, "module", mod_cil, mod_len);
+	CU_ASSERT_FATAL(rc == SEPOL_OK);
+	CU_ASSERT_FATAL(cil_compile(db) == SEPOL_OK);
+	CU_ASSERT_FATAL(cil_build_policydb(db, &pdb) == SEPOL_OK);
+
+	CU_ASSERT(type_exists(pdb, "mod_global_t"));
+	CU_ASSERT(type_exists(pdb, "mod_opt_bool_t") == req_met);
+	CU_ASSERT(type_exists(pdb, "mod_opt_tunable_t") == req_met);
+	CU_ASSERT(type_exists(pdb, "mod_opt_obj_t") == req_met);
+	CU_ASSERT(type_exists(pdb, "mod_opt_perm_t") == req_met);
+	if (mls) {
+		CU_ASSERT(type_exists(pdb, "mod_opt_sens_t") == req_met);
+		CU_ASSERT(type_exists(pdb, "mod_opt_cat_t") == req_met);
+	}
+
+	sepol_policydb_free(pdb);
+	cil_db_destroy(&db);
+	quiet_cil_logs = 0;
+	free(mod_cil);
+	free(base_cil);
+}
+
+static void test_module_to_cil_optional_requires(void)
+{
+	do_optional_requires("base-metreq.conf", 1);
+	do_optional_requires("base-notmetreq.conf", 0);
+}
+
+/*
+ * A requirement that the optional block uses itself needs no extra
+ * statement, and the requirements of the global scope are left alone.
+ */
+static void test_module_to_cil_used_requires(void)
+{
+	char *mod_cil;
+	size_t mod_len;
+
+	mod_cil = policy_to_cil(POLICY_MOD, "modreq-used-opt.conf", &mod_len);
+
+	CU_ASSERT_PTR_NOT_NULL(strstr(mod_cil, "(booleanif (bool_req)\n"));
+	CU_ASSERT_PTR_NULL(strstr(mod_cil, "cil_gen_require"));
+
+	free(mod_cil);
+}
+
 int module_to_cil_add_tests(CU_pSuite suite)
 {
 	if (NULL == CU_add_test(suite, "module_to_cil_negset_without_positive",
@@ -264,5 +366,15 @@ int module_to_cil_add_tests(CU_pSuite suite)
 		CU_cleanup_registry();
 		return CU_get_error();
 	}
+	if (NULL == CU_add_test(suite, "module_to_cil_optional_requires",
+				test_module_to_cil_optional_requires)) {
+		CU_cleanup_registry();
+		return CU_get_error();
+	}
+	if (NULL == CU_add_test(suite, "module_to_cil_used_requires",
+				test_module_to_cil_used_requires)) {
+		CU_cleanup_registry();
+		return CU_get_error();
+	}
 	return 0;
 }
-- 
2.56.1

