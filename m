Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.222.169
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797365412;
	b=zdEvvwdtuSRL7lUkmUqu2bbvXy2y24GAkSbL/f+NcPB1TD+pCLbxM1Inxjtv3UJLV4tm
	 uqg37G6K32WyhBCPbAhLbuPJo19Jfht2E9NicH7f57yIzXWhIS7e+L7YfWkD0kcfLLDyh
	 y3S+eIxDCffStsX06eBujnIkG1MS/GySYnBZgJHUyLJJtn7Tb4QGVOurZhYvEgB+UF2lv
	 pZIZ6MIHxFzLJIaIN9IBPdK2eeNmhoNxo8ngzkiJSsxmTkMdQHuC+BoV76rtxGIKTjtVq
	 IC522LBugSPyH6UcZuFQMqCUlL5TGpB/S1olT9BVDbsk6ZM2SLuA1mlSnXl3DOy7BIQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797365412;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=L/bH2jHcUX+E3IurOlLkMNyz3waEtJet5pb8+g48WTo=;
	b=g8KAy7/CBjiUpeT0L3RmtvPWP/WFWvxnde9yBKFD23g+s7hzU+J3uUqohIj0QsNFyySV
	 CE9aRx/k45Bu/2iiaxwd4wUjYW7jxt7UbIEgS5ZZgDH3VhPCWFGheat7xGgTuqBswrIIO
	 HcdVZ+5xlfOxQ0rDAkl2BlwvbIsm7Y6w09vKpfrD8xAmRUCrrMHPbYx2UMoreWk1hwVcc
	 ze8mQxnrdaOWEyR/nREZnkokTQ3aN0eWXs8zxEami60Bl0hP1VwaRWE/VAkzkw78rdUoG
	 BbRDA7ZSbaFxRl4z5f47re5UabritbUoEJlBFUfmNCi8r/e++GAhmjVblXixTvw7v/g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=zoibcTcc;
	arc=none smtp.remote-ip=209.85.222.169
Received: from mail-qk1-f169.google.com (mail-qk1-f169.google.com [209.85.222.169])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C865A606A324
	for <selinux@vger.kernel.org>; Tue, 15 Dec 2026 20:10:11 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C865A606A324
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=zoibcTcc
Received: by mail-qk1-f169.google.com with SMTP id af79cd13be357-94c3441515fso133282785a.0
        for <selinux@vger.kernel.org>; Tue, 15 Dec 2026 12:10:11 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797365411; x=1797970211; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=L/bH2jHcUX+E3IurOlLkMNyz3waEtJet5pb8+g48WTo=;
        b=zoibcTccGnx0VjsnDsX+Jjk/pdLJfGt6Ok8Eqdqm1NhOz6dlG0e6BFRYPBXVTWLrSv
         ufS88/27cMM1W3D4X4TKlTEnw90aT/ksj3tHw+xdPU9Z2wvEc7qSJD/TSIe1MpUeFPkO
         JDyLscE7nPMwO4DqlkNPNPTpvKZbb3cwJ81c/fUverOo9HHimYP8AXIaKvBGlONKdk5w
         YssedIf7wlF0uYd/Kzx72g4OvWx9m9QKBbXZypwFrl0S00SUcBv68hqVvFlDcwiGL1x3
         9BMUWQPEtSO0gqI3BI1SOsIUls7UvD9/IddEut7LEAD0OtRANxKg+slUaWyBaOp3USpD
         ekgQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797365411; x=1797970211;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=L/bH2jHcUX+E3IurOlLkMNyz3waEtJet5pb8+g48WTo=;
        b=HKYJy7Gmcp8rTyDe1jMY4ck6As9VoJ+qGr/5KFtRETmvBWR/WLlSotD2v4I8349QOD
         PaxxlbRkglN9uBHR8M6WaSpIYdzWOj74vmH0/UO5Ql+Rxypzh0hdMulva4jVEJsaxAdB
         tOt1vDvbEBjFlCp270iNsnTfPJZhmu457rcvY3dVcQGijJQnibaZQl2WLmJ70/j6cHny
         VIg/gHFOXB4Y74wXcLHGCNEx125loF6yKbBMlg5RFgMQVT8DMpq5Is8/j9LIQ1SbUuAB
         rYc9rojO6THFZq/n7IA9tatCEtJJcTEBZPrWtACpT4xa4q1vx6iQPkN73xK/mysRW6pP
         aEaw==
