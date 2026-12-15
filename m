Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.222.170
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797365400;
	b=rtipTQC8GSx+WSwczEezfXYmVmhZ8O4LpGuiKC2DkzbfimUy5+5FFuYJXmOB/J0FMr8Y
	 9jVLZqIPGbO0Ps5R9IbIKGGCnR7aN++NQy6Em0QsmoWnSs8mZkJx5dbeKdOR+jms/xjjM
	 jREJ7MzznHFHZN9GpasrVirHH0EiwrniROXxYqLxhZUIT883mbHRcmuPX1D8wRGkbkbG1
	 LsgCeBC1TVPYd/vrhEGWZ/WL5m4a/uEN8ZMUc+svGpfEbxSY7cB7xhPpxiAITOsXZHlJ9
	 IMaBn5mvNUXbuUIKIQC3TykgPI6Eu9djBwLsGTW1nBJPWk73LnLGOdPuEt1YLLU1ZaA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797365400;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=4VzFXHJnMdIdFQ7Dy2ifuGTbQd62PklDXGLS5EZEqRY=;
	b=NlAqVLpiM+pUAbN6zp152k5JUssiRhm6BHANWd/kyzCCoTGm4rPjmLCGCc+cIyiFsMcU
	 PckqzorvBOlAbD87QIzcDErLMviWi1UPn2TswSqAhS2p87SNraWAFe78m5CEdboJx3FgI
	 f48uWqjIvPfWo56LHtwqtMshrN6NNdpXkn+r3l8BsDw5s80YRtP37TeOrrXbcgErZMKCz
	 7SBwAAaiDE8Kwdx8DxxOc9BjbdVf+SkJwokudCW5guvfeggDALSPuCPokCPQ8we3uoaIx
	 xJLu22ydl69AfbOZzcKHNGS3llE4NoUm0ccbw+r4XxiK5LJa0aNYlI09oYRoSzXmqAw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Nn2EBGms;
	arc=none smtp.remote-ip=209.85.222.170
Received: from mail-qk1-f170.google.com (mail-qk1-f170.google.com [209.85.222.170])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8103F606A326
	for <selinux@vger.kernel.org>; Tue, 15 Dec 2026 20:10:00 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8103F606A326
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Nn2EBGms
Received: by mail-qk1-f170.google.com with SMTP id af79cd13be357-94c93485068so94588385a.2
        for <selinux@vger.kernel.org>; Tue, 15 Dec 2026 12:10:00 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797365399; x=1797970199; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=4VzFXHJnMdIdFQ7Dy2ifuGTbQd62PklDXGLS5EZEqRY=;
        b=Nn2EBGmsPkLtN5q5dsMR5AYEsr0vIeTGSDJJ9fL7LRW3ybWiuXqy79Wjo9OWRBUrbP
         7JGUvv1I50EQCKhkCk11MdtewPKO4ZENi7OPpwH2/o4MA20g0G9a7Yi8FqCtr9/s8tln
         h2pDcKB0El/LklbQC0nw1Ayma5J5tJl65FaioffGjmNoTpQsbIDMt1e8mdHooStNeROn
         Q50yTyb+f08yKNlkg0HXfuNkvp9Ft4nMotXzNiArUuykLpMVNOnbw9LwQKToxNsvKEts
         Bw/DCQdyzjiNmsteVtGeT3eRyUH6lqr7KCW3uWFomg9xhgTZwXNDbxW0lv5fzkMK04MP
         GJow==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797365399; x=1797970199;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=4VzFXHJnMdIdFQ7Dy2ifuGTbQd62PklDXGLS5EZEqRY=;
        b=X0r6A6wMxEenKogj1YLBxU3Cr/Ds+JwhVpdhi9FxCzaOW+wM+VykW2/guhTpprWPQD
         /HAENDNmzk21JwBvRrbuXZ25VcBISQigpdgpmn8KyOiaMLakoqRDEjYCi19lBNPaB5ES
         pZmKHMG/XfsdUvqNCWij/HiYLWF+ruXInPrh6E+jhKUZVSNkiTvsBUEJ0XGdOxG0JTvX
         CQRwwounUc/U7tLOKCqCsWUCqrX+W8DR1WbM//6VoYtaoBkx4NfuJJXTmE3thHFfz2SI
         0hhECbIn+wB3NZyo+egRiyzM7VhSxsdJdrK18+t63zoPQbmtH9FBGDBUvp2QkOb7loSU
         OqIA==
X-Gm-Message-State: AB4q+uFxbF5HE5XCcuRuyGiJ/5Fb9YJEzJxw5cW6j7UmtzfrdLjgRtYW
	/1iuiLPfXMwIXhbxyIV1bKQetvTJA6MxBAarj36vuSrEyDdwiRYPtyUBiYkpSrMI
