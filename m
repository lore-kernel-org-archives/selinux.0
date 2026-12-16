Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.160.175
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797438216;
	b=OSZLqojxZBtH7jexmT2Fcs2necXodxUbzXjLPiY0w1pnC3xmLr4hv2QsrHBzyINmyvzk
	 eSZg75m15keEbTyknZYRcep6MfWKHv7fLAtXCZZEvEzDxt6VHG1VwnGBY8RYDvHBsHpHh
	 h1vMG7mNJhtG0SbhXq/ZLGip0/zAnhsUwQQS+8rPcX6z983qqy5mmfn1XCCLERo4Jjj5H
	 Ia5D+u93GCgJzRuqDrRMU5FnvvQjeXwxu/wyVXPkoIQNOXbUFsY5SOTudwb1gueIgUolZ
	 bNinTHuvn+DQlKrny1D+vl3sCSpMGFdyP2mPbssR4xXtSQJk9EYJWIXCxKx7Fvs40kg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797438216;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=blwKASWjyASAkkz9Sjydoqfxb5tPcCBJJP6G3napVt8=;
	b=g8PRnRRoqYNhtNVz3A9PlfFIHQdof/yscMAgXWgA0cLIjAXXSazxZTri0yGPV5JsXfTK
	 qYTqSnAcHFpnEEL/JKxE/6QrgVp4V+20gy8WZTAJ20QbpLejiQqIj+wKF/0n/DZa46QJ/
	 egbqH8pMDN4M9mxM91AKUhcZG4fcKhpKy0m6+6GnehIqoc4b7Nzn4E7y6bk1j2SruGVQB
	 lLzfsgdbB59Q4YzKr4Y5NtMoKjCrQQDA7l0p2FSI+029wpY7kJm6XL6t38bjE1/lt/4e/
	 rnI/U6WO+PpFkKIYPRP5LbyCnzdJWThPaFLCR59tOKWcsCc36/T4aOkcCU+Yl2iFr9w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=H8KBtzBQ;
	arc=none smtp.remote-ip=209.85.160.175
Received: from mail-qt1-f175.google.com (mail-qt1-f175.google.com [209.85.160.175])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CFB9A606A31D
	for <selinux@vger.kernel.org>; Wed, 16 Dec 2026 16:23:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CFB9A606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=H8KBtzBQ
Received: by mail-qt1-f175.google.com with SMTP id d75a77b69052e-56030093250so29793461cf.2
        for <selinux@vger.kernel.org>; Wed, 16 Dec 2026 08:23:35 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797438215; x=1798043015; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=blwKASWjyASAkkz9Sjydoqfxb5tPcCBJJP6G3napVt8=;
        b=H8KBtzBQssExnyuLwUdAoaRqlnu9fvB8XM5qXtvA/Zmus/JtYMtJ4wiq4dYpzurzqO
         lUbs6BVri9xK8vT152+K5oAJx+ljlCk1fSOd2ze6FmUC0tT8kkWPuoSYGtgLsGKwj+xu
         G5sbawdZb0A/qwH3bu0XYq3buXGKXrtiTzOwweZ3S8alYsS/gxe60apcdgcKj64DFRSY
         Cuu6O2HM/ApOynOhjcrjzlxLmGB5mqHCzn8m3ScCLav57kPdMM/gZGDm+GyMnwcYrQEu
         3UimiwHLTDtrsLXnRrTmGUZaNp9RK5IhubXEMNW9rSSECxg9MPz4oc9mFqgWLj/GKh03
         I9ew==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797438215; x=1798043015;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=blwKASWjyASAkkz9Sjydoqfxb5tPcCBJJP6G3napVt8=;
        b=OuGzhPLOOaTYLl9cAIcN7cuUJpjlCmAKzyCNWornerljymiBMsoSgtWpALsyhJ0vQq
         4BP2DFrqzPbgUm4rnX8pB69BpXEcd4M1Yxgak2kwW/4haCUu4uO8QtvSdUZ0dOg2Ay2H
         KI6yVLpe8KeIVhvzHYDnCDyFcoyj3CXW6e56cD1fYAGWzvuXm13/S6IUgufC+8YVuY/C
         JxiXIiVQwZU+/DxJJa3+qzCyfGti9pejS4n4FL+gL4jKChRy0+WFat2yn4PX16eve0YG
         w9X6xuHidGO8ia5EXNW/mouJB1rTZZZA62BFa9rrEZ0flnJgRmmvqKEr+qbQR5ZeT6bS
         3+rA==
