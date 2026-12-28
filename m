Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.222.170
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798492044;
	b=kTnBV/dx2zC2c3rD3UE52KnQ0paFQOPU6vi9zMaOcxMgKuYDwX3pWpho7Ey33lg/qiam
	 1Y9uRHNITfd7iEzxQhqbsiGUzSJ7oFNKVBs5wNifQC39jKFfjXBU0O6KvvjVRfnsplnAn
	 310KKBQAr6cWaBdbJiVJOmqvfyWLoh89wfQ8mx19go3Mp+APzo05Jr1liEzCQNuPU7lYO
	 w/+FrFUKxJb0mdLiQRJ+wykDdBz+P3H6Nhl18z5JbYfdH+FjENVWamAN1d9udcQouB8C+
	 +LDt1DJSlsCur5dTQj4V1+HT3q8qOZC3BZTuF/F3d7VQx37rN9ZPWxDC5RYkTEkOVSg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798492044;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=rAMnLxQU1A1KOzvLehjE4cs1kxS5JEmTIvruPNbCgRw=;
	b=r6Z6zo7WUB1sBPL6b04XMlUgSwvEU5FwPT0qBc5/LEYxM+KbtwBeWQUog3hUhS6WapI1
	 Hid/JNQwRMBQKtrWP5DK+4D4/Vrf5sb+en6cBBWDkF15npCwUPlNryQAk2a/Zl99mCniT
	 eLgOjDk1ZpxBqhWxvx2WT5dzp59tjzKiDMqNEM8LrzZLYTnOhY0RyUdiyi4NhcuWtV0za
	 pzvD4YxN4KMu91Fq9JsQlOPP7VmjvChR3Ll3tLTFe1KLpix0B8vIX/ArQyWIFqiznN3c0
	 4Q7whfS8vCWYCwKf9vSXeGfK4ovRlf9NXjW0cmjSoW+maa/UMa2Kaz1B1lw2mDXH/6A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=vYe9RfST;
	arc=none smtp.remote-ip=209.85.222.170
Received: from mail-qk1-f170.google.com (mail-qk1-f170.google.com [209.85.222.170])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id ECD3F606A31F
	for <selinux@vger.kernel.org>; Mon, 28 Dec 2026 21:07:23 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org ECD3F606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=vYe9RfST
Received: by mail-qk1-f170.google.com with SMTP id af79cd13be357-94c649bfee7so428042885a.0
        for <selinux@vger.kernel.org>; Mon, 28 Dec 2026 13:07:23 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798492043; x=1799096843; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=rAMnLxQU1A1KOzvLehjE4cs1kxS5JEmTIvruPNbCgRw=;
        b=vYe9RfSTi1VvryHhKFXkcrgfyhVzH7YkKpTiDPIBv6lXeF5ijLgcJc5Y4uCkzbU7Gz
         Ef8sJaE+o+KHJYF5poJprLDTyB3ChKsEzYyVQquMIgd5MewwI1AWURrS6JgDbHb5MttZ
         aXdVMBeaCKuOn8rWRukoEZY60fVtCWWQ0rXFGCQH9l9vwjeorsR2nto8bIzozZNO6wqI
         co0kT5I/xFA9E0S2eTx2u8czYZ+ibDvlLpVwliSszNqhpFOPXJ52h1J7dmN3twlpyQ2k
         VzlRuv4d3svcB3TxdLrM/BitUGB8hTlJagSCmSyczRR//JOhPqWZkoreKIF5VMehPcBg
         1TNg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798492043; x=1799096843;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=rAMnLxQU1A1KOzvLehjE4cs1kxS5JEmTIvruPNbCgRw=;
        b=LbCmcFgOOMK4B+Zzl9lc+fwt7uVAKmp3NQtfKfUYOnkyx8GcwXl5SkNcbEAK4P5N9W
         UVeV3KunVTyeM+WZYtqBU+X+m0dXxt3sQLCzxe6tsncFPHUHxcsVkW9PiBxX4HrjzX4a
         zhbD5BAsjz5fheseRk3vleSwYq8FgvrWmqLjjiJOPzNxMY7yR0QdN03RzCAX0i/N5zSe
         7EVQktYeKxpGA7OfRxc3MhwHQzLLrbNxb40ppKrfpJ0XMvP8WtNFNyO+C5jC76RzcjyA
         XIjfyfZC1kJiEHw/6JQfMimNggm9/bak6/cTH1ze9DUzUYT7+cLHLL2sA39j+I2IGTxT
         YLhQ==
