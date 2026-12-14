Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.160.181
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797276832;
	b=FfBnX6A/zZyROV2OwuYCffx4HKnzCXwfpnd7jlciLXOueusDnFwSaEg44lCE6hz4FxPM
	 ua3t09xQThSpmXnGPT+iYGZMAByoONJ37YJwQkSNzYFQVZ6ch8KeNHDttdMWujjoPnpTq
	 zN2v9n5Wu2g4F+Q+WvfxyGe74yOn+SdjD5qtJfqhTZo3GIKmWzDPMwX0sLtXERfVxdYL9
	 tkUjct4xrjio5OvI8YP+hdU91AuLbpKa04yW2D55axFg522ViX5tzO4fkDCqUL57Id9FD
	 x9BXmrj1f8rFvGZ4zC+W+LTN8yYNGN+2XvwsHdDtvpObc9ENvQpcoVqZ8nV2VoLT8Rw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797276832;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=hg48QxTkfZ+GZuXbH3PbElo4NGTaua+ltApGE1SMSEE=;
	b=aPIvIrSiTVQ7qmWWnXEGQRp+wPsEDrqq62uFKT0bNdv1eOHbkRhY6H0dv3gdyWbwHkZc
	 N56quDa/EaWHNIupcKnwEm+jNTHWuLNH2mIxck/1Nt5ii90adZnjvZl3fnb+zzA1ZMA8q
	 KIEkfP3FHySsYYTvmyb8zsqrB6Pb/A30XzBP2hyQ37ItlzbMSLfmUSTaradP05tzy7A9v
	 iUYuU0Se/bf6lTZ6235SALUkVY4aV5175qII1XNlUWM11yXqH0ccu9RkbLtwbeuM8jhEu
	 vUPYonU6UKLx6d6ukV25ay075mb1F3H7aD/QUbD3CVgRjdlHOWb7ugYWedPhLr+i9ig==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=lsKFs2hw;
	arc=none smtp.remote-ip=209.85.160.181
Received: from mail-qt1-f181.google.com (mail-qt1-f181.google.com [209.85.160.181])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 662F8606A31D
	for <selinux@vger.kernel.org>; Mon, 14 Dec 2026 19:33:52 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 662F8606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=lsKFs2hw
Received: by mail-qt1-f181.google.com with SMTP id d75a77b69052e-55fd54d5d91so17392921cf.2
        for <selinux@vger.kernel.org>; Mon, 14 Dec 2026 11:33:52 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797276831; x=1797881631; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=hg48QxTkfZ+GZuXbH3PbElo4NGTaua+ltApGE1SMSEE=;
        b=lsKFs2hwLp5flNo9K19SHrpt3Nep6DXxExgRg5/Zt29bNYNrOQNXV9Zg+9t5wosu6M
         z1g9dF4zyif+7EpAtxZRGIsnnl7iK1LdAO3pYz0Zm4AyRDOa7V2JKFBsRfHhQn7ry2mF
         drzlE0sJ7D3hhTpGwULy/iYZMzS3lT2MVFMRlmVUOG9PkXD7UdtNHQy3gVE86DSnpgv1
         XE5kpYsI/xr1N6lPlrYv0hNA4wmHrbripFbtuaarqGgI5sbvRLqMNxfL3YY5fmxhrnR7
         febZRd5JB3j5NbrzV+F5gztXGGgnK3NCXWvhoXX1itQ/f1gCFvO5mu2+WbnHp7XGrewx
         6e+w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797276831; x=1797881631;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=hg48QxTkfZ+GZuXbH3PbElo4NGTaua+ltApGE1SMSEE=;
        b=zgP5kEAr2mTb4AHaNNfqnJATqacpjnI05PCAIYHNRTUDKGLu37QoH/n+gIOraxQF2j
         ylXdFFLO3A3DzbqqSBm9r0IQAar8A4oFL4MiEUFunYuMvGW6HrsWwn8N81so96+lfkTO
         JPCbcPw1lm8qFLA6T0jmRucB1k9z1FyVkSKTJBi4s5wXCHHFQRbrCbrN/EB+F8GShRbI
         xtQM5Ec4tRYHDfjGE331MF4U45NVbPXDm7VEE2SkpsE2ZXvtzHGC8cMuLlg7Nh9gbEu/
         FnfZfz/7FDpPQqVl4J1R5MzSCfBRMy5Fi50P8swtbWnGeqsdkhD8lwswMQnNtLiJLcN+
         fUFQ==
