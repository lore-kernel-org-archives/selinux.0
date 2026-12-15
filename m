Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.222.169
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797365415;
	b=MP0ruWEM6Xz/09Pm9/LMpoWDqqvtBhyc8Y2I/jUeDre0v0BjhqikcjxCtQqWy7GKAnaD
	 i4Dm3EsRjHU6d8OM6glDVMOF/zcJtwekjqjP6jQVcXN2G3JQ++AE9SJUL0CR4ZgDjbeaT
	 4VrXoeMtrhgEXcifKdTV2nM/xdhjocXph7nSLCWo3Gto0iwkSQ6hd/zw/mn/DPbSzdfO2
	 CAy2WO1p5fJYfYS1eeeDpmbKgFf+I5U1ANafbEz9j74l3bCuWXM6n4+bWiMoIzFoyitww
	 bv+SI2Ovwob7Bos+9IE60HlG/9ornCXV4JvaASXs3WdW4peyKyRSmf21bdWnYt8ShMQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797365415;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=LCNN3xgpeRCectpsWGiy84dTfo7qcqmrzhju6gWwaUU=;
	b=CpQQNVFWGNFvUMPPKgqdnbgoaZUDGzPmoA4Rybl6R7TG/tWJB9VWgp/YmHWzGNM7dOG4
	 VzQpBAYWv/1kZPIL1fz+Dv/Mqc/A3auGA1nlsc8D4w6AZJMwWWDJKYl8xkUFaU4cSTbot
	 oytxcufXiIfDkmTkUxUB52giLzmzA19jsORBUBNSwvSKdeIJ7D3PZ6s/3Ruky8Lx+GJ+E
	 PMT9blFXht/wP7UTAlumAO4QKbCf1TcRSmVbNohh95B46pYO+wki+mGuPYVaZg7azi/lT
	 gUApl/vfAyLbtF8FsaLovUylujLwp6I7as010qaHdSJQYTyf2DTH2EkYqjV2QzfbF+A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=yXePddmU;
	arc=none smtp.remote-ip=209.85.222.169
Received: from mail-qk1-f169.google.com (mail-qk1-f169.google.com [209.85.222.169])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B5687606A31D
	for <selinux@vger.kernel.org>; Tue, 15 Dec 2026 20:10:14 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B5687606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=yXePddmU
Received: by mail-qk1-f169.google.com with SMTP id af79cd13be357-94c9138f7edso125535585a.1
        for <selinux@vger.kernel.org>; Tue, 15 Dec 2026 12:10:14 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797365414; x=1797970214; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=LCNN3xgpeRCectpsWGiy84dTfo7qcqmrzhju6gWwaUU=;
        b=yXePddmURo0M5QaRLyxmacJC9P04OJuxhPIgk6yRhmYkgNyYk1JXtAFEhonUXdTFAj
         3aY7d4eeTMv6CF5WmZg45Uhs5qWgspWGqZfa6svU+56xto6+O88QoBiXVBqGcPPbk0Yd
         7iLehO4Qd10gdcGqR7GTaeh7TXKTlRFGadmcXVKKU/pps04Y6TKPn5Hr9TUsIxxXCYC+
         75lbJITp68SmZx2ETHN5Jqcgt+BXJk2Z+OZMXq0CFBfW/QzAkuUlHUQ0eBbjZf6CN+wS
         oBcxJn9ALXSane5nosFNeHcZJ2EHsfmapiPL98BpHAFLWIsBo9p9HdrhPl6JL19viJ82
         ngmg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797365414; x=1797970214;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=LCNN3xgpeRCectpsWGiy84dTfo7qcqmrzhju6gWwaUU=;
        b=WLajn5Afen3dYGjaeXzQqbXJ9BdlFw9iEabISof6DENBam/YUqulbGfbWUE3y62H4H
         RxjeE/giAUF+UtDubsRHe9qUnraCJFjFOZZKDlfMtEuIDKE5bNbtgZxW7obRUSyHm7dt
         XhURTrXUWBNAI7EhVQvg+ELAY1EgCLtg+/T24JwchEF1dt16rMrUOVQ+PMKFSirz3FqE
         w5TFiftQvifq364fOixE1Se3hRfNUEWrFOUIC6Nea3pzKIwd+TSAfOlQRvpF3kedDIzC
         fk+9mJdSv2QdhQBcmx5dGoqcdrS/doXBGu/96nYSKEyBLLwBqATiRzRj7KiuOw06pBgq
         e45g==
