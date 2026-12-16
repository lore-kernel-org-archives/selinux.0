Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.222.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797437744;
	b=f/h89KpKWAUdQURUruIMUtYzkhb1OJR+25FyO4tgr0u3RGQH8f5uHeZQiLtL+QpIY+kW
	 DS8ytyz3pnGF2QypnUmShAGRax528ZIMNFs5YDp8MmgT9Woncfp9KtjkLDrvQUhlwjIrE
	 Qejhpp/bHrAiMZSvVADzVoBRRUGG5kyF5MCb1HJYOkyFESz8pTO3BDNHo/6qf9yTtNVrP
	 RkvRA71kWK+7PyPGRp2WvXi2nIpmKq6nWTQmYA98zfvDA0CguHusdUjquBi8jX0lB94/E
	 qV/9CUHd2L3K/iJCqVqx42TU3ALYn6JrYJmiIF1sDbba8o2HGo5jhuONRq6v2qMoHFg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797437744;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=NCBBvHrcHwuMBbdy/XX3cYc7puDtUwBw0FZ3eA/DNVE=;
	b=mpBm+sgLDSqt8HqJJ9pJHidRzxGomyOqkBOuIhT+Xm2+sXNF15n3O3gmuZfEMMxSd2zt
	 PYtFGUX8xGIMIYuicARANiLq5BNyCWWRnSIlofmFk3fhVL5Sz5MPHLchsnDQYyJfcRgS+
	 71lgdqCUClDq38ErDwlXjNQwdS/xa4bkWbEr3sf13TdSM1EWBLkqb3hknFpWYwsOnCVF1
	 sfsbEb6f3zaoKI7i1STGTCRlZWNPn4jKE0HrFv0KhTKmVh5VbJs8UorZd3cEuo7pkr66C
	 YiDTjta8/j3+zx2ie2QDhGlPApRIh47Klgu+a1LJC6d+Ozur93Am3hbG81mu6E2LvBA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=0YaVdMsG;
	arc=none smtp.remote-ip=209.85.222.172
Received: from mail-qk1-f172.google.com (mail-qk1-f172.google.com [209.85.222.172])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 72988606A32C
	for <selinux@vger.kernel.org>; Wed, 16 Dec 2026 16:15:44 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 72988606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=0YaVdMsG
Received: by mail-qk1-f172.google.com with SMTP id af79cd13be357-94bc68130cfso195334085a.2
        for <selinux@vger.kernel.org>; Wed, 16 Dec 2026 08:15:44 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797437743; x=1798042543; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=NCBBvHrcHwuMBbdy/XX3cYc7puDtUwBw0FZ3eA/DNVE=;
        b=0YaVdMsGotJf7T5gM9WyJIGlVf10jNZ/W59T5awVYlPtCC5s5wRPFFwLTJayI/PRxo
         1hNDIJhCNJS1v70/3n8AOKZ0TBzk2LJGIpJRQSi3iN2saeERBilKjPsNuSt1U0/y2fIm
         rkQLsGCPdzzdnGqf/aj3NTULonEN6f46SIrrTx5t1gNGZbg8+cJVQ60VpHd6uEOrj564
         Ea2KiDvH9JGJoy7cnuOXPwD2NCDGynKVANpOmG18m74QcL63Rkg/H5n0/X084C02VVW6
         p0e8BODXzm5xWMj6nVWdt5ixoLiffletLxiT1tsNaW+wPkVyTYdxu4qypvuFm+Af+JYT
         NTXQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797437743; x=1798042543;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=NCBBvHrcHwuMBbdy/XX3cYc7puDtUwBw0FZ3eA/DNVE=;
        b=msv722fDg67ERd+kL/X7soEC+66oWQmxbms477OSkdOREBuU8AfFMQ1JXwP9AhuPKT
         eGF5fKUjfzHf2BB2o9cLJOe27F/yLo9vMUMT53ei4WcSOQVpWpSr7IXlV0yAN8bvJb6E
         Upqs4NQ8oRknGdcQ6cS6UTxKQi24ruOqbUtVn7+B49gIIc+eAusjm7H25tQDCgYVyzom
         K38FquE2UBod8LIjLMUWieTtHcRswcdHRJFk1h6x6Ih5DRJ43CqazMwkeJ8OQ9jwCHTj
         wsr2AdPLFxpJmO9+H84LXf8c7YoEih9lYL7nK3dYWodGtvPCtbxkp3cL7O0Sr9OnMe4j
         POBg==
X-Gm-Message-State: AB4q+uFvQrpYYSyFLeJMStwTNbzpjGpAFr8QVgMF7fw1uyt/mdIOxVIq
	3tNc5kCxBGBUACAzs4N1cMSBhf2bVHbgD/ISBm/z6n1yffSmjU8tNzb+WlU7WLMV
