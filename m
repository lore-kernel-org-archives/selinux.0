Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.222.176
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798492167;
	b=xG69b1EQPzAxgXrErwP5e3V65xC/D2bO9Tvtw0FpuH+BlZW8gGHeu17yCRu6u3y2E+Qe
	 flWt9O4qzjbinbTNZ0n0k+dEoloGM9ZASbvQZHYJ3t7ntPSdYLUPLJbpbNyMIiZlEw96m
	 TiCHaSjATZLjfmliamDngzuITRgrM9nJBy/iA11Vgi+A8zHGn2z0OyJM6kO3zYZ5cblS1
	 pRTsnrqhLQNfvLieUwb/7jctcLHRprOpYJSUHhxvJQpwoNWAddd5Uick0wg1/ttz6qrFF
	 AsWLBf7xjAM7L79W2eQ9as0gsCqb/L7cVURW2QlL1dzo7SFkk01Xt1vEv2TtPxb6BIg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798492167;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=//v286wMiq3yXOBPbWx7u1unE+QD7VIqwHDEwbHBuMY=;
	b=mfqtJml9bJublPdI//L7awRwyWlaqjU8t9BsKYRmh09aspz5BWh4w1AiPS24W6Qrgi2U
	 9vy9113vKtLX2p/F5ogt6X3m8kSnJgRW5wfkrFmRpb3RJs8MF/ZFiuFOtJ2DiW8G8nnKC
	 v5bpz/GM9QjR27AJtCx2zsWnBPRZ6aw9nhZMHw+rWl6mu23ZxiigUEI454bjalMsZbE6v
	 SgrYmVQbFXBnud7OELj6/EEfBrhu9hMaKvrUfXDI/bE2qrNGNfGraA+gXRV/BD+nUUHOo
	 +h44VS8hP1M+DHWm9VSsiZ4m2dMgdzANbrLeGw4xAvGDQkbllPxg5OxgzcaIUIcBokA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="QQCVW/91";
	arc=none smtp.remote-ip=209.85.222.176
Received: from mail-qk1-f176.google.com (mail-qk1-f176.google.com [209.85.222.176])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 17344606A692
	for <selinux@vger.kernel.org>; Mon, 28 Dec 2026 21:09:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 17344606A692
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=QQCVW/91
Received: by mail-qk1-f176.google.com with SMTP id af79cd13be357-94b0361b7cfso551685185a.3
        for <selinux@vger.kernel.org>; Mon, 28 Dec 2026 13:09:27 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798492166; x=1799096966; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=//v286wMiq3yXOBPbWx7u1unE+QD7VIqwHDEwbHBuMY=;
        b=QQCVW/91yfVMZnl5URnj20yUEABAxG2G7B/2cmzKTzpZAu7hq+UK8826KvvROHahPm
         pVTY2cjhLa3wxNFxx3emGwfIAoJVCr5bZXImEq7s98MByz8Y6NQ2slEtoct4dvAPPuyH
         CJ8HyM9QRscZHaC8uJ6n+pqKZDlp7nnTmbpQxDnRMD7LfI+9U764wcExoKLKYv01alHN
         V3c6qEqYthLVLQq1Gm23+zBpsfn5OJUlmTMpTmPcg3gpOpsZVdDJ63ZqztPPB5FbiaO1
         qQCdiO6j9k0Uum0H/k3GKp6g2aUo9gEz1gckH8WR7bAOPu9AY7cGqM5lab0U2eWmYg15
         bvMg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798492166; x=1799096966;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=//v286wMiq3yXOBPbWx7u1unE+QD7VIqwHDEwbHBuMY=;
        b=W9ifwWczuRTu+rAem018db7CGVY1/HTCf5WqLP5e8fgBSmA9USd3QCTKyZwvLrXkn6
         dUrapMtmU03uenoh9hNMUx+q30AsJ5/rQmcIY3HAC6GbE5fQSHdMCh6qwcNFIh8NGKz7
         pRuSqlPqj8Cw5kLhNIVzZiFc5dZ8dlfLApy1uWiBW7Nmn5y8RfdYzBEA1gMZWYZq/g4I
         MUIqw5nVPiTa5swLee4PINcEHVwOK+YhmhGuCxAWT1wA02P/rN0JJj3i6h1Ue1zgXe/4
         z5ES3DpCCLjLtg3zoNc2nNev6xlzoqJ+/QO/xaWLbkY4sAngmtgEErpjZWZ1dIQmNO+A
         i1Ow==
