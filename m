Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=54.240.27.67
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797843082;
	b=CnPmfYrg5tMaWhlJ13uGCjYjV93kJs0Gu5KPtA+EaX69K8U5k0X1NMi7NRSTG1Wy1+BB
	 noNefIZ7sidDjOvnmn72nxP4cdpAjusWgkpxkXUxb7aBMWaFYAgU68bzciTqrzS0wI+Rq
	 Johl/tbGMeCFUWbq16V/gr2ma04LW/1lcdLHS3raRJDfI5oXlckvHwDhsnYk3mhH7YkL5
	 df3tCl5n+ufUFhj7SxMEJv6VYLg9vMShm9SOMpbaoTpwlqDtP+dsSpNvM8GGfi2/Xesf3
	 6yDsSgj8UyfyXq5Pr8TQXXAW1OD/uha7k4zE2rgrrLG0fd6QCRrgESUxfnLiVyBhNXQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797843082;
	h=DMARC-Filter:DKIM-Signature:DKIM-Signature:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding:
	 Feedback-ID:X-SES-Outgoing;
	bh=0zcgsI+BRaEeqgQNuaBm/2T1rvwo8YmrK8dADraSxb0=;
	b=4i7aU5Vdw7s1yMIUPlL14MQFjj96hIJcUedzK2vNnNuGW2Z/Mrvbjf7Pu3BDIth27Rfc
	 aDLByQraKB1W1F/DsZOnmU+SzGfntBaDhCd0hLTpxgcxSuN/AKdncZhXKDXmtdAYrR1K/
	 VoDHI43jsrLpYFATIqgXepRVdjq8taAN1E5pEf6nyZ7PxlJUYMBR9mD9F5t744pCtwS6A
	 9GoF4N0dmh7SeNQa9A/A5n1PBE5UtndpFd/tK5xTAXRSjA7r0o1Jansgp4Em4Q6F1Fz2x
	 KYEWhFo3i2Rbkzmz0Kofpc3uF84Nav09h+ZESzD1RndTaKWIqwerSxyOMTNpPa4Di1Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=lime-technology.com;
	spf=pass smtp.mailfrom=us-west-2.amazonses.com;
	dkim=pass header.d=lime-technology.com header.i=@lime-technology.com header.a=rsa-sha256 header.s=qowqvhjm6afz3clx5gdyljzijri7jh7i header.b=guP1w1pt;
	dkim=pass header.d=amazonses.com header.i=@amazonses.com header.a=rsa-sha256 header.s=hsbnp7p3ensaochzwyq5wwmceodymuwv header.b=THDv2vjl;
	arc=none smtp.remote-ip=54.240.27.67
Received: from a27-67.smtp-out.us-west-2.amazonses.com (a27-67.smtp-out.us-west-2.amazonses.com [54.240.27.67])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E7E42606A338
	for <selinux@vger.kernel.org>; Mon, 21 Dec 2026 08:51:21 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E7E42606A338
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=lime-technology.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=us-west-2.amazonses.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=lime-technology.com header.i=@lime-technology.com header.a=rsa-sha256 header.s=qowqvhjm6afz3clx5gdyljzijri7jh7i header.b=guP1w1pt;
	dkim=pass (1024-bit key, unprotected) header.d=amazonses.com header.i=@amazonses.com header.a=rsa-sha256 header.s=hsbnp7p3ensaochzwyq5wwmceodymuwv header.b=THDv2vjl
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/simple;
	s=qowqvhjm6afz3clx5gdyljzijri7jh7i; d=lime-technology.com;
	t=1797843081;
	h=From:To:Cc:Subject:Date:Message-ID:MIME-Version:Content-Transfer-Encoding;
	bh=AlhQPlrVUbwq1aJIjCAxzssjJz/NXozAY1746M9M7w4=;
	b=guP1w1pt+21zEcdJDgyl0e3fsEXB0844su3E8TSTyEeMn6j5AQpUjzwtjviLcvKr
	mrn1VsTHYarlT+N06CZYhVWofd3RHzepL+IzpYG0yb+RC/CuFMuZqscAUqAF57NvzMW
	ORoZEXIwRlzBtAbWTgLYJj3EX9ijs+GQHtJdlPuG6Mi7Xt+tOLaUiJMLDMJ6cnL1VGS
	CbXutY2VJmjFKGzkTEjIxB2hkhd3DX9bKz7E+IxSyVSDxT0NfW8dpTGlQDxXlW9oTSj
	ZOsPQTcNAa4h0IAuQn1HkmexOFT/oLOxOUOzmsJ76bcNutTl4OUXQItYzdNaun+P+SV
	dxHWHquOIg==
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/simple;
	s=hsbnp7p3ensaochzwyq5wwmceodymuwv; d=amazonses.com; t=1797843081;
	h=From:To:Cc:Subject:Date:Message-ID:MIME-Version:Content-Transfer-Encoding:Feedback-ID;
	bh=AlhQPlrVUbwq1aJIjCAxzssjJz/NXozAY1746M9M7w4=;
	b=THDv2vjljTLFaNE6OsaIjQ5lCR+FuMir5DvK8XGhu5JNuWXbgUCrwWaWjWd3HXiW
	1tz5WRNMWFT4HRQI+uD22+jpG3a3CFgSPLeSsx8XFpOoWNcoPzriHKbQkE+lu4SB7Rg
	Hgn840xxtiQ7mCKjK+Ifg7OgbAPSMpJxLpSOm5cM=
