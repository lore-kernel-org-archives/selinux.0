Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.219.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797437749;
	b=LcUsjFJ+urjAbzzElbVGREbQi7b5jCikUAv2wWFKDyINUxIlSFOqz0LVPLTVZRFM4kFp
	 B7lNr4S5moRhzewsgodG1dAK+Hq/mPmINZ4iUmOVGTryqoCUhdVF8pcR6aJgPCkPSJY6W
	 ODBpHYC8c33STannHJyzIQPDFceQitmTvFJ1oV4BYFkeg5AJkMgEncAfbJVnzEqVWXleJ
	 FMMUAyK9nBFj1JcMUWIo9HMhZQd1i/QNAxuu+c7f6Gaq8tSCVuWux2lAjguPPnQdjU+cY
	 5K/mBWPeRW0OJg5QMm19U6KBEO9146zvnNvNIOTsyrQggmGWmvxkzGL3x9VmQ93Lgfg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797437749;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=azS8yB/uoir5tXtOiy7B3x5y+bmGUCOez/ZNh90j/0c=;
	b=yk4nrb8LvU3lXLr0OI9ClVG267pi+lYIVfopoOYFjfk+Lg3+nuQezBcKwEX93fAb32PE
	 ld51YqvAsLL42cDSrLm8bZEhhrk7Fz+KwChoMejQqtyfLykpQbCFTMf0HjKmi0R7jY+l3
	 E2CofkJxv3j+PkPcCOqkAsb15uD0hzXsBUtg3paaT8EtB5Apu4LdeTv8zOZGGNhy1msPW
	 1if1GQfne3519hHKDk/Ofa5yfS25+fpTUe3wqBXugX09mOhfla+Iu6OlidObbAnDqLCot
	 8NLRMseJz4pPyV/P4+ni2Egj0hk8Lx0jbbUl9eyl7GAT6blwv8r1ztNZGHYKVRJAD8A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=d6Mdud7z;
	arc=none smtp.remote-ip=209.85.219.49
