Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.160.171
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797452784;
	b=325OGCWudpDaHJSF6CYP9h3cl6e/s9sbE8JqISE2cNi/KB6Roli/+NPb8RYzX2ji/Jpl
	 C30rinLGuHJG7B+P/iyDfF8Ma2JAzml8IMkSK4JwA2vvLKn7mt+6jCWauoD1jeWX8zG+J
	 J/vA91uWYCF/RvAxoiCp4cMo3NBh4xdTv/M5f6aR5a+ShRt6kCAn8k97E6pHLUm1iJfB5
	 3KWgLhD5q6vkmj2twVbuIvp/H5o6B28ee+z9vqlzqczPSdMtbAkXAHpG8v4p9tx3VxiUd
	 f/xR4ALujze40YbPYfIwfH8GETbKsl3rVcdO9mrpG6NfoD4OJWQOM/YsFSSt9H8hJZQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797452784;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=blwKASWjyASAkkz9Sjydoqfxb5tPcCBJJP6G3napVt8=;
	b=m8diCEWD9iAjxH4riO8E4TYp8rwXpTkW8Ke4PQ+LTl9hHj5yWKP5nKCa44NJliHFZrP8
	 77zv65WrMGOthEeetajzx41pXEsZBwpzR3shKCv12dlTGcBswgMFqFaS8ZirCz2ifi+Go
	 dZ7MtlBak8VLL629eBQu5gGSt/NgYeLZEybaRjjk5si97Bq+XHITnZHu9ntM8yJqKSLyD
	 dNS0D+T1jW+UCWxU9gR1MYERt0Wm4zIUzCFHZN7fHVjuOjQTcxHeuOQ5zh1+7kCOCYmJo
	 jsQbBUbWS2HwwH3bOMBcup8ZPq9gpPf4rquGKj0jxgTvbbcfxDDCByR32vRL1MfQz/A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=z8VY5fd5;
	arc=none smtp.remote-ip=209.85.160.171
Received: from mail-qt1-f171.google.com (mail-qt1-f171.google.com [209.85.160.171])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DEC2C606A69B
	for <selinux@vger.kernel.org>; Wed, 16 Dec 2026 20:26:14 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DEC2C606A69B
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=z8VY5fd5
Received: by mail-qt1-f171.google.com with SMTP id d75a77b69052e-5602618c06aso896661cf.0
        for <selinux@vger.kernel.org>; Wed, 16 Dec 2026 12:26:14 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797452774; x=1798057574; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=blwKASWjyASAkkz9Sjydoqfxb5tPcCBJJP6G3napVt8=;
        b=z8VY5fd5Os44V1YynT9mmPbicZ0rkXYOkyyfEHRBmNsCkNEUuLmHqKExdMXhhDfkHZ
         poaCUvXLZdcMIs5WHaUs3PkuxkWRi53tr4OK5dPfspq8g03QTj5hkEKaqAP3nlVEAFXD
         A6TYT+MnDxRW+xuxrJ5ZHOQgAdkh4Qei6PGTVTGc6nbqFyDmzlzjIdQaCBX7oA+qdEnw
         jBN59p/VrTerLllPUOEhZDX3BdAgrBI4YUGu6KfwLX8zvQdTAlp30oODm6CjkojYrD6p
         XeaN8mEBonXS6GZimOscA3CPkzRST7g13jKKoNaWxmaWVgpF3x0MCPpxIL9RjSvxKj4K
         9jGA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797452774; x=1798057574;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=blwKASWjyASAkkz9Sjydoqfxb5tPcCBJJP6G3napVt8=;
        b=ao+7MsMpsBaLyqb3Vxd0CXGRHiAk9kfLMwKHsgTjAQXd0dapbFu03uvyZ9iDsWGBOp
         LqZLc6pJUQ5cdZrluOtDviSBsvK5/7yqf1f6rbCB44MtA71wFchzGRWRSQWOuSUv2s+V
         OkAdHyo4CprH+zXcBh9f0qTV1G5nl62bx7aEAy1kmD0Mr1t9Mm64jg2/KljhuGxFc3DA
         yo1rmS1CC0DNBsVdCOmxbX13YX+9wdg5X3fW+9b+IbV47UurabKF8t2M5Rzi3XSqF7f4
         Q9phI0cX9BOHzkRisRCSFO+d1w7CdXxxB9+1jP/XWLIQJtVuDxqVOBQ3VdMVS7FGiXCJ
         dJdA==