X-Gm-Gg: AZFdTZeC4pcPYn91cLO+4K+fIUW+MZxBJMJOSpludrtFEuWJF2FrRmEazUAWoXM+a+t
	k8yOsw7EE1EpxwFTK4gHhQowb2fRP3T1gNPToxQ4ps0ZYHOCPL3Vf99HhbXHVhuC78pk473MRC4
	1g/iXkLY86krb/YufYzl9+kYuBQSpGv8Whd9pJgoitJqe2MBjHdBWe1OO2Em/Juq3T093Z7xcNX
	hv2BuwSURGdjlGCOyPjB1R0My+sfv22iqTpHjFRB5M+NjNKUGerju+0UznYPeF7YUjz+Ac3sSU8
	k+XLZgaF9aXKwg+dEGxoNf94nBNFfbPgpFOStnj+BwSKeN/r8OIn+EXTViwI279q/6F4+dF2m7h
	nWYaMa9kHmk4jaBKgFzrSyBcN3//amqvES5vFSjeGx8ICszvwk7OZGohseZRpj8nuSbjIJEysKC
	YGvr5XlXSCg59B7LKJOLjDyCZ/WQyunomt3GTeeaigIYteEXeiTHHcPQRn4/anPob/XWfjyE2AS
	6nC2fCYRsChv3iQhDcDjqpECiTY2crS8EjlN1kWySJ6rcgetG05B94YeVjFxOOUVn7AH0CmEtsh
	mA11HOCBe+1QuD2RQoJO+96n5berqTgRukrrcyFB5lFQ41iSgg5pqS5wjt9RJQ0FUs0qJtqcdXa
	IjgAnRhAO/admaU4CpKF5KP+/syEpvKcxbm56M7K65ih7CTPawgvQcYf9w8et/XR4dCMGAt9+sE
	O02BA7van4LICo0Mcp1x2O/zw95XGvpnWBMZz8pgCRYoP7M6PGTYbi+Gshe1fZBqnPgg58
X-Received: by 2002:a05:620a:199e:b0:94c:96cb:96d6 with SMTP id af79cd13be357-94d7d0823e2mr450566685a.11.1797437743324;
        Wed, 16 Dec 2026 08:15:43 -0800 (PST)
Received: from fedora (ec2-52-70-167-183.compute-1.amazonaws.com. [52.70.167.183])
        by smtp.gmail.com with ESMTPSA id 6a1803df08f44-924358474acsm21417566d6.35.2026.12.16.08.15.42
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 08:15:43 -0800 (PST)
From: Stephen Smalley <stephen.smalley.work@gmail.com>
To: selinux@vger.kernel.org
Cc: plautrba@redhat.com,
	omosnacek@gmail.com,
	jason@perfinion.com,
	jwcart2@gmail.com,
	cathy.hu@suse.com,
	Stephen Smalley <stephen.smalley.work@gmail.com>
Subject: [PATCH v4 25/34] checkpolicy: add the type after -self to a neverallow target set
Date: Wed, 16 Dec 2026 11:15:00 -0500
Message-ID: <20261216161510.920406-25-stephen.smalley.work@gmail.com>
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

set_types() clears its add flag on "-" and sets it again after the type
that follows, so a minus applies to one member of a set. But
define_te_avtab_helper() and define_te_avtab_xperms_helper() consume
"self" themselves and leave the flag cleared, so the type written after
-self is subtracted as well: "{ lib_t -self key_t }" becomes
"{ lib_t -key_t -self }", the neverallow rule does not cover key_t,
and "{ -self T }" covers every type except T.

Set the flag again where the two loops consume self. The other loops
that handle self reject -self.

Policies that write a type after -self now get the neverallow rule they
wrote, so violations that were accepted are reported.

Add test_neverallow_notself.sh, which compiles neverallow and
neverallowxperm rules with -self in every position, to "make -C
checkpolicy test".

Reference: ANT-2026-VYIPN3C4
Fixes: 6f7b0ee6c4ab ("checkpolicy: add not-self neverallow support")
Signed-off-by: Stephen Smalley <stephen.smalley.work@gmail.com>
---
 checkpolicy/Makefile                         |  1 +
 checkpolicy/policy_define.c                  |  2 +
 checkpolicy/tests/test_neverallow_notself.sh | 71 ++++++++++++++++++++
 3 files changed, 74 insertions(+)
 create mode 100644 checkpolicy/tests/test_neverallow_notself.sh

diff --git a/checkpolicy/Makefile b/checkpolicy/Makefile
index dce23de8f6e3..5d8a34b41aac 100644
--- a/checkpolicy/Makefile
+++ b/checkpolicy/Makefile
@@ -60,6 +60,7 @@ test: checkpolicy checkmodule tests/test-type-enabled
 	sh ./tests/test_typealias_optional.sh
 	sh ./tests/test_require_alias.sh
 	sh ./tests/test_negative_typeset.sh
