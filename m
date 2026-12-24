Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=54.240.27.203
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798109158;
	b=pTQEmFRaZtg2McZePT4QdAuHc9xHdepcprJnWwUfAuhoWiQvWEcJd73caLZuJFnVBk/M
	 oehxnUofaxS79MIn96CdUfwWsZ35fdtUvt/cujWaBpujn2WIb3HMm/1w0Oq0hAV1R36lw
	 1503EmePBGdW6zCpT1YyNzeeQPgZwTr+LhSUyFx5M5ODKtceISmRbsR8t/1TS4Wf38jDn
	 O5gzGg/fUmSKui6w00P1eN2RY8DX6Iz1PmqTsj6v3sRjeJLAoqAx2q8pgPUdheH22m5ZA
	 CuFKXZ7xPDzmr4ol1tsEwjpxH+jalYY1cXByPGM60qco+1u3QHnyLO2Z5QJ47KB+kYA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798109158;
	h=DMARC-Filter:DKIM-Signature:DKIM-Signature:From:To:Cc:Subject:Date:
	 Message-ID:In-Reply-To:References:Content-Type:
	 Content-Transfer-Encoding:MIME-Version:Feedback-ID:X-SES-Outgoing;
	bh=tyfboswLL7izs/6aQlYkMO7MxisEObCkUBD5qi+nkZ4=;
	b=ooHtHNzCcBHBVFXlVZuwutzqSgFnT9XVUelm5ntF9joi7n+DFXiLDEymLFZKvP+ETVuP
	 oQCNk+Ng3QqgTVuHvc5NHJB6gVoA6pSiIiVM1fEgJURiIvBBHrYggRIDdZ1j22zYkMDNM
	 DBHpFrEO4XoWfCEsZVC1GcAxNHMNUt/KUsRwfmKiaS3doo6mHPTRB98Op203vduSI37JH
	 9eO8Nm2WR8Sgex/cY652O5cOkFOxLlSoe3G0FpJ6gTqiy5xKrdt+4V9ltgXJwOxDBO9sj
	 MGCHnU9FLsm4fou3yoo5QHi+2BvKsALLxxTfgS8YsrCu6mJcRAACyCBhigw3KPyMJCA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=lime-technology.com;
	spf=pass smtp.mailfrom=us-west-2.amazonses.com;
	dkim=pass header.d=lime-technology.com header.i=@lime-technology.com header.a=rsa-sha256 header.s=qowqvhjm6afz3clx5gdyljzijri7jh7i header.b=m99s54of;
	dkim=pass header.d=amazonses.com header.i=@amazonses.com header.a=rsa-sha256 header.s=hsbnp7p3ensaochzwyq5wwmceodymuwv header.b=xBBtNlrh;
	arc=none smtp.remote-ip=54.240.27.203
Received: from a27-203.smtp-out.us-west-2.amazonses.com (a27-203.smtp-out.us-west-2.amazonses.com [54.240.27.203])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 74AD3606A31A
	for <selinux@vger.kernel.org>; Thu, 24 Dec 2026 10:45:57 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 74AD3606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=lime-technology.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=us-west-2.amazonses.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=lime-technology.com header.i=@lime-technology.com header.a=rsa-sha256 header.s=qowqvhjm6afz3clx5gdyljzijri7jh7i header.b=m99s54of;
	dkim=pass (1024-bit key, unprotected) header.d=amazonses.com header.i=@amazonses.com header.a=rsa-sha256 header.s=hsbnp7p3ensaochzwyq5wwmceodymuwv header.b=xBBtNlrh
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/simple;
	s=qowqvhjm6afz3clx5gdyljzijri7jh7i; d=lime-technology.com;
	t=1798109157;
	h=From:To:Cc:Subject:Date:Message-ID:In-Reply-To:References:Content-Type:Content-Transfer-Encoding:MIME-Version;
	bh=DWwb+XptzMOQdOqkuTiDHL8jVYnb74sLlZd8mIl++Kc=;
	b=m99s54of+GsOyBI8MYcHgiXBg982wti0TuuiYJIjLQEqC43o/Kez0l/IpnWa3qah
	lrKrMvexY/LauOwR7DrGUbo+ItGaAkky0magmQBZp70qarx7DQ64uAQg7BfbcMDoIHH
	MBTNOlxewGa3LlhJSMiYGq6H4i425mzSQPDG1plCHBGuZqEoQEIR6xCDXnTZJaS7A10
	wlzTRH8cz4UX+52B7f1W0dKrnMGYw5qWt//CMjNY2VtKNhQYtttnk4w19wKqdwNg/pK
	nD2v69umS7S/H7DHKE8uDoOKEh+id7M6rYJGIbCNdtEWT4Y148deWwZ4NAdpWsJOlA1
	nl4/m7u0aA==
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/simple;
	s=hsbnp7p3ensaochzwyq5wwmceodymuwv; d=amazonses.com; t=1798109157;
	h=From:To:Cc:Subject:Date:Message-ID:In-Reply-To:References:Content-Type:Content-Transfer-Encoding:MIME-Version:Feedback-ID;
	bh=DWwb+XptzMOQdOqkuTiDHL8jVYnb74sLlZd8mIl++Kc=;
	b=xBBtNlrhq2BKNWKCcBHCr3CFg8SRDl/os9pZk4Yn45wYeELYHdD7HkweoLjM8cPM
	iXGF9c+8tx30oFzdqoEhLbeIht2lDB/5yduoA9vmwHXiRkZDkLRHi2VV4o5XjAsbcam
	2se0bsL+XDmkndQh6ni/L3ujxxdgRUGeETfN14yY=
From: Simon Fairweather <simon@lime-technology.com>
To: selinux@vger.kernel.org
Cc: stephen.smalley.work@gmail.com
Subject: [RFC PATCH userspace v3 2/2] libsemanage: recover interrupted final
 policy rollback
Date: Thu, 24 Dec 2026 10:45:56 +0000
Message-ID: <010101a2a7a85640-4ac9ef7a-16ea-45e1-9e8e-8eb5aa2b41e3-000000@us-west-2.amazonses.com>
In-Reply-To: <010101a2a363ec6d-462fc9a2-e47a-4f00-9818-29dd291863b0-000000@us-west-2.amazonses.com>
References: <010101a2a363e495-c1807d65-d5cb-4364-bf4d-e4614b2b4c93-000000@us-west-2.amazonses.com>
 <010101a2a363ec6d-462fc9a2-e47a-4f00-9818-29dd291863b0-000000@us-west-2.amazonses.com>
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: 7bit
X-Mailing-List: selinux@vger.kernel.org
List-Id: <selinux.vger.kernel.org>
List-Post: <mailto:selinux@vger.kernel.org>
List-Help: <mailto:selinux+help@vger.kernel.org>
List-Subscribe: <mailto:selinux+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:selinux+unsubscribe@vger.kernel.org>
List-Owner: <mailto:selinux+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Feedback-ID: ::1.us-west-2.xARkzjMu0fo7E6GQ7417QKVSxxtxp2LwwGoVph/f1Sk=:AmazonSES
X-SES-Outgoing: 2026.12.24-54.240.27.203

Before replacing active or its final files, record the original
active directory and which final paths existed. Keep hard links to
existing policy files on their own filesystems. Leave the record and
links in place when any step of rollback fails.

Check for unfinished recovery under the transaction and active locks
before copying active into the next sandbox. Restore the original
files and remove paths that were absent. If the original active
directory cannot be verified, stop and explain how to restore it
without discarding the previous store. Keep ambiguous backup links.
Only remove differing links after the commit or rollback is resolved.