X-Gm-Message-State: AB4q+uGAnUH7D90pV3DZvOqwKBdkex44Sb/RjAf6GNdPATiUF5D4HKt5
	/Q/gheXisEqebh8CASdKlxkRZS7YVH6/xG5NFq70rKA9TxSAugqjtetN57FLxgxA
X-Gm-Gg: AZFdTZf3nI12KjtQOIYco8+6js3OvVAd9whtdVc6stQUlJ+x+MJQHx5S95L+cSfhY3h
	WzVR/TGxBiRaaC6gvBsBF/fnssuKbURXo2GL266I7sRSedvBSi2/iWQPMAHZjGvuW0uGEwaJzqA
	HaO6+NQYylmIaob3tBm6mTDRFsYURgfW9dIa4a5+VvzKVD+N44wUUldCH35Y+ql/i4z7coZjPGd
	Sjlx9RvemM+xEhIzTLlPKAX5DznmPMfTo3T4xnzkK3Xt+bQJRHB+eO2UnB8VVIBQY32+QMTe0o2
	/TpEHMxD9ZhzshQsnO87EsUJRfIUXCG8RNmTLvcPu71HPC3AxOGwiCyXEVi0UgZ9WIHs+Uihg2R
	bHoK7a6ZUG8bF1mBxKJNK+cqJCU23DBICK0KuqGk2RSZKYwEIIb3/JoZaad2w+TsMRaLJe/X+vD
	ZfTPiZdiuFlWo8CzR1B3ll4fFXhRSDlvif/ZHJB7P9os8HNHNkV1DlwH27zGXOsADtnVMcVB+gy
	1EpCxA6INbIT6H9sqOOKHRmo3aUepnm3bWPR74vZrLKJrps0W6GZxGnu6dbzPLB8UaMtF63jO+w
	zqMxLejDjJnh1dJtSsJGZaVDRexRdiKJnbEe4EQ6LLOOldLyioRlmBP9yOMKdAUIZMTCwrWMJzT
	0u3RrvfZ04GANLh/2k7+N39Hoc2reQ2OoGZwF6XUiT1PHWRToDRbuEukAIHzdgHIBdqDoS/1LOH
	x+JvNTFoOWrNh6RpqUq71K+mbWLn0xx7yxO9yhvYms24igpXwbutE6bncl0PAkBg9ENNDyh//gw
	Dmcn5od398DzUPseg==
X-Received: by 2002:a05:620a:44cc:b0:949:b9db:f736 with SMTP id af79cd13be357-9562a6c5b95mr3831177085a.25.1798492165991;
        Mon, 28 Dec 2026 13:09:25 -0800 (PST)
Received: from fedora (ec2-52-70-167-183.compute-1.amazonaws.com. [52.70.167.183])
        by smtp.gmail.com with ESMTPSA id af79cd13be357-951df9f7de6sm2206175685a.26.2026.12.28.13.09.25
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 28 Dec 2026 13:09:25 -0800 (PST)
From: Stephen Smalley <stephen.smalley.work@gmail.com>
To: selinux@vger.kernel.org
Cc: plautrba@redhat.com,
	omosnacek@gmail.com,
	jason@perfinion.com,
	jwcart2@gmail.com,
	cathy.hu@suse.com,
	Stephen Smalley <stephen.smalley.work@gmail.com>
Subject: [PATCH 229/423] libsepol: module_to_cil: keep the requirements of a linked package
Date: Mon, 28 Dec 2026 16:03:00 -0500
Message-ID: <20261228210648.3758819-229-stephen.smalley.work@gmail.com>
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

A package that semodule_link made, converted to CIL by pp or
installed by semodule, can have an optional block enabled that has to
stay disabled.  With a base that has

    optional {
        require { type missing_t; }
        type feature_t;
    }

and a module that has

    optional {
        require { type feature_t; }
        allow guest_t secret_t : file write;
    }

