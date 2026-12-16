Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.160.174
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797437745;
	b=bJhyNRC6nLsOmEMklcW3lcKfyloOGy+IBSwEWdwtWxxCVRqyKhPZE1J1bh/pVRQF2/c/
	 M+ye1aDaYdze8t4V0Y76ipfKamxX4/md5L585eRMbf7SBta69UJf90TuesINBf5xvImJo
	 UAV9wNA/RW8o+2G9onnJPnb3XdprksMrL8Ws64w9hXzv6G2h93HXF6xpqovKtpcvH+Yl+
	 Fuv7H4cM2dWXwrW6mRJtVjRblH6Rxovv6sKtu0xdF/3WUjZYaCHyADIG5M5YqtFcYRf8u
	 z15t90iI/A0Wp1Tx0Rtuz9ww5nLk4ZORe6hEfDhmuLMsCew5OS849o0CnZUUVZUs5eg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797437745;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=xLSBL5Q8LmxCr0deCYkQQApsh2Fh6Jr69VTEoDazaKk=;
	b=g+btva9+At1kVUaUiXLc+ao8PFDjnWarm8QMWwunlriJAg3fTXJvyPfTeA0P2ROgaFpJ
	 QSk5ZBrQ2gXRAHfBMTsc6vIGPBPJQ/VdNY7VNVqJAHx9cZfj6CG3WLA+jiHo1CZtPPsd5
	 WdPDKwBnvGI0bo0mmMKy4R0E2aJuKwez/2CyNandthtO+/gDnT8FduMTfyP3zu/5S6Fjl
	 gKgeUOAHwZu59BlchEn+FwxULOtvS5l7Vlm6AqejWDxEw8/UrbbFvREdZ+sxNhBh5vGUC
	 vdbka6X7VYaG3b80z7uVDSHRCwg+ohJe8e/r5cCcc8I32ciT9HuKzQYbsIZjJopdsXg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=tAq2P+ha;
	arc=none smtp.remote-ip=209.85.160.174
Received: from mail-qt1-f174.google.com (mail-qt1-f174.google.com [209.85.160.174])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 30C70606A320
	for <selinux@vger.kernel.org>; Wed, 16 Dec 2026 16:15:45 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 30C70606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=tAq2P+ha
Received: by mail-qt1-f174.google.com with SMTP id d75a77b69052e-5430f70c827so19806671cf.2
        for <selinux@vger.kernel.org>; Wed, 16 Dec 2026 08:15:45 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797437744; x=1798042544; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=xLSBL5Q8LmxCr0deCYkQQApsh2Fh6Jr69VTEoDazaKk=;
        b=tAq2P+haX702SilUuMvPum2stYnUtZhxJPCEIKpDXwmWYKj2mwsxtp4Dv4Ttsf9xgO
         janNMMXXiLsFoFLwHgfl8siXEeZ/oMNw5GeRVzJ/4S996AYIasuuNjH4xjewxLIAHIH4
         vjulNcZ1yPpRVmWO2iUD7evh6LTonPFtuaNXyP4MeTKA7y4S+bhn/l92js2dKMGyT23W
         4HeIaQtzg/rAbfrkFROpD/jpvEET1pzGB54PF2Z1NkEl/0o4LNvvAzPuDt7fD999+u2W
         hWyRyoDBjknJToFABPSu0FVfPw032FmRHzwugM0IkzgX6x9poIfpG33niV1nn3KJW2Lj
         H5oA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797437744; x=1798042544;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=xLSBL5Q8LmxCr0deCYkQQApsh2Fh6Jr69VTEoDazaKk=;
        b=hEYBHTHwhv2ZVoaO4Og3Uok2a4f64GmXSWc4q8P9DtoKFQoOcnxDZd/hjLL5vEYEy4
         hhRbjnMmqNLurXss71SiJYra28mjkwyLdFImViqygwyPPPZI74atY5UjfQkPkoLSHNod
         D2qBVL/eRZl3oJh4tl5j/JWl/JTAxV38iWYNz0ZiEngA2WRw8lOfczdVIRdjKpWfneq5
         aZjHFEVBGZD5zq+kMQ9/qWQvex1et2i3bQtIHpM7j1Z6TyVorfABQikGBOo5cl9IOkU7
         eAroOTwQhisK7eo7hLE0lTnQz9zEB+yjC7f5b7avEG01cdouQxW6EJpBa4lDrfarmAgZ
         2lfQ==
X-Gm-Message-State: AB4q+uFh8UNtkAIDbTOb49h3opndl6QBbGxkE1zZWKVfpUMAmzKy3GKC
	oP3aAr7qgS4cXq50yNpRhP31AKTN9HT5CV8I7KpdcT4AhuAb/SD1Ft+pyAVIjc+B
X-Gm-Gg: AZFdTZeRF3eavsI3/WlD1V6Hju63wnkOIBzIttIWPuqzIxyaQgyCBQnNRmMLRRiVNdC
	d6PGzTCOOnvwaKJYriN3WVZHn+jJ0CGf9iTdeQlkFp7YnAU02PPFhmfs8/9/lbtB/aXP80IXxaO
	T2jFTVMbFEvDPOC50uAaIEqQuTfv2SPZyIzjteojmW9vQuo/V0F8TAs+DRQdZfaUVTVOHn4RJ66
	XAUgpXDTPqVRc1JyumLmWfPhnuMn09KNspTrRDdSRDKTRdzwBUaQ8so4ol5dghVX+YztyPCqEOc
	At+YZR0GSJrTH30n2kjdN9A6q+6f7zq0Hx4GqX1HGH3K6mfNk2LQOvowAQjQBjCPGQhDMrWeOX2
	jMnTce7MYqhS6ZRS8HTHDzyxKTLkJPGi0QjydH1MMm2YVx4QMfLENiJDy8vH7eQyZYqRpeHkqbI
	XI522kFEAHurhRSWq3ohp5p3FQIqvRXaNUZOGiI+L8nqAPgazjYMbSsWZr9r50Buwhc6/j5Sbwh
	+kDGByxt2juQkoVasbzD9b06RUKpMvxxhHlqeK+6/Nxkcj6/o2eTM4gizFmE65WtB09mrnGqLOm
	ZYLwv6V9l4Rom0J3UvCt73ZhuQZkuHm/Cl0HdXVoODBJ0e4PXoZubjQwdGj3hco6hHUrrh1VqaE
	ykFsxZoYxootCRm6EXQdxyevYWi+LDsp/2e93ZCGV/8SjYX570bLpkOqhQx12f7UPdNOgqt+JDj
	ITG+d/AAEe9oHze4wc3PtNgG4kDq1Fp66+VWbFO1CeYT6Mm/+dDF3EU3wNr1J7rZsb0ejB
X-Received: by 2002:a05:6214:468d:b0:917:af36:df30 with SMTP id 6a1803df08f44-92436681f13mr48803236d6.16.1797437743900;
        Wed, 16 Dec 2026 08:15:43 -0800 (PST)
Received: from fedora (ec2-52-70-167-183.compute-1.amazonaws.com. [52.70.167.183])
        by smtp.gmail.com with ESMTPSA id 6a1803df08f44-924358474acsm21417566d6.35.2026.12.16.08.15.43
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
Subject: [PATCH v4 26/34] checkpolicy: unlink any class that a ~ complement leaves empty
Date: Wed, 16 Dec 2026 11:15:01 -0500
Message-ID: <20261216161510.920406-26-stephen.smalley.work@gmail.com>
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

