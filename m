Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.222.176
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798492079;
	b=lPz1Q1HutTP199mx27/RKar7YG2Mxa+7nfxsnvLOsvawo2CAQVNY2UBerKuvblpfaodj
	 NQRICnXlqwmDrnri189nSi4ZIPNqtoti6tAFBEUjendz6rKfC5IscSLUkeuOd8KMr4ct9
	 K9NHeUWGwkAJ4doPR1dQ1cFT24mEDYBr0enlb8VxLU0fb8S6pKsoRQ4MNvN7DyQCYOOiC
	 fPpyUCtecV9Pc5uSxT0ix6PlSEvatJg+wKI9eUvDZR6R7+hP7yR2pPlKgW+kbY4uOwncl
	 hMOjSemg2/MBUXJbOXhwrMC1Y3K3IBpq9KA0G/x/oNWcPNkI6shQLnRhVFsPHpRYMEA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798492079;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=ewBJqUIu0RD4PXNUp/WfnTDIVN1XMyjgJoPzOWTi2+M=;
	b=jbWNlS2a5rIbYruuSaSJ4DeZURkzpwPOUl/rM53PUe91fyvS//9hIS+9cH9tWq52vOZY
	 aJBJ5i79eCYQBgI5m8qZkBiRCCo9xISPrzG0b6IgliEZXk/6nHAhitM7NZeJtUsM+159q
	 /ZhVTi9zK0Xcm0jboBMXCiOK2pijoc3T3qZreHj45MwEXF0Y/EpDKdSSsLzPaftV0dOcT
	 xBmF9NjHuHW/HG0FSygAAw4bWj6+9/46kjsGAi7nvpaIoZSWwzZ04D2LrRVICx0aZy0bg
	 8SrAERn83qVcnVljy8t0XTQCdSFxC81M6u1hYoxG8YhZjxGkLiX6do3eRDbjds18IqA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=jEkbyg8S;
	arc=none smtp.remote-ip=209.85.222.176
Received: from mail-qk1-f176.google.com (mail-qk1-f176.google.com [209.85.222.176])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6417D606A69B
	for <selinux@vger.kernel.org>; Mon, 28 Dec 2026 21:07:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6417D606A69B
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=jEkbyg8S
Received: by mail-qk1-f176.google.com with SMTP id af79cd13be357-94b098d8ce5so448373785a.3
        for <selinux@vger.kernel.org>; Mon, 28 Dec 2026 13:07:59 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798492078; x=1799096878; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ewBJqUIu0RD4PXNUp/WfnTDIVN1XMyjgJoPzOWTi2+M=;
        b=jEkbyg8SzZDA1T+IT0FzwtPQVHuW+bajeWoe/GF78dbuCyhoCOSCQeBtFCr7PKQaav
         1C5mch3tKrh71h8IiHpmZ+Ko2LE0/5l3fy8HK7WqXbpaxXllodEmQBHLjIGgpzGHOcGC
         LajgEoJuN1VXrzyM6FxCOw3nMHvmgYxRnlnc4XyebPxrVQGjW4ccgB4F0S44aR6s2Uw4
         WjMfaDjOVk4ZLR7FVfemAI+dPrsJlsNNLqKjMf/EF8e9hMgBdLhZq43iXpoC35Msicva
         jiPS7p4ncvYZMF8uK3S0x5FLWH/ZCkxf883f0CNfrz+XMVuOwd9ieLuC7rF/GJYplMCf
         VBhA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798492078; x=1799096878;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=ewBJqUIu0RD4PXNUp/WfnTDIVN1XMyjgJoPzOWTi2+M=;
        b=fjdxTaH5+u5Sku53Is9NaquhX52zTi1ZVwJWHEoztchyZPXjQTYpM1lMXY6ZTfwq3z
         tMGxDYCOEuJslRg/hyJJA2Qb9hVkDF8IqdvJkmpIMa0m+VrEJ3Xi/l2p/VxFjdKorQqN
         7j8FS/W7oBLUdVIYyngpAeTIMd1viKPm81GKOtwV1MzkMsvRseJuLI2UxOCZND6wfSvs
         nXZGn8LirAAXNJvcDTv+HCZmkMrAaDlNLZZpkwUdvH5yr/6KLNMNvW3sMHdNpxeWlJTV
         1ngpeexp78TyW25rY23L7cCljfecw0vdgmlF5YtkTWPDllVfLKXMd98ImgP6RoOPquvN
         yhxQ==