X-Gm-Message-State: AB4q+uEMOdtS3xwSAzgoqzZI/bhBnU7WGiaffmobdUUYABSZ8Z1t5fHG
	2+C8PBTCVT0k7gn8iFZR7Qm+uL7iFxAghcfUT1ITXEsShqHSLYmJmfAMMUQqedbR
X-Gm-Gg: AZFdTZeHOcT9AoYjWL2VwfKHPXo1Qzw6XSfsOR3K5hqbbZM9KlFl1Spcbpbo/lPqlnP
	+9bl6XZHai8W5EN9KVjRkJNt2uqtxDxy5V6XILMgyImrAr0zLmApryd65klpWkaPTp3Sm/PNpMY
	wxcgSXWRxrEmgbfhioCo23c2idshjsgPXNz7ZJ5fiNp/w3KwkFYP4/JzpouAW00/Oo+FScXh6Fo
	uAvbE8+7lZYPsWPV8lasaOCyRYRgHqn+XwWlYJ1586j5S5RJSeQkPmgUv/7ak1CU2/I2mf5y2vu
	ZhpJ8z4n+lzpRlIIIcRZ89VNyvuSNPNhgY2s7LIv0i2E+XSkJmgFVtHr7D39HWfHuj6SW0iDgxH
	bFjqVX0sUzvZF+q5u9CdDMEW1etqZ6SyhxAaczsIRqo/3ZaxyQnGpmyj/jYXZezMQ8kwWzlzlpH
	jDMY6NAfS5uiCvf5pWlXThVU1sIe9bC/Fhc/6I9RlY+93S8YCO2dVpa3yx6AVs7ShqI+XYydzHc
	FKM87Z47xB5Ju0uYrP5cWmsGm+23FM04zWBRZiGuHIcb288pWGz+0h5TYw8FmACQvVtBbaBbe2G
	nTErXPKcaOp60kPPscsS3UWgESduJodHs8ui8Pvu+XcDDoHunrB2O16C4VkBVcCZn4uy85skn/q
	pYsxOi3YkBtAApetqibc/s/qTwGY0J1IwFxg3SmDrXZOHRvtWELdtV6FaCY1rLEHE0RRS3B+cZr
	/r6XHbv68pZoEQzfnAxqZCNm0hD6SJZiUJsTjiv6ZQWeUQZr7rz9OiObGp5Oa5rjbTwTTK
X-Received: by 2002:a05:622a:251a:b0:560:2bdb:187 with SMTP id d75a77b69052e-5603dde1a34mr61113511cf.41.1797452773779;
        Wed, 16 Dec 2026 12:26:13 -0800 (PST)
Received: from fedora (ec2-52-70-167-183.compute-1.amazonaws.com. [52.70.167.183])
        by smtp.gmail.com with ESMTPSA id d75a77b69052e-5603e0b1e4dsm26717041cf.19.2026.12.16.12.26.13
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 12:26:13 -0800 (PST)
From: Stephen Smalley <stephen.smalley.work@gmail.com>
To: selinux@vger.kernel.org
Cc: plautrba@redhat.com,
	omosnacek@gmail.com,
	jason@perfinion.com,
	jwcart2@gmail.com,
	cathy.hu@suse.com,
	Stephen Smalley <stephen.smalley.work@gmail.com>
Subject: [PATCH v5 02/11] policycoreutils/setfiles: canonicalize the -r alternate root
Date: Wed, 16 Dec 2026 15:25:45 -0500
Message-ID: <20261216202554.1160380-2-stephen.smalley.work@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261216202554.1160380-1-stephen.smalley.work@gmail.com>
References: <20261216202554.1160380-1-stephen.smalley.work@gmail.com>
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

