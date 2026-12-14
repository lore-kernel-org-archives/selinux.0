Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.160.180
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797276848;
	b=PYunuuxNxfiM/bsQJOgajkVJ9pdiQzp2g+AsmC6vPVXocjA3xt8jmfMDkBNNd+k0CYCc
	 ER0nl/Hfu7XhSeaFSmgKvCmLC2EgvIiOBEAf8H7FYxPxwV/KDT//V4z364djZPVwRv2DR
	 RnqwFSACFxDFmEgfVoP4dBl3V12Jpw6RidswpPZyMNPKLPzO+s+4NQ7HtobfZogigAP38
	 RMviig0d/m9zE/XUllu5JPkJwJKSQYMOZjd8BA0OdELmBr3GP8ZKEDS78UHP+TAQ0TyJk
	 FU2IAwVOFa6wWAL94hgcWxl2MuGCm0CQE1DUyv82IeLKVokif6Q0CruHMYpwo4iISZg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797276848;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=16SpaIlXpywKovaTkl7sEa5FGWzGrOn90y5zW4ynAME=;
	b=3rw7EkV+7+NnE5EE93T5Ib5eDk+6pZDJ8T8rUGqJIUGufFzQl3/55DepGen9ex0hpXnX
	 JDSQJkcP6DRbdBlF/nVFnsYSXcnQ9IjUI34GEIz579dKocleodSvgEisfxOVGFt72ZX18
	 5/CxPV8oneSGjgYV7T4411K6qXKgZ+b28IGCV9TFIouKdN8FuvVe/j5hbhExMR24wxk4X
	 KlAnSjI6viOXd/BcnsDeU1l1nENCn5fetgxjHpv68bFWHltUzXzBDucEVeDK4I0jx730B
	 WUzMbL2OkeVnvwoCHgYtw/GhvOJCa4ObRtp/yUqFHccdFnh6D5G7ne3FYvMIue1T7ow==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=0wgwRqN7;
	arc=none smtp.remote-ip=209.85.160.180
Received: from mail-qt1-f180.google.com (mail-qt1-f180.google.com [209.85.160.180])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 08E8A606A31D
	for <selinux@vger.kernel.org>; Mon, 14 Dec 2026 19:34:07 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 08E8A606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=0wgwRqN7
Received: by mail-qt1-f180.google.com with SMTP id d75a77b69052e-55e0e8bdd43so22899451cf.0
        for <selinux@vger.kernel.org>; Mon, 14 Dec 2026 11:34:07 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797276847; x=1797881647; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=16SpaIlXpywKovaTkl7sEa5FGWzGrOn90y5zW4ynAME=;
        b=0wgwRqN7oNAgGAwH1ZyzCSAU0+4pNohAe81u3ZQ2b+EmXvwQsBjhp1dmQabg0UwZ42
         17WglQA7fUy1E4TOt7HITfJKC35Q2+OvkvIKHG2oO9EJU6AyYTsno+M4UJBACQiBDS7C
         d3uh2C0eMuTds9XKAV+dvyA2jF/ELCOgQWBL/KNdVhcd4yXpOncVCoKuqwN4o6G3cRil
         JbxL4MvRcQW9hrUbkem3p/HUo4sakNN1gHA/YupLm2kxyGKNfA0KXz6iHEtMzh7MLL4e
         DkrdPuUl8nn1wxYYzxwnKgUhJshClOC5IQ123Ti+9ZK+8UmeWcBx3Q7Bce/28G9eLlU4
         OTug==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797276847; x=1797881647;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=16SpaIlXpywKovaTkl7sEa5FGWzGrOn90y5zW4ynAME=;
        b=wA+apDH4VPL7cG4IOk/6OcdCEds7hzeVNtqphQwmFcZ1j4UzaxUNm/tOvPPm1u0pJE
         imVgPrz06CVk0Lc4Y/V5wlg57W4wxqbOCOUqy3pZ4+VSseS2Co7KodHPTr73FidsYuJM
         rifjFQkxdVYvriU9Z3s02vCFq9z8PM5lVhW3tNp4yClIzaGiOHX0TF5NerDa6FuQ7S+u
         yv2CGErsVNfq8e49Jj0U+XL706d+M7SaPYitod4MU2TMQY/O4RvLDIJ1X/5d16T+TsMV
         W/eqzTl2LyUeFwHB3LUPxvIjauZ7n1+7PJOCPG7hdFYiyRZrHHaiO8dVsXsz3z3G4T1n
         lPjA==