From: simon@lime-technology.com
To: selinux@vger.kernel.org
Cc: simon@lime-technology.com
Subject: [RFC PATCH userspace] libsemanage: restore final policy files after a failed reload
Date: Mon, 21 Dec 2026 08:51:21 +0000
Message-ID: <010101a297cc5886-c0311165-7058-4211-b00b-7e2bc32a84f8-000000@us-west-2.amazonses.com>
X-Mailer: git-send-email 2.54.0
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
Feedback-ID: ::1.us-west-2.xARkzjMu0fo7E6GQ7417QKVSxxtxp2LwwGoVph/f1Sk=:AmazonSES
X-SES-Outgoing: 2026.12.21-54.240.27.67

From: Simon Fairweather <simon@lime-technology.com>

When the policy loader returns an error, semanage_commit_sandbox()
restores the previous active store and installs the final files from
the failed transaction again. The restored store can then disagree
with the policy that will be loaded at the next boot.

Keep adjacent hidden hard links to the original final inodes. Restore
replaced paths, including their prior absence, before attempting to
reload the old policy. Keep any original that could not be restored
so a later commit reports the incomplete rollback.

Add a regression with a private store and a stand-in loader. Check the
restored active and final policy, the restoration of a previously
absent file, and a later successful commit.

Signed-off-by: Simon Fairweather <simon@lime-technology.com>
---
 libsemanage/src/semanage_store.c              | 138 +++++++++++-
 libsemanage/tests/.gitignore                  |   1 +
 libsemanage/tests/Makefile                    |   8 +-
 .../tests/regression/test_final_rollback.c    | 198 ++++++++++++++++++
 4 files changed, 333 insertions(+), 12 deletions(-)
 create mode 100644 libsemanage/tests/regression/test_final_rollback.c

diff --git a/libsemanage/src/semanage_store.c b/libsemanage/src/semanage_store.c
index 8131918c..91691d47 100644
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
@@ -1010,10 +1011,11 @@ int semanage_copy_file(semanage_handle_t *sh, const char *src, const char *dst,
 		retval = -1;
 	}
 
-	if (!retval && rename(tmp, dst) == -1)
-		return -1;
-
-	semanage_setfiles(sh, dst);
+	if (!retval) {
+		if (rename(tmp, dst) == -1)
+			return -1;
+		semanage_setfiles(sh, dst);
+	}
 out:
 	errno = errsv;
 	return retval;
@@ -1978,10 +1980,91 @@ cleanup:
 	return status;
 }
 
+struct semanage_final_backup {
+	char *path;
+	bool has_original;
+	bool installed;
+	bool preserve_backup;
+};
+
+/* A prior rollback may have failed. Leave its backups in place and
+ * refuse to publish new files over a store that may need recovery. */
+static int semanage_prepare_final_backups(semanage_handle_t *sh,
+					  struct semanage_final_backup *backups)
+{
+	for (int i = 1; i < SEMANAGE_FINAL_PATH_NUM; i++) {
+		const char *dst =
+			semanage_final_path(SEMANAGE_FINAL_SELINUX, i);
+		const char *basename = strrchr(dst, '/');
+		char *path;
+		struct stat st;
+
+		assert(basename);
+		if (asprintf(&path, "%.*s/.semanage-rollback-%s",
+			     (int)(basename - dst), dst, basename + 1) < 0) {
+			ERR(sh, "Could not allocate backup path for %s.", dst);
+			return -1;
+		}
+		backups[i].path = path;
+		if (lstat(path, &st) == 0) {
+			errno = EEXIST;
+			ERR(sh, "Final policy backup %s already exists.", path);
+			return -1;
+		}
+		if (errno != ENOENT) {
+			ERR(sh, "Could not inspect final policy backup %s: %m.",
+			    path);
+			return -1;
+		}
+	}
+	return 0;
+}
+
+static int semanage_restore_final(semanage_handle_t *sh,
+				  struct semanage_final_backup *backups)
+{
+	int status = 0;
+
+	for (int i = 1; i < SEMANAGE_FINAL_PATH_NUM; i++) {
+		struct semanage_final_backup *backup = &backups[i];
+		const char *dst =
+			semanage_final_path(SEMANAGE_FINAL_SELINUX, i);
+		int ret;
+
+		if (!backup->installed)
+			continue;
+
+		if (backup->has_original)
+			ret = rename(backup->path, dst);
+		else {
+			ret = unlink(dst);
+			if (ret < 0 && errno == ENOENT)
+				ret = 0;
+		}
+
+		if (ret < 0) {
+			if (backup->has_original) {
+				ERR(sh, "Could not restore %s from %s: %m.",
+				    dst, backup->path);
+				/* Keep the original inode available for recovery. */
+				backup->preserve_backup = true;
+			} else {
+				ERR(sh,
+				    "Could not remove new final policy file %s: %m.",
+				    dst);
+			}
+			status = -1;
+		}
+	}
+	return status;
+}
+
 /* Load the contexts of the final tmp into the final selinux directory.
  * Return 0 on success, -3 on error.
  */
