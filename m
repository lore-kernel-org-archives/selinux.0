Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=94.130.186.121
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797688298;
	b=3rIwt2++MymOgcSCx2eZmmA8zRf3230YR9vn35hNhSPfkXuJuCWf37MBC1W5GBEqTIcm
	 Y/gL7uceb+820x1TvS6CiAEHcl5SjYMpjmJ1UgYVCOKls1jcK4eJ7BKLKZtjL/+fSPaU0
	 AiB5Hndf8ziws8/z1pGxd52w4ykESu1HRorr8rJI40Rjdz/yug7SexBd7nM7eryZnJPzu
	 vegsihKQ1QWLAh9Y5Uhrdb/XOLm1ZnZLOo+Gt/E20LEigsqoeh+hCahM3SKB0FWxMbkKx
	 4doQbnL4tBwM3Ph9zMfE4fYzDSer9hlmxyVDZHLQQhkFV7RbXZzVUI0N5C/Tx3yYh6A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797688298;
	h=DMARC-Filter:Received:DKIM-Signature:DKIM-Signature:Received:
	 Received:From:To:Cc:Subject:Date:Message-ID:In-Reply-To:References:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=raGWSsFbS7vpZO8etcQs6jGbDuJ6sBWwQGZ0A2BaN5k=;
	b=mJ3EODyt8S8V6MZ5gO2idZ8scR/sZfVLkIAe3Zmh3tTxdg+faw5hbILr4+xtcyfcltsC
	 Y05MDnyaowkCmzYUWjPjgk/2OfxY+Ch29fKGALeTkTtwSvmKqg5bsxJwIMJFVgjV4m0Ww
	 8TwZTN68Tp7f0eXoWCbMdqbzVEa7NPxv4/g3MQSs87bJ0NT0vSvBBLHZXJ3Xj905geOVl
	 ogomi9aKpo6zW6iOyG2itN8Ap3iWic+U8wErpQyOtbLfXetG+xCnl10x+CNi4LKhDbmro
	 /6Wr0JEGQRlwrI+yZOGYNDuSFrERvfklYm9eARa4f37G4YdpE0DsXc+nkDAMJfjL/1g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=hardeman.nu;
	spf=pass smtp.mailfrom=hardeman.nu;
	arc=none smtp.remote-ip=94.130.186.121
Received: from thor.hardeman.nu (thor.hardeman.nu [94.130.186.121])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 43340606A337
	for <selinux@vger.kernel.org>; Sat, 19 Dec 2026 13:51:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 43340606A337
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=hardeman.nu
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=hardeman.nu
Received: from thor.hardeman.nu (thor.hardeman.nu [IPv6:fd27:2a41:8fcb:2::f])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (2048 bits) server-digest SHA256
	 client-signature ECDSA (secp384r1) client-digest SHA384)
	(Client CN "thor.hardeman.nu", Issuer "Hardeman Internal Mail Relay CA" (verified OK))
	(Authenticated sender: nullmailer@mil.hardeman.nu)
	by thor.hardeman.nu (Postfix) with ESMTPSA id 4js5Xk6z6WzFpmS;
	Sat, 19 Dec 2026 14:51:34 +0100 (CET)
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=hardeman.nu;
	s=202611-ed25519; t=1797688295;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=raGWSsFbS7vpZO8etcQs6jGbDuJ6sBWwQGZ0A2BaN5k=;
	b=QejKLb1tqgg554ktbqSt6I3U7Yx5bZxyQt1m20TqunFUbIr1wHKkA4x3lX2Z1cetbGm25D
	2D4twFXKudvka/AA==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=hardeman.nu; s=202611-rsa;
	t=1797688295;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=raGWSsFbS7vpZO8etcQs6jGbDuJ6sBWwQGZ0A2BaN5k=;
	b=CBoqzq21mPzzUgdkeL4/ZzJTgDX7GQIu/uWVwKvWDpcL9g73n1yK2jHM88HJODuqqntc9Y
	chniuz2xfBrStzo5N2yqICzQ31dIiN6DSLlVfYvMmrN3HUPvl8r5ekJ+CaPHVFI1/UW0Bm
	t2qgoxdm7K/AzfUHrx+T07Ckczfdil/Mvknzt0l6t5KB0f7++g8GMssK1aItafbGGvXG3E
	7msfpKh6Cu5p076b8+BbTjEyCdwD1R13387O3Iioep+RlTOV958N0fi1qeP/3iYiLOveQN
	GF2oKjbvzXtg+4FAms0UXOIaf3RU4p/vBARsogwixeao256KJDqMF7is6gsjAQ==
Received: from mil.hardeman.nu ([fd27:2a41:8fcb:2::f])
	by thor.hardeman.nu with ESMTPSA
	id r643OOaLJmuOVTYAWTs42w
	(envelope-from <david@mil.hardeman.nu>); Sat, 19 Dec 2026 14:51:34 +0100
Received: (nullmailer pid 46135 invoked by uid 2002000001);
	Sat, 19 Dec 2026 13:51:33 -0000
