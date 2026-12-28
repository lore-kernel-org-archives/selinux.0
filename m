Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.222.180
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798492166;
	b=UNpXRMgE1BqPT0qeaqb9poQI5FqQBQju8IqhHvjcwZUi6OZDpTT0QbMo2Q1v0unBFREG
	 5d7hbTMZ7WvwVVp18zAuRVR+XgJ6Ca3qkMZpSyvjdo01EflYM/AatZD66MYq8egKxt3WO
	 ssXj6UgzWLIgF3juXWbNU+dkJNEDWPqb04LSTxleKMipVSLo806drvPdF3/1/LR3yH3FJ
	 B5q2MQPV0sqdfk3ee4mjsZdDJd+/YYHDbtaDVerndFLG5zVG+n+g8XIgy9hkkwMGBizPB
	 0ZyXh0GsvaIr6HL4XVcaM2mvaOf9RL/jWXR5B43AwzVLi1z0W9F8nL6/jQGZYXn8Wog==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798492166;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=4scVlSbKV7+c/HzsBctIKvvE9sTNM08jXtmaxYjW1gY=;
	b=NvryghWJTwGu/ix3quojUrEAGLZ36fIQw5EQShnC9i9XTXg2yUMUwohnPqJ4Mc/YZH67
	 SBXQxoBohcr0nGSdzEopY+UZWC0pXSNOzhJTuIXWsvEZ9uwGrmEHA0gF9SZy4jpG7jNxY
	 sbAIvjSQvylLHdQdbjkRHszxeVI1bWYph6E1IUckKtw5oBksAmu2L0XQrHoI8WbRVqifV
	 gzRJ93oZRwWpf51aHYBpaNsIcacphtExgILYoA2+cT4EJfD7cW6OqBA4/wmxdir6dtdoq
	 X35s2elph/lK4sGG7uOa41UvEoS3CToZA3IBq3Ex9HF/aRXMHKTIefss/e8tMl74wXw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=uMcu99Tr;
	arc=none smtp.remote-ip=209.85.222.180
Received: from mail-qk1-f180.google.com (mail-qk1-f180.google.com [209.85.222.180])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D0083606A68A
	for <selinux@vger.kernel.org>; Mon, 28 Dec 2026 21:09:25 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D0083606A68A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=uMcu99Tr
Received: by mail-qk1-f180.google.com with SMTP id af79cd13be357-952643d2dffso734725685a.3
        for <selinux@vger.kernel.org>; Mon, 28 Dec 2026 13:09:25 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798492165; x=1799096965; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=4scVlSbKV7+c/HzsBctIKvvE9sTNM08jXtmaxYjW1gY=;
        b=uMcu99Tr0CPNlnJtcb26pMdmN4WtUDbn4AlFe3X7djjYpfr5QcIW5ol8BdmGo7yqAT
         zvRLiuDSpLwXIEC0fyO8qaSNHHqQCeAghMLmkqvCccIGEkuJ633KsxkPrc1ShazhPn1H
         WoOix9elzkdI6EGhHBAsAJdxWhLoTlrGU88OhBpllXdeTxavxHaodBgE2Od7xuRhWssc
         LUa2CG0/TyRal37woLrIIX0Q7f7nY33B6yvXfQgdNUxx20oVC2cwNYKOmAA68FFblSWG
         9i/S8GLl7fZUgW5rrCMqzAKh+YmAs9NSNi8Me9angr6CelFKRQe+8y3Z0UgyTm7y41sC
         SVuQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798492165; x=1799096965;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=4scVlSbKV7+c/HzsBctIKvvE9sTNM08jXtmaxYjW1gY=;
        b=XGjWpORJgjcrcq2mo6JxvLnPXSSqMqUJXIxNYARyuL69dUIp2Mq1JXq8WtzRR9Sb4o
         50ID8LcAKP5qJhN5ZknXImd9C4TxLW4bGrzmIfinz7rqs305kaqQsVo0CaG8o7GMJIW8
         s413E/dMx/3POwqQ+pkMYgcux/tB9YdMbtCm31mmGHu3SKUIRGBVkdsBYDJnwH2ysJRd
         J8YkVrurZLAkboyUaCBTAKOkHo4w+3TluaRjTBauagg0RqNpcRU/saH9gXyK4tcTuxQu
         Kc95XtLW6v6em2S5lHyi5FdhSqJNPCR/tFYF1mpxWm9Jp7i6hghAxZKwRdYQdH/K9Azn
         LZmg==
