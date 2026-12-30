Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.219.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798660231;
	b=eEC0QJGy4Psa1R/7CCqmkDpbiSkNtkaTfdRadKrlbKDrrSb/iJ1x53wP2JxRv51c/lqZ
	 paICRxyTkgqerBPcgsh8UaKpTXz5DOXOjfqenjRWjoV5Y8zSuCPzewr59t1oXo//e4Kbn
	 yLitKzV0cWd/AKh0pKtYaban08tsiM5XHbopZrUXGdUBws3z4HPw9W2Rs9KWs6UgQ8/zu
	 l1EVF4EpyQsELeeNQafrFjdRdTI/9w43xWd+9lYmqZ4Ff8HsDZfWPUgHNY4Ml3AazMwc4
	 4w0gessQ1jgExdvXAFv5Fa/aUXdN9FfjftuJJD0VT0BYea/1n7fUo6JEVLB6vEwxXzQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798660231;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=jsoDNggMKpGvDwwUJW7oyGGr5HatnbvnTrJJftKuBO4=;
	b=2AQAWRVA3GfpcVOPCtBGXXOgLqFkuOtVRP+iavI7fItDsvixQW8LNShM/W+5D/N+NXNg
	 qD81sx6tTrtcplxo0HGoi35cHVZpTIA4ay8jFPJsWSYUNAuRoqeRUUqZc5WMlJg36fXsu
	 N5GukNtrlghmKaMxi4pKFHGZaCmF6KiYxhZfzJj5aTThzHtmYrn9LkZ2/t9jo1/r2TQ4z
	 Efyx+wd5fxV2RCz6lUPq4loJjvaIK958Gl5A7sH/04Mi0mRcG+I24i/VaZmsrCvgg1mLW
	 QdNp5M9e1eAqpMOfm5ZoD+ENDnPbPW7mCZR3kDRT+iyQtKPOb3nViBM5mFrDF50oS3A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=urHL1H6W;
	arc=none smtp.remote-ip=209.85.219.45
