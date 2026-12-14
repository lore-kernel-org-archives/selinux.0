Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.160.169
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797275869;
	b=oXMZ+ytbPB/KKsSDieMlGGl9pEu2rmTBKL5CWnKJ20Bq2JAxwBoZthnKpAl4NrjBmeDF
	 lH7eSoG0ZVX8xlMupxl152BNPm1TQIGxe3e50b3rVa8oUxThJ0qpxSw06u3P52aj+O1Tm
	 0VneFRB7xvoZaAS2D4B5TPKUnKd79RT9fabDhOi9LqhZcGpoWLly7tkVMPaWEIwXt3wxH
	 Y2r082TwOcKDSqLth7IfLRucqmxMgBOgbuetNCdAbfkNYnmqsHu4u6h5QAsHhYUIub/TI
	 5HHCqW9T9CEkvWtHlaSl7hS6XGrr4g/MlV06U694TRXgOSjV3Qjq7+jOYYeYyJgFcMw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797275869;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=L/bH2jHcUX+E3IurOlLkMNyz3waEtJet5pb8+g48WTo=;
	b=H141XBw4974rUAgPNX3co4Odj9UtmZF76+Oh96buu34LNpC5MAnASXsnkVu8xlRWYEMo
	 R4CeoUvMfSsJzU99OmU0+1TGXr/9QO5gbhOgNRT79qkVkoM29jIk4lUSl1ALYz+0dZ/wi
	 myIvdWHb1G1fqZMmabJX4hFV6YoGo2b67bH+yFHjnGQQIAvLc1wOP0utr3Zd/625Z9cys
	 dZLWBNfQdQ+drE/31+RLWP6ADzoAOXmFWgSy5Ebzq2Wz+4w5nv2vFOo2dZ9lcihasYsx/
	 ab/CpxZriLiKCYd+THi7cF89LflZJLCxBUI1q9rXy6aJL6QBnB0CNCnfhAAIikBcfOQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=cT2AZP5T;
	arc=none smtp.remote-ip=209.85.160.169
Received: from mail-qt1-f169.google.com (mail-qt1-f169.google.com [209.85.160.169])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 88401606A31D
	for <selinux@vger.kernel.org>; Mon, 14 Dec 2026 19:17:49 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 88401606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=cT2AZP5T
Received: by mail-qt1-f169.google.com with SMTP id d75a77b69052e-5602618c06aso12059971cf.0
        for <selinux@vger.kernel.org>; Mon, 14 Dec 2026 11:17:49 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797275868; x=1797880668; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=L/bH2jHcUX+E3IurOlLkMNyz3waEtJet5pb8+g48WTo=;
        b=cT2AZP5TOkqCFKI0pkxiXceR8vO5fou9PffN7lBNt2eUQMGCQPjpgWqGKs5qrQxObN
         ZDAQ37xPPrgZvyiMfJWLFANcZ8Sch/wsv495kEEOgsEq/h6lwFTQ34Hti3DYCulgefIx
         EpjlgsV7gMzB9NiPMiZHFbP7RcBbrD0wE/eWNh+bxvde/kbA5/lxSHNeWiOoxiwmGfT8
         4M0tFM8w5BbS9b37rqRamcBtb2yeWyiH0UzJpNmoOmcDszN6XaCQMwWIb9EeEH0TB5lI
         4gW5dQXEw1R3UkRlh98LE4jr+TKVcTiw/UEHHns0sCn4/VR54/j11KFX2uj9ncgGyPC3
         SdRA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797275868; x=1797880668;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=L/bH2jHcUX+E3IurOlLkMNyz3waEtJet5pb8+g48WTo=;
        b=mhmbAILOOiQWTBpMQ5VpIRQcefCxR37WTaYN+hMCKvlkmRG3VRsxD3xttAt7RkGFQT
         7CVL2CFl1XeB12h6wn+oRt8xHCWfGQwwE03fvqF7RORkxUkEofHRCnFrL2pFvFK3iQc4
         rd9B4uL9Y7NNYGEbR/lTQLJwuY7Zu3dxAR9GHcV+eeQkSwYRWJce6Btzn8SF+HXQQWnu
         JVthJTFQrWsYm8TubyUpNTpDOC6lK9uQ0XBdcwrBluXOxdT1CI8dMWfnJUKZVCwzuTLU
         wqW6HMKt709GSnW9xnHrIjMwQ8wvw04oyjigeXH+FRBUPjN55RTXf9TklL0vxKgy8iAQ
         mvCA==
