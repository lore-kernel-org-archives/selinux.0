Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.222.169
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798492102;
	b=grt7YIKspQNfkTbA/ZS4td768dyLYbiJIxvPOfk7j8+5qFoKR7Xs/KemJnYA3Id0Nqiw
	 ZnH7NtFgsA3ZlnCCteBbREuS0GCYE+NeotfzM4y6AWIohI4pZUGo/F3PxQkeak/6Dd0Vk
	 abrgewv98wk5jwXQdRf0J608BGJuBeiL+MvJGWOiGtyMG0OI1IYe40VU90Y4k9KgvMPUN
	 XAxjTPBoyPoj/t8lq1sGBhy5iMsY021GN45oR53KSn665iaJ6ppQOEkP0r0sxo0+/5iGT
	 1mzA0tZ1hjJSjq03cYetsL0xMmBSRKWc8rte7bAqPa65eoofqZcsK+UIx3YIkaZ+jeg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798492102;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=BW9i062cbuWe3ap3ry3ic6DWvtCQMJuItrTNrZEVltA=;
	b=U1ArCA7F5QNoVoLApEtjjfu0AzXB8BdtwD3+Ntb/ffXnThEZJmrw1GM/kOFBDovSuFc3
	 V21/cdZf0MlRh92aM90b+kcJKVf9y7gwgugxG0SVS6MJ4waLpGIgzRfIFJDpawihb0fhK
	 WTc/2y2tvr0wFYWVzwjdj0XBuw6sVyoRWiOvM2cOQDUbeXbfC038MgK9SoTorclsvJzDA
	 Yrf+muRMuaAzkrG/ZMZYnKewvAH0/Zm3PRs9WaqpC00hmEC7y7rz7o0ePpRDQ2V7Qq6Yj
	 DdnsiWTwXskE4MFPtmTOduRawGbbjEifaAmC/5fdsrNJQBR8uPMUxU2PUtWeuCRuUUw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=sjciX4uR;
	arc=none smtp.remote-ip=209.85.222.169
Received: from mail-qk1-f169.google.com (mail-qk1-f169.google.com [209.85.222.169])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9BE00606A69D
	for <selinux@vger.kernel.org>; Mon, 28 Dec 2026 21:08:21 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9BE00606A69D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=sjciX4uR
Received: by mail-qk1-f169.google.com with SMTP id af79cd13be357-94c71ef500aso457374385a.2
        for <selinux@vger.kernel.org>; Mon, 28 Dec 2026 13:08:21 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798492101; x=1799096901; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=BW9i062cbuWe3ap3ry3ic6DWvtCQMJuItrTNrZEVltA=;
        b=sjciX4uRNcJBcq+9epgPM1JlVLLowv50/4n/efQ3yl8zJYiY0QP+ShHXvyHxta73fh
         3L4JyxsjeTHP1FdVQ1csaWhY7DaUip1BL0K2Bv3Vr5Fg+Udkc+jod/43lAeXBR8XWrLW
         wbDT3vWlkW43uL8w5IasiV7yfHC/Z8O8fZ7LsiFQh8+AkAxSOzsYN7nEFAzz1J3y/3zz
         YUoOm9No1yX1kYBDh0BNqsvadfRPX+cDTllbFnU3ePIZquk1wpdUdaKIooFQ0g3XproV
         SvJ0hQPT8YZ5fkSLAASz/K3dQKztFBlUVhWTXCz6H8yvc0h/nfO3tl6sqFJiJsziB2ou
         8JFw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798492101; x=1799096901;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=BW9i062cbuWe3ap3ry3ic6DWvtCQMJuItrTNrZEVltA=;
        b=TkJv8CKoKyWKRy392r8+oAEitd5VJlf8JbZ+WDClgAATsSMSRrLTljB0DpKLrGE7a5
         mbJpzSTvJnkzFzd8VGt3qx//iz1uRjnDBug7HQZwZKG9KSY+kBZrg7Xbc+RFFCWnFNAS
         cke1GINVq925HHpmh7vfZu5yU6O3qlZVnGmwkSMB54buWW7zIMeX4j1TkyR9bk6cjyQW
         40qv8tRdQEWJjClCHYn6g2n3OXHVGd+jfRr6vhX58NS6tkGp9zwQCSdMKZzRh196/XYm
         ftPMeXpBB5yb+GYg34SK3JURdpiAjscJf7RzxDEYoQDLmH70n/0ynb59LIHXS+xX8Efb
         g3qQ==
