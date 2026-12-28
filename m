Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.222.176
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798492090;
	b=jCz1vKqKS1E6QHV9EvvLJHvD+6vhjmZSYawm2P/xCPtANzy99RNn6zF36lDk4pFBzOmW
	 b+keQepP/gso9/QHaE6jcRz16aDXtE7alJtM9cOGHEgL5tinKJyDnc6PqszCwZphKtQju
	 NQLOocX6odHyQR1N2NYEpQcBA/1lNRpECWjL4f/68n0hz9JpCQflRAf11QCtfD8ioKJf+
	 07rmpuNe+hItw3U2GkYWxS0fu/Y5XpDeb24eBDrb2dFul+C/C7BseD644HuBrLqlO4vRn
	 a7XeT3zSGVsHhwtfAFtjrh457sQSzaqg2ck7tppCU2SeFGrTz9LbJCBbGrow4GhK+pQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798492090;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=C1vkD+s9mc1+hWEzJGTVag3EKjVZvIuoKFcyCnSche8=;
	b=N/cuwhOKm/8INT7+BO935hpX3hLUj8Qn+UOQx79KHGEnLz2fCfYNxqlDE17438WgMWiQ
	 fjDHRsqhjlWocGFUBtwT5EJU6ARcXkWvMVdoqmOe1stvtRFkcHreNMWB07DtuMqls5ncu
	 qVGbqHoRRy2pAkhcU13p4OkPTAKtN9ZeImQX/TrtPVDKwoe12F3vWdWVNIvyzNwTqAnAe
	 IcSTAUdTurXu4tKO4PyOhXm7t7MfVYRxAmre34krg9u0Gynzhcs8lO0B0tSQeVRW89r0H
	 jLsZZQmUEZ9iGGjhXCOZlI239QipveAt6shmdVinZs85RjvwGBVI0TPfir05DyHsV1Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Rjp4L8jO;
	arc=none smtp.remote-ip=209.85.222.176
Received: from mail-qk1-f176.google.com (mail-qk1-f176.google.com [209.85.222.176])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E445B606A682
	for <selinux@vger.kernel.org>; Mon, 28 Dec 2026 21:08:09 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E445B606A682
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Rjp4L8jO
Received: by mail-qk1-f176.google.com with SMTP id af79cd13be357-953020da262so852525285a.2
        for <selinux@vger.kernel.org>; Mon, 28 Dec 2026 13:08:09 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798492089; x=1799096889; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=C1vkD+s9mc1+hWEzJGTVag3EKjVZvIuoKFcyCnSche8=;
        b=Rjp4L8jOFBzndSgqT9la8baWO1QdPKqLbSH3KB+U6e1mikMs0lpr4JpusZU6dg6eZH
         n/YYDAl1pVuG0Za1EQCK9d9glUn9QWhCg/EXCQFA5PgbcgqZurMxMFlzMm/SeMePC+Ah
         zXf3Obum945/LJ8ShXaODJsX7pmaPQ3qyowgVPWhHpjD68fln/Ut1XOBr9NMR+3HTRag
         0gl3O5xMDEL3cPkDF2fv0ng3jLqoN8j9gFm3gviz0W6jrxMz1g0yjIRpXnDDFcbuM0Bi
         9YCN06RgoQ5lXnoq14v+dHrsf8CKPhswt8sB26exPaYfdEpK0xNmpRAzErTkFlYf6wYJ
         IO9A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798492089; x=1799096889;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=C1vkD+s9mc1+hWEzJGTVag3EKjVZvIuoKFcyCnSche8=;
        b=tsYHUUCK6fbIT2nJn4zP7tkq0A+D10zwUcxIJVE5O+HL4NfjxXTWhJFk54g9/piHWj
         tlGM7e5x6iISe4XHwBekPnUg+tqc8sDimv+ckiDIqMjQMAfh0s+86a2EltsB9nx1l/iS
         QRFaJfopoaIVM6xrqTmXu/BmogARmuDet6Fc5uQyZZSp07y3dLN4LjmO+UT1HImTm7bV
         KYxpyVJeIWzZMz+jjrS6jUzUzlSqYhIeuy/PgjyzwWnmpfDw09rieaTtW6wqJa1I3h5A
         QyLqbDFJotI6o05+cpFb9YHW2igfdRNyoRkCmoS+VP8cZiQXD2Pj8fAgVaPxlH/+roQV
         Pu5w==
