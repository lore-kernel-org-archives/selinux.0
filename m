Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.222.171
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798492093;
	b=Z1K8WnxbONTdsMyaYFNXfp0WiIQs+FRRV9aVIEQnd8k51siRmtBvcdpwsTiOAJYOsjtB
	 MV0CivxOe2xEC6OVqLnAB8SHpUKsKP17YAezEmUVOa8pWsczGjJuSXiDOfOWAQzewlLDO
	 41pG9BMrzLAJYA4y3lZIOoWY9GvUBVRayhGCrZkC+T2VyCULU4Q8ixgqiTG++XQ6Zdohm
	 vQYOwuH1OJmDkyPgGsWWuQFpyP8Hki4q2dsIWNaQh+ljhT8qIYJ66ueQXaukPaT7bzPhL
	 1N61pEEBhw7LhmFeUXw2ROtKeCtloGKnHgrjhsHxXfRy4LWowvPp1l59I+QcItgJ14Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798492093;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=HYbozT4FiKPU3waWC7Gb2p8YO84+ZkSY+gK49YQ7vWU=;
	b=biembUEwqiVkxcLfO3LMs2AJMKAjSoG3C9OXenUxPP1Rp4/JLal3M42MSEzyl7HF4MAC
	 tMxbXW1/n5jPcncslwL+ilrikeShwsQ2bnQMVC9REWzU7bTpu0Ws33xKZe3szPWVUy0qZ
	 rNuJuK8pxVQ96R3TOeGBjJgk7LdUU4RlNhjIIXHj3MwzIdIxZUZVRAZ+Sr0JyGQy3g4Ht
	 tP/YVe44rLM+/OzTwcYLib9JfSRKNfQvlh6Code3culiP00Ngumodbu1Y2CTvTUwSS2bM
	 QIzIDIUUnOzpVP9peqxjE3mlTQObRTqqgNbnvTTqHuntTMFBEGW/aQ0yQrfZJMPC4VA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=mJ7tF9AR;
	arc=none smtp.remote-ip=209.85.222.171
Received: from mail-qk1-f171.google.com (mail-qk1-f171.google.com [209.85.222.171])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C5F75606A69C
	for <selinux@vger.kernel.org>; Mon, 28 Dec 2026 21:08:12 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C5F75606A69C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=mJ7tF9AR
Received: by mail-qk1-f171.google.com with SMTP id af79cd13be357-930c0f9c1b1so779979885a.1
        for <selinux@vger.kernel.org>; Mon, 28 Dec 2026 13:08:12 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798492092; x=1799096892; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=HYbozT4FiKPU3waWC7Gb2p8YO84+ZkSY+gK49YQ7vWU=;
        b=mJ7tF9ARgIrWYpRIfJ6eOg6QatT/Bhh2NHop8MlxCBRPQELOzWzgb6fZgwRgeKGkLi
         R3rvIN69D/y/QV+ci0HhCJ1AFbA9IDlTUmpLbS9DTRr56oUbg0oTS3nIoK6eKfsIxBuX
         wOFb17OBjJsHBe1fiwFVQbhy0mKk+vT9mwnwBRI7giCVzDEiUKcECH5KYTaxuW753lzr
         qfmXluLIiuijRBiD5St4KN97vzvrv45atyc2d9Fk5ihegFlkslGcqyQK9f0pKB9nG//1
         P9z1PJJ5PiIdl2NIjWh6DBZOlqTCsw4+Jw5HOREsEXMAN+BRyVYjufaK1MjHNfZDg+TF
         eYLw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798492092; x=1799096892;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=HYbozT4FiKPU3waWC7Gb2p8YO84+ZkSY+gK49YQ7vWU=;
        b=Nrhn1r43OmvZ/BTKEPWrNRtaTGAQkMvJPza4qudhNAFgakEtJlCXAjqeJEGphmfCMZ
         S29t9Z3wqvB/jRdZY/q1F+2PBSoylkz9YTE/8YT3K/2NtYP7XYbMVpnygS35TUjTf1ex
         XHr4zumoSxUvP87Ggf8041uxt36nB/STOtzLPMBaQ+CRDM3k5A0CeIMuKyqyjpP060kq
         2Sor8H04WIH/qht7DxEQyOTOBlV6TS+bGih5F1h7lRgXQXySyzw8RIO4FD+TPXiH616Z
         1DVlfRhYTyghRaGeAaxpIF2fQlTeE929ODIwy0il6oWyHeXt1WAD7WckIIqWSm+Dih7I
         o1RQ==