X-Gm-Message-State: AB4q+uGCDhxTd+8W5ioa7EX5hs3489Z12jA3G9YU1dayuyeVqDo4/i4Q
	pwqh97JJ0Dh8Gfmk4cQoHhzLxNKghYkPFveic63ixpmswW1MZphrU7xGs1iwiEQ1
X-Gm-Gg: AZFdTZfWvhRL8m3iY2pvvoP5stmquOxTkhIrW/WgBdaNzxukgnpQhHGegiiwmn2WOFw
	Q7mjlzxY0Jisu+XFSwvDXtz+HiDA+DkD+5B/9BI+tz+cKTax8J1cyJXsT4bUY3mvQtUd0ZXtJ1C
	4zPfVh0fHIEytjAwJC02arO0wXqzCTbmbkIh+1NUs0hEJTOY9W3ZYRbDGB31APzGlD9lWornM2O
	oV1fs7iBrllfV951hr7LEkjqJLmKvzkMHifvg7K6XdUYdw+DhhHB675/hO5XL/nCQyV6csCZeig
	u1GyKuiljrm5bVyQo814JFA2ppjmNSBy86V+cJWJJqcPrsj/emODjkaUGT9FlB5sE/sOHo7q9GX
	9PdDs7MSEOenTF7GFh7gv9JWTzlCLhKXQc1zaGC07o99boWqoDhF1wFKkPwCGyygjcM6iU8AjzL
	U3lQXygNWhBwk3FbTvZF9IpiRGck/idhphoi7ATB5dgCYmo+WrLiiXlwVnTcHXcOew54bGKc0UE
	OY/N+nKRrl/QGNl+VafKPcOOK+KCxDp0W00dyAR2C5gldILDhqr5ybc/RBNHyySPYefm1LDa1dd
	nAMGDxWtMRWRfmaHtXuNA1bBenLP1FddR9CC8PNW2kbiZ+EcrPnyxQ1KNg2hhZ5Wb2QC8WX++Q3
	qUL4Ykc9E3gvFxe83bPT0u28Dsc6Ib9mV4Az1CK3h5+SpWatIVoonUf7UvqJhZioXBbeMMjPWuI
	FD6iEmVBQc39MVnDgcA6IECkYPzKRegTHTxoj/Fb++MoOwiGuE3Ax5wcluTkSaotOkbEzJ/A==
X-Received: by 2002:a05:622a:1f92:b0:55f:52d4:a5f2 with SMTP id d75a77b69052e-5603dd8d00cmr53349231cf.22.1797438214707;
        Wed, 16 Dec 2026 08:23:34 -0800 (PST)
Received: from fedora (ec2-52-70-167-183.compute-1.amazonaws.com. [52.70.167.183])
        by smtp.gmail.com with ESMTPSA id d75a77b69052e-5603e086ad4sm22638641cf.8.2026.12.16.08.23.34
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 08:23:34 -0800 (PST)
From: Stephen Smalley <stephen.smalley.work@gmail.com>
To: selinux@vger.kernel.org
Cc: plautrba@redhat.com,
	omosnacek@gmail.com,
	jason@perfinion.com,
	jwcart2@gmail.com,
	cathy.hu@suse.com,
	Stephen Smalley <stephen.smalley.work@gmail.com>
Subject: [PATCH v4 4/9] policycoreutils/setfiles: canonicalize the -r alternate root
Date: Wed, 16 Dec 2026 11:23:11 -0500
Message-ID: <20261216162317.923345-4-stephen.smalley.work@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261216162317.923345-1-stephen.smalley.work@gmail.com>
References: <20261216162317.923345-1-stephen.smalley.work@gmail.com>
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

