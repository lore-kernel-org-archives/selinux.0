Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.222.169
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798492164;
	b=WHkiYup/c5wqI0mXDRufwdKtr+HzTc8dKvTyFTPp3uxEqMypvXnTxtFcOQTJSLwoZ2p6
	 DGGK3CDkKPE/cwcj+zONm8f4J9vhIepo2a5+3pHg9f+pqFztS5vSCxO0IpTrYkWShw0jv
	 JPXIYJHVl4yOA3Ok5rynE8UxmlMRevtdupWYyAoQAnNPP0WVbDA5FHnkqcbVmwZh4MVV5
	 ODvEzPfuX18GIC6sWulXA+nXRMKZZggjGwAq/BmGpFu7F+gFG9uEeWzuPCs4VcXTFaExM
	 W+1zVpbSmRJFSHtg1HTQuSR0Krf+evK5JXNA9DlvRgMdLWXxm6Pu/noOp9F09AjiW2A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798492164;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=GEiOMv4CWybV/f06jS614i+yjc/N8Q/8p+SLZfpM7mk=;
	b=NlC2sotkLA4ww4dd06ADJcJdSCIPQxS7Mutd8WPheGGhK7Az+uDIYxXRihLGCgvwUoDG
	 yhuSIRpryI2bPXE1eZIeKkMYZ3Hzk1F9YyyAT/0fSvfC2PtP0r7f2AMnqmdBkFjhuLr9v
	 Z8fa5M68Yz5Q0blKHoUZVGfrJiJ8lme+LA98s4Z+O7m+T86JoJilorJvKF+TqhRPteq+i
	 0kJ4yk41pqsxCyXhzpZypiWwaJI/k3A2T1+FdEzhVHbf8gNJxPYV9j8va+7e2MxyAA2Gc
	 noLySsGSifkayZBZi8uVcswdAXtYx/rScTRPFxvOVHwJAcGdW7OR9uaZjaKk7fwtaFQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=EM14ujpK;
	arc=none smtp.remote-ip=209.85.222.169
Received: from mail-qk1-f169.google.com (mail-qk1-f169.google.com [209.85.222.169])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 11DB7606A692
	for <selinux@vger.kernel.org>; Mon, 28 Dec 2026 21:09:23 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 11DB7606A692
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=EM14ujpK
Received: by mail-qk1-f169.google.com with SMTP id af79cd13be357-952a565e2b2so395834385a.1
        for <selinux@vger.kernel.org>; Mon, 28 Dec 2026 13:09:23 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798492163; x=1799096963; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=GEiOMv4CWybV/f06jS614i+yjc/N8Q/8p+SLZfpM7mk=;
        b=EM14ujpKe8WkoHtXH/ygPMAwWcAOgLPWgqvcFcRjTphC8fKRdqJUYPOAIo/suQE0J4
         ouyOp5mFeBEP5FTR4Lh9ZiI+S+wY3X+Y/AHiiyNb6YR0J4awrITZEXPEUEsJynlNFr7h
         P+JuiSeTODOHQrpzLMERkXCEnoaAEG8CvQIVA7ZaHKWOjAiWd4fvz2+k1bRPz3s/TRyb
         /6acndajScLv2Lwfvj6MQGlQ8s9QZqDFqFcjPfflff9HZ+7CTIVixcbXwukbfTFt7OM7
         SPaR/qfyZkxkVMa0ox/4kKbSRwA93nFRkECDUo71zwEMTXc+SDN1sAks6NEh7ME5yw/t
         q/RA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798492163; x=1799096963;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=GEiOMv4CWybV/f06jS614i+yjc/N8Q/8p+SLZfpM7mk=;
        b=VtaHtvHfDe7//4Cd+USifZCZvouBXZ7nv3Zyygnlw71K8pPT9050pLRFuANQblP/e0
         gcwrRaVJTH4r+h4WG+q4hHmxmyuZqkHcPkt/oY7uK8B9flwmWJ+3fonQdB1lOwuec/uu
         FUHdZR+WcsHPCkh4MGYqjibHP2lNXVSqblW3yjqGiOyH+nHM3GA14I4Sm5jgroefK7wt
         1bjPR9M9C6nNab12Rjkih/NPjHkND+ltLAm38OVCTJR4o1wr3j+jFKltQxVYthpbwQl7
         MIpdaj/ZTHYYa6gHWvWirh0s81EseTq8Eg1GM0NC/dsVNczgxZjpBE0Y2UhpVmKI9MnA
         DV+A==