X-Gm-Message-State: APuU4Z8WdfONbyvEzW8i5xVKJsyX4t6FgXmYf+/v4yCv4ba7G8T7Wozn
	Dh7qVj914lFuj/Swlm3IB4K2ADb4VzOEVf2f0BkAqluyAwCiql51mnGZrgg4X1bQ
X-Gm-Gg: AZFdTZcy2gXE/i6PAmP6SytgwhcVc23naybxr291kU9z9lwP30+QVWN0HEECQP2XlTF
	I7J6Ylf2wPtfEGHbNke8W46uUBMDaZuGvQr4C0Bet5OGZG1kzvFn0ZZlCmKiEEaui6DM2YL4FF2
	rsBUs769TysobWdJyD6ZtXYSxlHYf0US7OXLWXkpV63q6/zoRC5uiIp3sY7xN8+rtLrXWU9ozwR
	DMzncIPyPzlZzQ/ICh6T0sxyeWhnjxS/PZLRa+MBharVMJjz4ZA7GMSh7q8muF5CGm/VwwvUve2
	XWObSQUii1w0g46yXSO8rKNu+37lfnmD5O086C+aEOrr1cIlJ4QNrtmAp2Ij1JLdYOwIOdbbJd2
	JEmSnrkdxjN4TI7RIJEuxdOoeTxOzXBEOXNunO6c7JzE5kcF7g0ptT17wrcY4wElte9cyv7AH8N
	PxBUObrZhWunhP2W3dI2saQwlwnQXG9H1UpbWfBqk137tvdc7B6kAS7goXIdJAcdw+NK5FnrjDM
	9qqRpNsx5F9/xLvshdXuDd6EQJ0xU64cly3BLZoQi1rlglyZEyl+zu+V8kioE7hZIWOEbg+uKFy
	2yAgd6OZ2NMG/rugdcyjVKc94EnbaINgAUgXfmeI4BA7X9jl4lJ9pPxn3YiYC8IAFmhZ75e1R75
	0QkRJZklR1ChBOVqySi7GZOJ1ci/m2FnyzQN/TT/FKvfQiyd/dRE3V9bcjJZPKXTOQV7nAe0bV9
	9oiHEAUt+O0uIdxIFLLyVX4BtHZREkDIDkkShJgoVi9TZYDVdaCWggxnESJegFVBDAIAFL
X-Received: by 2002:ac8:5f52:0:b0:55c:cff6:5683 with SMTP id d75a77b69052e-55ea9d0497dmr145041171cf.1.1797276846650;
        Mon, 14 Dec 2026 11:34:06 -0800 (PST)
Received: from fedora (ec2-52-70-167-183.compute-1.amazonaws.com. [52.70.167.183])
        by smtp.gmail.com with ESMTPSA id d75a77b69052e-55f2a4e198esm47996151cf.3.2026.12.14.11.34.06
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 11:34:06 -0800 (PST)
From: Stephen Smalley <stephen.smalley.work@gmail.com>
To: selinux@vger.kernel.org
Cc: Stephen Smalley <stephen.smalley.work@gmail.com>
Subject: [RFC PATCH v2 30/33] libsepol: do not sort portcon and ibpkeycon when writing policy.conf
Date: Mon, 14 Dec 2026 14:32:49 -0500
Message-ID: <20261214193253.234257-30-stephen.smalley.work@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261214193253.234257-1-stephen.smalley.work@gmail.com>
References: <20261214193253.234257-1-stephen.smalley.work@gmail.com>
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