Received: from mail-qv1-f49.google.com (mail-qv1-f49.google.com [209.85.219.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B701C606A333
	for <selinux@vger.kernel.org>; Wed, 16 Dec 2026 16:15:48 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B701C606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=d6Mdud7z
Received: by mail-qv1-f49.google.com with SMTP id 6a1803df08f44-9215934a14cso19653726d6.0
        for <selinux@vger.kernel.org>; Wed, 16 Dec 2026 08:15:48 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797437748; x=1798042548; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=azS8yB/uoir5tXtOiy7B3x5y+bmGUCOez/ZNh90j/0c=;
        b=d6Mdud7zqKnPGGpqY0OrhaRM7alzbl0T+Yz0wEXfoy2Sumim8LzsIXt4Uxdl5BsXdR
         o8Qfp9TUyL1n0fvLOcJoOph8Ye88hoe1b80EnbJJuW+4F6lclPW2XDs+PBFdjFN4HtCq
         2PIpsifM2lKHWG79iXWPQJPAFRhDQ5UANQUBZr9QcqW8dA1LyL0sqUMER7cFQwaUPdSH
         oRWqQatnSbYbOOPS5VO/7p9U0N1enolLkGwJ59vxmkjmZtrECNHileKqEaFOMHfQppPC
         vKrCErs/yoTNKua2MXIfIDIQHYGmiRJ2mf52zYBMtWnqtBAct6vbUA4JfBmsThBWxHUc
         BaEw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797437748; x=1798042548;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=azS8yB/uoir5tXtOiy7B3x5y+bmGUCOez/ZNh90j/0c=;
        b=pWjUEQvIeIqZLeWjk+K4usF8UBvWH5piuw5mEafLNgYuajn3ZLDe9eK5ku8ZPFrR+w
         +jmL0KlijVqM6tLzOzg+ctRgptu35L79ALI/QruXuhsBfvhMJvD1pTO4//Me058kxrkQ
         HWjA4slYkdjNf8pkYx3sCjrBhYyN7JMpv5JaecqG4pwJsUtDWI8YN7W7uUO7E84tdrg5
         mQIALbZK+kP7LoCWtRMhFmm3niHCKaBtFVLnWNr/6v8lI9ds+grkm6cygHmDFPodV15b
         2P7pbDNJBbuCSZUP/Dc1LHwKi0sI2MgtdcYO5GoC+t0k9xhJQNiZ8YwgWBLheORrA504
         ygtQ==
X-Gm-Message-State: AB4q+uFqZiKnI9ApIkyQdZHeg1cw4wUCncat/np5W9sM+EJmjB4/45oS
	4OpfqR2NpJtgUZ/cjo7xxxbyFSDGrFGfi94C78oflU8oKOy6aVjzPXUQUj21/MCF
X-Gm-Gg: AZFdTZfu8fqjvKUsRvua2sHgZKksN200XeAR5uqo8I4FdUd2m6cZ5yF/PI/Lp/AdU8D
	7WIQ6ZSEzLe1txNhPMydgxi0wE7G9SjnHhy8UcMjXLzma0huTIJLqgsMyrY3mQeLjaEedvFoate
	N8Ks2wKGiEghMHmxzTj1qCK8lJKq20kYbrQDHMvfYxX0cBdDEWkxbU/9AuKILwLQHBoesh/am/v
	1EH3U+AdDxA/n9a5N2791Vd8be8fnr8HEdizUYQ2Tq8up4SaHiixXFR+nnmHLBbp4IwOgQSgnIQ
	StS31K8CggesVtmrjpT+KHrfNwjA6+qNAbpyqAXpayeAovc49vg6txfb0/GX7NZPQud6P+D+u7l
	zEnRRaULT18z3dg5IKcoUSkX1U5mgkgxqAJwcQ/E1sGY7P5KsP/5J/fRKEKY2o2u8lNH78/WqiG
	aoxHG21vaDcmsFKTaGpWreHd1VA5cMHrMwUlZdVURDDMcSU/1FYZ4p5gD0OTsikAcT3WfAKQy/m
	SxAEDS69SLjFEJ1nTEIG4elJhZF9ave5aIFb4pCpeT2F90nZl9siH8GwGep/eZaNot5MZkaByyK
	uHHw241l6xFc0dH1K8hdZxmv0FAsCLIeDVa8Po3XZo5c+Cod8Zv71atieBzl7MdwweHVMkOtOEJ
	tAAgdLXFnGNF1WpGr9XldhXtbIhuC3AJxbndn7kn8qDVvRS/9mCQZ6FmGfGIiSlngf2o3/QHfjU
	IoDOijBg2tcE+O3Tjxs2d7Vo2prFqovDd8R/T8qY+0k+2+r4dg+Sf944jNGTyoa5Nk50892kFOR
	FR7yM/dM8lsctPlAao=
X-Received: by 2002:a05:6214:ac8:b0:923:eb8e:ac27 with SMTP id 6a1803df08f44-92436802e19mr54320816d6.39.1797437747464;
        Wed, 16 Dec 2026 08:15:47 -0800 (PST)
Received: from fedora (ec2-52-70-167-183.compute-1.amazonaws.com. [52.70.167.183])
        by smtp.gmail.com with ESMTPSA id 6a1803df08f44-924358474acsm21417566d6.35.2026.12.16.08.15.46
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 08:15:47 -0800 (PST)
From: Stephen Smalley <stephen.smalley.work@gmail.com>
To: selinux@vger.kernel.org
Cc: plautrba@redhat.com,
	omosnacek@gmail.com,
	jason@perfinion.com,
	jwcart2@gmail.com,
	cathy.hu@suse.com,
	Stephen Smalley <stephen.smalley.work@gmail.com>
Subject: [PATCH v4 32/34] libsepol: do not sort portcon and ibpkeycon when writing policy.conf
Date: Wed, 16 Dec 2026 11:15:07 -0500
Message-ID: <20261216161510.920406-32-stephen.smalley.work@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261216161510.920406-1-stephen.smalley.work@gmail.com>
References: <20261216161510.920406-1-stephen.smalley.work@gmail.com>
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

This does not help "checkpolicy -b -C": CIL has no way to express the
order of these statements, and secilc sorts them by the size of the
range. Compiling its output for the policy above still makes the ports
8990-8999 narrow_port_t, without a diagnostic.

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