X-Gm-Message-State: AB4q+uFvGxvgXoRZIzKh0Dl9unze9wUFFED9I/qYrLIZ/7MDA6t0+WYx
	K++pbbKBEx0+UgiLd59aWUr0FPOdfNm5dXXkIzde/VS5p08b8siw+sLmGr9tH4kr
X-Gm-Gg: AZFdTZd4IJRtFhnIT77O0lTTFIsFljxkYq2vtNA3ZGbQFc8yrhFm8PwXpvWG0uSayjN
	1w/Sg1c9AaBwt60zmE4hQHQuPuA5/kCcOYTx0sK8JbHo0OjiO1/ojPpMgAi9URqunT12AXNamxj
	VbjcbEoxr78Jq91WW+j9IaFhPeSeKLmj9IZh7JtGxuLlPAPoALBaTB+m4qt7hL6pCmKH/qKC0ZV
	W40f8RRTxEfzmSpDjePBW+oyQNarYjnT7K6BJ7uQFcG5wH/siwZFHnOPfP2uXD5NHGEn3nxMkxl
	jvfwipbmUhO0rTpsmRV0w+EFJMXZhltwpOe5wxYrEBRx4a8tOFCfUEpOgFD8W0i68/CKME+GSp5
	rPkVF8hKqHeMFKI8tZpVvbwB/IAzDzQBA+cfViT3alyrthV42y4Q+RKnFe20ReHu2RxrjF0AdLK
	KfS8iQ2kosu9I11wdflAeyfRBoKovFGfIdZWmG4mVyU0KGyW6UgzLecFuYm3djoAGvqfqkwYFlW
	NfJrC5zwfjU1QWNPdCKvLuOB5ernHUkTQnfOeiqo2x71caNWJiYAp4nOdKiUbytJ87zudcYsMG+
	ALM/Cg9EqmEB1nTIx0x3SskLX8ke4+SlULtiMeCdRFHtXQNvwKSgbrnFhiwro7wz0ZWdWyMN3pW
	orvh67VMO9UmRltEKCuApXOXC5DtnITKM2Qq56WVytodS7KuywJaoHnm2ziZ9Sr4KRxjRl7L03Y
	ZiOMZl/Qv6mZ06FlAdC+BctyA/0fyHg0b9RUUydtjwUyoUfcoXuHcc9zk0qjtcVdHABlaH
X-Received: by 2002:a05:620a:440c:b0:94c:96be:5ae7 with SMTP id af79cd13be357-9562d278eaemr3691735485a.15.1798492100621;
        Mon, 28 Dec 2026 13:08:20 -0800 (PST)
Received: from fedora (ec2-52-70-167-183.compute-1.amazonaws.com. [52.70.167.183])
        by smtp.gmail.com with ESMTPSA id af79cd13be357-951df9f7de6sm2206175685a.26.2026.12.28.13.08.20
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 28 Dec 2026 13:08:20 -0800 (PST)
From: Stephen Smalley <stephen.smalley.work@gmail.com>
To: selinux@vger.kernel.org
Cc: plautrba@redhat.com,
	omosnacek@gmail.com,
	jason@perfinion.com,
	jwcart2@gmail.com,
	cathy.hu@suse.com,
	Stephen Smalley <stephen.smalley.work@gmail.com>
Subject: [PATCH 118/423] checkpolicy: accept a named transition for self and the source type
Date: Mon, 28 Dec 2026 16:01:09 -0500
Message-ID: <20261228210648.3758819-118-stephen.smalley.work@gmail.com>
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

A type_transition rule with a file name is refused as a duplicate of
itself when its targets hold self and also the source type, by name
or through an attribute:

    type user_t, userdomain;
    type_transition user_t { self userdomain }:dir user_tmp_t "scratch";

    duplicate filename transition for: filename_trans scratch
    user_t user_t:dir

