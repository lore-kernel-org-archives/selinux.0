Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.160.180
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797276844;
	b=OrMJVS3nuq14hNnLH3jU2kGBsrQJTSsTgzvgbnCYC1Be7YbXwbjTHaIcXOVay1fZ99eS
	 dCgcjBBUNhO7yjMkb5VnvmJ8952AsFuOnfT0+VFwPd6brJCMgDfKr0IglQQJWee9IKo4y
	 hmKpyPqG20mL0lGGtrTtHyXuVtBZEykgueiQsIq5dAyN24CfqHdctOj+mU77plSB0RaN/
	 w1YKC4Pk3PU41LEAwqe671I2d2x0QnG0jxhAXs6h92VYUrennwSjJxXdPt1nizwBddkTM
	 qKCkcUDUryZ/s0IFsDgizNWIwhKsp8TuDgD/pVMwPt6oDiJD2ng5iwFJejL35dzfK2w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797276844;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=bayZW5/CRm/rgffNiVMA8ENGOVxVEsX/N+/QGUsJqu4=;
	b=PpAqP24lqc39XYb1TuTYNG2SwgkOC0Uxc1SeufnOHBotxup066WvX8vQflDMGYPgKMon
	 DN0F8Pg3w6y9ZclYCrTaJ4DY7Qz3RIloDrGDCGz7ni0lCr5TWcr8sOOdip91/HQICoZ22
	 6N8fTyFkUHmXiRF+0xsYS2nt8aDO7OjiiJorTm9CbaV2rAf/i5cGWB8Y67vXmfsMl07Zt
	 wt1lkSEVIKMBjZHWLZnq/tmP7DuwCaVIDIapflBnkTNyF/UNPChzohc8wlie6VdI+rhGJ
	 5ypeb235M8hQHpRHjREC55a8AhUP/nv7QN4/Q7r0Hp5F3gOgYqyjkkXzJYkgBhX2apw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=CdiJAyn2;
	arc=none smtp.remote-ip=209.85.160.180
Received: from mail-qt1-f180.google.com (mail-qt1-f180.google.com [209.85.160.180])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DF3CF606A31D
	for <selinux@vger.kernel.org>; Mon, 14 Dec 2026 19:34:03 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DF3CF606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=CdiJAyn2
Received: by mail-qt1-f180.google.com with SMTP id d75a77b69052e-55e31e33b00so33810221cf.1
        for <selinux@vger.kernel.org>; Mon, 14 Dec 2026 11:34:03 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797276843; x=1797881643; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=bayZW5/CRm/rgffNiVMA8ENGOVxVEsX/N+/QGUsJqu4=;
        b=CdiJAyn2VMq0oX5ATLjA5XHERChQ4a42RNNO8jW19K1W5X2nxmho/HG15dlszDuAeD
         KkC0/ufr/uaGtJNs7Xwg3eeerAlrt2R2LbwXBW2jrp95ynhvI9BgaM67JPOSHSkGDgfh
         uVuiU5K8Fa+3L6Hcr3xuvVwq8KK/qOcGAbjH0iXAfLoi/p+CthPn1gmRAdYPraiN1Bsa
         T0O1Koijdqnylocr4Sx9TwsNSkWa7DcPxnDuGEUQqNoHPJ+OPAR4sva6sJHNk8J9kK1r
         gvygnHEb6qLEqdUZ5T7m5seEwoX8V2kg1s6H5lf50VJ+99InZAZgAq6RisOTfQTGPdDS
         KUJQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797276843; x=1797881643;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=bayZW5/CRm/rgffNiVMA8ENGOVxVEsX/N+/QGUsJqu4=;
        b=mVZ8f3cM8wCetyIMvBuE0HTROPpcrUdBXSAs5BDqw6LvTsADuwCNRqfWJlWUF+rf9a
         yt2/ag4drmgCRAI8QnxlfkmxYEkkSDNIsj8fIAA/7SJmBoQnQ9hLnVmIxLmqMWbv1H6X
         VbU+8p3KXPetsYHPvCZPWuP4OmQ9uFh9hGzzrmsuqsDiR9YMBbs+h13eXkzBVZlRBIXB
         6ASTM7GzR9cM0RW3nm0kHj+c8zqgllyo42wSl24DiwV39zDMqq6O1cNCjdbKI4kZIfvX
         30jEzh218Gv6sGkKf6N8FNpbzfang/FuG+nXjN4fcHnuGDEDAaAze7eQ24wTXxn2TwZb
         CZug==
