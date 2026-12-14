Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.160.171
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797275873;
	b=u7IVpsQX02Y0sBPflQFAGYQw4L/1tOg3R5v2SXxn0eCZVNrGMggACDEOBNqTRCq6DNLh
	 igUO+D/OwvY4LZFP33yNE/9H/paR9YzwGvaJf13PRbGgtwWfYrgl2aa0hT+m7A2aTz0u4
	 /OF5S8wdunzyjYlkqkoIV0LNayeLdqMghmE0xg8uh/1PZgw1D1kzbZdExTlHPJVX/CxZ+
	 5FB7Gd3jVLYc9TxS+vr0z+mfVt6dwvrY7dg6u2zhetwxHJEH7GxquH/okpvg9OwBSZzr5
	 A96scY7Sl3AaxAUMkw6KU+iJarPgMPkkDVH+DipErvCwZkVrGKaSa9SfQC4PQ40KkYw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797275873;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=bayZW5/CRm/rgffNiVMA8ENGOVxVEsX/N+/QGUsJqu4=;
	b=32yXoIMyo9v3JbOx4eQhUeWOgl5kcJwLdbI8kb653SGuSQKWe0MtKZmn4FXZRABSFJHv
	 MVJfltnv4l+rH6ppbiSGi/frEfhF80Xxa341MAovWuLVoX+udeF1bzpmNrH3659fk129z
	 EaLNlKlN3Gq3zrpohbpaqvL7LfBdBB8NpV/GgvdGhWZaSv8cweI0yepwxY83zCzlxONRL
	 mydFVA/c9ETobcOv43CEodsbE1HlKTdC5oLL3Q0SPWFA2qOA2XH+Ds0x3pCGUiwYNB1Mq
	 KfYxJabQi4pMAJosp8R5S64TXdC9s1H6e0nMTx5p+xicQx21Nyyrhv5KTrKVgO4H2kg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=LxO7tSMz;
	arc=none smtp.remote-ip=209.85.160.171
Received: from mail-qt1-f171.google.com (mail-qt1-f171.google.com [209.85.160.171])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B31A0606A322
	for <selinux@vger.kernel.org>; Mon, 14 Dec 2026 19:17:52 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B31A0606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=LxO7tSMz
Received: by mail-qt1-f171.google.com with SMTP id d75a77b69052e-55ece5e9717so4902561cf.1
        for <selinux@vger.kernel.org>; Mon, 14 Dec 2026 11:17:52 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797275872; x=1797880672; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=bayZW5/CRm/rgffNiVMA8ENGOVxVEsX/N+/QGUsJqu4=;
        b=LxO7tSMzQ1zIuignA2QFoqiuRl53vPf02q5bFPFAKDl8jfcb4CQayJPpncfD6mCFDp
         vE1qVcjcOLLRYuJiTGSqvuC5q5y4/jrni6KNGIyTdMHA5s+SMZk9yQCCvcphEMbM8r44
         6+TMQyBh89PmEuChfaSgnnauPhOgu9WVSwtdNgQRURGNaTigXMxg+5Aw/o6PZeY9Fn2F
         VmdIE01DdgoeUUmQjcrFkdzAemJycpp8vyEg6mnPlVTn66CIc/SfHSgkhDSQ9Q5o9+oO
         AjDTMKbmvnBStgP3zjw/ucsYnKt8tvtsnQ9c5IlArYfPkGLp9jlXYNo9Ubc4RsBZop+V
         yZDA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797275872; x=1797880672;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=bayZW5/CRm/rgffNiVMA8ENGOVxVEsX/N+/QGUsJqu4=;
        b=qRM3y+3km6FbbI+NlEXI2lXpS+xNDW3qmIrWUtWCtJV+RnfvcOfA2VtQfrEdeeOeqi
         6r7MP8ShP05XsJI2lBln1rXPErqw/8D7Y5tx6FUkpXIJX9u2yE786bCoXqobIYZgvZTQ
         GsiJkQNnLz02XmIcekAReX3Sb8R3xSagbraFm5pwrbo3mAC4sDisQxuvjYK8cricv51J
         dqpdAaMb4fJh3NcTkbb93Lf7AI2BDMW2/k9YXb+xvF83GpTnDTIULJg9/JTywLBq+km+
         8ZWucX+4DPhq4uNEqP6OLTcGNlevjhwzva3X0sG+mp4DMnI6tPb/MWyGMYMT2nAiwfJE
         vK5w==
