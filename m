Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.222.176
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798492149;
	b=KWW/GHjQMvFEkLxvUoNbASpa3HI/XxexIphTKT+QTKpUkGa+3g7a0kCD+s4Ahg5HjNET
	 NF/vbesEmqlK3aW4TNUg1ooN48NcdhAlaG43Lf9gE9rpxGl5eQ3B92H7JOdlfyWfIexA1
	 I9AcVNmE4SkIYFMdyIP0wLHyG7xqqiwKbElkOdv7ckz1hMrfEgxcdyVDDjh+9ZtC3vx7g
	 24p3GceiwujjqngnLWag64qm015j7IxXJxb7MSZHuEVLQJVzplVDMG2DtjC/c1niEEmHE
	 4nmZxYen0AU4uLGUGYhXyShxmge81pcLnFT+zO+a+BgIdAwfrrnzZJB2fm/FoTuE44g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798492149;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=Zmosl8O/DpTn8oLUADO8KJJfxPOr/HQ2ysmcNwlrwhM=;
	b=2lfIHLy9bNjnFlyXLUvDdb30In5t2OhhaFgJJbJmRC8xkwPY/op7ajwwWlyU7oDav7S8
	 JPnWAiMsVPuk3bRAgXNuIZVW4LeNEkSt49aII92McUq5TFP2L7ejprSUCTwO1+QSP9Byv
	 EyDXu6QlvhCiRUaVe1MMPLMpbPBPO3OXasJ/hD24qtATHX0cN5qpwoXF+GNZR/4QGVRp3
	 d6jkHXwOJtP9vlmKQ1J5zhi6j54es5NcllhgxDCL9XkNa7iaYxjHCIOULhvaShQMeOX4J
	 d+XCBazgUQYPSlvLsjLrZwMcQDHuWoJVyo7C1GIFi0++HPiP5uxWtxkoAjnwyCZHREQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=o2w08svf;
	arc=none smtp.remote-ip=209.85.222.176
Received: from mail-qk1-f176.google.com (mail-qk1-f176.google.com [209.85.222.176])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8B1DC606A68C
	for <selinux@vger.kernel.org>; Mon, 28 Dec 2026 21:09:08 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8B1DC606A68C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=o2w08svf
Received: by mail-qk1-f176.google.com with SMTP id af79cd13be357-93a40a9a01aso762042185a.0
        for <selinux@vger.kernel.org>; Mon, 28 Dec 2026 13:09:08 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798492147; x=1799096947; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Zmosl8O/DpTn8oLUADO8KJJfxPOr/HQ2ysmcNwlrwhM=;
        b=o2w08svfCtBG21aIFOSVTAGQaKArhtykecwWt4q+7wz5G+yhzLY0ytRguHn0d2ENws
         0V6TnH/rwqAEOtVElDtSqSXpqorLQtKaG6CCGulyDbpnMI/XUb/oQ83AN2D9ZcMYC9R6
         B9FA6oiQrfvxyHFBeCDoYNefHH9EyIwMV/5WMNmv0XUdzJFpTnfWrqo5gqgBwDyM1duw
         caZ6NDqWtZKOHGtqzGjnz/N8OcEjXORei019n0fs+X+UQGKD8CrjKHVsrD8T0QkRg/NQ
         wIIw2Xd5acptxB3rX80akQ2vGksqczGmLLL70O6j9bszWdpdeJ09l7UdpdJGwFCsDSHy
         Hg1Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798492147; x=1799096947;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=Zmosl8O/DpTn8oLUADO8KJJfxPOr/HQ2ysmcNwlrwhM=;
        b=kPLlUxdElJVW/Q2vnhJMiSzyVTTpIeykImeD1aAmujs4h9s3ipnHSHc8d96812xfMf
         vAiHxR9YNU055MCd21kMF+/92+GWDWRH5fWfdhIqenLwsk7pJdP1QPpSTsx5rPHevRMA
         gEds7z7pLcKrpzGhHWOmnXsq8UTTcg864+SGTyIsw5IR/pQFKfLyVkKhabPBIQ2HmjZB
         1IINFIORunV4ID+cLWPHuzdt2ohQ0pRgZenZA5Zdi5/Rv7iU0CCjDQVkN7GfeZISgiyE
         3LkmKx6/DZkDe0Ylj2SkuYZdhhuSnixaCLkAfe9nIMSxZoVcDX82jZ0u8W6Qi+Nz8D73
         GwjQ==