X-Gm-Message-State: AB4q+uGM7X7SSXFxiMlwe9nWKDNVykt0vRzu1Dbn880OYfrt045pjvgs
	PMcFaGG1LAHXq2hD3rF4l2vda0oV3KrnKNTfCBk9OX+U5iSkoOgB7ecE30nvnm+r
X-Gm-Gg: AZFdTZdQCcBsPPKZDECsCyh119MhKBs2NaULFJHAE9sa38Xe2V3xwY+mUKefL0e5LXj
	I/Yqd+iFGQDkVI22qD03qt6/mVoTPpt7pZa0s7zpD0QnSPwecUty243FJ8tgA7KV+RyK6qAvu7v
	3uUAfUF7+l3i1diIpUO4GNQkDvSOljvwtxWZ0Q/NLrCXt020LfGjNDLWytYO2LFUMw54fp68gPy
	EpS2yZFz9Z34NpLMo4SWc6sK03ezjT6d8PW2jcqVqqaZcbeT4WDAKUCtFgCOIUpO25RFJ2IpaH3
	szf8igOaHg69ULb7Bjb/I/HNednE7Wyyjp1Aln9afpdiBU4FLUyPqMMqDdd61x/1wItkHFkScMo
	B8TXeWN322RnspJ7gQ+TG1qL7ZSRTf0b+08muWJFL7Stpd/7DOZe0wo8P6RFHe5lOrdfFCn6icl
	nQfFgpYG7q7x1ILrJPtLYoPuf/O1UDGt+tPJk8MUcbpbNP3iIFUpZNYOlVOKcUruYRLhXimX0c+
	P9l/tZhaUq+xb4GyUUK0mMxngNQkCJKUjIpBwwqw/HbH71XxQlsqRknCf3Rf+8k8k4eKJyjvteH
	l2iU6MaObIHW7mNUl/Z4N4rR/Nax2OpCZKI9QX1egap1ZP9zyhpSIDvyimeVlAzNtmP1K9IgV/u
	izaLqZ0YZ5e6t7Y6zzBQMrFGpe+AQIeUXFZFzQnNJA7jud0vE3+ymr1Dl8YCUNtCPiXhBHZiXSM
	6emrt9lkD99giYwc2sSiKojvFbRwNdoFzHm1dsTCz84EpP7aFl9eFe31lzA+/cTxx8Xjlr
X-Received: by 2002:a05:620a:4013:b0:93f:167e:d990 with SMTP id af79cd13be357-9562b36880dmr3950573985a.50.1798492088882;
        Mon, 28 Dec 2026 13:08:08 -0800 (PST)
Received: from fedora (ec2-52-70-167-183.compute-1.amazonaws.com. [52.70.167.183])
        by smtp.gmail.com with ESMTPSA id af79cd13be357-951df9f7de6sm2206175685a.26.2026.12.28.13.08.08
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 28 Dec 2026 13:08:08 -0800 (PST)
From: Stephen Smalley <stephen.smalley.work@gmail.com>
To: selinux@vger.kernel.org
Cc: plautrba@redhat.com,
	omosnacek@gmail.com,
	jason@perfinion.com,
	jwcart2@gmail.com,
	cathy.hu@suse.com,
	Stephen Smalley <stephen.smalley.work@gmail.com>
Subject: [PATCH 099/423] libsepol: a -self target set that expands to nothing matches nothing
Date: Mon, 28 Dec 2026 16:00:50 -0500
Message-ID: <20261228210648.3758819-99-stephen.smalley.work@gmail.com>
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