X-Gm-Message-State: AB4q+uGKv1bzASlVwc1UWRHEi2XatfaFcKV96tO1xEWxXYLKj6pWx9nC
	i4Ol0ne1LPc2GeFaekIP30djpk7l7V+g2Y4BUl5rcHaxXHk8evL0M8P+Wpjd1qGs
X-Gm-Gg: AZFdTZfM7eHkXQ/XN9rcgSSFfhn5uIWtwdkxtOJYogqV3Ow0pvEmLyHBAWr6DOhns+0
	+39NRlKbV9wfMbvJMbyCzvKFFaqKw3kT6cBquAJhJcaHAZFo5k50BZj4aCam9iysa8iHpSuIGrA
	C95XUJUs0rmy9v8kQ1F7dyhM3plVclSZsj8YQ8Ra4p4ZXBPaMSF+TnAu/hewPm2VEQk94DAkB4S
	Gdob3HEvC4wdi7S3iyNorYBS9qB4YCet4Vz39mB0eqITA3boudb6X8SptHwvhWjnjPuYpwBFPTE
	VMxQrf+kSRXP+khpZn+ttUeiXIEv21g9ahvepVQwl8g0R1wHnBaVsijD/LBOKvSURV80zE9dUtb
	p2b+kDypy9pfScDk1b/Gm9BT7vM14FAwIgN0Zkc5Bo9LPXYS9SOOu4o69fKA+yhJLtGnkpF8LCR
	6K8LkAWhkSxu2cLkqS7SFyZIeBBKDsWYFe1a5BoPeHHyVI0UcxKvV99nBrHxkW1aro5lQUGlaHe
	Ee63bPBjlRj0TYr/dlkSGh7V91NUmtJBGdBIAwXV9Q9hxDoAO2qKs4DJvp6YaW7d38w+do1hRYj
	k1OpEyFQNPH34oEv3FB6AeqAOVpCbWPTSDPkl4uzCYEW+iK1CVgvPu3FeiflfzIxfc162FRblvF
	ni+gCxEy6ylzAidsFf3lA/1piloeqJrzQVdc6fiRkamyesWkFDIFxEZSHex7MFrf+1PW4/qNjcS
	hzHFKCU8pc9ljTMweMGCmh8uswBrMGZNd55bCe9F7Yf+EO3rQpBrQc7+3YOPhndjHC5nTQ
X-Received: by 2002:a05:620a:1a11:b0:94a:b1f1:15c4 with SMTP id af79cd13be357-9562e0f19cfmr3868344785a.47.1798492042467;
        Mon, 28 Dec 2026 13:07:22 -0800 (PST)
Received: from fedora (ec2-52-70-167-183.compute-1.amazonaws.com. [52.70.167.183])
        by smtp.gmail.com with ESMTPSA id af79cd13be357-951df9f7de6sm2206175685a.26.2026.12.28.13.07.22
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 28 Dec 2026 13:07:22 -0800 (PST)
From: Stephen Smalley <stephen.smalley.work@gmail.com>
To: selinux@vger.kernel.org
Cc: plautrba@redhat.com,
	omosnacek@gmail.com,
	jason@perfinion.com,
	jwcart2@gmail.com,
	cathy.hu@suse.com,
	Stephen Smalley <stephen.smalley.work@gmail.com>
Subject: [PATCH 021/423] sandbox/seunshare: keep the copy of the -t directory in a directory of its own
Date: Mon, 28 Dec 2026 15:59:32 -0500
Message-ID: <20261228210648.3758819-21-stephen.smalley.work@gmail.com>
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

For -t, seunshare mounts a copy of the directory on /tmp of the
sandbox.  The copy is /tmp/.sandbox-UID-XXXXXX, has the context of the
sandbox and belongs to root, with an ACL entry for the caller, so that
the sandboxed program cannot change its mode.  That does not hold when
root is the caller: the program then owns the copy, the policy lets it
change the mode, and it can so open the copy to the other users of the
system for as long as the sandbox runs and, where /tmp is not mounted
nosuid, leave a set-user-ID root copy of a shell there for them.

Put the copy one level down, as sandbox does for the directories that
it creates: /tmp/.sandbox-UID-XXXXXX is now a directory that only root
and the caller can search, that keeps the default context and is not
mounted in the sandbox, and the copy is the directory tmp in it.  The
program cannot reach that directory to change its mode, so other users
are kept out whatever the mode of the copy becomes.

The caller can search the new directory, but not write to it.  The
name in /tmp is no longer the last component of the path of the copy,
so keep the directory open, and empty and remove the copy through that
descriptor rather than through whatever the name refers to at the end.
The sandbox does not get the descriptor.

