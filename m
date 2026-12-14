Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.160.180
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797276843;
	b=FJCeBtimnVWBBpcFiZvllFl0hmJ94oOo+9cZFI7Bs4rkhW712XjhGQfOZvyiYdND9SXT
	 abgCj+v/erhjBMvg2Wnr8FUy3YkkKJ2BT6e37+MS81pqaOAN7F715hT44Xo/vitHoobiD
	 Q19iUXM3R1TvH3rjiigBggpKXTl+uDGc4++0G+9uL///LiUHy3qVVNzFN3qVxOHVjwrEa
	 qDg2gnLdbnPTfiGEx/Hb0g8ErHo203rizQhLIjRqfuZsQPuTBhZWeji4YNwJh5lNt3ZkL
	 0GXb0auKMBWpGsok1uBs1CHAZzgQ1KqKjDrLKVzPPyu2ZLuacMSfwKX9V8TyJX+kWJA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797276843;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=3/kYLfG6q6lmTYdHjtJFiPNaR9DFHRwmSPOymsNBj88=;
	b=q9etB0iHPyLPYh19H0UKupYEXFEWGZxhMOxYYIINxEb6BnKKg4cVQY/bY15ccY3yPj11
	 iOz3NUhbRUDU2/efjgW+C6BBV/kVN3wIO99NS/HynfkvBhlI7KDiZE1U+RiFAYjTJDc2O
	 feliGQjfBMxYH4uZKEeycFqpHsJEkAOATLrXmvoQhJeKftPnGGbwclB9+XQaJ3zGGw7yU
	 vXtWV3bSL86YkEA4GyOuUnX4QlrN0my4LH1B6WE4pPjCYcx7zpjcgxTF0GosR3Zkg7BSC
	 YgN3k9dwSCX2uvZgbNzDBeL48YDlTDQgvKRnj9gDWzjIYVKzfZ2jQvgFlRHzRQn+X2g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=EORIPR0G;
	arc=none smtp.remote-ip=209.85.160.180
Received: from mail-qt1-f180.google.com (mail-qt1-f180.google.com [209.85.160.180])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 73E5F606A326
	for <selinux@vger.kernel.org>; Mon, 14 Dec 2026 19:34:03 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 73E5F606A326
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=EORIPR0G
Received: by mail-qt1-f180.google.com with SMTP id d75a77b69052e-55eba406428so20282391cf.0
        for <selinux@vger.kernel.org>; Mon, 14 Dec 2026 11:34:03 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797276842; x=1797881642; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=3/kYLfG6q6lmTYdHjtJFiPNaR9DFHRwmSPOymsNBj88=;
        b=EORIPR0GPFV1e7wMUC0Q/frknanJXIAXNCUW5fMpw66SGkCEgRp4X/4aseYxNHsxvG
         J2Jzy9J8grPXYOwyXIRWq4Q4bWso4w+aH8BH85ZCUka+6zvCEsDCmIqWhP4/ap/aolc5
         KUoh5FY+XVCZVnb1jjcSkeNT5p5FjtpPe7hivk4D1BUiu1u/zCIsOKnjr5RN+f4+D5B9
         sYn41Y2bj1uR3PQuIJ+eHRikNIpi5Q7yUdvtI2EjmRlbk9Y5DFoi2uXlH4vV0TetMDf4
         rY7d7k18QxG2ZfCYDVL1Pej9etOVmhKzAA/zW7q5EGmfw9wYv6eAexsrgnJchUwN1kO9
         ay6A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797276842; x=1797881642;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=3/kYLfG6q6lmTYdHjtJFiPNaR9DFHRwmSPOymsNBj88=;
        b=wLxHA+pVIHRFGbaOJIK4l5yt81Udl6nigyGLOjW4eNcuU9Jt48hX1WOKM+WdG8PpeJ
         GUBY+v6tqLusPG5PDZTh0DTM12xW0oOiXRUcYtdndeUBqIoJUgKhWHIP1K6I17HGyjbi
         eASoqpipI9L1jrKvfwaz94+BWnmjTLqnHv5GoJdBBl5ZXaHpUZD4zT2XyjXAvdoRwXPG
         uP04Eh+aMy1cmRDwz0Ox7ZUcV503xh2YVJAUKCgn+9RzLEcZOGwIqNM+TiGfnpMNPf/8
         i0VWNO+j9WeDxyvSwcFdUxuyMsAML85U6fzCxvn0vS7X6QYLp8hq+wTzbCkfIIy4gEMg
         KpUQ==