From: =?UTF-8?q?David=20H=C3=A4rdeman?= <david@hardeman.nu>
To: selinux@vger.kernel.org
Cc: stephen.smalley.work@gmail.com, =?UTF-8?q?David=20H=C3=A4rdeman?= <david@hardeman.nu>
Subject: [PATCH v2 1/2] libselinux: show progress percentage when relabeling a mount root
Date: Sat, 19 Dec 2026 14:51:29 +0100
Message-ID: <20261219135130.46115-2-david@hardeman.nu>
In-Reply-To: <20261219135130.46115-1-david@hardeman.nu>
References: <20261219135130.46115-1-david@hardeman.nu>
X-Mailing-List: selinux@vger.kernel.org
List-Id: <selinux.vger.kernel.org>
List-Post: <mailto:selinux@vger.kernel.org>
List-Help: <mailto:selinux+help@vger.kernel.org>
List-Subscribe: <mailto:selinux+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:selinux+unsubscribe@vger.kernel.org>
List-Owner: <mailto:selinux+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

selinux_restorecon() only shows a percentage with
SELINUX_RESTORECON_PROGRESS for a mass relabel of "/"; otherwise it
prints the number of files processed. fixfiles -M relabels each file
system through a bind mount, so it never gets a percentage.

When SELINUX_RESTORECON_XDEV is set and the walk starts at the root of
a mount, estimate the total from the number of used inodes of that file
system, and print the final "100.0%" line as for a mass relabel. setfiles
always sets SELINUX_RESTORECON_XDEV, restorecon does with -x. The mount
root check uses STATX_ATTR_MOUNT_ROOT where available, so a bind mount
onto the same file system is recognized too.

The estimate is too high if the mount is only a subtree of the file
system (e.g. a bind mount of a subdirectory); the percentage then jumps
to 100% at the end. File systems that do not report inode counts, such
as btrfs, keep showing the number of files processed. Mass relabel
handling, including the audit event, is unchanged.

Signed-off-by: David Härdeman <david@hardeman.nu>
---
v2:
- only estimate with SELINUX_RESTORECON_XDEV (a walk into submounts
  would exceed the estimate)
- print the final "100.0%" line whenever a percentage was shown
- use the inode counts from the existing fstatfs()
- check for a mount root with STATX_ATTR_MOUNT_ROOT where available
- describe the limitations in the commit message and the man pages

 libselinux/man/man3/selinux_restorecon.3 |  8 ++++
 libselinux/src/selinux_restorecon.c      | 53 ++++++++++++++++++++++--
 policycoreutils/setfiles/restorecon.8    |  8 +++-
 policycoreutils/setfiles/setfiles.8      |  7 +++-
 4 files changed, 70 insertions(+), 6 deletions(-)

diff --git a/libselinux/man/man3/selinux_restorecon.3 b/libselinux/man/man3/selinux_restorecon.3
index bafa86a2..f698bb8b 100644
--- a/libselinux/man/man3/selinux_restorecon.3
+++ b/libselinux/man/man3/selinux_restorecon.3
@@ -132,6 +132,14 @@ show progress by outputting the number of files in 1k blocks processed
 to stdout. If the
 .B SELINUX_RESTORECON_MASS_RELABEL
 flag is also set then the approximate percentage complete will be shown.
+The approximate percentage is also shown when
+.B SELINUX_RESTORECON_XDEV
+is set and
+.I pathname
+is the root of a mount, estimated from the number of used inodes of that
+file system. The estimate is too high if the mount is only a subtree of the
+file system (e.g. a bind mount of a subdirectory). File systems that do not
+report inode counts (e.g. btrfs) keep showing the number of files.
 .sp
 .B SELINUX_RESTORECON_MASS_RELABEL
 generally set when relabeling the entire OS, that will then show the
diff --git a/libselinux/src/selinux_restorecon.c b/libselinux/src/selinux_restorecon.c
index 95b9f17e..d643c670 100644
--- a/libselinux/src/selinux_restorecon.c
+++ b/libselinux/src/selinux_restorecon.c
@@ -63,6 +63,7 @@ static int exclude_count = 0;
 static struct edir *exclude_lst = NULL;
 static uint64_t fc_count = 0; /* Number of files processed so far */
 static uint64_t efile_count; /* Estimated total number of files */
+static uint64_t progress_total; /* Total used for the progress percentage */
 static pthread_mutex_t progress_mutex = PTHREAD_MUTEX_INITIALIZER;
 
 /* Store information on directories with xattr's. */
@@ -285,6 +286,29 @@ static uint64_t file_system_count(const char *name)
 	return nfile;
 }
 
