Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.222.169
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798492161;
	b=GBW+8M4auJSP+FSSIZnXNG0lbcExDHtxYXBYogd8mtf2fXyyFdIKsYfWYPCjG1bbrFgG
	 62Y31YbBt4TNY1vMXRMNp7s+Re9xcDjQptb4hM9uFjlaX06u9q6IcT5iSreKyLM+AASdA
	 PTs0wdMNGSOBhNXzlj3Kh7vZihtuBWhYaevo6g3TCyYMnI25jlbQANbPUMKEpV6etoE/e
	 WOHsBPFUJ/cw+bLUWo6R3GjD/EKEVsdWnsRRaLSFHO6HjquInB0NBAA9pkl5hOvaBcLOs
	 hn7MjrlbjxikYKaQZ4NNLUfKJNqYdER69lXfHZXDFuygb0+DMEQ8wsm+C//fadTMZkg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798492161;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=tSKigAyDVFNvamZTkdEZTcH7JEGSQzsCCO8gOUnKq2o=;
	b=AkIRcaBFvHBk7VhNEoP5u8s/2FEwrkJ21XqHlQVu5686Kxi3TBuUcJxLH70bj6xPY4/S
	 ouApFuX/FvrDTDphcYZqajH9+2vsDLKl4lZhX9oitnA8QOa6JGi4d+UjeOkvpJd7suyXX
	 BHxQOhh4pP5GTbeIYd7YJaLA/wlT/pvkeALnjPFAuedvpfCce2f2EPNTYW1JrzjuS/ERM
	 XStkWQsGkE6ifbiDl5So8qeuciZUGgU2Z0JY4ob96YerI5Vb2IX1HEHkSRDrJH5kauVEN
	 BnkqINOXP8VEhRrDh0WLyYviByoIsk15Q+bhYt8uPKX6Cc/Aloitbi7Lq1SfkLUcMvw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=WNTuomVy;
	arc=none smtp.remote-ip=209.85.222.169
Received: from mail-qk1-f169.google.com (mail-qk1-f169.google.com [209.85.222.169])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 21E73606A695
	for <selinux@vger.kernel.org>; Mon, 28 Dec 2026 21:09:21 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 21E73606A695
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=WNTuomVy
Received: by mail-qk1-f169.google.com with SMTP id af79cd13be357-952e66f8555so694964585a.1
        for <selinux@vger.kernel.org>; Mon, 28 Dec 2026 13:09:21 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798492160; x=1799096960; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=tSKigAyDVFNvamZTkdEZTcH7JEGSQzsCCO8gOUnKq2o=;
        b=WNTuomVyhIAHe4inw5/VD93rcxA5LZU5KD0sKYrjvPmFkHvMl8zvRBavHse/WPCMnq
         ZuPmHuTLmbw7/1BPHmWVDyc101YIyAF6VEnQdC97dcf2wgIfzgND7Pd4sHPrSUjkMLBZ
         WcuTFNnh4I/j2k1MBaFNYNULmZik1gTubX3S9hSjcOJLS+t9lPSxLk5YSKeA9k3tEd/Z
         xNOrEO2zfzQnByZuyusOpWeUihW+CD9mDFWrBZBsYDRci5hEX/YNbTueUFS71T4JlN4X
         gl2DCzKJPp6vQaMi3ceP6rmGS49a0YPcQIy+2fgvbTt8FwGN1SaCnQUr8oXlHT2aHYdz
         bVGQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798492160; x=1799096960;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=tSKigAyDVFNvamZTkdEZTcH7JEGSQzsCCO8gOUnKq2o=;
        b=C7ztSBRvShsS2cms6CgZ10n/7GyDmu6BPuqUB9jFvDrJ0eKY1KeJj23fc4hh+Snq7k
         T8cbfzxT8Is5pyUQpXRZo/jLeK48rQuiZduQPqo4VC8bUj9qEfpFxlEA2z9BoM7yYzXM
         px0DAy6LJw/YTWVNyK3xXk1IDpxCdzP5RO8+mDuhkV3yIA2o6ImXapX8io4u+Q8oJ+HV
         ayGT5l6S0TeBF465kT6ZUapHxm9Kzz3mz/uPt9SvLRBViw6Fn6V0lYNcI1scNQyvsRJo
         GYw5Dr3hSi0F3Eu0gbs+LePw8HR1j8mtcf+4IdsMR7JOsLfhnq8NAjf7Fv5jg+AnKvUH
         Qxeg==
