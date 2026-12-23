Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=54.240.27.209
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798037565;
	b=JzI1Iud0wWgy/PuxlxU32XIXX4mtF+ZNYIo6SxnfJbFl4zUkBzKG6R3Lk037ndwktGdo
	 QebS2MZSLbzoCyUZmu63INRFMVlj7lp4kHGiGt5aSriUXFv5DQ7Y9OJOGf2cM0lDX6pob
	 jm2kKwgsa+xNI/BgEP8gOYLHTgOL1FpAFRouO/J/KdAEsetu/dMRcrLRHYYELazm+rlqx
	 TXD5GXtFMkk/KEjGsUusOid6ONBxtbf+B8w6Z8bk+bXoxTUlwK0Mt3GDdVt07hAZTM5xo
	 tI/jXIbgp33podZ+49+DDbLZxb7BgcYXTd18gtg4rf8mR1fbIONxJqq7hp77deea/dw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798037565;
	h=DMARC-Filter:DKIM-Signature:DKIM-Signature:From:To:Cc:Subject:Date:
	 Message-ID:In-Reply-To:References:Content-Type:
	 Content-Transfer-Encoding:MIME-Version:Feedback-ID:X-SES-Outgoing;
	bh=1gAto56HDnJ6Ku6uRmZvp1p9RANyOics0yojCWxYeUs=;
	b=KyfDS2lvXqtCINBrfsnA/2INcbBabTaRlvfvDWy5SQisx7WzNwBWII2VX4mkhJkncTqz
	 6h1nxwUvIscRFvLvlErFRw3rDT5CaRbVh0f9QxwEn5iy2UESdhhZts003OGumMa06NZfQ
	 HdPsivj/FWTPo7eG2j42OyhTJjIBPQPbRJPXOmStuTMpkXK3h4H77Tm2fzvYTz4M+oLZw
	 eSn+MrFkXPzyF51OcGUJEBtLW3NRVwbuhe2DH496EEWoZ2nZye3zFGw8E3LZFXJ1d6F9g
	 nkYa/Gn7if/NvASqFNnGZL7DVEgGeA1tU2y3aF5Sjyl2ES339vCGX7rqg6XpK+M0FaQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=lime-technology.com;
	spf=pass smtp.mailfrom=us-west-2.amazonses.com;
	dkim=pass header.d=lime-technology.com header.i=@lime-technology.com header.a=rsa-sha256 header.s=qowqvhjm6afz3clx5gdyljzijri7jh7i header.b=uw4crq9Z;
	dkim=pass header.d=amazonses.com header.i=@amazonses.com header.a=rsa-sha256 header.s=hsbnp7p3ensaochzwyq5wwmceodymuwv header.b=j0Dr9ETv;
	arc=none smtp.remote-ip=54.240.27.209
Received: from a27-209.smtp-out.us-west-2.amazonses.com (a27-209.smtp-out.us-west-2.amazonses.com [54.240.27.209])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C2F30606A31A
	for <selinux@vger.kernel.org>; Wed, 23 Dec 2026 14:52:44 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C2F30606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=lime-technology.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=us-west-2.amazonses.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=lime-technology.com header.i=@lime-technology.com header.a=rsa-sha256 header.s=qowqvhjm6afz3clx5gdyljzijri7jh7i header.b=uw4crq9Z;
	dkim=pass (1024-bit key, unprotected) header.d=amazonses.com header.i=@amazonses.com header.a=rsa-sha256 header.s=hsbnp7p3ensaochzwyq5wwmceodymuwv header.b=j0Dr9ETv
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/simple;
	s=qowqvhjm6afz3clx5gdyljzijri7jh7i; d=lime-technology.com;
	t=1798037564;
	h=From:To:Cc:Subject:Date:Message-ID:In-Reply-To:References:Content-Type:Content-Transfer-Encoding:MIME-Version;
	bh=YNFFJ4r7cwvqphO6ETAN/nDEEOZoYLX4NTTFb6EHqSk=;
	b=uw4crq9ZtcJhchonGefmL4SZ4mhv/vezwxmxavWMSNA8j1mZDCAb2BIe4zuvPRs0
	oa9S9s2fcTw2gHkCKXaw/sa/OCyCYBKTh6hNgchmiyJPbA5cehr+Fld4lcTWOUwedHr
	mhYqJ7YEL40LooQycxJr3c9GKG+CcfzGso6G8cd56LaMgd9iaTXOXvs2H0wChnAXS57
	bfQZQKGND66z2XeWOTuIufpbyz8IIAeabHO23bj9181yudlWmDKpABUXdvE4pV9Gfob
	A89g1GXpmtscNyEydhw4DHafyfTkcNsUrMZpQM05wIiaxK8PoO1CEc4SbVcfIlX9CcD
	PETlWWfT5w==
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/simple;
	s=hsbnp7p3ensaochzwyq5wwmceodymuwv; d=amazonses.com; t=1798037564;
	h=From:To:Cc:Subject:Date:Message-ID:In-Reply-To:References:Content-Type:Content-Transfer-Encoding:MIME-Version:Feedback-ID;
	bh=YNFFJ4r7cwvqphO6ETAN/nDEEOZoYLX4NTTFb6EHqSk=;
	b=j0Dr9ETvs1JaTp/boI7CKDuEQF2SfQxiVHoq+mAsGhQNYoIRa+THd/BQVNUGNxGY
	xyQlmvkyz++OdKAaEvAp3EOfYBZsD+Rx0Or1Hn9u/qg4O7POQL0MiJRWIvYgiISVGmo
	R15Tz7f3kvOlpDqOZ6vUSNINTdqT6gCv4KSI+i9s=