+/*
+ * Check whether fd (with stat buffer sb) is the root of a mount. Use
+ * STATX_ATTR_MOUNT_ROOT where available, which also covers a bind mount onto
+ * the same file system, otherwise compare with the parent directory.
+ */
+static bool is_mount_root(int fd, const struct stat *sb)
+{
+	struct stat parent_sb;
+
+#ifdef STATX_ATTR_MOUNT_ROOT
+	struct statx stx;
+
+	if (statx(fd, "", AT_EMPTY_PATH | AT_SYMLINK_NOFOLLOW, 0, &stx) == 0 &&
+	    (stx.stx_attributes_mask & STATX_ATTR_MOUNT_ROOT))
+		return stx.stx_attributes & STATX_ATTR_MOUNT_ROOT;
+#endif
+
+	if (fstatat(fd, "..", &parent_sb, 0) < 0)
+		return false;
+
+	return parent_sb.st_dev != sb->st_dev || parent_sb.st_ino == sb->st_ino;
+}
+
 /*
  * This is called once when selinux_restorecon() is first called.
  * Searches /proc/mounts for all file systems that do not support extended
@@ -767,10 +791,10 @@ static int restorecon_sb(int fd, const char *pathname, const struct stat *sb,
 
 		if (fc_count_local % STAR_COUNT == 0) {
 			__pthread_mutex_lock(&progress_mutex);
-			if (flags->mass_relabel && efile_count > 0) {
-				float pc = (fc_count_local < efile_count) ?
+			if (progress_total > 0) {
+				float pc = (fc_count_local < progress_total) ?
 						   (100.0 * fc_count_local /
-						    efile_count) :
+						    progress_total) :
 						   100;
 				fprintf(stdout, "\r%-.1f%%", (double)pc);
 			} else {
@@ -1800,6 +1824,26 @@ static int selinux_restorecon_common(const char *pathname_orig,
 		goto cleanup;
 	}
 
+	/*
+	 * Show a percentage for a mass relabel, and also when the walk starts
+	 * at the root of a mount and stays on that file system (e.g. fixfiles
+	 * -M, which relabels each file system through a bind mount). The
+	 * total is then the number of used inodes of the file system, so it is
+	 * only an estimate if the mount is a subtree of the file system (a bind
+	 * mount of a subdirectory). File systems that do not report inode
+	 * counts keep showing the number of files processed.
+	 */
+	progress_total = 0;
+	if (state.flags.progress) {
+		if (state.flags.mass_relabel)
+			progress_total = efile_count;
+		else if (state.flags.set_xdev && state.sfsb.f_files > 0 &&
+			 state.sfsb.f_files >= state.sfsb.f_ffree &&
+			 is_mount_root(top_fd, &sb))
+			progress_total =
+				state.sfsb.f_files - state.sfsb.f_ffree;
+	}
+
 	/* Skip digest on in-memory filesystems and /sys */
 	if ((uint32_t)state.sfsb.f_type == (uint32_t)RAMFS_MAGIC ||
 	    state.sfsb.f_type == TMPFS_MAGIC ||
@@ -1887,7 +1931,8 @@ static int selinux_restorecon_common(const char *pathname_orig,
 	error = state.error;
 	skipped_errors = state.skipped_errors;
 
-	if (state.flags.progress && state.flags.mass_relabel)
+	if (state.flags.progress &&
+	    (state.flags.mass_relabel || progress_total > 0))
 		fprintf(stdout, "\r%s 100.0%%\n", pathname);
 
 	errno = state.saved_errno;
diff --git a/policycoreutils/setfiles/restorecon.8 b/policycoreutils/setfiles/restorecon.8
index 2dbbc6f3..29d02ecb 100644
--- a/policycoreutils/setfiles/restorecon.8
+++ b/policycoreutils/setfiles/restorecon.8
@@ -140,7 +140,13 @@ Deprecated - This option is no longer supported.
 .TP
 .B \-p
 show progress by printing the number of files in 1k blocks unless relabeling the entire
-OS, that will then show the approximate percentage complete. Note that the
+OS, that will then show the approximate percentage complete. With
+.BR \-x ,
+the approximate percentage is also shown when a
+.I pathname
+is the root of a mount, estimated from the number of used inodes of that file
+system (too high if the mount is only a subtree of the file system; file systems
+that do not report inode counts keep showing the number of files). Note that the
 .B \-p
 and
 .B \-v
diff --git a/policycoreutils/setfiles/setfiles.8 b/policycoreutils/setfiles/setfiles.8
index 09e3f5a5..737df54e 100644
--- a/policycoreutils/setfiles/setfiles.8
+++ b/policycoreutils/setfiles/setfiles.8
@@ -141,7 +141,12 @@ Deprecated - This option is no longer supported.
 .TP
 .B \-p
 show progress by printing the number of files in 1k blocks unless relabeling the entire
-OS, that will then show the approximate percentage complete. Note that the
+OS, that will then show the approximate percentage complete. The approximate
+percentage is also shown when a
+.I pathname
+is the root of a mount, estimated from the number of used inodes of that file
+system (too high if the mount is only a subtree of the file system; file systems
+that do not report inode counts keep showing the number of files). Note that the
 .B \-p
 and
 .B \-v
-- 
2.47.3

