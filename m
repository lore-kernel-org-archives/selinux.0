Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.160.176
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798492073;
	b=ISvLjVOB9c5vs6IB44g2/4jOWe1wOaAZS6eHDWGW5KyHzg+YiGPTKL02Nu0zmq4RBDsr
	 3z8iLASWapKWB1S4yWptL6R+Ka7m47KKweqgAbwY7u+3A/liJPMCB65W+FBeydmZ51xfM
	 gqCq82s4cKXKpBWtGLjSZbsjj4tJvvr0fZwpbHglAsbbhjmbl7NF4+vfnRML9PYzx/7a3
	 huzzWLmwGuDfowwZ4y6J6dx//j3P7HgFtrbK9IdYrSjt4oN3Zz50BtfevERCNSXCVVSAf
	 VzqBBXbaAeWA6TnPOOECl9aK771FcXWnKjQ/5wd2oXypf53bvov8G9QB9cn+sVfyaUg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798492073;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=OkwdUEeQkK/wQdZ5UgFx9N8RwVy0uQi6VUs7UqEDQjA=;
	b=SyFSaYp9Jb6ZzKrIxB6cV5llN3kHenZJ25qVHe4AiEABh85zUWwTM5bctNJoQPZrQ4Ms
	 6QkWX54fmBh/B4GPAPlOl9aiddBweXBIORqoctxbpc87UBYZGXyhGIxk0J7ZEd4qIqh1E
	 wgxdgWt8MOSRecM2RoyAguUuxmTGHp00EYIBWwBBgwcmxEFVUoanSqfivI7XI+lBTj/2H
	 pCBKsr8af1gWGqeK0mapHEKopRX4DnW0vWr3JKZYXpZlX1Csbc8EoebZkNHKtNOhlFCL/
	 B/8WOmbrSQXgIHLFvuxt8y4hek0RdYF+vorKZmsnfCKcdrybuApkcZfHcoTdSxxxYsA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=WHf+4feh;
	arc=none smtp.remote-ip=209.85.160.176
Received: from mail-qt1-f176.google.com (mail-qt1-f176.google.com [209.85.160.176])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6ECEC606A69B
	for <selinux@vger.kernel.org>; Mon, 28 Dec 2026 21:07:53 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6ECEC606A69B
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=WHf+4feh
Received: by mail-qt1-f176.google.com with SMTP id d75a77b69052e-55fc7e8596fso61574411cf.0
        for <selinux@vger.kernel.org>; Mon, 28 Dec 2026 13:07:53 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798492072; x=1799096872; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=OkwdUEeQkK/wQdZ5UgFx9N8RwVy0uQi6VUs7UqEDQjA=;
        b=WHf+4fehsIquFep+so44orDh/0kzdSG1Nlt5O//iLOpIvmwu608kEiG2ZzW10Y5oy6
         4RJdJioyeaFyUqDqPDGDojM0NwfiZbahX7S95DvrzRYm7zeqVVGZDA/bVXi98n98S2BL
         3H4xdTlWnatfsBwemN5lRUwwzKPTh0JzCzOERST3l987AQkjkfkAUl+c5WKkJSRqke77
         2N2lmsuKN7j7ugLTpQFPUNTYGJwtVqMVBOZ0V1m1Clugq3LO8PaEBRk+REGNQa6vRYNN
         Mw0r9UmTZSqm5isLebBBe5J+XpN1CvvtxEYhta5ZmwYkAa0622NXf2epQGA+hthSNMli
         DIdg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798492072; x=1799096872;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=OkwdUEeQkK/wQdZ5UgFx9N8RwVy0uQi6VUs7UqEDQjA=;
        b=R+RaoiTntMNDyamWOnN3U8gGvRTW0dAgQmPuPWkMlC8gbfdqsm9Gj0uStz1Uh/YcTD
         AhuSVwDYPF0q3D+zZ003lyAkWmcGRAdPHyRfq422xhFu9EbeMlP44jbpvPLIom9AoOv3
         bi5TJ/rHfEcTV9Gk4TCmMcYghZTRKANt7tvN43Ez4TBuh7TB6IZ4ECwbFKww9lGgaBzg
         9dE6dDeGd3zMUmeEnSWUl93x5TujfL2fnk8ODqlhOAR4DpQAHLT049enPOoIw0P7YGoS
         0V8ZO896RlwXMwbNL6iiz56l71x5IhoD1a+S2hIbW3XCVOhqjGpmTrojfEgmqwk79dLf
         TqcQ==