From: Simon Fairweather <simon@lime-technology.com>
To: selinux@vger.kernel.org
Cc: stephen.smalley.work@gmail.com
Subject: [RFC PATCH userspace v2 2/2] libsemanage: restore final policy files
 when installation fails
Date: Wed, 23 Dec 2026 14:52:44 +0000
Message-ID: <010101a2a363ec6d-462fc9a2-e47a-4f00-9818-29dd291863b0-000000@us-west-2.amazonses.com>
In-Reply-To: <010101a2a363e495-c1807d65-d5cb-4364-bf4d-e4614b2b4c93-000000@us-west-2.amazonses.com>
References: <010101a2a363e495-c1807d65-d5cb-4364-bf4d-e4614b2b4c93-000000@us-west-2.amazonses.com>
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
X-SES-Outgoing: 2026.12.23-54.240.27.209

The active store can roll back while the final policy files retain
the failed transaction. Link the existing files before replacing them
and restore each replaced path when final installation or reload fails.
Reload the restored policy if the previous load was attempted and the
active store and final files were both restored.

Once the next commit has the active lock, remove stale backup links
and warn. The commit installs the final files from the store again.
This lets later commits proceed after an interruption without copying
policy payloads to a separate backup store.

Cover a loader error, restoration of an absent path, a failure after
file_contexts was replaced, and a retry with leftover backup links.

Signed-off-by: Simon Fairweather <simon@lime-technology.com>
---
 libsemanage/src/semanage_store.c              | 125 +++++++-
 libsemanage/tests/.gitignore                  |   1 +
 libsemanage/tests/Makefile                    |  10 +-
 .../tests/regression/test_final_rollback.c    | 283 ++++++++++++++++++
 4 files changed, 410 insertions(+), 9 deletions(-)
 create mode 100644 libsemanage/tests/regression/test_final_rollback.c

diff --git a/libsemanage/src/semanage_store.c b/libsemanage/src/semanage_store.c
index ee018e506..e518342a1 100644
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
@@ -1979,10 +1980,87 @@ cleanup:
 	return status;
 }
 