X-Gm-Message-State: APuU4Z+n54GVPkFj4gqZBRx3mIjqNGOHNDtFSklVkjeezC4nK4vKmo2t
	Uwa2iEVxh6EFpwlCADtTBRIRcwOIlHvICbHR1UTZ55rmk1a+pJp1i6qNsXd9zE+k
X-Gm-Gg: AZFdTZceg/XNkkHRKj/YeKUeTGo7ghLcOxXp5E3XOKbu6Uf3pt+ZgGz2rD9x5GbMs1y
	EkSky1deUryVDWkcE0B2eqfVT2qiAwf3OvhJFjGB2IGAPm/VvLSF6IWeOXcXCCNyJeUb3N1QumE
	xVbULwf+NdPj+qa8pTelH6mG6VzEDkph6FG7nI2stKO6lqXZ5GyzMxPYlnzFKqybOLvQRsFtCOk
	v+ya/yK03j2AN4X8yV1b44L2PBeHHxTz6hCDn8tW6nFVWT62z7qHsPen8UKomFGSNUQsA7uETxn
	Oyye0etwoykSUXfYImeWtebQQN4+CaGIbX7bCmyIDxky6Pk7i53VBLKv5sqltTv8KiCxoL7IHTo
	iau+xfU/VAYDHyR3tFByHtWJwC3oH85uOziqH5GmCnZ4QDSWt6nUV0BciZXF23NqlOEKcLx2ntC
	Qaj9Dn6XGkjHokPm3RSEXrTucSmrNXwP6KNdIrLkqAIITk4ycC7mUbgUnDgf+K8i3461C7z1bsp
	DVzcnVeHxFjfZa1zNVEE2EX3vmQDeNnD7pkykS50bCG6QWyYyFLMDcnql98PhIJKnXrQZ4YNcAZ
	Lx3IxNr1eDEpTU1OM95HXoOG4bQLHpvAYxqrrZULdzn2sRdPBybouzwGb1FgsMyZJkkXQDtAbXp
	gd/csoHzauY+/4GBHQGKWf7a6Hlr4ETV4/Mkv5+t5FWOy23fsK/sn+KIr7Vu0uYqSt/2PPYFEXD
	ALDHH1Gwc9Pt4IX2wOiAQp2cZfo3hNyfsXrEtcSICW3zOhiAkyctyvxtblHw4eUf4pjKAU
X-Received: by 2002:a05:622a:1a8b:b0:535:23ee:eb7f with SMTP id d75a77b69052e-5602fbe73b7mr1244381cf.1.1797275868253;
        Mon, 14 Dec 2026 11:17:48 -0800 (PST)
Received: from fedora (ec2-52-70-167-183.compute-1.amazonaws.com. [52.70.167.183])
        by smtp.gmail.com with ESMTPSA id d75a77b69052e-55f2fd49a91sm47384401cf.13.2026.12.14.11.17.47
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 11:17:48 -0800 (PST)
From: Stephen Smalley <stephen.smalley.work@gmail.com>
To: selinux@vger.kernel.org
Cc: Stephen Smalley <stephen.smalley.work@gmail.com>
Subject: [RFC PATCH 17/33] libsepol: sort the booleans of a conditional before precomputing its values
Date: Mon, 14 Dec 2026 14:16:45 -0500
Message-ID: <20261214191702.217800-17-stephen.smalley.work@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261214191702.217800-1-stephen.smalley.work@gmail.com>
References: <20261214191702.217800-1-stephen.smalley.work@gmail.com>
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

