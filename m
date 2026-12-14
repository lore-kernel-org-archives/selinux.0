Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.219.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797275860;
	b=j0j/nG4fWJE5et0HquowQVP7bDc+hHORYvrG/wIkEIIyMi1wHaF4EO+JuCDZO+ARBq/9
	 h4eDy2tNLlxbIaHChho9RtViEYpqtkgHOR950xVD0fTMAnElf+3mkqJBST5X79P0V9CZ+
	 rB4YeoMmj0jVaWYVooDG6x/rH7I7OFQmiQCbogWRrVoMq0aztRlcs3VFibV1XBCTWE1Zx
	 aihlyTWx09mkxuIXJiseeepP+FeSavwbPCJ2ykQcDgmBacRFTp0DQcbXwO6ZP9TEMuopP
	 YDd+zrUOyWS970hRdSzq/J8o6iDcS331hOjm2+kPQpN3bNLQHDZ0XxpDrS12i9N99Vw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797275860;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=hg48QxTkfZ+GZuXbH3PbElo4NGTaua+ltApGE1SMSEE=;
	b=4+lewkWTEuXfotEM1jfyWNewTSG4VtV0bPibRQ07u4g6N3kJ+e3NhHCputzkF5HoN9J/
	 gg32qWBig1M3aXlSh6TPITU/fGFwzOw0/c/QUE8Ue1Q/ydmhkCntb+/9T7vssSrvApejR
	 avOgbcPX+8QNWwRMXmy2TkydmHk9alZeBmFtHf8m21BF6SxXMZJvJ9XK464kawDoJ60fj
	 q7UzWaDOLUWCmPZlcR1AUqvhjRDsqDavfpFjz/zztEJZItGmh5UHeB/zbaznoet8BMKqy
	 FexBgGjizcGfr3NtcBQfF7OE84+d99zX5d36XV/+4dkIi4sZy0A6Es0uxUfhJkIlItA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=y1ilpL9i;
	arc=none smtp.remote-ip=209.85.219.41
