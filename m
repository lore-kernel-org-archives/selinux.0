Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.222.182
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797365416;
	b=Hg6Zr2jdh9gyKPSyQ1rY4YrU4PdOy2wfFgetCOP4nr0eiN6p1rZnHazi+B0gJzAKw3I7
	 ErX85PGLUQwWQr+KqMSLBc7/mrp2breN4oUvvOmtliAfmxBjA2GpdT7D+aRSZrEy56hns
	 qEnYO/zogxYiuAuNtc8iol2TdG49AZAxCGzwEahtEAKVNI3HUpiAry9wWYA/qy7vVzgkU
	 FptuAMVmR14mD326mmRNZbJ/GE9yX2FE1JJ3oD4qHGLPub9ZVXlD6+1OwgFQT0Gz7HWjq
	 XWSMpkS4505sB2oMCWtSkcfCeSt6GvWG51t0ZKfc6gqjS0V4sc+eMdJcvhDUbiJvLoA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797365416;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=xLSBL5Q8LmxCr0deCYkQQApsh2Fh6Jr69VTEoDazaKk=;
	b=KRbzOaGXjTKVe4vy/w9ilpnZgLvt0cf2QaFGvnLDGaEnKnPC5xF7bR/khdWB+c6b5huy
	 IB12uaHzzXFDNDUiOtzqKOjXSYNmi2d7pCScrPzMX3N+v71ZNcufIjiGBnOosPW3hUSjk
	 rzQlyrfs+6V6nH06PBZ29BLYvksvpVmBgNfiEsDT8FR3TJ6clDyZYz1Zn4zEinwd4elR4
	 XcfwRnwu4APc5sLqrbzw+VEbD2JKTS/JWqevbLFwVwjj0pGIWX/OKzO0XSrac/HUmqt2e
	 j1SBL7CYTtkiB9gMgD/WZOzVJCEvH+mPL0hPh7hsHMLv+eTrNPohWd+6bTXMl9J+O4Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=NyB+uKwg;
	arc=none smtp.remote-ip=209.85.222.182
Received: from mail-qk1-f182.google.com (mail-qk1-f182.google.com [209.85.222.182])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BEED2606A329
	for <selinux@vger.kernel.org>; Tue, 15 Dec 2026 20:10:15 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BEED2606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=NyB+uKwg
Received: by mail-qk1-f182.google.com with SMTP id af79cd13be357-94cb337e59fso106896385a.1
        for <selinux@vger.kernel.org>; Tue, 15 Dec 2026 12:10:15 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797365415; x=1797970215; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=xLSBL5Q8LmxCr0deCYkQQApsh2Fh6Jr69VTEoDazaKk=;
        b=NyB+uKwgEzBoyiWjZD79Un+qbetFaMySiL/rDQNCuoaCwlouVk5aiRlJIwMzzl0sz5
         kGxCitsXqp8S3jkaTdZhHfGsxuSRulGoBTYW56K2VizkMPMXgjt+LXoNO+BTlADW/pI4
         QGXTCaB/KWURxqI5UMRVxD9WvBd/g8AwH/vWzicdROmd9XG3uOb2Abvq7sSDb5haT9fT
         iBKyBaycteuBUFGdTmkSmbFeMyujFPy9Z7jFYBM9sI8FC9AME7eclbCND66lI22K8qbF
         vQO25SGaHg/W2f+sYpy9dQ29AVXcdURtzfmUTKdd3NQlLj05DNIClRV5jPuNb6Z9YRfj
         dcxA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797365415; x=1797970215;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=xLSBL5Q8LmxCr0deCYkQQApsh2Fh6Jr69VTEoDazaKk=;
        b=wGnHbO72JyX6059uJl9t/2QOZMusZuf8CVK8gJ9uoRT443YBA+2F0xHmt3fCmjn6zs
         /pXHf2L9qpyo5zrFE3i5adVNm8oNzQ+u+K8sGt1LZPZLaxqyDYALlmYdP+OTZ5fXN3vU
         5gf47rX1jIsiWi6c3IFEwtkAvHrqZzzx+8VXtweHePplNMhmKOtYx9CNwJClFlscIl1B
         zdcXiRpr5A2FYzYa2mAPqbcS3qBk3qd4hv4IYbDc5Rmb1UhMRokxbOVdZkrbjma3gRHO
         7MzdlOXGXgf7sn/Tj4Ywy7N3tP4brYlPkXVnz6wiQ3gLR1XFSJEFInxrQmo4baXqZtGI
         ci3A==
