Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.160.179
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797276843;
	b=i6uxMfyy0Mm/iNrgDDcabBb7YcsJkduQzz1UrR8bJ+WJQ4rLXB+fO/yFHTUziqPnFQUh
	 biM74cBR4/Oy9xgdQOiOkj3nzNCA6eLXMHd//JXY5GvePxLCZ+sdoXY34Db793EZnM4Io
	 CIPC7in0U6w12ZyJV/unAKnK64YwJuFiawQsFsOKm3TRlxLrPnQNkfqaAkbgyqyHFLg/w
	 5pGTxSnnXNHsLw1wBoyH7EghsRe45XWLXoLHZmLWQK+uC0sAO29B80CiKE6dZBIyy1Ola
	 clwgamoLCxGvssAeJGVpOxv3rvIAV5yqEPJv5f9/wtomhosHKafSRrlryirqJwgFOiQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797276843;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=LCNN3xgpeRCectpsWGiy84dTfo7qcqmrzhju6gWwaUU=;
	b=Kt6DDVQxj+6x1P1oLzI6VIEfIC8eJ/dTcz8STEZl1KZYPzHpBvEqKEKO5Ka4OnMdXlTS
	 R4kGuPovXc1bEBMKIpAtgVlCx+gCGpWfeVoIIrIJLVIS3/UOZcpIz6FaJO/7rJbYWHgl/
	 IuJ9xncw4Ii6BgQrGdyIdyNzheoJ1uuwtwZw8Vc3ioHUdzPMSi2lSkkp2adgRMkM4WE6z
	 cM1BDNS1yZ/KafZU7JDtpRDTiuBcHLM99k3zy6VYkGNovBGgUXbqJrLuEDRgWuoES0S0g
	 cuw3J0hzNgBAKSF1Vbd/7KM11LiuobA6iyifLTW1uktUuariQtOQ028YSu+STJNUDpA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=vOg790nX;
	arc=none smtp.remote-ip=209.85.160.179
Received: from mail-qt1-f179.google.com (mail-qt1-f179.google.com [209.85.160.179])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0D27D606A322
	for <selinux@vger.kernel.org>; Mon, 14 Dec 2026 19:34:02 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0D27D606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=vOg790nX
Received: by mail-qt1-f179.google.com with SMTP id d75a77b69052e-53664b4860bso43306661cf.1
        for <selinux@vger.kernel.org>; Mon, 14 Dec 2026 11:34:02 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797276842; x=1797881642; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=LCNN3xgpeRCectpsWGiy84dTfo7qcqmrzhju6gWwaUU=;
        b=vOg790nXCAMu4fmHjpDsUOyXvu49UkRgFrZMDikUQ/pcP1Sim0Q3LIlSGIKlrxxhPo
         WBc2l0DAOc1cxPyHSnHBGulCc0SEsNxrjbhdEUBmPwpY3+DStOSWBZu8wicF3pdOYDk9
         TKuuR2Y1XOsbqXmwN7N9RqmWr9WP+G5KyzIFaBbiM4Ij5SxwcoPkzC+Wy2UcDoUlz1cN
         HYAq/AnQ60NO3n3EkdCFpd+8nDqK5o2bt0eRYfNdfixlH5i8Y7qT7zC9m7FJsXQHNo5t
         SuaIpu9MnQhbX2Jrbu1/W/r/mRVsqLv74WLKkCxDXMve4yRPLG0cK0F6Gw2wEeQhgsgH
         zABw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797276842; x=1797881642;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=LCNN3xgpeRCectpsWGiy84dTfo7qcqmrzhju6gWwaUU=;
        b=qLjAfYp16pBk6iajYwKrnprlnpOkGtWBQQubdwXNua1KDT2Il8oiQo+QasjG7DaM8V
         5BtSv/dR8UdmsNIjkFwVMgyk7hMVyk0zM+c7IUN9ROpNoyvv75+qkaaVEWZM44EOhukE
         sLT1yo4UB3Pc9xExL5DLp8Z0+S5apITlLMeI2ZgOH5eVW5MNmBg6Dcqw1yCf5dg1m15R
         3MrLd2H9Tg0lmWgq6rMJUUSWJ5zj5hPIXPMsFXFc370HAXUR9gRfN7Gd1kXNYaNBKAHl
         4VLFyRxnOtsGB0Z5iw3b09Yuz/LDu/GDSYvtkB0Wvsi+CynvQ4l3dArFoLrtdUXVgnqo
         6LWA==
