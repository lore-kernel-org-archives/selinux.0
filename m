Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=94.130.186.121
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797967187;
	b=NXgo6o+E/ECe/uMHL8DmymzOc58/qGwU5d+Q+8TMdqBHZxx1iyKjfWs2q8UeTXTdJvbd
	 hjFjTVGv/oWWbVdBXofuz2xcxtUmEtLxlnxY+KBUKbIqOsCWhyLotMFF+6lxfzDXfg09y
	 SNz3WSpVLb3hSSPlmckiCXqe8yvBbJ5xcjGgrR+LDAK8Dc1gFsRllWue8FpqTxEn/Lqmd
	 m0pzgsgVbq9s2DzepIoyqyy1b+TDp10tB+deQjA8WvhyR9h2V6pNieMo/GBwWNXSLKuvo
	 b8PhfWWRWGnmAwrr0sErIVbLZsU10XYrKEiiJQQS573ptAhjI08xCn1Z4kKirj+YJwA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797967187;
	h=DMARC-Filter:Received:DKIM-Signature:DKIM-Signature:Received:
	 Received:From:To:Cc:Subject:Date:Message-ID:In-Reply-To:References:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=hEGxJ26alRXHtc8gGqCrgf8vCs4hZn7jyIrUNax/Cz0=;
	b=j6y57pCqvl2KZGCPTVPDpDD5T6b+O3AhdKTO8TvgVqhbtlgyUzCe0fuvRY4tRntsVFuw
	 VVqwLvqOeLHlZXSXiKqdRS0CPMgKt4gBajPuIslfiDfWFrp5fGdIo1PloKnowli71ogdv
	 aHQj2wsvdQ6W3Hvlv0EzjEguYmRvWDlVGxb5CtzF0hJQO4g1rkBca6nxcC6/O3ouPTaNB
	 Z4GK7/+g1YUXK6+ZiSZnnFQTu0xBvU0mX279rN1utwZtGnQu/nm3J2CbUghM4EKO3kH86
	 PCHHVj73hUXRJ4V39zInrCjbxhUssBlkPfi0vzS9/LOTq3dTAiqjldfXh3NGeUdAR0Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=hardeman.nu;
	spf=pass smtp.mailfrom=hardeman.nu;
	arc=none smtp.remote-ip=94.130.186.121
Received: from thor.hardeman.nu (thor.hardeman.nu [94.130.186.121])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E45EC606A338
	for <selinux@vger.kernel.org>; Tue, 22 Dec 2026 19:19:45 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E45EC606A338
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=hardeman.nu
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=hardeman.nu
Received: from thor.hardeman.nu (thor.hardeman.nu [IPv6:fd27:2a41:8fcb:2::f])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (2048 bits) server-digest SHA256
	 client-signature ECDSA (secp384r1) client-digest SHA384)
	(Client CN "thor.hardeman.nu", Issuer "Hardeman Internal Mail Relay CA" (verified OK))
	(Authenticated sender: nullmailer@mil.hardeman.nu)
	by thor.hardeman.nu (Postfix) with ESMTPSA id 4jv4gs5GdCzFpp5;
	Tue, 22 Dec 2026 20:19:37 +0100 (CET)
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=hardeman.nu;
	s=202611-ed25519; t=1797967177;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=hEGxJ26alRXHtc8gGqCrgf8vCs4hZn7jyIrUNax/Cz0=;
	b=M2hoidxv5OGlMerUsFTJ/EgSMyS193niDl9Xt+O3GFX6jyONXnkN8E2WLC7rXtVGyiPHaB
	6Y4pa3bAQD/+7gDQ==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=hardeman.nu; s=202611-rsa;
	t=1797967177;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=hEGxJ26alRXHtc8gGqCrgf8vCs4hZn7jyIrUNax/Cz0=;
	b=lzRl1GlZzvS83jY8Rz/ahmdzpxi+cgxFEtzvkKFVHaKaTyhOxMdWXrTutn9TpRNHxfJ5+N
	9D0LAu/dd/9PzW2278RGBRtMHn2d11GNjLMrZdxpgqmKqshtvBrfE4t20LvEnR/e/4CFIA
	VfhZN8cSqmsvngtCkNcF42W1l00lWRtAdYeg4zQhA+bpDssnYju88G7IyIrZLd+OaDt3qu
	/g0i60S4WPynrOzsLo1jB9lkhFgr07gT6/JszsL9s9oIldbK/Yh4BBkBKcISDlsp/xhfwE
	fRtlyLUtRchu6YqMiNw9QQneUXK3BMz+YKcGD4wb+wbvJ69Wy9qg6L649C7CWg==