X-Gm-Message-State: AB4q+uHZEktCrCh6PbUdh5ELv5388pVCHz8sdLR6Khnlx5VS0+ftjOZ5
	e+hMNRiygXHtEdrMnGvBAkwhB9pXqjel6uFJfyE4y6aw2zf5r60QKnpShasg8r1w
X-Gm-Gg: AZFdTZfIe+5EFwEPmgc55SvqmWrwcCPxnEwNc3YJaC6svXjjJ7qSwmYpZkHX4CftEMA
	vEwplpCNo+A8tuVdhxZUQnGoMZ9uXcXp6vOeFf9dUQp/88O92ctDuX+PLSNdf2GQreWPMVSqYQp
	1VxaqeYxEd/Ln0CwzeiTdcX2BhT9oQQRfuR8z87n6W4N5g6jiybZakDZ06QiNfHACffu3aEzELD
	ZJxyf1Il+vjcDJg+nzw/d41fhqKcIPOdLJwEiJ+3Ksc4lrjWOYgx50jIvrBPxr0o6rb3tOEM3SW
	xzdXDbXvFTrbf1uybuTjITOgijGbtqDBJ3qR23KCQgCioXbf80zbbpUVY0pTlJkI8ofiDr3NGXj
	Ac9JiLKcIoYv4xT3s7UqgFxdJv9Gavugj9Hid86J3f9okkVls4XwMXcuxE+pqacQqroD9x0+kJs
	UXa+mhCGTSnQwWqqX2mcXQWzNs0FQ14XVuk7Ik5MGTIW07Wc3LqKltlNxeg2VdnNX6ReVwyyjqQ
	/AZcedAC7MzQ5SsgOAsmVzbjVwl8D6QFU/pyhBZCwvLpBv3qTdAO6xo+GZhIiFZOCEX+low7C39
	7pY+66sUWgZazwu964lv2TfEFmCYF4zwSBdNht1LJ2GG9ZzPe7UWTXdX69xtGIm8JPo+S88zi/V
	1knCXbxLca/lKV+Wf8J8VopRDLy+SgzbtybOzfC9NMcVe7/eTE472Adddo1cNgiH1tAjmrBecDS
	78djST9DAN5kL+KU4g/OTjUHE7xuTDMrOrPzXRrEtDpZzLWB8BTF3XcxhppiYZ+Xo99Lj9VYFXT
	3IuVGgiigdRU35zlg==
X-Received: by 2002:a05:620a:5405:10b0:93f:5519:5e87 with SMTP id af79cd13be357-95629264339mr2735902985a.4.1798492164777;
        Mon, 28 Dec 2026 13:09:24 -0800 (PST)
Received: from fedora (ec2-52-70-167-183.compute-1.amazonaws.com. [52.70.167.183])
        by smtp.gmail.com with ESMTPSA id af79cd13be357-951df9f7de6sm2206175685a.26.2026.12.28.13.09.24
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 28 Dec 2026 13:09:24 -0800 (PST)
From: Stephen Smalley <stephen.smalley.work@gmail.com>
To: selinux@vger.kernel.org
Cc: plautrba@redhat.com,
	omosnacek@gmail.com,
	jason@perfinion.com,
	jwcart2@gmail.com,
	cathy.hu@suse.com,
	Stephen Smalley <stephen.smalley.work@gmail.com>
Subject: [PATCH 227/423] libsepol/cil: refuse statements that disagree on the level or range of a user
Date: Mon, 28 Dec 2026 16:02:58 -0500
Message-ID: <20261228210648.3758819-227-stephen.smalley.work@gmail.com>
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

Two userlevel statements for one user, or two userrange statements,
are both accepted, and the user gets the one that is resolved last.
The same files in another order on the command line of secilc, or
modules with other names in a store, give that user another default
level or clearance, with no message.