X-Gm-Message-State: APuU4Z9aQUL0pCyk94POY/sizm2nceDoiMjIci6UrIfRZZlnfxT18lRb
	BM1IyWb3da6744RiJKJF8FjwfFB5V3FkxgezOihkIah1zMRQv0uxOzByHmwg6CGP
X-Gm-Gg: AZFdTZdogBx5cHJz8byys2bOh/7wCYBcTAg4bn4r2dTZBhS+tY1YQbe8X1uEwJtFKCo
	2m/D6j+564tAI8jb6W9IzbBGik3c69qdvyDeGRgc9UD80bWeV3bEYhoS6C3m4sjayTxlBjRg/jS
	MluecYj1HtT9Q3pHHP2sDgcITnr+77fz3fJ4AlK9SdbKAAr7DIAtKzl5L+F4AlkvcWpRORTcKP2
	JxFzi0kHC9+29AU15ODa1puM4BxXJNu68/4esO2RKt5OY7Cm4y9GkwPEgnnQQz8nxfZauMLsLqd
	9fXPZC1cAWVWIoT0Mjr8PPL3RFN1S586NLu2SU9Fn9lGWhKjIVQrvJBFnbzpjSVx/Y4OfIxvmDV
	gYmoTGiN+pHiHdPDvT4gEV9C29hMYGZg3SHnq+R7WOeUkcn+e5VWeT0+lFIaSa5ydFpzfsqvGpt
	U5x2IabUp6VzHcnpvWKcBAw1qFPGZpiwTYZIwuv1UCy4hCUouVgq9NbA14ZoLbQREaSGVQlEOe9
	Jcl4BhLdNT4U8foP8h/teftX2VmUlZQYUuTXuqRHN7OoHD1KGF6wOQGYdsyUZj7Nl6NcOemajTf
	+c5e2ktahpI3jcj70AYJPKH0mgdUmoaEwAvE7HmnZbDXBxe0YWv/7xIda/WqaaGjeEuMtMdFzb+
	wsWDo+F0dwegBvohx3b+12KVld8+KMFg4BgkMrr7V/EUifj4J/0DSKa/DKiBr85pAwstkBwLYyP
	U3Z4hMAUKewlAqpoOpPqltEIfc/gbs78XDZXZ77DURmkk8SKxy61PNcqSIEjxCVNKm4aUpfw==
X-Received: by 2002:ac8:570e:0:b0:560:27b3:9845 with SMTP id d75a77b69052e-56027b39a84mr43990671cf.22.1797276842003;
        Mon, 14 Dec 2026 11:34:02 -0800 (PST)
Received: from fedora (ec2-52-70-167-183.compute-1.amazonaws.com. [52.70.167.183])
        by smtp.gmail.com with ESMTPSA id d75a77b69052e-55f2a4e198esm47996151cf.3.2026.12.14.11.34.01
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 11:34:01 -0800 (PST)
From: Stephen Smalley <stephen.smalley.work@gmail.com>
To: selinux@vger.kernel.org
Cc: Stephen Smalley <stephen.smalley.work@gmail.com>
Subject: [RFC PATCH v2 22/33] libsepol: check the other targets of a neverallow rule that uses self
Date: Mon, 14 Dec 2026 14:32:41 -0500
Message-ID: <20261214193253.234257-22-stephen.smalley.work@gmail.com>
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