X-Gm-Message-State: AB4q+uEDUQKc06PQHPWzWimiQa7vnbkbro14zPJ2PGop4aPbAFxjeoQq
	mrpHUbNhow4P7GsLdlTvu8H8HtOb3lruA1ZCaOrtPqAI0E61/fl5ZkhrPK+xFA2c
X-Gm-Gg: AZFdTZdynN/CmZIpkOQBtYRPocbjtR+h9wWM2vhgxGmpB2vDEKSqMST2o0TOQS79kOL
	Rp1SIHDMpuGNOHBctARFIFrMsRzfHqv/Nxt7tWwAQ6td8YmeF1tHwAlppnO7dDWcBJgfFA9dtIu
	usn50/8cCoHj179H7lI2oL026naEVFQu7Y2b/doKVHiO30FecU0sF7HS0tK7tiuqNVSz+0shHyx
	8onuprN65B9c2YHAnTA8z6RXyh5Kd8sBcZNwwYrfmnKNXB7pJ1ksavqSTZK2MTWWhuzYVQCsleM
	HLkGhCgbdRC6M21/jQo9i/yt3JTmxVm1UXE61kuSOIlDYcudOJs5kPfSUJ26WwKRBYVtDz07KZZ
	QhKSbMJGCEaJs8KeQHS1k2zD2dOA9+McJJrkfacgWUKMsOXYYfUDxukheXbV9T/BOypEYHA8/jX
	yC+aWwCer73MPF9N/RMzqA6bhilfCfWsyirofeYbzcc2IvvNRxLJ2wZPtA5LA728qMCxtabJ63s
	RUD0CpO6u6nXqiMbjkcoT9y6RcvqmTjhwjQaSaMa0Liw7xED7SuC3iJYbbyVKB5La9Y9Nwl5SXX
	XAjixVPZyoKnb7rWnmVcIyK0DfhbTfxXJ1k8PCIwBGWiFbzbngInKKt8OCdHnGcrqA30Zka+4t3
	1YFA5SzJ505p1UbJQipio9WKlb5NLGazeE+jxz0S/SRO5P23KnM8bye85BwIhvNt+aDQQp2Cq2W
	WebpM/YRJB81wMg1PaMpUs526+TVm7Em1mOWfIyszlAeQwThBXQ4sA5cquV44QEW9P3lSd
X-Received: by 2002:a05:620a:450b:b0:94d:5ad3:f737 with SMTP id af79cd13be357-9562d1841bamr3860264685a.25.1798492162956;
        Mon, 28 Dec 2026 13:09:22 -0800 (PST)
Received: from fedora (ec2-52-70-167-183.compute-1.amazonaws.com. [52.70.167.183])
        by smtp.gmail.com with ESMTPSA id af79cd13be357-951df9f7de6sm2206175685a.26.2026.12.28.13.09.22
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 28 Dec 2026 13:09:22 -0800 (PST)
From: Stephen Smalley <stephen.smalley.work@gmail.com>
To: selinux@vger.kernel.org
Cc: plautrba@redhat.com,
	omosnacek@gmail.com,
	jason@perfinion.com,
	jwcart2@gmail.com,
	cathy.hu@suse.com,
	Stephen Smalley <stephen.smalley.work@gmail.com>
Subject: [PATCH 224/423] libsepol/cil: verify a range that is written in a rangetransition
Date: Mon, 28 Dec 2026 16:02:55 -0500
Message-ID: <20261228210648.3758819-224-stephen.smalley.work@gmail.com>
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

A range transition with a range that is not valid is accepted when the
range is written in the statement:

    (rangetransition t t file ((s1) (s0)))

builds with no message, with a high level that does not dominate the
low one in the policy, and so does a range with a category that is not
associated with its sensitivity.  The same range is refused when it is
declared with levelrange and used by its name, and in a context or a
user.  The kernel refuses to load a policy with such a range
transition, which is then found at the next load and not when the
policy is built.

The ranges of the range transitions of a module are written in the
statement when the module is converted to CIL, so this is also what
semodule does with a module that has such a rule.

Verify a range without a name where the range transition is verified,
as it is done for the other statements.

Reference: ANT-2026-0YCB82CS
Signed-off-by: Stephen Smalley <stephen.smalley.work@gmail.com>
---
 libsepol/cil/src/cil_verify.c                 |  14 ++-
 libsepol/tests/.gitignore                     |   1 +
 libsepol/tests/Makefile                       |  11 +-
 .../regression/test_cil_rangetransition.c     | 112 ++++++++++++++++++
 4 files changed, 136 insertions(+), 2 deletions(-)
 create mode 100644 libsepol/tests/regression/test_cil_rangetransition.c