For the check of the assertions, a neverallow rule with -self and no
other target is "every type but the source".  After expansion that is
also what is left of a target set that names types or attributes which
expand to nothing, so with

    attribute empty_attr;
    allow tb ta:file write;
    neverallow tb { empty_attr -self }:file write;

checkpolicy fails with "neverallow ... violated by allow tb ta:file
{ write };".  An attribute that has no types in a given build is enough.
The same holds for { ta -ta -self } and for a complement that covers
every type.  Without -self, such a set matches nothing.

copy_neverallow() still has the set as it was written.  Leave the rule
out there where the set names a type or an attribute, or is a
complement, and expands to nothing.  A set with -self and no name next
to it, as in { -self } and ~self, is every type but the source as
before, and so is one that only has exclusions next to -self, about
which checkpolicy warns.

Test 10 of policy_minus_self.conf only passed because of this: it gives
both types test10_1_a twice, so test10_2_a had no types and the rule
with { test10_2_a -self } was violated all the same.  Give them
test10_2_a, as tests 26 and 31 do with their second attribute; the
expected message is the same.

The new libsepol test has the rules above, with a neverallowxperm rule
and with rules that still have to fail, in a policy of its own, since
more rules in the existing one change the order of its messages.  The
checkpolicy test gets the same target sets.

Reference: ANT-2026-ZWPP9MYV
Fixes: ec78788c2944 ("libsepol: Add not self support for neverallow rules")
Signed-off-by: Stephen Smalley <stephen.smalley.work@gmail.com>
---
 checkpolicy/tests/test_neverallow_notself.sh  | 17 +++-
 libsepol/src/expand.c                         | 14 +++
 .../test-neverallow/policy_minus_self.conf    |  4 +-
 .../policy_minus_self_empty.conf              | 94 +++++++++++++++++++
 libsepol/tests/test-neverallow.c              | 52 ++++++++++
 5 files changed, 176 insertions(+), 5 deletions(-)
 create mode 100644 libsepol/tests/policies/test-neverallow/policy_minus_self_empty.conf

diff --git a/checkpolicy/tests/test_neverallow_notself.sh b/checkpolicy/tests/test_neverallow_notself.sh
index 44df5aae1ea0..30c347e3a52c 100644
--- a/checkpolicy/tests/test_neverallow_notself.sh
+++ b/checkpolicy/tests/test_neverallow_notself.sh
@@ -17,7 +17,7 @@ compile() {
         neverallowxperm) xperms=' 0x1234' ;;
     esac
     printf '%s\n' 'class file' 'sid kernel' 'class file { ioctl }' \
-        'type app_t;' 'type lib_t;' 'type key_t;' \
+        'type app_t;' 'type lib_t;' 'type key_t;' 'attribute none_a;' \
         "allow app_t $2:file ioctl;" \
         "allowxperm app_t $2:file ioctl 0x1234;" \
         "$1 app_t $3:file ioctl$xperms;" \
@@ -38,7 +38,11 @@ for keyword in neverallow neverallowxperm; do
         '{ lib_t -self key_t }' \
         '{ -self lib_t key_t }' \
         '{ { lib_t -self } key_t }' \
-        '{ -self key_t }'; do
+        '{ -self key_t }' \
+        '{ none_a key_t -self }' \
+        '~{ self lib_t }' \
+        '{ -self }' \
+        '~self'; do
         if compile "$keyword" key_t "$targets"; then
             echo "FAIL: $keyword app_t $targets accepts access to key_t" >&2
             exit 1
@@ -52,12 +56,19 @@ for keyword in neverallow neverallowxperm; do
     done
 
     # Types that are absent from or subtracted from the target set are not
-    # covered, and -self does not add them.
+    # covered, and -self does not add them. That holds for a set that names
+    # types or attributes and expands to nothing as well: only -self with no
+    # other name is every type but the source.
     for case in \
         'lib_t:{ key_t -self }' \
         'lib_t:{ -self key_t }' \
         'key_t:{ lib_t -self -key_t }' \
         'key_t:{ lib_t -key_t -self }' \