the allow rule is in the policy when the linked package is installed.
It is not there when the two packages are installed one by one, or
when the linked package is expanded.  The same happens for an
attribute, alias, role, user or boolean that only a disabled block
declares.

CIL disables an optional block when a statement in it does not
resolve, so the requirements of a block are written as statements.
A block also has those of the blocks around it in its bitmap, and
required_scopes_to_cil() takes for its own only those of symbols
whose scope lists the block.  The compiler lists every block that
requires a symbol.  The linker does not keep the blocks of one
package on the list of a symbol that another package declares, so
after linking the requirement is not written and nothing is left in
the block that can fail to resolve.

Also take for its own a requirement that the block around it does not
have.  The CIL of a module that was not linked changes only where a
block requires a type by an alias that the module declares itself: the
requirement is then also written for the type.  The policy does not
change.

Fixes: 3904db5ac99c ("policycoreutils: pp: mimic require block support in CIL")
Reference: ANT-2026-RCPHNEFI
Signed-off-by: Stephen Smalley <stephen.smalley.work@gmail.com>
---
 libsepol/src/module_to_cil.c                  |  29 ++-
 libsepol/tests/libsepol-tests.c               |   2 +
 .../test-module-to-cil/require-base.conf      |  59 +++++
 .../test-module-to-cil/require-module1.conf   | 119 +++++++++
 .../test-module-to-cil/require-module2.conf   |  46 ++++
 libsepol/tests/test-module-to-cil-require.c   | 235 ++++++++++++++++++
 libsepol/tests/test-module-to-cil-require.h   |  10 +
 7 files changed, 494 insertions(+), 6 deletions(-)
 create mode 100644 libsepol/tests/policies/test-module-to-cil/require-base.conf
 create mode 100644 libsepol/tests/policies/test-module-to-cil/require-module1.conf
 create mode 100644 libsepol/tests/policies/test-module-to-cil/require-module2.conf
 create mode 100644 libsepol/tests/test-module-to-cil-require.c
 create mode 100644 libsepol/tests/test-module-to-cil-require.h