X-Gm-Message-State: APuU4Z9qWdguwKk3jASjuyJyx2YUuNnABWLPvfOnowV136IUQSpI5qcB
	K1+4AC8JZrnNWkBjW933ma7jsx7TsMuJ1vUFy2mh4ZL7nTr7ktrtZu84RZ2D9/H5
X-Gm-Gg: AZFdTZdMKrIbr0/Sq8MOR/205fmH3ukq/UQbZkt4UOsFMeAndYiHp+1HUDIzz5gwBl3
	jE/xoC/7ZS80PeQdkNXFt9psMETlPlVe0Fpq7We9104sizenW/0zOpQmHHCkQGqH4g1t/rXibkr
	ceUWUdHT8goKYe6RXj4hL25ZbmMhukgKY2kYWLjnFdn0f8y/375ldHpmVN6COxMDghVh3S9LQL3
	tc96lOrZAwIG7fFgX/a6dGTH5yHWpU6bWcaicdbPQUl/mJCZMD6zRyBW4B6m3j3VvYKdkNhdmc1
	C7tOlotMJClXw48SkCpHeI+uYPtrxT0GXfMGnszFHoP0KNc0c67YBDajf/OuT5TQUq2JD4+VfFl
	0Bepy1mKmTpFuD5B/c9BAyWoR4YoCmF6/wdh9Z32Cr+b3yhiqKRDFqvvLzAxeHZ2foJr5LCiVhE
	kCBR3GzsFqAGPKI4MnlvzlbynK812G6fQoSJuQNC97gYKfOMRuEVhh6qPyzRb8PYDC5D+Eb3/ZM
	q5KXftIv7MJ9l3HcGjUkER3wLh/cwUNqGrThEczsxmNs+VSLy4yn25oJ/3+V/6dICn3r4h/OAL+
	I6JaFAL9rAocoXlMZ7TuxB41PnQEjQeDtzKCoR8psxoPbwZRuOSg+ZA368HvEBZvrv6rbyx+eKx
	uRf6NvSB44p8/dd3zVs8GOhR3vhdOBMKnrHHh/X1lRUZt3/Zf4Ntr05q/YQ5kAog485PQMgWfaw
	d2yYyzObH5/zf18NxqvE19wZ7YUd5zSqVSWUd4hcogO+SQ7XjTziDigWuvuJ520/lfLBpu
X-Received: by 2002:ac8:5d86:0:b0:535:a5fb:645b with SMTP id d75a77b69052e-55eab5e4ffcmr137792851cf.70.1797276842456;
        Mon, 14 Dec 2026 11:34:02 -0800 (PST)
Received: from fedora (ec2-52-70-167-183.compute-1.amazonaws.com. [52.70.167.183])
        by smtp.gmail.com with ESMTPSA id d75a77b69052e-55f2a4e198esm47996151cf.3.2026.12.14.11.34.02
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 11:34:02 -0800 (PST)
From: Stephen Smalley <stephen.smalley.work@gmail.com>
To: selinux@vger.kernel.org
Cc: Stephen Smalley <stephen.smalley.work@gmail.com>
Subject: [RFC PATCH v2 23/33] checkpolicy: add the type after -self to a neverallow target set
Date: Mon, 14 Dec 2026 14:32:42 -0500
Message-ID: <20261214193253.234257-23-stephen.smalley.work@gmail.com>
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

