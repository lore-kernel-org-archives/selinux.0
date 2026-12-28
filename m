Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.222.170
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798492145;
	b=twzB1ecTYzu+6hOA+404QrTNM2+xelaPuIG9xj+xOAyIQ2tHHMYGekU3c7NgOZw1Udee
	 X4popZBZ534RHgBCDxRvSDgodfn1qDNGQ8y42hV3GAzcmpSb0rpsk0vMYF3gpq+Hbps0R
	 qqXjC2pUdchbG82n3ON9pbeRhOmvF9fduQoYCjmHx4j0Cix99c+pwa+3y1WTcu/ylZAy4
	 Ixf4mwlfWacRwupNg0Iaqml6b+tpdXRCrd3IPIiojnUe8joQBoKFi94dGU9znhAdP/JNd
	 xVerdxvpKqsJpTDN9/XVAFT7/QML1ptv8lZ3T2ONBGYuh5MvNix6izpl8o4E5OKLW8A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798492145;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=biBkiwl/3eYJsXUc3wpBMvu0fy3v6xXWTyzsj/1j4VU=;
	b=4FuUPUGc5m81Y9Ql4UJW/GAR9VOI3krVTCHLionNIW6X+gkNDQv6r4hYkUvDMvdXyDhz
	 51EJuT1kx46kgA77Zp6pdZhcf6RitN9Rm7+803M/pLS7rteT+J9OMzpeLR9wXGCr554cU
	 4tocaxAJwA3rHjI40ByKUZrwgAOIloez6fZpABSDVw1g/q3VfEU8tzSIrLC7wf8VCxLYn
	 5/0+Urg+YE48UVZTQl1BRdes6jV9Kn8sZPYnpMDGm0NYa2/2GQj/vgPnPhD2fKziAwj3X
	 mIhrO+OhJnjCcZR3sN5kiXXnheXf1V1X1Hr8flf8ErYYPZ535/XypT2QKGJnN2Y7Tog==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=b8HqZQFD;
	arc=none smtp.remote-ip=209.85.222.170
Received: from mail-qk1-f170.google.com (mail-qk1-f170.google.com [209.85.222.170])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BB077606A68A
	for <selinux@vger.kernel.org>; Mon, 28 Dec 2026 21:09:04 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BB077606A68A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=b8HqZQFD
Received: by mail-qk1-f170.google.com with SMTP id af79cd13be357-930c0f9c1b1so780035185a.1
        for <selinux@vger.kernel.org>; Mon, 28 Dec 2026 13:09:04 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798492144; x=1799096944; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=biBkiwl/3eYJsXUc3wpBMvu0fy3v6xXWTyzsj/1j4VU=;
        b=b8HqZQFD5IEzhF/rYCp8WtYRkyFFWqeOmkHXAWhbxXbO09h+CcKpGqeLWAbrLBNjB5
         MMLPDUNDZzKsjx5L5xJ6wuPn/TUeekA0JOfXkYJEjEdmLootk2bAt1IHNq4UXI2oMUXh
         CdSvIcNwGBKVzBuMUYYtwIYLTfI9r2sk3gScCs1OrRUZY3OSMSrqJ9xjwb+autujPic4
         JjRQLwQ2X0feb1dZU5bOKbMQ66G8psfzrRihakgxC05hPYx2w4/D1kPzUGCFpfw32+m2
         IcuP8vKSlgeXXQhJeX+HT5S+1g2i5MCE2TPetHzdjhQRRQEIgJcODqo80BpwS9J03Y0F
         G6Yw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798492144; x=1799096944;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=biBkiwl/3eYJsXUc3wpBMvu0fy3v6xXWTyzsj/1j4VU=;
        b=crKgLXKLk9mPRk1FdN+FF3AK1XAXlOCBw5qIWG70zSliGiCspJM+0j8aRfliRQis3X
         OOYhkOpa++S4lGeEMqfThmHNf551ReiR/r8Tny+tFrH1Qs0gjlUgROsdjyrpg0diRmHu
         QLA+yI0iNb/dZOhGbY/+M1wu/xLNX+DRYY+FXusYDH9X1DoA7Qtt21y94wk+aSylDiIi
         aQ7aMcVZbohYQtSjHqOqOcQS0aQi7s6+QiPVatzw2Bvam7by7DRFUgec9FyghSbnIOs3
         V37fHi2zsQ8XZsz2TYyKXg8z8qvgcGvxdyloMKdnntS4rfrsp9ViNLo2ngnznoe8MNbr
         px4Q==