X-Gm-Message-State: AB4q+uG5ILvYXnUqJJfoOVMHElqWLd7ueNKOs/Nk00BNcJUNDAuqeYdt
	Yaku1vAzVEtK98i97vq7D5wm/YUkhfVyW3TJlFub5bkKi+n/8OdTQSZOg9CFwGHh
X-Gm-Gg: AZFdTZfHPH/KkCU936s9zLgu97UEtS5F0+XplqvMSEJ4If0RBRgRj1uS6l4DEeqJ9+1
	O92H5xkhVqOuwsN7LLUcDrAY/CBuFf2JhVmxlN1XSBaXx1rHR11kWPoVp/4pxZ5uHD3rHXXXE1A
	iR5WFC50FHDd/ckjJWQr1AnV1VVJPNlGpECsU5DqEbKgglbEeAxZz4yjyEE+6T9TA9aO3EZiDwk
	nWolqotMmKPbCnuua2eK7isctcavzjWjIwOxyKc/+/osnqxrGy9yZBXkSbs6cNsHojTwTjxdVGA
	rcpOWiZpIb/xV/7e0c5r24MrZWjeFgIV9WfgHH6bJnztnUL21LJ+8zXuG1ylu6cME6bybOV1ftd
	q6Tw5ewn09MxX2tDA1ewFwiO7PmFN3ks5Yjci6NM6fbfW8Vqrljnga2dVxx5ewHPNhp6+3tu92Z
	J/UwiDYwYpEOh4T6rd5AYiY8NNZTMijpMK3RlrSmTtzmt6IQvIVKRjzsu1ocN7XfcXX7seeRV43
	aOKKS6Tl3oDCp7kgFo9iK+MrtRHSfOdTWmmzuI/uOAO0T4cXB83P8be+6k7ey5oVWIlQEivvxIL
	duNVUoF9B2E7enbYgAGVoxxi5ZlqlJUloz7BQOoKh93NmP45D9vEdwrtzxmgQpndTePkP/8yOQu
	PGxERp5znEopyCwYEEWmaXeY5odqv+I/gcNiozJ8+wwSr+J1w/6Z6Y8sm84JliLJGGd78k8EFEY
	xNwJ0lv/6ttVV0CzLvXCFeQ1pu+BrCkyPkX5sbsFsX7rTMfDw9AVb83lIVAVJJNRPhHj3b
X-Received: by 2002:a05:620a:2986:b0:949:6b50:417e with SMTP id af79cd13be357-9562b5548f1mr4137777185a.27.1798492072295;
        Mon, 28 Dec 2026 13:07:52 -0800 (PST)
Received: from fedora (ec2-52-70-167-183.compute-1.amazonaws.com. [52.70.167.183])
        by smtp.gmail.com with ESMTPSA id af79cd13be357-951df9f7de6sm2206175685a.26.2026.12.28.13.07.51
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 28 Dec 2026 13:07:52 -0800 (PST)
From: Stephen Smalley <stephen.smalley.work@gmail.com>
To: selinux@vger.kernel.org
Cc: plautrba@redhat.com,
	omosnacek@gmail.com,
	jason@perfinion.com,
	jwcart2@gmail.com,
	cathy.hu@suse.com,
	Stephen Smalley <stephen.smalley.work@gmail.com>