diff --git a/libsepol/cil/src/cil_verify.c b/libsepol/cil/src/cil_verify.c
index ae53870f0777..4e380fb8ea48 100644
--- a/libsepol/cil/src/cil_verify.c
+++ b/libsepol/cil/src/cil_verify.c
@@ -1986,9 +1986,21 @@ int __cil_verify_helper(struct cil_tree_node *node, uint32_t *finished,
 		case CIL_PERMISSIONX:
 			rc = __cil_verify_permissionx(node->data, node);
 			break;
-		case CIL_RANGETRANSITION:
+		case CIL_RANGETRANSITION: {
+			struct cil_rangetransition *rangetrans = node->data;
+
 			rc = SEPOL_OK;
+			/* Verify range only when anonymous */
+			if (rangetrans->range->datum.name == NULL) {
+				rc = __cil_verify_levelrange(db,
+							     rangetrans->range);
+				if (rc != SEPOL_OK) {
+					cil_tree_log(node, CIL_ERR,
+						     "Invalid rangetransition");
+				}
+			}
 			break;
+		}
 		default:
 			rc = SEPOL_OK;
 			break;
diff --git a/libsepol/tests/.gitignore b/libsepol/tests/.gitignore
index bcd37a18a702..ac53817c1efc 100644
--- a/libsepol/tests/.gitignore
+++ b/libsepol/tests/.gitignore
@@ -7,5 +7,6 @@ libsepol-tests
 /regression/test_cil_permissionx_range
 /regression/test_netifcon_order
 /regression/test_cil_hashtab_failure
+/regression/test_cil_rangetransition
 /regression/test_neverallowxperm_cond
 /regression/test_cil_deny_tail
diff --git a/libsepol/tests/Makefile b/libsepol/tests/Makefile
index 891e6791d9b7..5d30ffc49bcf 100644
--- a/libsepol/tests/Makefile
+++ b/libsepol/tests/Makefile
@@ -67,6 +67,7 @@ clean:
 	rm -f regression/test_cil_permissionx_range
 	rm -f regression/test_netifcon_order
 	rm -f regression/test_cil_hashtab_failure
+	rm -f regression/test_cil_rangetransition
 	rm -f $(policies)
 	rm -f policies/test-downgrade/policy.hi policies/test-downgrade/policy.lo
 
@@ -144,9 +145,17 @@ regression/test_cil_hashtab_failure: regression/test_cil_hashtab_failure.c $(LIB
 test-cil-hashtab-failure: regression/test_cil_hashtab_failure
 	./regression/test_cil_hashtab_failure
 
+regression/test_cil_rangetransition: regression/test_cil_rangetransition.c $(LIBSEPOL)
+	$(CC) $(CPPFLAGS) $(CFLAGS) $(LDFLAGS) -o $@ $< $(LIBSEPOL)
+
+test-cil-rangetransition: regression/test_cil_rangetransition
+	./regression/test_cil_rangetransition
+
+test: test-cil-rangetransition
+
 # With link time optimization the calls inside libsepol.a are not wrapped.
 ifeq (,$(findstring -flto,$(CFLAGS) $(LDFLAGS)))
 test: test-cil-hashtab-failure
 endif
 
-.PHONY: all policies clean test test-conditional-count test-typebounds-depth test-cil-deny-tail test-neverallowxperm-cond test-conditional-order test-cil-context-cats test-cil-empty-allowx test-cil-permissionx-range test-netifcon-order test-cil-hashtab-failure
+.PHONY: all policies clean test test-conditional-count test-typebounds-depth test-cil-deny-tail test-neverallowxperm-cond test-conditional-order test-cil-context-cats test-cil-empty-allowx test-cil-permissionx-range test-netifcon-order test-cil-hashtab-failure test-cil-rangetransition
diff --git a/libsepol/tests/regression/test_cil_rangetransition.c b/libsepol/tests/regression/test_cil_rangetransition.c
new file mode 100644
index 000000000000..d8c0ba7460d4
--- /dev/null
+++ b/libsepol/tests/regression/test_cil_rangetransition.c
@@ -0,0 +1,112 @@
+#include <stdio.h>
+#include <string.h>
+
+#include <sepol/cil/cil.h>
+#include <sepol/policydb/policydb.h>
+
+/* s0 < s1; c0 can be used with both sensitivities, c1 only with s1. */
+static const char *const base =
+	"(handleunknown deny) (mls true) "
+	"(sid kernel) (sidorder (kernel)) "
+	"(category c0) (category c1) (categoryorder (c0 c1)) "
+	"(sensitivity s0) (sensitivity s1) (sensitivityorder (s0 s1)) "
+	"(sensitivitycategory s0 (c0)) (sensitivitycategory s1 (c0 c1)) "
+	"(user u) (role r) (type t) (userrole u r) (roletype r t) "
+	"(userlevel u (s0)) (userrange u ((s0) (s1 (c0 c1)))) "
+	"(sidcontext kernel (u r t ((s0) (s0)))) "
+	"(class file (read)) (classorder (file)) "
+	"(allow t self (file (read))) "
+	"(macro m ((levelrange l)) (rangetransition t t file l)) ";
+
+static char messages[4096];
+static int failures;
+
+static void record_message(__attribute__((unused)) int lvl, const char *msg)
+{
+	size_t used = strlen(messages);
+
+	snprintf(messages + used, sizeof(messages) - used, "%s", msg);
+}
+
+/*
+ * Compile the base policy together with the given statements. They must be
+ * accepted and yield one range transition if error is NULL, and be rejected
+ * with that error otherwise.
+ */
+static void check(const char *rule, const char *error)
+{
+	char text[2048];
+	cil_db_t *db;
+	sepol_policydb_t *pdb = NULL;
+	const char *result = NULL;
+	int n;
+
+	n = snprintf(text, sizeof(text), "%s%s", base, rule);
+	if (n < 0 || (size_t)n >= sizeof(text)) {
+		fprintf(stderr, "%s does not fit\n", rule);
+		failures++;
+		return;
+	}
+
+	messages[0] = '\0';
+	cil_db_init(&db);
+	if (cil_add_file(db, "rangetransition.cil", text, (size_t)n) != 0) {
+		result = "was not parsed";
+	} else if (cil_compile(db) != 0) {
+		if (error == NULL) {
+			result = "was rejected";
+		} else if (strstr(messages, error) == NULL) {
+			result = "was rejected for another reason";
+		}
+	} else if (error != NULL) {
+		result = "was accepted";
+	} else if (cil_build_policydb(db, &pdb) != 0) {
+		result = "was not built";
+	} else if (pdb->p.range_tr->nel != 1) {
+		result = "did not yield one range transition";
+	}
+
+	if (result != NULL) {
+		fprintf(stderr, "%s %s\n%s", rule, result, messages);
+		failures++;
+	}
+	sepol_policydb_free(pdb);
+	cil_db_destroy(&db);
+}
+
+int main(void)
+{
+	cil_set_log_handler(record_message);
+
+	/* Valid ranges: in place, as a macro argument and by name. */
+	check("(rangetransition t t file ((s0) (s0)))", NULL);
+	check("(rangetransition t t file ((s0 (c0)) (s1 (c0 c1))))", NULL);
+	check("(call m (((s0) (s1))))", NULL);
+	check("(levelrange l ((s0) (s1))) (rangetransition t t file l)", NULL);
+
+	/* A range given by name is verified where it is declared. */
+	check("(levelrange l ((s1) (s0))) (rangetransition t t file l)",
+	      "Sensitivity s0 does not dominate s1");
+
+	/* A range given in place is verified like one given by name. */
+	check("(rangetransition t t file ((s1) (s0)))",
+	      "Sensitivity s0 does not dominate s1");
+	check("(optional o (rangetransition t t file ((s1) (s0))))",
+	      "Sensitivity s0 does not dominate s1");
+	check("(rangetransition t t file ((s0 (c0)) (s1)))",
+	      "Low level category set must be a subset");
+	check("(rangetransition t t file ((s0 (c1)) (s1 (c1))))",
+	      "Low level sensitivity and categories are not associated");
+	check("(rangetransition t t file ((s0) (s0 (c1))))",
+	      "High level sensitivity and categories are not associated");
+
+	/* So is a range given in place as a macro argument. */
+	check("(call m (((s1) (s0))))", "Sensitivity s0 does not dominate s1");
+
+	if (failures != 0) {
+		fprintf(stderr, "cil rangetransition: %d failed\n", failures);
+		return 1;
+	}
+	puts("cil rangetransition: 4 valid and 7 invalid ranges passed");
+	return 0;
+}
-- 
2.56.1