The rule is accepted without the file name, and with self alone.

define_filename_trans() inserts the transition for each target type
and then once more for self, which is the same pair when the source
type is one of the targets.  Skip the insertion for self then.  A
pair that a second rule repeats is still reported.

Fixes: 9e096e6ef0a8 ("libsepol,checkpolicy: add support for self keyword in type transitions")
Reference: ANT-2026-ZNN8W0PE
Signed-off-by: Stephen Smalley <stephen.smalley.work@gmail.com>
---
 checkpolicy/Makefile                          |  1 +
 checkpolicy/policy_define.c                   |  3 +-
 checkpolicy/tests/test_filename_trans_self.sh | 91 +++++++++++++++++++
 3 files changed, 94 insertions(+), 1 deletion(-)
 create mode 100644 checkpolicy/tests/test_filename_trans_self.sh

diff --git a/checkpolicy/Makefile b/checkpolicy/Makefile
index b64e07b80278..444bf7b57cfc 100644
--- a/checkpolicy/Makefile
+++ b/checkpolicy/Makefile
@@ -68,6 +68,7 @@ test: checkpolicy checkmodule tests/test-type-enabled
 	sh ./tests/test_typebounds_alias.sh
 	sh ./tests/test_nested_attributes.sh
 	sh ./tests/test_user_optional_range.sh
+	sh ./tests/test_filename_trans_self.sh
 
 tests/test-type-enabled: tests/test_type_enabled.c $(LIBSEPOLA)
 	$(CC) $(CPPFLAGS) $(CFLAGS) -o $@ $^ $(LDFLAGS) $(LDLIBS_LIBSEPOLA)
diff --git a/checkpolicy/policy_define.c b/checkpolicy/policy_define.c
index 416b95c79923..0b99a17d217b 100644
--- a/checkpolicy/policy_define.c
+++ b/checkpolicy/policy_define.c
@@ -3770,7 +3770,8 @@ int define_filename_trans(void)
 					goto bad;
 				}
 			}