Subject: [PATCH 072/423] checkpolicy: put the bounds of a type that is named by an alias on the type
Date: Mon, 28 Dec 2026 16:00:23 -0500
Message-ID: <20261228210648.3758819-72-stephen.smalley.work@gmail.com>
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

A typebounds statement that names the child by an alias that the same
policy declares is accepted and then has no effect:

    type app_t;
    type app_script_t alias old_script_t;
    typebounds app_t old_script_t;

checkmodule -C writes no typebounds statement for this module, and the
policy that is built from it does not bound app_script_t.  With the name
of the type in the statement, a rule that gives app_script_t more than
app_t has is refused.  A policy that checkpolicy builds itself is often
refused instead, with a bounds error for the alias, also when the rules
of the type are within the bounds.

Since commit e6def3e7486f ("Fix problem with bounds statements in
optional blocks") define_typebounds_helper() looks the type up with
get_local_type() by the name in the statement.  In the global block that
returns the entry of the alias, and the bounds are stored there, where
module_to_cil and the hierarchy check do not look for those of the
type.

Look up the type that the alias stands for, in the way that
set_local_type_flags() does for the flags of a type, and have the two
share the code.  Two statements that give a type different parents, one
of them by the alias, are an error again.

Not changed: a module that was compiled with the bounds on the entry of
the alias has to be compiled again.

Reference: ANT-2026-FQVYDLQD
Fixes: e6def3e7486f ("Fix problem with bounds statements in optional blocks")
Signed-off-by: Stephen Smalley <stephen.smalley.work@gmail.com>
---
 checkpolicy/Makefile                       |   1 +
 checkpolicy/policy_define.c                |  37 ++++---
 checkpolicy/tests/test_typebounds_alias.sh | 109 +++++++++++++++++++++
 3 files changed, 128 insertions(+), 19 deletions(-)
 create mode 100644 checkpolicy/tests/test_typebounds_alias.sh

diff --git a/checkpolicy/Makefile b/checkpolicy/Makefile
index bf31faeae92b..0c4430a33de4 100644
--- a/checkpolicy/Makefile
+++ b/checkpolicy/Makefile
@@ -64,6 +64,7 @@ test: checkpolicy checkmodule tests/test-type-enabled
 	sh ./tests/test_empty_complement.sh
 	sh ./tests/test_permissive_optional.sh
 	sh ./tests/test_empty_allowxperm.sh
+	sh ./tests/test_typebounds_alias.sh
 
 tests/test-type-enabled: tests/test_type_enabled.c $(LIBSEPOLA)
 	$(CC) $(CPPFLAGS) $(CFLAGS) -o $@ $^ $(LDFLAGS) $(LDLIBS_LIBSEPOLA)
diff --git a/checkpolicy/policy_define.c b/checkpolicy/policy_define.c
index f447853d7059..c851d19cabc0 100644
--- a/checkpolicy/policy_define.c
+++ b/checkpolicy/policy_define.c
@@ -214,11 +214,11 @@ cleanup:
 }
 
 /*
- * Set flags of a type on its datum of the current avrule_decl, as
- * define_typebounds_helper() does for bounds, so that they only take
- * effect if the enclosing optional block is enabled.
+ * Return the datum of a type in the current avrule_decl, for what is to
+ * take effect only if the enclosing optional block is enabled. t may be
+ * an alias: the datum is that of the type that it stands for.
  */