X-Gm-Message-State: AB4q+uHXiSC8JtdOejvEgNQLppRBMjIJf/Z3dRRnkNc6zjXGHWvvYSDJ
	dggsp3PTazVBI32eY9k0UxBStci43hF+9YZa6lvhQ8UV9TKDhl+s+XGYxQrqNoX5
X-Gm-Gg: AZFdTZdb7nhc6cjJr8PDSci4yglAemMy1JGNpjpGGEO3knjs9OorNebQQ4t8jA7us+H
	wDZEFXgthj1xTH9rNF3Sex1EWqaZkJ1sgzUFTeFzwBTh+Osia/ZCVrNsDuLvbNznepTkCBvLzd1
	9srG5T40PZS93WL58Y4NhsB5gg1gWbqoJkvnKsOYdbYU5NldW+maNyPbCMQqhM5PaHZmrsSW9bt
	0Liima+ZgrMMXeeCOjqGnvYMNzxy10Cy2srEi6BtO4OTl94sR0grjT8M7GDUJLufzS7Cwu0Ou47
	bTSQ3BNEjEUrU1zZ0PjH4QcPayNBPBXgIzwaAGo12ySbAYUl6oRikph+gVI+kioeMISNjxaUTSz
	+xdwLFHYYpUrgef5CSLVsyL+0hu3n0rCKX0WEf67fOLCBU5oi/uFe8e+76LTlQvmxdD4zTHnxcO
	dBdbftAcpln64DmXf3w7PCQCFKKvuwTA9fLsE1qkV5wrEvQ8hDLYVZnuap4zrbNkhpB6rJ6BV8e
	NbbVZc2DTUyI2VnwLxiYkKCaOR2pDCC2yzVOWkAUkcdkutED+esXq4153+0HSyoL1szVXl7FDp3
	DNVAzJc4sK7gxHP0MtFKomMnDemLq1mpzukjL+eI0Vbzc65nrae6nFks/EmB9hU4HLjl28nC/mB
	3UI0y0yVzZ63APh10XEfftCuzVMpNgrlQlCCkluyz2fegfI2hy7r39igeHWXD4Dl5XU9wlM4p8J
	tCUl37Y4y6NleLN4K5vDVQNqNNFJeCGFk3PbFYPqdo5Zsf0QAClviy3s5TNUA0rOpRs7UW6GzOv
	JM6IHW0wa96+nsigw==
X-Received: by 2002:a05:620a:4628:b0:94c:b7c7:dba7 with SMTP id af79cd13be357-9562b365ddbmr3584228585a.55.1798492091776;
        Mon, 28 Dec 2026 13:08:11 -0800 (PST)
Received: from fedora (ec2-52-70-167-183.compute-1.amazonaws.com. [52.70.167.183])
        by smtp.gmail.com with ESMTPSA id af79cd13be357-951df9f7de6sm2206175685a.26.2026.12.28.13.08.11
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 28 Dec 2026 13:08:11 -0800 (PST)
From: Stephen Smalley <stephen.smalley.work@gmail.com>
To: selinux@vger.kernel.org
Cc: plautrba@redhat.com,
	omosnacek@gmail.com,
	jason@perfinion.com,
	jwcart2@gmail.com,
	cathy.hu@suse.com,
	Stephen Smalley <stephen.smalley.work@gmail.com>
Subject: [PATCH 104/423] libsepol/cil: write notself and other targets to policy.conf by type
Date: Mon, 28 Dec 2026 16:00:55 -0500
Message-ID: <20261228210648.3758819-104-stephen.smalley.work@gmail.com>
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

secil2conf writes a rule with the target notself or other with that
keyword as the target:

    (allow apps notself (file (read)))

    allow apps notself : file { read };

policy.conf has neither keyword, and checkpolicy fails with

    ERROR 'unknown type notself' at token ';'

The same holds for the rules that a deny rule leaves behind, which
can have the target other.