Received: from mil.hardeman.nu ([fd27:2a41:8fcb:2::f])
	by thor.hardeman.nu with ESMTPSA
	id IgXQKUnNKmsYSzcAWTs42w
	(envelope-from <david@mil.hardeman.nu>); Tue, 22 Dec 2026 20:19:37 +0100
Received: (nullmailer pid 120157 invoked by uid 2002000001);
	Tue, 22 Dec 2026 19:19:35 -0000
From: =?UTF-8?q?David=20H=C3=A4rdeman?= <david@hardeman.nu>
To: selinux@vger.kernel.org
Cc: Stephen Smalley <stephen.smalley.work@gmail.com>, =?UTF-8?q?David=20H=C3=A4rdeman?= <david@hardeman.nu>
Subject: [PATCH v3 1/3] libselinux: show progress percentage when relabeling a mount root
Date: Tue, 22 Dec 2026 20:19:28 +0100
Message-ID: <20261222191930.120121-2-david@hardeman.nu>
In-Reply-To: <20261222191930.120121-1-david@hardeman.nu>
References: <20261222191930.120121-1-david@hardeman.nu>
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

When SELINUX_RESTORECON_XDEV is set and the walk starts at a directory
which is the root of a mount, estimate the total from the number of used
inodes of that file system, and print the final "100.0%" line as for a
mass relabel. setfiles always sets SELINUX_RESTORECON_XDEV, restorecon
does with -x. The mount root check uses STATX_ATTR_MOUNT_ROOT where
available, so a bind mount onto the same file system is recognized too.

It is only an estimate. It is too high if the mount is a subtree of the
file system (e.g. a bind mount of a subdirectory) or if files are
skipped, and the percentage then jumps to 100% at the end; it is too low
if there are many hard links. File systems that do not report inode
counts, such as btrfs, keep showing the number of files processed. Mass
relabel handling, including the audit event, is unchanged.

Signed-off-by: David Härdeman <david@hardeman.nu>
---
v3:
- reset progress_total where fc_count is reset
- only use the estimate if pathname is a directory
- describe the estimate as such instead of naming one case

 libselinux/man/man3/selinux_restorecon.3 |  8 ++++
 libselinux/src/selinux_restorecon.c      | 55 ++++++++++++++++++++++--
 policycoreutils/setfiles/restorecon.8    |  9 +++-
 policycoreutils/setfiles/setfiles.8      |  8 +++-
 4 files changed, 74 insertions(+), 6 deletions(-)

diff --git a/libselinux/man/man3/selinux_restorecon.3 b/libselinux/man/man3/selinux_restorecon.3
index bafa86a2..5070993a 100644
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
+is a directory and the root of a mount. It is only an estimate, based on the
+number of used inodes of that file system, e.g. too high if the mount is a
+subtree of the file system. File systems that do not report inode counts
+(e.g. btrfs) keep showing the number of files.
 .sp
 .B SELINUX_RESTORECON_MASS_RELABEL
 generally set when relabeling the entire OS, that will then show the