X-Gm-Message-State: AB4q+uHWT/HrERO+IKlZf/eZKEs/ff5CK8M6rddX2XeZ1o9RFZSlGnlf
	7S3gKYHgiiJHwiH67X4hxyaBJGEwlgdzYWtNizjoILzmPyQn94WobiEQa47N1B3J
X-Gm-Gg: AZFdTZeloVTRjqBK/wkGMUtUoWHEL/Wn/5l2rYi7K49g1kWg61mHWVEXm011jMgUbLQ
	xhlp7ZDXyszG/+tOWMlifL7NOm9qO8PURCfHCh5IneCd+sCgy5PA3hGAt+67KIgNJxrpMlPimi0
	4+ylK6TgufU5DIXxp/e8a56JkByf8VkAyO2o26ziRF1vajH7zhkP3+PGeaB3HOg9VqQixni++Ls
	afvswrZHEnGQuCg/U72BtEwkXJ4UXvTsIN90ntk71qZaLKO+ogjuvmSHYCbcm9WydnA4LENgeFP
	5h6eO1LfraU1VI/HOTQu0sAtdhyD2aT9dHj2dYSsG/ZFxGm7PhfUmIMGIspfMRiHLz9oO1RmdLK
	6FMoB3KnnufpRtNwN5ezqGtL4Zb9l/5QrCqnLbGiau9p7+cyhCpLCfHck9Au6kvXDXCuq3jKVKe
	WRjSEfXJgM95g4/ZUC0dUt2Tj0T9LMDCSQIgN8n/B2b702Sj9v8gpGBXcWIOxkXqFfY/JsjDhrj
	StWekDQ207LaH8/T7h1qTiRXb6m1Tg3iWIL2DWY6tH8jkM6NJ3nBTGA8ri6hYo/XsMmyT8CPz+4
	zYP8ZPMoqdjdl/zVz8C5eni5quOHJyS9s8M6kPnOdXcObvuzNacVA0yOw45fsGGgYbGzS1/N3IX
	x5RcxXEA4roKWZeQF9582tVRzRXIV6vAdSq7WuC7LLV9J9anJk1+sUysxXKjfDvKrZsHBPJCUhA
	z+RGi7fI1u+Jf8nqiC6F473A5fMLUHf3MGJB04bNAa1VD1ftC+Wfvh3TvFiEtLoiiKycE/
X-Received: by 2002:a05:620a:458a:b0:945:e177:895b with SMTP id af79cd13be357-94d45e067c5mr54798885a.7.1797365414780;
        Tue, 15 Dec 2026 12:10:14 -0800 (PST)
Received: from fedora (ec2-52-70-167-183.compute-1.amazonaws.com. [52.70.167.183])
        by smtp.gmail.com with ESMTPSA id af79cd13be357-94d3f26c51csm23112685a.36.2026.12.15.12.10.14
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 12:10:14 -0800 (PST)
From: Stephen Smalley <stephen.smalley.work@gmail.com>
To: selinux@vger.kernel.org
Cc: plautrba@redhat.com,
	omosnacek@gmail.com,
	jason@perfinion.com,
	jwcart2@gmail.com,
	cathy.hu@suse.com,
	Stephen Smalley <stephen.smalley.work@gmail.com>
Subject: [PATCH v3 33/42] checkpolicy: unlink any class that a ~ complement leaves empty
Date: Tue, 15 Dec 2026 15:09:28 -0500
Message-ID: <20261215200938.397364-33-stephen.smalley.work@gmail.com>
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

define_te_avtab_helper() builds one class_perm_node per class of an
access vector rule. When a "~" permission set selects no permission of
a class, the node of that class is freed, but it is only unlinked when
it is the head of the list. In any other position the preceding node
keeps pointing at the freed node, which is read again when the rule is
expanded or written to a module, and freed again by avrule_destroy():

    class file { read write getattr }
    class lnk_file { read }
    class dir { read search }
    allow app_t self:{ file lnk_file dir } ~read;

checkpolicy and checkmodule crash on such a rule, or fail the
new_perm->tclass assertion of copy_neverallow() if it is a neverallow
rule.

Remember the last node that was kept and unlink through it, so that
the rule is left with the classes that still have permissions.

Add a regression test that compiles allow, auditallow, dontaudit,
neverallow and conditional allow rules with the emptied classes at the
head, in the middle and at the tail of the class list, and compares
the result with the same rules spelled out.