X-Gm-Message-State: APuU4Z+MrMEPLFxz29ZU4cfuetoHQz7/XwjEc3ULkG41Fpkm8FUjFcN/
	8a5tnWi9APKw/3z1DSPGcTVNzIOg7riV1Sw3v8pDsr3cSUZfRTeNIag3BD+F73oc
X-Gm-Gg: AZFdTZeEQhhNabC0nSvw/EJ8WESgQZ8tKM26Tb8RoRWYOwgGV/ACAbsu6Z2WjRefs8m
	RmzCq2LQJYG4+Ob6RMMgGJceFATIxfwnVEPxHie0e2L5jl6R/sBIkwhiCw/SZLwdCV4jdi8egI7
	P32ipEJoPVIy5DmAJJ+IWV0jz0pBeQ6sIgcnmFakqeLtmi3QOeFkOibM+iGxhIkS4kUUGi66k9s
	U/lJIxDhOhvj3VT8eE+Trm5yh0rijlcIpPJKcK5JwrCtGZTFlufq5Vxf2tg+gulpGyBnYLmuIVN
	D4aDyePtM0vMYizHVX8X4TWurlNbeh/5BPVbz79WB3WZSymLfl+GZN/LzjIaNW6gyZXgexqmBE1
	uVf7r0fjDzQO0Teo8mFJ9WtY3Uew6z1hw+LVwgnPpN+/my/YL0u/2nTCI6IV3zprhzIozVuLSqD
	dfKg5j0O+hWu80PeL5dnG4kZImr2+8U2fBnqhZ2Uc4ELSUHe5l32IYRGa7uq6Z6MbtBVgCF5rdj
	dXfZWeT0tDtrQxKTSX3x5Mse33+Wag4RXxn+WUaLIm5mxUE+M7Lztyl3bG+4saDqAIeyemeohCE
	bSB2iSlDcrAybJJaLQ7JXtFGsWdkDYQiYQ0Oe0AplIpVMe3AOEWphzEyFq6MkjmAvzF4pDT8eja
	iwXsicsuAwlCkZq1Ab7aOOtaRcDpeD6Fd73l4MWyjhovzJW5Vh1jzi0LtolPUUjv1liFBjWSdIm
	DiCNLkvFNTyocGEuFOk1mTKB/pijaQuEMXU/gHWKVAgclNBj1JSqX0KJdF+jGd4XeXlHC6
X-Received: by 2002:ac8:5d09:0:b0:535:1d5b:a7fa with SMTP id d75a77b69052e-5602fe2f374mr269381cf.14.1797275871663;
        Mon, 14 Dec 2026 11:17:51 -0800 (PST)
Received: from fedora (ec2-52-70-167-183.compute-1.amazonaws.com. [52.70.167.183])
        by smtp.gmail.com with ESMTPSA id d75a77b69052e-55f2fd49a91sm47384401cf.13.2026.12.14.11.17.51
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 11:17:51 -0800 (PST)
From: Stephen Smalley <stephen.smalley.work@gmail.com>
To: selinux@vger.kernel.org
Cc: Stephen Smalley <stephen.smalley.work@gmail.com>
Subject: [RFC PATCH 24/33] checkpolicy: unlink any class that a ~ complement leaves empty
Date: Mon, 14 Dec 2026 14:16:52 -0500
Message-ID: <20261214191702.217800-24-stephen.smalley.work@gmail.com>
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
index 4084eeeed8ba..c77f6bc7576b 100644
--- a/checkpolicy/policy_define.c
+++ b/checkpolicy/policy_define.c
@@ -2862,7 +2862,7 @@ static int define_te_avtab_helper(int which, avrule_t **rule)
 	char *id;
 	class_datum_t *cladatum;
 	perm_datum_t *perdatum = NULL;
-	class_perm_node_t *perms, *tail = NULL, *cur_perms = NULL;
+	class_perm_node_t *perms, *tail = NULL, *cur_perms = NULL, *prev;
 	ebitmap_t tclasses;
 	ebitmap_node_t *node;
 	avrule_t *avrule;
@@ -2959,6 +2959,7 @@ static int define_te_avtab_helper(int which, avrule_t **rule)
 
 	while ((id = queue_remove(id_queue))) {
 		cur_perms = perms;
+		prev = NULL;
 		ebitmap_for_each_positive_bit(&tclasses, node, i) {
 			cladatum = policydbp->class_val_to_struct[i];
 
@@ -2980,7 +2981,9 @@ static int define_te_avtab_helper(int which, avrule_t **rule)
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
@@ -3023,6 +3026,7 @@ static int define_te_avtab_helper(int which, avrule_t **rule)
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