X-Gm-Message-State: APuU4Z9iyEpYYlSmIvIf9z7U9ePRrzgT5vR96AXEMZN+HXY/hEBi01PU
	ubitAvFvWUwRbDGwFK8zS4Hiad/lFaFfHxNqbneXLmTSjnqORl/sQBPQbXcR8yX8
X-Gm-Gg: AZFdTZe15HTbgEwqJjsBFK212cBXCOk68bJtDQ1OD98H/dP1ifzoAUvUSWPIityiUUY
	2ZZM0kc/rEBJiQi4svTPD3Cm99oKcAhbGyR9wEK5oPj+O5th1XsPUlI+HRx84svR4OjjVybuiNV
	rgZUAa5NNzzCfhR6BCUIVQeXl9HfmBl9eC+wDuMOtOSDXkf6Qp7sQWwiNaful9TZoBqmdMI8nj0
	uC1zKE7Qc8SPT3mo5hwDHDFwGaFh3qewhr081c8Pyb2T/rGyZVRo3YUmGC4yG+vRe6LWRyhUakl
	TeUK5fOQoEM/+TwG0EYhq37XehZsM34sxQ3CnKyGLVIptim0jg6hqj/jtugUrluYWe9lUXBG1rf
	+VbC2yTUG5UzTFM/nOuNm8/3AnfEjIePFWHJY/be+Dm3pk1/PGfuRx50aD/gFh4CnjDAJgd/1Sf
	fX7xaRbPRqQhKErfZxC9doilMhgUBm5qb3i9jUfkV90xpFWyJ3ej0qIbW7zyPbriyaSY2OFUEQE
	KK0JPXhx2s7zAUDquEMay119l7InFwdPH2ZmwCMfyOwaahcl2WjUlhhkJwX9uuW5tj89eSaEDYl
	KrQ+bYDVwWJisuhaXJwCVkrYg0VnrvHIlmOE4TNL/eGBpee4QTYLmXRCmvv28DYKoG0/RFR8H/q
	JJgfhYWfTQM7UBOghTrwEplk+omIcTkxd9gJJSgDOm51zrSAfCTO8kDu2Tf52a0eHUSmI3RE115
	fLgMG2aOf8m6bv0F9UOq0i/KwNvyuCVXWb/i7sqVJ4/Y75Rfm6mGqNYyqnyls4xqXNt5187WppF
	hOVPvwhT9F+x0B1uQ==
X-Received: by 2002:a05:622a:1791:b0:55e:30df:da8d with SMTP id d75a77b69052e-5602fdc9292mr1429841cf.35.1797276831272;
        Mon, 14 Dec 2026 11:33:51 -0800 (PST)
Received: from fedora (ec2-52-70-167-183.compute-1.amazonaws.com. [52.70.167.183])
        by smtp.gmail.com with ESMTPSA id d75a77b69052e-55f2a4e198esm47996151cf.3.2026.12.14.11.33.50
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 11:33:50 -0800 (PST)
From: Stephen Smalley <stephen.smalley.work@gmail.com>
To: selinux@vger.kernel.org
Cc: Stephen Smalley <stephen.smalley.work@gmail.com>
Subject: [RFC PATCH v2 01/33] policycoreutils/setfiles: canonicalize the -r alternate root
Date: Mon, 14 Dec 2026 14:32:20 -0500
Message-ID: <20261214193253.234257-1-stephen.smalley.work@gmail.com>
X-Mailer: git-send-email 2.56.1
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

Behaviour changes: a root that cannot be resolved (a dangling symlink,
EACCES) is now a fatal error instead of a per-file one. And
"setfiles -r LINK spec LINK", with LINK a symlink to the root, now
reports a mismatch where it used to label the symlink itself as "/";
"setfiles -r LINK spec LINK/etc" now works.