diff --git a/libselinux/src/selinux_restorecon.c b/libselinux/src/selinux_restorecon.c
index 95b9f17e..733976d4 100644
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
@@ -1639,6 +1663,7 @@ static int selinux_restorecon_common(const char *pathname_orig,
 	int error;
 
 	fc_count = 0;
+	progress_total = 0;
 	skipped_errors = 0;
 
 	if (state.flags.verbose && state.flags.progress)
@@ -1800,6 +1825,27 @@ static int selinux_restorecon_common(const char *pathname_orig,
 		goto cleanup;
 	}
 
+	/*
+	 * Show a percentage for a mass relabel, and also when the walk starts
+	 * at the root of a mount and stays on that file system (e.g. fixfiles
+	 * -M, which relabels each file system through a bind mount). The
+	 * total is then the number of used inodes of the file system. That is
+	 * only an estimate: too high if the mount is a subtree of the file
+	 * system or if files are skipped, too low with many hard links. File
+	 * systems that do not report inode counts keep showing the number of
+	 * files processed.
+	 */
+	if (state.flags.progress) {
+		if (state.flags.mass_relabel)
+			progress_total = efile_count;
+		else if (state.flags.set_xdev && S_ISDIR(sb.st_mode) &&
+			 state.sfsb.f_files > 0 &&
+			 state.sfsb.f_files >= state.sfsb.f_ffree &&
+			 is_mount_root(top_fd, &sb))
+			progress_total =
+				state.sfsb.f_files - state.sfsb.f_ffree;
+	}
+
 	/* Skip digest on in-memory filesystems and /sys */
 	if ((uint32_t)state.sfsb.f_type == (uint32_t)RAMFS_MAGIC ||
 	    state.sfsb.f_type == TMPFS_MAGIC ||
@@ -1887,7 +1933,8 @@ static int selinux_restorecon_common(const char *pathname_orig,
 	error = state.error;
 	skipped_errors = state.skipped_errors;
 
-	if (state.flags.progress && state.flags.mass_relabel)
+	if (state.flags.progress &&
+	    (state.flags.mass_relabel || progress_total > 0))
 		fprintf(stdout, "\r%s 100.0%%\n", pathname);
 
 	errno = state.saved_errno;
diff --git a/policycoreutils/setfiles/restorecon.8 b/policycoreutils/setfiles/restorecon.8
index 2dbbc6f3..7382b4f7 100644
--- a/policycoreutils/setfiles/restorecon.8
+++ b/policycoreutils/setfiles/restorecon.8
@@ -140,7 +140,14 @@ Deprecated - This option is no longer supported.
 .TP
 .B \-p
 show progress by printing the number of files in 1k blocks unless relabeling the entire
-OS, that will then show the approximate percentage complete. Note that the
+OS, that will then show the approximate percentage complete. With
+.BR \-x ,
+the approximate percentage is also shown when a
+.I pathname
+is a directory and the root of a mount. It is only an estimate, based on the
+number of used inodes of that file system, e.g. too high if the mount is a
+subtree of the file system. File systems that do not report inode counts keep
+showing the number of files. Note that the
 .B \-p
 and
 .B \-v
diff --git a/policycoreutils/setfiles/setfiles.8 b/policycoreutils/setfiles/setfiles.8
index 09e3f5a5..b7304e35 100644
--- a/policycoreutils/setfiles/setfiles.8
+++ b/policycoreutils/setfiles/setfiles.8
@@ -141,7 +141,13 @@ Deprecated - This option is no longer supported.
 .TP
 .B \-p
 show progress by printing the number of files in 1k blocks unless relabeling the entire
-OS, that will then show the approximate percentage complete. Note that the
+OS, that will then show the approximate percentage complete. The approximate
+percentage is also shown when a
+.I pathname
+is a directory and the root of a mount. It is only an estimate, based on the
+number of used inodes of that file system, e.g. too high if the mount is a
+subtree of the file system. File systems that do not report inode counts keep
+showing the number of files. Note that the
 .B \-p
 and
 .B \-v
-- 
2.47.3