X-Gm-Message-State: AB4q+uG6aF+fgEIhkVa9BFHOqJ1YJgtVQ0EpDHDdolSGgjVzuTmrEGNZ
	nyf1MrhhkoQfmAjD7/hgXHS5PM1aSzEZTXqe6AeOr1XO3vn4tt15lm8FIfHZOoul
X-Gm-Gg: AZFdTZdCITacc+r9khgOkNj+NlL/5IHsNCkpktDPeqwfJ05BEj2F9PfmeIYxlpWMjpB
	66PcJoPeFlruNmBBTW/AvERUcceTndyRAwBf+ghTsy/lm30xCjCaY8r9RLaoKb8DmxA9+lehsf/
	gDv031rus1pCnM/ODZSkqtlU+phqdPoNBWlBCOBTgHR7/6Xz/rMkNuxslMHuxoI7nQ2orW5FScL
	GfHRlOdGttg8eVqOQlKAxZCiL8u4oigoqYH5a5XwLSwmNiJwT9xXljG57m0Qd/Gio8J+Vi6rLUB
	XVKpG+ZqP+V2Kr5inxTxzw+UErb44l6MrEnzrgHFW6ZddZb0UjbeU7yp5nfdSmTcUIVBkK6khYu
	0GvwQ5nEI/AMO/GvUG8R6s8/2kDLHOVdK8U1slgFylZWhOFHAlJ3ptuzHgTFX8NRRwnZhil0H4P
	Co7yOBIptBmdcSOChE5i5tUiqVU0WRDtv365APkeVUg/qneN/VTw3nVbbr2hnbQRayfDPvJM4g/
	8KOc8/a9jtKOBYuBALOy9Q1k1w2fA7yFT1i2jNROC2PMgv04kE8fxJmqFKSiL+oiCLpx64aRtiu
	sFQriS6MQ4ZD/dRk3s/9ilD9QLVZsAa5cU2V1lr6fIRLPivH4pOWENtVgvqM067hRYxLDiGponv
	sVi+mIzCYydb8k2WVZ46RAI36kbv2vAKZTpAbvv3YfmatjVg19qHLrEsCnAiE92kms+KCMDYsba
	2k5m7dvVqgnpsS2FHjFv1C4mBABoqYwAKk5xPQEtfog9Nn+nYhgzCyum2ZOXGdTyDiW7uX
X-Received: by 2002:a05:620a:28ce:b0:954:41a2:c209 with SMTP id af79cd13be357-9562d184903mr3756768185a.24.1798492078480;
        Mon, 28 Dec 2026 13:07:58 -0800 (PST)
Received: from fedora (ec2-52-70-167-183.compute-1.amazonaws.com. [52.70.167.183])
        by smtp.gmail.com with ESMTPSA id af79cd13be357-951df9f7de6sm2206175685a.26.2026.12.28.13.07.58
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 28 Dec 2026 13:07:58 -0800 (PST)
From: Stephen Smalley <stephen.smalley.work@gmail.com>
To: selinux@vger.kernel.org
Cc: plautrba@redhat.com,
	omosnacek@gmail.com,
	jason@perfinion.com,
	jwcart2@gmail.com,
	cathy.hu@suse.com,
	Stephen Smalley <stephen.smalley.work@gmail.com>
Subject: [PATCH 083/423] libsepol/cil: order a genfscon pattern before the patterns that cover it
Date: Mon, 28 Dec 2026 16:00:34 -0500
Message-ID: <20261228210648.3758819-83-stephen.smalley.work@gmail.com>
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

With the genfs_seclabel_wildcard policy capability the paths of the
genfscon statements are patterns, and of the entries of one file
system whose patterns have the same length the first that matches a
path gives its label.  secilc sorts the entries with strcmp(), where
'*' and '?' come before the letters, so for

    (genfscon debugfs "/usb/xhci" (system_u object_r xhci_debugfs_t ((s0) (s0))))
    (genfscon debugfs "/usb/?hci" (system_u object_r usb_debugfs_t ((s0) (s0))))