+        'key_t:{ none_a -self }' \
+        'lib_t:{ none_a -self }' \
+        'key_t:{ none_a -key_t -self }' \
+        'key_t:{ lib_t -lib_t -self }' \
+        'key_t:~{ self app_t lib_t key_t }' \
         'self:{ lib_t -self key_t }'; do
         allowed=${case%%:*}
         targets=${case#*:}
diff --git a/libsepol/src/expand.c b/libsepol/src/expand.c
index 3b3f47561cbe..f591d7178d18 100644
--- a/libsepol/src/expand.c
+++ b/libsepol/src/expand.c
@@ -3107,6 +3107,20 @@ static int copy_neverallow(policydb_t *dest_pol, uint32_t *typemap,
 				    &ttypes, 1))
 		return -1;
 
+	/*
+	 * To the check of the assertions, -self with no other target is every
+	 * type but the source. That is what the rule says where its target
+	 * set names no type or attribute. Where it names some and they expand
+	 * to nothing, as for an attribute without types, there is no target
+	 * for the rule to match, as without -self: leave it out.
+	 */
+	if ((source_rule->flags & RULE_NOTSELF) && ebitmap_is_empty(&ttypes) &&
+	    (!ebitmap_is_empty(&source_rule->ttypes.types) ||
+	     source_rule->ttypes.flags)) {
+		ebitmap_destroy(&stypes);
+		return 0;
+	}
+
 	avrule = (avrule_t *)malloc(sizeof(avrule_t));
 	if (!avrule)
 		return -1;
diff --git a/libsepol/tests/policies/test-neverallow/policy_minus_self.conf b/libsepol/tests/policies/test-neverallow/policy_minus_self.conf
index 58a71059b1a7..ce7050865994 100644
--- a/libsepol/tests/policies/test-neverallow/policy_minus_self.conf
+++ b/libsepol/tests/policies/test-neverallow/policy_minus_self.conf
@@ -128,8 +128,8 @@ neverallow test9_1_t { test9_a -self } : file *;
 
 attribute test10_1_a;
 attribute test10_2_a;
-type test10_1_t, test10_1_a, test10_1_a;
-type test10_2_t, test10_1_a, test10_1_a;
+type test10_1_t, test10_1_a, test10_2_a;
+type test10_2_t, test10_1_a, test10_2_a;
 allow      test10_1_a test10_1_a           : file read;
 neverallow test10_1_t { test10_2_a -self } : file *;
 
