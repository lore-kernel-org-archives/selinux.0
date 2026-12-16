Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.160.176
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797437744;
	b=Z4fItr2SEBHbJ+GdcQKyJBAPC7gt9Py3TuGR3iqWLL2djQ2dn5XloNTM1j541x2axeIZ
	 5shgARXbCQAUQqVY7CxysKMhSnAeJKnHS/TsGeT7KogNqT2OBpp//8xZL6KlsyRtZX4Yq
	 WOXZd80aul2CAhAo4QNa1qDrPHlizHJLzTTjvCWVY1YVMOlOuVfydVheun0UAk1zgOU9X
	 7VsszOigf0uDEZsXGhGwPP1yvaADOd9zGEjshx1+pMWhD+WjzuOK3Hkp/3YgVd7YJV2B+
	 L0g6k0U3KSqHzohmMCB4VORZvRR9XD/VELgk/pnu+Uc4tWV1vNzco/vE87331Yh5yLg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797437744;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=LCNN3xgpeRCectpsWGiy84dTfo7qcqmrzhju6gWwaUU=;
	b=Tvm5+cYlPrHv+cLEv4+r9WMh4FJ67XM4H2trYYF4qq9MHBAOjR5ENhtG6K1Sg7cdyEct
	 PtrFV7X/qN8O/IrLh6IKEgg9vYZk2RBHcZQ4I+B/1P8Koc+qJpSiIYOIo+oshD6/0yyxD
	 KVdoRiJZbIlD5o5WD2wzJYAo2WB428PLFeJdKqm1CkaxmNfOdBcWBsDcmb5bVA73zewk0
	 rOitvqXozb42fRcPjcegrdkDmL8le4CBxVtLJcOpp1yZ7D2kTCF2zELDdJjeQKuw5G/Uf
	 hhgpWE8tT3lrxiriwKKbRfpfFvyHGr4OTYLTbTuVdwsEB2kRnp9x78zQcR1BSH9hdqQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=qbJlbgkb;
	arc=none smtp.remote-ip=209.85.160.176
Received: from mail-qt1-f176.google.com (mail-qt1-f176.google.com [209.85.160.176])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1A614606A320
	for <selinux@vger.kernel.org>; Wed, 16 Dec 2026 16:15:43 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1A614606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=qbJlbgkb
Received: by mail-qt1-f176.google.com with SMTP id d75a77b69052e-5365d725440so15716801cf.0
        for <selinux@vger.kernel.org>; Wed, 16 Dec 2026 08:15:43 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797437743; x=1798042543; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=LCNN3xgpeRCectpsWGiy84dTfo7qcqmrzhju6gWwaUU=;
        b=qbJlbgkbDs1Jba7zjjKBiIY94/xn16Y/3cd4v7Rd+hOg6uM360FRwUjvNFbUrWYvs/
         8PxOMi3mIVBhT9lbnAsfn+FQCbR5EFYZCIjW9MpHs6k0uwzj4h4yKlTyiskOdUbqcEq3
         n+cpM4vxR+FKnpNqap2uOIBOWx4S/I5Ty4n+607B8Di6DVwnyKjzITDM0TQg0t+An5DV
         oS5LyksOF0VtMryb6jcXpKUm52ROVBRXgVCOsXHFG6GZTZmepdkLe7eAuU+9FCy1HnS7
         tLSYumT+81xany6Yl7ni5twnaSGSFBg/SKMQnpDU2DgaaVAFFUG3+qZmCIRIP4gfbLWF
         FnKA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797437743; x=1798042543;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=LCNN3xgpeRCectpsWGiy84dTfo7qcqmrzhju6gWwaUU=;
        b=zZKxZbwMgFR76ErS4zk180XNiE15SYWx2ETZID8CrWgrYzFytfeC9edxgGxNwwaTw8
         JnS6rtx2QQNvN0a1ZJnHBNrSO898yjdz3owVzhiqP/neOiY9NeqgwF41HwANhVGOWOns
         Dz5esB06O9/6pC/HI/OWzmwWhyYlmK7TGNbhav7Z60r2fTLamIfUBnoBUOJX4J0gYZd4
         b2dpNGq31LZUxVojbEVPLjSIC8reypmhAT6Qvd6aQ4sm6GT5+gdZtMgD1X6N9TlDQFQ3
         cM5ySdrYvN9LvLrGSC4I3QvJsRLazy06b3z0hZ/bfS9Nk4gXKAQQBVFNoFynZ5sDrqco
         P6/Q==