X-Gm-Message-State: AB4q+uHZiY4BjyiTX8h19BJgfHCzSkBMjWkuy2oZMrsh1KE54I0+htzK
	yzQhHmbDS54bgpmuQdbNaZtAoFXo94NnSyK4EEEW3AsfdL0j8sLZFAQ8f54Y+WMi
X-Gm-Gg: AZFdTZc0ZKVnQLsJQl0VEArAHhEk9t8bYqPww5c7BTidaRO1/m5vw5zXQXNh2l/eN6n
	+1rsYD5S6kbdM2MM/Zema3nI+tZaqq35XZBIBOr+3d9zunsBOXG0fmKVloCwIpab3OxIltBKrME
	9kOZb6GZzbOkruxSf2UOCyQwdGNsm7UHomFMUT3sHql9rsxLu5t7BRvPQtC4YZJvUlNQpSd926h
	4iyd/rUySMwJg6mZdMViVZMmamqMsQTW3v6kUBo6zgyLKDzzrn2g0lrwJlZ5qYpNKEsTQgnYX+1
	oeFwm2yiA9uW9yJzJybpsA5uwt1qXPb7+5gypO1evollXNO7KXEeyXgJO0IcSNd8devOPSue7kD
	roHg4DMIT1BoWwRnVT5AAWlqN78187Nypb581EKLM1OAauuhYxcwt3VgulpTAfrGOjFQ8cqo7Q1
	JwAVmvr/cmrKCttz5cAC+W+ENnaXET9WPCTZ/QkaHR/3ZeLwN5GozfArF/OGvCbAj+adzhnAn51
	HQ3HVLEuFBbK4CfM1ZiUqFtgIXRB90SuRXHaTb1qA69oPsyLxRl2rJQnGXNWuIBmc8uolMymQjh
	LrC1Uailj5Y5mfSVwZWwX1U5+Y+seGeB8NQBzM4FCI2677S6zOWLwz8uRrmm0LlDplMrc3vlylE
	hfKFe9FogO9cVhBiGTwGtVliYDBH9lL+o3BXqEdw7Jznq7FIGvqEtpvdyc8Ai0KAZtIguXspxBJ
	ATLLDHlw9iUVC0Wlz0CSKjSP0Eypzcb1+B3YZBvs684YjaO2CCxgCvYvVp6Wl5WrisjW3m
X-Received: by 2002:a05:620a:3707:b0:954:9c09:1c56 with SMTP id af79cd13be357-955a225819amr3721203485a.24.1798492147529;
        Mon, 28 Dec 2026 13:09:07 -0800 (PST)
Received: from fedora (ec2-52-70-167-183.compute-1.amazonaws.com. [52.70.167.183])
        by smtp.gmail.com with ESMTPSA id af79cd13be357-951df9f7de6sm2206175685a.26.2026.12.28.13.09.07
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 28 Dec 2026 13:09:07 -0800 (PST)
From: Stephen Smalley <stephen.smalley.work@gmail.com>
To: selinux@vger.kernel.org
Cc: plautrba@redhat.com,
	omosnacek@gmail.com,
	jason@perfinion.com,
	jwcart2@gmail.com,
	cathy.hu@suse.com,
	Stephen Smalley <stephen.smalley.work@gmail.com>
Subject: [PATCH 197/423] libsepol: leave the else branch off in a disabled optional block
Date: Mon, 28 Dec 2026 16:02:28 -0500
Message-ID: <20261228210648.3758819-197-stephen.smalley.work@gmail.com>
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

Linking enabled the else branch of every optional block whose first
branch is disabled, also where the block is inside another optional
block that is disabled:

    optional {
        require { type backup_t; }
        allow operator_t database_t:file read;
        optional {
            require { type restore_helper_t; }
            allow operator_t restore_helper_t:process transition;
        } else {
            allow operator_t database_t:file write;
        }
    }

Without a backup_t, checkpolicy, and semodule_link followed by
semodule_expand, put the allow rule for write in the kernel policy,
although none of the outer block applies.  That holds for every kind of
statement in such an else branch, and whether restore_helper_t exists or
not.

An else branch cannot require anything, but the compiler gives it the
requirements of the blocks around it, as it does for a first branch.
enable_avrules() only tested those of first branches.  Test them for an
else branch too before enabling it.  The else branch of a block that is
not inside another one has no requirements and is enabled as before.

The conversion of a linked policy to CIL, as in checkpolicy -C, took the
else branch for enabled wherever the first one is not, and so wrote the
rules of the first branch for such a block.  Skip a block that has no
enabled branch.