Compare the level or range of each statement with what the user has
after all of them are resolved, and make a difference an error:

    Conflicting userlevel statements for user staff_u at first.cil:1

The levels of all of these statements are evaluated for that, and no
longer only those of the last one.  Statements with the same value,
however it is written, are accepted as before.

This is also so in a policy without MLS.

Reference: ANT-2026-X8K12W9Z
Signed-off-by: Stephen Smalley <stephen.smalley.work@gmail.com>
---
 libsepol/cil/src/cil.c              |   2 +-
 libsepol/cil/src/cil_internal.h     |   1 +
 libsepol/cil/src/cil_post.c         |  16 +++
 libsepol/cil/src/cil_verify.c       |  40 ++++++
 libsepol/tests/libsepol-tests.c     |   2 +
 libsepol/tests/test-cil-userlevel.c | 197 ++++++++++++++++++++++++++++
 libsepol/tests/test-cil-userlevel.h |  10 ++
 7 files changed, 267 insertions(+), 1 deletion(-)
 create mode 100644 libsepol/tests/test-cil-userlevel.c
 create mode 100644 libsepol/tests/test-cil-userlevel.h

diff --git a/libsepol/cil/src/cil.c b/libsepol/cil/src/cil.c
index 4de6313bfeb5..8d3d64864ac5 100644
--- a/libsepol/cil/src/cil.c
+++ b/libsepol/cil/src/cil.c
@@ -1618,7 +1618,7 @@ exit:
 	return rc;
 }
 
-static int cil_level_equals(struct cil_level *low, struct cil_level *high)
+int cil_level_equals(struct cil_level *low, struct cil_level *high)
 {
 	int rc;
 	struct ebitmap elow;
diff --git a/libsepol/cil/src/cil_internal.h b/libsepol/cil/src/cil_internal.h
index 0aea1506d118..10657473a233 100644
--- a/libsepol/cil/src/cil_internal.h
+++ b/libsepol/cil/src/cil_internal.h
@@ -1029,6 +1029,7 @@ int cil_get_symtab(struct cil_tree_node *ast_node, symtab_t **symtab,
 		   enum cil_sym_index sym_index);
 int cil_string_to_uint32(const char *string, uint32_t *value, int base);
 int cil_string_to_uint64(const char *string, uint64_t *value, int base);
+int cil_level_equals(struct cil_level *low, struct cil_level *high);
 
 void cil_sort_init(struct cil_sort **sort);
 void cil_sort_destroy(struct cil_sort **sort);
diff --git a/libsepol/cil/src/cil_post.c b/libsepol/cil/src/cil_post.c
index 22dcb1d4165a..476a7c184d60 100644
--- a/libsepol/cil/src/cil_post.c
+++ b/libsepol/cil/src/cil_post.c
@@ -2197,6 +2197,22 @@ static int __cil_post_db_cat_helper(struct cil_tree_node *node,
 		}
 		break;
 	}
+	case CIL_USERLEVEL: {
+		struct cil_userlevel *userlevel = node->data;
+		rc = __evaluate_level_expression(userlevel->level, db);
+		if (rc != SEPOL_OK) {
+			goto exit;
+		}
+		break;
+	}
+	case CIL_USERRANGE: {
+		struct cil_userrange *userrange = node->data;
+		rc = __evaluate_levelrange_expression(userrange->range, db);
+		if (rc != SEPOL_OK) {
+			goto exit;
+		}
+		break;
+	}
 	case CIL_SELINUXUSERDEFAULT:
 	case CIL_SELINUXUSER: {
 		struct cil_selinuxuser *selinuxuser = node->data;
diff --git a/libsepol/cil/src/cil_verify.c b/libsepol/cil/src/cil_verify.c
index 4e380fb8ea48..207325009b44 100644
--- a/libsepol/cil/src/cil_verify.c
+++ b/libsepol/cil/src/cil_verify.c
@@ -1014,6 +1014,40 @@ exit:
 	return rc;
 }
 