Since setfiles started setting SELINUX_RESTORECON_REALPATH,
libselinux canonicalizes every pathname to label before comparing it
to the alternate root with strncmp(). set_rootpath() still stored the
-r argument as typed. So a relative root, a root containing "//" or
"/./", or one reached through a symbolic link matched nothing:
"setfiles -r rootfs file_contexts rootfs" reported "is not located in
alt_rootpath" for every file and exited 255. This is a regression in
3.12-rc1.

Canonicalize the root with realpath(3) in set_rootpath(). setfiles
turns on REALPATH, so it is the right place to do this. libselinux is
left alone, because other users of
selinux_restorecon_set_alt_rootpath(3) may pair a non-canonical root
with non-canonical pathnames and no REALPATH.

Reject "/" after canonicalizing the root rather than before. Otherwise
"//", "/." or a symbolic link to "/" passes the check, and libselinux
strips the resulting "/" to an empty root, which is the same as not
using -r at all.

Behaviour changes: a root that cannot be resolved (a dangling symlink,
EACCES) is now a fatal error instead of a per-file one. And
"setfiles -r LINK spec LINK", with LINK a symlink to the root, now
reports a mismatch where it used to label the symlink itself as "/";
"setfiles -r LINK spec LINK/etc" now works.

Add policycoreutils/tests/test_setfiles_alt_root.sh, run from the
previously empty policycoreutils "test" target. It uses setfiles -n,
so it needs neither root nor SELinux, and it fails without this fix.
It is only skipped where the host is verified to keep setfiles from
reporting labels: the policy does not know the context, or the file
system has no labels. A setfiles that cannot be run fails the test.

Reference: ANT-2026-93XS0ZCB
Signed-off-by: Stephen Smalley <stephen.smalley.work@gmail.com>
---
 policycoreutils/Makefile                      |  2 +
 policycoreutils/setfiles/setfiles.c           | 21 +++--
 policycoreutils/tests/setfiles_probe.sh       | 62 ++++++++++++
 .../tests/test_setfiles_alt_root.sh           | 94 +++++++++++++++++++
 4 files changed, 171 insertions(+), 8 deletions(-)
 create mode 100644 policycoreutils/tests/setfiles_probe.sh
 create mode 100755 policycoreutils/tests/test_setfiles_alt_root.sh

diff --git a/policycoreutils/Makefile b/policycoreutils/Makefile
index 897065a4f680..132c1d3051c8 100644
--- a/policycoreutils/Makefile
+++ b/policycoreutils/Makefile
@@ -13,4 +13,6 @@ all install relabel clean:
 
 test:
 	bash ./tests/test_fixfiles_exclude.sh
+	(cd setfiles && $(MAKE) setfiles)
+	LD_LIBRARY_PATH="$(CURDIR)/../libselinux/src:$(CURDIR)/../libsepol/src$${LD_LIBRARY_PATH:+:$$LD_LIBRARY_PATH}" sh ./tests/test_setfiles_alt_root.sh
 	sh ./tests/test_fixfiles_onboot.sh
