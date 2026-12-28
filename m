Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.222.169
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798492131;
	b=h2rLDUzP0t21RhSTXmAjLBN0EO2Sl2ZO0F1fGI1/XMkn+/7KVNM9B7+4v4TBKaVJol0z
	 7pj3kP/Un7/d+7RXCX8rMTnoqR8Sf/bEti+q2ZCyY7n/PpWxSyTa/y6aiA/9cfazv/hhB
	 7VFxDc7MSTRR/SxoTVTylejXI7Gt8p7Gr2+qRkix8XIFgSquoUkjbAJp58xS80eUWV2Z3
	 T4D5i5axCefgBjzKTylo/HDNQSW5EzabD//5OrDnSzQkEKYhaLNRO/6YeiKZvQHWj9Owi
	 90bugRVnXYDpouMxuzSrhe0NynmuD+Zxwe/ciNqiXDHq/fhuEVU7sxhSv9BEicAImAA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798492131;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=HDHbA/LrhUDxbdiKLO1OXx1MXukSH7XKqp8BYMoGPTg=;
	b=c3zr4dy6BqXsPaYIfcJQm/08tGUSK5zAf4lm3QxIbR91rJBwF7Wf8SCcz6wbWcSS7JE3
	 mgluwWX9Tg9zY1UMy9rvO8GCVXOq2aFuuHI1ng9pd0oNsqPdyFprW083TUaq/yKMg+mhC
	 FcD3g5RPqFJpa0V6W71mCf0yplkX1SDm0IzvFr95Zkw+TmHBPc7sTIZCHb5R6SbI148uu
	 cNFyT+Y8CY38vg0TelY228TZ540gb4SM36SnR7wRiPRfszLZQPQFLklP5GcEHOl1cUUKB
	 boagVbefJO0Bf0QIXZAF1woSOr//WrRXzEYyCYGK+fA8oq2yXGHwCzOypSSOzUwLfRw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=qjR66gGF;
	arc=none smtp.remote-ip=209.85.222.169
Received: from mail-qk1-f169.google.com (mail-qk1-f169.google.com [209.85.222.169])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9163C606A68C
	for <selinux@vger.kernel.org>; Mon, 28 Dec 2026 21:08:50 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9163C606A68C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=qjR66gGF
Received: by mail-qk1-f169.google.com with SMTP id af79cd13be357-94c71ef500aso457395085a.2
        for <selinux@vger.kernel.org>; Mon, 28 Dec 2026 13:08:50 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798492129; x=1799096929; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=HDHbA/LrhUDxbdiKLO1OXx1MXukSH7XKqp8BYMoGPTg=;
        b=qjR66gGFTlzP27I1/2XDw2fMR+85acO5P+azu06OQUgdKPQHm6NjK125xk9wmycfG0
         x0nNuzdf2h2ybMWgkTbb7dxGOiovT7Ik7dYDkttx3VZvllnEBQ/va+0XQOXHvNJUS0gR
         xwNwsmwJcvbkGwMBXmzz+laglgR9FTV1BS9qvdH64Zq+7064YTc2sg/EV9/frcDwoEY9
         V/+fmuPhZhXFNH0Vyemmnd5KKnlUpYFOkYzGJDmGkZYMZy++ZtbqhDVvJw32n4yp8EXq
         eHmfzdHAzpgKnvzCuHfZdMDqlRnEOH+r+XDct+H3SZW5dp/knVS3RU4UYa682GEjUgHs
         f8TQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798492129; x=1799096929;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=HDHbA/LrhUDxbdiKLO1OXx1MXukSH7XKqp8BYMoGPTg=;
        b=CKN8cCaXrZr3joQcB1bXMHRDnLO1EMikCq1SNS80BT1HOaYaBe0chc/lEFaShhQJN3
         dIz8cEFAOi9+awvzDyRrqWr7eIt8v2yKXrTIkDDFRuwh0T7Hq/sWyryNUAXZsgvBAQP8
         ZUMz9FAo6/RnVjVy9jPouk2yjdhS6lJfVOzXJddIzpB1jz5E0+/OEGi/EzCFE1SEl7vQ
         nqDzKzxrSFnCgBDTnmHX4edeEK7/iCxs50CGOF0ljqmq6SOJ0l6RLZ8QTy6SxFRbFz8T
         m+wHngIFYr/Td7jEPgFVfyPKl+Xw/90CWgqHiBaYwUstZSIXrwfrcSh9ocuUz6hfHve5
         Pttw==