X-Gm-Message-State: AB4q+uEEu9Sn7VXhHU69Nex8Ehzhg4cKRuUEFgn2U/lncTMRZymzBIH3
	bpWIuYpQd8WlWwtG5rJokrZWLNyiWf0zAiEMvm/uBNcG8C+p5SI7/pvMK8pd00np
X-Gm-Gg: AZFdTZfHjHMjG/brgQVbsCzsGILtfK3X/TkivA9wOuvsFPgHkg2dWZc6ILKaFIhl98d
	PL5ZV04bXvLHy/Ixahln8Y8BNlEC+muH+yfVgHqF114zLWcbsBLOaGBjeinhTUuV5QEBDQX4VHZ
	he5357Z68QKc87tUcZan/XQvYzFNQL08FFhx1GgG9fOP06la+Ihg6iwagE9rK2KczWefEDIGrcj
	rGsd82DPRUhhLOMRDBWiPgc4mrke4pos97hfY44oQ7PvpWb1QR7bFUA20g0LS326536mdfWVBPn
	XZvDOLmt3RBJF0Go3ZJUR4yWVi7VxLo/Q0/NJhd4RiebWDDZHiyCa25sSCHSxtEd0PZ+/T4sNHf
	7UMd+hLGM9Xfxzp58x8lfTtMLS+sUqgFu/Njs5jt+Ot/TIy8wRCfECtT8jsang+peFQcmZxTvp9
	8NKdpzeKqgo3cCmri5dC3EWuM5VEJfwr3iEXP9+t05CHjDrQo1jQHjBVV7/1wP2f0W+kj1XZ302
	fmQkFLoQjDEzJFppOabUfK7RiEnavpclH0bD+O8ywGVLP6mElyQrsFN7YdCvul9NYIsICtQKjfb
	mSsdY7fa4pIa4u85HAIqgxcftLcDJ4Q5Tmkamh+K0js7TX9iFeG9UJGUQWq0pSiF97X745eRkKj
	P1sXM3srS/0QjRj4R39iw+F2gne82U702U+hdsank1ctTNVn5JWFSSY6+TmUzW+dcBNXBj3YXHe
	dV7EIzBGJrsIq+iVLzc7hA3NLxc6zK2TfkBzImBDSavyZQrNT9T4zZ7e0tjCpWNhs6L89X
X-Received: by 2002:a05:620a:2989:b0:94e:22b9:10d8 with SMTP id af79cd13be357-9562c8be575mr3603728785a.38.1798492160121;
        Mon, 28 Dec 2026 13:09:20 -0800 (PST)
Received: from fedora (ec2-52-70-167-183.compute-1.amazonaws.com. [52.70.167.183])
        by smtp.gmail.com with ESMTPSA id af79cd13be357-951df9f7de6sm2206175685a.26.2026.12.28.13.09.19
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 28 Dec 2026 13:09:19 -0800 (PST)
From: Stephen Smalley <stephen.smalley.work@gmail.com>
To: selinux@vger.kernel.org
Cc: plautrba@redhat.com,
	omosnacek@gmail.com,
	jason@perfinion.com,
	jwcart2@gmail.com,
	cathy.hu@suse.com,
	Stephen Smalley <stephen.smalley.work@gmail.com>
Subject: [PATCH 219/423] libsemanage: fail the commit if a file to install cannot be looked at
Date: Mon, 28 Dec 2026 16:02:50 -0500
Message-ID: <20261228210648.3758819-219-stephen.smalley.work@gmail.com>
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

If stat() of a rebuilt file fails with an error other than ENOENT,
semanage_commit() installs the other files, leaves that one out and
reports success: after semodule -r, for instance, the module is no
longer listed while the installed kernel policy still has its rules.

semanage_install_final_tmp() takes every failure of stat() for a file
that the commit did not write.

Look at the files once, before the store is changed, and fail the
commit there for any error but ENOENT; the store and the installed
files are then as they were.  The install goes by what was found
then, and so does the choice of the installed files that are kept to
undo it.