diff --git a/policycoreutils/setfiles/setfiles.c b/policycoreutils/setfiles/setfiles.c
index 194dabb842ac..02d2dcd8d981 100644
--- a/policycoreutils/setfiles/setfiles.c
+++ b/policycoreutils/setfiles/setfiles.c
@@ -49,17 +49,22 @@ static __attribute__((__noreturn__)) void usage(const char *const name)
 
 static void set_rootpath(const char *arg)
 {
-	if (strlen(arg) == 1 && strncmp(arg, "/", 1) == 0) {
-		fprintf(stderr, "%s:  invalid alt_rootpath: %s\n",
-			r_opts.progname, arg);
+	/*
+	 * SELINUX_RESTORECON_REALPATH canonicalizes the pathnames to label,
+	 * and they are matched against the alternate root as strings, so
+	 * the alternate root has to be canonical as well.
+	 */
+	r_opts.rootpath = realpath(arg, NULL);
+	if (!r_opts.rootpath) {
+		fprintf(stderr, "%s:  cannot resolve alt_rootpath %s: %s\n",
+			r_opts.progname, arg, strerror(errno));
 		exit(-1);
 	}
 
-	r_opts.rootpath = strdup(arg);
-	if (!r_opts.rootpath) {
-		fprintf(stderr,
-			"%s:  insufficient memory for r_opts.rootpath\n",
-			r_opts.progname);
+	/* Check the canonical name, to catch every spelling of "/". */
+	if (strcmp(r_opts.rootpath, "/") == 0) {
+		fprintf(stderr, "%s:  invalid alt_rootpath: %s\n",
+			r_opts.progname, arg);
 		exit(-1);
 	}
 }
diff --git a/policycoreutils/tests/setfiles_probe.sh b/policycoreutils/tests/setfiles_probe.sh
new file mode 100644
index 000000000000..0cf2d6b29793
--- /dev/null
+++ b/policycoreutils/tests/setfiles_probe.sh
@@ -0,0 +1,62 @@
+# Sourced by the tests that look at what "setfiles -n -F -v" reports.
+
+#
+# host_limitation CONTEXT DIR: after setfiles has exited with $rc and the
+# messages $output, print why the host keeps it from reporting that DIR would
+# get CONTEXT.  Fail if there is no such reason, or if it cannot be verified
+# without setfiles: then setfiles itself is at fault.
+#
+host_limitation() {
+    if [ "$rc" -eq 0 ]; then
+        # With SELinux enabled, file systems without labels are left out.
+        [ -z "$output" ] && [ -e /sys/fs/selinux/enforce ] &&
+            options=$(findmnt -n -o OPTIONS -T "$2") &&
+            [ -n "$options" ] || return 1
+        case ",$options," in
+            *,seclabel,*) return 1 ;;
+        esac
+        echo "the file system of $2 has no labels"
+        return 0
+    fi
+    case $output in
+        *"has invalid context $1"*)
+            # With SELinux enabled, the policy has to know the context.
+            [ -w /sys/fs/selinux/context ] &&
+                ! printf '%s' "$1" 2> /dev/null > /sys/fs/selinux/context ||
+                return 1
+            echo "the policy of this host has no context $1"
+            ;;
+        *"Could not set context for $2:  Operation not supported"*)
+            LC_ALL=C getfattr -h -n security.selinux "$2" 2>&1 |
+                grep -q 'Operation not supported' || return 1
+            echo "the file system of $2 does not support labels"
+            ;;
+        *) return 1 ;;
+    esac
+}
+
+#
+# probe_setfiles CONTEXT DIR COMMAND...: run setfiles and check that it
+# reports that DIR would get CONTEXT.  Skip the test if it does not because of
+# a limitation of the host, and fail it for any other reason, for example if
+# setfiles cannot be run.
+#
+probe_setfiles() {
+    context=$1
+    dir=$2
+    shift 2
+    rc=0
+    output=$(LC_ALL=C "$@" 2>&1) || rc=$?
+    if [ "$rc" -eq 0 ]; then
+        case $output in
+            *"Would relabel $dir from "*" to $context"*) return 0 ;;
+        esac
+    fi
+    printf '%s\n' "$output"
+    if reason=$(host_limitation "$context" "$dir"); then
+        echo "SKIP: $reason"
+        exit 0
+    fi
+    echo "FAIL: $* exits with $rc and does not report $dir" >&2
+    exit 1
+}
diff --git a/policycoreutils/tests/test_setfiles_alt_root.sh b/policycoreutils/tests/test_setfiles_alt_root.sh
new file mode 100755
index 000000000000..38de8f05096c
--- /dev/null
+++ b/policycoreutils/tests/test_setfiles_alt_root.sh
@@ -0,0 +1,94 @@
+#!/bin/sh
+#
+# setfiles -r must accept every spelling of the alternate root: the pathnames
+# to label are canonicalized with realpath(3) before they are matched against
+# it, so a relative root, a root with redundant components or a root reached
+# through a symbolic link has to be canonicalized in the same way.
+#
+# Runs with -n (no labels are changed), so neither root nor SELinux is needed.
+# With SELinux enabled, setfiles reports nothing to relabel on a file system
+# without labels, and checks the contexts against the policy of the host. The
+# test is skipped where setfiles without -r is verified to be limited by that.
+#
+set -eu
+
+# The libselinux that setfiles is tested with may be built with sanitizers,
+# which the system utilities used below cannot load: keep it to setfiles.
+SETFILES_LIBRARY_PATH=${LD_LIBRARY_PATH:-}
+unset LD_LIBRARY_PATH
+
+BASEDIR=$(CDPATH= cd -- "$(dirname -- "$0")" && pwd)
+# shellcheck source=setfiles_probe.sh
+. "$BASEDIR/setfiles_probe.sh"
+SETFILES=${SETFILES:-"${BASEDIR}/../setfiles/setfiles"}
+OUTDIR=$(mktemp -d "${TMPDIR:-/tmp}/setfiles-alt-root.XXXXXX")
+trap 'rm -rf "$OUTDIR"' EXIT HUP INT TERM
+# The expected output names the files by their canonical pathnames.
+OUTDIR=$(CDPATH= cd -- "$OUTDIR" && pwd -P)
+
+mkdir -p "$OUTDIR/real/rootfs/etc" "$OUTDIR/real/other"
+ln -s real "$OUTDIR/link"
+ln -s / "$OUTDIR/slash"
+cat > "$OUTDIR/file_contexts" <<'EOF'
+/		system_u:object_r:root_t:s0
+/etc(/.*)?	system_u:object_r:etc_t:s0
+EOF
+
+count=0
+
+run_setfiles() {
+    LD_LIBRARY_PATH="$SETFILES_LIBRARY_PATH" "$SETFILES" -n -F -v -r "$1" \
+        "$OUTDIR/file_contexts" "$2" > "$OUTDIR/output" 2>&1
+}
+
+fail() {
+    cat "$OUTDIR/output"
+    echo "FAIL: setfiles -r $1 file_contexts $2: $3" >&2
+    exit 1
+}
+
+# labels_etc ALT_ROOTPATH PATHNAME: rootfs/etc has to be labeled as /etc
+labels_etc() {
+    run_setfiles "$1" "$2" || fail "$1" "$2" "failed"
+    grep -q "^Would relabel $OUTDIR/real/rootfs/etc from .* to system_u:object_r:etc_t:s0\$" \
+        "$OUTDIR/output" || fail "$1" "$2" "rootfs/etc is not labeled as /etc"
+    count=$((count + 1))
+}
+
+# The same label without -r, to see whether the host lets setfiles report it.
+printf '%s(/.*)?\tsystem_u:object_r:etc_t:s0\n' "$OUTDIR/real/rootfs" \
+    > "$OUTDIR/file_contexts.probe"
+probe_setfiles system_u:object_r:etc_t:s0 "$OUTDIR/real/rootfs/etc" \
+    env LD_LIBRARY_PATH="$SETFILES_LIBRARY_PATH" "$SETFILES" -n -F -v \
+    "$OUTDIR/file_contexts.probe" "$OUTDIR/real/rootfs"
+
+# Relative pathnames are relative to the parent directory of the root.
+cd "$OUTDIR/real"
+
+labels_etc "$OUTDIR/real/rootfs" "$OUTDIR/real/rootfs"
+labels_etc rootfs rootfs
+labels_etc ./rootfs/ rootfs
+labels_etc ../real/rootfs "$OUTDIR/real/rootfs"
+labels_etc "$OUTDIR/real//rootfs/." "$OUTDIR/real/rootfs"
+labels_etc "$OUTDIR/link/rootfs" "$OUTDIR/link/rootfs"
+labels_etc "$OUTDIR/link/rootfs" rootfs/etc
+
+# A pathname outside of the alternate root still has to be rejected.
+if run_setfiles rootfs other; then
+    fail rootfs other "succeeded"
+fi
+grep -q "$OUTDIR/real/other is not located in alt_rootpath" "$OUTDIR/output" ||
+    fail rootfs other "failed for another reason"
+count=$((count + 1))
+
+# "/" is not an alternate root, however it is spelled.
+for root in / // /. /../ "$OUTDIR/slash"; do
+    if run_setfiles "$root" rootfs; then
+        fail "$root" rootfs "succeeded"
+    fi
+    grep -qF "invalid alt_rootpath: $root" "$OUTDIR/output" ||
+        fail "$root" rootfs "failed for another reason"
+    count=$((count + 1))
+done
+
+printf '%s\n' "setfiles alt root: $count cases passed"
-- 
2.56.1