-static int semanage_install_final_tmp(semanage_handle_t *sh)
+static int semanage_install_final_tmp(semanage_handle_t *sh,
+				      struct semanage_final_backup *backups,
+				      bool *reload_attempted)
 {
 	int status = -3;
 	int ret = 0;
@@ -2018,12 +2101,24 @@ static int semanage_install_final_tmp(semanage_handle_t *sh)
 			goto cleanup;
 		}
 
+		/* Keep the original inode, including a symlink itself. The new
+		 * file replaces dst by rename, so no policy payload is copied
+		 * to make the backup. */
+		if (linkat(AT_FDCWD, dst, AT_FDCWD, backups[i].path, 0) == 0) {
+			backups[i].has_original = true;
+		} else if (errno != ENOENT) {
+			ERR(sh, "Could not back up final policy file %s: %m.",
+			    dst);
+			goto cleanup;
+		}
+
 		ret = semanage_copy_file(sh, src, dst, sh->conf->file_mode,
 					 true);
 		if (ret < 0) {
 			ERR(sh, "Could not copy %s to %s.", src, dst);
 			goto cleanup;
 		}
+		backups[i].installed = true;
 	}
 
 	if (!sh->do_reload)
@@ -2056,6 +2151,7 @@ static int semanage_install_final_tmp(semanage_handle_t *sh)
 		goto skip_reload;
 	}
 
+	*reload_attempted = true;
 	if (semanage_reload_policy(sh)) {
 		goto cleanup;
 	}