X-Gm-Message-State: AB4q+uGh65PfBzWRrmsGW8ORw6toXITzgPS8vNHIxcu2dBthnVzeh9q6
	NI7iUqYX6iCHnxuQNOIwPX5WsJdJW6FRb8XVMOCWftm/ncbJwo0esBzWl1lmq01A
X-Gm-Gg: AZFdTZcVeyByDvjiSQp8854bx83NJ3gW1VuVNovwjRPJX/phHan6vI9ZSqNQGUvAk8l
	6wkAm/8LQaH7sv8j2s63wnichkw/WTM95t+cIRlJfWikw66lYGOPRgdS97JyeDydlY1ey3tqma8
	rI0jmLNcJsIF5bDN4UGBI75S/hDiKR3zsONzG94OEwsHr03sfqRpzpZj55jhrNDWcujAi/sNwlZ
	FrrYOLpMpGM8jsp5roXThfnny7uHm636xeCGsz2wsrNq7pQkEbpMOw3jEQV5PII+jUHoeiJMYxr
	sovvqzpR0+cNKUfudSMb2+5pTwJuD2bNZAYics7J0Y9lpQOsZ/xhdZ4Wl9lMccSumJBdCEmT38S
	l2qmFzRiNFiyOvQ4mBfRNcHb9gQE0wadcPG9gdyqzHHmul7LWySxj7EUbDgrSDeoeCFY+JbK1l5
	ngCJAC6X/GiOiXDDkBzurWyUPMJFtMfc0rGTCJ5pT35GQT69s/1OWTdbNLdQe0c8RuHkQzlkH9D
	6UfRnOl4xGm/sfd3m8QzW/ar4xZRAZTa0CfVayyBovOxPKNf+fp8ncKVGJhh1QbRtNhgMZ35B9+
	9xxnh77cQdqm64eP7n4YFtOeM3p1Rmjt6V4YidB9lgygNHUlJaWw67NjLiMVG6+viDlzDCADXsE
	v8oGdTje3S8ExDj1Mglz+mg8evUCq9Gotw8V+tShkIxuS1syVCXwczzF6NIeQ4vQnd2Vq0ToXVy
	CJZmjuPiVIbaa0mIaaF6/dpd8zUn0CWk7GV/cui1RZDsrVcamKzRYfKxxapPv4KUNUSNo4ryQSN
	FjWG+NT5vOW2rWviw==
X-Received: by 2002:a05:620a:408c:b0:955:2c49:d487 with SMTP id af79cd13be357-9562e6c48bfmr3811940485a.66.1798492129511;
        Mon, 28 Dec 2026 13:08:49 -0800 (PST)
Received: from fedora (ec2-52-70-167-183.compute-1.amazonaws.com. [52.70.167.183])
        by smtp.gmail.com with ESMTPSA id af79cd13be357-951df9f7de6sm2206175685a.26.2026.12.28.13.08.48
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 28 Dec 2026 13:08:49 -0800 (PST)
From: Stephen Smalley <stephen.smalley.work@gmail.com>
To: selinux@vger.kernel.org
Cc: plautrba@redhat.com,
	omosnacek@gmail.com,
	jason@perfinion.com,
	jwcart2@gmail.com,
	cathy.hu@suse.com,
	Stephen Smalley <stephen.smalley.work@gmail.com>
Subject: [PATCH 167/423] libsepol: write the types of a constraint on an attribute that is expanded
Date: Mon, 28 Dec 2026 16:01:58 -0500
Message-ID: <20261228210648.3758819-167-stephen.smalley.work@gmail.com>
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

A binary policy made by checkpolicy has no types for an attribute with
"expandattribute ... true": its rules are for the types.  A constraint
has the types as well, and beside them the names as they were written,
which the conversion to CIL and to policy.conf use.  For

    attribute exp_attr;
    expandattribute exp_attr true;
    type exp_a, exp_attr;
    type exp_b, exp_attr;
    constrain file { write } ( t1 != exp_attr );

"checkpolicy -b -C" writes

    (typeattribute exp_attr)
    (constrain (file (write)) (neq t1 exp_attr))