Received: from mail-qv1-f41.google.com (mail-qv1-f41.google.com [209.85.219.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 73495606A31D
	for <selinux@vger.kernel.org>; Mon, 14 Dec 2026 19:17:40 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 73495606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=y1ilpL9i
Received: by mail-qv1-f41.google.com with SMTP id 6a1803df08f44-921d556c05dso4502086d6.0
        for <selinux@vger.kernel.org>; Mon, 14 Dec 2026 11:17:40 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797275859; x=1797880659; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=hg48QxTkfZ+GZuXbH3PbElo4NGTaua+ltApGE1SMSEE=;
        b=y1ilpL9iKVIC7yF3dMJvynh/Un9n/iujlFRlP7MvQw0HulzYpxpPKjQ5YBjXmoPNk1
         U/ZEXKEK6VNzmOEumZThXkV7TkZCzC+gTCJp6SwVZKvwbLi26F3s1sF2Kk5O/OORqs9Y
         c5qGpRGni1UhnnTtvFPdHbnG4vEOzWF5BKIKrjRZsK/ycpkMElhl6Gs2BmTmc76Lmjyp
         0S+VT9ACUaHHxbqCgOYHXy15s7ipnTvQ6cIy8pHEWbUSjrgPAqxL6XtysSxFBudLVWDq
         kFLeCAKO4MNRjCghMTZAONaLt6lQYXri0zFVNKeK/NGaibtiC/UU1nhs6t3aPxkt2UvV
         0euA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797275859; x=1797880659;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=hg48QxTkfZ+GZuXbH3PbElo4NGTaua+ltApGE1SMSEE=;
        b=a98ybyADHodcF7Zpjdm9fXF/ZR2GLz38mjcKFC4jQeBPf6vWESNgnB42zbhab86SNm
         F2GOA5kSB2s0osnuvkqANbvKwFR+F1bc/yhuU+iWAs1zo/Gpvwjm7m8xDSnMIq+JAEVP
         BLePWsQugmhQOVY3e8dvQGTQ6c2J7u5Yl39AvilnXmtmEdo1LS5ZGlGhquQVy58TrZvA
         91RMov0ywY26cXM14zsLdQ9tXW7Dzc52bf7GY5SGEJ+bzbFow8WyYfkGZLv/hUb1+iXc
         MsttkoGWjfoimwH7VTafwLHMtp+ZNIySsvs/soe6L4nPcJ9R7IaUVOARBZ8Dx86v+pUT
         JXHA==
X-Gm-Message-State: APuU4Z+qoU/30gGZnRRbNAWTzpZKPoNSmnHY1oPimv24ebsEJbnR85YN
	iP8pEYuDjK5LRcfZtygzPyzTI/oc0ZtiWsp6VC4jQuK7zWBiQltNfM/K2S+TC0l3
X-Gm-Gg: AZFdTZfWmFecRmEaiCElR87NworB9Un/JwDMcroOPzblaA4Md471PHAY4GTpyeyKi81
	5jL+iT47dJjl+uaIple+wmYeNgqBluXi/Jjo/5KDKjG9OJ7rDe52qHMdS0NS5LfhNpenE6JGuoo
	/upE1M5GbhOmff+HQ12IpBsVLEBnLFV/krTrsnGQeJfquwiKOhS5XYYrndWysazBLR/dzVTyKa1
	9/MAEuy/4BRyVU4qbCCmySgSp9m9WITxRKv0HWSaY55/PGJO4Pil0A5HeMUw2b1kJB3vuztYnx+
	X2eQ7IGORjkc7nVUAy7U+l0G2wDDx1PC3YGBbg3tGE/wjzFNglxSAnOKO9Y1ZTja3iNnnwZrFiZ
	zkYxg3zGSwVSHUKNUBKdXg7Ijoysr0vM0H1fSjTfbU9qqRIjGwSHOZ6+Cuj2Vy19zTscja4JG9e
	i7mMW3RYE0KpFXqooaE3UDyx+goiVwJe3JqPbUEoKs2q9f0zkwT5gsQkIImqYIRg0B1kQKj9kn+
	Hqp8+IN4Nerr3gROBrgxFTKb9zTsKZTF1hM2SJrWAI+8Il4yvGiRZYPHmJN/5c4uk8dzpdiBzzC
	0Qeqx7EohwoRnWGwQQJKkETtpX/bv8MdrfW5n6643ikWIOmM8I13rhNhQJ6s3cfHtWfWbhinA37
	i9vO7S9DmGtV7rMJSYqBUYvjQnQusj+chVBaWh7wOwke/UbT0QaSQbJIIVwwwKTork/zmSb12hT
	vo/pg//M+IOgxDIpS6J3rou0ZIN6Oz3fcetGn1cSLSB9xyFUM34x+IuJpOEa8bBO4oXYFNtA==
X-Received: by 2002:a05:622a:44e:b0:535:16c4:7304 with SMTP id d75a77b69052e-5602fe199e2mr294721cf.12.1797275859269;
        Mon, 14 Dec 2026 11:17:39 -0800 (PST)
Received: from fedora (ec2-52-70-167-183.compute-1.amazonaws.com. [52.70.167.183])
        by smtp.gmail.com with ESMTPSA id d75a77b69052e-55f2fd49a91sm47384401cf.13.2026.12.14.11.17.38
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 11:17:38 -0800 (PST)
From: Stephen Smalley <stephen.smalley.work@gmail.com>
To: selinux@vger.kernel.org
Cc: Stephen Smalley <stephen.smalley.work@gmail.com>
Subject: [RFC PATCH 01/33] policycoreutils/setfiles: canonicalize the -r alternate root
Date: Mon, 14 Dec 2026 14:16:29 -0500
Message-ID: <20261214191702.217800-1-stephen.smalley.work@gmail.com>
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