The port and ibpkey contexts of a policy are searched in order and the
first entry covering the port or pkey is used, by the kernel as well as
by sepol_port_sid() and sepol_ibpkey_sid(). checkpolicy therefore keeps
portcon and ibpkeycon statements in the order they are written, and it
accepts overlapping ranges unless an entry is covered completely by a
single earlier one.

sepol_kernel_policydb_to_conf() passes the policy to sort_ocontexts()
before it writes these statements, which orders both lists by the size
of the range. For a policy built from

    portcon tcp 8000-8999 u:r:wide_port_t
    portcon tcp 8990-9010 u:r:narrow_port_t

"checkpolicy -b -F" writes the 8990-9010 statement first, and compiling
its output gives, without any diagnostic, a policy in which the ports
8990-8999 are narrow_port_t instead of wide_port_t. The lists are sorted
in place, so the policydb handed to the function changes the same way.

Give sort_ocontexts() a parameter to leave these two lists in the order
of the policy and set it when writing a policy.conf. The other users
keep sorting them: secilc orders the statements written by the CIL
writer itself, and "checkpolicy -S" asks for the order of secilc.

In the order of the policy an entry may be covered completely by an
earlier one: sepol_port_modify() and sepol_ibpkey_modify() put the local
entries of libsemanage in front of the ones of the policy. Such an entry
never matches and checkpolicy rejects it as duplicate or hidden, so do
not write it. Until now a narrower one was written in front of the local
entry covering it and took over its ports, and an exact duplicate made
the output fail to compile ("duplicate portcon entry").

Add a regression test that compiles the written policy.conf again and
compares the first matching entries, for overlapping ranges and for
local entries added with sepol_port_modify() and sepol_ibpkey_modify().

Reference: ANT-2026-QS23Q1EN
Fixes: 0a08fd1e6979 ("libsepol: Add ability to convert binary policy to policy.conf file")
Signed-off-by: Stephen Smalley <stephen.smalley.work@gmail.com>
---
 libsepol/src/kernel_to_cil.c                  |   2 +-
 libsepol/src/kernel_to_common.c               |  26 ++-
 libsepol/src/kernel_to_common.h               |   2 +-
 libsepol/src/kernel_to_conf.c                 |  44 +++-
 libsepol/src/policydb.c                       |   2 +-
 libsepol/tests/libsepol-tests.c               |   2 +
 .../test-kernel-to-conf/ocontext-order.conf   |  32 +++
 libsepol/tests/test-kernel-to-conf.c          | 214 ++++++++++++++++++
 libsepol/tests/test-kernel-to-conf.h          |  10 +
 9 files changed, 322 insertions(+), 12 deletions(-)
 create mode 100644 libsepol/tests/policies/test-kernel-to-conf/ocontext-order.conf
 create mode 100644 libsepol/tests/test-kernel-to-conf.c
 create mode 100644 libsepol/tests/test-kernel-to-conf.h

diff --git a/libsepol/src/kernel_to_cil.c b/libsepol/src/kernel_to_cil.c
index 81e266f5c5a3..0e4db64c6b8e 100644
--- a/libsepol/src/kernel_to_cil.c
+++ b/libsepol/src/kernel_to_cil.c
@@ -3667,7 +3667,7 @@ int sepol_kernel_policydb_to_cil(FILE *out, struct policydb *pdb)
 	strs_write_each(non_mls_constraints, out);
 	strs_write_each(non_mls_validatetrans, out);
 
-	rc = sort_ocontexts(pdb);
+	rc = sort_ocontexts(pdb, 0);
 	if (rc != 0) {
 		goto exit;
 	}
diff --git a/libsepol/src/kernel_to_common.c b/libsepol/src/kernel_to_common.c
index 3edcabcfa802..f666b488e63c 100644
--- a/libsepol/src/kernel_to_common.c
+++ b/libsepol/src/kernel_to_common.c
@@ -702,7 +702,12 @@ static int sort_ocontext_data(struct ocontext **ocons,
 	return 0;
 }
 