Tests fail restoration of an existing policy file, removal of a new
local file-contexts file, and restoration of the active store. Fresh
handles verify the loader inputs and file-context lookups. Also cover
an absent original binary policy, with no old policy to reload.

Signed-off-by: Simon Fairweather <simon@lime-technology.com>
---
Changes since v2:
- Persist recovery state for the original active store, saved files,
  and paths that were absent.
- Refuse a new transaction if the original store cannot be verified.
- Exercise a fresh handle after each reported restore failure.

Fedora 44 aarch64 and native x86-64 passed the libsemanage test target
and format checks. Each run passed 168 tests and 3,396 assertions.

Applies after the revised v3 patch 1/2:
https://lore.kernel.org/selinux/010101a2a3da2217-19d3f4bf-93c6-4a0a-81db-741d56072690-000000@us-west-2.amazonses.com/

 libsemanage/src/direct_api.c                  |   2 +
 libsemanage/src/semanage_store.c              | 568 +++++++++++++++--
 libsemanage/src/semanage_store.h              |   2 +
 libsemanage/tests/.gitignore                  |   1 +
 libsemanage/tests/Makefile                    |   8 +-
 .../tests/regression/test_final_rollback.c    | 574 ++++++++++++++++++
 6 files changed, 1088 insertions(+), 67 deletions(-)
 create mode 100644 libsemanage/tests/regression/test_final_rollback.c

diff --git a/libsemanage/src/direct_api.c b/libsemanage/src/direct_api.c
index e87c05dff..fcbaa1e3b 100644
--- a/libsemanage/src/direct_api.c
+++ b/libsemanage/src/direct_api.c
@@ -471,6 +471,8 @@ static int semanage_direct_begintrans(semanage_handle_t *sh)
 	if (semanage_get_trans_lock(sh) < 0) {
 		return -1;
 	}
+	if (semanage_recover_final(sh) < 0)
+		goto err_unlock;
 	if ((semanage_make_sandbox(sh)) < 0) {
 		goto err_unlock;
 	}
diff --git a/libsemanage/src/semanage_store.c b/libsemanage/src/semanage_store.c
index ee018e506..8ab9adec9 100644
--- a/libsemanage/src/semanage_store.c
+++ b/libsemanage/src/semanage_store.c
@@ -4,6 +4,7 @@
  *          Christopher Ashworth <cashworth@tresys.com>
  *          Chris PeBenito <cpebenito@tresys.com>
  *	    Caleb Case <ccase@tresys.com>
+ *	    Simon Fairweather <simon@lime-technology.com> (rollback)
  *
  * Copyright (C) 2004-2006,2009 Tresys Technology, LLC
  * Copyright (C) 2005 Red Hat, Inc.
@@ -46,6 +47,7 @@ typedef struct dbase_policydb dbase_t;
 #include <dirent.h>
 #include <errno.h>
 #include <fcntl.h>
+#include <inttypes.h>
 #include <stdio.h>
 #include <stdio_ext.h>
 #include <stdlib.h>
@@ -71,6 +73,9 @@ enum semanage_file_defs {
 	SEMANAGE_ROOT,
 	SEMANAGE_TRANS_LOCK,
 	SEMANAGE_READ_LOCK,
+	SEMANAGE_RECOVERY,
+	SEMANAGE_RECOVERY_TMP,
+	SEMANAGE_RECOVERY_DONE,
 	SEMANAGE_NUM_FILES
 };
 
@@ -85,7 +90,12 @@ static int semanage_paths_initialized = 0;
 
 /* These are paths relative to the bottom of the module store */
 static const char *const semanage_relative_files[SEMANAGE_NUM_FILES] = {
-	"", "/semanage.trans.LOCK", "/semanage.read.LOCK"
+	"",
+	"/semanage.trans.LOCK",
+	"/semanage.read.LOCK",
+	"/.semanage-recovery",
+	"/.semanage-recovery.tmp",
+	"/.semanage-recovery.done"
 };
 
 static const char *const semanage_store_paths[SEMANAGE_NUM_STORES] = {
@@ -790,6 +800,17 @@ int semanage_create_store(semanage_handle_t *sh, int create)
 			return -1;
 		}
 	}
+	/* Do not fill in a missing active directory or module tree while an
+	 * interrupted transaction still owns the store. */
+	if (create) {
+		if (lstat(semanage_files[SEMANAGE_RECOVERY], &sb) == 0)
+			return 0;
+		if (errno != ENOENT) {
+			ERR(sh, "Could not inspect %s.",
+			    semanage_files[SEMANAGE_RECOVERY]);
+			return -1;
+		}
+	}
 	/* We no longer need to use mkdir_recursive at this point: the toplevel
 	   directory hierarchy has been created by now.  */
 	path = semanage_path(SEMANAGE_ACTIVE, SEMANAGE_TOPLEVEL);
@@ -1979,61 +2000,216 @@ cleanup:
 	return status;
 }
 