-			if (self) {
+			/* self may repeat a pair already covered by ttypes */
+			if (self && !ebitmap_get_bit(&e_ttypes, s)) {
 				rc = policydb_filetrans_insert(policydbp, s + 1,
 							       s + 1, c + 1,
 							       name, NULL,
diff --git a/checkpolicy/tests/test_filename_trans_self.sh b/checkpolicy/tests/test_filename_trans_self.sh
new file mode 100644
index 000000000000..82a1058ed27f
--- /dev/null
+++ b/checkpolicy/tests/test_filename_trans_self.sh
@@ -0,0 +1,91 @@
+#!/bin/sh
+#
+# Named type_transition rules whose target set holds self together with
+# the source type, directly or through an attribute.
+#
+set -eu
+
+BASEDIR=$(CDPATH= cd -- "$(dirname -- "$0")" && pwd)
+CHECKPOLICY=${CHECKPOLICY:-"${BASEDIR}/../checkpolicy"}
+CHECKMODULE=${CHECKMODULE:-"${BASEDIR}/../checkmodule"}
+OUTDIR=$(mktemp -d "${TMPDIR:-/tmp}/filename-trans-self.XXXXXX")
+trap 'rm -rf "$OUTDIR"' EXIT HUP INT TERM
+
+# write_conf FILE RULE...
+write_conf() {
+    conf=$1
+    shift
+    {
+        printf '%s\n' 'class dir' 'sid kernel' 'class dir { read add_name }' \
+            'attribute userdomain;' \
+            'type user_t, userdomain;' \
+            'type staff_t, userdomain;' \
+            'type user_tmp_t;' \
+            'type staff_tmp_t;' \
+            'allow userdomain self:dir { read add_name };'
+        printf '%s\n' "$@"
+        printf '%s\n' 'role r;' \
+            'role r types { user_t staff_t user_tmp_t staff_tmp_t };' \
+            'user u roles r;' 'sid kernel u:r:user_t'
+    } > "$conf"
+}
+
+count=0
+
+# Each pair holds a rule using self and the same rule with self expanded
+# by hand; both must compile to the same kernel policy.
+while IFS='|' read -r with_self expanded; do
+    write_conf "$OUTDIR/self.conf" "$with_self"
+    write_conf "$OUTDIR/expanded.conf" "$expanded"
+    "$CHECKPOLICY" -o "$OUTDIR/self.bin" "$OUTDIR/self.conf"
+    "$CHECKPOLICY" -o "$OUTDIR/expanded.bin" "$OUTDIR/expanded.conf"
+    "$CHECKPOLICY" -b -F -o "$OUTDIR/self.out" "$OUTDIR/self.bin"
+    "$CHECKPOLICY" -b -F -o "$OUTDIR/expanded.out" "$OUTDIR/expanded.bin"
+    diff -u "$OUTDIR/expanded.out" "$OUTDIR/self.out"
+    grep -q '^type_transition user_t user_t:dir user_tmp_t "scratch";$' "$OUTDIR/self.out"
+    count=$((count + 1))
+done <<'EOF'
+type_transition user_t self:dir user_tmp_t "scratch";|type_transition user_t user_t:dir user_tmp_t "scratch";
+type_transition user_t { self user_t }:dir user_tmp_t "scratch";|type_transition user_t user_t:dir user_tmp_t "scratch";
+type_transition user_t { user_t self }:dir user_tmp_t "scratch";|type_transition user_t user_t:dir user_tmp_t "scratch";
+type_transition user_t { self staff_t }:dir user_tmp_t "scratch";|type_transition user_t { user_t staff_t }:dir user_tmp_t "scratch";
+type_transition user_t { self userdomain }:dir user_tmp_t "scratch";|type_transition user_t userdomain:dir user_tmp_t "scratch";
+type_transition userdomain { self userdomain }:dir user_tmp_t "scratch";|type_transition userdomain userdomain:dir user_tmp_t "scratch";
+type_transition userdomain { self user_t }:dir user_tmp_t "scratch";|type_transition user_t user_t:dir user_tmp_t "scratch"; type_transition staff_t { user_t staff_t }:dir user_tmp_t "scratch";
+EOF
+
+# The module compiler runs the same check.
+cat > "$OUTDIR/self_mod.te" <<'EOF'
+module self_mod 1.0;
+require { class dir { read add_name }; }
+attribute userdomain;
+type user_t, userdomain;
+type staff_t, userdomain;
+type user_tmp_t;
+type_transition user_t { self userdomain }:dir user_tmp_t "scratch";
+EOF
+"$CHECKMODULE" -m -o "$OUTDIR/self_mod.mod" "$OUTDIR/self_mod.te"
+count=$((count + 1))
+
+# A pair that a second rule repeats is still a duplicate, whichever of
+# the two rules reaches it through self.
+while IFS='|' read -r first second; do
+    write_conf "$OUTDIR/dup.conf" "$first" "$second"
+    if "$CHECKPOLICY" -o "$OUTDIR/dup.bin" "$OUTDIR/dup.conf" 2> "$OUTDIR/dup.err"; then
+        echo "unexpected duplicate filename transition acceptance: $first $second" >&2
+        exit 1
+    fi
+    if ! grep -q 'duplicate filename transition for: filename_trans scratch user_t user_t:dir' "$OUTDIR/dup.err"; then
+        echo "unexpected error for: $first $second" >&2
+        cat "$OUTDIR/dup.err" >&2
+        exit 1
+    fi
+    count=$((count + 1))
+done <<'EOF'
+type_transition user_t { self userdomain }:dir user_tmp_t "scratch";|type_transition user_t user_t:dir user_tmp_t "scratch";
+type_transition user_t { self userdomain }:dir user_tmp_t "scratch";|type_transition user_t self:dir staff_tmp_t "scratch";
+type_transition user_t user_t:dir user_tmp_t "scratch";|type_transition user_t { self userdomain }:dir user_tmp_t "scratch";
+type_transition user_t self:dir user_tmp_t "scratch";|type_transition userdomain { self staff_t }:dir user_tmp_t "scratch";
+EOF
+
+printf 'PASS %s filename transition self cases\n' "$count"
-- 
2.56.1