it stores /usb/?hci* first, in whichever order the statements are
written.  /usb/xhci/regs then gets usb_debugfs_t, the first statement
never has an effect, and nothing is said about it.  checkpolicy keeps
the order of the policy.conf for the same two rules.

When the policy declares the capability, order the entries of a file
system by the number of the literal characters of the path, the most
first, then by the number of '?', the most first, then by the number
of '*', the fewest first, and only then with strcmp().  A '*' is
added to every path when it is stored and is counted as well, and
wildcards that follow each other count as one '*' at most.  A pattern
that matches nothing but paths that another pattern of its length
matches never has fewer literal characters than that one; with as
many, it never has fewer '?', and with as many of both it never has
more '*'.  It is therefore stored first.  The netifcon patterns are
ordered in the same way.

This also changes the order of patterns of the same length of which
neither covers the other: "/a/bc?" is now stored before "/a/??d", and
/a/bcd gets the label of the former where it got the label of the
latter.

Not changed: entries whose patterns differ in length are tried from
the longest to the shortest, as the kernel orders them, so a longer
pattern still hides a shorter path that it covers.  A policy without
the capability has its entries in the order that it had.

Reference: ANT-2026-OQLM4H2L
Fixes: c007eb2d1684 ("libsepol: Support genfs_seclabel_wildcard")
Signed-off-by: Stephen Smalley <stephen.smalley.work@gmail.com>
---
 libsepol/cil/src/cil.c             |  1 +
 libsepol/cil/src/cil_internal.h    |  1 +
 libsepol/cil/src/cil_post.c        | 82 ++++++++++++++++++++++++++++--
 libsepol/tests/test-cil-genfscon.c | 79 ++++++++++++++++++++++++++++
 4 files changed, 159 insertions(+), 4 deletions(-)

diff --git a/libsepol/cil/src/cil.c b/libsepol/cil/src/cil.c
index 92a43bdd69a5..7da583b52ba7 100644
--- a/libsepol/cil/src/cil.c
+++ b/libsepol/cil/src/cil.c
@@ -469,6 +469,7 @@ void cil_db_init(struct cil_db **db)
 	(*db)->qualified_names = CIL_FALSE;
 	(*db)->target_platform = SEPOL_TARGET_SELINUX;
 	(*db)->policy_version = POLICYDB_VERSION_MAX;
+	(*db)->genfs_wildcard = CIL_FALSE;
 }
 
 static void cil_declared_strings_list_destroy(struct cil_list **strings)
diff --git a/libsepol/cil/src/cil_internal.h b/libsepol/cil/src/cil_internal.h
index 2f3c809deb64..0aea1506d118 100644
--- a/libsepol/cil/src/cil_internal.h
+++ b/libsepol/cil/src/cil_internal.h
@@ -340,6 +340,7 @@ struct cil_db {
 	int qualified_names;
 	int target_platform;
 	int policy_version;
+	int genfs_wildcard;
 };
 
 struct cil_root {
diff --git a/libsepol/cil/src/cil_post.c b/libsepol/cil/src/cil_post.c
index 35d45bebb10c..2679d7929ba8 100644
--- a/libsepol/cil/src/cil_post.c
+++ b/libsepol/cil/src/cil_post.c
@@ -35,6 +35,7 @@
 #include <unistd.h>
 
 #include <sepol/policydb/conditional.h>
+#include <sepol/policydb/polcaps.h>
 #include <sepol/errcodes.h>
 
 #include "cil_internal.h"
@@ -359,6 +360,69 @@ int cil_post_genfscon_compare(const void *a, const void *b)
 	return rc;
 }
 