Received: from mail-qv1-f45.google.com (mail-qv1-f45.google.com [209.85.219.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 71858606A689
	for <selinux@vger.kernel.org>; Wed, 30 Dec 2026 19:50:31 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 71858606A689
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=urHL1H6W
Received: by mail-qv1-f45.google.com with SMTP id 6a1803df08f44-92446832f5cso62899076d6.3
        for <selinux@vger.kernel.org>; Wed, 30 Dec 2026 11:50:31 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798660230; x=1799265030; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=jsoDNggMKpGvDwwUJW7oyGGr5HatnbvnTrJJftKuBO4=;
        b=urHL1H6Wa2j177SehzSfZGvjQZUyQcq28nHiq8wDbC+y/uESyfKWtAUXgdttzmIYz3
         /hxXnA63eyEh0m67dRK/kfmuVWafnpn3IwiGgGN5w263Y8AMCaSlbfoXjg/uUkwK5vnl
         dwwFijc70RPdmDKd9kz4oPBqUdpU6sMztQyzFRHt29ojAqmw7EcshxUD4b5kzuQwx8uH
         1nX0L3nSkWlNzGto8oEAVI5VePbfFZJZhlXDFYSSOHzBq7fx5952Wk2h9nLPJ7GPBjIR
         J1KzwogkDYEsxslJG+sXnh6JDABBj0q190pl/ew+8TSQNh2VomD++OlNfOM2QEhaxBx6
         rKzg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798660230; x=1799265030;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=jsoDNggMKpGvDwwUJW7oyGGr5HatnbvnTrJJftKuBO4=;
        b=PjItofcAn1+L6ol9z+zFLkaY1EpdnD68BV+S0zZS55CYA0WRqA8MVHWv79ikEbndLP
         sfBmqjmPCqu59GLXPfsNaCk/I39rp1Ff9KMQ98eXxYikz/4QfMgqWClEwR3+YeZ4cxLn
         jFlYG3UpvNnUdlZG3pHqwp4Mwsm+kz3EYzuckFnJ1566rFPvuRLLWXnxHGR4FuPnZavq
         l42o1vMxWRtPUPK3YBE1WxZ/hw0LGRPGjpKx+GvxOxatJnqA5cbjSrcd7EZp6xTHn9c5
         jsf6GkLSil4lMry1oX+pVwOjRY6or5IwQ9MAVm8BBEYtHEt0BIWW3gqW0iarjSP5BfK5
         80DQ==
X-Gm-Message-State: AB4q+uHC+QZ5IcE9csmzbzkfOga4eRh1/IddHLTqsMvAp+MVSTDJHHG6
	CDozK6W2tZz6tHc6q5tamVKiZSrr5lCP99K0WtaqiJaahcBOy6r1xGxIbXs1724z
X-Gm-Gg: AZFdTZd6TV8r/uNltybCX10E8Ve3eAw8QOGO5kwt9OTERjirzL+F5zJ7CvaAnmTv5lD
	7gvp/kRRpaSfCGBvvXeaANNiFe1VZfKpkE6CoROOxPHgTT2qZARAKEh4DCOYz8RrXu89T4Mgg+h
	xbhtaEmvnwBjb6Q8BMxEcqMSbkXVIDLJSaOTTGULFvYXTh6IcLQCrJI5vj2MR8u6O1BxTVanAeq
	taXn9elkwieAs6cCBOebka/z9DiRJ5Rb0cQS2K01strn9SLJKejkV7d6qGjhpiD7vPf7XsFWpGy
	+g5QG/bNQYEhvWMWN0gB8eYWgf5y6WBWpaeTtzo1W9D4nVJ9b7pB3G/+GfQfRbCpapyjSDcIv2Q
	760meOxUqpjKsRjgtbMQa9ne7Po4Tf5hVOWFjqm3QdXLXTbBPP6bm1oU0Lo6Eca+dnwGBi8l6Zf
	R/utwmA5VZMK1wo1n2UxJIO6zop/69x2miwIC0NA5PiIrC9JXFsjxGs5+PplcgkgWOmYPuFg1lP
	B5BKGRYYCHadTyhaB6sU7YOfd2ioFFITNoncdzVOF7bOv87FF+8xG8rdT4iGSEaOKyi4by/mVlt
	KoQovljEayycTYrFh334/jYnRH4agDaU5r7UhFLzJWWIxG5E/jnGMoOOqHDqzDONup3qwN6RNxA
	TWS2zYL7sg8ACEJt5xwofX961N7aBhDqKTy5dI9kdqf6q6hyw+dj4rOrG3f/9nl+Dw3kbf3RVA8
	5DaAXTMrjltw2dYGqVttqGaAo41C90m7fgdHjVN4cqp+s7yOcAc45aWq8YPUhI19WOQ2rQ
X-Received: by 2002:a05:6214:62d:b0:924:9f27:42ed with SMTP id 6a1803df08f44-9249fe40d01mr503494256d6.31.1798660230229;
        Wed, 30 Dec 2026 11:50:30 -0800 (PST)
Received: from fedora (ec2-52-70-167-183.compute-1.amazonaws.com. [52.70.167.183])
        by smtp.gmail.com with ESMTPSA id 6a1803df08f44-9248314a9basm269284746d6.21.2026.12.30.11.50.29
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 30 Dec 2026 11:50:29 -0800 (PST)
From: Stephen Smalley <stephen.smalley.work@gmail.com>
To: selinux@vger.kernel.org
Cc: plautrba@redhat.com,
	omosnacek@gmail.com,
	jason@perfinion.com,
	jwcart2@gmail.com,
	cathy.hu@suse.com,
	Stephen Smalley <stephen.smalley.work@gmail.com>
Subject: [PATCH 15/37] libsepol/cil: refuse bounds that are too deep
Date: Wed, 30 Dec 2026 14:47:45 -0500
Message-ID: <20261230194807.4107545-16-stephen.smalley.work@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261230194807.4107545-2-stephen.smalley.work@gmail.com>
References: <20261230194807.4107545-2-stephen.smalley.work@gmail.com>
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

secilc compiles

    (typebounds t0 t1)
    (typebounds t1 t2)
    (typebounds t2 t3)
    (typebounds t3 t4)

into a policy that nothing takes.  The kernel follows the bounds of
each type, role and user when it loads a policy and refuses it at step
POLICYDB_BOUNDS_MAXDEPTH, so that at most three others can be above
one.  Since commit 6fa66a0f24c1 libsepol does the same for the types
of a policy that it reads, and checkpolicy -b fails for the file that
secilc has just written:

    libsepol.validate_type_datum: Type t4: too deep or looped bounds

checkpolicy and checkmodule refuse such bounds in the source since
commit a69396eec378.  CIL only looks for bounds that loop.

Count the steps where the loop is looked for, for types, roles and
users, and fail the verification when there are more than the kernel
allows.  A module with such bounds is then refused when it is compiled
into the policy of a store, and not when that policy is loaded.

Fixes: 6fa66a0f24c1 ("libsepol: refuse type bounds that loop or are too deep")
Signed-off-by: Stephen Smalley <stephen.smalley.work@gmail.com>
---
 libsepol/cil/src/cil_verify.c      | 35 +++++++++++
 secilc/Makefile                    |  1 +
 secilc/docs/cil_role_statements.md |  2 +
 secilc/docs/cil_type_statements.md |  2 +
 secilc/docs/cil_user_statements.md |  2 +
 secilc/test/test_bounds_depth.sh   | 95 ++++++++++++++++++++++++++++++
 6 files changed, 137 insertions(+)
 create mode 100644 secilc/test/test_bounds_depth.sh

diff --git a/libsepol/cil/src/cil_verify.c b/libsepol/cil/src/cil_verify.c
index 662458e4fc93..d60860be10b8 100644
--- a/libsepol/cil/src/cil_verify.c
+++ b/libsepol/cil/src/cil_verify.c
@@ -35,6 +35,7 @@
 #include <ctype.h>
 
 #include <sepol/policydb/polcaps.h>
+#include <sepol/policydb/policydb.h>
 #include <sepol/errcodes.h>
 
 #include "cil_internal.h"
@@ -958,6 +959,25 @@ exit:
 	return rc;
 }
 
+/*
+ * The kernel follows the bounds of a user, a role or a type when it loads a
+ * policy, and refuses the policy at step POLICYDB_BOUNDS_MAXDEPTH, as libsepol
+ * does for a type when it reads one: at most three others can be above it.
+ * @depth is the number of those that are, counted where the bounds do not
+ * loop.
+ */
+static int __cil_verify_bounds_depth(const char *kind, const char *name,
+				     int depth)
+{
+	if (depth >= POLICYDB_BOUNDS_MAXDEPTH) {
+		cil_log(CIL_ERR,
+			"The bounds of %s %s are too deep: it has %d above it and can have %d\n",
+			kind, name, depth, POLICYDB_BOUNDS_MAXDEPTH - 1);
+		return SEPOL_ERR;
+	}
+	return SEPOL_OK;
+}
+
 static int __cil_verify_user_pre_eval(struct cil_tree_node *node)
 {
 	int rc = SEPOL_ERR;
@@ -974,6 +994,7 @@ static int __cil_verify_user_pre_eval(struct cil_tree_node *node)
 	} else if (user->bounds != NULL) {
 		int steps = 0;
 		int limit = 2;
+		int depth = 0;
 		struct cil_user *u1 = user;
 		struct cil_user *u2 = user->bounds;
 
@@ -984,6 +1005,7 @@ static int __cil_verify_user_pre_eval(struct cil_tree_node *node)
 					u1->datum.name);
 				goto exit;
 			}