X-Gm-Message-State: AB4q+uGaAUdHFuCPCCCZaziebOpyDCcrqDQvhG8NHUhi8cKcySf8ObDm
	jUQVs7xZkb5wS7oicLSKCrkyzIU4Ulsw+CNILJJp9gSTGc8o2Gz99NVVb0R1Kjbx
X-Gm-Gg: AZFdTZfeMix3dJuMPhI4Iis9lghB/DfLdb9GvVPb43VuLGEIY19Tadai1EnUKWDOA0y
	uOp/zokswn5flbOmIz7zm58Q3L9yn2daCBCSkd/PX20do2wudkuBE3aLXzCb7W+AZp+XG+q1AQI
	lB4aVnAoU1fdY53qtTjujzdKdeTS6lVplh24VdyqUSTSLFsByOXw8J2BtAbIO015wLQggcDlTJN
	KFl+2g3ACxlHeSJGytSomwShQblzpE3GDlxvzfw7zFNUKa4+R2Buqc9Hi6urM6oh7UhOhoRf+Sg
	c5Payf/ldeU2hR4t+n3AWLAvGeT5SJUS5IzmStWJVzv1Ucl6cxQNefA8stUXy5MsdtDV2K7mZwV
	8vjQ7J5oROUwG4+O8HYk1AMd7ShRATRmM9LUQ36c6nk+w9OBqMmo4qgqtijAe990PUsNig0zllI
	/5JyBDmbjv3ajBeUb3kF/kVqe1FVVdS5M6bmHUENthe+S7B+uP8bVZvALLo8A+/WwQoGdST23nd
	oASkykThtS2eX9M/Xxg+7aqg1VacWNu/6Ku/asaWmKEwzkC6rSUiHfIMlNgPPJEwDaK3GgNjM2J
	DleDz9nveHWZUDqoBwFCIoHxUYtFpdUCWc/iKAHZ7Wid2ngzJUZjla4lfM99kv5TZxT7Y4sWzYy
	VoSrqdtqdq77lP6dKPHWz2QF0oe359EkfANTDsZ/5yt/memo8LbH4+csD/syNC8uKTGZBEPjGuB
	D4e3C4whWBE/iJfiXBeyxiLtwNrDQFKVPGN8Qc9JfV88PP8U5bA0yYcmWG7dc2c3i3UUI4
X-Received: by 2002:a05:620a:2a12:b0:93e:84e5:3c66 with SMTP id af79cd13be357-9562ad8df78mr3759244185a.40.1798492143484;
        Mon, 28 Dec 2026 13:09:03 -0800 (PST)
Received: from fedora (ec2-52-70-167-183.compute-1.amazonaws.com. [52.70.167.183])
        by smtp.gmail.com with ESMTPSA id af79cd13be357-951df9f7de6sm2206175685a.26.2026.12.28.13.09.02
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 28 Dec 2026 13:09:03 -0800 (PST)
From: Stephen Smalley <stephen.smalley.work@gmail.com>
To: selinux@vger.kernel.org
Cc: plautrba@redhat.com,
	omosnacek@gmail.com,
	jason@perfinion.com,
	jwcart2@gmail.com,
	cathy.hu@suse.com,
	Stephen Smalley <stephen.smalley.work@gmail.com>
Subject: [PATCH 190/423] libselinux: selinux_restorecon_xattr(): do not follow a link in the tree
Date: Mon, 28 Dec 2026 16:02:21 -0500
Message-ID: <20261228210648.3758819-190-stephen.smalley.work@gmail.com>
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

restorecon_xattr -r -d or -D over a tree can remove the stored digests
of directories outside the tree, if a directory in the tree is
replaced by a symbolic link during the walk.  The next relabel with -D
of the other tree then checks every file again.

The digest is read and removed by the name that fts gave, and both
calls follow a link.  fts takes the type of an entry from the time it
read the parent directory, so a directory that was replaced since is
still returned as one.

Open each directory without following a link in any part of its name,
as selinux_restorecon() does, read and remove the digest through that
descriptor, and do not descend into what cannot be opened that way.