X-Gm-Message-State: AB4q+uE78LioJOwuy/6hkRCBjvff8n+bV6/4GeEJ05abxJhWe9F4MHpR
	heL6wdh7wT3oW/JiWhIJZ9ixAtP+txkRnfKIcNYBV6UkP5vvHZsUcXzE3rPB+iAL
X-Gm-Gg: AZFdTZdMrYZl1Nde1zUCOgbpBwBifoiN4gufUSiyQSOa2Ho1qGxedHmC4IGSwvjdmBj
	Kd6TMNsM7b4KHirxaeoQJOwc9aEjZcedUqOJbFKqYlIZDaS/x3TCDWTagMy/ZE7yqusLwzMdsRc
	1NB5EmX6fmaUHa5J9A3D47MaNs7X3s9K7jQ84mnfVxGl59anaSk+pQChma7ZKEB6QOBMxoggw8c
	qVY+Qb4sc3YG3+QAEV3d5fVKH5E7pPTX5GwKaNGQKVWhsDqDuCjXwnlMofKnl/OyIAkcN32oExe
	6sBSTnr5BQ6vqsVGRXaTHSE7k6UTAhBlYMGlDYSTduMdQHT4ReZnVweisM5/swllbVSa0Mw7Fm/
	XstHo5yYvw06EFfi2K8bEoCj0vsprQpFSJI9lJif6MNuMrEJaWiUDRMk7Fh5bDLaLQ1ImFfR2Tw
	3vEP8dr/eQ5+GXT1R09lsXe3cGXeS7aojKmgSgTL/p1MTHDkUGB3qjGXDgK+WmOPTDV6tAF4GZO
	DeL+4fv3/I3Fnv2Xh52SNUGlpbpsBwgEtip7asRhUoFg/DUiIpCDszFOHG0JnhhUKAAtKsf3LuY
	4kfOKWHriaM495jeEGijUlqY4jGHDqepaUNsaFWAIOcu1vlGXpgB98ac4La6E5MdgsJUVoDqMUf
	wH2mVfp9B6Q0YSOVqyt8PMIQUMNh4lBToGB5wy7UGEGRnRCTJOXTbyfj3GcGRf0Rtwbl6nNG8Vh
	5lVxPzuS84Vk/eY7QoaT0AluoX84R+yEAo8MYvGEVHFoxW3IO+JsYXnFnPMNk21n4ni5x1
X-Received: by 2002:a05:620a:7113:b0:94c:9233:ed54 with SMTP id af79cd13be357-94d4a1d4bccmr45100485a.76.1797365413551;
        Tue, 15 Dec 2026 12:10:13 -0800 (PST)
Received: from fedora (ec2-52-70-167-183.compute-1.amazonaws.com. [52.70.167.183])
        by smtp.gmail.com with ESMTPSA id af79cd13be357-94d3f26c51csm23112685a.36.2026.12.15.12.10.12
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 12:10:13 -0800 (PST)
From: Stephen Smalley <stephen.smalley.work@gmail.com>
To: selinux@vger.kernel.org
Cc: plautrba@redhat.com,
	omosnacek@gmail.com,
	jason@perfinion.com,
	jwcart2@gmail.com,
	cathy.hu@suse.com,
	Stephen Smalley <stephen.smalley.work@gmail.com>
Subject: [PATCH v3 31/42] libsepol: check the other targets of a neverallow rule that uses self
Date: Tue, 15 Dec 2026 15:09:26 -0500
Message-ID: <20261215200938.397364-31-stephen.smalley.work@gmail.com>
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