Reference: ANT-2026-ZMWWZX8U
Fixes: e37fa2f63be8 ("libsemanage: split final files into /var/lib/selinux/tmp")
Signed-off-by: Stephen Smalley <stephen.smalley.work@gmail.com>
---
 libsemanage/src/semanage_store.c              |  53 ++++-
 libsemanage/tests/.gitignore                  |   1 +
 libsemanage/tests/Makefile                    |   6 +
 .../tests/regression/test_final_stat_error.c  | 210 ++++++++++++++++++
 4 files changed, 259 insertions(+), 11 deletions(-)
 create mode 100644 libsemanage/tests/regression/test_final_stat_error.c

diff --git a/libsemanage/src/semanage_store.c b/libsemanage/src/semanage_store.c
index 756acf454888..0e1c95cf6e83 100644
--- a/libsemanage/src/semanage_store.c
+++ b/libsemanage/src/semanage_store.c
@@ -2027,17 +2027,39 @@ static int semanage_load_final(semanage_handle_t *sh)
 	return semanage_reload_policy(sh) ? -1 : 0;
 }
 
+/* Note in @exists, for each file of the final tmp, whether it is there.
+ * Return 0 on success, -1 if a file could not be checked.
+ */
+static int semanage_scan_final_tmp(semanage_handle_t *sh, bool *exists)
+{
+	const char *src;
+	struct stat sb;
+	int i;
+
+	/* i = 1 since the top level directory is never installed. */
+	for (i = 1; i < SEMANAGE_FINAL_PATH_NUM; i++) {
+		src = semanage_final_path(SEMANAGE_FINAL_TMP, i);
+		exists[i] = (stat(src, &sb) == 0);
+		if (!exists[i] && errno != ENOENT) {
+			ERR(sh, "Unable to access %s.", src);
+			return -1;
+		}
+	}
+
+	return 0;
+}
+
 /* Load the contexts of the final tmp into the final selinux directory.
+ * @exists tells which files to load, see semanage_scan_final_tmp().
  * Return 0 on success, -3 on error.
  */