-static int set_local_type_flags(type_datum_t *t, uint32_t flags)
+static type_datum_t *get_local_type_datum(type_datum_t *t)
 {
 	char *id;
 	uint32_t value, i;
@@ -235,13 +235,21 @@ static int set_local_type_flags(type_datum_t *t, uint32_t flags)
 	id = strdup(policydbp->p_type_val_to_name[value - 1]);
 	if (!id) {
 		yyerror("Out of memory!");
-		return -1;
+		return NULL;
 	}
 	t = get_local_type(id, value, 0);
-	if (!t) {
+	if (!t)
 		yyerror("Out of memory!");
+
+	return t;
+}
+
+/* Set flags of a type on its datum of the current avrule_decl. */
+static int set_local_type_flags(type_datum_t *t, uint32_t flags)
+{
+	t = get_local_type_datum(t);
+	if (!t)
 		return -1;
-	}
 	t->flags |= flags;
 
 	return 0;
@@ -1535,8 +1543,6 @@ int define_typeattribute(void)
 static int define_typebounds_helper(const char *bounds_id, const char *type_id)
 {
 	type_datum_t *bounds, *type;
-	char *id;
-	uint32_t value;
 
 	if (!is_id_in_scope(SYM_TYPES, bounds_id)) {
 		yyerror2("type %s is not within scope", bounds_id);
@@ -1560,17 +1566,10 @@ static int define_typebounds_helper(const char *bounds_id, const char *type_id)
 		return -1;
 	}
 
-	id = strdup(type_id);
-	if (!id) {
-		yyerror("Out of memory!");
+	/* type_id may be an alias: the bounds are those of its type */
+	type = get_local_type_datum(type);
+	if (!type)
 		return -1;
-	}
-	value = (type->flavor != TYPE_ALIAS) ? type->s.value : type->primary;
-	type = get_local_type(id, value, 0);
-	if (!type) {
-		yyerror("Out of memory!");
-		return -1;
-	}
 
 	if (!type->bounds)
 		type->bounds = bounds->s.value;
diff --git a/checkpolicy/tests/test_typebounds_alias.sh b/checkpolicy/tests/test_typebounds_alias.sh
new file mode 100644
index 000000000000..ecc36a143389
--- /dev/null
+++ b/checkpolicy/tests/test_typebounds_alias.sh
@@ -0,0 +1,109 @@
+#!/bin/sh
+set -eu
+
+# A typebounds statement that names the bounded type through one of its
+# aliases has to bound the type itself, like the same statement with the
+# name of the type does.
+
+BASEDIR=$(CDPATH= cd -- "$(dirname -- "$0")" && pwd)
+CHECKPOLICY=${CHECKPOLICY:-"${BASEDIR}/../checkpolicy"}
+CHECKMODULE=${CHECKMODULE:-"${BASEDIR}/../checkmodule"}
+OUTDIR=$(mktemp -d "${TMPDIR:-/tmp}/typebounds-alias.XXXXXX")
+trap 'rm -rf "$OUTDIR"' EXIT HUP INT TERM
+
+fail() {
+    echo "FAIL: $*" >&2
+    exit 1
+}
+
+# write_policy KIND REQUIRES STATEMENTS...
+# KIND is "base" for policy.conf or "module" for test.te; REQUIRES is added
+# to the require block of the module.
+write_policy() {
+    kind=$1
+    requires=$2
+    shift 2
+    if [ "$kind" = module ]; then
+        printf '%s\n' 'module test 1.0;' \
+            "require { class file { read write }; $requires }"
+    else
+        printf '%s\n' 'class file' 'sid kernel' 'class file { read write }'
+    fi
+    printf '%s\n' 'type parent_t;' 'type other_t;' \
+        'type child_t alias child_alias_t;' \
+        "$@" \
+        'allow parent_t self:file { read write };' \
+        'allow child_t self:file read;'
+    if [ "$kind" = base ]; then
+        printf '%s\n' 'role test_r;' \
+            'role test_r types { parent_t other_t child_t };' \
+            'user system_u roles test_r;' \
+            'sid kernel system_u:test_r:parent_t'
+    fi
+}
+
+count=0
+
+# The bound has to be on child_t in every output format.
+for variant in name alias optional; do
+    case $variant in
+        name) bounds='typebounds parent_t child_t;' ;;
+        alias) bounds='typebounds parent_t child_alias_t;' ;;
+        optional) bounds='optional { require { class file { read }; } typebounds parent_t child_alias_t; }' ;;
+    esac
+
+    write_policy base '' "$bounds" > "$OUTDIR/policy.conf"
+    "$CHECKPOLICY" -o "$OUTDIR/policy.bin" "$OUTDIR/policy.conf"
+    "$CHECKPOLICY" -b -F -o "$OUTDIR/output.conf" "$OUTDIR/policy.bin"
+    grep -qx 'typebounds parent_t child_t;' "$OUTDIR/output.conf" ||
+        fail "$variant: no bound on child_t in the kernel policy"
+    "$CHECKPOLICY" -C -o "$OUTDIR/policy.cil" "$OUTDIR/policy.conf"
+    grep -q '^ *(typebounds parent_t child_t)$' "$OUTDIR/policy.cil" ||
+        fail "$variant: no bound on child_t in the CIL policy"
+
+    write_policy module '' "$bounds" > "$OUTDIR/test.te"
+    "$CHECKMODULE" -m -C -o "$OUTDIR/test.cil" "$OUTDIR/test.te"
+    grep -q '^ *(typebounds parent_t child_t)$' "$OUTDIR/test.cil" ||
+        fail "$variant: no bound on child_t in the CIL module"
+    count=$((count + 1))
+done
+
+# The same for an alias that the module requires before it declares it.
+write_policy module 'type child_alias_t;' \
+    'typebounds parent_t child_alias_t;' > "$OUTDIR/test.te"
+"$CHECKMODULE" -m -C -o "$OUTDIR/test.cil" "$OUTDIR/test.te"
+grep -q '^ *(typebounds parent_t child_t)$' "$OUTDIR/test.cil" ||
+    fail "required alias: no bound on child_t in the CIL module"
+count=$((count + 1))
+
+# A type has one parent, whichever name the statements use for it.
+for bounds in \
+    'typebounds parent_t child_alias_t; typebounds other_t child_t;' \
+    'typebounds parent_t child_t; typebounds other_t child_alias_t;'; do
+    write_policy base '' "$bounds" > "$OUTDIR/policy.conf"
+    if "$CHECKPOLICY" -o "$OUTDIR/policy.bin" "$OUTDIR/policy.conf" 2> "$OUTDIR/error"; then
+        fail "checkpolicy accepted: $bounds"
+    fi
+    grep -q 'has inconsistent bounds parent_t/other_t' "$OUTDIR/error" ||
+        fail "checkpolicy: unexpected error for: $bounds"
+
+    write_policy module '' "$bounds" > "$OUTDIR/test.te"
+    if "$CHECKMODULE" -m -o "$OUTDIR/test.mod" "$OUTDIR/test.te" 2> "$OUTDIR/error"; then
+        fail "checkmodule accepted: $bounds"
+    fi
+    grep -q 'has inconsistent bounds parent_t/other_t' "$OUTDIR/error" ||
+        fail "checkmodule: unexpected error for: $bounds"
+    count=$((count + 1))
+done
+
+# The bound is enforced: child_t may not do what parent_t may not.
+write_policy base '' 'typebounds parent_t child_alias_t;' \
+    'allow child_t other_t:file write;' > "$OUTDIR/policy.conf"
+if "$CHECKPOLICY" -o "$OUTDIR/policy.bin" "$OUTDIR/policy.conf" 2> "$OUTDIR/error"; then
+    fail "checkpolicy accepted a rule that exceeds the bounds of parent_t"
+fi
+grep -q 'Child type child_t exceeds bounds of parent parent_t' "$OUTDIR/error" ||
+    fail "checkpolicy: unexpected error for a rule that exceeds the bounds"
+count=$((count + 1))
+
+printf 'PASS %s typebounds alias cases\n' "$count"
-- 
2.56.1

