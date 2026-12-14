Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.160.174
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797275872;
	b=lYhBAIXX8qRTt8doEjnBSoumkwNKzAZwlK227Ks9H3Wq28KsiRFW3JOOce8ZfLJRxaI7
	 A30DSV7P9TGjQpD4p4LDgA/tne6AaJJMhSlQZ8YlBWu+JY3rR5A/o9SXAJjMuzM/VaK+f
	 UmQrBcKBOr/buaJaZwVwf3IVMVCwEEi9zLga5Z/imHaHxzqfCNpSLICOdh4/+Z6CMeCSD
	 hX4HDT1NnvAzrd6Cx36qeMEFP8JNPXTZcy1bMol7nkQTPdScYIe9X7HQrLHKxyT7msUOy
	 4fRHsBu4oSannL3rZMeSx8hw2HH1cvK9g+/i+iU/kgKu4GqjBxqQHiCbtT4xn8i3z6g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797275872;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=3/kYLfG6q6lmTYdHjtJFiPNaR9DFHRwmSPOymsNBj88=;
	b=Uztei/FBUnl/1toOKLAVeZOoHvPsj2rTEEmdTVXGA9wiDJJ2Jrf9t7TGgzBsH7zb27tI
	 vyUiO9Ts4Ft2ILwqDwcI1+xriTmNMc6Cqm7evgA9QyuLu5VnfOcgFRearTlvmThxBnHGE
	 rECIDiW7a53MJL1t+WbEAUJiaT2J6MVXpUSFR58denxsa5R7uje/5d8Hs1iDeTE2RbnGj
	 2KhTe1rv3btUMv5owY7H7mdX1jFs6nw/48H9qcbG4ajP93yyzBq2PjI2Of1bQfNHlRjHR
	 cAfOQjqxDQQvR5UMfvlb5mRsBPMzCQn/Riy9tOgGGvlxKV+sK82cYVfwbP8UijapEWA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=rjw1Hdf7;
	arc=none smtp.remote-ip=209.85.160.174
Received: from mail-qt1-f174.google.com (mail-qt1-f174.google.com [209.85.160.174])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 51CA4606A31F
	for <selinux@vger.kernel.org>; Mon, 14 Dec 2026 19:17:52 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 51CA4606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=rjw1Hdf7
Received: by mail-qt1-f174.google.com with SMTP id d75a77b69052e-53664b4860bso43142141cf.1
        for <selinux@vger.kernel.org>; Mon, 14 Dec 2026 11:17:52 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797275871; x=1797880671; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=3/kYLfG6q6lmTYdHjtJFiPNaR9DFHRwmSPOymsNBj88=;
        b=rjw1Hdf7SWFNAODMNBhQJY63hAig/c6B2vUyd/0xvp67p0rSw1QlB46eM8ohf9JqX2
         DFs6a8cqikdBDOC0OzWjeJusf1EmefLWfiGT5Aj+4bwAu0gZZwBLhp0bIC7nQiPZKxDE
         SN/tnMCauwfOBbDcAaF85emqIPK1NocHdsQQRwqXOkI7oTU9gVFF3I2TVSa2juptoLeT
         oyZLv+DPCTPik4/Iwzj+PvBKPrj0n1us7CqOgmBBuJQxnxfMsVS6JlDgIIpvcs51fiML
         Lo4FMOfGpPbB9toKyo0YEq7Nl04M7Qitn+HPN5uIwbhjXeWsXQiyHICi6+8rfLdO07ky
         4+Dw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797275871; x=1797880671;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=3/kYLfG6q6lmTYdHjtJFiPNaR9DFHRwmSPOymsNBj88=;
        b=aiVw5F+99YHrbj5tW+XGviv93FhOUwSbJnbYue/S1IjFW4qsmOR6mdDwu2/G57AfFe
         oiHlrdYFD8o9sp/Toc9ALiRS6AsSmUylzJuMQB9+kZRIb5wDzwAJpSLe7k7maLzoG8kv
         U7EbQxkYMucFYG/weao3IaZGjAnY0onqVvMBNiU/pub9rG9YifnIKQOJ1bddFUSRZ0AY
         cGA5zAHNNOiA6fFIDb8969sTH0KgBtnXAgt5d/fSf0HAtDdMtO3dro4Hv6g5MbnZj3mc
         T822XzBbL9Pd+0ZGJGrmO1Yw9WXOCgIJViyWyRlMAhCBhA9uDtXeUolzw7NVyweDetZH
         8Vpg==