Add policycoreutils/tests/test_setfiles_alt_root.sh, run from the
previously empty policycoreutils "test" target. It uses setfiles -n,
so it needs neither root nor SELinux, and it fails without this fix.

Reference: ANT-2026-93XS0ZCB
Signed-off-by: Stephen Smalley <stephen.smalley.work@gmail.com>
---
 policycoreutils/Makefile                      |  2 +
 policycoreutils/setfiles/setfiles.c           | 12 ++--
 .../tests/test_setfiles_alt_root.sh           | 71 +++++++++++++++++++
 3 files changed, 81 insertions(+), 4 deletions(-)
 create mode 100755 policycoreutils/tests/test_setfiles_alt_root.sh

diff --git a/policycoreutils/Makefile b/policycoreutils/Makefile
index 9186a9efe909..e3a06dffe487 100644
--- a/policycoreutils/Makefile
+++ b/policycoreutils/Makefile
@@ -12,3 +12,5 @@ all install relabel clean:
 	done
 
 test:
+	(cd setfiles && $(MAKE) setfiles)
+	LD_LIBRARY_PATH="$(CURDIR)/../libselinux/src:$(CURDIR)/../libsepol/src$${LD_LIBRARY_PATH:+:$$LD_LIBRARY_PATH}" sh ./tests/test_setfiles_alt_root.sh
diff --git a/policycoreutils/setfiles/setfiles.c b/policycoreutils/setfiles/setfiles.c
index 194dabb842ac..bfadef468a16 100644
--- a/policycoreutils/setfiles/setfiles.c
+++ b/policycoreutils/setfiles/setfiles.c
@@ -55,11 +55,15 @@ static void set_rootpath(const char *arg)
 		exit(-1);
 	}
 
-	r_opts.rootpath = strdup(arg);
+	/*
+	 * SELINUX_RESTORECON_REALPATH canonicalizes the pathnames to label,
+	 * and they are matched against the alternate root as strings, so
+	 * the alternate root has to be canonical as well.
+	 */
+	r_opts.rootpath = realpath(arg, NULL);
 	if (!r_opts.rootpath) {
-		fprintf(stderr,
-			"%s:  insufficient memory for r_opts.rootpath\n",
-			r_opts.progname);
+		fprintf(stderr, "%s:  cannot resolve alt_rootpath %s: %s\n",
+			r_opts.progname, arg, strerror(errno));
 		exit(-1);
 	}
 }
diff --git a/policycoreutils/tests/test_setfiles_alt_root.sh b/policycoreutils/tests/test_setfiles_alt_root.sh
new file mode 100755
index 000000000000..818183b79a7d
--- /dev/null
+++ b/policycoreutils/tests/test_setfiles_alt_root.sh
@@ -0,0 +1,71 @@
+#!/bin/sh
+#
+# setfiles -r must accept every spelling of the alternate root: the pathnames
+# to label are canonicalized with realpath(3) before they are matched against
+# it, so a relative root, a root with redundant components or a root reached
+# through a symbolic link has to be canonicalized in the same way.
+#
+# Runs with -n (no labels are changed), so neither root nor SELinux is needed.
+#
+set -eu
+
+# The libselinux that setfiles is tested with may be built with sanitizers,
+# which the system utilities used below cannot load: keep it to setfiles.
+SETFILES_LIBRARY_PATH=${LD_LIBRARY_PATH:-}
+unset LD_LIBRARY_PATH
+
+BASEDIR=$(CDPATH= cd -- "$(dirname -- "$0")" && pwd)
+SETFILES=${SETFILES:-"${BASEDIR}/../setfiles/setfiles"}
+OUTDIR=$(mktemp -d "${TMPDIR:-/tmp}/setfiles-alt-root.XXXXXX")
+trap 'rm -rf "$OUTDIR"' EXIT HUP INT TERM
+# The expected output names the files by their canonical pathnames.
+OUTDIR=$(CDPATH= cd -- "$OUTDIR" && pwd -P)
+
+mkdir -p "$OUTDIR/real/rootfs/etc" "$OUTDIR/real/other"
+ln -s real "$OUTDIR/link"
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
+printf '%s\n' "setfiles alt root: $count cases passed"
-- 
2.56.1