+			depth++;
 
 			if (steps == limit) {
 				if (__builtin_smul_overflow(limit, 2, &limit)) {
@@ -997,6 +1019,9 @@ static int __cil_verify_user_pre_eval(struct cil_tree_node *node)
 			u2 = u2->bounds;
 			steps++;
 		}
+		if (__cil_verify_bounds_depth("user", user->datum.name,
+					      depth) != SEPOL_OK)
+			goto exit;
 	}
 
 	return SEPOL_OK;
@@ -1078,6 +1103,7 @@ static int __cil_verify_role(struct cil_tree_node *node)
 	struct cil_role *role = node->data;
 	int steps = 0;
 	int limit = 2;
+	int depth = 0;
 	struct cil_role *r1 = role;
 	struct cil_role *r2 = role->bounds;
 
@@ -1087,6 +1113,7 @@ static int __cil_verify_role(struct cil_tree_node *node)
 				r1->datum.name);
 			goto exit;
 		}
+		depth++;
 
 		if (steps == limit) {
 			if (__builtin_smul_overflow(limit, 2, &limit)) {
@@ -1100,6 +1127,9 @@ static int __cil_verify_role(struct cil_tree_node *node)
 		r2 = r2->bounds;
 		steps++;
 	}
+	if (__cil_verify_bounds_depth("role", role->datum.name, depth) !=
+	    SEPOL_OK)
+		goto exit;
 
 	return SEPOL_OK;
 exit:
@@ -1113,6 +1143,7 @@ static int __cil_verify_type(struct cil_tree_node *node)
 	struct cil_type *type = node->data;
 	int steps = 0;
 	int limit = 2;
+	int depth = 0;
 	struct cil_type *t1 = type;
 	struct cil_type *t2 = type->bounds;
 
@@ -1122,6 +1153,7 @@ static int __cil_verify_type(struct cil_tree_node *node)
 				t1->datum.name);
 			goto exit;
 		}