-/* Load the contexts of the final tmp into the final selinux directory.
- * Return 0 on success, -3 on error.
- */
-static int semanage_install_final_tmp(semanage_handle_t *sh)
+enum semanage_final_original {
+	SEMANAGE_FINAL_UNCHANGED = '0',
+	SEMANAGE_FINAL_ABSENT = '1',
+	SEMANAGE_FINAL_SAVED = '2',
+};
+
+struct semanage_final_recovery {
+	uintmax_t device;
+	uintmax_t inode;
+	unsigned int reload;
+	char files[SEMANAGE_FINAL_PATH_NUM + 1];
+};
+
+static int semanage_sync_directory(const char *path)
 {
-	int status = -3;
-	int ret = 0;
-	int i = 0;
-	const char *src = NULL;
-	const char *dst = NULL;
-	struct stat sb;
-	char fn[PATH_MAX];
+	int fd = open(path, O_RDONLY | O_DIRECTORY | O_CLOEXEC);
+	int status, errsv;
 
-	/* For each of the final files install it if it exists.
-	 * i = 1 to avoid copying the top level directory.
-	 */
-	for (i = 1; i < SEMANAGE_FINAL_PATH_NUM; i++) {
-		src = semanage_final_path(SEMANAGE_FINAL_TMP, i);
-		dst = semanage_final_path(SEMANAGE_FINAL_SELINUX, i);
+	if (fd < 0)
+		return -1;
+	status = fsync(fd);
+	errsv = errno;
+	close(fd);
+	errno = errsv;
+	return status;
+}
 
-		/* skip file if src doesn't exist */
-		if (stat(src, &sb) != 0)
-			continue;
+static int semanage_backup_name(const char *dst, const char *suffix,
+				char path[PATH_MAX])
+{
+	const char *basename = strrchr(dst, '/');
+	int len;
 
-		/* skip genhomedircon if configured */
-		if (sh->conf->disable_genhomedircon &&
-		    i == SEMANAGE_FC_HOMEDIRS)
-			continue;
+	assert(basename);
+	len = snprintf(path, PATH_MAX, "%.*s/.semanage-rollback-%s%s",
+		       (int)(basename - dst), dst, basename + 1, suffix);
+	if (len < 0 || len >= PATH_MAX) {
+		errno = ENAMETOOLONG;
+		return -1;
+	}
+	return 0;
+}
 
-		if (strlen(dst) >= sizeof(fn)) {
-			ERR(sh, "Unable to compose the final paths.");
-			status = -1;
-			goto cleanup;
+static bool semanage_same_inode(const struct stat *a, const struct stat *b)
+{
+	return a->st_dev == b->st_dev && a->st_ino == b->st_ino;
+}
+
+/* With no journal, only a link to the installed inode is known to be
+ * redundant. A resolved journal also proves its backups are disposable. */
+static int semanage_clean_final_backups(semanage_handle_t *sh, bool resolved)
+{
+	for (int i = 1; i < SEMANAGE_FINAL_PATH_NUM; i++) {
+		const char *dst =
+			semanage_final_path(SEMANAGE_FINAL_SELINUX, i);
+		char path[PATH_MAX];
+		struct stat saved, installed;
+
+		if (semanage_backup_name(dst, "", path) < 0)
+			return -1;
+		if (lstat(path, &saved) < 0) {
+			if (errno == ENOENT)
+				continue;
+			ERR(sh, "Could not inspect final policy backup %s.",
+			    path);
+			return -1;
 		}
-		strcpy(fn, dst);
-		ret = semanage_mkpath(sh, dirname(fn));
-		if (ret < 0) {
-			goto cleanup;
+		if (!resolved && (lstat(dst, &installed) < 0 ||
+				  !semanage_same_inode(&saved, &installed))) {
+			errno = 0;
+			ERR(sh,
+			    "Final policy backup %s differs from %s. "
+			    "Preserve both files and restore the last known good policy before retrying.",
+			    path, dst);
+			return -1;
+		}
+		if (unlink(path) < 0) {
+			ERR(sh, "Could not remove final policy backup %s.",
+			    path);
+			return -1;
 		}
+		if (!resolved)
+			WARN(sh, "Removed redundant final policy backup %s.",
+			     path);
+	}
+	return 0;
+}
 
-		ret = semanage_copy_file(sh, src, dst, sh->conf->file_mode,
-					 true);
-		if (ret < 0) {
-			ERR(sh, "Could not copy %s to %s.", src, dst);
-			goto cleanup;
+static int
+semanage_sync_final_dirs(const struct semanage_final_recovery *recovery)
+{
+	char path[PATH_MAX], previous[PATH_MAX] = "";
+
+	for (int i = 1; i < SEMANAGE_FINAL_PATH_NUM; i++) {
+		const char *dst =
+			semanage_final_path(SEMANAGE_FINAL_SELINUX, i);
+		char *dir;
+
+		if (recovery->files[i] == SEMANAGE_FINAL_UNCHANGED)
+			continue;
+		if (strlen(dst) >= sizeof(path)) {
+			errno = ENAMETOOLONG;
+			return -1;
 		}
+		strcpy(path, dst);
+		dir = dirname(path);
+		if (strcmp(previous, dir) == 0)
+			continue;
+		if (semanage_sync_directory(dir) < 0)
+			return -1;
+		strcpy(previous, dir);
+	}
+	return 0;
+}
+
+/* The transaction and active locks protect the journal and the final files.
+ * Publish the complete record before either store or any final file changes. */
+static int
+semanage_write_recovery(const struct semanage_final_recovery *recovery)
+{
+	const char *path = semanage_files[SEMANAGE_RECOVERY_TMP];
+	int fd, len, status = -1, errsv;
+	char contents[256];
+
+	len = snprintf(contents, sizeof(contents), "1 %ju %ju %u %s\n",
+		       recovery->device, recovery->inode, recovery->reload,
+		       recovery->files);
+	if (len < 0 || len >= (int)sizeof(contents)) {
+		errno = EINVAL;
+		return -1;
+	}
+	if (unlink(path) < 0 && errno != ENOENT)
+		return -1;
+	fd = open(path, O_WRONLY | O_CREAT | O_EXCL | O_CLOEXEC, 0600);
+	if (fd < 0)
+		return -1;
+	if (write_full(fd, contents, len) < 0 || fsync(fd) < 0)
+		goto out;
+	if (rename(path, semanage_files[SEMANAGE_RECOVERY]) < 0)
+		goto out;
+	status = semanage_sync_directory(semanage_files[SEMANAGE_ROOT]);
+out:
+	errsv = errno;
+	close(fd);
+	errno = errsv;
+	return status;
+}
+
+static int semanage_move_store(semanage_handle_t *sh, const char *src,
+			       const char *dst,
+			       struct semanage_final_recovery *recovery)
+{
+	int status = rename(src, dst);
+
+	if (status == 0 || errno != EXDEV)
+		return status;
+
+	/* A copy-and-remove fallback can change the store without changing
+	 * the original directory inode. Record that it cannot prove recovery
+	 * before entering that non-atomic path. */
+	recovery->inode = 0;
+	if (semanage_write_recovery(recovery) < 0)
+		return -1;
+	return semanage_rename(sh, src, dst);
+}
+
+/* 1: record read, 0: missing, -1: inaccessible or invalid. */
+static int semanage_read_recovery(enum semanage_file_defs file,
+				  struct semanage_final_recovery *recovery)
+{
+	char contents[256];
+	int fd, matched, used = 0, errsv;
+	unsigned int version;
+	ssize_t len;
+
+	fd = open(semanage_files[file], O_RDONLY | O_CLOEXEC | O_NOFOLLOW);
+	if (fd < 0)
+		return errno == ENOENT ? 0 : -1;
+	len = read(fd, contents, sizeof(contents) - 1);
+	errsv = errno;
+	close(fd);
+	if (len < 0) {
+		errno = errsv;
+		return -1;
 	}
+	contents[len] = '\0';
+	matched = sscanf(contents, "%u %ju %ju %u %n", &version,
+			 &recovery->device, &recovery->inode, &recovery->reload,
+			 &used);
+	if (matched != 4 || version != 1 || recovery->reload > 1 ||
+	    len - used != SEMANAGE_FINAL_PATH_NUM + 1 ||
+	    contents[len - 1] != '\n')
+		goto invalid;
+	memcpy(recovery->files, contents + used, SEMANAGE_FINAL_PATH_NUM);
+	recovery->files[SEMANAGE_FINAL_PATH_NUM] = '\0';
+	if (recovery->files[0] != SEMANAGE_FINAL_UNCHANGED ||
+	    strspn(recovery->files, "012") != SEMANAGE_FINAL_PATH_NUM)
+		goto invalid;
+	return 1;
+invalid:
+	errno = EINVAL;
+	return -1;
+}
 
+static int semanage_should_reload(semanage_handle_t *sh)
+{
 	if (!sh->do_reload)
-		goto skip_reload;
+		return 0;
 
-	/* This stats what libselinux says the active store is (according to config)
-	 * and what we are installing to, to decide if they are the same store. If
-	 * they are not then we do not reload policy.
-	 */
+	/* Reload only when the store matches the configured SELinux policy. */
 	const char *really_active_store = selinux_policy_root();
 	struct stat astore;
 	struct stat istore;
@@ -2043,30 +2219,268 @@ static int semanage_install_final_tmp(semanage_handle_t *sh)
 	if (stat(really_active_store, &astore) == 0) {
 		if (stat(storepath, &istore)) {
 			ERR(sh, "Could not stat store path %s.", storepath);
-			goto cleanup;
+			return -1;
 		}
 
 		if (!(astore.st_ino == istore.st_ino &&
 		      astore.st_dev == istore.st_dev)) {
 			/* They are not the same store */
-			goto skip_reload;
+			return 0;
 		}
 	} else if (errno == ENOENT &&
 		   strcmp(really_active_store, storepath) != 0) {
 		errno = 0;
-		goto skip_reload;
+		return 0;
 	}
 
-	if (semanage_reload_policy(sh)) {
-		goto cleanup;
+	return 1;
+}
+
+static int
+semanage_prepare_final_backups(semanage_handle_t *sh,
+			       struct semanage_final_recovery *recovery)
+{
+	struct stat sb;
+	int reload;
+
+	if (stat(semanage_path(SEMANAGE_ACTIVE, SEMANAGE_TOPLEVEL), &sb) < 0)
+		return -1;
+	recovery->device = sb.st_dev;
+	recovery->inode = sb.st_ino;
+	memset(recovery->files, SEMANAGE_FINAL_UNCHANGED,
+	       SEMANAGE_FINAL_PATH_NUM);
+	for (int i = 1; i < SEMANAGE_FINAL_PATH_NUM; i++) {
+		const char *src = semanage_final_path(SEMANAGE_FINAL_TMP, i);
+		const char *dst =
+			semanage_final_path(SEMANAGE_FINAL_SELINUX, i);
+		char path[PATH_MAX];
+
+		if (sh->conf->disable_genhomedircon &&
+		    i == SEMANAGE_FC_HOMEDIRS)
+			continue;
+		if (stat(src, &sb) < 0) {
+			if (errno == ENOENT)
+				continue;
+			ERR(sh, "Could not inspect staged policy file %s.",
+			    src);
+			return -1;
+		}
+		if (strlen(dst) >= sizeof(path)) {
+			errno = ENAMETOOLONG;
+			return -1;
+		}
+		strcpy(path, dst);
+		if (semanage_mkpath(sh, dirname(path)) < 0 ||
+		    semanage_backup_name(dst, "", path) < 0)
+			return -1;
+		if (linkat(AT_FDCWD, dst, AT_FDCWD, path, 0) == 0)
+			recovery->files[i] = SEMANAGE_FINAL_SAVED;
+		else if (errno == ENOENT)
+			recovery->files[i] = SEMANAGE_FINAL_ABSENT;
+		else {
+			ERR(sh, "Could not back up final policy file %s.", dst);
+			return -1;
+		}
 	}
+	reload = semanage_should_reload(sh);
+	if (reload < 0)
+		return -1;
+	recovery->reload = reload;
+	if (semanage_sync_final_dirs(recovery) < 0)
+		return -1;
+	return semanage_write_recovery(recovery);
+}
 
-skip_reload:
-	status = 0;
-cleanup:
+/* Keep the backup link until recovery is complete. A second recovery can
+ * therefore undo a partial restore even if the first process died. */
+static int semanage_restore_final_file(const char *dst, const char *path)
+{
+	char restore[PATH_MAX];
+	struct stat saved, installed;
+
+	if (lstat(path, &saved) < 0 ||
+	    semanage_backup_name(dst, ".restore", restore) < 0)
+		return -1;
+	if (unlink(restore) < 0 && errno != ENOENT)
+		return -1;
+	if (lstat(dst, &installed) == 0 &&
+	    semanage_same_inode(&saved, &installed))
+		return 0;
+	if (linkat(AT_FDCWD, path, AT_FDCWD, restore, 0) < 0)
+		return -1;
+	if (rename(restore, dst) < 0) {
+		int errsv = errno;
+
+		unlink(restore);
+		errno = errsv;
+		return -1;
+	}
+	return 0;
+}
+
+static int
+semanage_restore_final(semanage_handle_t *sh,
+		       const struct semanage_final_recovery *recovery)
+{
+	int status = 0;
+
+	for (int i = 1; i < SEMANAGE_FINAL_PATH_NUM; i++) {
+		const char *dst =
+			semanage_final_path(SEMANAGE_FINAL_SELINUX, i);
+		char path[PATH_MAX];
+
+		if (recovery->files[i] == SEMANAGE_FINAL_SAVED) {
+			if (semanage_backup_name(dst, "", path) < 0 ||
+			    semanage_restore_final_file(dst, path) < 0) {
+				ERR(sh,
+				    "Could not restore original final policy file %s.",
+				    dst);
+				status = -1;
+			}
+		} else if (recovery->files[i] == SEMANAGE_FINAL_ABSENT &&
+			   unlink(dst) < 0 && errno != ENOENT) {
+			ERR(sh, "Could not remove new final policy file %s.",
+			    dst);
+			status = -1;
+		}
+	}
+	return status;
+}
+
+static int semanage_remove_resolved_recovery(
+	semanage_handle_t *sh, const struct semanage_final_recovery *recovery)
+{
+	if (semanage_clean_final_backups(sh, true) < 0 ||
+	    semanage_sync_final_dirs(recovery) < 0 ||
+	    unlink(semanage_files[SEMANAGE_RECOVERY_DONE]) < 0)
+		return -1;
+	return semanage_sync_directory(semanage_files[SEMANAGE_ROOT]);
+}
+
+static int
+semanage_finish_recovery(semanage_handle_t *sh,
+			 const struct semanage_final_recovery *recovery)
+{
+	if (rename(semanage_files[SEMANAGE_RECOVERY],
+		   semanage_files[SEMANAGE_RECOVERY_DONE]) < 0 ||
+	    semanage_sync_directory(semanage_files[SEMANAGE_ROOT]) < 0)
+		return -1;
+	if (semanage_remove_resolved_recovery(sh, recovery) < 0)
+		WARN(sh, "Could not clean up resolved policy recovery: %m.");
+	return 0;
+}
+
+static bool
+semanage_is_original_active(const struct semanage_final_recovery *recovery)
+{
+	struct stat sb;
+	const char *active = semanage_path(SEMANAGE_ACTIVE, SEMANAGE_TOPLEVEL);
+
+	return recovery->inode && stat(active, &sb) == 0 &&
+	       (uintmax_t)sb.st_dev == recovery->device &&
+	       (uintmax_t)sb.st_ino == recovery->inode;
+}
+
+static void semanage_recovery_error(semanage_handle_t *sh)
+{
+	int errsv = errno;
+
+	errno = 0;
+	ERR(sh,
+	    "Incomplete policy transaction recorded in %s. "
+	    "Preserve this record, the final policy backups and the active and previous stores. "
+	    "If active was not restored, move the rejected active directory aside and "
+	    "restore the original directory from previous, then retry a transaction. "
+	    "If the original cannot be identified, restore a known good backup of the "
+	    "active store and final policy files before moving the recovery record and "
+	    "its backup links aside.",
+	    semanage_files[SEMANAGE_RECOVERY]);
+	errno = errsv;
+}
+
+/* Called with the transaction lock, before the new sandbox copies active or
+ * any previous store can be deleted. A failed active rollback requires the
+ * administrator to put the original directory back before another commit. */
+int semanage_recover_final(semanage_handle_t *sh)
+{
+	struct semanage_final_recovery recovery;
+	int pending, resolved, status = -1;
+
+	if (semanage_get_active_lock(sh) < 0)
+		return -1;
+	pending = semanage_read_recovery(SEMANAGE_RECOVERY, &recovery);
+	if (pending < 0)
+		goto refused;
+	if (pending) {
+		bool reload = recovery.reload &&
+			      recovery.files[SEMANAGE_KERNEL] !=
+				      SEMANAGE_FINAL_ABSENT;
+
+		if (!semanage_is_original_active(&recovery))
+			goto refused;
+		if (reload && semanage_should_reload(sh) != 1) {
+			ERR(sh,
+			    "Recovery requires a reload of the active policy store. "
+			    "Retry with policy reload enabled.");
+			goto refused;
+		}
+		if (semanage_restore_final(sh, &recovery) < 0 ||
+		    semanage_sync_final_dirs(&recovery) < 0)
+			goto refused;
+		if (reload && semanage_reload_policy(sh) != 0)
+			goto refused;
+		if (semanage_finish_recovery(sh, &recovery) < 0)
+			goto refused;
+		status = 0;
+		goto out;
+	}
+	resolved = semanage_read_recovery(SEMANAGE_RECOVERY_DONE, &recovery);
+	if (resolved < 0 || (resolved && semanage_remove_resolved_recovery(
+						 sh, &recovery) < 0)) {
+		ERR(sh,
+		    "Could not clean resolved policy recovery %s. "
+		    "Correct the filesystem error and retry.",
+		    semanage_files[SEMANAGE_RECOVERY_DONE]);
+		goto out;
+	}
+	status = semanage_clean_final_backups(sh, false);
+	goto out;
+refused:
+	semanage_recovery_error(sh);
+out:
+	semanage_release_active_lock(sh);
 	return status;
 }
 
+/* Install the paths whose original state is recorded in the journal. */
+static int
+semanage_install_final_tmp(semanage_handle_t *sh,
+			   const struct semanage_final_recovery *recovery,
+			   bool *reload_attempted)
+{
+	for (int i = 1; i < SEMANAGE_FINAL_PATH_NUM; i++) {
+		const char *src = semanage_final_path(SEMANAGE_FINAL_TMP, i);
+		const char *dst =
+			semanage_final_path(SEMANAGE_FINAL_SELINUX, i);
+
+		if (recovery->files[i] == SEMANAGE_FINAL_UNCHANGED)
+			continue;
+		if (semanage_copy_file(sh, src, dst, sh->conf->file_mode,
+				       true) < 0) {
+			ERR(sh, "Could not copy %s to %s.", src, dst);
+			return -1;
+		}
+	}
+	if (semanage_sync_final_dirs(recovery) < 0)
+		return -1;
+	if (recovery->reload) {
+		*reload_attempted = true;
+		if (semanage_reload_policy(sh) != 0)
+			return -1;
+	}
+	return 0;
+}
+
 /* Prepare the sandbox to be installed by making a backup of the
  * current active directory.  Then copy the sandbox to the active
  * directory.  Return the new commit number on success, negative
@@ -2074,6 +2488,8 @@ cleanup:
 static int semanage_commit_sandbox(semanage_handle_t *sh)
 {
 	int commit_number, fd, retval;
+	struct semanage_final_recovery recovery = { 0 };
+	bool reload_attempted = false;
 	char write_buf[32];
 	const char *commit_filename =
 		semanage_path(SEMANAGE_TMP, SEMANAGE_COMMIT_NUM_FILE);
@@ -2130,6 +2546,12 @@ static int semanage_commit_sandbox(semanage_handle_t *sh)
 	if (semanage_get_active_lock(sh) < 0) {
 		return -1;
 	}
+	if (semanage_prepare_final_backups(sh, &recovery) < 0) {
+		ERR(sh, "Could not prepare final policy recovery.");
+		retval = -1;
+		goto cleanup;
+	}
+
 	/* make the backup of the current active directory */
 	if (stat(backup, &buf) == 0) {
 		if (S_ISDIR(buf.st_mode) &&
@@ -2144,8 +2566,9 @@ static int semanage_commit_sandbox(semanage_handle_t *sh)
 		goto cleanup;
 	}
 
-	if (semanage_rename(sh, active, backup) == -1) {
+	if (semanage_move_store(sh, active, backup, &recovery) == -1) {
 		ERR(sh, "Error while renaming %s to %s.", active, backup);
+		semanage_recovery_error(sh);
 		retval = -1;
 		goto cleanup;
 	}
@@ -2153,35 +2576,50 @@ static int semanage_commit_sandbox(semanage_handle_t *sh)
 	/* clean up some files from the sandbox before install */
 	/* remove homedir_template from sandbox */
 
-	if (semanage_rename(sh, sandbox, active) == -1) {
+	if (semanage_move_store(sh, sandbox, active, &recovery) == -1) {
 		ERR(sh, "Error while renaming %s to %s.", sandbox, active);
-		/* note that if an error occurs during the next
-		 * function then the store will be left in an
-		 * inconsistent state */
-		if (semanage_rename(sh, backup, active) < 0)
+		if (semanage_move_store(sh, backup, active, &recovery) < 0) {
 			ERR(sh, "Error while renaming %s back to %s.", backup,
 			    active);
+			semanage_recovery_error(sh);
+		}
 		retval = -1;
 		goto cleanup;
 	}
-	if (semanage_install_final_tmp(sh) != 0) {
-		/* note that if an error occurs during the next three
-		 * function then the store will be left in an
-		 * inconsistent state */
+	if (semanage_install_final_tmp(sh, &recovery, &reload_attempted) != 0) {
 		int errsv = errno;
-		if (semanage_rename(sh, active, sandbox) < 0)
+
+		if (semanage_move_store(sh, active, sandbox, &recovery) < 0)
 			ERR(sh, "Error while renaming %s back to %s.", active,
 			    sandbox);
-		else if (semanage_rename(sh, backup, active) < 0)
+		else if (semanage_move_store(sh, backup, active, &recovery) < 0)
 			ERR(sh, "Error while renaming %s back to %s.", backup,
 			    active);
-		else
-			semanage_install_final_tmp(sh);
+
+		if (semanage_restore_final(sh, &recovery) < 0 ||
+		    semanage_sync_final_dirs(&recovery) < 0 ||
+		    !semanage_is_original_active(&recovery)) {
+			semanage_recovery_error(sh);
+		} else if (reload_attempted &&
+			   recovery.files[SEMANAGE_KERNEL] !=
+				   SEMANAGE_FINAL_ABSENT &&
+			   semanage_reload_policy(sh) != 0) {
+			ERR(sh, "Could not reload the restored final policy.");
+			semanage_recovery_error(sh);
+		} else if (semanage_finish_recovery(sh, &recovery) < 0) {
+			semanage_recovery_error(sh);
+		}
 		errno = errsv;
 		retval = -1;
 		goto cleanup;
 	}
 
+	if (semanage_finish_recovery(sh, &recovery) < 0) {
+		semanage_recovery_error(sh);
+		retval = -1;
+		goto cleanup;
+	}
+
 	if (!sh->conf->save_previous) {
 		int errsv = errno;
 		if (semanage_remove_directory(backup) != 0) {
diff --git a/libsemanage/src/semanage_store.h b/libsemanage/src/semanage_store.h
index 33bf6a6ce..ef3dc717d 100644
--- a/libsemanage/src/semanage_store.h
+++ b/libsemanage/src/semanage_store.h
@@ -155,6 +155,8 @@ int semanage_write_policydb(semanage_handle_t *sh, sepol_policydb_t *policydb,
 
 int semanage_install_sandbox(semanage_handle_t *sh);
 
+int semanage_recover_final(semanage_handle_t *sh);
+
 int semanage_verify_modules(semanage_handle_t *sh, char **module_filenames,
 			    int num_modules);
 
diff --git a/libsemanage/tests/.gitignore b/libsemanage/tests/.gitignore
index 510d1240f..bb8550f07 100644
--- a/libsemanage/tests/.gitignore
+++ b/libsemanage/tests/.gitignore
@@ -8,6 +8,7 @@ test-ro-store-policydb
 test-read-lock-release
 /test-ro-store-clear
 /test-stale-linked
+/test-final-rollback
 test-genhomedircon-user-home
 test-genhomedircon-default-root
 /test-pending-user
diff --git a/libsemanage/tests/Makefile b/libsemanage/tests/Makefile
index 5c2d2e67f..ac037c49a 100644
--- a/libsemanage/tests/Makefile
+++ b/libsemanage/tests/Makefile
@@ -30,7 +30,7 @@ clean distclean:
 	rm -f test-stale-linked
 	rm -f test-genhomedircon-user-home
 	rm -f test-genhomedircon-default-root
-	rm -f test-pending-user
+	rm -f test-pending-user test-final-rollback
 
 test: all test-genhomedircon-parent test-ro-store-policydb test-read-lock-release test-install-stale-disabled test-ro-store-clear test-genhomedircon-user-home test-genhomedircon-default-root test-pending-user
 	./$(EXECUTABLE)
@@ -42,6 +42,7 @@ test: all test-genhomedircon-parent test-ro-store-policydb test-read-lock-releas
 	./test-install-stale-disabled
 	./test-ro-store-clear
 	./test-stale-linked
+	./test-final-rollback
 	./test-genhomedircon-user-home
 	./test-genhomedircon-default-root
 	./test-pending-user
@@ -72,7 +73,7 @@ test-install-stale-disabled: regression/test_install_stale_disabled.c ../src/lib
 test-ro-store-clear: regression/test_ro_store_clear.c ../src/libsemanage.a
 	$(CC) $(CFLAGS) $(LDFLAGS) -o $@ $^ $(LDLIBS)
 
-test: test-stale-linked
+test: test-stale-linked test-final-rollback
 test-stale-linked: regression/test_stale_linked.c ../src/libsemanage.a
 	$(CC) $(CFLAGS) $(LDFLAGS) -o $@ $^ $(LDLIBS)
 
@@ -88,3 +89,6 @@ PYTHON ?= python3
 .PHONY: test-python-module-buffer
 test-python-module-buffer:
 	$(PYTHON) regression/test_module_buffer.py
+
+test-final-rollback: regression/test_final_rollback.c ../src/libsemanage.a
+	$(CC) $(CPPFLAGS) $(CFLAGS) $(LDFLAGS) -o $@ $^ -Wl,--wrap=rename,--wrap=unlink $(LDLIBS)
diff --git a/libsemanage/tests/regression/test_final_rollback.c b/libsemanage/tests/regression/test_final_rollback.c
new file mode 100644
index 000000000..a98209baa
--- /dev/null
+++ b/libsemanage/tests/regression/test_final_rollback.c
@@ -0,0 +1,574 @@
+/* SPDX-License-Identifier: CC0-1.0 */
+/* Author: Simon Fairweather <simon@lime-technology.com> */
+#ifndef _GNU_SOURCE
+#define _GNU_SOURCE
+#endif
+#undef NDEBUG
+#include <assert.h>
+#include <errno.h>
+#include <ftw.h>
+#include <limits.h>
+#include <stdbool.h>
+#include <stdio.h>
+#include <stdlib.h>
+#include <string.h>
+#include <sys/stat.h>
+#include <unistd.h>
+#include <selinux/label.h>
+#include <selinux/selinux.h>
+#include <semanage/semanage.h>
+#include "semanage_store.h"
+
+static char root[] = "/tmp/semanage-final-rollback-XXXXXX";
+static char policy_root[PATH_MAX];
+static char extra_policy[] = "(type rollback_test_t)\n"
+			     "(filecon \"/run/semanage-rollback-test\" file "
+			     "(system_u object_r test_t ((s0) (s0))))\n";
+static char unrelated_policy[] = "(type retry_test_t)\n";
+static const char *blocked_restore;
+static const char *blocked_remove;
+static const char *blocked_active;
+
+extern int __real_rename(const char *src, const char *dst);
+extern int __real_unlink(const char *path);
+
+int __wrap_rename(const char *src, const char *dst)
+{
+	if ((blocked_restore && strcmp(dst, blocked_restore) == 0 &&
+	     strstr(src, ".restore")) ||
+	    (blocked_active && strcmp(src, blocked_active) == 0 &&
+	     strcmp(dst, semanage_path(SEMANAGE_TMP, SEMANAGE_TOPLEVEL)) ==
+		     0)) {
+		errno = EACCES;
+		return -1;
+	}
+	return __real_rename(src, dst);
+}
+
+int __wrap_unlink(const char *path)
+{
+	if (blocked_remove && strcmp(path, blocked_remove) == 0) {
+		errno = EACCES;
+		return -1;
+	}
+	return __real_unlink(path);
+}
+
+static int remove_entry(const char *path, const struct stat *sb, int flag,
+			struct FTW *ftw)
+{
+	(void)sb;
+	(void)flag;
+	(void)ftw;
+	return remove(path);
+}
+
+static void make_path(const char *relative, char *path)
+{
+	assert(snprintf(path, PATH_MAX, "%s%s", root, relative) < PATH_MAX);
+}
+
+static void write_file(const char *path, const char *contents)
+{
+	FILE *file = fopen(path, "w");
+
+	assert(file);
+	assert(fputs(contents, file) >= 0);
+	assert(fclose(file) == 0);
+}
+
+struct contents {
+	char *bytes;
+	size_t length;
+};
+
+static struct contents read_file(const char *path)
+{
+	struct contents contents;
+	FILE *file = fopen(path, "rb");
+	long length;
+
+	assert(file);
+	assert(fseek(file, 0, SEEK_END) == 0);
+	length = ftell(file);
+	assert(length >= 0);
+	assert(fseek(file, 0, SEEK_SET) == 0);
+	contents.length = length;
+	contents.bytes = malloc(contents.length + 1);
+	assert(contents.bytes);
+	assert(fread(contents.bytes, 1, contents.length, file) ==
+	       contents.length);
+	assert(fclose(file) == 0);
+	return contents;
+}
+
+static int matches_file(const char *path, const struct contents *expected)
+{
+	struct contents actual = read_file(path);
+	int equal = actual.length == expected->length &&
+		    memcmp(actual.bytes, expected->bytes, actual.length) == 0;
+
+	free(actual.bytes);
+	return equal;
+}
+
+static void assert_loads(const char *expected)
+{
+	char path[PATH_MAX];
+	struct contents actual;
+
+	make_path("/load-results", path);
+	actual = read_file(path);
+	assert(actual.length == strlen(expected));
+	assert(memcmp(actual.bytes, expected, actual.length) == 0);
+	free(actual.bytes);
+}
+
+static void reset_loads(void)
+{
+	char path[PATH_MAX];
+
+	make_path("/load-results", path);
+	write_file(path, "");
+}
+
+static int fake_loader(const char *directory)
+{
+	FILE *file;
+	struct contents expected;
+	char policy[PATH_MAX];
+	bool original;
+
+	assert(chdir(directory) == 0);
+	file = fopen("policy-path", "r");
+	assert(file);
+	assert(fgets(policy, sizeof(policy), file));
+	assert(fclose(file) == 0);
+	expected = read_file("original-policy");
+	original = matches_file(policy, &expected);
+	free(expected.bytes);
+	file = fopen("calls", "a");
+	assert(file);
+	assert(fputs("load\n", file) >= 0);
+	assert(fclose(file) == 0);
+	file = fopen("load-results", "a");
+	assert(file);
+	assert(fputs(original ? "original\n" : "changed\n", file) >= 0);
+	assert(fclose(file) == 0);
+	return original || access("allow", F_OK) == 0 ? 0 : 1;
+}
+
+struct partial_install {
+	const char *contexts;
+	const struct contents *old_contexts;
+	bool copy_failed;
+};
+
+static void check_partial_install(void *data, semanage_handle_t *sh,
+				  const char *fmt, ...)
+{
+	struct partial_install *result = data;
+
+	if (semanage_msg_get_level(sh) == SEMANAGE_MSG_ERR &&
+	    strcmp(semanage_msg_get_fname(sh), "semanage_install_final_tmp") ==
+		    0 &&
+	    strcmp(fmt, "Could not copy %s to %s.") == 0) {
+		assert(!matches_file(result->contexts, result->old_contexts));
+		result->copy_failed = true;
+	}
+}
+
+static void count_stale_backups(void *data, semanage_handle_t *sh,
+				const char *fmt, ...)
+{
+	size_t *count = data;
+
+	if (semanage_msg_get_level(sh) == SEMANAGE_MSG_WARN &&
+	    strcmp(fmt, "Removed redundant final policy backup %s.") == 0)
+		(*count)++;
+}
+
+static char *final_backup_path(const char *dst)
+{
+	const char *basename = strrchr(dst, '/');
+	char *path;
+
+	assert(basename);
+	assert(asprintf(&path, "%.*s/.semanage-rollback-%s",
+			(int)(basename - dst), dst, basename + 1) >= 0);
+	return path;
+}
+
+static semanage_handle_t *connect_store(int reload)
+{
+	semanage_handle_t *sh = semanage_handle_create();
+
+	assert(sh);
+	semanage_set_create_store(sh, 1);
+	semanage_set_reload(sh, reload);
+	semanage_set_check_contexts(sh, 0);
+	semanage_set_store_root(sh, "/store");
+	semanage_select_store(sh, "rollback-test", SEMANAGE_CON_DIRECT);
+	assert(semanage_connect(sh) >= 0);
+	return sh;
+}
+
+static semanage_handle_t *begin(int reload)
+{
+	semanage_handle_t *sh = connect_store(reload);
+
+	assert(semanage_begin_transaction(sh) >= 0);
+	return sh;
+}
+
+static void disconnect(semanage_handle_t *sh)
+{
+	assert(semanage_disconnect(sh) >= 0);
+	semanage_handle_destroy(sh);
+}
+
+static void add_extra_policy(semanage_handle_t *sh)
+{
+	assert(semanage_module_install(sh, extra_policy, strlen(extra_policy),
+				       "extra", "cil") >= 0);
+}
+
+static void add_local_context(semanage_handle_t *sh)
+{
+	semanage_fcontext_key_t *key;
+	semanage_fcontext_t *record;
+	semanage_context_t *context;
+	const char *name = "/run/rollback-local-only";
+
+	assert(semanage_fcontext_key_create(sh, name, SEMANAGE_FCONTEXT_REG,
+					    &key) == 0);
+	assert(semanage_fcontext_create(sh, &record) == 0);
+	assert(semanage_fcontext_set_expr(sh, record, name) == 0);
+	semanage_fcontext_set_type(record, SEMANAGE_FCONTEXT_REG);
+	assert(semanage_context_from_string(sh, "system_u:object_r:test_t:s0",
+					    &context) == 0);
+	assert(semanage_fcontext_set_con(sh, record, context) == 0);
+	assert(semanage_fcontext_modify_local(sh, key, record) == 0);
+	semanage_context_free(context);
+	semanage_fcontext_free(record);
+	semanage_fcontext_key_free(key);
+}
+
+static bool local_context_installed(const char *contexts)
+{
+	struct selinux_opt options[] = { { SELABEL_OPT_PATH, contexts } };
+	struct selabel_handle *labels =
+		selabel_open(SELABEL_CTX_FILE, options, 1);
+	char *label;
+	bool found;
+
+	assert(labels);
+	found = selabel_lookup_raw(labels, &label, "/run/rollback-local-only",
+				   S_IFREG) == 0;
+	if (found) {
+		assert(strcmp(label, "system_u:object_r:test_t:s0") == 0);
+		freecon(label);
+	} else {
+		assert(errno == ENOENT);
+	}
+	selabel_close(labels);
+	return found;
+}
+
+static void test_failed_file_restore(const char *policy, const char *active,
+				     const struct contents *original)
+{
+	semanage_handle_t *sh;
+	char *backup = final_backup_path(policy);
+
+	reset_loads();
+	sh = begin(1);
+	add_extra_policy(sh);
+	blocked_restore = policy;
+	assert(semanage_commit(sh) < 0);
+	disconnect(sh);
+	assert(matches_file(backup, original));
+	assert(matches_file(active, original));
+	assert(!matches_file(policy, original));
+	assert_loads("changed\n");
+
+	sh = connect_store(1);
+	assert(semanage_begin_transaction(sh) < 0);
+	disconnect(sh);
+	assert(matches_file(backup, original));
+	assert_loads("changed\n");
+	blocked_restore = NULL;
+
+	sh = begin(1);
+	assert(matches_file(policy, original));
+	assert_loads("changed\noriginal\n");
+	assert(semanage_module_install(sh, unrelated_policy,
+				       strlen(unrelated_policy), "unrelated",
+				       "cil") >= 0);
+	assert(semanage_commit(sh) < 0);
+	disconnect(sh);
+	assert(matches_file(policy, original));
+	assert(matches_file(active, original));
+	assert_loads("changed\noriginal\nchanged\noriginal\n");
+	free(backup);
+}
+
+static void test_missing_original_policy(const char *policy)
+{
+	semanage_handle_t *sh;
+	char original[PATH_MAX];
+
+	reset_loads();
+	make_path("/saved-policy-for-missing-test", original);
+	assert(rename(policy, original) == 0);
+	sh = begin(1);
+	add_extra_policy(sh);
+	assert(semanage_commit(sh) < 0);
+	disconnect(sh);
+	assert(access(policy, F_OK) < 0 && errno == ENOENT);
+	assert_loads("changed\n");
+	sh = begin(0);
+	disconnect(sh);
+	assert(rename(original, policy) == 0);
+}
+
+static void test_failed_absence_restore(const char *contexts)
+{
+	semanage_handle_t *sh;
+	char allow[PATH_MAX], module[] = "unrelated";
+	const char *local =
+		semanage_final_path(SEMANAGE_FINAL_SELINUX, SEMANAGE_FC_LOCAL);
+
+	reset_loads();
+	assert(access(local, F_OK) < 0 && errno == ENOENT);
+	assert(!local_context_installed(contexts));
+	sh = begin(1);
+	add_extra_policy(sh);
+	add_local_context(sh);
+	blocked_remove = local;
+	assert(semanage_commit(sh) < 0);
+	disconnect(sh);
+	assert(local_context_installed(contexts));
+	assert_loads("changed\n");
+	sh = connect_store(1);
+	assert(semanage_begin_transaction(sh) < 0);
+	disconnect(sh);
+	assert(local_context_installed(contexts));
+	assert_loads("changed\n");
+	blocked_remove = NULL;
+
+	sh = begin(1);
+	assert(access(local, F_OK) < 0 && errno == ENOENT);
+	assert(!local_context_installed(contexts));
+	assert_loads("changed\noriginal\n");
+	make_path("/allow", allow);
+	write_file(allow, "");
+	assert(semanage_module_install(sh, unrelated_policy,
+				       strlen(unrelated_policy), module,
+				       "cil") >= 0);
+	assert(semanage_commit(sh) >= 0);
+	disconnect(sh);
+	assert(access(local, F_OK) < 0 && errno == ENOENT);
+	assert(!local_context_installed(contexts));
+	assert_loads("changed\noriginal\nchanged\n");
+	sh = begin(1);
+	assert(semanage_module_remove(sh, module) >= 0);
+	assert(semanage_commit(sh) >= 0);
+	disconnect(sh);
+	assert(unlink(allow) == 0);
+}
+
+static void test_failed_active_restore(const char *policy, const char *active,
+				       const struct contents *original)
+{
+	semanage_handle_t *sh;
+	const char *active_dir =
+		semanage_path(SEMANAGE_ACTIVE, SEMANAGE_TOPLEVEL);
+	const char *previous =
+		semanage_path(SEMANAGE_PREVIOUS, SEMANAGE_TOPLEVEL);
+	const char *previous_policy =
+		semanage_path(SEMANAGE_PREVIOUS, SEMANAGE_STORE_KERNEL);
+	char rejected[PATH_MAX];
+
+	reset_loads();
+	sh = begin(1);
+	add_extra_policy(sh);
+	blocked_active = active_dir;
+	assert(semanage_commit(sh) < 0);
+	disconnect(sh);
+	blocked_active = NULL;
+	assert(matches_file(policy, original));
+	assert(matches_file(previous_policy, original));
+	assert(!matches_file(active, original));
+
+	sh = connect_store(1);
+	assert(semanage_begin_transaction(sh) < 0);
+	disconnect(sh);
+	assert(matches_file(previous_policy, original));
+	assert_loads("changed\n");
+
+	/* Simulate the administrator restoring the preserved directory. */
+	make_path("/rejected-active", rejected);
+	assert(rename(active_dir, rejected) == 0);
+	assert(rename(previous, active_dir) == 0);
+	sh = begin(1);
+	assert(matches_file(active, original));
+	assert(matches_file(policy, original));
+	assert_loads("changed\noriginal\n");
+	disconnect(sh);
+}
+
+static void setup(void)
+{
+	char path[PATH_MAX], loader[PATH_MAX];
+	FILE *conf;
+	ssize_t length;
+
+	assert(mkdtemp(root));
+	make_path("/etc", path);
+	assert(mkdir(path, 0700) == 0);
+	make_path("/etc/selinux", path);
+	assert(mkdir(path, 0700) == 0);
+	make_path("/etc/selinux/rollback-test", policy_root);
+	length = readlink("/proc/self/exe", loader, sizeof(loader) - 1);
+	assert(length > 0 && length < (ssize_t)sizeof(loader) - 1);
+	loader[length] = '\0';
+
+	make_path("/etc/selinux/semanage.conf", path);
+	conf = fopen(path, "w");
+	assert(conf);
+	assert(fprintf(conf,
+		       "module-store = direct\ndisable-genhomedircon = true\n"
+		       "[load_policy]\npath = %s\nargs = --loader %s\n[end]\n"
+		       "[sefcontext_compile]\npath = /bin/true\nargs = $@\n[end]\n",
+		       loader, root) > 0);
+	assert(fclose(conf) == 0);
+	assert(semanage_set_root(root) == 0);
+	(void)selinux_policy_root();
+	assert(selinux_set_policy_root(policy_root) == 0);
+}
+
+int main(int argc, char **argv)
+{
+	semanage_handle_t *sh;
+	struct contents old_policy, old_contexts, old_active, calls;
+	char *policy, *contexts, *active, *blocked_tmp;
+	const char *final_files[3];
+	char *stale[3];
+	size_t stale_warnings = 0;
+	char path[PATH_MAX];
+	FILE *original;
+
+	if (argc == 3 && strcmp(argv[1], "--loader") == 0)
+		return fake_loader(argv[2]);
+	assert(argc == 1);
+	setup();
+	sh = begin(0);
+	assert(semanage_module_install_file(sh, "test_handle.cil") >= 0);
+	assert(semanage_commit(sh) >= 0);
+	policy = strdup(
+		semanage_final_path(SEMANAGE_FINAL_SELINUX, SEMANAGE_KERNEL));
+	contexts = strdup(
+		semanage_final_path(SEMANAGE_FINAL_SELINUX, SEMANAGE_FC));
+	active = strdup(semanage_path(SEMANAGE_ACTIVE, SEMANAGE_STORE_KERNEL));
+	assert(policy && contexts && active);
+	disconnect(sh);
+	old_policy = read_file(policy);
+	old_contexts = read_file(contexts);
+	old_active = read_file(active);
+	make_path("/policy-path", path);
+	write_file(path, policy);
+	make_path("/original-policy", path);
+	original = fopen(path, "wb");
+	assert(original);
+	assert(fwrite(old_policy.bytes, 1, old_policy.length, original) ==
+	       old_policy.length);
+	assert(fclose(original) == 0);
+
+	sh = begin(1);
+	assert(semanage_module_install(sh, extra_policy, strlen(extra_policy),
+				       "extra", "cil") >= 0);
+	assert(semanage_commit(sh) < 0);
+	disconnect(sh);
+	make_path("/calls", path);
+	calls = read_file(path);
+	assert(calls.length == strlen("load\nload\n"));
+	free(calls.bytes);
+	assert(matches_file(active, &old_active));
+	assert(matches_file(policy, &old_policy));
+	assert(matches_file(contexts, &old_contexts));
+
+	/* file_contexts is installed before policy. Block only the latter. */
+	assert(asprintf(&blocked_tmp, "%s.tmp", policy) >= 0);
+	assert(mkdir(blocked_tmp, 0700) == 0);
+	struct partial_install partial = { contexts, &old_contexts, false };
+	sh = begin(1);
+	semanage_msg_set_callback(sh, check_partial_install, &partial);
+	assert(semanage_module_install(sh, extra_policy, strlen(extra_policy),
+				       "extra", "cil") >= 0);
+	assert(semanage_commit(sh) < 0);
+	assert(partial.copy_failed);
+	disconnect(sh);
+	assert(rmdir(blocked_tmp) == 0);
+	free(blocked_tmp);
+	calls = read_file(path);
+	assert(calls.length == strlen("load\nload\n"));
+	free(calls.bytes);
+	assert(matches_file(active, &old_active));
+	assert(matches_file(policy, &old_policy));
+	assert(matches_file(contexts, &old_contexts));
+
+	/* A failed transaction must also restore the absence of a file. */
+	make_path("/original-contexts", path);
+	assert(rename(contexts, path) == 0);
+	sh = begin(1);
+	assert(semanage_module_install(sh, extra_policy, strlen(extra_policy),
+				       "extra", "cil") >= 0);
+	assert(semanage_commit(sh) < 0);
+	disconnect(sh);
+	assert(access(contexts, F_OK) < 0 && errno == ENOENT);
+	assert(matches_file(policy, &old_policy));
+	assert(rename(path, contexts) == 0);
+
+	test_failed_file_restore(policy, active, &old_policy);
+	test_missing_original_policy(policy);
+	test_failed_absence_restore(contexts);
+	test_failed_active_restore(policy, active, &old_policy);
+	reset_loads();
+
+	/* Links to the installed inode are redundant before a new commit. */
+	final_files[0] = policy;
+	final_files[1] = contexts;
+	final_files[2] =
+		semanage_final_path(SEMANAGE_FINAL_SELINUX, SEMANAGE_SEUSERS);
+	for (size_t i = 0; i < sizeof(stale) / sizeof(stale[0]); i++) {
+		stale[i] = final_backup_path(final_files[i]);
+		assert(link(final_files[i], stale[i]) == 0);
+	}
+	make_path("/allow", path);
+	write_file(path, "");
+	sh = connect_store(1);
+	semanage_msg_set_callback(sh, count_stale_backups, &stale_warnings);
+	assert(semanage_begin_transaction(sh) >= 0);
+	assert(semanage_module_install(sh, extra_policy, strlen(extra_policy),
+				       "extra", "cil") >= 0);
+	assert(semanage_commit(sh) >= 0);
+	disconnect(sh);
+	assert(stale_warnings == sizeof(stale) / sizeof(stale[0]));
+	for (size_t i = 0; i < sizeof(stale) / sizeof(stale[0]); i++) {
+		assert(access(stale[i], F_OK) < 0 && errno == ENOENT);
+		free(stale[i]);
+	}
+	assert_loads("changed\n");
+	assert(!matches_file(policy, &old_policy));
+	assert(!matches_file(contexts, &old_contexts));
+	free(old_policy.bytes);
+	free(old_contexts.bytes);
+	free(old_active.bytes);
+	free(policy);
+	free(contexts);
+	free(active);
+	assert(nftw(root, remove_entry, 16, FTW_DEPTH | FTW_PHYS) == 0);
+	puts("Final policy rollback and stale backup recovery passed.");
+	return 0;
+}
-- 
2.54.0 (Apple Git-157)