diff --git a/libsepol/tests/policies/test-neverallow/policy_minus_self_empty.conf b/libsepol/tests/policies/test-neverallow/policy_minus_self_empty.conf
new file mode 100644
index 000000000000..bc5f5421fc52
--- /dev/null
+++ b/libsepol/tests/policies/test-neverallow/policy_minus_self_empty.conf
@@ -0,0 +1,94 @@
+class process
+class file
+
+sid kernel
+
+class process { transition }
+class file { ioctl read write }
+
+ifdef(`enable_mls',`
+sensitivity s0;
+dominance { s0 }
+category c0;
+
+level s0:c0;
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
+## Test 1 (attribute without types)
+
+attribute test1_a;
+type test1_1_t;
+type test1_2_t;
+allow      test1_1_t { test1_1_t test1_2_t } : file read;
+neverallow test1_1_t { test1_a -self }       : file read;  # nofail
+
+
+## Test 2 (attribute whose types are all excluded)
+
+attribute test2_a;
+type test2_1_t;
+type test2_2_t, test2_a;
+allow      test2_1_t { test2_1_t test2_2_t }      : file read;
+neverallow test2_1_t { test2_a -test2_2_t -self } : file read;  # nofail
+
+
+## Test 3 (attribute without types next to a type)
+
+attribute test3_a;
+type test3_1_t;
+type test3_2_t;
+type test3_3_t;
+allow      test3_1_t { test3_1_t test3_2_t test3_3_t } : file read;
+neverallow test3_1_t { test3_a test3_2_t -self }       : file read;
+
+
+## Test 4 (extended permissions, attribute without types)
+
+attribute test4_a;
+type test4_1_t;
+type test4_2_t;
+allow           test4_1_t { test4_1_t test4_2_t } : file ioctl;
+allowxperm      test4_1_t { test4_1_t test4_2_t } : file ioctl 0x9521;
+neverallowxperm test4_1_t { test4_a -self }       : file ioctl 0x9521;  # nofail
+
+
+## Test 5 (extended permissions, attribute without types next to a type)
+
+attribute test5_a;
+type test5_1_t;
+type test5_2_t;
+allow           test5_1_t { test5_1_t test5_2_t }     : file ioctl;
+allowxperm      test5_1_t { test5_1_t test5_2_t }     : file ioctl 0x9521;
+neverallowxperm test5_1_t { test5_a test5_2_t -self } : file ioctl 0x9521;
+
+
+## Test 6 (no type or attribute next to -self)
+
+type test6_1_t;
+type test6_2_t;
+allow      test6_1_t { test6_1_t test6_2_t } : file write;
+neverallow test6_1_t { -self }               : file write;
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
+gen_user(sys_user,, sys_role, s0, s0 - s0:c0)
+sid kernel gen_context(sys_user:sys_role:sys_isid, s0)
diff --git a/libsepol/tests/test-neverallow.c b/libsepol/tests/test-neverallow.c
index 2fba5a74bbc9..fa078e32e957 100644
--- a/libsepol/tests/test-neverallow.c
+++ b/libsepol/tests/test-neverallow.c
@@ -355,6 +355,52 @@ static void test_neverallow_not_self(void)
 	policydb_destroy(&base_expanded);
 }
 
+/*
+ * A target set that names types or attributes and expands to nothing matches
+ * nothing, with -self as without it. Only -self with no other name is every
+ * type but the source.
+ */
+static void test_neverallow_minus_self_empty(void)
+{
+	policydb_t basemod, base_expanded;
+	sepol_handle_t *handle;
+	static const char *const expected_messages[] = {
+		"3 neverallow failures occurred",
+		"neverallow on line 60 of policies/test-neverallow/policy_minus_self_empty.conf.std (or line 60 of policies/test-neverallow/policy_minus_self_empty.conf.std) violated by allow test3_1_t test3_2_t:file { read };",
+		"neverallowxperm on line 80 of policies/test-neverallow/policy_minus_self_empty.conf.std (or line 80 of policies/test-neverallow/policy_minus_self_empty.conf.std) violated by\n  allowxperm test5_1_t test5_2_t:file ioctl { 0x9521 };",
+		"neverallow on line 88 of policies/test-neverallow/policy_minus_self_empty.conf.std (or line 88 of policies/test-neverallow/policy_minus_self_empty.conf.std) violated by allow test6_1_t test6_2_t:file { write };",
+	};
+
+	if (policydb_init(&base_expanded))
+		CU_FAIL_FATAL("Failed to initialize policy");
+
+	if (test_load_policy(&basemod, POLICY_BASE, mls, "test-neverallow",
+			     "policy_minus_self_empty.conf"))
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
 static void test_neverallow_cond(void)
 {
 	policydb_t basemod, base_expanded;
@@ -441,6 +487,12 @@ int neverallow_add_tests(CU_pSuite suite)
 		return CU_get_error();
 	}
 
+	if (NULL == CU_add_test(suite, "neverallow_minus_self_empty",
+				test_neverallow_minus_self_empty)) {
+		CU_cleanup_registry();
+		return CU_get_error();
+	}
+
 	if (NULL ==
 	    CU_add_test(suite, "neverallow_cond", test_neverallow_cond)) {
 		CU_cleanup_registry();
-- 
2.56.1