The new test runs seunshare as root of a user namespace with a command
that opens its /tmp to everybody and, where the namespace can have more
users, set-user-ID for a caller who is not root: only the caller
reaches the copy, the caller cannot replace it, and it is copied back
and removed.  Without the change, root's copy is open to all.

The test works in the /tmp and the home directories of the system unless
it mounts a tmpfs on them, and its mount namespace does not change that.
It therefore skips where such a mount fails, before it creates or changes
anything, and removes nothing in the end.  Once the mounts have worked, a
seunshare that does not start the command is a failure.

The test is skipped where a process cannot drop its capabilities the
way seunshare does, as in the user namespace of some containers: the
mounts that the test needs work there, and seunshare still cannot run.

Fixes: 31edb319affb ("policycoreutils: sandbox: rewrite /tmp handling")
Reference: ANT-2026-68TRUD8M
Signed-off-by: Stephen Smalley <stephen.smalley.work@gmail.com>
---
 sandbox/Makefile                              |   1 +
 sandbox/seunshare.8                           |   6 +-
 sandbox/seunshare.c                           | 184 ++++++++++++----
 .../tests/test_seunshare_tmpdir_private.py    | 206 ++++++++++++++++++
 4 files changed, 349 insertions(+), 48 deletions(-)
 create mode 100644 sandbox/tests/test_seunshare_tmpdir_private.py

diff --git a/sandbox/Makefile b/sandbox/Makefile
index 6f0eb5d738e3..d84c3b51b0b4 100644
--- a/sandbox/Makefile
+++ b/sandbox/Makefile
@@ -56,6 +56,7 @@ test: seunshare tests/fail_caps.so
 	@$(PYTHON) tests/test_save_prompt.py -v
 	@$(PYTHON) tests/test_seunshare_signals.py -v
 	@$(PYTHON) tests/test_interrupt.py -v
+	@$(PYTHON) tests/test_seunshare_tmpdir_private.py -v
 
 clean:
 	-rm -f seunshare *.o *~ tests/*.so
diff --git a/sandbox/seunshare.8 b/sandbox/seunshare.8
index e355b314c1e4..219917b11539 100644
--- a/sandbox/seunshare.8
+++ b/sandbox/seunshare.8
@@ -35,7 +35,11 @@ cleans up has no effect.
 Alternate homedir to be used by the application. Homedir must be owned by the user
 .TP
 \fB\-t\ tmpdir
-Use alternate temporary directory to mount on /tmp. tmpdir must be owned by the user
+Use alternate temporary directory to mount on /tmp. tmpdir must be owned by the user.
+What is mounted is a copy of tmpdir, which is copied back when the application
+has ended. The copy is kept in a directory in /tmp that only root and the user
+can search, so that the mode which the application gives its /tmp does not
+open the copy to other users.
 .TP
 \fB\-r\ runuserdir
 Use alternate temporary directory to mount on XDG_RUNTIME_DIR (/run/user/$UID). runuserdir must be owned by the user
diff --git a/sandbox/seunshare.c b/sandbox/seunshare.c
index 520a04be16bb..de073a17a756 100644
--- a/sandbox/seunshare.c
+++ b/sandbox/seunshare.c
@@ -672,17 +672,52 @@ static int setfsuid_checked(uid_t old, uid_t new)
 	return 0;
 }
 
+/**
+ * Give the calling user @perm on the directory @fd through an ACL entry for
+ * its UID rather than through the group, which may have other members who
+ * must not be able to read or populate the sandbox /tmp. The owner keeps
+ * all access, the group and others get none. Fails if the file system does
+ * not support ACLs instead of falling back to the group.
+ */
+static int set_user_acl(int fd, uid_t uid, unsigned int perm)
+{
+	/* u::rwx,u:<caller>:<perm>,g::---,m::<perm>,o::--- */
+	const __le16 rwx = htole16(ACL_READ | ACL_WRITE | ACL_EXECUTE);
+	const __le32 no_id = htole32(ACL_UNDEFINED_ID);
+	const struct {
+		struct posix_acl_xattr_header hdr;
+		struct posix_acl_xattr_entry ent[5];
+	} acl = {
+		.hdr = { htole32(POSIX_ACL_XATTR_VERSION) },
+		.ent = {
+			{ htole16(ACL_USER_OBJ), rwx, no_id },
+			{ htole16(ACL_USER), htole16(perm), htole32(uid) },
+			{ htole16(ACL_GROUP_OBJ), htole16(0), no_id },
+			{ htole16(ACL_MASK), htole16(perm), no_id },
+			{ htole16(ACL_OTHER), htole16(0), no_id },
+		},
+	};
+
+	return fsetxattr(fd, "system.posix_acl_access", &acl, sizeof(acl), 0);
+}
+
+/* The name of the runtime temporary directory in its parent directory. */
+#define TMPDIR_NAME "tmp"
+
 /**
  * Clean up runtime temporary directory.  Returns 0 if no problem was detected,
  * >0 if some error was detected, but errors here are treated as non-fatal and
  * left to tmpwatch to finish incomplete cleanup.
  * If @copy_content is set, the content is first copied back to the
  * user-specified directory, which must be passed pinned as @src_fd.
+ * @parent_fd is the pinned parent directory of @tmpdir: what is removed is
+ * removed in it, whatever its name in /tmp refers to by now.
  */