diff --git a/libsepol/src/module_to_cil.c b/libsepol/src/module_to_cil.c
index 18c590011471..75a93d2b7357 100644
--- a/libsepol/src/module_to_cil.c
+++ b/libsepol/src/module_to_cil.c
@@ -4188,8 +4188,14 @@ static int required_scopes_to_cil(int indent, struct policydb *pdb,
 	int sym;
 	void *datum;
 	struct avrule_decl *decl = stack_peek(decl_stack);
+	struct avrule_decl *parent = NULL;
 	struct scope_datum *scope_datum;
 
+	/* The block that this one is in, the global block for all others */
+	if (decl_stack->pos > 0) {
+		parent = decl_stack->stack[decl_stack->pos - 1];
+	}
+
 	for (sym = 0; sym < SYM_NUM; sym++) {
 		if (func_to_cil[sym] == NULL) {
 			continue;
@@ -4210,14 +4216,25 @@ static int required_scopes_to_cil(int indent, struct policydb *pdb,
 					break;
 				}
 			}
-			if (j >= scope_datum->decl_ids_len) {
+			if (j >= scope_datum->decl_ids_len &&
+			    ((parent != NULL &&
+			      ebitmap_get_bit(&parent->required.scope[sym],
+					      i)) ||
+			     (sym == SYM_ROLES &&
+			      !strcmp(key, DEFAULT_OBJECT)))) {
 				// Symbols required in the global scope are also in the
 				// required scope ebitmap of all avrule decls (i.e. required
-				// in all optionals). So we need to look at the scopes of each
-				// symbol in this avrule_decl to determine if it actually is
-				// required in this decl, or if it's just required in the
-				// global scope. If we got here, then this symbol is not
-				// actually required in this scope, so skip it.
+				// in all optionals), and those required in an optional
+				// are in that of the optionals in it. The scopes of a
+				// symbol list the avrule decls that require it
+				// themselves. This one is not listed and the block that
+				// it is in requires the symbol, so skip it.
+				//
+				// The linker does not keep the avrule decls that require
+				// a symbol on the list when another module declares it,
+				// so a symbol that the enclosing block does not require
+				// is required here, listed or not. object_r is never
+				// listed and is always there.
 				continue;
 			}
 
diff --git a/libsepol/tests/libsepol-tests.c b/libsepol/tests/libsepol-tests.c
index 621e28343487..3adfe9704c29 100644
--- a/libsepol/tests/libsepol-tests.c
+++ b/libsepol/tests/libsepol-tests.c
@@ -24,6 +24,7 @@
 #include "test-cond-normalize.h"
 #include "test-ebitmap.h"
 #include "test-linker.h"
+#include "test-module-to-cil-require.h"
 #include "test-linker-bounds.h"
 #include "test-filename-trans.h"
 #include "test-cil-fsuse.h"
@@ -134,6 +135,7 @@ static bool do_tests(int interactive, int verbose)
 	DECLARE_SUITE(constraint_to_cil);
 	DECLARE_SUITE(cond_normalize);
 	DECLARE_SUITE(linker);
+	DECLARE_SUITE(module_to_cil_require);
 	DECLARE_SUITE(linker_bounds);
 	DECLARE_SUITE(filename_trans);
 	DECLARE_SUITE(cil_fsuse);
diff --git a/libsepol/tests/policies/test-module-to-cil/require-base.conf b/libsepol/tests/policies/test-module-to-cil/require-base.conf
new file mode 100644
index 000000000000..7b84bbed0c1a
--- /dev/null
+++ b/libsepol/tests/policies/test-module-to-cil/require-base.conf
@@ -0,0 +1,59 @@
+class process
+
+sid kernel
+
+class process { transition fork }
+
+ifdef(`enable_mls',`
+sensitivity s0;
+dominance { s0 }
+category c0;
+level s0:c0;
+mlsconstrain process { transition } ( h1 dom h2 );
+')
+
+type kernel_t;
+allow kernel_t self : process fork;
+
+role sys_r;
+role sys_r types kernel_t;
+
+# No policy has nowhere_t, so this block and all it declares is left out.
+optional {
+	require {
+		type nowhere_t;
+	}
+	type shelved_t;
+	typealias kernel_t alias shelved_alias_t;
+	attribute shelved_attr;
+	role shelved_r;
+	gen_user(shelved_u,, sys_r, s0, s0)
+}
+
+# mod_live_t comes from a block of a module that is enabled.
+optional {
+	require {
+		type mod_live_t;
+	}
+	type base_wants_mod_live_t;
+}
+
+# The outer block is enabled. The inner one is not, because mod_shelved_t
+# comes from a block of a module that is disabled. These two are the last
+# blocks of the base, and the blocks of the modules follow them.
+optional {
+	require {
+		type kernel_t;
+	}
+	type live_t;
+
+	optional {
+		require {
+			type mod_shelved_t;
+		}
+		type base_wants_mod_shelved_t;
+	}
+}
+
+gen_user(sys_u,, sys_r, s0, s0)
+sid kernel gen_context(sys_u:sys_r:kernel_t, s0)
diff --git a/libsepol/tests/policies/test-module-to-cil/require-module1.conf b/libsepol/tests/policies/test-module-to-cil/require-module1.conf
new file mode 100644
index 000000000000..4caae2edd5e7
--- /dev/null
+++ b/libsepol/tests/policies/test-module-to-cil/require-module1.conf
@@ -0,0 +1,119 @@
+module require_first 1.0;
+
+# Requiring both permissions makes the requirements of this module cover
+# those of the last enabled block of the base, as they would for a module
+# that works with what that block declares.
+require {
+	type kernel_t;
+	class process { transition fork };
+}
+
+# A type of the global block of the module. That block is outside of every
+# optional block, the last ones of the base among them.
+type first_t;
+
+# No policy has nowhere_t.
+optional {
+	require {
+		type nowhere_t;
+	}
+	type mod_shelved_t;
+}
+
+optional {
+	require {
+		type kernel_t;
+	}
+	type mod_live_t;
+}
+
+# The disabled block of the base declares a type, an alias, an attribute, a
+# role and a user. Each of the next blocks requires one of them.
+optional {
+	require {
+		type shelved_t;
+	}
+	type wants_shelved_type_t;
+}
+
+optional {
+	require {
+		type shelved_alias_t;
+	}
+	type wants_shelved_alias_t;
+}
+
+optional {
+	require {
+		attribute shelved_attr;
+	}
+	type wants_shelved_attr_t;
+}
+
+optional {
+	require {
+		role shelved_r;
+	}
+	type wants_shelved_role_t;
+}
+
+optional {
+	require {
+		type kernel_t;
+		user shelved_u;
+	}
+	type wants_shelved_user_t;
+}
+
+# A block that requires only what the base really has. It gives the role a
+# type that the last enabled block of the base declares.
+optional {
+	require {
+		type live_t;
+		role sys_r;
+		user sys_u;
+	}
+	type wants_live_t;
+	role sys_r types live_t;
+
+	optional {
+		require {
+			type shelved_t;
+		}
+		type inner_wants_shelved_t;
+	}
+
+	optional {
+		require {
+			type mod_live_t;
+		}
+		type inner_wants_live_t;
+	}
+}
+
+# Here the user is required after the inner block is over. The inner block
+# thus lacks a requirement of the outer one and is not written inside of it,
+# but it depends on nowhere_t all the same.
+optional {
+	require {
+		type nowhere_t;
+	}
+
+	optional {
+		require {
+			type kernel_t;
+		}
+		type inner_before_user_t;
+	}
+
+	require {
+		user sys_u;
+	}
+}
+
+optional {
+	require {
+		type mod_shelved_t;
+	}
+	type wants_mod_shelved_t;
+}
diff --git a/libsepol/tests/policies/test-module-to-cil/require-module2.conf b/libsepol/tests/policies/test-module-to-cil/require-module2.conf
new file mode 100644
index 000000000000..7d2d1afeb63b
--- /dev/null
+++ b/libsepol/tests/policies/test-module-to-cil/require-module2.conf
@@ -0,0 +1,46 @@
+module require_second 1.0;
+
+require {
+	type kernel_t;
+}
+
+# A type of the global block. Once both modules are linked, that block
+# follows the last block of the other module, and that one is disabled.
+type second_t;
+
+# mod_shelved_t comes from a disabled block of the other module.
+optional {
+	require {
+		type mod_shelved_t;
+	}
+	type second_wants_mod_shelved_t;
+}
+
+# The global block requires this user when the block above is over, so that
+# block does not have the requirement.
+require {
+	user sys_u;
+}
+
+optional {
+	require {
+		type mod_live_t;
+	}
+	type second_wants_mod_live_t;
+
+	optional {
+		require {
+			type shelved_t;
+		}
+		type second_inner_wants_shelved_t;
+	}
+}
+
+# This block is enabled by the linker. The scope of first_t does not list
+# it either, and still no requirement has to be written for it.
+optional {
+	require {
+		type first_t;
+	}
+	type second_wants_first_t;
+}
diff --git a/libsepol/tests/test-module-to-cil-require.c b/libsepol/tests/test-module-to-cil-require.c
new file mode 100644
index 000000000000..842c21a004f1
--- /dev/null
+++ b/libsepol/tests/test-module-to-cil-require.c
@@ -0,0 +1,235 @@
+#include "test-module-to-cil-require.h"
+
+#include "helpers.h"
+
+#include <sepol/cil/cil.h>
+#include <sepol/module_to_cil.h>
+#include <sepol/policydb/ebitmap.h>
+#include <sepol/policydb/expand.h>
+#include <sepol/policydb/hashtab.h>
+#include <sepol/policydb/link.h>
+
+#include <stdio.h>
+#include <stdlib.h>
+#include <string.h>
+
+#define REQUIRE_KERNEL_T "(typeattributeset cil_gen_require kernel_t)\n"
+
+extern int mls;
+
+/*
+ * Every block of the require-*.conf policies declares one type of its own.
+ * The first list has the types of the blocks that are enabled when the
+ * policies are linked, the second one those of the blocks that are disabled
+ * for want of something that they require.
+ */
+static const char *const enabled[] = {
+	"live_t",
+	"base_wants_mod_live_t",
+	"first_t",
+	"mod_live_t",
+	"wants_live_t",
+	"inner_wants_live_t",
+	"second_t",
+	"second_wants_mod_live_t",
+	"second_wants_first_t",
+};
+
+static const char *const disabled[] = {
+	"shelved_t",
+	"base_wants_mod_shelved_t",
+	"mod_shelved_t",
+	"wants_shelved_type_t",
+	"wants_shelved_alias_t",
+	"wants_shelved_attr_t",
+	"wants_shelved_role_t",
+	"wants_shelved_user_t",
+	"inner_wants_shelved_t",
+	"inner_before_user_t",
+	"wants_mod_shelved_t",
+	"second_wants_mod_shelved_t",
+	"second_inner_wants_shelved_t",
+};
+
+int module_to_cil_require_test_init(void)
+{
+	return 0;
+}
+
+int module_to_cil_require_test_cleanup(void)
+{
+	return 0;
+}
+
+static void load_and_link(policydb_t *base, policydb_t *mod1, policydb_t *mod2)
+{
+	policydb_t *mods[] = { mod1, mod2 };
+
+	if (test_load_policy(base, POLICY_BASE, mls, "test-module-to-cil",
+			     "require-base.conf"))
+		CU_FAIL_FATAL("Failed to load base policy");
+	if (test_load_policy(mod1, POLICY_MOD, mls, "test-module-to-cil",
+			     "require-module1.conf"))
+		CU_FAIL_FATAL("Failed to load first module");
+	if (test_load_policy(mod2, POLICY_MOD, mls, "test-module-to-cil",
+			     "require-module2.conf"))
+		CU_FAIL_FATAL("Failed to load second module");
+
+	CU_ASSERT_FATAL(link_modules(NULL, base, mods, 2, 0) == 0);
+}
+
+/* A policy has the types of the enabled blocks and none of the others. */
+static void check_types(policydb_t *kernel)
+{
+	hashtab_t types = kernel->p_types.table;
+	const role_datum_t *role;
+	const type_datum_t *type;
+	unsigned int i;
+
+	for (i = 0; i < sizeof(enabled) / sizeof(enabled[0]); i++)
+		CU_ASSERT_PTR_NOT_NULL(hashtab_search(types, enabled[i]));
+
+	for (i = 0; i < sizeof(disabled) / sizeof(disabled[0]); i++)
+		CU_ASSERT_PTR_NULL(hashtab_search(types, disabled[i]));
+
+	/* a module block that is enabled gives the role a type of the base */
+	role = hashtab_search(kernel->p_roles.table, "sys_r");
+	CU_ASSERT_PTR_NOT_NULL_FATAL(role);
+	type = hashtab_search(types, "live_t");
+	CU_ASSERT_PTR_NOT_NULL_FATAL(type);
+	CU_ASSERT(ebitmap_get_bit(&role->types.types, type->s.value - 1));
+}
+
+/* Write a policy as CIL, keeping its optional blocks. */
+static char *convert(policydb_t *pdb, size_t *len)
+{
+	char *buf = NULL;
+	FILE *out;
+
+	if (pdb->policy_type == POLICY_BASE) {
+		/* a base gets a new name, and the old one is not freed */
+		free(pdb->name);
+		pdb->name = NULL;
+	}
+
+	out = open_memstream(&buf, len);
+	CU_ASSERT_PTR_NOT_NULL_FATAL(out);
+	CU_ASSERT(sepol_module_policydb_to_cil(out, pdb, 0) == 0);
+	CU_ASSERT_FATAL(fclose(out) == 0);
+	CU_ASSERT_PTR_NOT_NULL_FATAL(buf);
+
+	return buf;
+}
+
+/* Compiling the CIL of a linked policy must give the same set of blocks. */
+static void check_cil(policydb_t *linked)
+{
+	cil_db_t *db = NULL;
+	sepol_policydb_t *kernel = NULL;
+	size_t len = 0;
+	char *buf = convert(linked, &len);
+
+	cil_db_init(&db);
+	cil_set_mls(db, mls);
+	CU_ASSERT_FATAL(cil_add_file(db, "linked.cil", buf, len) == SEPOL_OK);
+	free(buf);
+	CU_ASSERT_FATAL(cil_compile(db) == SEPOL_OK);
+	CU_ASSERT_FATAL(cil_build_policydb(db, &kernel) == SEPOL_OK);
+	check_types(&kernel->p);
+
+	sepol_policydb_free(kernel);
+	cil_db_destroy(&db);
+}
+
+/*
+ * The reference for the CIL tests below: the blocks that are left when the
+ * linked policies are expanded without going through CIL.
+ */
+static void test_module_to_cil_require_expanded(void)
+{
+	policydb_t base, mod1, mod2, kernel;
+
+	load_and_link(&base, &mod1, &mod2);
+
+	CU_ASSERT_FATAL(policydb_init(&kernel) == 0);
+	CU_ASSERT_FATAL(expand_module(NULL, &base, &kernel, 0, 1) == 0);
+	check_types(&kernel);
+
+	policydb_destroy(&kernel);
+	policydb_destroy(&base);
+	policydb_destroy(&mod1);
+	policydb_destroy(&mod2);
+}
+
+/*
+ * Convert the linked policy after it was written out and read back in. This
+ * is what happens to a package that semodule_link made and semodule
+ * installs. Where one module declares a symbol, its scope no longer lists
+ * the blocks of the other policies that require it. Reading marks every
+ * block after the first one as optional.
+ */
+static void test_module_to_cil_require_linked_image(void)
+{
+	policydb_t base, mod1, mod2;
+	void *image;
+	size_t len;
+	int rc;
+
+	load_and_link(&base, &mod1, &mod2);
+
+	CU_ASSERT_FATAL(policydb_to_image(NULL, &base, &image, &len) == 0);
+	policydb_destroy(&base);
+	CU_ASSERT_FATAL(policydb_init(&base) == 0);
+	rc = policydb_from_image(NULL, image, len, &base);
+	free(image);
+	CU_ASSERT_FATAL(rc == 0);
+
+	check_cil(&base);
+
+	policydb_destroy(&base);
+	policydb_destroy(&mod1);
+	policydb_destroy(&mod2);
+}
+
+/*
+ * A module that was never linked has no enabled block, and its scopes still
+ * are what the compiler wrote. Its optional blocks must come out unchanged:
+ * what the global block requires is not repeated inside of them.
+ */
+static void test_module_to_cil_require_unlinked(void)
+{
+	policydb_t mod;
+	size_t len = 0;
+	char *buf;
+
+	if (test_load_policy(&mod, POLICY_MOD, mls, "test-module-to-cil",
+			     "require-module2.conf"))
+		CU_FAIL_FATAL("Failed to load module");
+
+	buf = convert(&mod, &len);
+	CU_ASSERT_PTR_NOT_NULL(strstr(buf, "\n" REQUIRE_KERNEL_T));
+	CU_ASSERT_PTR_NULL(strstr(buf, " " REQUIRE_KERNEL_T));
+
+	free(buf);
+	policydb_destroy(&mod);
+}
+
+int module_to_cil_require_add_tests(CU_pSuite suite)
+{
+	if (NULL == CU_add_test(suite, "module_to_cil_require_expanded",
+				test_module_to_cil_require_expanded)) {
+		CU_cleanup_registry();
+		return CU_get_error();
+	}
+	if (NULL == CU_add_test(suite, "module_to_cil_require_linked_image",
+				test_module_to_cil_require_linked_image)) {
+		CU_cleanup_registry();
+		return CU_get_error();
+	}
+	if (NULL == CU_add_test(suite, "module_to_cil_require_unlinked",
+				test_module_to_cil_require_unlinked)) {
+		CU_cleanup_registry();
+		return CU_get_error();
+	}
+	return 0;
+}
diff --git a/libsepol/tests/test-module-to-cil-require.h b/libsepol/tests/test-module-to-cil-require.h
new file mode 100644
index 000000000000..cf8ac54e6d35
--- /dev/null
+++ b/libsepol/tests/test-module-to-cil-require.h
@@ -0,0 +1,10 @@
+#ifndef TEST_MODULE_TO_CIL_REQUIRE_H__
+#define TEST_MODULE_TO_CIL_REQUIRE_H__
+
+#include <CUnit/Basic.h>
+
+int module_to_cil_require_test_init(void);
+int module_to_cil_require_test_cleanup(void);
+int module_to_cil_require_add_tests(CU_pSuite suite);
+
+#endif
-- 
2.56.1