X-Gm-Message-State: APuU4Z+hPjxiDi5XB1uXnHfwl4/lj0jiQecN4iqLr5K3/6dMj64SMRWe
	WPusJh/0c+kT0Bl8EI5HTp9XR3d9hoynwD5LZIbkPoII8DgC3PrFJnlHNl8leGjH
X-Gm-Gg: AZFdTZde6vUqcA0Np30dj+8BeVT4XbhbZ9QHtq8X6h+u1350PXTJRPogxQuOt1nnxZd
	Oc1CAgmvjKmiu2t9M07EviTIR/IDACbc0XziB5PtqGJVq8RyJfWtNj2U11AHq76KnTp44F41Mzu
	ZkqBRT7Yu4s3wIjiPG5FCZDNdRTQF6HG/hT0stDhS9uZCCMIfHM3st87//4Cx1x8hC98Ze/yauf
	UvyDkA6Jro1gknWRRDXczLEVyu3rcX1aL7/3DOgRow20qQ0pDTuh6gzQV7XEmcgEHmQpj2evFmL
	5nfmqm8CbI9I46S0TZIII7Xc0ecmmNKke3VsppZF1EaAzlXnw6vZEqc8qWeRhsHz7EuH3JlLOeD
	PkTU/LUVBWihox9JPq8CxX556txgr25rZuddzxmj3huinhnL2Pln2BdopXp565TVS+oxCIjgc6d
	nynDYALgdaWMJRJV3IkLHYN3Ltt+Cli+VIUiU3zbz/ZdMCTOwY68RuEAl47ZJLc2+8stQ+CERoq
	vR7X2TLsEQe+qo0hnpn2iHya/0SVtn/zZJzIYTBRPSMzFiv09odhCH2O1NlEGw5Y3WFPjYf+yaD
	7R39jyAl8fZ/gFab5D5dqL5ptou3B+GEREsCxtfj+9saq8jKWftbtgzai6SmOua3tMONXivv/9V
	OVQK9vcQElPWoXwBsvp9KfNXd4FvdEt3tktfUKjO918rAtWZCya/b1I6QmyyNyt6kWxd8uBTrHk
	IhwFvKcKEMk2TezkwyEcCSX1tUtNlQ/4BEf9cd4usAAU9Geda5p7Vcow0Mzfy9UVfHiE6i
X-Received: by 2002:a05:622a:4fc9:b0:536:35e1:b5 with SMTP id d75a77b69052e-55eab4d1f44mr115515411cf.1.1797275871236;
        Mon, 14 Dec 2026 11:17:51 -0800 (PST)
Received: from fedora (ec2-52-70-167-183.compute-1.amazonaws.com. [52.70.167.183])
        by smtp.gmail.com with ESMTPSA id d75a77b69052e-55f2fd49a91sm47384401cf.13.2026.12.14.11.17.50
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 11:17:50 -0800 (PST)
From: Stephen Smalley <stephen.smalley.work@gmail.com>
To: selinux@vger.kernel.org
Cc: Stephen Smalley <stephen.smalley.work@gmail.com>
Subject: [RFC PATCH 23/33] checkpolicy: add the type after -self to a neverallow target set
Date: Mon, 14 Dec 2026 14:16:51 -0500
Message-ID: <20261214191702.217800-23-stephen.smalley.work@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261214191702.217800-1-stephen.smalley.work@gmail.com>
References: <20261214191702.217800-1-stephen.smalley.work@gmail.com>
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
index 5a1990aaadf1..4084eeeed8ba 100644
--- a/checkpolicy/policy_define.c
+++ b/checkpolicy/policy_define.c
@@ -2277,6 +2277,7 @@ static int define_te_avtab_xperms_helper(int which, avrule_t **rule)
 				yyerror("self and -self are mutual exclusive");
 				goto out;
 			}
+			add = 1;
 			continue;
 		}
 		if (set_types(&avrule->ttypes, id, &add,
@@ -2912,6 +2913,7 @@ static int define_te_avtab_helper(int which, avrule_t **rule)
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