-int sort_ocontexts(struct policydb *pdb)
+/*
+ * Port and ibpkey contexts are searched for the first entry covering a value,
+ * so sorting them changes the meaning of overlapping ranges. They are left in
+ * the order of the policy if keep_range_order is set.
+ */
+int sort_ocontexts(struct policydb *pdb, int keep_range_order)
 {
 	int rc = 0;
 
@@ -712,9 +717,12 @@ int sort_ocontexts(struct policydb *pdb)
 			goto exit;
 		}
 
-		rc = sort_ocontext_data(&pdb->ocontexts[2], portcon_data_cmp);
-		if (rc != 0) {
-			goto exit;
+		if (!keep_range_order) {
+			rc = sort_ocontext_data(&pdb->ocontexts[2],
+						portcon_data_cmp);
+			if (rc != 0) {
+				goto exit;
+			}
 		}
 
 		rc = sort_ocontext_data(&pdb->ocontexts[3], netif_data_cmp);
@@ -732,10 +740,12 @@ int sort_ocontexts(struct policydb *pdb)
 			goto exit;
 		}
 
-		rc = sort_ocontext_data(&pdb->ocontexts[OCON_IBPKEY],
-					ibpkey_data_cmp);
-		if (rc != 0) {
-			goto exit;
+		if (!keep_range_order) {
+			rc = sort_ocontext_data(&pdb->ocontexts[OCON_IBPKEY],
+						ibpkey_data_cmp);
+			if (rc != 0) {
+				goto exit;
+			}
 		}
 
 		rc = sort_ocontext_data(&pdb->ocontexts[OCON_IBENDPORT],
diff --git a/libsepol/src/kernel_to_common.h b/libsepol/src/kernel_to_common.h
index f319ea505de5..6c17ca234225 100644
--- a/libsepol/src/kernel_to_common.h
+++ b/libsepol/src/kernel_to_common.h
@@ -90,6 +90,6 @@ int strs_stack_empty(const struct strs *stack);
 
 struct strs *isids_to_strs(const char *const *sid_to_str, unsigned num_sids,
 			   struct ocontext *isids);
-int sort_ocontexts(struct policydb *pdb);
+int sort_ocontexts(struct policydb *pdb, int keep_range_order);
 
 int check_for_supported_policy(struct policydb *pdb);
diff --git a/libsepol/src/kernel_to_conf.c b/libsepol/src/kernel_to_conf.c
index 6c6e56036577..9a0d06368f15 100644
--- a/libsepol/src/kernel_to_conf.c
+++ b/libsepol/src/kernel_to_conf.c
@@ -2860,6 +2860,7 @@ exit:
 static int write_selinux_port_rules_to_conf(FILE *out, struct policydb *pdb)
 {
 	struct ocontext *portcon;
+	struct ocontext *prev;
 	const char *protocol;
 	uint16_t low;
 	uint16_t high;
@@ -2891,6 +2892,23 @@ static int write_selinux_port_rules_to_conf(FILE *out, struct policydb *pdb)
 
 		low = portcon->u.port.low_port;
 		high = portcon->u.port.high_port;
+
+		/*
+		 * An entry covered by an earlier one can never match and
+		 * would be rejected by checkpolicy.
+		 */
+		for (prev = pdb->ocontexts[2]; prev != portcon;
+		     prev = prev->next) {
+			if (prev->u.port.protocol == portcon->u.port.protocol &&
+			    prev->u.port.low_port <= low &&
+			    prev->u.port.high_port >= high) {
+				break;
+			}
+		}
+		if (prev != portcon) {
+			continue;
+		}
+
 		if (low == high) {
 			rc = snprintf(low_high_str, 44, "%u", low);
 		} else {
@@ -3044,6 +3062,7 @@ exit:
 static int write_selinux_ibpkey_rules_to_conf(FILE *out, struct policydb *pdb)
 {
 	struct ocontext *ibpkeycon;
+	struct ocontext *prev;
 	char subnet_prefix_str[INET6_ADDRSTRLEN];
 	struct in6_addr subnet_prefix = IN6ADDR_ANY_INIT;
 	uint16_t low;
@@ -3067,6 +3086,24 @@ static int write_selinux_ibpkey_rules_to_conf(FILE *out, struct policydb *pdb)
 
 		low = ibpkeycon->u.ibpkey.low_pkey;
 		high = ibpkeycon->u.ibpkey.high_pkey;
+
+		/*
+		 * An entry covered by an earlier one can never match and
+		 * would be rejected by checkpolicy.
+		 */
+		for (prev = pdb->ocontexts[OCON_IBPKEY]; prev != ibpkeycon;
+		     prev = prev->next) {
+			if (prev->u.ibpkey.subnet_prefix ==
+				    ibpkeycon->u.ibpkey.subnet_prefix &&
+			    prev->u.ibpkey.low_pkey <= low &&
+			    prev->u.ibpkey.high_pkey >= high) {
+				break;
+			}
+		}
+		if (prev != ibpkeycon) {
+			continue;
+		}
+
 		if (low == high) {
 			rc = snprintf(low_high_str, 44, "%u", low);
 		} else {
@@ -3499,7 +3536,12 @@ int sepol_kernel_policydb_to_conf(FILE *out, struct policydb *pdb)
 	strs_write_each(non_mls_constraints, out);
 	strs_write_each(non_mls_validatetrans, out);
 
-	rc = sort_ocontexts(pdb);
+	/*
+	 * The first matching portcon or ibpkeycon statement is used and
+	 * checkpolicy keeps them in the order they are written, so unlike the
+	 * other ocontexts these must not be sorted.
+	 */
+	rc = sort_ocontexts(pdb, 1);
 	if (rc != 0) {
 		goto exit;
 	}
diff --git a/libsepol/src/policydb.c b/libsepol/src/policydb.c
index 5d6f3283f950..46328ae06dff 100644
--- a/libsepol/src/policydb.c
+++ b/libsepol/src/policydb.c
@@ -4221,5 +4221,5 @@ int policydb_set_target_platform(policydb_t *p, int platform)
 
 int policydb_sort_ocontexts(policydb_t *p)
 {
-	return sort_ocontexts(p);
+	return sort_ocontexts(p, 0);
 }
diff --git a/libsepol/tests/libsepol-tests.c b/libsepol/tests/libsepol-tests.c
index 6a8c2904ac90..eaaa00ad2a53 100644
--- a/libsepol/tests/libsepol-tests.c
+++ b/libsepol/tests/libsepol-tests.c
@@ -29,6 +29,7 @@
 #include "test-neverallow.h"
 #include "test-kernel-to-cil.h"
 #include "test-module-to-cil.h"
+#include "test-kernel-to-conf.h"
 #include "test-ocontext.h"
 #include "test-cil-blockabstract.h"
 #include "test-cil.h"
@@ -86,6 +87,7 @@ static bool do_tests(int interactive, int verbose)
 	DECLARE_SUITE(neverallow);
 	DECLARE_SUITE(kernel_to_cil);
 	DECLARE_SUITE(module_to_cil);
+	DECLARE_SUITE(kernel_to_conf);
 	DECLARE_SUITE(ocontext);
 	DECLARE_SUITE(cil_blockabstract);
 	DECLARE_SUITE(cil);
diff --git a/libsepol/tests/policies/test-kernel-to-conf/ocontext-order.conf b/libsepol/tests/policies/test-kernel-to-conf/ocontext-order.conf
new file mode 100644
index 000000000000..18a4eeaaa3fe
--- /dev/null
+++ b/libsepol/tests/policies/test-kernel-to-conf/ocontext-order.conf
@@ -0,0 +1,32 @@
+class process
+
+sid kernel
+
+class process { transition }
+
+ifdef(`enable_mls',`
+sensitivity s0;
+dominance { s0 }
+category c0;
+level s0:c0;
+
+mlsconstrain process { transition } ( h1 dom h2 );
+')
+
+type sys_isid;
+type wide_t;
+type narrow_t;
+type local_t;
+allow sys_isid self : process transition;
+role sys_role;
+role sys_role types { sys_isid wide_t narrow_t local_t };
+gen_user(sys_user,, sys_role, s0, s0 - s0:c0)
+sid kernel gen_context(sys_user:sys_role:sys_isid, s0)
+
+# The first matching entry is used: the overlapping ports 8990-8999 and the
+# overlapping pkeys 0x8ff0-0x8fff belong to wide_t.
+portcon tcp 8000-8999 gen_context(sys_user:sys_role:wide_t, s0)
+portcon tcp 8990-9010 gen_context(sys_user:sys_role:narrow_t, s0)
+
+ibpkeycon fe80:: 0x8000-0x8fff gen_context(sys_user:sys_role:wide_t, s0)
+ibpkeycon fe80:: 0x8ff0-0x9010 gen_context(sys_user:sys_role:narrow_t, s0)
diff --git a/libsepol/tests/test-kernel-to-conf.c b/libsepol/tests/test-kernel-to-conf.c
new file mode 100644
index 000000000000..6081f5296faf
--- /dev/null
+++ b/libsepol/tests/test-kernel-to-conf.c
@@ -0,0 +1,214 @@
+#include "test-kernel-to-conf.h"
+
+#include "helpers.h"
+#include "parse_util.h"
+
+#include <sepol/context_record.h>
+#include <sepol/ibpkey_record.h>
+#include <sepol/ibpkeys.h>
+#include <sepol/kernel_to_conf.h>
+#include <sepol/policydb/expand.h>
+#include <sepol/policydb/link.h>
+#include <sepol/port_record.h>
+#include <sepol/ports.h>
+
+#include <netinet/in.h>
+#include <stdio.h>
+#include <stdlib.h>
+#include <string.h>
+#include <unistd.h>
+
+#define TEST_NAME "test-kernel-to-conf"
+
+extern int mls;
+
+int kernel_to_conf_test_init(void)
+{
+	return 0;
+}
+
+int kernel_to_conf_test_cleanup(void)
+{
+	return 0;
+}
+
+/* Turn a parsed base policy into a kernel policy and release the former. */
+static void expand_policy(policydb_t *base, policydb_t *kern)
+{
+	if (link_modules(NULL, base, NULL, 0, 0))
+		CU_FAIL_FATAL("Failed to link base module");
+
+	if (policydb_init(kern))
+		CU_FAIL_FATAL("Failed to initialize policy");
+
+	if (expand_module(NULL, base, kern, 0, 0))
+		CU_FAIL_FATAL("Failed to expand policy");
+
+	policydb_destroy(base);
+}
+
+/* Write a kernel policy as policy.conf and compile that one again. */
+static void roundtrip_policy(policydb_t *kern, policydb_t *again)
+{
+	char path[] = "/tmp/libsepol-tests-XXXXXX";
+	policydb_t base;
+	FILE *out;
+	int fd, rc;
+
+	fd = mkstemp(path);
+	CU_ASSERT_FATAL(fd >= 0);
+	out = fdopen(fd, "w");
+	CU_ASSERT_PTR_NOT_NULL_FATAL(out);
+	CU_ASSERT(sepol_kernel_policydb_to_conf(out, kern) == 0);
+	CU_ASSERT_FATAL(fclose(out) == 0);
+
+	if (policydb_init(&base))
+		CU_FAIL_FATAL("Failed to initialize policy");
+	base.policy_type = POLICY_BASE;
+	base.mls = mls;
+	rc = read_source_policy(&base, path, TEST_NAME);
+	unlink(path);
+	if (rc)
+		CU_FAIL_FATAL("Failed to read the written policy.conf");
+
+	expand_policy(&base, again);
+}
+
+/* The type of the first port context matching, as the kernel looks it up. */
+static const char *tcp_port_type(const policydb_t *p, uint16_t port)
+{
+	const ocontext_t *c;
+
+	for (c = p->ocontexts[OCON_PORT]; c; c = c->next) {
+		if (c->u.port.protocol == IPPROTO_TCP &&
+		    c->u.port.low_port <= port && c->u.port.high_port >= port)
+			return p->p_type_val_to_name[c->context[0].type - 1];
+	}
+
+	return "";
+}
+
+/* Likewise for pkeys; the test policy uses a single subnet prefix. */
+static const char *ibpkey_type(const policydb_t *p, uint16_t pkey)
+{
+	const ocontext_t *c;
+
+	for (c = p->ocontexts[OCON_IBPKEY]; c; c = c->next) {
+		if (c->u.ibpkey.low_pkey <= pkey &&
+		    c->u.ibpkey.high_pkey >= pkey)
+			return p->p_type_val_to_name[c->context[0].type - 1];
+	}
+
+	return "";
+}
+
+/*
+ * checkpolicy keeps portcon and ibpkeycon statements in the order they are
+ * written and the first matching entry is used, so the policy.conf writer
+ * must not reorder overlapping ranges, neither in its output nor in the
+ * policy it is given.
+ */
+static void test_kernel_to_conf_ocontext_order(void)
+{
+	policydb_t base, kern, again;
+
+	if (test_load_policy(&base, POLICY_BASE, mls, TEST_NAME,
+			     "ocontext-order.conf"))
+		CU_FAIL_FATAL("Failed to load policy");
+	expand_policy(&base, &kern);
+
+	CU_ASSERT_STRING_EQUAL(tcp_port_type(&kern, 8995), "wide_t");
+	CU_ASSERT_STRING_EQUAL(ibpkey_type(&kern, 0x8ff8), "wide_t");
+
+	roundtrip_policy(&kern, &again);
+
+	CU_ASSERT_STRING_EQUAL(tcp_port_type(&kern, 8995), "wide_t");
+	CU_ASSERT_STRING_EQUAL(ibpkey_type(&kern, 0x8ff8), "wide_t");
+
+	CU_ASSERT_STRING_EQUAL(tcp_port_type(&again, 8000), "wide_t");
+	CU_ASSERT_STRING_EQUAL(tcp_port_type(&again, 8995), "wide_t");
+	CU_ASSERT_STRING_EQUAL(tcp_port_type(&again, 9005), "narrow_t");
+	CU_ASSERT_STRING_EQUAL(ibpkey_type(&again, 0x8000), "wide_t");
+	CU_ASSERT_STRING_EQUAL(ibpkey_type(&again, 0x8ff8), "wide_t");
+	CU_ASSERT_STRING_EQUAL(ibpkey_type(&again, 0x9005), "narrow_t");
+
+	policydb_destroy(&kern);
+	policydb_destroy(&again);
+}
+
+/*
+ * sepol_port_modify() and sepol_ibpkey_modify() put the local entries of
+ * libsemanage in front of the ones of the policy, which they may cover
+ * completely. checkpolicy rejects entries hidden that way, so they must be
+ * left out instead of being moved in front of the local entry.
+ */
+static void test_kernel_to_conf_hidden_ocontext(void)
+{
+	const char *context = mls ? "sys_user:sys_role:local_t:s0" :
+				    "sys_user:sys_role:local_t";
+	policydb_t base, again;
+	sepol_policydb_t kern;
+	sepol_context_t *con;
+	sepol_port_key_t *port_key;
+	sepol_port_t *port;
+	sepol_ibpkey_key_t *ibpkey_key;
+	sepol_ibpkey_t *ibpkey;
+
+	if (test_load_policy(&base, POLICY_BASE, mls, TEST_NAME,
+			     "ocontext-order.conf"))
+		CU_FAIL_FATAL("Failed to load policy");
+	expand_policy(&base, &kern.p);
+
+	CU_ASSERT_FATAL(sepol_context_from_string(NULL, context, &con) == 0);
+
+	CU_ASSERT_FATAL(sepol_port_key_create(NULL, 8990, 9010, SEPOL_PROTO_TCP,
+					      &port_key) == 0);
+	CU_ASSERT_FATAL(sepol_port_create(NULL, &port) == 0);
+	sepol_port_set_proto(port, SEPOL_PROTO_TCP);
+	sepol_port_set_range(port, 8990, 9010);
+	CU_ASSERT_FATAL(sepol_port_set_con(NULL, port, con) == 0);
+	CU_ASSERT_FATAL(sepol_port_modify(NULL, &kern, port_key, port) == 0);
+	sepol_port_free(port);
+	sepol_port_key_free(port_key);
+
+	CU_ASSERT_FATAL(sepol_ibpkey_key_create(NULL, "fe80::", 0x8000, 0x9010,
+						&ibpkey_key) == 0);
+	CU_ASSERT_FATAL(sepol_ibpkey_create(NULL, &ibpkey) == 0);
+	CU_ASSERT_FATAL(
+		sepol_ibpkey_set_subnet_prefix(NULL, ibpkey, "fe80::") == 0);
+	sepol_ibpkey_set_range(ibpkey, 0x8000, 0x9010);
+	CU_ASSERT_FATAL(sepol_ibpkey_set_con(NULL, ibpkey, con) == 0);
+	CU_ASSERT_FATAL(sepol_ibpkey_modify(NULL, &kern, ibpkey_key, ibpkey) ==
+			0);
+	sepol_ibpkey_free(ibpkey);
+	sepol_ibpkey_key_free(ibpkey_key);
+
+	sepol_context_free(con);
+
+	roundtrip_policy(&kern.p, &again);
+
+	CU_ASSERT_STRING_EQUAL(tcp_port_type(&again, 8000), "wide_t");
+	CU_ASSERT_STRING_EQUAL(tcp_port_type(&again, 8995), "local_t");
+	CU_ASSERT_STRING_EQUAL(tcp_port_type(&again, 9005), "local_t");
+	CU_ASSERT_STRING_EQUAL(ibpkey_type(&again, 0x8000), "local_t");
+	CU_ASSERT_STRING_EQUAL(ibpkey_type(&again, 0x8ff8), "local_t");
+	CU_ASSERT_STRING_EQUAL(ibpkey_type(&again, 0x9005), "local_t");
+
+	policydb_destroy(&kern.p);
+	policydb_destroy(&again);
+}
+
+int kernel_to_conf_add_tests(CU_pSuite suite)
+{
+	if (NULL == CU_add_test(suite, "kernel_to_conf_ocontext_order",
+				test_kernel_to_conf_ocontext_order)) {
+		CU_cleanup_registry();
+		return CU_get_error();
+	}
+	if (NULL == CU_add_test(suite, "kernel_to_conf_hidden_ocontext",
+				test_kernel_to_conf_hidden_ocontext)) {
+		CU_cleanup_registry();
+		return CU_get_error();
+	}
+	return 0;
+}
diff --git a/libsepol/tests/test-kernel-to-conf.h b/libsepol/tests/test-kernel-to-conf.h
new file mode 100644
index 000000000000..4aba6dddbd6c
--- /dev/null
+++ b/libsepol/tests/test-kernel-to-conf.h
@@ -0,0 +1,10 @@
+#ifndef TEST_KERNEL_TO_CONF_H__
+#define TEST_KERNEL_TO_CONF_H__
+
+#include <CUnit/Basic.h>
+
+int kernel_to_conf_test_init(void);
+int kernel_to_conf_test_cleanup(void);
+int kernel_to_conf_add_tests(CU_pSuite suite);
+
+#endif
-- 
2.56.1