+/*
+ * With the genfs_seclabel_wildcard policy capability the paths are patterns,
+ * each with a '*' added at its end, and of the entries of a file system
+ * whose patterns have the same length the first one that matches is used.
+ * A pattern must therefore be ordered before every pattern of its length
+ * that matches a superset of its names. Such a superset never has more
+ * literal characters; with as many literal characters it never has more
+ * '?', and with as many '?' as well it never has fewer '*', where wildcards
+ * that are not separated by a literal character count as one '*' at most,
+ * the added one included.
+ */
+static int cil_post_genfscon_wildcard_compare(const void *a, const void *b)
+{
+	const struct cil_genfscon *genfscons[2] = {
+		*(struct cil_genfscon **)a, *(struct cil_genfscon **)b
+	};
+	size_t literals[2] = { 0, 0 };
+	size_t questions[2] = { 0, 0 };
+	size_t stars[2] = { 0, 0 };
+	const char *p;
+	int i, in_star;
+	int rc;
+
+	rc = strcmp(genfscons[0]->fs_str, genfscons[1]->fs_str);
+	if (rc)
+		return rc;
+
+	for (i = 0; i < 2; i++) {
+		in_star = 0;
+		for (p = genfscons[i]->path_str; *p; p++) {
+			if (*p == '?') {
+				questions[i]++;
+			} else if (*p == '*') {
+				stars[i] += !in_star;
+				in_star = 1;
+			} else {
+				literals[i]++;
+				in_star = 0;
+			}
+		}
+		/* the '*' that is added at the end */
+		stars[i] += !in_star;
+	}
+
+	/* order by decreasing number of literal characters */
+	rc = spaceship_cmp(literals[0], literals[1]);
+	if (rc)
+		return -rc;
+
+	/* order by decreasing number of '?' */
+	rc = spaceship_cmp(questions[0], questions[1]);
+	if (rc)
+		return -rc;
+
+	/* order by increasing number of '*' */
+	rc = spaceship_cmp(stars[0], stars[1]);
+	if (rc)
+		return rc;
+
+	/* the same path: the same numbers */
+	return cil_post_genfscon_compare(a, b);
+}
+
 int cil_post_netifcon_compare(const void *a, const void *b)
 {
 	/* keep in sync with kernel_to_common.c:netif_data_cmp() */
@@ -763,6 +827,12 @@ static int __cil_post_db_count_helper(struct cil_tree_node *node,
 		}
 		break;
 	}
+	case CIL_POLICYCAP:
+		if (sepol_polcap_getnum(DATUM(node->data)->fqn) ==
+		    POLICYDB_CAP_GENFS_SECLABEL_WILDCARD) {
+			db->genfs_wildcard = CIL_TRUE;
+		}
+		break;
 	case CIL_NETIFCON:
 		db->netifcon->count++;
 		break;
@@ -2615,10 +2685,12 @@ static int __cil_post_process_genfscon_rules(struct cil_db *db)
 	int rc;
 	enum cil_log_level log_level = cil_get_log_level();
 
-	rc = __cil_post_process_context_rules(sort, cil_post_genfscon_compare,
-					      cil_post_genfscon_context_compare,
-					      db, CIL_GENFSCON,
-					      CIL_KEY_GENFSCON);
+	rc = __cil_post_process_context_rules(
+		sort,
+		db->genfs_wildcard ? cil_post_genfscon_wildcard_compare :
+				     cil_post_genfscon_compare,
+		cil_post_genfscon_context_compare, db, CIL_GENFSCON,
+		CIL_KEY_GENFSCON);
 	if (rc != SEPOL_OK) {
 		return rc;
 	}
@@ -2669,6 +2741,8 @@ static int cil_post_db(struct cil_db *db)
 {
 	int rc = SEPOL_ERR;
 
+	db->genfs_wildcard = CIL_FALSE;
+
 	rc = cil_tree_walk(db->ast->root, __cil_post_db_count_helper, NULL,
 			   NULL, db);
 	if (rc != SEPOL_OK) {
diff --git a/libsepol/tests/test-cil-genfscon.c b/libsepol/tests/test-cil-genfscon.c
index 13c2540122e7..5cb7685c81ba 100644
--- a/libsepol/tests/test-cil-genfscon.c
+++ b/libsepol/tests/test-cil-genfscon.c
@@ -245,6 +245,80 @@ static void test_cil_genfscon_conflict_report(void)
 					     "genfscon.cil:1\n");
 }
 