+	sh ./tests/test_neverallow_notself.sh
 
 tests/test-type-enabled: tests/test_type_enabled.c $(LIBSEPOLA)
 	$(CC) $(CPPFLAGS) $(CFLAGS) -o $@ $^ $(LDFLAGS) $(LDLIBS_LIBSEPOLA)
diff --git a/checkpolicy/policy_define.c b/checkpolicy/policy_define.c
index 768debba75f7..0f2e471e3405 100644
--- a/checkpolicy/policy_define.c
+++ b/checkpolicy/policy_define.c
@@ -2279,6 +2279,7 @@ static int define_te_avtab_xperms_helper(int which, avrule_t **rule)
 				yyerror("self and -self are mutual exclusive");
 				goto out;
 			}
+			add = 1;
 			continue;
 		}
 		if (set_types(&avrule->ttypes, id, &add,
@@ -2914,6 +2915,7 @@ static int define_te_avtab_helper(int which, avrule_t **rule)
 				ret = -1;
 				goto out;
 			}
+			add = 1;
 			continue;
 		}
 		if (set_types(&avrule->ttypes, id, &add,
diff --git a/checkpolicy/tests/test_neverallow_notself.sh b/checkpolicy/tests/test_neverallow_notself.sh
new file mode 100644
index 000000000000..44df5aae1ea0
--- /dev/null
+++ b/checkpolicy/tests/test_neverallow_notself.sh
@@ -0,0 +1,71 @@
+#!/bin/sh
+set -eu
+
+BASEDIR=$(CDPATH= cd -- "$(dirname -- "$0")" && pwd)
+CHECKPOLICY=${CHECKPOLICY:-"${BASEDIR}/../checkpolicy"}
+OUTDIR=$(mktemp -d "${TMPDIR:-/tmp}/neverallow-notself.XXXXXX")
+trap 'rm -rf "$OUTDIR"' EXIT HUP INT TERM
+
+count=0
+
+# compile KEYWORD ALLOWED_TARGET NEVERALLOW_TARGETS
+# Compile a policy that allows app_t ioctl on ALLOWED_TARGET files and
+# forbids it on NEVERALLOW_TARGETS; return the exit status of checkpolicy.
+compile() {
+    case $1 in
+        neverallow) xperms='' ;;
+        neverallowxperm) xperms=' 0x1234' ;;
+    esac
+    printf '%s\n' 'class file' 'sid kernel' 'class file { ioctl }' \
+        'type app_t;' 'type lib_t;' 'type key_t;' \
+        "allow app_t $2:file ioctl;" \
+        "allowxperm app_t $2:file ioctl 0x1234;" \
+        "$1 app_t $3:file ioctl$xperms;" \
+        'role test_r;' 'role test_r types { app_t lib_t key_t };' \
+        'user system_u roles test_r;' 'sid kernel system_u:test_r:app_t' \
+        > "$OUTDIR/policy.conf"
+    rc=0
+    "$CHECKPOLICY" -o "$OUTDIR/policy.bin" "$OUTDIR/policy.conf" \
+        2> "$OUTDIR/stderr" || rc=$?
+    count=$((count + 1))
+    return "$rc"
+}
+
+for keyword in neverallow neverallowxperm; do
+    # A type of the target set is covered wherever -self is written.
+    for targets in \
+        '{ lib_t key_t -self }' \
+        '{ lib_t -self key_t }' \
+        '{ -self lib_t key_t }' \
+        '{ { lib_t -self } key_t }' \
+        '{ -self key_t }'; do
+        if compile "$keyword" key_t "$targets"; then
+            echo "FAIL: $keyword app_t $targets accepts access to key_t" >&2
+            exit 1
+        fi
+        if ! grep -q 'violated by' "$OUTDIR/stderr" ||
+           ! grep -q 'app_t key_t:file' "$OUTDIR/stderr"; then
+            echo "FAIL: $keyword app_t $targets: unexpected error" >&2
+            cat "$OUTDIR/stderr" >&2
+            exit 1
+        fi
+    done
+
+    # Types that are absent from or subtracted from the target set are not
+    # covered, and -self does not add them.
+    for case in \
+        'lib_t:{ key_t -self }' \
+        'lib_t:{ -self key_t }' \
+        'key_t:{ lib_t -self -key_t }' \
+        'key_t:{ lib_t -key_t -self }' \
+        'self:{ lib_t -self key_t }'; do
+        allowed=${case%%:*}
+        targets=${case#*:}
+        if ! compile "$keyword" "$allowed" "$targets"; then
+            echo "FAIL: $keyword app_t $targets rejects access to $allowed" >&2
+            cat "$OUTDIR/stderr" >&2
+            exit 1
+        fi
+    done
+done
+printf 'neverallow -self: %s target set cases passed\n' "$count"
-- 
2.56.1