X-Gm-Gg: AZFdTZfD/ZYitWgm6Tvs0Ito7X2xeqVrBtN27rBeaVr3kVhMJeQxDh1qNKWFcsNVcxh
	IRd5m7HkcPREvKZBdVKvx8D8hrQEptz+rtXAENqnFdBKi6HNwOfAmGw5p5bNYRPcYSgg7YKysNI
	wSpEUxEKspzqKjeHgCel7KcIEolN29vrxVNDdkzxBG+XGASlDU61cjZrQrxpZHXhqWzv+tWS8Gs
	RX44NTR9320IbDq2LpGQeWqPTMwotZAv1YTfCygTUjEqvPfopxzfRNxBwqfN5FlhlZC9YfzDe60
	4WL+vbakvuEmzrgkgDmnFMU+scDZV5XGN8YhUMeSj0LJlCaMC9i8XXXnYymk+Uoxzz86bytWGp3
	A+v/efqr82yUCq9DrWTSGevMtfWg1g5PvurCV0UXBVA1oszghLJJ4V+NXdvrJYo+uPpMZUQqFDU
	MpbCPOQo/QSv5FCkpCH7572Cs8Qvto5XP/RcRpOW5bHvHkr3hiQGvkvgBXKds1lpj7mrHePr5UL
	BgviMw+0GgAztoJvRPHwg361CRGN+VwZf9BcA/gckgG/V83+ctykFs2wmvzlOuWb77oP9mfctKP
	SDCUwdIQTwW35XrRYTz9oGLHfmSEdyDAfrjS6Le/wJWSSa/X4oGqklvHjKqUl85uw7hjnMJYSvI
	Pm+dObSMZfvtGnZITt0/9uk5JRZtr18Uui2dEq4Gr9O+lLtbgns+hGFI0prDmgjWeC08WRDXe4w
	LnGOMMwlwoBPdKXB7MbrvgoVotP8F2WS1WbPVbgz/hXh/QvblcxqeFRctVC+z0k5K9GsEG
X-Received: by 2002:a05:620a:7113:b0:94c:9233:ed54 with SMTP id af79cd13be357-94d4a1d4bccmr44928485a.76.1797365399342;
        Tue, 15 Dec 2026 12:09:59 -0800 (PST)
Received: from fedora (ec2-52-70-167-183.compute-1.amazonaws.com. [52.70.167.183])
        by smtp.gmail.com with ESMTPSA id af79cd13be357-94d3f26c51csm23112685a.36.2026.12.15.12.09.58
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 12:09:58 -0800 (PST)
From: Stephen Smalley <stephen.smalley.work@gmail.com>
To: selinux@vger.kernel.org
Cc: plautrba@redhat.com,
	omosnacek@gmail.com,
	jason@perfinion.com,
	jwcart2@gmail.com,
	cathy.hu@suse.com,
	Stephen Smalley <stephen.smalley.work@gmail.com>
Subject: [PATCH v3 09/42] policycoreutils/setfiles: canonicalize the -r alternate root
Date: Tue, 15 Dec 2026 15:09:04 -0500
Message-ID: <20261215200938.397364-9-stephen.smalley.work@gmail.com>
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

Reference: ANT-2026-93XS0ZCB
Signed-off-by: Stephen Smalley <stephen.smalley.work@gmail.com>
---
 policycoreutils/Makefile                      |  2 +
 policycoreutils/setfiles/setfiles.c           | 21 ++--
 .../tests/test_setfiles_alt_root.sh           | 98 +++++++++++++++++++
 3 files changed, 113 insertions(+), 8 deletions(-)
 create mode 100755 policycoreutils/tests/test_setfiles_alt_root.sh

diff --git a/policycoreutils/Makefile b/policycoreutils/Makefile
index d33a19055986..1618c50de386 100644
--- a/policycoreutils/Makefile
+++ b/policycoreutils/Makefile
@@ -13,3 +13,5 @@ all install relabel clean:
 
 test:
 	bash ./tests/test_fixfiles_exclude.sh
+	(cd setfiles && $(MAKE) setfiles)
+	LD_LIBRARY_PATH="$(CURDIR)/../libselinux/src:$(CURDIR)/../libsepol/src$${LD_LIBRARY_PATH:+:$$LD_LIBRARY_PATH}" sh ./tests/test_setfiles_alt_root.sh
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
diff --git a/policycoreutils/tests/test_setfiles_alt_root.sh b/policycoreutils/tests/test_setfiles_alt_root.sh
new file mode 100755
index 000000000000..8127e55507f0
--- /dev/null
+++ b/policycoreutils/tests/test_setfiles_alt_root.sh
@@ -0,0 +1,98 @@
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
+# test is skipped where that keeps setfiles without -r from reporting them.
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
+LD_LIBRARY_PATH="$SETFILES_LIBRARY_PATH" "$SETFILES" -n -F -v \
+    "$OUTDIR/file_contexts.probe" "$OUTDIR/real/rootfs" \
+    > "$OUTDIR/output" 2>&1 || true
+if ! grep -q "^Would relabel $OUTDIR/real/rootfs/etc from .* to system_u:object_r:etc_t:s0\$" \
+    "$OUTDIR/output"; then
+    cat "$OUTDIR/output"
+    echo "SKIP: setfiles -n does not report the test label on this host"
+    exit 0
+fi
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