The new test links a policy with such blocks, one and two levels down,
and looks for their rules in the expanded policy and in the one built
from the CIL of the linked policy.

This does not change an optional block inside an else branch: nothing in
its requirements tells that the else branch around it does not apply.
Module packages are not affected: their conversion to CIL leaves out
every else branch, with a warning.

Reference: ANT-2026-VPRWULOH
Fixes: 13cd4c896068 ("initial import from svn trunk revision 2950")
Fixes: 451433255076 ("libsepol: add function to generate CIL from a module policydb")
Signed-off-by: Stephen Smalley <stephen.smalley.work@gmail.com>
---
 libsepol/src/link.c                           |  28 +++-
 libsepol/src/module_to_cil.c                  |   6 +-
 .../test-module-to-cil/nested-else.conf       | 133 ++++++++++++++++++
 .../test-module-to-cil/role-optional.conf     |   5 +-
 libsepol/tests/test-module-to-cil.c           |  98 +++++++++++++
 5 files changed, 259 insertions(+), 11 deletions(-)
 create mode 100644 libsepol/tests/policies/test-module-to-cil/nested-else.conf

diff --git a/libsepol/src/link.c b/libsepol/src/link.c
index 41157c755d2b..a708a78f30f1 100644
--- a/libsepol/src/link.c
+++ b/libsepol/src/link.c
@@ -2237,7 +2237,8 @@ static void print_missing_requirements(link_state_t *state, avrule_block_t *cur,
  *    2b) If the decl is optional, disable the block and mark changed = 1
  * 3) If changed == 1 goto 2.
  * 4) Iterate through all blocks looking for those that have no enabled
- *    decl. If the block has an else decl, enable.
+ *    decl. If the block has an else decl whose requirements are met,
+ *    enable.
  *
  * This will correctly handle all dependencies, including mutual and
  * circular. The only downside is that it is slow.
@@ -2305,17 +2306,30 @@ static int enable_avrules(link_state_t *state, policydb_t *pol)
 	 *
 	 * Iterate through all of the blocks skipping the first (which is the
 	 * global block, is required to be present, and cannot have an else).