+/* The proc entries of the policy in their order, separated by spaces */
+static void genfs_names(const sepol_policydb_t *pdb, char *names, size_t size)
+{
+	const ocontext_t *c;
+
+	names[0] = '\0';
+	for (c = pdb->p.genfs->head; c; c = c->next) {
+		if (strcmp(c->u.name, "/") == 0 || strcmp(c->u.name, "/*") == 0)
+			continue;
+		if (names[0])
+			strncat(names, " ", size - strlen(names) - 1);
+		strncat(names, c->u.name, size - strlen(names) - 1);
+	}
+}
+
+/*
+ * With genfs_seclabel_wildcard the first of the patterns of one length that
+ * matches a path gives the label: a pattern is stored before the patterns
+ * of its length that match all that it matches and more, in whatever order
+ * the rules are written.
+ */
+static void test_cil_genfscon_wildcard_order(void)
+{
+	static const struct {
+		const char *paths[4];
+		const char *order;
+	} cases[] = {
+		{ { "/usb/xhci", "/usb/?hci" }, "/usb/xhci* /usb/?hci*" },
+		{ { "/a/b?", "/a/bc" }, "/a/bc* /a/b?*" },
+		{ { "/a/?*", "/a/b?", "/a/bc", "/a/**" },
+		  "/a/bc* /a/b?* /a/?** /a/***" },
+		/* the '*' that is added counts: "/ab" is within "/a*" */
+		{ { "/a*", "/ab" }, "/ab* /a**" },
+		{ { "/a*b", "/ab*", "/abb" }, "/abb* /ab** /a*b*" },
+		{ { "/?b?d", "/ab?d", "/abcd", "/a??d" },
+		  "/abcd* /ab?d* /?b?d* /a??d*" },
+		/* other lengths are not compared: the longest is tried first */
+		{ { "/usb/?hci/", "/usb/xhci" }, "/usb/?hci/* /usb/xhci*" },
+	};
+	char rules[512], names[128];
+	sepol_policydb_t *pdb;
+	size_t i, j, n, first;
+
+	for (i = 0; i < sizeof(cases) / sizeof(cases[0]); i++) {
+		for (n = 0; n < 4 && cases[i].paths[n]; n++)
+			;
+		/* every rule comes first once */
+		for (first = 0; first < n; first++) {
+			strcpy(rules, "(policycap genfs_seclabel_wildcard)\n");
+			for (j = 0; j < n; j++) {
+				snprintf(rules + strlen(rules),
+					 sizeof(rules) - strlen(rules),
+					 "(genfscon proc \"%s\" " SYSCTL_T
+					 ")\n",
+					 cases[i].paths[(first + j) % n]);
+			}
+			pdb = compile_genfscon(rules, 0);
+			CU_ASSERT_PTR_NOT_NULL_FATAL(pdb);
+			genfs_names(pdb, names, sizeof(names));
+			CU_ASSERT_STRING_EQUAL(names, cases[i].order);
+			sepol_policydb_free(pdb);
+		}
+	}
+
+	/* Without the capability the paths are no patterns: as before */
+	pdb = compile_genfscon("(genfscon proc \"/usb/xhci\" " SYSCTL_T ")\n"
+			       "(genfscon proc \"/usb/?hci\" " SYSCTL_T ")\n",
+			       0);
+	CU_ASSERT_PTR_NOT_NULL_FATAL(pdb);
+	genfs_names(pdb, names, sizeof(names));
+	CU_ASSERT_STRING_EQUAL(names, "/usb/?hci /usb/xhci");
+	sepol_policydb_free(pdb);
+}
+
 int cil_genfscon_add_tests(CU_pSuite suite)
 {
 	if (NULL == CU_add_test(suite, "cil_genfscon_file_types",
@@ -262,6 +336,11 @@ int cil_genfscon_add_tests(CU_pSuite suite)
 		CU_cleanup_registry();
 		return CU_get_error();
 	}
+	if (NULL == CU_add_test(suite, "cil_genfscon_wildcard_order",
+				test_cil_genfscon_wildcard_order)) {
+		CU_cleanup_registry();
+		return CU_get_error();
+	}
 	if (NULL == CU_add_test(suite, "cil_genfscon_conflict_report",
 				test_cil_genfscon_conflict_report)) {
 		CU_cleanup_registry();
-- 
2.56.1