X-Gm-Message-State: AB4q+uGni3yu8K9Iuv1MOupkwmP0blCr+jysu2YW93700s2sivMNxMmu
	PfvEKLC88sJ1Z/OzHiW7s3u2kk9lJGLiGe7/pViw2bE28c5LWZhX6NAJ6nrerXCb
X-Gm-Gg: AZFdTZcLJyOqh3E13URcMdWG50rxqyTR1eJkdVAYIGygp09ezqJqTfn/3HFToFWS4fT
	+zKGvU+WFWFzqEnzhX2K7L6KhlF3qesCWE6XR6y7+EJaF63Zxom1Cj3B32822jyxh3cymZzMGAz
	3rdtWBW5oF1u4FfAezecV4CX0b2f/14Mz+b921qUhJn1Vf4MB6v8484K5qDlxXa5+vOmrKqkCK3
	Ed6ur5vP8Yvrqy1ncTTz409gunkqgOo5aN3m2sU/Zkt2coI20zQpnWB9P6OL02hG8M3fw9ShLHt
	ihOq4NWhq9k/kK6mRMYlUt10KWZ27ot8fu+FSlJqxrNq6mvPUkg4JOsn+GSxRVfVTvlTXFhVwMd
	Pwsy0WkzifR8J80k3IGhRzFnfKn09mFVZKCe6C/xJ5Pq1Liu/6Ws3s+xYDbVhMHlWcmHt+hfXq4
	ixsp/Os7/zD4XeKaj8bAVrOQpuDgWfQg7beiXrxllVG/naTguTMAS8lz3wafiUCMzHQsRgdI9Np
	1uuYd7/Y0XA54tcIBYQpgq8S1fcQ7r7TtJDv55HlyXchGa6qNci69n3GVOBjMm1AUHcRV/cGf0y
	AkohINCUl/UO0tBDokUTgnV0ImGySGppXWbpqoGvpVet659GA2oElvnu3spNoVUud2cWwz1gGuR
	PhHEZyziZSk6/XH4zbW1gO/MIYWa+gsLQt70HcBTgBSdeIw/FwxLQGedaoH6f+/eS38r7rxK3s3
	N71N5vZNwsgHjSNToBKhHfTNVNMyWdzgCr/csFnAt8hlG3t9ZKD7yTs6w5XZIViUGpVdHBh/aVo
	oXgyYTnhb1Td9v2Cg==
X-Received: by 2002:a05:620a:bc7:b0:93e:7ec5:2cfe with SMTP id af79cd13be357-94d470669b6mr49580785a.28.1797365410515;
        Tue, 15 Dec 2026 12:10:10 -0800 (PST)
Received: from fedora (ec2-52-70-167-183.compute-1.amazonaws.com. [52.70.167.183])
        by smtp.gmail.com with ESMTPSA id af79cd13be357-94d3f26c51csm23112685a.36.2026.12.15.12.10.10
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 12:10:10 -0800 (PST)
From: Stephen Smalley <stephen.smalley.work@gmail.com>
To: selinux@vger.kernel.org
Cc: plautrba@redhat.com,
	omosnacek@gmail.com,
	jason@perfinion.com,
	jwcart2@gmail.com,
	cathy.hu@suse.com,
	Stephen Smalley <stephen.smalley.work@gmail.com>
Subject: [PATCH v3 26/42] libsepol: sort the booleans of a conditional before precomputing its values
Date: Tue, 15 Dec 2026 15:09:21 -0500
Message-ID: <20261215200938.397364-26-stephen.smalley.work@gmail.com>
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