@@ -2073,6 +2169,8 @@ cleanup:
 static int semanage_commit_sandbox(semanage_handle_t *sh)
 {
 	int commit_number, fd, retval;
+	struct semanage_final_backup backups[SEMANAGE_FINAL_PATH_NUM] = { 0 };
+	bool reload_attempted = false;
 	char write_buf[32];
 	const char *commit_filename =
 		semanage_path(SEMANAGE_TMP, SEMANAGE_COMMIT_NUM_FILE);
@@ -2129,6 +2227,11 @@ static int semanage_commit_sandbox(semanage_handle_t *sh)
 	if (semanage_get_active_lock(sh) < 0) {
 		return -1;
 	}
+	if (semanage_prepare_final_backups(sh, backups) < 0) {
+		retval = -1;
+		goto cleanup;
+	}
+
 	/* make the backup of the current active directory */
 	if (stat(backup, &buf) == 0) {
 		if (S_ISDIR(buf.st_mode) &&
@@ -2163,11 +2266,10 @@ static int semanage_commit_sandbox(semanage_handle_t *sh)
 		retval = -1;
 		goto cleanup;
 	}
-	if (semanage_install_final_tmp(sh) != 0) {
-		/* note that if an error occurs during the next three
-		 * function then the store will be left in an
-		 * inconsistent state */
+	if (semanage_install_final_tmp(sh, backups, &reload_attempted) != 0) {
 		int errsv = errno;
+		bool active_restored = false;
+
 		if (semanage_rename(sh, active, sandbox) < 0)
 			ERR(sh, "Error while renaming %s back to %s.", active,
 			    sandbox);
@@ -2175,7 +2277,12 @@ static int semanage_commit_sandbox(semanage_handle_t *sh)
 			ERR(sh, "Error while renaming %s back to %s.", backup,
 			    active);
 		else
-			semanage_install_final_tmp(sh);
+			active_restored = true;
+
+		if (semanage_restore_final(sh, backups) == 0 &&
+		    active_restored && reload_attempted &&
+		    semanage_reload_policy(sh) != 0)
+			ERR(sh, "Could not reload the restored final policy.");
 		errno = errsv;
 		retval = -1;
 		goto cleanup;
@@ -2193,6 +2300,17 @@ static int semanage_commit_sandbox(semanage_handle_t *sh)
 	}
 
 cleanup:
+	for (int i = 1; i < SEMANAGE_FINAL_PATH_NUM; i++) {
+		int errsv = errno;
+		struct semanage_final_backup *file = &backups[i];
+
+		if (file->has_original && !file->preserve_backup &&
+		    unlink(file->path) < 0 && errno != ENOENT)
+			WARN(sh, "Could not remove final policy backup %s: %m.",
+			     file->path);
+		free(file->path);
+		errno = errsv;
+	}
 	semanage_release_active_lock(sh);
 
 	if (sh->conf->relabel_store) {
diff --git a/libsemanage/tests/.gitignore b/libsemanage/tests/.gitignore
index 510d1240..bb8550f0 100644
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
index 5c2d2e67..e95e0624 100644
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
+	$(CC) $(CPPFLAGS) $(CFLAGS) $(LDFLAGS) -o $@ $^ $(LDLIBS)
diff --git a/libsemanage/tests/regression/test_final_rollback.c b/libsemanage/tests/regression/test_final_rollback.c
new file mode 100644
index 00000000..bd85735d
--- /dev/null
+++ b/libsemanage/tests/regression/test_final_rollback.c
@@ -0,0 +1,198 @@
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
+#include <stdio.h>
+#include <stdlib.h>
+#include <string.h>
+#include <sys/stat.h>
+#include <unistd.h>
+#include <selinux/selinux.h>
+#include <semanage/semanage.h>
+#include "semanage_store.h"
+
+static char root[] = "/tmp/semanage-final-rollback-XXXXXX";
+static char policy_root[PATH_MAX];
+static char extra_policy[] = "(type rollback_test_t)\n"
+			     "(filecon \"/run/semanage-rollback-test\" file "
+			     "(system_u object_r test_t ((s0) (s0))))\n";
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
+static semanage_handle_t *begin(int reload)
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
+static void setup(void)
+{
+	char path[PATH_MAX], loader[PATH_MAX];
+	FILE *conf;
+
+	assert(mkdtemp(root));
+	make_path("/etc", path);
+	assert(mkdir(path, 0700) == 0);
+	make_path("/etc/selinux", path);
+	assert(mkdir(path, 0700) == 0);
+	make_path("/etc/selinux/rollback-test", policy_root);
+	make_path("/loader", loader);
+	write_file(loader, "#!/bin/sh\ncd \"${0%/*}\" || exit 1\n"
+			   "echo load >> calls || exit 1\ntest -f allow\n");
+	assert(chmod(loader, 0700) == 0);
+
+	make_path("/etc/selinux/semanage.conf", path);
+	conf = fopen(path, "w");
+	assert(conf);
+	assert(fprintf(conf,
+		       "module-store = direct\ndisable-genhomedircon = true\n"
+		       "[load_policy]\npath = %s\nargs = $@\n[end]\n"
+		       "[sefcontext_compile]\npath = /bin/true\nargs = $@\n[end]\n",
+		       loader) > 0);
+	assert(fclose(conf) == 0);
+	assert(semanage_set_root(root) == 0);
+	(void)selinux_policy_root();
+	assert(selinux_set_policy_root(policy_root) == 0);
+}
+
+int main(void)
+{
+	semanage_handle_t *sh;
+	struct contents old_policy, old_contexts, old_active, calls;
+	char *policy, *contexts, *active;
+	char path[PATH_MAX];
+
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
+	/* A failed transaction must also restore the absence of a file. */
+	assert(unlink(contexts) == 0);
+	sh = begin(1);
+	assert(semanage_module_install(sh, extra_policy, strlen(extra_policy),
+				       "extra", "cil") >= 0);
+	assert(semanage_commit(sh) < 0);
+	disconnect(sh);
+	assert(access(contexts, F_OK) < 0 && errno == ENOENT);
+	assert(matches_file(policy, &old_policy));
+
+	make_path("/allow", path);
+	write_file(path, "");
+	sh = begin(1);
+	assert(semanage_module_install(sh, extra_policy, strlen(extra_policy),
+				       "extra", "cil") >= 0);
+	assert(semanage_commit(sh) >= 0);
+	disconnect(sh);
+	assert(!matches_file(policy, &old_policy));
+	assert(!matches_file(contexts, &old_contexts));
+	free(old_policy.bytes);
+	free(old_contexts.bytes);
+	free(old_active.bytes);
+	free(policy);
+	free(contexts);
+	free(active);
+	assert(nftw(root, remove_entry, 16, FTW_DEPTH | FTW_PHYS) == 0);
+	puts("Final policy rollback after a loader error passed.");
+	return 0;
+}
-- 
2.54.0 (Apple Git-157)