without the types of the attribute, and "checkpolicy -b -F" does the
same.  In a policy that is built from this text the constraint is for
no type: exp_a and exp_b may write.

Write the names of a constraint only when their types in the policy
are the types of the constraint, and the types otherwise:

    (constrain (file (write)) (neq t1 (exp_a exp_b)))

The expected output of the checkpolicy tests had the attribute in its
validatetrans rule in this way.

Reference: ANT-2026-O0KYH09T
Fixes: f9ae34a40440 ("libsepol: Expand attributes with TYPE_FLAGS_EXPAND_ATTR_TRUE set")
Signed-off-by: Stephen Smalley <stephen.smalley.work@gmail.com>
---
 .../tests/policy_allonce.expected.conf        |   2 +-
 .../tests/policy_allonce.expected_opt.conf    |   2 +-
 .../tests/policy_allonce_mls.expected.conf    |   2 +-
 .../policy_allonce_mls.expected_opt.conf      |   2 +-
 .../tests/policy_allonce_xen.expected.conf    |   2 +-
 .../policy_allonce_xen.expected_opt.conf      |   2 +-
 libsepol/src/kernel_to_cil.c                  |   6 +-
 libsepol/src/kernel_to_common.c               |  38 +++++
 libsepol/src/kernel_to_common.h               |   2 +
 libsepol/src/kernel_to_conf.c                 |   6 +-
 libsepol/tests/libsepol-tests.c               |   2 +
 .../test-constraint-names/expandattr.conf     |  39 ++++++
 libsepol/tests/test-constraint-names.c        | 130 ++++++++++++++++++
 libsepol/tests/test-constraint-names.h        |  10 ++
 14 files changed, 231 insertions(+), 14 deletions(-)
 create mode 100644 libsepol/tests/policies/test-constraint-names/expandattr.conf
 create mode 100644 libsepol/tests/test-constraint-names.c
 create mode 100644 libsepol/tests/test-constraint-names.h

diff --git a/checkpolicy/tests/policy_allonce.expected.conf b/checkpolicy/tests/policy_allonce.expected.conf
index c11009924e86..9ecb2ccc8c5f 100644
--- a/checkpolicy/tests/policy_allonce.expected.conf
+++ b/checkpolicy/tests/policy_allonce.expected.conf
@@ -76,7 +76,7 @@ role_transition ROLE1 TYPE1:process ROLE2;
 allow ROLE1 ROLE2;
 user USER1 roles ROLE1;
 constrain CLASS1 { PERM1 } (u1 == u2 or (r1 == r2 and t1 == t2));
-validatetrans CLASS2 (u1 == u2 and t3 == ATTR1);
+validatetrans CLASS2 (u1 == u2 and t3 == { TYPE1 TYPE2 });
 sid kernel USER1:ROLE1:TYPE1
 sid unlabeled USER1:ROLE1:TYPE1
 fs_use_xattr btrfs USER1:ROLE1:TYPE1;
diff --git a/checkpolicy/tests/policy_allonce.expected_opt.conf b/checkpolicy/tests/policy_allonce.expected_opt.conf
index 2510c91ac180..1520eb01fa12 100644
--- a/checkpolicy/tests/policy_allonce.expected_opt.conf
+++ b/checkpolicy/tests/policy_allonce.expected_opt.conf
@@ -76,7 +76,7 @@ role_transition ROLE1 TYPE1:process ROLE2;
 allow ROLE1 ROLE2;
 user USER1 roles ROLE1;
 constrain CLASS1 { PERM1 } (u1 == u2 or (r1 == r2 and t1 == t2));
-validatetrans CLASS2 (u1 == u2 and t3 == ATTR1);
+validatetrans CLASS2 (u1 == u2 and t3 == { TYPE1 TYPE2 });
 sid kernel USER1:ROLE1:TYPE1
 sid unlabeled USER1:ROLE1:TYPE1
 fs_use_xattr btrfs USER1:ROLE1:TYPE1;