cond_normalize_expr() numbers the booleans of a conditional expression
in the order in which they first appear and uses that number as the bit
position in the index of the precomputed values in expr_pre_comp.
cond_expr_equal() compares the booleans of two expressions as a set and
then compares those values, so expressions that differ only in which
boolean is which, e.g. "debug && !lockdown" and "lockdown && !debug",
have the same values and compare equal. The rules of the second
conditional are then merged into the first one, under the wrong
condition; with tunables, a rule can become unconditional.

Sort the booleans before the values are computed, so that the values
do not depend on the order in which the booleans appear and equal
values mean equal conditions. All lookups normalize the node just
before cond_node_find(), and neither bool_ids nor expr_pre_comp is
written to a binary policy. As a side effect, the same condition
written with its booleans in another order is now recognized as such
and its rules are merged into one node.

Add test_conditional_order to "make -C libsepol test".

Reference: ANT-2026-BDMO6N7D
Fixes: 13cd4c896068 ("initial import from svn trunk revision 2950")
Signed-off-by: Stephen Smalley <stephen.smalley.work@gmail.com>
---
 libsepol/src/conditional.c                    |  13 +-
 libsepol/tests/.gitignore                     |   1 +
 libsepol/tests/Makefile                       |  11 +-
 .../tests/regression/test_conditional_order.c | 177 ++++++++++++++++++
 4 files changed, 199 insertions(+), 3 deletions(-)
 create mode 100644 libsepol/tests/regression/test_conditional_order.c

diff --git a/libsepol/src/conditional.c b/libsepol/src/conditional.c
index 283ffe274a92..248500fe2630 100644
--- a/libsepol/src/conditional.c
+++ b/libsepol/src/conditional.c
@@ -345,7 +345,7 @@ int cond_normalize_expr(policydb_t *p, cond_node_t *cn)
 	cond_av_list_t *tmp;
 	unsigned int i, j, orig_value[COND_MAX_BOOLS];
 	int k;
-	uint32_t test = 0x0;
+	uint32_t test = 0x0, id;
 	avrule_t *tmp2;
 
 	cn->nbools = 0;