The pathname that is passed may no longer lead through a symbolic
link: that fails with ELOOP, as for selinux_restorecon() without
SELINUX_RESTORECON_REALPATH.  restorecon_xattr passes the result of
realpath() and is not affected.  The manual page says so.

Reference: ANT-2026-UQJ1FXQY
Fixes: 2d814ff4c779 ("libselinux: Add function to find security.restorecon_last entries")
Signed-off-by: Stephen Smalley <stephen.smalley.work@gmail.com>
---
 .../man/man3/selinux_restorecon_xattr.3       |  10 +
 libselinux/src/selinux_restorecon.c           |  97 +++++-
 libselinux/tests/.gitignore                   |   1 +
 libselinux/tests/Makefile                     |   9 +-
 .../tests/test_restorecon_alt_rootpath.c      |  21 ++
 .../tests/test_restorecon_xattr_symlink.c     | 301 ++++++++++++++++++
 6 files changed, 427 insertions(+), 12 deletions(-)
 create mode 100644 libselinux/tests/test_restorecon_xattr_symlink.c

diff --git a/libselinux/man/man3/selinux_restorecon_xattr.3 b/libselinux/man/man3/selinux_restorecon_xattr.3
index c56326814b94..2174c8e6fed6 100644
--- a/libselinux/man/man3/selinux_restorecon_xattr.3
+++ b/libselinux/man/man3/selinux_restorecon_xattr.3
@@ -154,6 +154,16 @@ with the
 .B SELINUX_CB_LOG
 .I type
 option.
+.IP "5." 4
+Symbolic links are not followed. An error is returned if a component of
+.I pathname
+other than the last is a symbolic link, and nothing is read or removed if
+.I pathname
+itself is one. Call
+.BR realpath (3)
+on
+.I pathname
+first if symbolic links in it are to be resolved.
 
 .SH "SEE ALSO"
 .BR selinux_restorecon (3)
diff --git a/libselinux/src/selinux_restorecon.c b/libselinux/src/selinux_restorecon.c
index 572875cd2716..364499df41ec 100644
--- a/libselinux/src/selinux_restorecon.c
+++ b/libselinux/src/selinux_restorecon.c
@@ -410,8 +410,13 @@ static const char *digest_lookup_path(const char *pathname)
 	return pathname[0] == '\0' ? "/" : pathname;
 }
 