diff --git a/checkpolicy/tests/policy_allonce_mls.expected.conf b/checkpolicy/tests/policy_allonce_mls.expected.conf
index 693a5b7f1a2f..2ee54b2faecc 100644
--- a/checkpolicy/tests/policy_allonce_mls.expected.conf
+++ b/checkpolicy/tests/policy_allonce_mls.expected.conf
@@ -70,7 +70,7 @@ role_transition ROLE1 TYPE1:process ROLE2;
 allow ROLE1 ROLE2;
 user USER1 roles ROLE1 level s0 range s0 - s1:c0,c1;
 constrain CLASS1 { PERM1 } (u1 == u2 or (r1 == r2 and t1 == t2));
-validatetrans CLASS2 (u1 == u2 and t3 == ATTR1);
+validatetrans CLASS2 (u1 == u2 and t3 == { TYPE1 TYPE2 });
 sid kernel USER1:ROLE1:TYPE1:s0 - s1:c0,c1
 fs_use_xattr btrfs USER1:ROLE1:TYPE1:s0 - s1:c0,c1;
 fs_use_trans devpts USER1:ROLE1:TYPE1:s0 - s0;
diff --git a/checkpolicy/tests/policy_allonce_mls.expected_opt.conf b/checkpolicy/tests/policy_allonce_mls.expected_opt.conf
index b738f12b20a9..486aa8859fbb 100644
--- a/checkpolicy/tests/policy_allonce_mls.expected_opt.conf
+++ b/checkpolicy/tests/policy_allonce_mls.expected_opt.conf
@@ -70,7 +70,7 @@ role_transition ROLE1 TYPE1:process ROLE2;
 allow ROLE1 ROLE2;
 user USER1 roles ROLE1 level s0 range s0 - s1:c0,c1;
 constrain CLASS1 { PERM1 } (u1 == u2 or (r1 == r2 and t1 == t2));
-validatetrans CLASS2 (u1 == u2 and t3 == ATTR1);
+validatetrans CLASS2 (u1 == u2 and t3 == { TYPE1 TYPE2 });
 sid kernel USER1:ROLE1:TYPE1:s0 - s1:c0,c1
 fs_use_xattr btrfs USER1:ROLE1:TYPE1:s0 - s1:c0,c1;
 fs_use_trans devpts USER1:ROLE1:TYPE1:s0 - s0;
diff --git a/checkpolicy/tests/policy_allonce_xen.expected.conf b/checkpolicy/tests/policy_allonce_xen.expected.conf
index e72517f4f59b..a93612d22af9 100644
--- a/checkpolicy/tests/policy_allonce_xen.expected.conf
+++ b/checkpolicy/tests/policy_allonce_xen.expected.conf
@@ -56,7 +56,7 @@ role_transition ROLE1 TYPE1:process ROLE2;
 allow ROLE1 ROLE2;
 user USER1 roles ROLE1;
 constrain CLASS1 { PERM1 } (u1 == u2 or (r1 == r2 and t1 == t2));
-validatetrans CLASS2 (u1 == u2 and t3 == ATTR1);
+validatetrans CLASS2 (u1 == u2 and t3 == { TYPE1 TYPE2 });
 sid xen USER1:ROLE1:TYPE1
 sid domio USER1:ROLE1:TYPE1
 pirqcon 13 USER1:ROLE1:TYPE1
diff --git a/checkpolicy/tests/policy_allonce_xen.expected_opt.conf b/checkpolicy/tests/policy_allonce_xen.expected_opt.conf
index 932ff1f81a1f..9b381cc87a9e 100644
--- a/checkpolicy/tests/policy_allonce_xen.expected_opt.conf
+++ b/checkpolicy/tests/policy_allonce_xen.expected_opt.conf
@@ -52,7 +52,7 @@ role_transition ROLE1 TYPE1:process ROLE2;
 allow ROLE1 ROLE2;
 user USER1 roles ROLE1;
 constrain CLASS1 { PERM1 } (u1 == u2 or (r1 == r2 and t1 == t2));
-validatetrans CLASS2 (u1 == u2 and t3 == ATTR1);
+validatetrans CLASS2 (u1 == u2 and t3 == { TYPE1 TYPE2 });
 sid xen USER1:ROLE1:TYPE1
 sid domio USER1:ROLE1:TYPE1
 pirqcon 13 USER1:ROLE1:TYPE1