@@ -403,6 +403,17 @@ int cond_normalize_expr(policydb_t *p, cond_node_t *cn)
 
 	/* only precompute for exprs with <= COND_AX_BOOLS */
 	if (cn->nbools <= COND_MAX_BOOLS) {
+		/* sort the bools: each of them is one bit of the index into
+		 * the precomputed values, so their order must not depend on
+		 * where they first appear in the expression or two equal
+		 * expressions would not get equal precomputed values */
+		for (i = 1; i < cn->nbools; i++) {
+			id = cn->bool_ids[i];
+			for (j = i; j > 0 && cn->bool_ids[j - 1] > id; j--)
+				cn->bool_ids[j] = cn->bool_ids[j - 1];
+			cn->bool_ids[j] = id;
+		}
+
 		/* save the default values for the bools so we can play with them */
 		for (i = 0; i < cn->nbools; i++) {
 			orig_value[i] =
diff --git a/libsepol/tests/.gitignore b/libsepol/tests/.gitignore
index e2c3eb787c49..f6a41b370746 100644
--- a/libsepol/tests/.gitignore
+++ b/libsepol/tests/.gitignore
@@ -1,2 +1,3 @@
 libsepol-tests
 /regression/test_conditional_count
+/regression/test_conditional_order
diff --git a/libsepol/tests/Makefile b/libsepol/tests/Makefile
index a47b452d9693..01bf982bf961 100644
--- a/libsepol/tests/Makefile
+++ b/libsepol/tests/Makefile
@@ -58,6 +58,7 @@ $(EXE): $(objs) $(parserobjs) $(LIBSEPOL)
 
 clean: 
 	rm -f $(objs) $(EXE) regression/test_conditional_count
+	rm -f regression/test_conditional_order
 	rm -f $(policies)
 	rm -f policies/test-downgrade/policy.hi policies/test-downgrade/policy.lo
 
@@ -67,7 +68,7 @@ clean:
 #   you should either link runtime to your application or manually preload it with LD_PRELOAD
 #
 # when the source code is built with ASan
-test: $(EXE) $(policies) test-conditional-count
+test: $(EXE) $(policies) test-conditional-count test-conditional-order
 	$(ENV) -i $(MKDIR) -p policies/test-downgrade
 	../../checkpolicy/checkpolicy -M policies/test-cond/refpolicy-base.conf -o policies/test-downgrade/policy.hi	
 	./$(EXE)
@@ -78,4 +79,10 @@ regression/test_conditional_count: regression/test_conditional_count.c $(LIBSEPO
 test-conditional-count: regression/test_conditional_count
 	./regression/test_conditional_count
 
-.PHONY: all policies clean test test-conditional-count
+regression/test_conditional_order: regression/test_conditional_order.c $(LIBSEPOL)
+	$(CC) $(CPPFLAGS) $(CFLAGS) $(LDFLAGS) -o $@ $< $(LIBSEPOL)
+
+test-conditional-order: regression/test_conditional_order
+	./regression/test_conditional_order
+
+.PHONY: all policies clean test test-conditional-count test-conditional-order
diff --git a/libsepol/tests/regression/test_conditional_order.c b/libsepol/tests/regression/test_conditional_order.c
new file mode 100644
index 000000000000..cde198557ccd
--- /dev/null
+++ b/libsepol/tests/regression/test_conditional_order.c
@@ -0,0 +1,177 @@
+#include <assert.h>
+#include <stdio.h>
+#include <string.h>
+
+#include <sepol/cil/cil.h>
+#include <sepol/policydb/avtab.h>
+#include <sepol/policydb/conditional.h>
+#include <sepol/policydb/hashtab.h>
+#include <sepol/policydb/policydb.h>
+
+#define NBOOLS 5
+
+struct cond {
+	const char *cil;
+	int (*eval)(const int *v);
+};
+
+static const char *const bool_names[NBOOLS] = { "a", "b", "c", "d", "e" };
+
+static int eval_a_not_b(const int *v)
+{
+	return v[0] && !v[1];
+}
+
+static int eval_b_not_a(const int *v)
+{
+	return v[1] && !v[0];
+}
+
+static int eval_ab_c(const int *v)
+{
+	return (v[0] || v[1]) && v[2];
+}
+
+static int eval_ca_b(const int *v)
+{
+	return (v[2] || v[0]) && v[1];
+}
+
+static int eval_a_not_b_cde(const int *v)
+{
+	return v[0] && !v[1] && v[2] && v[3] && v[4];
+}
+
+static int eval_b_not_a_cde(const int *v)
+{
+	return v[1] && !v[0] && v[2] && v[3] && v[4];
+}
+
+static int eval_a_b(const int *v)
+{
+	return v[0] && v[1];
+}
+
+static int eval_a_or_bc(const int *v)
+{
+	return v[0] || (v[1] && !v[2]);
+}
+
+static const struct cond a_not_b = { "(and a (not b))", eval_a_not_b };
+static const struct cond b_not_a = { "(and b (not a))", eval_b_not_a };
+static const struct cond ab_c = { "(and (or a b) c)", eval_ab_c };
+static const struct cond ca_b = { "(and (or c a) b)", eval_ca_b };
+static const struct cond a_not_b_cde = {
+	"(and (and a (not b)) (and c (and d e)))", eval_a_not_b_cde
+};
+static const struct cond b_not_a_cde = {
+	"(and (and b (not a)) (and c (and d e)))", eval_b_not_a_cde
+};
+static const struct cond a_b = { "(and a b)", eval_a_b };
+static const struct cond b_a = { "(and b a)", eval_a_b };
+static const struct cond a_or_bc = { "(or a (and b (not c)))", eval_a_or_bc };
+static const struct cond cb_or_a = { "(or (and (not c) b) a)", eval_a_or_bc };
+
+static int rule_enabled(policydb_t *p, const char *name)
+{
+	const type_datum_t *type = hashtab_search(p->p_types.table, name);
+	const class_datum_t *cls = hashtab_search(p->p_classes.table, "file");
+	avtab_key_t key;
+	avtab_ptr_t node;
+
+	assert(type && cls);
+	key.source_type = type->s.value;
+	key.target_type = type->s.value;
+	key.target_class = cls->s.value;
+	key.specified = AVTAB_ALLOWED;
+	node = avtab_search_node(&p->te_cond_avtab, &key);
+	assert(node && !avtab_search_node_next(node, AVTAB_ALLOWED));
+	return !!(node->key.specified & AVTAB_ENABLED);
+}
+
+/*
+ * Compile a policy with one rule under each of the two conditions and check
+ * how many conditional nodes it has and that each rule is enabled exactly
+ * when its own condition is true.
+ */
+static void check_pair(const struct cond *first, const struct cond *second,
+		       unsigned int nodes)
+{
+	const char *base =
+		"(handleunknown deny) (mls false) "
+		"(sid kernel) (sidorder (kernel)) "
+		"(sensitivity s0) (sensitivityorder (s0)) "
+		"(user system_u) (role test_r) (type test_t) "
+		"(userrole system_u test_r) (roletype test_r test_t) "
+		"(userlevel system_u (s0)) (userrange system_u ((s0) (s0))) "
+		"(sidcontext kernel (system_u test_r test_t ((s0) (s0)))) "
+		"(class file (read write)) (classorder (file)) "
+		"(allow test_t self (file (read))) "
+		"(type t1) (type t2) "
+		"(boolean a false) (boolean b false) (boolean c false) "
+		"(boolean d false) (boolean e false) ";
+	char text[2048];
+	cil_db_t *db;
+	sepol_policydb_t *compiled;
+	policydb_t *p;
+	cond_node_t *cond;
+	cond_bool_datum_t *bools[NBOOLS];
+	size_t used;
+	unsigned int i, state, count = 0;
+	int n, v[NBOOLS];
+
+	used = strlen(base);
+	memcpy(text, base, used + 1);
+	n = snprintf(text + used, sizeof(text) - used,
+		     "(booleanif %s (true (allow t1 self (file (write)))))",
+		     first->cil);
+	assert(n > 0 && (size_t)n < sizeof(text) - used);
+	used += n;
+	n = snprintf(text + used, sizeof(text) - used,
+		     "(booleanif %s (true (allow t2 self (file (write)))))",
+		     second->cil);
+	assert(n > 0 && (size_t)n < sizeof(text) - used);
+	used += n;
+	cil_db_init(&db);
+	assert(cil_add_file(db, "conditional-order.cil", text, used) == 0);
+	assert(cil_compile(db) == 0);
+	assert(cil_build_policydb(db, &compiled) == 0);
+	p = &compiled->p;
+
+	for (cond = p->cond_list; cond; cond = cond->next)
+		count++;
+	assert(count == nodes);
+	if (nodes == 2)
+		assert(!cond_expr_equal(p->cond_list, p->cond_list->next));
+
+	for (i = 0; i < NBOOLS; i++) {
+		bools[i] = hashtab_search(p->p_bools.table, bool_names[i]);
+		assert(bools[i]);
+	}
+	for (state = 0; state < (1U << NBOOLS); state++) {
+		for (i = 0; i < NBOOLS; i++) {
+			v[i] = !!(state & (1U << i));
+			bools[i]->state = v[i];
+		}
+		assert(evaluate_conds(p) == 0);
+		assert(rule_enabled(p, "t1") == first->eval(v));
+		assert(rule_enabled(p, "t2") == second->eval(v));
+	}
+
+	sepol_policydb_free(compiled);
+	cil_db_destroy(&db);
+}
+
+int main(void)
+{
+	/* the same booleans used differently: the conditions stay apart */
+	check_pair(&a_not_b, &b_not_a, 2);
+	check_pair(&b_not_a, &a_not_b, 2);
+	check_pair(&ab_c, &ca_b, 2);
+	check_pair(&a_not_b_cde, &b_not_a_cde, 2);
+	/* the same condition written in another order: still merged */
+	check_pair(&a_b, &b_a, 1);
+	check_pair(&a_or_bc, &cb_or_a, 1);
+	puts("conditional order: 6 pairs of conditions passed");
+	return 0;
+}
-- 
2.56.1