+		depth++;
 
 		if (steps == limit) {
 			if (__builtin_smul_overflow(limit, 2, &limit)) {
@@ -1135,6 +1167,9 @@ static int __cil_verify_type(struct cil_tree_node *node)
 		t2 = t2->bounds;
 		steps++;
 	}
+	if (__cil_verify_bounds_depth("type", type->datum.name, depth) !=
+	    SEPOL_OK)
+		goto exit;
 
 	return SEPOL_OK;
 exit:
diff --git a/secilc/Makefile b/secilc/Makefile
index ca8b2dfe9c34..31226f365131 100644
--- a/secilc/Makefile
+++ b/secilc/Makefile
@@ -46,6 +46,7 @@ test: $(SECILC) $(SECIL2CONF) $(SECIL2TREE) $(SECILCHECK)
 	sh ./test/test_pipe_input.sh
 	CHECKPOLICY="$(CHECKPOLICY)" sh ./test/test_expanded_attribute.sh
 	sh ./test/test_read_failure.sh
+	CHECKPOLICY="$(CHECKPOLICY)" sh ./test/test_bounds_depth.sh
 
 $(SECIL2CONF): $(SECIL2CONF_OBJS)
 	$(CC) $(CPPFLAGS) $(CFLAGS) $(LDFLAGS) -o $@ $^ $(LDLIBS)
diff --git a/secilc/docs/cil_role_statements.md b/secilc/docs/cil_role_statements.md
index 3e0688db2970..31b7ceb5e387 100644
--- a/secilc/docs/cil_role_statements.md
+++ b/secilc/docs/cil_role_statements.md
@@ -301,6 +301,8 @@ Notes:
 
 -   It is not possible to bind the parent role to more than one child role.
 
+-   A role can have at most three roles above it: the kernel does not load a policy with deeper bounds, and it is an error to compile one.
+
 -   While this is added to the binary policy, it is not enforced by the SELinux kernel services.
 
 **Statement definition:**
diff --git a/secilc/docs/cil_type_statements.md b/secilc/docs/cil_type_statements.md
index 704722c3963d..0b6a5417ff64 100644
--- a/secilc/docs/cil_type_statements.md
+++ b/secilc/docs/cil_type_statements.md
@@ -297,6 +297,8 @@ This defines a hierarchical relationship between domains where the bounded domai
 
 Requires kernel 2.6.28 and above to control the security context associated to threads in multi-threaded applications. Note that an [`allow`](cil_access_vector_rules.md#allow) rule must be used to authorise the bounding.
 
+A type can have at most three types above it: the kernel does not load a policy with deeper bounds, and it is an error to compile one.
+
 **Statement definition:**
 
 ```secil
diff --git a/secilc/docs/cil_user_statements.md b/secilc/docs/cil_user_statements.md
index dad88ef64c88..97388294dede 100644
--- a/secilc/docs/cil_user_statements.md
+++ b/secilc/docs/cil_user_statements.md
@@ -311,6 +311,8 @@ Notes:
 
 -   It is not possible to bind the parent to more than one child.
 
+-   A user can have at most three users above it: the kernel does not load a policy with deeper bounds, and it is an error to compile one.
+
 -   While this is added to the binary policy, it is not enforced by the SELinux kernel services.
 
 **Statement definition:**
diff --git a/secilc/test/test_bounds_depth.sh b/secilc/test/test_bounds_depth.sh
new file mode 100644
index 000000000000..9eabe1d60eea
--- /dev/null
+++ b/secilc/test/test_bounds_depth.sh
@@ -0,0 +1,95 @@
+#!/bin/sh
+#
+# The kernel does not load a policy in which the bounds of a type, a role or
+# a user are more than three deep, and libsepol does not read one in which
+# those of a type are. secilc has to refuse it, and to compile the deepest
+# bounds that are allowed into a policy that checkpolicy reads.
+#
+set -eu
+
+BASEDIR=$(CDPATH= cd -- "$(dirname -- "$0")" && pwd)
+SECILC=${SECILC:-"${BASEDIR}/../secilc"}
+CHECKPOLICY=${CHECKPOLICY:-checkpolicy}
+tmp=$(mktemp -d)
+trap 'rm -rf "$tmp"' EXIT HUP INT TERM
+
+fail() {
+    echo "FAIL: $*" >&2
+    exit 1
+}
+
+# policy KIND DEPTH: a policy in which the last of DEPTH + 1 types, roles or
+# users has DEPTH of them above it
+policy() {
+    cat << 'EOF2'
+(class CLASS (PERM))
+(classorder (CLASS))
+(sid SID)
+(sidorder (SID))
+(user USER)
+(role ROLE)
+(type TYPE)
+(category CAT)
+(categoryorder (CAT))
+(sensitivity SENS)
+(sensitivityorder (SENS))
+(sensitivitycategory SENS (CAT))
+(allow TYPE self (CLASS (PERM)))
+(roletype ROLE TYPE)
+(userrole USER ROLE)
+(userlevel USER (SENS))
+(userrange USER ((SENS)(SENS (CAT))))
+(sidcontext SID (USER ROLE TYPE ((SENS)(SENS))))
+EOF2
+    i=0
+    while [ "$i" -le "$2" ]; do
+        echo "($1 $1$i)"
+        if [ "$1" = user ]; then
+            echo "(userrole user$i ROLE)"
+            echo "(userlevel user$i (SENS))"
+            echo "(userrange user$i ((SENS)(SENS (CAT))))"
+        fi
+        if [ "$i" -gt 0 ]; then
+            echo "($1bounds $1$((i - 1)) $1$i)"
+        fi
+        i=$((i + 1))
+    done
+}
+
+for kind in type role user; do
+    policy "$kind" 3 > "$tmp/policy.cil"
+    rm -f "$tmp/policy.bin"
+    "$SECILC" -o "$tmp/policy.bin" -f /dev/null "$tmp/policy.cil" ||
+        fail "$kind bounds that are three deep are refused"
+    "$CHECKPOLICY" -b -o "$tmp/policy.out" "$tmp/policy.bin" > /dev/null ||
+        fail "the policy with $kind bounds that are three deep is not read"
+
+    policy "$kind" 4 > "$tmp/policy.cil"
+    rm -f "$tmp/policy.bin"
+    if "$SECILC" -o "$tmp/policy.bin" -f /dev/null "$tmp/policy.cil" \
+        2> "$tmp/error"; then
+        fail "$kind bounds that are four deep are compiled"
+    fi
+    grep -q "The bounds of $kind ${kind}4 are too deep" "$tmp/error" || {
+        cat "$tmp/error" >&2
+        fail "no message for $kind bounds that are four deep"
+    }
+    [ ! -e "$tmp/policy.bin" ] ||
+        fail "a policy with $kind bounds that are four deep is written"
+
+    # a loop is still reported as one
+    {
+        policy "$kind" 5
+        echo "(${kind}bounds ${kind}5 ${kind}0)"
+    } > "$tmp/policy.cil"
+    if "$SECILC" -o "$tmp/policy.bin" -f /dev/null "$tmp/policy.cil" \
+        2> "$tmp/error"; then
+        fail "$kind bounds that loop are compiled"
+    fi
+    grep -q "Circular bounds found for $kind" "$tmp/error" || {
+        cat "$tmp/error" >&2
+        fail "no message for $kind bounds that loop"
+    }
+done
+
+echo 'PASS bounds depth'
-- 
2.56.1