X-Gm-Message-State: AB4q+uEwcYWKf77cLfZ+m58hMwLBva3CS7j1+W8HJ6DEZMa/tSbX7eeR
	NeKEhI1/R4pmSDCvkRke56XgXnYTmDXOuGu8kvQ1H/Y70dYiCSKV5NpYYXd1d5Eu
X-Gm-Gg: AZFdTZexnDKOGKTVfH0GxGnjZXwANO4lOG9qQcTk4vOyyUEz9mDQbHbsJ45fRPusrTA
	wLJrAN1NMV5LCvSAuMe2yV5UwuBwJAsirGSRmMlbajsjAeqVinB/RUNzc2mksgMhAPJxs/dTTKv
	37/K919PkMOmKFthUSGVJ+WSpfdxKfhDz3WB2ZBApbaib+bNM0Hl+zJCcFV8OUj1KuvwAWgB7UE
	yt78obCsFCbTTnGjyykh4MBvZPxGRVViFWKxoxPDxFmv6BJwqedGptj/8qCdK4IDJ211uTgt2GG
	HkoMaOvzxpFlyp8B/TGtbKwSuIK2FY5Hbt7yr1BR1YhFrd8fH1CzgcgU2W5xKWwX5Vcp7Xcbbpi
	kexa6CsVbU4iBTo/ENmz2jiERH/xr497X5mgsODVWAGACtrcksHK2gRagphrgNHpr5Uez/MZ6Dp
	995uMwZFrN9TlOllXGCX+qjQi73GBOJ1Gc5FX2hTRdOnmO5XxhyPQKY/4ggIlHRyIngJtqEZvVm
	KhdVVRNTHtfh/4/x/ne7W2lWrTaZGGIgy9ZhJGQg9huNfPEVEanEiv7JKR5/haXo3z6T21ul2ms
	n3jdFRexS/wTU3wc4r3L9qR1bgn5DkYei6XiMrEJ1tRV+kykHNEZ8qXMMl9Kq5L8Ld6HMtFC20d
	maH0Ean/eiTYHZssIBQ6uuHOsVr+GAGtpVOsXfKLf2EgWT8zQ1lx9DCrsKPCzykptDMYpAc6nTl
	q63E3GhPfIP5x7KaPuKCoB8IZgWpP9L8Bc2hsOOEPg1SMCsbdMxnmobZSaBYBlVZohWOdJ
X-Received: by 2002:a05:622a:5c0f:b0:54b:5cc6:6036 with SMTP id d75a77b69052e-5603fe2333bmr43641921cf.58.1797437742780;
        Wed, 16 Dec 2026 08:15:42 -0800 (PST)
Received: from fedora (ec2-52-70-167-183.compute-1.amazonaws.com. [52.70.167.183])
        by smtp.gmail.com with ESMTPSA id 6a1803df08f44-924358474acsm21417566d6.35.2026.12.16.08.15.42
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 08:15:42 -0800 (PST)
From: Stephen Smalley <stephen.smalley.work@gmail.com>
To: selinux@vger.kernel.org
Cc: plautrba@redhat.com,
	omosnacek@gmail.com,
	jason@perfinion.com,
	jwcart2@gmail.com,
	cathy.hu@suse.com,
	Stephen Smalley <stephen.smalley.work@gmail.com>
Subject: [PATCH v4 24/34] libsepol: check the other targets of a neverallow rule that uses self
Date: Wed, 16 Dec 2026 11:14:59 -0500
Message-ID: <20261216161510.920406-24-stephen.smalley.work@gmail.com>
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