Reference: ANT-2026-FMXXRKX0
Fixes: 00728e12d4a7 ("checkpolicy: only set declared permission bits for wildcards")
Signed-off-by: Stephen Smalley <stephen.smalley.work@gmail.com>
---
 checkpolicy/Makefile                       |   1 +
 checkpolicy/policy_define.c                |   8 +-
 checkpolicy/tests/test_empty_complement.sh | 131 +++++++++++++++++++++
 3 files changed, 138 insertions(+), 2 deletions(-)
 create mode 100644 checkpolicy/tests/test_empty_complement.sh

diff --git a/checkpolicy/Makefile b/checkpolicy/Makefile
index 5d8a34b41aac..8583b354a59c 100644
--- a/checkpolicy/Makefile
+++ b/checkpolicy/Makefile
@@ -61,6 +61,7 @@ test: checkpolicy checkmodule tests/test-type-enabled
 	sh ./tests/test_require_alias.sh
 	sh ./tests/test_negative_typeset.sh
 	sh ./tests/test_neverallow_notself.sh
+	sh ./tests/test_empty_complement.sh
 
 tests/test-type-enabled: tests/test_type_enabled.c $(LIBSEPOLA)
 	$(CC) $(CPPFLAGS) $(CFLAGS) -o $@ $^ $(LDFLAGS) $(LDLIBS_LIBSEPOLA)
diff --git a/checkpolicy/policy_define.c b/checkpolicy/policy_define.c
index 0f2e471e3405..b2a9cc50448c 100644
--- a/checkpolicy/policy_define.c
+++ b/checkpolicy/policy_define.c
@@ -2864,7 +2864,7 @@ static int define_te_avtab_helper(int which, avrule_t **rule)
 	char *id;
 	class_datum_t *cladatum;
 	perm_datum_t *perdatum = NULL;
-	class_perm_node_t *perms, *tail = NULL, *cur_perms = NULL;
+	class_perm_node_t *perms, *tail = NULL, *cur_perms = NULL, *prev;
 	ebitmap_t tclasses;
 	ebitmap_node_t *node;
 	avrule_t *avrule;