Write such a rule once for each type of its source, with the types
that it covers as the targets: all other types for notself, the
other types of the source attribute for other, and no rule when
there are none.  This is how the rule is expanded for the kernel
policy.  A neverallow rule for notself is written with the target
~type, which checkpolicy accepts in neverallow rules.  The targets
are written one per line, as checkpolicy cannot read a line of more
than 8 KiB.

Fixes: e55621c0325a ("libsepol/cil: Add notself and other support to CIL")
Reference: ANT-2026-J3P2AIYP
Signed-off-by: Stephen Smalley <stephen.smalley.work@gmail.com>
---
 libsepol/cil/src/cil_policy.c         | 120 ++++++++--
 libsepol/tests/libsepol-tests.c       |   2 +
 libsepol/tests/test-cil-policy-conf.c | 309 ++++++++++++++++++++++++++
 libsepol/tests/test-cil-policy-conf.h |  10 +
 4 files changed, 422 insertions(+), 19 deletions(-)
 create mode 100644 libsepol/tests/test-cil-policy-conf.c
 create mode 100644 libsepol/tests/test-cil-policy-conf.h

diff --git a/libsepol/cil/src/cil_policy.c b/libsepol/cil/src/cil_policy.c
index f04761b9a757..eeff5c68fc72 100644
--- a/libsepol/cil/src/cil_policy.c
+++ b/libsepol/cil/src/cil_policy.c
@@ -1202,10 +1202,65 @@ static void cil_xperms_to_policy(FILE *out, struct cil_permissionx *permx)
 	fprintf(out, " }");
 }
 
-static void cil_av_rulex_to_policy(FILE *out, struct cil_avrule *rule)
+/*
+ * policy.conf has no notself or other target. A rule with one of them is
+ * written once for each type of its source with the targets given by type,
+ * which is also how such a rule is expanded for the binary policy. Write
+ * "<kind> <source> <targets>" for the source type with value s. Returns
+ * CIL_FALSE without writing anything if the source does not contain that type
+ * or the rule has no targets for it.
+ */
+static int cil_notself_other_to_policy(FILE *out, struct cil_db *db,
+				       const char *kind,
+				       struct cil_avrule *rule, unsigned int s)
+{
+	struct cil_symtab_datum *src = rule->src;
+	struct cil_symtab_datum *tgt = rule->tgt;
+	const char *name = DATUM(db->val_to_type[s])->fqn;
+	ebitmap_t *attr_types = NULL;
+	unsigned int t;
+	int other = tgt->fqn == CIL_KEY_OTHER;
+	int first = CIL_TRUE;
+
+	if (FLAVOR(src) == CIL_TYPEATTRIBUTE) {
+		attr_types = ((struct cil_typeattribute *)src)->types;
+		if (!ebitmap_get_bit(attr_types, s))
+			return CIL_FALSE;
+	} else if (src != DATUM(db->val_to_type[s])) {
+		return CIL_FALSE;
+	}
+
+	if (!other && rule->rule_kind == CIL_AVRULE_NEVERALLOW) {
+		/* checkpolicy accepts a complement in neverallow rules only */
+		fprintf(out, "%s %s ~%s", kind, name, name);
+		return CIL_TRUE;
+	}
+
+	for (t = 0; t < (unsigned int)db->num_types; t++) {
+		if (t == s)
+			continue;
+		if (other && (!attr_types || !ebitmap_get_bit(attr_types, t)))
+			continue;
+		if (first) {
+			fprintf(out, "%s %s {", kind, name);
+			first = CIL_FALSE;
+		}
+		/* one per line: checkpolicy limits the length of a line */
+		fprintf(out, "\n\t%s", DATUM(db->val_to_type[t])->fqn);
+	}
+	if (first)
+		return CIL_FALSE;
+	fprintf(out, "\n}");
+
+	return CIL_TRUE;
+}
+
+static void cil_av_rulex_to_policy(FILE *out, struct cil_db *db,
+				   struct cil_avrule *rule)
 {
 	const char *kind;
 	struct cil_symtab_datum *src, *tgt;
+	unsigned int s;
 
 	src = rule->src;
 	tgt = rule->tgt;
@@ -1228,17 +1283,30 @@ static void cil_av_rulex_to_policy(FILE *out, struct cil_avrule *rule)
 		break;
 	}
 