diff --git a/libsepol/src/kernel_to_cil.c b/libsepol/src/kernel_to_cil.c
index e67a28508e8c..9c984cfeebdd 100644
--- a/libsepol/src/kernel_to_cil.c
+++ b/libsepol/src/kernel_to_cil.c
@@ -254,10 +254,8 @@ static char *constraint_expr_to_str(struct policydb *pdb,
 			} else {
 				char *names = NULL;
 				if (curr->attr & CEXPR_TYPE) {
-					struct type_set *ts = curr->type_names;
-					names = ebitmap_to_str(
-						&ts->types,
-						pdb->p_type_val_to_name, 1);
+					names = constraint_expr_types_to_str(
+						pdb, curr);
 				} else if (curr->attr & CEXPR_USER) {
 					names = ebitmap_to_str(
 						&curr->names,
diff --git a/libsepol/src/kernel_to_common.c b/libsepol/src/kernel_to_common.c
index 0f93169dbeaf..820184d6ed0d 100644
--- a/libsepol/src/kernel_to_common.c
+++ b/libsepol/src/kernel_to_common.c
@@ -368,6 +368,44 @@ exit:
 	return str;
 }
 
+/*
+ * A constraint expression stores its types twice: names holds the types
+ * that are enforced, type_names the types and attributes as they were named
+ * in the policy source. An attribute named there does not need to have kept
+ * its types in the kernel policy (e.g. "expandattribute ... true"), so only
+ * write type_names if it still denotes the enforced types.
+ */
+char *constraint_expr_types_to_str(const struct policydb *pdb,
+				   const struct constraint_expr *expr)
+{
+	const struct ebitmap *map = &expr->type_names->types;
+	struct ebitmap_node *node;
+	struct ebitmap types;
+	uint32_t i;
+	int rc = 0;
+
+	ebitmap_init(&types);
+
+	ebitmap_for_each_positive_bit(map, node, i) {
+		if (i >= pdb->p_types.nprim) {
+			rc = -1;
+			break;
+		}
+		rc = ebitmap_union(&types, &pdb->attr_type_map[i]);
+		if (rc != 0) {
+			break;
+		}
+	}
+
+	if (rc != 0 || !ebitmap_cmp(&types, &expr->names)) {
+		map = &expr->names;
+	}
+
+	ebitmap_destroy(&types);
+
+	return ebitmap_to_str(map, pdb->p_type_val_to_name, 1);
+}
+
 int strs_stack_init(struct strs **stack)
 {
 	return strs_init(stack, STACK_SIZE);
diff --git a/libsepol/src/kernel_to_common.h b/libsepol/src/kernel_to_common.h
index 2811fbb7c759..20d07ebdd9d8 100644
--- a/libsepol/src/kernel_to_common.h
+++ b/libsepol/src/kernel_to_common.h
@@ -81,6 +81,8 @@ int hashtab_ordered_to_strs(char *key, void *data, void *args);
 int ebitmap_to_strs(const struct ebitmap *map, struct strs *strs,
 		    char **val_to_name);
 char *ebitmap_to_str(const struct ebitmap *map, char **val_to_name, int sort);
+char *constraint_expr_types_to_str(const struct policydb *pdb,
+				   const struct constraint_expr *expr);
 
 int strs_stack_init(struct strs **stack);
 void strs_stack_destroy(struct strs **stack);
diff --git a/libsepol/src/kernel_to_conf.c b/libsepol/src/kernel_to_conf.c
index 525b04fef36a..bfe35a6fa73b 100644
--- a/libsepol/src/kernel_to_conf.c
+++ b/libsepol/src/kernel_to_conf.c
@@ -253,10 +253,8 @@ static char *constraint_expr_to_str(struct policydb *pdb,
 			} else {
 				char *names = NULL;
 				if (curr->attr & CEXPR_TYPE) {
-					struct type_set *ts = curr->type_names;
-					names = ebitmap_to_str(
-						&ts->types,
-						pdb->p_type_val_to_name, 1);
+					names = constraint_expr_types_to_str(
+						pdb, curr);
 				} else if (curr->attr & CEXPR_USER) {
 					names = ebitmap_to_str(
 						&curr->names,
diff --git a/libsepol/tests/libsepol-tests.c b/libsepol/tests/libsepol-tests.c
index 9c3416696898..df0402a6d38c 100644
--- a/libsepol/tests/libsepol-tests.c
+++ b/libsepol/tests/libsepol-tests.c
@@ -19,6 +19,7 @@
  */
 
 #include "test-cond.h"
+#include "test-constraint-names.h"
 #include "test-constraint-to-cil.h"
 #include "test-cond-normalize.h"
 #include "test-ebitmap.h"
@@ -107,6 +108,7 @@ static bool do_tests(int interactive, int verbose)
 
 	DECLARE_SUITE(ebitmap);
 	DECLARE_SUITE(cond);
+	DECLARE_SUITE(constraint_names);
 	DECLARE_SUITE(constraint_to_cil);
 	DECLARE_SUITE(cond_normalize);
 	DECLARE_SUITE(linker);
diff --git a/libsepol/tests/policies/test-constraint-names/expandattr.conf b/libsepol/tests/policies/test-constraint-names/expandattr.conf
new file mode 100644
index 000000000000..61032de96428
--- /dev/null
+++ b/libsepol/tests/policies/test-constraint-names/expandattr.conf
@@ -0,0 +1,39 @@
+class file
+
+sid kernel
+
+class file { read write }
+
+ifdef(`enable_mls',`
+sensitivity s0;
+dominance { s0 }
+category c0;
+level s0:c0;
+
+mlsconstrain file { read } ( l1 eq l2 or t2 != exp_attr );
+mlsvalidatetrans file ( l1 eq l2 or t1 == exp_attr );
+')
+
+attribute exp_attr;
+attribute empty_attr;
+attribute kept_attr;
+expandattribute exp_attr true;
+expandattribute empty_attr true;
+expandattribute kept_attr false;
+
+type sys_isid;
+type exp_a, exp_attr;
+type exp_b, exp_attr;
+type kept_a, kept_attr;
+
+allow { exp_a exp_b kept_a } sys_isid : file { read write };
+
+role sys_role;
+role sys_role types { sys_isid exp_a exp_b kept_a };
+gen_user(sys_user,, sys_role, s0, s0 - s0:c0)
+
+constrain file { write } ( t1 != exp_attr );
+constrain file { read } ( t1 == kept_attr or t2 == empty_attr );
+validatetrans file ( t3 == exp_attr );
+
+sid kernel gen_context(sys_user:sys_role:sys_isid, s0)
diff --git a/libsepol/tests/test-constraint-names.c b/libsepol/tests/test-constraint-names.c
new file mode 100644
index 000000000000..4b0d554df6df
--- /dev/null
+++ b/libsepol/tests/test-constraint-names.c
@@ -0,0 +1,130 @@
+#include "test-constraint-names.h"
+
+#include "helpers.h"
+
+#include <sepol/kernel_to_cil.h>
+#include <sepol/kernel_to_conf.h>
+#include <sepol/policydb/expand.h>
+#include <sepol/policydb/link.h>
+
+#include <stdio.h>
+#include <stdlib.h>
+#include <string.h>
+
+extern int mls;
+
+static policydb_t basemod, expanded;
+
+int constraint_names_test_init(void)
+{
+	if (test_load_policy(&basemod, POLICY_BASE, mls,
+			     "test-constraint-names", "expandattr.conf"))
+		return -1;
+
+	if (link_modules(NULL, &basemod, NULL, 0, 0)) {
+		fprintf(stderr, "link modules failed\n");
+		goto err_base;
+	}
+
+	if (policydb_init(&expanded)) {
+		fprintf(stderr, "out of memory!\n");
+		goto err_base;
+	}
+
+	if (expand_module(NULL, &basemod, &expanded, 0, 0)) {
+		fprintf(stderr, "expand modules failed\n");
+		policydb_destroy(&expanded);
+		goto err_base;
+	}
+
+	return 0;
+
+err_base:
+	policydb_destroy(&basemod);
+	return -1;
+}
+
+int constraint_names_test_cleanup(void)
+{
+	policydb_destroy(&basemod);
+	policydb_destroy(&expanded);
+	return 0;
+}
+
+/*
+ * An attribute marked "expandattribute ... true" has no types left in the
+ * kernel policy, so a constraint naming it has to be written with the types
+ * that are enforced. Writing the attribute would constrain an empty set once
+ * the output is compiled again.
+ */
+static void test_constraint_names_to_cil(void)
+{
+	char *buf = NULL;
+	size_t len = 0;
+	FILE *out;
+
+	out = open_memstream(&buf, &len);
+	CU_ASSERT_PTR_NOT_NULL_FATAL(out);
+	CU_ASSERT(sepol_kernel_policydb_to_cil(out, &expanded) == 0);
+	CU_ASSERT_FATAL(fclose(out) == 0);
+	CU_ASSERT_PTR_NOT_NULL_FATAL(buf);
+
+	CU_ASSERT_PTR_NULL(strstr(buf, "(typeattributeset exp_attr "));
+	CU_ASSERT_PTR_NULL(strstr(buf, "t1 exp_attr"));
+	CU_ASSERT_PTR_NULL(strstr(buf, "t3 exp_attr"));
+	CU_ASSERT_PTR_NOT_NULL(strstr(buf, "(neq t1 (exp_a exp_b))"));
+	CU_ASSERT_PTR_NOT_NULL(strstr(buf, "(eq t3 (exp_a exp_b))"));
+	if (mls) {
+		CU_ASSERT_PTR_NOT_NULL(strstr(buf, "(neq t2 (exp_a exp_b))"));
+		CU_ASSERT_PTR_NOT_NULL(strstr(buf, "(eq t1 (exp_a exp_b))"));
+	}
+
+	/* attributes that still denote the enforced types keep their name */
+	CU_ASSERT_PTR_NOT_NULL(strstr(buf, "(eq t1 kept_attr)"));
+	CU_ASSERT_PTR_NOT_NULL(strstr(buf, "(eq t2 empty_attr)"));
+
+	free(buf);
+}
+
+static void test_constraint_names_to_conf(void)
+{
+	char *buf = NULL;
+	size_t len = 0;
+	FILE *out;
+
+	out = open_memstream(&buf, &len);
+	CU_ASSERT_PTR_NOT_NULL_FATAL(out);
+	CU_ASSERT(sepol_kernel_policydb_to_conf(out, &expanded) == 0);
+	CU_ASSERT_FATAL(fclose(out) == 0);
+	CU_ASSERT_PTR_NOT_NULL_FATAL(buf);
+
+	CU_ASSERT_PTR_NULL(strstr(buf, "typeattribute exp_a "));
+	CU_ASSERT_PTR_NULL(strstr(buf, "= exp_attr"));
+	CU_ASSERT_PTR_NOT_NULL(strstr(buf, "t1 != { exp_a exp_b }"));
+	CU_ASSERT_PTR_NOT_NULL(strstr(buf, "t3 == { exp_a exp_b }"));
+	if (mls) {
+		CU_ASSERT_PTR_NOT_NULL(strstr(buf, "t2 != { exp_a exp_b }"));
+		CU_ASSERT_PTR_NOT_NULL(strstr(buf, "t1 == { exp_a exp_b }"));
+	}
+
+	/* attributes that still denote the enforced types keep their name */
+	CU_ASSERT_PTR_NOT_NULL(strstr(buf, "t1 == kept_attr"));
+	CU_ASSERT_PTR_NOT_NULL(strstr(buf, "t2 == empty_attr"));
+
+	free(buf);
+}
+
+int constraint_names_add_tests(CU_pSuite suite)
+{
+	if (NULL == CU_add_test(suite, "constraint_names_to_cil",
+				test_constraint_names_to_cil)) {
+		CU_cleanup_registry();
+		return CU_get_error();
+	}
+	if (NULL == CU_add_test(suite, "constraint_names_to_conf",
+				test_constraint_names_to_conf)) {
+		CU_cleanup_registry();
+		return CU_get_error();
+	}
+	return 0;
+}
diff --git a/libsepol/tests/test-constraint-names.h b/libsepol/tests/test-constraint-names.h
new file mode 100644
index 000000000000..1e732ac1ff0b
--- /dev/null
+++ b/libsepol/tests/test-constraint-names.h
@@ -0,0 +1,10 @@
+#ifndef TEST_CONSTRAINT_NAMES_H__
+#define TEST_CONSTRAINT_NAMES_H__
+
+#include <CUnit/Basic.h>
+
+int constraint_names_test_init(void);
+int constraint_names_test_cleanup(void);
+int constraint_names_add_tests(CU_pSuite suite);
+
+#endif
-- 
2.56.1