-static int cleanup_tmpdir(const char *tmpdir, int src_fd, struct passwd *pwd,
-			  int copy_content)
+static int cleanup_tmpdir(const char *tmpdir, int parent_fd, int src_fd,
+			  struct passwd *pwd, int copy_content)
 {
 	char **args;
+	char *parent;
 	int rc = 0;
 
 	/* rsync files back */
@@ -720,24 +755,35 @@ static int cleanup_tmpdir(const char *tmpdir, int src_fd, struct passwd *pwd,
 			_("unable to switch to user for removing files under tmp dir\n"));
 		return ++rc;
 	}
-	if (!rm_rf(AT_FDCWD, tmpdir, 0, false)) {
+	if (!rm_rf(parent_fd, TMPDIR_NAME, 0, false)) {
 		fprintf(stderr,
 			_("Failed to recursively remove directory %s\n"),
 			tmpdir);
 		rc++;
 	}
 
-	/* Then remove the tmpdir itself as root */
+	/* Then remove the tmpdir itself and its parent as root */
 	if (setfsuid_checked(pwd->pw_uid, 0) < 0) {
 		fprintf(stderr,
 			_("unable to switch back to root to delete tmpdir\n"));
 		return ++rc;
 	}
-	if (rmdir(tmpdir) < 0) {
+	if (unlinkat(parent_fd, TMPDIR_NAME, AT_REMOVEDIR) < 0) {
 		fprintf(stderr, _("Failed to remove directory %s: %m\n"),
 			tmpdir);
 		rc++;
 	}
+	parent = strndup(tmpdir, strlen(tmpdir) - strlen("/" TMPDIR_NAME));
+	if (!parent) {
+		fprintf(stderr, _("Out of memory\n"));
+		return ++rc;
+	}
+	if (rmdir(parent) < 0) {
+		fprintf(stderr, _("Failed to remove directory %s: %m\n"),
+			parent);
+		rc++;
+	}
+	free(parent);
 
 	return rc;
 err:
@@ -751,33 +797,25 @@ err:
  * process waits for it child to exit to attempt to remove the directory.  If
  * it fails to remove the directory, we will need to rely on tmpreaper/tmpwatch
  * to clean it up.
+ *
+ * The tmpdir is mounted in the sandbox and has the context of the sandbox.
+ * Root ownership keeps the application from changing its mode, unless root
+ * is the caller.  The tmpdir is therefore not put in /tmp itself, but in a
+ * directory of its own there, which is neither mounted in the sandbox nor
+ * given its context, and which only root and the caller can search: the mode
+ * of the tmpdir then does not decide who reaches it.  That directory is
+ * returned pinned as @parent_fd, for cleanup_tmpdir().
  */
 static char *create_tmpdir(const char *src, struct stat *src_st,
-			   struct stat *out_st, struct passwd *pwd,
-			   const char *execcon)
+			   struct stat *out_st, int *parent_fd,
+			   struct passwd *pwd, const char *execcon)
 {
-	char *tmpdir = NULL;
+	char *parent = NULL, *tmpdir = NULL;
 	char **cmd = NULL;
-	int fd_t = -1, fd_s = -1;
+	int fd_p = -1, fd_t = -1, fd_s = -1;
 	struct stat tmp_st;
 	char *con = NULL;
-	bool created = false;
-	/* u::rwx,u:<caller>:rwx,g::---,m::rwx,o::--- */
-	const __le16 rwx = htole16(ACL_READ | ACL_WRITE | ACL_EXECUTE);
-	const __le32 no_id = htole32(ACL_UNDEFINED_ID);
-	const struct {
-		struct posix_acl_xattr_header hdr;
-		struct posix_acl_xattr_entry ent[5];
-	} acl = {
-		.hdr = { htole32(POSIX_ACL_XATTR_VERSION) },
-		.ent = {
-			{ htole16(ACL_USER_OBJ), rwx, no_id },
-			{ htole16(ACL_USER), rwx, htole32(pwd->pw_uid) },
-			{ htole16(ACL_GROUP_OBJ), htole16(0), no_id },
-			{ htole16(ACL_MASK), rwx, no_id },
-			{ htole16(ACL_OTHER), htole16(0), no_id },
-		},
-	};
+	bool created_parent = false, created = false;
 
 	/* get selinux context of source directory */
 	if (execcon) {
@@ -807,13 +845,49 @@ static char *create_tmpdir(const char *src, struct stat *src_st,
 	 * not used: it comes from the name service and need not be a single
 	 * path component.
 	 */
-	if (asprintf(&tmpdir, "/tmp/.sandbox-%u-XXXXXX",
+	if (asprintf(&parent, "/tmp/.sandbox-%u-XXXXXX",
 		     (unsigned int)pwd->pw_uid) == -1) {
 		fprintf(stderr, _("Out of memory\n"));
+		parent = NULL;
+		goto err;
+	}
+	if (mkdtemp(parent) == NULL) {
+		fprintf(stderr, _("Failed to create temporary directory: %s\n"),
+			strerror(errno));
+		goto err;
+	}
+
+	created_parent = true;
+
+	if (asprintf(&tmpdir, "%s/" TMPDIR_NAME, parent) == -1) {
+		fprintf(stderr, _("Out of memory\n"));
 		tmpdir = NULL;
 		goto err;
 	}
-	if (mkdtemp(tmpdir) == NULL) {
+
+	/* both directories must be owned by root:user */
+	fd_p = pin_dir(parent, &tmp_st);
+	if (fd_p < 0)
+		goto err;
+
+	if (check_owner_uid(0, parent, &tmp_st) < 0)
+		goto err;
+
+	if (check_owner_gid(getgid(), parent, &tmp_st) < 0)
+		goto err;
+
+	/*
+	 * The calling user only gets through the parent directory: what it
+	 * holds is created and removed by root. With the ACL, the mode is
+	 * 0710, and the group bits are the ACL mask, not the group's access.
+	 */
+	if (set_user_acl(fd_p, pwd->pw_uid, ACL_EXECUTE) == -1) {
+		fprintf(stderr, _("Unable to set ACL on %s: %s\n"), parent,
+			strerror(errno));
+		goto err;
+	}
+
+	if (mkdirat(fd_p, TMPDIR_NAME, 0700) == -1) {
 		fprintf(stderr, _("Failed to create temporary directory: %s\n"),
 			strerror(errno));
 		goto err;
@@ -821,10 +895,12 @@ static char *create_tmpdir(const char *src, struct stat *src_st,
 
 	created = true;
 
-	/* temporary directory must be owned by root:user */
-	fd_t = pin_dir(tmpdir, out_st);
-	if (fd_t < 0)
+	fd_t = openat(fd_p, TMPDIR_NAME,
+		      O_RDONLY | O_DIRECTORY | O_NOFOLLOW | O_CLOEXEC);
+	if (fd_t < 0 || fstat(fd_t, out_st) == -1) {
+		fprintf(stderr, _("Failed to open %s: %m\n"), tmpdir);
 		goto err;
+	}
 
 	if (check_owner_uid(0, tmpdir, out_st) < 0)
 		goto err;
@@ -832,14 +908,8 @@ static char *create_tmpdir(const char *src, struct stat *src_st,
 	if (check_owner_gid(getgid(), tmpdir, out_st) < 0)
 		goto err;
 
-	/*
-	 * Give the calling user access through an ACL entry for its UID
-	 * rather than through the group, which may have other members who
-	 * must not be able to read or populate the sandbox /tmp. Fail if
-	 * /tmp does not support ACLs instead of falling back to the group.
-	 */
-	if (fsetxattr(fd_t, "system.posix_acl_access", &acl, sizeof(acl), 0) ==
-	    -1) {
+	if (set_user_acl(fd_t, pwd->pw_uid,
+			 ACL_READ | ACL_WRITE | ACL_EXECUTE) == -1) {
 		fprintf(stderr, _("Unable to set ACL on %s: %s\n"), tmpdir,
 			strerror(errno));
 		goto err;
@@ -885,26 +955,33 @@ static char *create_tmpdir(const char *src, struct stat *src_st,
 	if (spawn_command(cmd, pwd->pw_uid, -1) != 0) {
 		fprintf(stderr,
 			_("Failed to populate runtime temporary directory\n"));
-		cleanup_tmpdir(tmpdir, -1, pwd, 0);
-		created = false;
+		cleanup_tmpdir(tmpdir, fd_p, -1, pwd, 0);
+		created_parent = false;
 		goto err;
 	}
 
+	*parent_fd = fd_p;
+	fd_p = -1;
 	goto good;
 err:
-	if (created) {
+	if (created_parent) {
 		/*
-		 * Best-effort removal of still-empty tmpdir.
+		 * Best-effort removal of the still-empty directories.
 		 * We do not use setfsuid_checked() here
 		 * because the fsuid is indeterminate on
 		 * some error paths.
 		 */
 		(void)setfsuid(0);
-		(void)rmdir(tmpdir);
+		if (created)
+			(void)unlinkat(fd_p, TMPDIR_NAME, AT_REMOVEDIR);
+		(void)rmdir(parent);
 	}
 	free(tmpdir);
 	tmpdir = NULL;
 good:
+	free(parent);
+	if (fd_p >= 0)
+		close(fd_p);
 	if (fd_t >= 0)
 		close(fd_t);
 	if (fd_s >= 0)
@@ -961,6 +1038,7 @@ struct sandbox_args {
 	const struct stat *st_homedir;
 	const struct stat *st_tmpdir_r;
 	const struct stat *st_runuserdir_s;
+	int fd_tmpdir_p;
 	const char *wayland_display;
 	const char *pipewire_socket;
 	const char *execcon;
@@ -1004,6 +1082,14 @@ static int sandbox_init(void *arg)
 	struct stat sb;
 	pid_t cmd_pid = -1;
 
+	/*
+	 * The parent of tmpdir_r is for the cleanup, which is not done here.
+	 * Do not hold it open in a process that the command may be able to
+	 * look at.
+	 */
+	if (args->fd_tmpdir_p >= 0)
+		close(args->fd_tmpdir_p);
+
 	/*
 	 * PID 1 of the new namespace. The handlers of seunshare are not for
 	 * this process nor for the command. It handles no signal, so that
@@ -1324,6 +1410,7 @@ int main(int argc, char **argv)
 
 	int fd;
 	int fd_tmpdir_s = -1;
+	int fd_tmpdir_p = -1; /* parent directory of tmpdir_r */
 	struct sandbox_args args;
 	char *stack;
 
@@ -1484,7 +1571,7 @@ int main(int argc, char **argv)
 	/* create runtime tmpdir */
 	if (tmpdir_s) {
 		tmpdir_r = create_tmpdir(tmpdir_s, &st_tmpdir_s, &st_tmpdir_r,
-					 pwd, execcon);
+					 &fd_tmpdir_p, pwd, execcon);
 		if (!tmpdir_r) {
 			fprintf(stderr,
 				_("Failed to create runtime temporary directory\n"));
@@ -1501,6 +1588,7 @@ int main(int argc, char **argv)
 	args.st_homedir = &st_homedir;
 	args.st_tmpdir_r = &st_tmpdir_r;
 	args.st_runuserdir_s = &st_runuserdir_s;
+	args.fd_tmpdir_p = fd_tmpdir_p;
 	args.wayland_display = wayland_display;
 	args.pipewire_socket = pipewire_socket;
 	args.execcon = execcon;
@@ -1554,14 +1642,16 @@ int main(int argc, char **argv)
 			execcon);
 
 	if (tmpdir_r)
-		cleanup_tmpdir(tmpdir_r, fd_tmpdir_s, pwd, 1);
+		cleanup_tmpdir(tmpdir_r, fd_tmpdir_p, fd_tmpdir_s, pwd, 1);
 	goto out;
 
 err:
 	/* No command has run to its end: there is nothing to copy back. */
 	if (tmpdir_r)
-		cleanup_tmpdir(tmpdir_r, fd_tmpdir_s, pwd, 0);
+		cleanup_tmpdir(tmpdir_r, fd_tmpdir_p, fd_tmpdir_s, pwd, 0);
 out:
+	if (fd_tmpdir_p >= 0)
+		close(fd_tmpdir_p);
 	if (fd_tmpdir_s >= 0)
 		close(fd_tmpdir_s);
 	free(tmpdir_r);
diff --git a/sandbox/tests/test_seunshare_tmpdir_private.py b/sandbox/tests/test_seunshare_tmpdir_private.py
new file mode 100644
index 000000000000..f1f93a36f6ac
--- /dev/null
+++ b/sandbox/tests/test_seunshare_tmpdir_private.py
@@ -0,0 +1,206 @@
+"""Check who reaches the runtime copy of the -t directory of seunshare.
+
+seunshare has to be run by root, so everything here runs as uid 0 of a user
+namespace. It is also a PID namespace, so that a process which a failing test
+lets escape is killed when the test run ends.
+
+Where the user namespace can have more users than root, a user other than the
+caller tries to reach the copy as well, and seunshare is also run set-user-ID
+by a caller who is not root.
+
+The mount namespace alone still has the directories of the system, so the
+tests only put something into, or change, a directory that they have mounted
+a tmpfs on. They do not remove what they put there: it goes away with the
+namespace.
+"""
+import glob
+import os
+import pwd
+import shutil
+import signal
+import stat
+import subprocess
+import sys
+import unittest
+
+UNSHARE = ["unshare", "--user", "--map-root-user", "--mount",
+           "--pid", "--fork", "--kill-child"]
+MORE_USERS = UNSHARE + ["--map-auto"]
+OTHER = 2
+BECOME_OTHER = "import os; os.setgroups([]); os.setgid(%d); os.setuid(%d)" % (
+    OTHER, OTHER)
+HOME = pwd.getpwuid(0).pw_dir
+KILLED = 128 + signal.SIGKILL
+
+# The command opens its /tmp to everybody, if it may, and leaves a file there.
+COMMAND = """
+import os, time
+try:
+    os.chmod("/tmp", 0o777)
+except PermissionError:
+    pass
+with open("/tmp/made", "w"):
+    pass
+os.chmod("/tmp/made", 0o4755)
+print("ready", flush=True)
+while True:
+    time.sleep(60)
+"""
+
+
+def mount_tmpfs(where, *options):
+    """Mount an empty tmpfs on the directory, or skip what needs it."""
+    if subprocess.call(["mount", "-t", "tmpfs"] + list(options) +
+                       ["tmpfs", where]) != 0:
+        raise unittest.SkipTest("cannot mount a tmpfs on %s" % where)
+
+
+def as_user(uid, gid):
+    return dict(user=uid, group=gid, extra_groups=[])
+
+
+def can(uid, code, *args):
+    """Tell whether the user can do what the code does."""
+    try:
+        return subprocess.call([sys.executable, "-c",
+                                "import os, sys\n" + code] + list(args),
+                               stderr=subprocess.DEVNULL,
+                               **as_user(uid, uid)) == 0
+    except (OSError, subprocess.SubprocessError):
+        # there is no such user in this user namespace
+        return False
+
+
+def caller():
+    """Return a user other than root whom seunshare accepts as its caller."""
+    with open("/etc/shells") as fd:
+        shells = fd.read().split()
+    for user in pwd.getpwall():
+        if user.pw_uid not in (0, OTHER) and user.pw_shell in shells and \
+           os.path.isdir(user.pw_dir) and can(user.pw_uid, ""):
+            return user
+    return None
+
+
+# The exit status of the probe below when the capabilities cannot be dropped:
+# not one that Python ends with for an error of the probe itself.
+NO_CAPABILITY_DROP = 77
+
+# What seunshare does first, see drop_caps() there.
+CAPABILITY_DROP = """
+import ctypes, sys
+NO_CAPABILITY_DROP = %d
+capng = ctypes.CDLL("libcap-ng.so.0")
+CAPS = 16    # CAPNG_SELECT_CAPS
+if capng.capng_have_capabilities(CAPS) != 0:    # CAPNG_NONE
+    capng.capng_clear(CAPS)
+    if capng.capng_lock() == -1 or capng.capng_apply(CAPS) == -1:
+        sys.exit(NO_CAPABILITY_DROP)
+""" % NO_CAPABILITY_DROP
+
+
+def require_capability_drop():
+    """Skip where a process cannot drop its capabilities the way seunshare
+    does, as in the user namespace of some containers: the mounts work
+    there, and seunshare still cannot run."""
+    status = subprocess.call([sys.executable, "-c", CAPABILITY_DROP])
+    if status == NO_CAPABILITY_DROP:
+        raise unittest.SkipTest("capabilities cannot be dropped here")
+    if status != 0:
+        raise RuntimeError("the probe of the capability drop failed")
+
+
+class SeunsharePrivateTmpdirTests(unittest.TestCase):
+    @classmethod
+    def setUpClass(cls):
+        require_capability_drop()
+        # seunshare refuses directories that its caller does not own
+        if os.stat(HOME).st_uid != 0:
+            mount_tmpfs(HOME)
+        cls.more_users = can(OTHER, "")
+
+    def setUp(self):
+        # Each test has a /tmp of its own, and so does not find what a
+        # seunshare that had to be killed has left behind in another one.
+        # It is not nosuid: a copy of seunshare here can be set-user-ID.
+        mount_tmpfs("/tmp", "-o", "mode=1777")
+
+    def sandbox(self, seunshare, tmpdir, **user):
+        box = subprocess.Popen([seunshare, "-t", tmpdir, "--",
+                                sys.executable, "-c", COMMAND],
+                               stdout=subprocess.PIPE, **user)
+        self.addCleanup(box.wait)
+        self.addCleanup(box.kill)
+        self.addCleanup(box.stdout.close)
+        # The mounts worked and capabilities can be dropped, so nothing
+        # that seunshare needs is missing here.
+        self.assertEqual(box.stdout.readline(), b"ready\n",
+                         "seunshare did not start the command")
+        return box
+
+    def check(self, box, tmpdir, uid, opened):
+        """Verify that only the caller reaches the copy, whatever its mode,
+        and that it is copied back and removed in the end."""
+        tops = glob.glob("/tmp/.sandbox-*")
+        self.assertEqual(len(tops), 1)
+        top = tops[0]
+        made = [os.path.join(where, "made")
+                for where, _, files in os.walk(top) if "made" in files]
+        self.assertEqual(len(made), 1)
+        copy = os.path.dirname(made[0])
+        self.assertEqual(stat.S_IMODE(os.stat(copy).st_mode) & 0o007,
+                         0o007 if opened else 0)
+
+        # What is in /tmp itself is not open, though.
+        self.assertEqual(os.stat(top).st_uid, 0)
+        self.assertEqual(stat.S_IMODE(os.stat(top).st_mode) & 0o007, 0)
+        if self.more_users:
+            self.assertFalse(can(OTHER, "os.stat(sys.argv[1])", made[0]))
+        if uid != 0:
+            self.assertTrue(can(uid, "os.stat(sys.argv[1])", made[0]))
+            # The caller cannot put something else in the place of the copy.
+            self.assertFalse(can(uid, "os.rename(sys.argv[1], sys.argv[2])",
+                                 copy, copy + ".moved"))
+
+        box.send_signal(signal.SIGTERM)
+        self.assertEqual(box.wait(timeout=30), KILLED)
+        self.assertTrue(os.path.exists(os.path.join(tmpdir, "made")))
+        self.assertEqual(glob.glob("/tmp/.sandbox-*"), [])
+
+    def test_root(self):
+        "Verify that the /tmp of root's sandbox stays closed when the command opens it"
+        tmpdir = "/tmp/seunshare-test-root"
+        os.mkdir(tmpdir)
+        # root owns the copy: nothing keeps the command from the chmod
+        self.check(self.sandbox("./seunshare", tmpdir), tmpdir, 0, True)
+
+    def test_user(self):
+        "Verify that a caller other than root still gets its /tmp, and nobody else"
+        user = caller() if self.more_users else None
+        if user is None:
+            self.skipTest("no user other than root can be the caller")
+        # the home of the caller becomes its own below
+        mount_tmpfs(user.pw_dir)
+        tmpdir = "/tmp/seunshare-test-user"
+        os.mkdir(tmpdir)
+        for owned in user.pw_dir, tmpdir:
+            os.chown(owned, user.pw_uid, user.pw_gid)
+        seunshare = "/tmp/seunshare"
+        shutil.copy("./seunshare", seunshare)
+        os.chmod(seunshare, 0o4755)
+        box = self.sandbox(seunshare, tmpdir, cwd="/",
+                           **as_user(user.pw_uid, user.pw_gid))
+        self.check(box, tmpdir, user.pw_uid, False)
+
+
+if __name__ == "__main__":
+    if os.getpid() == 1:
+        os.chdir(os.path.join(os.path.dirname(os.path.abspath(__file__)), ".."))
+        unittest.main()
+    elif subprocess.call(MORE_USERS + [sys.executable, "-c", BECOME_OTHER],
+                         stderr=subprocess.DEVNULL) == 0:
+        os.execvp(MORE_USERS[0], MORE_USERS + [sys.executable] + sys.argv)
+    elif subprocess.call(UNSHARE + ["true"]) == 0:
+        os.execvp(UNSHARE[0], UNSHARE + [sys.executable] + sys.argv)
+    else:
+        print("User namespaces are required for this test")
-- 
2.56.1