-	 * If the block is disabled and has an else decl, enable that.
+	 * If the block is disabled and has an else decl, enable that, unless
+	 * the block is nested in one that is disabled. An else decl cannot
+	 * require anything itself, but it has the requirements of the blocks
+	 * that it is nested in, as the first decl has: where those are not
+	 * met, neither branch applies. An else decl cannot declare anything
+	 * either, so enabling one does not change what another one has.
 	 *
 	 * This code assumes that the second block in the branch list is the else
 	 * block. This is currently supported by the compiler.
 	 */
 	for (block = pol->global->next; block != NULL; block = block->next) {
-		if (block->enabled == NULL) {
-			if (block->branch_list->next != NULL) {
-				block->enabled = block->branch_list->next;
-				block->branch_list->next->enabled = 1;
-			}
+		if (block->enabled != NULL)
+			continue;
+		decl = block->branch_list->next;
+		if (decl == NULL)
+			continue;
+		rc = is_decl_requires_met(state, decl, &req);
+		if (rc < 0) {
+			ret = SEPOL_ERR;
+			goto out;
+		}
+		if (rc > 0) {
+			block->enabled = decl;
+			decl->enabled = 1;
 		}
 	}
 
diff --git a/libsepol/src/module_to_cil.c b/libsepol/src/module_to_cil.c
index 216391293aa0..f66841132059 100644
--- a/libsepol/src/module_to_cil.c
+++ b/libsepol/src/module_to_cil.c
@@ -4483,9 +4483,9 @@ static int linked_block_to_cil(struct policydb *pdb, struct avrule_block *block,
 	}
 
 	if (!decl->enabled) {
-		if (decl->next != NULL) {
-			decl = decl->next;
-		} else {
+		/* The else branch, unless the block is in a disabled one. */
+		decl = decl->next;
+		if (decl == NULL || !decl->enabled) {
 			goto exit;
 		}
 	}
diff --git a/libsepol/tests/policies/test-module-to-cil/nested-else.conf b/libsepol/tests/policies/test-module-to-cil/nested-else.conf
new file mode 100644
index 000000000000..e4d2527bf85b
--- /dev/null
+++ b/libsepol/tests/policies/test-module-to-cil/nested-else.conf
@@ -0,0 +1,133 @@
+class process
+class file
+
+sid kernel
+
+class process { transition }
+class file { read write }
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
+type kernel_t;
+type test1_t;
+type test2_t;
+type test3_t;
+type test4_t;
+type test5_t;
+type test6_t;
+
+# on_t is for the rules that apply, off_t for the others
+type on_t;
+type off_t;
+
+allow kernel_t self : process transition;
+
+role system_r;
+role system_r types { kernel_t test1_t test2_t test3_t test4_t test5_t test6_t on_t off_t };
+
+## Test 1 (a block in one that is disabled, its own requirement is met)
+optional {
+	require {
+		type missing_t;
+	}
+	allow test1_t off_t : file read;
+	optional {
+		require {
+			type on_t;
+		}
+		allow test1_t off_t : file write;
+	} else {
+		allow test1_t off_t : process transition;
+	}
+}
+
+## Test 2 (the same, its own requirement is not met either)
+optional {
+	require {
+		type missing_t;
+	}
+	allow test2_t off_t : file read;
+	optional {
+		require {
+			type other_missing_t;
+		}
+		allow test2_t off_t : file write;
+	} else {
+		allow test2_t off_t : process transition;
+	}
+}
+
+## Test 3 (two levels down in a block that is disabled)
+optional {
+	require {
+		type missing_t;
+	}
+	optional {
+		require {
+			type on_t;
+		}
+		optional {
+			require {
+				type other_missing_t;
+			}
+			allow test3_t off_t : file read;
+		} else {
+			allow test3_t off_t : file write;
+		}
+	} else {
+		allow test3_t off_t : process transition;
+	}
+}
+
+## Test 4 (a block in one that is enabled: its else branch applies)
+optional {
+	require {
+		type on_t;
+	}
+	allow test4_t on_t : file read;
+	optional {
+		require {
+			type missing_t;
+		}
+		allow test4_t off_t : file write;
+	} else {
+		allow test4_t on_t : process transition;
+	}
+}
+
+## Test 5 (a disabled block that is not in another one)
+optional {
+	require {
+		type missing_t;
+	}
+	allow test5_t off_t : file read;
+} else {
+	allow test5_t on_t : file read;
+}
+
+## Test 6 (the else branch of a disabled block with a block in it)
+optional {
+	require {
+		type missing_t;
+	}
+	optional {
+		require {
+			type on_t;
+		}
+		allow test6_t off_t : file read;
+	} else {
+		allow test6_t off_t : file write;
+	}
+} else {
+	allow test6_t on_t : file read;
+}
+
+gen_user(sys_user,, system_r, s0, s0 - s0:c0)
+sid kernel gen_context(sys_user:system_r:kernel_t, s0)
diff --git a/libsepol/tests/policies/test-module-to-cil/role-optional.conf b/libsepol/tests/policies/test-module-to-cil/role-optional.conf
index ae97c46959df..54dcb9519528 100644
--- a/libsepol/tests/policies/test-module-to-cil/role-optional.conf
+++ b/libsepol/tests/policies/test-module-to-cil/role-optional.conf
@@ -73,7 +73,8 @@ optional {
 	}
 }
 
-# This block is disabled, and so are the blocks nested in it.
+# This block is disabled, and so are the blocks nested in it, the else branch
+# of the second one included.
 optional {
 	require {
 		type missing_t;
@@ -87,6 +88,8 @@ optional {
 
 	optional {
 		role member_r types sys_isid;
+	} else {
+		role member_r types { disabled_t required_t };
 	}
 }
 
diff --git a/libsepol/tests/test-module-to-cil.c b/libsepol/tests/test-module-to-cil.c
index 2aa0ebc483f6..a22381092da9 100644
--- a/libsepol/tests/test-module-to-cil.c
+++ b/libsepol/tests/test-module-to-cil.c
@@ -5,6 +5,7 @@
 
 #include <sepol/cil/cil.h>
 #include <sepol/errcodes.h>
+#include <sepol/kernel_to_conf.h>
 #include <sepol/module_to_cil.h>
 #include <sepol/policydb.h>
 #include <sepol/policydb/expand.h>
@@ -571,6 +572,97 @@ static void test_module_to_cil_role_types_negset(void)
 	free(buf);
 }
 
+/* The rules of a kernel policy as the text of a policy.conf. */
+static char *kernel_policy_to_conf(policydb_t *p)
+{
+	char *buf = NULL;
+	size_t len = 0;
+	FILE *out;
+
+	out = open_memstream(&buf, &len);
+	CU_ASSERT_PTR_NOT_NULL_FATAL(out);
+	CU_ASSERT(sepol_kernel_policydb_to_conf(out, p) == 0);
+	CU_ASSERT_FATAL(fclose(out) == 0);
+	CU_ASSERT_PTR_NOT_NULL_FATAL(buf);
+
+	return buf;
+}
+
+/*
+ * An optional block in the first branch of one that is disabled does not
+ * apply, whether its own requirements are met or not: linking must not
+ * enable its else branch, and the CIL of the linked policy has no rule of
+ * either branch. An else branch applies where its block is not in a
+ * disabled one.
+ *
+ * The CIL is only compared for the blocks without a branch that applies
+ * here: for a block whose else branch applies, it has the rules of the
+ * other one.
+ */
+static void test_module_to_cil_linked_nested_else(void)
+{
+	static const struct {
+		const char *rule; /* the start of a line of the policy.conf */
+		int expected;
+		int in_cil;
+	} cases[] = {
+		{ "allow test1_t off_t", 0, 1 },
+		{ "allow test2_t off_t", 0, 1 },
+		{ "allow test3_t off_t", 0, 1 },
+		{ "allow test4_t on_t:file { read };", 1, 1 },
+		{ "allow test4_t on_t:process { transition };", 1, 0 },
+		{ "allow test4_t off_t", 0, 0 },
+		{ "allow test5_t on_t:file { read };", 1, 0 },
+		{ "allow test5_t off_t", 0, 0 },
+		{ "allow test6_t on_t:file { read };", 1, 0 },
+		{ "allow test6_t off_t", 0, 1 },
+	};
+	policydb_t basemod, expanded;
+	sepol_policydb_t *pdb = NULL;
+	char *cil, *direct, *via_cil;
+	size_t len = 0;
+	unsigned int i;
+
+	if (test_load_policy(&basemod, POLICY_BASE, mls, "test-module-to-cil",
+			     "nested-else.conf"))
+		CU_FAIL_FATAL("Failed to load policy");
+	if (link_modules(NULL, &basemod, NULL, 0, 0))
+		CU_FAIL_FATAL("Failed to link the base module");
+
+	cil = module_to_cil_buf(&basemod, &len);
+	CU_ASSERT_FATAL(cil_to_policy(cil, len, 0, &pdb) == SEPOL_OK);
+	CU_ASSERT_PTR_NOT_NULL_FATAL(pdb);
+
+	if (policydb_init(&expanded))
+		CU_FAIL_FATAL("Failed to initialize the policy");
+	if (expand_module(NULL, &basemod, &expanded, 0, 0))
+		CU_FAIL_FATAL("Failed to expand the base module");
+
+	direct = kernel_policy_to_conf(&expanded);
+	via_cil = kernel_policy_to_conf(&pdb->p);
+
+	for (i = 0; i < sizeof(cases) / sizeof(cases[0]); i++) {
+		int expected = cases[i].expected;
+		int in_direct = has_cil_line_with(direct, cases[i].rule, "");
+		int in_via_cil = has_cil_line_with(via_cil, cases[i].rule, "");
+
+		if (!cases[i].in_cil)
+			in_via_cil = expected;
+		if (in_direct != expected || in_via_cil != expected)
+			printf("\"%s\": expected %d, expanded %d, through CIL %d\n",
+			       cases[i].rule, expected, in_direct, in_via_cil);
+		CU_ASSERT(in_direct == expected);
+		CU_ASSERT(in_via_cil == expected);
+	}
+
+	free(via_cil);
+	free(direct);
+	policydb_destroy(&expanded);
+	policydb_destroy(&basemod);
+	sepol_policydb_free(pdb);
+	free(cil);
+}
+
 /* What stands for the module in the name of a generated type attribute */
 static char *typeattr_prefix(const char *cil)
 {
@@ -702,6 +794,12 @@ int module_to_cil_add_tests(CU_pSuite suite)
 		CU_cleanup_registry();
 		return CU_get_error();
 	}
+	if (NULL == CU_add_test(suite, "module_to_cil_linked_nested_else",
+				test_module_to_cil_linked_nested_else)) {
+		CU_cleanup_registry();
+		return CU_get_error();
+	}
+
 	if (NULL == CU_add_test(suite, "module_to_cil_module_names",
 				test_module_to_cil_module_names)) {
 		CU_cleanup_registry();
-- 
2.56.1