-	fprintf(out, "%s %s %s : ", kind, src->fqn, tgt->fqn);
-	cil_xperms_to_policy(out, rule->perms.x.permx);
-	fprintf(out, ";\n");
+	if (tgt->fqn != CIL_KEY_NOTSELF && tgt->fqn != CIL_KEY_OTHER) {
+		fprintf(out, "%s %s %s : ", kind, src->fqn, tgt->fqn);
+		cil_xperms_to_policy(out, rule->perms.x.permx);
+		fprintf(out, ";\n");
+		return;
+	}
+
+	for (s = 0; s < (unsigned int)db->num_types; s++) {
+		if (cil_notself_other_to_policy(out, db, kind, rule, s)) {
+			fprintf(out, " : ");
+			cil_xperms_to_policy(out, rule->perms.x.permx);
+			fprintf(out, ";\n");
+		}
+	}
 }
 
-static void cil_av_rule_to_policy(FILE *out, struct cil_avrule *rule)
+static void cil_av_rule_to_policy(FILE *out, struct cil_db *db,
+				  struct cil_avrule *rule)
 {
 	const char *kind;
 	struct cil_symtab_datum *src, *tgt;
 	struct cil_list *classperms_strs;
 	struct cil_list_item *i1;
+	unsigned int s;
 
 	src = rule->src;
 	tgt = rule->tgt;
@@ -1265,8 +1333,16 @@ static void cil_av_rule_to_policy(FILE *out, struct cil_avrule *rule)
 	cil_classperms_to_strings(rule->perms.classperms, classperms_strs);
 	cil_list_for_each(i1, classperms_strs) {
 		char *cp_str = i1->data;
-		fprintf(out, "%s %s %s : %s;\n", kind, src->fqn, tgt->fqn,
-			cp_str);
+		if (tgt->fqn != CIL_KEY_NOTSELF && tgt->fqn != CIL_KEY_OTHER) {
+			fprintf(out, "%s %s %s : %s;\n", kind, src->fqn,
+				tgt->fqn, cp_str);
+		} else {
+			for (s = 0; s < (unsigned int)db->num_types; s++) {
+				if (cil_notself_other_to_policy(out, db, kind,
+								rule, s))
+					fprintf(out, " : %s;\n", cp_str);
+			}
+		}
 		free(cp_str);
 	}
 	cil_list_destroy(&classperms_strs, CIL_FALSE);
@@ -1362,6 +1438,7 @@ static void cil_typeneveraudit_to_policy(FILE *out,
 
 struct block_te_rules_extra {
 	FILE *out;
+	struct cil_db *db;
 	enum cil_flavor flavor;
 	uint32_t rule_kind;
 };
@@ -1392,9 +1469,11 @@ static int __cil_block_te_rules_to_policy_helper(struct cil_tree_node *node,
 			struct cil_avrule *rule = node->data;
 			if (args->rule_kind == rule->rule_kind) {
 				if (rule->is_extended) {
-					cil_av_rulex_to_policy(args->out, rule);
+					cil_av_rulex_to_policy(args->out,
+							       args->db, rule);
 				} else {
-					cil_av_rule_to_policy(args->out, rule);
+					cil_av_rule_to_policy(args->out,
+							      args->db, rule);
 				}
 			}
 		}
@@ -1436,12 +1515,13 @@ static int __cil_block_te_rules_to_policy_helper(struct cil_tree_node *node,
 	return SEPOL_OK;
 }
 
-static void cil_block_te_rules_to_policy(FILE *out, struct cil_tree_node *start,
-					 int mls)
+static void cil_block_te_rules_to_policy(FILE *out, struct cil_db *db,
+					 struct cil_tree_node *start, int mls)
 {
 	struct block_te_rules_extra args;
 
 	args.out = out;
+	args.db = db;
 
 	args.flavor = CIL_TYPEPERMISSIVE;
 	args.rule_kind = 0;
@@ -1510,6 +1590,7 @@ static void cil_block_te_rules_to_policy(FILE *out, struct cil_tree_node *start,
 
 struct te_rules_extra {
 	FILE *out;
+	struct cil_db *db;
 	int mls;
 };
 
@@ -1554,13 +1635,13 @@ static int __cil_te_rules_to_policy_helper(struct cil_tree_node *node,
 					CIL_TRUE);
 		fprintf(args->out, " {\n");
 		if (true_node != NULL) {
-			cil_block_te_rules_to_policy(args->out, true_node,
-						     args->mls);
+			cil_block_te_rules_to_policy(args->out, args->db,
+						     true_node, args->mls);
 		}
 		if (false_node != NULL) {
 			fprintf(args->out, "} else {\n");
-			cil_block_te_rules_to_policy(args->out, false_node,
-						     args->mls);
+			cil_block_te_rules_to_policy(args->out, args->db,
+						     false_node, args->mls);
 		}
 		fprintf(args->out, "}\n");
 		*finished = CIL_TREE_SKIP_HEAD;
@@ -1573,15 +1654,16 @@ static int __cil_te_rules_to_policy_helper(struct cil_tree_node *node,
 	return SEPOL_OK;
 }
 
-static void cil_te_rules_to_policy(FILE *out, struct cil_tree_node *head,
-				   int mls)
+static void cil_te_rules_to_policy(FILE *out, struct cil_db *db,
+				   struct cil_tree_node *head, int mls)
 {
 	struct te_rules_extra args;
 
 	args.out = out;
+	args.db = db;
 	args.mls = mls;
 
-	cil_block_te_rules_to_policy(out, head, mls);
+	cil_block_te_rules_to_policy(out, db, head, mls);
 	cil_tree_walk(head, __cil_te_rules_to_policy_helper, NULL, NULL, &args);
 }
 
@@ -2116,7 +2198,7 @@ void cil_gen_policy(FILE *out, struct cil_db *db)
 	cil_typebounds_to_policy(out, lists[CIL_LIST_TYPE]);
 	cil_typeattributes_to_policy(out, lists[CIL_LIST_TYPE],
 				     lists[CIL_LIST_TYPEATTRIBUTE]);
-	cil_te_rules_to_policy(out, head, db->mls);
+	cil_te_rules_to_policy(out, db, head, db->mls);
 
 	cil_roles_to_policy(out, lists[CIL_LIST_ROLE]);
 	cil_role_types_to_policy(out, lists[CIL_LIST_ROLE],
diff --git a/libsepol/tests/libsepol-tests.c b/libsepol/tests/libsepol-tests.c
index 9774a47428a0..0defe5a5a00b 100644
--- a/libsepol/tests/libsepol-tests.c
+++ b/libsepol/tests/libsepol-tests.c
@@ -23,6 +23,7 @@
 #include "test-ebitmap.h"
 #include "test-linker.h"
 #include "test-cil-netifcon.h"
+#include "test-cil-policy-conf.h"
 #include "test-expander.h"
 #include "test-expander-xperms.h"
 #include "test-deps.h"
@@ -90,6 +91,7 @@ static bool do_tests(int interactive, int verbose)
 	DECLARE_SUITE(cond_normalize);
 	DECLARE_SUITE(linker);
 	DECLARE_SUITE(cil_netifcon);
+	DECLARE_SUITE(cil_policy_conf);
 	DECLARE_SUITE(expander);
 	DECLARE_SUITE(expander_xperms);
 	DECLARE_SUITE(deps);
diff --git a/libsepol/tests/test-cil-policy-conf.c b/libsepol/tests/test-cil-policy-conf.c
new file mode 100644
index 000000000000..5f7a5cf0d94a
--- /dev/null
+++ b/libsepol/tests/test-cil-policy-conf.c
@@ -0,0 +1,309 @@
+#include "test-cil-policy-conf.h"
+
+#include "helpers.h"
+#include "parse_util.h"
+
+#include <sepol/cil/cil.h>
+#include <sepol/debug.h>
+#include <sepol/policydb/expand.h>
+#include <sepol/policydb/link.h>
+
+#include <stdio.h>
+#include <stdlib.h>
+#include <string.h>
+#include <unistd.h>
+
+extern int mls;
+
+int cil_policy_conf_test_init(void)
+{
+	return 0;
+}
+
+int cil_policy_conf_test_cleanup(void)
+{
+	return 0;
+}
+
+/*
+ * Every kind of rule that can have a notself or other target, with a type and
+ * with an attribute as the source, followed by rules next to the neverallow
+ * rules that do not violate them.
+ */
+static const char notself_other_cil[] =
+	"(class file (read write append getattr setattr link ioctl))\n"
+	"(class dir (search ioctl))\n"
+	"(classorder (file dir))\n"
+	"(sid kernel)\n"
+	"(sidorder (kernel))\n"
+	"(sensitivity s0)\n"
+	"(sensitivityorder (s0))\n"
+	"(mlsconstrain (file (read)) (eq l1 l2))\n"
+	"(user sysu)\n"
+	"(role sysr)\n"
+	"(type kern)\n"
+	"(userrole sysu sysr)\n"
+	"(roletype sysr kern)\n"
+	"(userlevel sysu (s0))\n"
+	"(userrange sysu ((s0) (s0)))\n"
+	"(sidcontext kernel (sysu sysr kern ((s0) (s0))))\n"
+	"(type app_a)\n"
+	"(type app_b)\n"
+	"(type app_c)\n"
+	"(typeattribute apps)\n"
+	"(typeattributeset apps (app_a app_b))\n"
+	"(typeattribute all_apps)\n"
+	"(typeattributeset all_apps (app_a app_b app_c))\n"
+	"(boolean b false)\n"
+	"(allow apps notself (file (read)))\n"
+	"(allow apps other (file (write)))\n"
+	"(allow app_c notself (file (append)))\n"
+	/* a type has no other types, so this allows nothing */
+	"(allow app_c other (file (append)))\n"
+	"(auditallow apps other (file (write)))\n"
+	"(dontaudit apps notself (file (getattr)))\n"
+	"(allowx apps notself (ioctl file (0x10 0x20)))\n"
+	"(allowx apps other (ioctl dir (range 0x100 0x1ff)))\n"
+	"(booleanif b\n"
+	"    (true (allow apps other (file (getattr))))\n"
+	"    (false (allow all_apps notself (dir (search)))))\n"
+	/* deny turns this into (allow all_apps other (dir (search))) */
+	"(allow all_apps all_apps (dir (search)))\n"
+	"(deny all_apps self (dir (search)))\n"
+	"(neverallow apps notself (file (setattr)))\n"
+	"(neverallow apps other (file (link)))\n"
+	"(neverallowx apps notself (ioctl file (0x30)))\n"
+	"(neverallowx apps other (ioctl dir (0x30)))\n"
+	"(allow app_a self (file (setattr link ioctl)))\n"
+	"(allow app_a kern (file (link)))\n"
+	"(allow app_c app_a (file (setattr link ioctl)))\n"
+	"(allow app_a self (dir (ioctl)))\n"
+	"(allow app_a kern (dir (ioctl)))\n"
+	"(allow app_c app_a (dir (ioctl)))\n";
+
+/*
+ * Compile the policy above and the given rule, write the result as policy.conf
+ * and read that back like checkpolicy. cil_pdb is the kernel policy built from
+ * CIL and conf_pdb the one built from the policy.conf.
+ */
+static void load_notself_other(const char *rule, sepol_policydb_t **cil_pdb,
+			       policydb_t *conf_pdb)
+{
+	char path[] = "/tmp/test-cil-policy-conf-XXXXXX";
+	cil_db_t *db;
+	policydb_t conf_mod;
+	FILE *out;
+	int fd, rc;
+
+	cil_db_init(&db);
+	cil_set_mls(db, mls);
+	/* The caller checks the neverallow rules of the policy.conf */
+	cil_set_disable_neverallow(db, rule != NULL);
+	if (cil_add_file(db, "notself-other.cil", notself_other_cil,
+			 sizeof(notself_other_cil) - 1))
+		CU_FAIL_FATAL("Failed to parse CIL policy");
+	if (rule && cil_add_file(db, "rule.cil", rule, strlen(rule)))
+		CU_FAIL_FATAL("Failed to parse CIL rule");
+	if (cil_compile(db))
+		CU_FAIL_FATAL("Failed to compile CIL policy");
+	if (cil_build_policydb(db, cil_pdb))
+		CU_FAIL_FATAL("Failed to build policy from CIL");
+
+	fd = mkstemp(path);
+	CU_ASSERT_FATAL(fd >= 0);
+	out = fdopen(fd, "w");
+	CU_ASSERT_PTR_NOT_NULL_FATAL(out);
+	cil_write_policy_conf(out, db);
+	CU_ASSERT_FATAL(fclose(out) == 0);
+	cil_db_destroy(&db);
+
+	if (policydb_init(&conf_mod))
+		CU_FAIL_FATAL("Failed to initialize policy");
+	conf_mod.policy_type = POLICY_BASE;
+	conf_mod.mls = mls;
+	conf_mod.policyvers = MOD_POLICYDB_VERSION_MAX;
+	rc = read_source_policy(&conf_mod, path, "test-cil-policy-conf");
+	unlink(path);
+	if (rc)
+		CU_FAIL_FATAL("Failed to read policy.conf written from CIL");
+
+	if (link_modules(NULL, &conf_mod, NULL, 0, 0))
+		CU_FAIL_FATAL("Failed to link base module");
+
+	if (policydb_init(conf_pdb))
+		CU_FAIL_FATAL("Failed to initialize policy");
+
+	if (expand_module(NULL, &conf_mod, conf_pdb, 0, 0))
+		CU_FAIL_FATAL("Failed to expand policy");
+
+	policydb_destroy(&conf_mod);
+}
+
+/* Check the neverallow rules of a policy without reporting the violations */
+static int check_neverallows(policydb_t *p)
+{
+	sepol_handle_t *handle;
+	int rc;
+
+	if ((handle = sepol_handle_create()) == NULL)
+		CU_FAIL_FATAL("Failed to initialize handle");
+
+	sepol_msg_set_callback(handle, NULL, NULL);
+	rc = check_assertions(handle, p, p->global->branch_list->avrules);
+	sepol_handle_destroy(handle);
+
+	return rc;
+}
+
+/*
+ * Each rule of table a must be in table b with the same permissions. Type and
+ * class values differ between the two policies, the names do not.
+ */
+static void check_avtab_equal(policydb_t *pa, avtab_t *a, policydb_t *pb,
+			      avtab_t *b)
+{
+	avtab_ptr_t node;
+	avtab_key_t key;
+	avtab_datum_t *d;
+	avtab_extended_perms_t *xa, *xb;
+	type_datum_t *src, *tgt;
+	class_datum_t *cls;
+	const char *name;
+	unsigned int i;
+
+	CU_ASSERT_EQUAL(a->nel, b->nel);
+
+	for (i = 0; i < a->nslot; i++) {
+		for (node = a->htable[i]; node; node = node->next) {
+			key = node->key;
+			name = pa->p_type_val_to_name[key.source_type - 1];
+			src = hashtab_search(pb->p_types.table, name);
+			CU_ASSERT_PTR_NOT_NULL_FATAL(src);
+			name = pa->p_type_val_to_name[key.target_type - 1];
+			tgt = hashtab_search(pb->p_types.table, name);
+			CU_ASSERT_PTR_NOT_NULL_FATAL(tgt);
+			name = pa->p_class_val_to_name[key.target_class - 1];
+			cls = hashtab_search(pb->p_classes.table, name);
+			CU_ASSERT_PTR_NOT_NULL_FATAL(cls);
+			key.source_type = src->s.value;
+			key.target_type = tgt->s.value;
+			key.target_class = cls->s.value;
+
+			d = avtab_search(b, &key);
+			CU_ASSERT_PTR_NOT_NULL_FATAL(d);
+			if (key.specified & AVTAB_XPERMS) {
+				xa = node->datum.xperms;
+				xb = d->xperms;
+				CU_ASSERT_EQUAL(xa->specified, xb->specified);
+				CU_ASSERT_EQUAL(xa->driver, xb->driver);
+				CU_ASSERT(!memcmp(xa->perms, xb->perms,
+						  sizeof(xa->perms)));
+			} else {
+				CU_ASSERT_EQUAL(d->data, node->datum.data);
+			}
+		}
+	}
+}
+
+/*
+ * policy.conf has neither target, so the rules have to be written for the
+ * types that they cover and give the same policy as the one built from CIL.
+ */
+static void test_cil_policy_conf_notself_other(void)
+{
+	sepol_policydb_t *cil_pdb = NULL;
+	policydb_t conf_pdb;
+
+	load_notself_other(NULL, &cil_pdb, &conf_pdb);
+
+	check_avtab_equal(&cil_pdb->p, &cil_pdb->p.te_avtab, &conf_pdb,
+			  &conf_pdb.te_avtab);
+	check_avtab_equal(&cil_pdb->p, &cil_pdb->p.te_cond_avtab, &conf_pdb,
+			  &conf_pdb.te_cond_avtab);
+	CU_ASSERT(check_neverallows(&conf_pdb) == 0);
+
+	sepol_policydb_free(cil_pdb);
+	policydb_destroy(&conf_pdb);
+}
+
+/* The neverallow rules of the policy.conf must cover what those of CIL do */
+static void test_cil_policy_conf_neverallow(void)
+{
+	static const char *const violations[] = {
+		/* (neverallow apps notself (file (setattr))) */
+		"(allow app_a kern (file (setattr)))",
+		"(allow app_b app_a (file (setattr)))",
+		/* (neverallow apps other (file (link))) */
+		"(allow app_b app_a (file (link)))",
+		/* (neverallowx apps notself (ioctl file (0x30))) */
+		"(allow app_b app_c (file (ioctl)))"
+		"(allowx app_b app_c (ioctl file (0x30)))",
+		/* (neverallowx apps other (ioctl dir (0x30))) */
+		"(allow app_a app_b (dir (ioctl)))"
+		"(allowx app_a app_b (ioctl dir (0x30)))",
+	};
+	sepol_policydb_t *cil_pdb;
+	policydb_t conf_pdb;
+	unsigned int i;
+
+	for (i = 0; i < sizeof(violations) / sizeof(*violations); i++) {
+		cil_pdb = NULL;
+		load_notself_other(violations[i], &cil_pdb, &conf_pdb);
+
+		CU_ASSERT(check_neverallows(&conf_pdb) == -1);
+
+		sepol_policydb_free(cil_pdb);
+		policydb_destroy(&conf_pdb);
+	}
+}
+
+/*
+ * The targets of a rule for many types do not fit into a line that checkpolicy
+ * reads.
+ */
+static void test_cil_policy_conf_many_types(void)
+{
+	enum { TYPES = 1000 };
+	static const char type_fmt[] = "(type many_types_%04u)\n";
+	sepol_policydb_t *cil_pdb = NULL;
+	policydb_t conf_pdb;
+	char *types, *p;
+	unsigned int i;
+
+	types = p = malloc(TYPES * sizeof(type_fmt) + 1);
+	CU_ASSERT_PTR_NOT_NULL_FATAL(types);
+	for (i = 0; i < TYPES; i++)
+		p += sprintf(p, type_fmt, i);
+
+	load_notself_other(types, &cil_pdb, &conf_pdb);
+	free(types);
+
+	CU_ASSERT(cil_pdb->p.te_avtab.nel > 2 * TYPES);
+	check_avtab_equal(&cil_pdb->p, &cil_pdb->p.te_avtab, &conf_pdb,
+			  &conf_pdb.te_avtab);
+	check_avtab_equal(&cil_pdb->p, &cil_pdb->p.te_cond_avtab, &conf_pdb,
+			  &conf_pdb.te_cond_avtab);
+
+	sepol_policydb_free(cil_pdb);
+	policydb_destroy(&conf_pdb);
+}
+
+int cil_policy_conf_add_tests(CU_pSuite suite)
+{
+	if (NULL == CU_add_test(suite, "cil_policy_conf_notself_other",
+				test_cil_policy_conf_notself_other)) {
+		CU_cleanup_registry();
+		return CU_get_error();
+	}
+	if (NULL == CU_add_test(suite, "cil_policy_conf_neverallow",
+				test_cil_policy_conf_neverallow)) {
+		CU_cleanup_registry();
+		return CU_get_error();
+	}
+	if (NULL == CU_add_test(suite, "cil_policy_conf_many_types",
+				test_cil_policy_conf_many_types)) {
+		CU_cleanup_registry();
+		return CU_get_error();
+	}
+	return 0;
+}
diff --git a/libsepol/tests/test-cil-policy-conf.h b/libsepol/tests/test-cil-policy-conf.h
new file mode 100644
index 000000000000..0758e3b3f165
--- /dev/null
+++ b/libsepol/tests/test-cil-policy-conf.h
@@ -0,0 +1,10 @@
+#ifndef TEST_CIL_POLICY_CONF_H__
+#define TEST_CIL_POLICY_CONF_H__
+
+#include <CUnit/Basic.h>
+
+int cil_policy_conf_test_init(void);
+int cil_policy_conf_test_cleanup(void);
+int cil_policy_conf_add_tests(CU_pSuite suite);
+
+#endif
-- 
2.56.1