+struct semanage_final_backup {
+	char *path;
+	bool has_original;
+	bool installed;
+	bool preserve_backup;
+};
+
+/* The active lock is held and this commit will install new final files.
+ * Discard backups from an interrupted commit or a failed rollback. */
+static int semanage_prepare_final_backups(semanage_handle_t *sh,
+					  struct semanage_final_backup *backups)
+{
+	for (int i = 1; i < SEMANAGE_FINAL_PATH_NUM; i++) {
+		const char *dst =
+			semanage_final_path(SEMANAGE_FINAL_SELINUX, i);
+		const char *basename = strrchr(dst, '/');
+		char *path;
+
+		assert(basename);
+		if (asprintf(&path, "%.*s/.semanage-rollback-%s",
+			     (int)(basename - dst), dst, basename + 1) < 0) {
+			ERR(sh, "Could not allocate backup path for %s.", dst);
+			return -1;
+		}
+		backups[i].path = path;
+		if (unlink(path) == 0) {
+			WARN(sh, "Removed stale final policy backup %s.", path);
+		} else if (errno != ENOENT) {
+			ERR(sh, "Could not remove stale final policy backup %s: %m.",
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
@@ -2019,12 +2097,24 @@ static int semanage_install_final_tmp(semanage_handle_t *sh)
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
@@ -2057,6 +2147,7 @@ static int semanage_install_final_tmp(semanage_handle_t *sh)
 		goto skip_reload;
 	}
 
+	*reload_attempted = true;
 	if (semanage_reload_policy(sh)) {
 		goto cleanup;
 	}
@@ -2074,6 +2165,8 @@ cleanup:
 static int semanage_commit_sandbox(semanage_handle_t *sh)
 {
 	int commit_number, fd, retval;
+	struct semanage_final_backup backups[SEMANAGE_FINAL_PATH_NUM] = { 0 };
+	bool reload_attempted = false;
 	char write_buf[32];
 	const char *commit_filename =
 		semanage_path(SEMANAGE_TMP, SEMANAGE_COMMIT_NUM_FILE);
@@ -2130,6 +2223,11 @@ static int semanage_commit_sandbox(semanage_handle_t *sh)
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
@@ -2164,11 +2262,10 @@ static int semanage_commit_sandbox(semanage_handle_t *sh)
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
@@ -2176,7 +2273,12 @@ static int semanage_commit_sandbox(semanage_handle_t *sh)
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
@@ -2194,6 +2296,17 @@ static int semanage_commit_sandbox(semanage_handle_t *sh)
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
index 5c2d2e67f..dd8315410 100644
--- a/libsemanage/tests/Makefile
+++ b/libsemanage/tests/Makefile
@@ -30,9 +30,9 @@ clean distclean:
 	rm -f test-stale-linked
 	rm -f test-genhomedircon-user-home
 	rm -f test-genhomedircon-default-root
-	rm -f test-pending-user
+	rm -f test-pending-user test-final-rollback
 
-test: all test-genhomedircon-parent test-ro-store-policydb test-read-lock-release test-install-stale-disabled test-ro-store-clear test-genhomedircon-user-home test-genhomedircon-default-root test-pending-user
+test: all test-genhomedircon-parent test-ro-store-policydb test-read-lock-release test-install-stale-disabled test-ro-store-clear test-genhomedircon-user-home test-genhomedircon-default-root test-pending-user test-final-rollback
 	./$(EXECUTABLE)
 	./test-config-empty
 	./test-genhomedircon-parent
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
index 000000000..40ef48d71
--- /dev/null
+++ b/libsemanage/tests/regression/test_final_rollback.c
@@ -0,0 +1,283 @@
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
+	    strcmp(semanage_msg_get_fname(sh), "semanage_install_final_tmp") == 0 &&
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
+	    strcmp(fmt, "Removed stale final policy backup %s.") == 0)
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
+	char *policy, *contexts, *active, *blocked_tmp;
+	const char *final_files[3];
+	char *stale[3];
+	size_t stale_warnings = 0;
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
+
+	/* Leave the hard links an interrupted commit would leave behind. */
+	final_files[0] = policy;
+	final_files[1] = contexts;
+	final_files[2] =
+		semanage_final_path(SEMANAGE_FINAL_SELINUX, SEMANAGE_SEUSERS);
+	assert(rename(path, contexts) == 0);
+	for (size_t i = 0; i < sizeof(stale) / sizeof(stale[0]); i++) {
+		stale[i] = final_backup_path(final_files[i]);
+		assert(link(final_files[i], stale[i]) == 0);
+	}
+	make_path("/allow", path);
+	write_file(path, "");
+	sh = begin(1);
+	semanage_msg_set_callback(sh, count_stale_backups, &stale_warnings);
+	assert(semanage_module_install(sh, extra_policy, strlen(extra_policy),
+				       "extra", "cil") >= 0);
+	assert(semanage_commit(sh) >= 0);
+	disconnect(sh);
+	assert(stale_warnings == sizeof(stale) / sizeof(stale[0]));
+	for (size_t i = 0; i < sizeof(stale) / sizeof(stale[0]); i++) {
+		assert(access(stale[i], F_OK) < 0 && errno == ENOENT);
+		free(stale[i]);
+	}
+	make_path("/calls", path);
+	calls = read_file(path);
+	assert(calls.length == strlen("load\nload\nload\nload\nload\n"));
+	free(calls.bytes);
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