@@ -2961,6 +2961,7 @@ static int define_te_avtab_helper(int which, avrule_t **rule)
 
 	while ((id = queue_remove(id_queue))) {
 		cur_perms = perms;
+		prev = NULL;
 		ebitmap_for_each_positive_bit(&tclasses, node, i) {
 			cladatum = policydbp->class_val_to_struct[i];
 
@@ -2982,7 +2983,9 @@ static int define_te_avtab_helper(int which, avrule_t **rule)
 				if (cur_perms->data == 0) {
 					class_perm_node_t *tmp = cur_perms;
 					yywarn("omitting avrule with no permission set");
-					if (perms == cur_perms)
+					if (prev)
+						prev->next = cur_perms->next;
+					else
 						perms = cur_perms->next;
 					cur_perms = cur_perms->next;
 					free(tmp);
@@ -3025,6 +3028,7 @@ static int define_te_avtab_helper(int which, avrule_t **rule)
 						   << (perdatum->s.value - 1);
 			}
 next:
+			prev = cur_perms;
 			cur_perms = cur_perms->next;
 		}
 
diff --git a/checkpolicy/tests/test_empty_complement.sh b/checkpolicy/tests/test_empty_complement.sh
new file mode 100644
index 000000000000..08f979158b83
--- /dev/null
+++ b/checkpolicy/tests/test_empty_complement.sh
@@ -0,0 +1,131 @@
+#!/bin/sh
+#
+# A "~" permission set that selects no permission of a class drops that
+# class from an access vector rule.  Check that the remaining classes of
+# the rule are kept, whatever the position of the dropped classes.
+#
+set -eu
+
+BASEDIR=$(CDPATH= cd -- "$(dirname -- "$0")" && pwd)
+CHECKPOLICY=${CHECKPOLICY:-"${BASEDIR}/../checkpolicy"}
+CHECKMODULE=${CHECKMODULE:-"${BASEDIR}/../checkmodule"}
+OUTDIR=$(mktemp -d "${TMPDIR:-/tmp}/empty-complement.XXXXXX")
+trap 'rm -rf "$OUTDIR"' EXIT HUP INT TERM
+
+# "~read" is empty for one_a, one_b, one_c and one_d, "write" for two and
+# "search" for three.  Rules list their classes in declaration order.
+cat > "$OUTDIR/prefix" <<'EOF'
+class one_a
+class two
+class one_b
+class one_c
+class three
+class one_d
+sid kernel
+class one_a { read }
+class two { read write }
+class one_b { read }
+class one_c { read }
+class three { read search }
+class one_d { read }
+type test_t;
+bool test_b false;
+allow test_t self:two read;
+EOF
+cat > "$OUTDIR/suffix" <<'EOF'
+role test_r;
+role test_r types test_t;
+user test_u roles test_r;
+sid kernel test_u:test_r:test_t
+EOF
+
+# write_policy FILE STATEMENT...
+write_policy() {
+    file=$1
+    shift
+    {
+        cat "$OUTDIR/prefix"
+        printf '%s\n' "$@"
+        cat "$OUTDIR/suffix"
+    } > "$file"
+}
+
+# run COMMAND...: fail with the command's messages unless it succeeds
+run() {
+    if ! "$@" > "$OUTDIR/log" 2>&1; then
+        cat "$OUTDIR/log" >&2
+        printf 'FAIL: %s\n' "$*" >&2
+        exit 1
+    fi
+}
+
+count=0
+for position in head middle tail adjacent several all; do
+    kept='two three'
+    case $position in
+        head) classes='one_a two three' ;;
+        middle) classes='two one_b three' ;;
+        tail) classes='two three one_d' ;;
+        adjacent) classes='two one_b one_c three' ;;
+        several) classes='one_a two one_b one_c three one_d' ;;
+        all) classes='one_a one_b one_c one_d'; kept='' ;;
+    esac
+    for kind in allow auditallow dontaudit neverallow conditional; do
+        # A conditional whose only rule is dropped is kept, empty: skip it.
+        if [ "$kind" = conditional ] && [ -z "$kept" ]; then
+            continue
+        fi
+        case $kind in
+            conditional) keyword=allow ;;
+            *) keyword=$kind ;;
+        esac
+        rule="$keyword test_t self:{ $classes } ~read;"
+        expected=
+        for class in $kept; do
+            case $class in
+                two) perm=write ;;
+                three) perm=search ;;
+            esac
+            expected="$expected $keyword test_t self:$class $perm;"
+        done
+        if [ "$kind" = conditional ]; then
+            rule="if (test_b) { $rule }"
+            expected="if (test_b) { $expected }"
+        fi
+        write_policy "$OUTDIR/input.conf" "$rule"
+        write_policy "$OUTDIR/expected.conf" "$expected"
+
+        # Kernel policy: the same rules as when they are spelled out.
+        for policy in input expected; do
+            run "$CHECKPOLICY" -o "$OUTDIR/$policy.bin" "$OUTDIR/$policy.conf"
+            run "$CHECKPOLICY" -b -F -o "$OUTDIR/$policy.out" \
+                "$OUTDIR/$policy.bin"
+        done
+        diff -u "$OUTDIR/expected.out" "$OUTDIR/input.out"
+
+        # Base module: likewise, in no particular order.
+        for policy in input expected; do
+            run "$CHECKMODULE" -o "$OUTDIR/$policy.mod" "$OUTDIR/$policy.conf"
+            run "$CHECKMODULE" -b -C -o "$OUTDIR/$policy.cil" \
+                "$OUTDIR/$policy.mod"
+            sort "$OUTDIR/$policy.cil" > "$OUTDIR/$policy.sorted"
+        done
+        diff -u "$OUTDIR/expected.sorted" "$OUTDIR/input.sorted"
+
+        # A neverallow rule still covers the classes that are left.
+        if [ "$kind" = neverallow ] && [ -n "$kept" ]; then
+            write_policy "$OUTDIR/violation.conf" "$rule" \
+                'allow test_t self:three search;'
+            if "$CHECKPOLICY" -o "$OUTDIR/violation.bin" \
+                "$OUTDIR/violation.conf" > "$OUTDIR/log" 2>&1 ||
+                ! grep -q 'neverallow .* violated by allow test_t test_t:three' \
+                    "$OUTDIR/log"; then
+                cat "$OUTDIR/log" >&2
+                printf 'FAIL: neverallow not enforced: %s\n' "$rule" >&2
+                exit 1
+            fi
+        fi
+        count=$((count + 1))
+    done
+done
+printf 'PASS %s empty-complement compiler cases\n' "$count"
-- 
2.56.1