-/* Called by selinux_restorecon_xattr(3) to build a linked list of entries. */
-static int add_xattr_entry(const char *directory, bool delete_nonmatch,
+/*
+ * Called by selinux_restorecon_xattr(3) to build a linked list of entries.
+ * The digest is read and removed through @fd, which the caller opened on
+ * @directory without following symlinks, as the path may have been replaced
+ * since and name another directory by now.
+ */
+static int add_xattr_entry(int fd, const char *directory, bool delete_nonmatch,
 			   bool delete_all)
 {
 	char *sha1_buf = NULL;
@@ -439,8 +444,8 @@ static int add_xattr_entry(const char *directory, bool delete_nonmatch,
 	}
 
 	/* The digest is stored on the directory but covers the lookup path. */
-	if (getxattr(directory, RESTORECON_PARTIAL_MATCH_DIGEST, xattr_digest,
-		     SHA1_HASH_SIZE) != SHA1_HASH_SIZE)
+	if (fgetxattr(fd, RESTORECON_PARTIAL_MATCH_DIGEST, xattr_digest,
+		      SHA1_HASH_SIZE) != SHA1_HASH_SIZE)
 		return 1;
 
 	match = selabel_hash_all_partial_matches(fc_sehandle, lookup_path,
@@ -459,7 +464,7 @@ static int add_xattr_entry(const char *directory, bool delete_nonmatch,
 
 	if ((delete_nonmatch && !match) || delete_all) {
 		digest_result = match ? DELETED_MATCH : DELETED_NOMATCH;
-		rc = removexattr(directory, RESTORECON_PARTIAL_MATCH_DIGEST);
+		rc = fremovexattr(fd, RESTORECON_PARTIAL_MATCH_DIGEST);
 		if (rc) {
 			selinux_log(
 				SELINUX_ERROR,
@@ -2141,6 +2146,29 @@ int selinux_restorecon_set_alt_rootpath(const char *alt_rootpath)
 	return 0;
 }
 
+/*
+ * Open the directory @path for selinux_restorecon_xattr(3) without following
+ * a symlink in any component, as selinux_restorecon(3) does for the tree it
+ * walks, so that a path replaced since it was examined cannot lead elsewhere.
+ * Fails with ENOTDIR if @path is not a directory.
+ */
+static int open_dir_nofollow(const char *path)
+{
+	struct stat sb;
+	int fd, rdfd, saved_errno;
+
+	fd = safe_open(path, &sb);
+	if (fd < 0)
+		return -1;
+
+	/* f*xattr(2) cannot be used with O_PATH descriptors. */
+	rdfd = openat(fd, ".", O_RDONLY | O_DIRECTORY | O_NOFOLLOW | O_CLOEXEC);
+	saved_errno = errno;
+	close(fd);
+	errno = saved_errno;
+	return rdfd;
+}
+
 /* selinux_restorecon_xattr(3)
  * Find RESTORECON_PARTIAL_MATCH_DIGEST entries.
  */
@@ -2162,7 +2190,7 @@ int selinux_restorecon_xattr(const char *pathname, unsigned int xattr_flags,
 				true :
 				false;
 
-	int rc, fts_flags;
+	int rc, fd, fts_flags, saved_errno;
 	struct stat sb;
 	struct statfs sfsb;
 	struct dir_xattr *current, *next;
@@ -2187,13 +2215,26 @@ int selinux_restorecon_xattr(const char *pathname, unsigned int xattr_flags,
 	dir_xattr_list = NULL;
 	dir_xattr_last = NULL;
 
-	if (lstat(pathname, &sb) < 0) {
+	/*
+	 * As in selinux_restorecon(3), no symlink in pathname is followed, so
+	 * that every digest read or removed belongs to the tree it names.
+	 */
+	fd = safe_open(pathname, &sb);
+	if (fd < 0) {
 		if (errno == ENOENT)
 			return 0;
 
-		selinux_log(SELINUX_ERROR, "lstat(%s) failed: %m\n", pathname);
+		if (errno == ELOOP)
+			selinux_log(
+				SELINUX_ERROR,
+				"%s: an intermediate path component is a symbolic link (not followed)\n",
+				pathname);
+		else
+			selinux_log(SELINUX_ERROR, "open(%s) failed: %m\n",
+				    pathname);
 		return -1;
 	}
+	close(fd);
 
 	if (!recurse) {
 		if (statfs(pathname, &sfsb) == 0) {
@@ -2205,7 +2246,21 @@ int selinux_restorecon_xattr(const char *pathname, unsigned int xattr_flags,
 		if (check_excluded(pathname))
 			return 0;
 
-		rc = add_xattr_entry(pathname, delete_nonmatch, delete_all);
+		fd = open_dir_nofollow(pathname);
+		if (fd < 0) {
+			/* Only directories carry a digest. */
+			if (errno == ENOENT || errno == ENOTDIR)
+				return 0;
+
+			selinux_log(SELINUX_ERROR, "Could not open %s: %m.\n",
+				    pathname);
+			return -1;
+		}
+
+		rc = add_xattr_entry(fd, pathname, delete_nonmatch, delete_all);
+		saved_errno = errno;
+		close(fd);
+		errno = saved_errno;
 
 		if (!rc && dir_xattr_list)
 			*xattr_list = &dir_xattr_list;
@@ -2240,8 +2295,28 @@ int selinux_restorecon_xattr(const char *pathname, unsigned int xattr_flags,
 				continue;
 			}
 
-			rc = add_xattr_entry(ftsent->fts_path, delete_nonmatch,
-					     delete_all);
+			/*
+			 * fts(3) walks by path, and the owner of a directory
+			 * can replace it with a symlink after fts has listed
+			 * it. Do not touch or descend into anything that
+			 * cannot be opened as a directory without following
+			 * symlinks.
+			 */
+			fd = open_dir_nofollow(ftsent->fts_path);
+			if (fd < 0) {
+				if (errno != ENOENT)
+					selinux_log(SELINUX_ERROR,
+						    "Could not open %s: %m.\n",
+						    ftsent->fts_path);
+				fts_set(fts, ftsent, FTS_SKIP);
+				continue;
+			}
+
+			rc = add_xattr_entry(fd, ftsent->fts_path,
+					     delete_nonmatch, delete_all);
+			saved_errno = errno;
+			close(fd);
+			errno = saved_errno;
 			if (rc == 1)
 				continue;
 			else if (rc == -1)
diff --git a/libselinux/tests/.gitignore b/libselinux/tests/.gitignore
index a2600a9d5522..73438d09a578 100644
--- a/libselinux/tests/.gitignore
+++ b/libselinux/tests/.gitignore
@@ -48,6 +48,7 @@ test-restorecon-digest
 /test-restorecon-foreign-proc
 /test-avc-open-setenforce
 /test-context-check-failure
+/test-restorecon-xattr-symlink
 /test-label-init-failure
 /test-compare-order
 /test-validate-lifetime
diff --git a/libselinux/tests/Makefile b/libselinux/tests/Makefile
index 66e0e1a78f45..612f99920612 100644
--- a/libselinux/tests/Makefile
+++ b/libselinux/tests/Makefile
@@ -78,6 +78,7 @@ test: test-restorecon-digest test-restorecon-errors test-restorecon-errno test-r
 	./test-restorecon-foreign-proc
 	./test-avc-open-setenforce
 	./test-context-check-failure
+	./test-restorecon-xattr-symlink
 	./test-label-init-failure
 	./test-compare-order ../utils/sefcontext_compile
 	./test-validate-lifetime
@@ -85,6 +86,7 @@ test: test-restorecon-digest test-restorecon-errors test-restorecon-errno test-r
 	./test-class-cache-flush
 
 clean:
+	rm -f test-restorecon-xattr-symlink
 	rm -f test-avc-open-setenforce
 	rm -f test-context-check-failure
 	rm -f test-context-level
@@ -264,7 +266,7 @@ test: test-digest-rule-order
 test-digest-rule-order: test_digest_rule_order.c ../src/libselinux.a
 	$(CC) $(CPPFLAGS) $(CFLAGS) $(LDFLAGS) -o $@ $^ $(PCRE_LDLIBS) -ldl -pthread
 
-ALT_ROOTPATH_WRAPS = $(ERROR_WRAPS) getxattr fsetxattr fremovexattr statfs statfs64 fstatfs fstatfs64
+ALT_ROOTPATH_WRAPS = $(ERROR_WRAPS) getxattr fgetxattr fsetxattr fremovexattr statfs statfs64 fstatfs fstatfs64
 test: test-restorecon-alt-rootpath
 test-restorecon-alt-rootpath: test_restorecon_alt_rootpath.c ../src/libselinux.a
 	$(CC) $(CPPFLAGS) $(CFLAGS) $(LDFLAGS) -o $@ $^ $(addprefix -Wl$(COMMA)--wrap=,$(ALT_ROOTPATH_WRAPS)) $(PCRE_LDLIBS) -ldl -pthread
@@ -273,6 +275,11 @@ test: test-avc-open-setenforce
 test-avc-open-setenforce: test_avc_open_setenforce.c ../src/libselinux.a
 	$(CC) $(CPPFLAGS) $(CFLAGS) $(LDFLAGS) -o $@ $^ -Wl,--wrap=security_getenforce,--wrap=security_compute_av_flags_raw $(PCRE_LDLIBS) -ldl -pthread
 
+XATTR_WRAPS = getxattr fgetxattr removexattr fremovexattr statfs statfs64
+test: test-restorecon-xattr-symlink
+test-restorecon-xattr-symlink: test_restorecon_xattr_symlink.c ../src/libselinux.a
+	$(CC) $(CPPFLAGS) $(CFLAGS) $(LDFLAGS) -o $@ $^ $(addprefix -Wl$(COMMA)--wrap=,$(XATTR_WRAPS)) $(PCRE_LDLIBS) -ldl -pthread
+
 test: test-context-check-failure
 test-context-check-failure: test_context_check_failure.c ../src/libselinux.a
 	$(CC) $(CPPFLAGS) $(CFLAGS) $(LDFLAGS) -o $@ $^ -Wl,--wrap=security_check_context $(PCRE_LDLIBS) -ldl -pthread
diff --git a/libselinux/tests/test_restorecon_alt_rootpath.c b/libselinux/tests/test_restorecon_alt_rootpath.c
index bd372334745d..28e7f734bb75 100644
--- a/libselinux/tests/test_restorecon_alt_rootpath.c
+++ b/libselinux/tests/test_restorecon_alt_rootpath.c
@@ -38,6 +38,7 @@ int __wrap_setfilecon_raw(const char *path, const char *context);
 int __wrap_lsetfilecon_raw(const char *path, const char *context);
 ssize_t __wrap_getxattr(const char *path, const char *name, void *value,
 			size_t size);
+ssize_t __wrap_fgetxattr(int fd, const char *name, void *value, size_t size);
 int __wrap_fsetxattr(int fd, const char *name, const void *value, size_t size,
 		     int flags);
 int __wrap_fremovexattr(int fd, const char *name);
@@ -167,6 +168,26 @@ ssize_t __wrap_getxattr(const char *path, const char *name, void *value,
 	return -1;
 }
 
+/* selinux_restorecon_xattr(3) reads the digest through a descriptor. */
+ssize_t __wrap_fgetxattr(int fd, const char *name, void *value, size_t size)
+{
+	struct stat sb;
+	struct entry *e;
+	bool found;
+	assert(!strcmp(name, "security.sehash") && size >= DIGEST_LEN);
+	assert(fstat(fd, &sb) == 0);
+	assert(pthread_mutex_lock(&lock) == 0);
+	e = find_entry(sb.st_ino, false);
+	found = e && e->hashed;
+	if (found)
+		memcpy(value, e->hash, DIGEST_LEN);
+	assert(pthread_mutex_unlock(&lock) == 0);
+	if (found)
+		return DIGEST_LEN;
+	errno = ENODATA;
+	return -1;
+}
+
 int __wrap_fsetxattr(int fd, const char *name, const void *value, size_t size,
 		     int flags)
 {
diff --git a/libselinux/tests/test_restorecon_xattr_symlink.c b/libselinux/tests/test_restorecon_xattr_symlink.c
new file mode 100644
index 000000000000..49ad27a0c8ad
--- /dev/null
+++ b/libselinux/tests/test_restorecon_xattr_symlink.c
@@ -0,0 +1,301 @@
+/* SPDX-License-Identifier: CC0-1.0 */
+#define _GNU_SOURCE
+#undef NDEBUG
+#include <assert.h>
+#include <errno.h>
+#include <limits.h>
+#include <stdbool.h>
+#include <stdio.h>
+#include <stdlib.h>
+#include <string.h>
+#include <sys/stat.h>
+#include <sys/vfs.h>
+#include <sys/wait.h>
+#include <unistd.h>
+#include <selinux/label.h>
+#include <selinux/restorecon.h>
+#include <selinux/selinux.h>
+
+#define DELETE                                         \
+	(SELINUX_RESTORECON_XATTR_DELETE_ALL_DIGESTS | \
+	 SELINUX_RESTORECON_XATTR_IGNORE_MOUNTS)
+#define RECURSE (DELETE | SELINUX_RESTORECON_XATTR_RECURSE)
+
+enum {
+	NO_SWAP,
+	/* After fts(3) has reported the directory, before it is used. */
+	SWAP_BEFORE_USE,
+	/* While the directory is used, before fts(3) reads it. */
+	SWAP_BEFORE_DESCENT,
+	SYMLINK_PATH,
+	SYMLINK_IN_PATH,
+	NCASES,
+};
+
+/*
+ * Setting security.sehash needs privilege, so the directories that carry a
+ * digest are kept here and the xattr calls below answer from this table.
+ */
+static struct {
+	dev_t dev;
+	ino_t ino;
+} digests[4];
+static unsigned int ndigests;
+
+static char tree[PATH_MAX], dir[PATH_MAX], victim[PATH_MAX], data[PATH_MAX];
+static struct stat dir_sb;
+static int swap_at;
+static bool swapped;
+
+static int find_digest(const struct stat *sb)
+{
+	for (unsigned int i = 0; i < ndigests; i++)
+		if (digests[i].dev == sb->st_dev &&
+		    digests[i].ino == sb->st_ino)
+			return i;
+	return -1;
+}
+
+static bool has_digest(const char *path)
+{
+	struct stat sb;
+
+	assert(stat(path, &sb) == 0);
+	return find_digest(&sb) >= 0;
+}
+
+static void make_dir(const char *path)
+{
+	struct stat sb;
+
+	assert(mkdir(path, 0700) == 0 && stat(path, &sb) == 0);
+	assert(ndigests < sizeof(digests) / sizeof(digests[0]));
+	digests[ndigests].dev = sb.st_dev;
+	digests[ndigests++].ino = sb.st_ino;
+}
+
+static ssize_t get_digest(const struct stat *sb, const char *name, void *value,
+			  size_t size)
+{
+	assert(!strcmp(name, "security.sehash"));
+	if (find_digest(sb) < 0) {
+		errno = ENODATA;
+		return -1;
+	}
+	assert(size >= 20);
+	memset(value, 0x5a, 20);
+	return 20;
+}
+
+static int remove_digest(const struct stat *sb, const char *name)
+{
+	int i = find_digest(sb);
+
+	assert(!strcmp(name, "security.sehash"));
+	if (i < 0) {
+		errno = ENODATA;
+		return -1;
+	}
+	digests[i] = digests[--ndigests];
+	return 0;
+}
+
+/* What the owner of the directory can do at any time during the walk. */
+static void swap_dir(int when)
+{
+	if (swap_at != when || swapped)
+		return;
+	/* Its digest goes with it, unless the directory is held open. */
+	if (when == SWAP_BEFORE_USE)
+		assert(remove_digest(&dir_sb, "security.sehash") == 0);
+	assert(rmdir(dir) == 0 && symlink(victim, dir) == 0);
+	swapped = true;
+}
+
+ssize_t __wrap_getxattr(const char *path, const char *name, void *value,
+			size_t size);
+ssize_t __wrap_fgetxattr(int fd, const char *name, void *value, size_t size);
+int __wrap_removexattr(const char *path, const char *name);
+int __wrap_fremovexattr(int fd, const char *name);
+
+/* By path, the digest is that of whatever a symlink leads to. */
+ssize_t __wrap_getxattr(const char *path, const char *name, void *value,
+			size_t size)
+{
+	struct stat sb;
+
+	if (!strcmp(path, dir))
+		swap_dir(SWAP_BEFORE_DESCENT);
+	if (stat(path, &sb) < 0)
+		return -1;
+	return get_digest(&sb, name, value, size);
+}
+
+int __wrap_removexattr(const char *path, const char *name)
+{
+	struct stat sb;
+
+	if (stat(path, &sb) < 0)
+		return -1;
+	return remove_digest(&sb, name);
+}
+
+ssize_t __wrap_fgetxattr(int fd, const char *name, void *value, size_t size)
+{
+	struct stat sb;
+
+	assert(fstat(fd, &sb) == 0);
+	if (sb.st_dev == dir_sb.st_dev && sb.st_ino == dir_sb.st_ino)
+		swap_dir(SWAP_BEFORE_DESCENT);
+	return get_digest(&sb, name, value, size);
+}
+
+int __wrap_fremovexattr(int fd, const char *name)
+{
+	struct stat sb;
+
+	assert(fstat(fd, &sb) == 0);
+	return remove_digest(&sb, name);
+}
+
+/*
+ * Digests are not looked for on tmpfs, where the temporary directory may be.
+ * selinux_restorecon_xattr(3) calls this for each directory fts(3) reports.
+ */
+#define WRAP_STATFS(name, type)                                \
+	int __real_##name(const char *path, struct type *buf); \
+	int __wrap_##name(const char *path, struct type *buf); \
+	int __wrap_##name(const char *path, struct type *buf)  \
+	{                                                      \
+		int rc = __real_##name(path, buf);             \
+		if (!rc)                                       \
+			buf->f_type = 0xef53;                  \
+		if (!strcmp(path, dir))                        \
+			swap_dir(SWAP_BEFORE_USE);             \
+		return rc;                                     \
+	}
+WRAP_STATFS(statfs, statfs)
+WRAP_STATFS(statfs64, statfs64)
+
+static int quiet_log(int type, const char *fmt, ...)
+{
+	(void)type;
+	(void)fmt;
+	return 0;
+}
+
+/* Frees the list and returns the number of directories named in it. */
+static unsigned int check_list(struct dir_xattr **list)
+{
+	struct dir_xattr *entry = list ? *list : NULL, *next;
+	unsigned int count = 0;
+
+	for (; entry; entry = next) {
+		next = entry->next;
+		assert(entry->result == DELETED_NOMATCH);
+		assert(!strcmp(entry->directory, tree) ||
+		       !strcmp(entry->directory, dir));
+		free(entry->directory);
+		free(entry->digest);
+		free(entry);
+		count++;
+	}
+	return count;
+}
+
+static void run_case(int mode)
+{
+	char template[] = "/tmp/restorecon-xattr-symlink-XXXXXX";
+	char base[PATH_MAX], fc[PATH_MAX + 8], link[PATH_MAX + 8],
+		below[PATH_MAX + 16];
+	struct dir_xattr **list = NULL;
+	union selinux_callback cb = { .func_log = quiet_log };
+	struct selabel_handle *handle;
+	struct selinux_opt option = { SELABEL_OPT_PATH, fc };
+	FILE *fp;
+
+	alarm(15);
+	assert(mkdtemp(template) && realpath(template, base));
+	assert(snprintf(tree, sizeof(tree), "%s/tree", base) > 0);
+	assert(snprintf(dir, sizeof(dir), "%s/dir", tree) > 0);
+	assert(snprintf(victim, sizeof(victim), "%s/victim", base) > 0);
+	assert(snprintf(data, sizeof(data), "%s/data", victim) > 0);
+	assert(snprintf(link, sizeof(link), "%s/link", base) > 0);
+	assert(snprintf(below, sizeof(below), "%s/data", link) > 0);
+	assert(snprintf(fc, sizeof(fc), "%s/fc", base) > 0);
+	make_dir(tree);
+	make_dir(dir);
+	make_dir(victim);
+	make_dir(data);
+	assert(stat(dir, &dir_sb) == 0);
+	assert(symlink(victim, link) == 0);
+
+	fp = fopen(fc, "w");
+	assert(fp);
+	assert(fprintf(fp, "%s(/.*)? system_u:object_r:test_t:s0\n", base) > 0);
+	assert(fclose(fp) == 0);
+	handle = selabel_open(SELABEL_CTX_FILE, &option, 1);
+	assert(handle);
+	selinux_restorecon_set_sehandle(handle);
+	selinux_set_callback(SELINUX_CB_LOG, cb);
+
+	swap_at = mode;
+	switch (mode) {
+	case NO_SWAP:
+		assert(selinux_restorecon_xattr(tree, RECURSE, &list) == 0);
+		assert(!swapped && check_list(list) == 2 && ndigests == 2);
+		break;
+	case SWAP_BEFORE_USE:
+		/* The link is neither used nor entered. */
+		assert(selinux_restorecon_xattr(tree, RECURSE, &list) == 0);
+		assert(swapped && check_list(list) == 1 && ndigests == 2);
+		break;
+	case SWAP_BEFORE_DESCENT:
+		/* fts(3) enters the link, but nothing below it is used. */
+		assert(selinux_restorecon_xattr(tree, RECURSE, &list) == 0);
+		assert(swapped && check_list(list) == 2 && ndigests == 2);
+		break;
+	case SYMLINK_PATH:
+		assert(selinux_restorecon_xattr(link, DELETE, &list) == 0);
+		assert(selinux_restorecon_xattr(link, RECURSE, &list) == 0);
+		assert(check_list(list) == 0 && ndigests == 4);
+		break;
+	case SYMLINK_IN_PATH:
+		errno = 0;
+		assert(selinux_restorecon_xattr(below, DELETE, &list) == -1);
+		assert(errno == ELOOP);
+		errno = 0;
+		assert(selinux_restorecon_xattr(below, RECURSE, &list) == -1);
+		assert(errno == ELOOP);
+		assert(check_list(list) == 0 && ndigests == 4);
+		break;
+	}
+	/* Digests of directories outside the named tree are never removed. */
+	assert(has_digest(victim) && has_digest(data));
+
+	selinux_restorecon_set_sehandle(NULL);
+	assert((swapped ? unlink(dir) : rmdir(dir)) == 0 && rmdir(tree) == 0);
+	assert(unlink(link) == 0 && rmdir(data) == 0 && rmdir(victim) == 0);
+	assert(unlink(fc) == 0 && rmdir(base) == 0);
+}
+
+int main(void)
+{
+	unsigned int cases = 0;
+
+	for (int mode = 0; mode < NCASES; mode++) {
+		pid_t pid = fork();
+		int status;
+
+		assert(pid >= 0);
+		if (!pid) {
+			run_case(mode);
+			_exit(0);
+		}
+		assert(waitpid(pid, &status, 0) == pid);
+		assert(WIFEXITED(status) && WEXITSTATUS(status) == 0);
+		cases++;
+	}
+	printf("Restorecon xattr symlinks: %u cases passed.\n", cases);
+	return 0;
+}
-- 
2.56.1