+static int __cil_verify_userlevel(struct cil_tree_node *node)
+{
+	struct cil_userlevel *userlevel = node->data;
+	struct cil_user *user = userlevel->user;
+
+	/* The user carries the level of whichever userlevel resolved last */
+	if (cil_level_equals(userlevel->level, user->dftlevel) != CIL_TRUE) {
+		cil_tree_log(node, CIL_ERR,
+			     "Conflicting userlevel statements for user %s",
+			     user->datum.fqn);
+		return SEPOL_ERR;
+	}
+
+	return SEPOL_OK;
+}
+
+static int __cil_verify_userrange(struct cil_tree_node *node)
+{
+	struct cil_userrange *userrange = node->data;
+	struct cil_user *user = userrange->user;
+	struct cil_levelrange *range = userrange->range;
+
+	/* The user carries the range of whichever userrange resolved last */
+	if (cil_level_equals(range->low, user->range->low) != CIL_TRUE ||
+	    cil_level_equals(range->high, user->range->high) != CIL_TRUE) {
+		cil_tree_log(node, CIL_ERR,
+			     "Conflicting userrange statements for user %s",
+			     user->datum.fqn);
+		return SEPOL_ERR;
+	}
+
+	return SEPOL_OK;
+}
+
 static int __cil_verify_role(struct cil_tree_node *node)
 {
 	int rc = SEPOL_ERR;
@@ -1874,6 +1908,12 @@ int __cil_verify_helper(struct cil_tree_node *node, uint32_t *finished,
 		case CIL_USER:
 			rc = __cil_verify_user_post_eval(db, node);
 			break;
+		case CIL_USERLEVEL:
+			rc = __cil_verify_userlevel(node);
+			break;
+		case CIL_USERRANGE:
+			rc = __cil_verify_userrange(node);
+			break;
 		case CIL_SELINUXUSERDEFAULT:
 			(*nseuserdflt)++;
 			rc = SEPOL_OK;
diff --git a/libsepol/tests/libsepol-tests.c b/libsepol/tests/libsepol-tests.c
index 7914ec65524a..75cdd95a2da4 100644
--- a/libsepol/tests/libsepol-tests.c
+++ b/libsepol/tests/libsepol-tests.c
@@ -28,6 +28,7 @@
 #include "test-filename-trans.h"
 #include "test-cil-fsuse.h"
 #include "test-cil-filecon.h"
+#include "test-cil-userlevel.h"
 #include "test-bounds.h"
 #include "test-cil-ibpkeycon.h"
 #include "test-cil-netifcon.h"
@@ -136,6 +137,7 @@ static bool do_tests(int interactive, int verbose)
 	DECLARE_SUITE(filename_trans);
 	DECLARE_SUITE(cil_fsuse);
 	DECLARE_SUITE(cil_filecon);
+	DECLARE_SUITE(cil_userlevel);
 	DECLARE_SUITE(bounds);
 	DECLARE_SUITE(cil_ibpkeycon);
 	DECLARE_SUITE(cil_netifcon);
diff --git a/libsepol/tests/test-cil-userlevel.c b/libsepol/tests/test-cil-userlevel.c
new file mode 100644
index 000000000000..7e1531b51ccb
--- /dev/null
+++ b/libsepol/tests/test-cil-userlevel.c
@@ -0,0 +1,197 @@
+#include "test-cil-userlevel.h"
+
+#include "helpers.h"
+
+#include <sepol/cil/cil.h>
+#include <sepol/errcodes.h>
+
+#include <string.h>
+
+extern int mls;
+
+/* A complete policy, except that staff_u has neither level nor range yet. */
+static const char base[] = "(class file (read))\n"
+			   "(classorder (file))\n"
+			   "(sid kernel)\n"
+			   "(sidorder (kernel))\n"
+			   "(sensitivity s0)\n"
+			   "(sensitivity s1)\n"
+			   "(sensitivityorder (s0 s1))\n"
+			   "(sensitivityalias secret)\n"
+			   "(sensitivityaliasactual secret s1)\n"
+			   "(category c0)\n"
+			   "(category c1)\n"
+			   "(categoryorder (c0 c1))\n"
+			   "(categoryalias blue)\n"
+			   "(categoryaliasactual blue c1)\n"
+			   "(categoryset both (range c0 c1))\n"
+			   "(sensitivitycategory s0 (c0 c1))\n"
+			   "(sensitivitycategory s1 (c0 c1))\n"
+			   "(level low (s0))\n"
+			   "(level high (s1 (c0 c1)))\n"
+			   "(levelrange low_low (low low))\n"
+			   "(levelrange low_high (low high))\n"
+			   "(role r)\n"
+			   "(type kernel_t)\n"
+			   "(roletype r kernel_t)\n"
+			   "(allow kernel_t self (file (read)))\n"
+			   "(user u)\n"
+			   "(userrole u r)\n"
+			   "(userlevel u low)\n"
+			   "(userrange u low_low)\n"
+			   "(sidcontext kernel (u r kernel_t low_low))\n"
+			   "(user staff_u)\n"
+			   "(userrole staff_u r)\n"
+			   "(macro set_level ((level l))\n"
+			   "  (userlevel staff_u l))\n"
+			   "(macro set_range ((levelrange lr))\n"
+			   "  (userrange staff_u lr))\n";
+
+static const char one_level[] = "(userlevel staff_u low)\n";
+static const char one_range[] = "(userrange staff_u low_high)\n";
+
+int cil_userlevel_test_init(void)
+{
+	return 0;
+}
+
+int cil_userlevel_test_cleanup(void)
+{
+	return 0;
+}
+
+static int compile(const char *common, const char *first, const char *second)
+{
+	cil_db_t *db = NULL;
+	int rc;
+
+	cil_db_init(&db);
+	cil_set_mls(db, mls);
+
+	rc = cil_add_file(db, "base.cil", base, strlen(base));
+	CU_ASSERT_FATAL(rc == SEPOL_OK);
+	rc = cil_add_file(db, "common.cil", common, strlen(common));
+	CU_ASSERT_FATAL(rc == SEPOL_OK);
+	rc = cil_add_file(db, "first.cil", first, strlen(first));
+	CU_ASSERT_FATAL(rc == SEPOL_OK);
+	rc = cil_add_file(db, "second.cil", second, strlen(second));
+	CU_ASSERT_FATAL(rc == SEPOL_OK);
+	rc = cil_compile(db);
+
+	cil_db_destroy(&db);
+
+	return rc;
+}
+
+/* Each of a and b compiles when given twice; mixing them fails both ways. */
+static void check_conflict(const char *common, const char *a, const char *b)
+{
+	CU_ASSERT_EQUAL(compile(common, a, a), SEPOL_OK);
+	CU_ASSERT_EQUAL(compile(common, b, b), SEPOL_OK);
+	CU_ASSERT_NOT_EQUAL(compile(common, a, b), SEPOL_OK);
+	CU_ASSERT_NOT_EQUAL(compile(common, b, a), SEPOL_OK);
+}
+
+static void check_no_conflict(const char *common, const char *a, const char *b)
+{
+	CU_ASSERT_EQUAL(compile(common, a, b), SEPOL_OK);
+	CU_ASSERT_EQUAL(compile(common, b, a), SEPOL_OK);
+}
+
+static void test_cil_userlevel_conflict(void)
+{
+	check_conflict(one_range, "(userlevel staff_u (s0))",
+		       "(userlevel staff_u (s1))");
+	check_conflict(one_range, "(userlevel staff_u (s0))",
+		       "(userlevel staff_u (s0 (c0)))");
+	check_conflict(one_range, "(userlevel staff_u (s0 (c0)))",
+		       "(userlevel staff_u (s0 (c1)))");
+	check_conflict(one_range, "(userlevel staff_u (s0 (c0)))",
+		       "(userlevel staff_u (s0 (range c0 c1)))");
+	check_conflict(one_range, "(userlevel staff_u low)",
+		       "(userlevel staff_u high)");
+	check_conflict(one_range, "(userlevel staff_u low)",
+		       "(call set_level ((s0 (both))))");
+}
+
+static void test_cil_userrange_conflict(void)
+{
+	check_conflict(one_level, "(userrange staff_u ((s0) (s0)))",
+		       "(userrange staff_u ((s0) (s1 (c0))))");
+	check_conflict(one_level, "(userrange staff_u ((s0) (s1)))",
+		       "(userrange staff_u ((s1) (s1)))");
+	check_conflict(one_level, "(userrange staff_u (low (s1 (c0))))",
+		       "(userrange staff_u (low (s1 (all))))");
+	check_conflict(one_level, "(userrange staff_u ((s0 (c0)) high))",
+		       "(userrange staff_u ((s0 (c1)) high))");
+	check_conflict(one_level, "(userrange staff_u low_low)",
+		       "(userrange staff_u low_high)");
+	check_conflict(one_level, "(userrange staff_u low_high)",
+		       "(call set_range ((low (s1 (not (c0))))))");
+}
+
+/* Repeating a value is fine, no matter how each statement spells it. */
+static void test_cil_userlevel_same_value(void)
+{
+	check_no_conflict(one_range, "(userlevel staff_u high)",
+			  "(userlevel staff_u (s1 (c1 c0)))");
+	check_no_conflict(one_range, "(userlevel staff_u (s1 (c0 c1)))",
+			  "(userlevel staff_u (secret (c0 blue)))");
+	check_no_conflict(one_range, "(userlevel staff_u (s1 (both)))",
+			  "(userlevel staff_u (s1 (range c0 c1)))");
+	check_no_conflict(one_range, "(userlevel staff_u (s0))",
+			  "(userlevel staff_u (s0 (not (all))))");
+	check_no_conflict(one_range, "(userlevel staff_u high)",
+			  "(call set_level ((s1 (all))))");
+
+	check_no_conflict(one_level, "(userrange staff_u low_high)",
+			  "(userrange staff_u ((s0) (secret (blue c0))))");
+	check_no_conflict(one_level, "(userrange staff_u (low (s1 (both))))",
+			  "(userrange staff_u ((s0) (s1 (range c0 c1))))");
+	check_no_conflict(one_level, "(userrange staff_u low_high)",
+			  "(call set_range ((low (s1 (all)))))");
+}
+
+/* Statements that never reach the policy cannot conflict with it. */
+static void test_cil_userlevel_unused(void)
+{
+	static const char disabled[] =
+		"(optional o\n"
+		"  (userlevel staff_u high)\n"
+		"  (userrange staff_u low_low)\n"
+		"  (allow missing_t self (file (read))))\n";
+	static const char abstract[] = "(block b\n"
+				       "  (blockabstract b)\n"
+				       "  (userlevel staff_u high)\n"
+				       "  (userrange staff_u low_low))\n";
+
+	check_no_conflict(one_level, one_range, disabled);
+	check_no_conflict(one_range, one_level, disabled);
+	check_no_conflict(one_level, one_range, abstract);
+	check_no_conflict(one_range, one_level, abstract);
+}
+
+int cil_userlevel_add_tests(CU_pSuite suite)
+{
+	if (NULL == CU_add_test(suite, "cil_userlevel_conflict",
+				test_cil_userlevel_conflict)) {
+		CU_cleanup_registry();
+		return CU_get_error();
+	}
+	if (NULL == CU_add_test(suite, "cil_userrange_conflict",
+				test_cil_userrange_conflict)) {
+		CU_cleanup_registry();
+		return CU_get_error();
+	}
+	if (NULL == CU_add_test(suite, "cil_userlevel_same_value",
+				test_cil_userlevel_same_value)) {
+		CU_cleanup_registry();
+		return CU_get_error();
+	}
+	if (NULL == CU_add_test(suite, "cil_userlevel_unused",
+				test_cil_userlevel_unused)) {
+		CU_cleanup_registry();
+		return CU_get_error();
+	}
+	return 0;
+}
diff --git a/libsepol/tests/test-cil-userlevel.h b/libsepol/tests/test-cil-userlevel.h
new file mode 100644
index 000000000000..6c0f3e09ca36
--- /dev/null
+++ b/libsepol/tests/test-cil-userlevel.h
@@ -0,0 +1,10 @@
+#ifndef TEST_CIL_USERLEVEL_H__
+#define TEST_CIL_USERLEVEL_H__
+
+#include <CUnit/Basic.h>
+
+int cil_userlevel_test_init(void);
+int cil_userlevel_test_cleanup(void);
+int cil_userlevel_add_tests(CU_pSuite suite);
+
+#endif
-- 
2.56.1