X-Gm-Message-State: APuU4Z9npfey2gJrCFzR94DuvFb9x0o1D8fTyOtPMk6mqWAy60XPkCIa
	KJfHBQjarz15akfqTp1eRNlyf1X/+dNIZr0QK5Afxvp44lZviIqy1bJD28D0WnQB
X-Gm-Gg: AZFdTZf+vYMt4Ds4HEwThCR+lxs26xovjcjFFoKy+Kqy5prFDGjhSSIj6bHUsobY/F7
	4unRON6Iq3Y0An/4oOiLBood/49AC1qTZMDmmRr+ytFXKnH3HlzdQfsUv5rr2RAtuRjP5zxUZMW
	9LNK67wNI6azvK7Mr5d+aBzKaYDXVSPtNGiRWH2zr61AA7xyfJNiOlJMFJh9h2ReW7JocWfyO4p
	/NZyB8Aki8r1/IIAbpJtCZptsCbwcf+NHb0RV75vC/wVgXAAANuA04Hcoc/udtS0rLXKtOUgmtt
	VBHR3XYpOWevrxOf/gU5+CGEijQPRebO2KDQ9v86qSw4pD6MyxuRv+RsOqQ6MLb67uw0NTYAuqg
	I9L6kpC0JOebemXYnuQeKEbGUTyoF8yLERxL/QFJraqcGus3p84YS/9qILcfBr+eTz7cDV+uff7
	7njsjPCvFk79wt2d0whiRRCTBg4YHwrAVZYQMB2rYycWm7VKqTRXy5yJUoIfZXImrjOW0BwjxNa
	lf8SQ018+97A8o8D7djyaYaDd2dw7Z/ZV481/TWR5VOvi28zWxj9+uV241Oo4tPVdMLk/08yeEl
	CoorgGF3yP+dJNV8P3Li/6QRJVjU0YkJr0JzGwZGPck23z3olt7+AJbC/5n1OrvhT26qJMvvMHY
	rw4+Q2k5xwxu4TQcM3uRT2aftysdSU5/R4Np2qJQCoB797YUV/B/FsBZlLl671lcX/6AAitUvjc
	QvLIubtKuz6kp5ePKbH3CgfebiBuudmfwA2gWZ1THz1UAwXzIlPmA0oQuI0d0aQagTHwJ9
X-Received: by 2002:a05:622a:298c:b0:55e:b02a:12b5 with SMTP id d75a77b69052e-5602fe409d2mr915801cf.46.1797276842973;
        Mon, 14 Dec 2026 11:34:02 -0800 (PST)
Received: from fedora (ec2-52-70-167-183.compute-1.amazonaws.com. [52.70.167.183])
        by smtp.gmail.com with ESMTPSA id d75a77b69052e-55f2a4e198esm47996151cf.3.2026.12.14.11.34.02
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 11:34:02 -0800 (PST)
From: Stephen Smalley <stephen.smalley.work@gmail.com>
To: selinux@vger.kernel.org
Cc: Stephen Smalley <stephen.smalley.work@gmail.com>
Subject: [RFC PATCH v2 24/33] checkpolicy: unlink any class that a ~ complement leaves empty
Date: Mon, 14 Dec 2026 14:32:43 -0500
Message-ID: <20261214193253.234257-24-stephen.smalley.work@gmail.com>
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