-static int semanage_install_final_tmp(semanage_handle_t *sh)
+static int semanage_install_final_tmp(semanage_handle_t *sh, const bool *exists)
 {
 	int status = -3;
 	int ret = 0;
 	int i = 0;
 	const char *src = NULL;
 	const char *dst = NULL;
-	struct stat sb;
 	char fn[PATH_MAX];
 
 	/* For each of the final files install it if it exists.
@@ -2048,7 +2070,7 @@ static int semanage_install_final_tmp(semanage_handle_t *sh)
 		dst = semanage_final_path(SEMANAGE_FINAL_SELINUX, i);
 
 		/* skip file if src doesn't exist */
-		if (stat(src, &sb) != 0)
+		if (!exists[i])
 			continue;
 
 		/* skip genhomedircon if configured */
@@ -2317,14 +2339,16 @@ static int semanage_forget_final(semanage_handle_t *sh)
 
 /* Keep the installed version of every file that the commit installs, to
  * undo an install that fails: a link to the file, or a note that there is
- * none.  @old is the commit number of the store before this commit, and
+ * none.  @exists tells which files the commit has, see
+ * semanage_scan_final_tmp().  @old is the commit number of the store before this commit, and
  * @new the one that the store gets with it.  Return 0 on success, -1 on
  * error.
  */
-static int semanage_save_final(semanage_handle_t *sh, int old, int new)
+static int semanage_save_final(semanage_handle_t *sh, const bool *exists,
+			       int old, int new)
 {
 	struct semanage_prev prev;
-	const char *src, *dst;
+	const char *dst;
 	struct stat sb;
 	char path[PATH_MAX];
 	char fn[PATH_MAX];
@@ -2350,12 +2374,11 @@ static int semanage_save_final(semanage_handle_t *sh, int old, int new)
 	prev.old = old;
 	prev.new = new;
 	for (i = 1; i < SEMANAGE_FINAL_PATH_NUM; i++) {
-		src = semanage_final_path(SEMANAGE_FINAL_TMP, i);
 		dst = semanage_final_path(SEMANAGE_FINAL_SELINUX, i);
 
 		/* as semanage_install_final_tmp() has it */
-		if (stat(src, &sb) != 0 || (sh->conf->disable_genhomedircon &&
-					    i == SEMANAGE_FC_HOMEDIRS))
+		if (!exists[i] || (sh->conf->disable_genhomedircon &&
+				   i == SEMANAGE_FC_HOMEDIRS))
 			continue;
 
 		if (lstat(dst, &sb) != 0) {
@@ -2646,6 +2669,13 @@ static int semanage_commit_sandbox(semanage_handle_t *sh)
 	struct selabel_handle *sehandle;
 	struct semanage_prev prev;
 	bool undo = false;
+	bool final_exists[SEMANAGE_FINAL_PATH_NUM] = { false };
+
+	/* look at the final files before anything is changed: an error
+	 * here leaves the active store and the installed files alone */
+	if (semanage_scan_final_tmp(sh, final_exists) < 0) {
+		return -1;
+	}
 
 	/* update the commit number */
 	if ((commit_number = semanage_direct_get_serial(sh)) < 0) {
@@ -2690,7 +2720,8 @@ static int semanage_commit_sandbox(semanage_handle_t *sh)
 	retval = commit_number;
 
 	/* keep the installed files, to put them back if the install fails */
-	if (semanage_save_final(sh, commit_number - 1, commit_number) < 0) {
+	if (semanage_save_final(sh, final_exists, commit_number - 1,
+				commit_number) < 0) {
 		return -1;
 	}
 	if (semanage_get_active_lock(sh) < 0) {
@@ -2738,7 +2769,7 @@ static int semanage_commit_sandbox(semanage_handle_t *sh)
 	/* The commit is made when the record of the kept files is removed,
 	 * and not before: until then the store of before and its files are
 	 * to be put back, here or by the next transaction. */
-	if (semanage_install_final_tmp(sh) != 0 ||
+	if (semanage_install_final_tmp(sh, final_exists) != 0 ||
 	    semanage_prev_discard(sh) != 0) {
 		int errsv = errno;
 		if (semanage_rename(sh, active, sandbox) < 0)
diff --git a/libsemanage/tests/.gitignore b/libsemanage/tests/.gitignore
index 9906aedf6abf..080ec9c8d866 100644
--- a/libsemanage/tests/.gitignore
+++ b/libsemanage/tests/.gitignore
@@ -26,6 +26,7 @@ test-genhomedircon-default-root
 /test-refresh-cil-checksum
 /test-genhomedircon-group
 /test-seuser-duplicate
+/test-final-stat-error
 /test-install-file-ext
 /test-genhomedircon-null-user
 /test-genhomedircon-member-name
diff --git a/libsemanage/tests/Makefile b/libsemanage/tests/Makefile
index dae0590c83f9..f405ab001eff 100644
--- a/libsemanage/tests/Makefile
+++ b/libsemanage/tests/Makefile
@@ -47,6 +47,7 @@ clean distclean:
 	rm -f test-refresh-cil-checksum
 	rm -f test-genhomedircon-group
 	rm -f test-seuser-duplicate
+	rm -f test-final-stat-error
 	rm -f test-install-file-ext
 	rm -f test-genhomedircon-null-user
 	rm -f test-genhomedircon-member-name
@@ -82,6 +83,7 @@ test: all test-genhomedircon-parent test-ro-store-policydb test-read-lock-releas
 	./test-refresh-cil-checksum
 	./test-genhomedircon-group
 	./test-seuser-duplicate
+	./test-final-stat-error
 	./test-install-file-ext
 	./test-genhomedircon-null-user
 	./test-genhomedircon-member-name
@@ -182,6 +184,10 @@ test: test-setfiles-link
 test-setfiles-link: regression/test_setfiles_link.c ../src/libsemanage.a
 	$(CC) $(CPPFLAGS) $(CFLAGS) $(LDFLAGS) -o $@ $^ $(LDLIBS)
 
+test: test-final-stat-error
+test-final-stat-error: regression/test_final_stat_error.c ../src/libsemanage.a
+	$(CC) $(CPPFLAGS) $(CFLAGS) $(LDFLAGS) -o $@ $^ $(LDLIBS)
+
 test: test-seuser-duplicate
 test-seuser-duplicate: regression/test_seuser_duplicate.c ../src/libsemanage.a
 	$(CC) $(CPPFLAGS) $(CFLAGS) $(LDFLAGS) -o $@ $^ -Wl,--wrap=audit_open $(LDLIBS)
diff --git a/libsemanage/tests/regression/test_final_stat_error.c b/libsemanage/tests/regression/test_final_stat_error.c
new file mode 100644
index 000000000000..2bbd81a1245b
--- /dev/null
+++ b/libsemanage/tests/regression/test_final_stat_error.c
@@ -0,0 +1,210 @@
+/* SPDX-License-Identifier: CC0-1.0 */
+#ifndef _GNU_SOURCE
+#define _GNU_SOURCE
+#endif
+#undef NDEBUG
+#include <assert.h>
+#include <ftw.h>
+#include <limits.h>
+#include <stdbool.h>
+#include <stdio.h>
+#include <stdlib.h>
+#include <string.h>
+#include <unistd.h>
+#include <sys/stat.h>
+#include <semanage/semanage.h>
+#include "semanage_store.h"
+
+#define MARKER "left behind by a previous commit\n"
+
+static char root[] = "/tmp/semanage-final-stat-XXXXXX";
+
+/* Prefix @path with the test root. The result is a static buffer. */
+static const char *in_root(const char *path)
+{
+	static char buf[PATH_MAX];
+
+	assert(snprintf(buf, sizeof(buf), "%s%s", root, path) <
+	       (int)sizeof(buf));
+	return buf;
+}
+
+static void write_file(const char *path, const char *text)
+{
+	FILE *fp = fopen(path, "w");
+
+	assert(fp);
+	assert(fputs(text, fp) >= 0);
+	assert(fclose(fp) == 0);
+}
+
+static void mark_installed(enum semanage_final_path_defs file)
+{
+	write_file(semanage_final_path(SEMANAGE_FINAL_SELINUX, file), MARKER);
+}
+
+static bool is_marked(enum semanage_final_path_defs file)
+{
+	const char *path = semanage_final_path(SEMANAGE_FINAL_SELINUX, file);
+	FILE *fp = fopen(path, "r");
+	char buf[sizeof(MARKER)];
+	size_t len;
+
+	assert(fp);
+	len = fread(buf, 1, sizeof(buf), fp);
+	assert(fclose(fp) == 0);
+	return len == strlen(MARKER) && !memcmp(buf, MARKER, len);
+}
+
+static void mute(__attribute__((unused)) void *arg,
+		 __attribute__((unused)) semanage_handle_t *sh,
+		 __attribute__((unused)) const char *fmt, ...)
+{
+}
+
+static semanage_handle_t *connect_store(void)
+{
+	semanage_handle_t *sh = semanage_handle_create();
+
+	assert(sh);
+	semanage_msg_set_callback(sh, mute, NULL);
+	semanage_select_store(sh, "targeted", SEMANAGE_CON_DIRECT);
+	semanage_set_create_store(sh, 1);
+	semanage_set_reload(sh, 0);
+	assert(semanage_connect(sh) >= 0);
+	return sh;
+}
+
+static void disconnect_store(semanage_handle_t *sh)
+{
+	assert(semanage_disconnect(sh) >= 0);
+	semanage_handle_destroy(sh);
+}
+
+static int count_modules(void)
+{
+	semanage_handle_t *sh = connect_store();
+	semanage_module_info_t *modinfos = NULL, *modinfo;
+	int i, n = 0;
+
+	assert(semanage_module_list_all(sh, &modinfos, &n) == 0);
+	for (i = 0; i < n; i++) {
+		modinfo = semanage_module_list_nth(modinfos, i);
+		semanage_module_info_destroy(sh, modinfo);
+	}
+	free(modinfos);
+	disconnect_store(sh);
+	return n;
+}
+
+/* Add or drop the module "extra" and hand back what the commit returned. */
+static int change_extra(bool install)
+{
+	semanage_handle_t *sh = connect_store();
+	char name[] = "extra", cil[] = "(type extra_t)\n";
+	int rc;
+
+	assert(semanage_begin_transaction(sh) >= 0);
+	if (install)
+		rc = semanage_module_install(sh, cil, strlen(cil), name, "cil");
+	else
+		rc = semanage_module_remove(sh, name);
+	assert(rc >= 0);
+	rc = semanage_commit(sh);
+	disconnect_store(sh);
+	return rc;
+}
+
+/*
+ * libsemanage calls the setfiles helper after writing the final files. Here
+ * the helper replaces one of them with a symbolic link pointing at itself,
+ * so that stat() on it fails with ELOOP. Such a commit has to fail with the
+ * module list and the installed files unchanged, and succeed without the link.
+ */
+static void check_change(bool install)
+{
+	const enum semanage_final_path_defs files[] = {
+		SEMANAGE_FC_BIN,
+		SEMANAGE_KERNEL,
+		SEMANAGE_NC,
+		SEMANAGE_SEUSERS,
+	};
+	const int modules = count_modules();
+	char script[PATH_MAX + 32];
+	const char *path;
+	struct stat sb;
+	int len;
+
+	mark_installed(SEMANAGE_FC);
+	mark_installed(SEMANAGE_KERNEL);
+
+	for (size_t i = 0; i < sizeof(files) / sizeof(files[0]); i++) {
+		path = semanage_final_path(SEMANAGE_FINAL_TMP, files[i]);
+		len = snprintf(script, sizeof(script),
+			       "f=%s; rm -f $f && ln -s $f $f\n", path);
+		assert(len > 0 && len < (int)sizeof(script));
+		write_file(in_root("/setfiles.sh"), script);
+
+		assert(change_extra(install) < 0);
+		assert(lstat(path, &sb) == 0 && S_ISLNK(sb.st_mode));
+		assert(unlink(path) == 0);
+		assert(count_modules() == modules);
+		assert(is_marked(SEMANAGE_FC));
+		assert(is_marked(SEMANAGE_KERNEL));
+	}
+
+	write_file(in_root("/setfiles.sh"), "");
+	assert(change_extra(install) >= 0);
+	assert(count_modules() == modules + (install ? 1 : -1));
+	assert(!is_marked(SEMANAGE_FC));
+	assert(!is_marked(SEMANAGE_KERNEL));
+}
+
+static int remove_entry(const char *path,
+			__attribute__((unused)) const struct stat *sb,
+			__attribute__((unused)) int type,
+			__attribute__((unused)) struct FTW *ftw)
+{
+	return remove(path);
+}
+
+int main(void)
+{
+	char conf[1024];
+	semanage_handle_t *sh;
+	const char *path;
+	int len;
+
+	assert(mkdtemp(root));
+	assert(mkdir(in_root("/etc"), 0700) == 0);
+	assert(mkdir(in_root("/etc/selinux"), 0700) == 0);
+	len = snprintf(conf, sizeof(conf),
+		       "store-root = /store\n"
+		       "disable-genhomedircon = true\n"
+		       "relabel_store = false\n"
+		       "[setfiles]\npath = /bin/sh\n"
+		       "args = %s/setfiles.sh\n[end]\n"
+		       "[sefcontext_compile]\npath = /bin/sh\n"
+		       "args = /dev/null\n[end]\n",
+		       root);
+	assert(len > 0 && len < (int)sizeof(conf));
+	write_file(in_root("/etc/selinux/semanage.conf"), conf);
+	write_file(in_root("/setfiles.sh"), "");
+	assert(semanage_set_root(root) == 0);
+
+	/* A final file that no commit writes is still left out quietly. */
+	sh = connect_store();
+	assert(semanage_begin_transaction(sh) >= 0);
+	assert(semanage_module_install_file(sh, "test_bool.cil") >= 0);
+	assert(semanage_commit(sh) >= 0);
+	disconnect_store(sh);
+	path = semanage_final_path(SEMANAGE_FINAL_SELINUX, SEMANAGE_NC);
+	assert(access(path, F_OK) != 0);
+
+	check_change(true);
+	check_change(false);
+
+	assert(nftw(root, remove_entry, 16, FTW_DEPTH | FTW_PHYS) == 0);
+	puts("Final file stat() errors abort the commit: passed.");
+	return 0;
+}
-- 
2.56.1