For "neverallow S { T self } ...", check_assertion_avtab_match() treats
both T and self as targets, but report_assertion_avtab_matches() and
check_assertion_extended_permissions(), which enumerate the matching
pairs of source and target types, skip every pair of different types
once the rule uses self. A rule that violates the neverallow through T
is therefore not reported, and check_assertions() succeeds. This is the
case that commit 9e81e611c771 ("libsepol: Fix neverallow checking to
also check the other types when self is included in a target type
set.") fixed in 2016, broken again by commit fb3a383f4269 when it made
self cover identical types only for "neverallow ATTR self".

Skip a pair of different types only if its target is not one of the
rule's other targets, so that self still only covers identical types.
The same test is used for neverallowxperm rules. CIL builds rules with
self and other targets as separate rules, so it is not affected.

Policies that were wrongly accepted are now rejected.

Add test cases with types, attributes and extended permissions, and
cases that must not be reported, to the neverallow suite.

Reference: ANT-2026-EI6A8D4H
Fixes: fb3a383f4269 ("libsepol: The src and tgt must be the same if neverallow uses self")
Signed-off-by: Stephen Smalley <stephen.smalley.work@gmail.com>
---
 libsepol/src/assertion.c                      |  12 +-
 .../test-neverallow/policy_self_tgts.conf     | 145 ++++++++++++++++++
 libsepol/tests/test-neverallow.c              |  58 +++++++
 3 files changed, 213 insertions(+), 2 deletions(-)
 create mode 100644 libsepol/tests/policies/test-neverallow/policy_self_tgts.conf

diff --git a/libsepol/src/assertion.c b/libsepol/src/assertion.c
index 94172e5a1e72..e5c0ba21ddc6 100644
--- a/libsepol/src/assertion.c
+++ b/libsepol/src/assertion.c
@@ -476,7 +476,11 @@ static int report_assertion_avtab_matches(avtab_key_t *k, avtab_datum_t *d,
 
 		ebitmap_for_each_positive_bit(&src_matches, snode, i) {
 			ebitmap_for_each_positive_bit(&tgt_matches, tnode, j) {
-				if (is_narule_self && i != j)
+				/* self only covers identical types, any other
+				 * pair must be matched by the rule's tgts
+				 */
+				if (is_narule_self && i != j &&
+				    !ebitmap_get_bit(&narule->ttypes.types, j))
 					continue;
 				if (is_narule_notself && i == j)
 					continue;
@@ -751,7 +755,11 @@ static int check_assertion_extended_permissions(const avrule_t *narule,
 
 	ebitmap_for_each_positive_bit(&src_matches, snode, i) {
 		ebitmap_for_each_positive_bit(&tgt_matches, tnode, j) {
-			if (is_narule_self && i != j)
+			/* self only covers identical types, any other
+			 * pair must be matched by the rule's tgts
+			 */
+			if (is_narule_self && i != j &&
+			    !ebitmap_get_bit(&narule->ttypes.types, j))
 				continue;
 			if (is_narule_notself && i == j)
 				continue;
diff --git a/libsepol/tests/policies/test-neverallow/policy_self_tgts.conf b/libsepol/tests/policies/test-neverallow/policy_self_tgts.conf
new file mode 100644
index 000000000000..671814eff324
--- /dev/null
+++ b/libsepol/tests/policies/test-neverallow/policy_self_tgts.conf
@@ -0,0 +1,145 @@
+class process
+class blk_file
+class chr_file
+class dir
+class fifo_file
+class file
+class lnk_file
+class sock_file
+
+sid kernel
+sid security
+sid unlabeled
+sid file
+sid port
+sid netif
+sid netmsg
+sid node
+sid devnull
+
+class process { dyntransition transition }
+class file { getattr ioctl open read write }
+
+ifdef(`enable_mls',`
+sensitivity s0;
+dominance { s0 }
+category c0; category c1; category c2; category c3;
+category c4; category c5; category c6; category c7;
+category c8; category c9; category c10; category c11;
+category c12; category c13; category c14; category c15;
+category c16; category c17; category c18; category c19;
+category c20; category c21; category c22; category c23;
+
+level s0:c0.c23;
+
+mlsconstrain file { write } ( h1 dom h2 );
+')
+
+
+########################################
+#
+# Test start
+#
+########################################
+
+
+## Test 1 (self and type)
+
+type test1_1_t;
+type test1_2_t;
+allow      test1_1_t test1_2_t          : file read;
+neverallow test1_1_t { self test1_2_t } : file read;
+
+
+## Test 2 (self and type, only self granted)
+
+type test2_1_t;
+type test2_2_t;
+allow      test2_1_t self               : file read;
+neverallow test2_1_t { self test2_2_t } : file read;
+
+
+## Test 3 (self and type, neither granted)
+
+type test3_1_t;
+type test3_2_t;
+type test3_3_t;
+allow      test3_1_t test3_3_t          : file read;
+allow      test3_2_t test3_1_t          : file read;
+neverallow test3_1_t { self test3_2_t } : file read;  # nofail
+
+
+## Test 4 (self and type, source attribute)
+
+attribute test4_a;
+type test4_1_t, test4_a;
+type test4_2_t, test4_a;
+type test4_3_t;
+allow      test4_a { test4_a test4_3_t } : file read;
+neverallow test4_a { self test4_3_t }    : file read;
+
+
+## Test 5 (self and attribute)
+
+attribute test5_a;
+type test5_1_t;
+type test5_2_t, test5_a;
+type test5_3_t, test5_a;
+type test5_4_t;
+allow      test5_1_t { test5_1_t test5_2_t test5_3_t test5_4_t } : file read;
+neverallow test5_1_t { self test5_a }                            : file read;
+
+
+## Test 6 (extended permissions - self and type)
+
+type test6_1_t;
+type test6_2_t;
+allow           test6_1_t test6_2_t          : file ioctl;
+allowxperm      test6_1_t test6_2_t          : file ioctl 0x1111;
+neverallowxperm test6_1_t { self test6_2_t } : file ioctl 0x1111;
+
+
+## Test 7 (extended permissions - self and type, other xperm granted)
+
+type test7_1_t;
+type test7_2_t;
+type test7_3_t;
+allow           test7_1_t { test7_2_t test7_3_t } : file ioctl;
+allowxperm      test7_1_t test7_2_t               : file ioctl 0x2222;
+allowxperm      test7_1_t test7_3_t               : file ioctl 0x1111;
+neverallowxperm test7_1_t { self test7_2_t }      : file ioctl 0x1111;  # nofail
+
+
+## Test 8 (extended permissions - self and type, source attribute)
+
+attribute test8_a;
+type test8_1_t, test8_a;
+type test8_2_t, test8_a;
+type test8_3_t;
+allow           test8_a { test8_a test8_3_t } : file ioctl;
+allowxperm      test8_a { test8_a test8_3_t } : file ioctl 0x1111;
+neverallowxperm test8_a { self test8_3_t }    : file ioctl 0x1111;
+
+
+########################################
+#
+# Test End
+#
+########################################
+
+
+type sys_isid;
+role sys_role;
+role sys_role types sys_isid;
+gen_user(sys_user,, sys_role, s0, s0 - s0:c0.c23)
+sid kernel gen_context(sys_user:sys_role:sys_isid, s0)
+sid security gen_context(sys_user:sys_role:sys_isid, s0)
+sid unlabeled gen_context(sys_user:sys_role:sys_isid, s0)
+sid file gen_context(sys_user:sys_role:sys_isid, s0)
+sid port gen_context(sys_user:sys_role:sys_isid, s0)
+sid netif gen_context(sys_user:sys_role:sys_isid, s0)
+sid netmsg gen_context(sys_user:sys_role:sys_isid, s0)
+sid node gen_context(sys_user:sys_role:sys_isid, s0)
+sid devnull gen_context(sys_user:sys_role:sys_isid, s0)
+fs_use_trans devpts gen_context(sys_user:sys_role:sys_isid, s0);
+fs_use_trans devtmpfs gen_context(sys_user:sys_role:sys_isid, s0);
diff --git a/libsepol/tests/test-neverallow.c b/libsepol/tests/test-neverallow.c
index 24a9dc238f9c..38fb4d2bcbbb 100644
--- a/libsepol/tests/test-neverallow.c
+++ b/libsepol/tests/test-neverallow.c
@@ -159,6 +159,58 @@ static void test_neverallow_basic(void)
 	policydb_destroy(&base_expanded);
 }
 
+static void test_neverallow_self_tgts(void)
+{
+	policydb_t basemod, base_expanded;
+	sepol_handle_t *handle;
+	static const char *const expected_messages[] = {
+		"14 neverallow failures occurred",
+		"neverallow on line 54 of policies/test-neverallow/policy_self_tgts.conf.std (or line 54 of policies/test-neverallow/policy_self_tgts.conf.std) violated by allow test1_1_t test1_2_t:file { read };",
+		"neverallow on line 62 of policies/test-neverallow/policy_self_tgts.conf.std (or line 62 of policies/test-neverallow/policy_self_tgts.conf.std) violated by allow test2_1_t test2_1_t:file { read };",
+		"neverallow on line 82 of policies/test-neverallow/policy_self_tgts.conf.std (or line 82 of policies/test-neverallow/policy_self_tgts.conf.std) violated by allow test4_1_t test4_1_t:file { read };",
+		"neverallow on line 82 of policies/test-neverallow/policy_self_tgts.conf.std (or line 82 of policies/test-neverallow/policy_self_tgts.conf.std) violated by allow test4_2_t test4_2_t:file { read };",
+		"neverallow on line 82 of policies/test-neverallow/policy_self_tgts.conf.std (or line 82 of policies/test-neverallow/policy_self_tgts.conf.std) violated by allow test4_1_t test4_3_t:file { read };",
+		"neverallow on line 82 of policies/test-neverallow/policy_self_tgts.conf.std (or line 82 of policies/test-neverallow/policy_self_tgts.conf.std) violated by allow test4_2_t test4_3_t:file { read };",
+		"neverallow on line 93 of policies/test-neverallow/policy_self_tgts.conf.std (or line 93 of policies/test-neverallow/policy_self_tgts.conf.std) violated by allow test5_1_t test5_2_t:file { read };",
+		"neverallow on line 93 of policies/test-neverallow/policy_self_tgts.conf.std (or line 93 of policies/test-neverallow/policy_self_tgts.conf.std) violated by allow test5_1_t test5_3_t:file { read };",
+		"neverallow on line 93 of policies/test-neverallow/policy_self_tgts.conf.std (or line 93 of policies/test-neverallow/policy_self_tgts.conf.std) violated by allow test5_1_t test5_1_t:file { read };",
+		"neverallowxperm on line 102 of policies/test-neverallow/policy_self_tgts.conf.std (or line 102 of policies/test-neverallow/policy_self_tgts.conf.std) violated by\n  allowxperm test6_1_t test6_2_t:file ioctl { 0x1111 };",
+		"neverallowxperm on line 124 of policies/test-neverallow/policy_self_tgts.conf.std (or line 124 of policies/test-neverallow/policy_self_tgts.conf.std) violated by\n  allowxperm test8_a test8_3_t:file ioctl { 0x1111 };",
+		"neverallowxperm on line 124 of policies/test-neverallow/policy_self_tgts.conf.std (or line 124 of policies/test-neverallow/policy_self_tgts.conf.std) violated by\n  allowxperm test8_a test8_3_t:file ioctl { 0x1111 };",
+		"neverallowxperm on line 124 of policies/test-neverallow/policy_self_tgts.conf.std (or line 124 of policies/test-neverallow/policy_self_tgts.conf.std) violated by\n  allowxperm test8_a test8_a:file ioctl { 0x1111 };",
+		"neverallowxperm on line 124 of policies/test-neverallow/policy_self_tgts.conf.std (or line 124 of policies/test-neverallow/policy_self_tgts.conf.std) violated by\n  allowxperm test8_a test8_a:file ioctl { 0x1111 };",
+	};
+
+	if (policydb_init(&base_expanded))
+		CU_FAIL_FATAL("Failed to initialize policy");
+
+	if (test_load_policy(&basemod, POLICY_BASE, mls, "test-neverallow",
+			     "policy_self_tgts.conf"))
+		CU_FAIL_FATAL("Failed to load policy");
+
+	if (link_modules(NULL, &basemod, NULL, 0, 0))
+		CU_FAIL_FATAL("Failed to link base module");
+
+	if (expand_module(NULL, &basemod, &base_expanded, 0, 0))
+		CU_FAIL_FATAL("Failed to expand policy");
+
+	if ((handle = sepol_handle_create()) == NULL)
+		CU_FAIL_FATAL("Failed to initialize handle");
+
+	sepol_msg_set_callback(handle, msg_handler, NULL);
+
+	if (check_assertions(handle, &base_expanded,
+			     base_expanded.global->branch_list->avrules) != -1)
+		CU_FAIL("Assertions did not trigger");
+
+	messages_check(ARRAY_SIZE(expected_messages), expected_messages);
+
+	sepol_handle_destroy(handle);
+	messages_clean();
+	policydb_destroy(&basemod);
+	policydb_destroy(&base_expanded);
+}
+
 static void test_neverallow_minus_self(void)
 {
 	policydb_t basemod, base_expanded;
@@ -371,6 +423,12 @@ int neverallow_add_tests(CU_pSuite suite)
 		return CU_get_error();
 	}
 
+	if (NULL == CU_add_test(suite, "neverallow_self_tgts",
+				test_neverallow_self_tgts)) {
+		CU_cleanup_registry();
+		return CU_get_error();
+	}
+
 	if (NULL == CU_add_test(suite, "neverallow_not_self",
 				test_neverallow_not_self)) {
 		CU_cleanup_registry();
-- 
2.56.1

