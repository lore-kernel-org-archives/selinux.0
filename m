Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.222.173
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798492119;
	b=kiPM1WyzoARj3Iz8oLGGB2+zJUzW2BmiAZpLrZiuopZNzSfrV4SbzUyOmkaJ4J8Fm9Yp
	 LLftSgM73NhnGkuc7qw8PDRJkhjtoeyl6rx7aAQYlFgaowpsORSC7KX+ZeLvRlH5Pt020
	 QQgtHHMrXISjG13hCxJkMYIIfzU5oHr2Kb+j7sNNiGJlolZ5n773O2FpeBeHZ3NKCJdLp
	 LqAFKK8jeoWdHGwhRB7Rzh4oyG63Vs2LfLKIaHMtapQOfOyJ85bdTXMkFWedtz4LTt8Zo
	 smn9ZVzYCPYT/ZEOxLXqR6tXI1chyV5aErEfzMBSyeU/7e2s/b/9RIOusUgMh8xBKuA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798492119;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=i1BXU/E5X/VIW1jiH0iaaEzf8TukbjozYgofTJMe+Xw=;
	b=HJLg/WZg/OI3ijPO2xOO2qWKgLmadUeekFZAbPpfelzOFDmq6V3RA4oYn1Nb550jp0NA
	 Wxr//3pkq0a0FMz1DCPq/3M+iKCKVG3KG6hRK8Xr1oVPksLcb/jXSLINj+O2s/0GJu5rY
	 pudxqOyNwC9aeS5c5PiDNJ+4qx5Qp/tpBB1J6/GJEBiaPQSclcC9p287z4ejl/zpw3r1L
	 MesbVQXP8AJ+TblceW05XWym5RG1tkjUIA3tVlnMyqUMYNDE8DX2n45m8mkwJKsjIYnzI
	 FzVl3vQqxrUjN0Vf6/SiWvMGzYiEICoxZY9Kj0ahkHqvGaGCV9RGDk2XRwvCBXBGZZA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=chkNHVu2;
	arc=none smtp.remote-ip=209.85.222.173
Received: from mail-qk1-f173.google.com (mail-qk1-f173.google.com [209.85.222.173])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BA58D606A31F
	for <selinux@vger.kernel.org>; Mon, 28 Dec 2026 21:08:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BA58D606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=chkNHVu2
Received: by mail-qk1-f173.google.com with SMTP id af79cd13be357-94b098d8ce5so448405285a.3
        for <selinux@vger.kernel.org>; Mon, 28 Dec 2026 13:08:38 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798492118; x=1799096918; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=i1BXU/E5X/VIW1jiH0iaaEzf8TukbjozYgofTJMe+Xw=;
        b=chkNHVu2TGq97Bw4/9Pkg95e73lxdxN7m7cFxqm5ga4pAJ+Xe8o2SYWx8/V//fKL7X
         mDQQuxcLgfYVAMUghkjjl0NPcT+NXU3J53FTFtjT6njHqKOdTtaP5Kcqjfnb2sYUmtGs
         K0tqbjZLpm8uJmaCMRK/0Net9O4fFR7umr16hlw5/f/8poIaGE0aTbACjov5UJG1zoAg
         duj7f4R3y3WUZS0rnDgKDcc9TffnwwpSWnNrAkCCY9sauiUaFAO4WcnzBCPi2q6XbGdP
         7/7iekQVGzOVj4mBGb6u1W4YThi+4+GSJ/LN7rPoRt+J86zoujRMW30q03XmNhNlvSli
         iEjA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798492118; x=1799096918;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=i1BXU/E5X/VIW1jiH0iaaEzf8TukbjozYgofTJMe+Xw=;
        b=KuWWgIJjPo2Fv+f2uaYtQW3/KP42EswUS8+RJuyILRGSKeyGJbO4yw4y6YBeAPfutW
         JtZEa2L/WL/hMbmx5cee/S8y+ashosQArOUSW7cqVywJbyIG7JAMihYFP0kJNOmEDMxX
         GGw8d0ZZkOh7oI3oNY/8nIaiPzvOnK0zR9zPunVGY1wQ3XyYkj8XmVRX/v17blxVKAXX
         sl3bT+EDdjoPzEj368QxUcwongT+XhhwKxWUXKbBvJ5wIoKRUxbH0w6iYI4a6pK7MgBb
         gDaSP/TvPdouzdW31h5eU9Lwtq1YPtM6l41MgM1pNZdBCBd5mZ6oCkZjDoqq4Wllc/ZA
         gKgw==
X-Gm-Message-State: AB4q+uEzTgXuOHD64Y1dWCnysPlMcdkPMys66jSImQJYYpvawPc5S9JR
	T+18DwJbDTZlrq2too/mQVyJ1bsVmkGSOaHMku9eCJOQSrFeAfWj/xSQMXwcV5kY
X-Gm-Gg: AZFdTZfEo1sDHjE3cV8UMUmnf+ivMWvjWljB//sv5zHAy5ZEIXtq/YQjuW3YnLniBWS
	9N2LYfmWIrzHe63G06Traf5pT08iWN0XZ6L0HA9trz6P+Injs4VzScUQm6Gy5/4yF2mnU0dp0vS
	Oly53oTuVk3WAY8F5tmBlgqckaL/tGj+1BaJ7tRsmeHg0hWbkYeM1qeMw58GpC8gX0oZdm04TSk
	I2BQYuqyVRWN8Cqub8MltZPeBOG9YmTi4JBD/rFZtIsMc6GJpVnMLW2hfJK5iU7TNizYrnkatGg
	lglZOAwHTmN7iNQuWX8d1ZJYnlHgdPXnOhv3GlH9sZ5IXv27CEpHJuRIakKlQ5RuDtvLYnzZ59l
	QiWcLdNqhwZFSVs+uZq0rBUBH9qqjzs9GhQMRBqTkuGWu7y3jM44zW5RQgdlypDXaUsS96fsxtf
	5ePX1Z3CS/8hT8RlZQs7lIezKL0oli7ttSQSRE7x7sKyxtHigB9mN+IKlig6OR/sol66Lz79qO8
	mxm0OjxstlSnvUhd1JpjhdATdn1wr0j/YdM0SiQTm8Nch7msJQio+GbPxwEhxgUp8nCY6YS9F/Z
	bVQSYIaUcGZ64mjJ82D57nupKml1+eh8aHP4ggHsmT1oKV9wlfELuAzQlTp4Jq3JwmhW5C093V0
	fUBFlEWa26+O3LY5BjHG6Qh3fiUbNa9swyS0y/R1vw86eddvbjMbpt7Xoij6L/V0S853+k5dgRN
	nf8w0DAKsWC8Tq00BafIJDfhqCWSG/KLjukWRF+TtUwThA9acwHB8b0C3uxv6VkqtKaw3z
X-Received: by 2002:a05:620a:2683:b0:95c:5f1f:88bc with SMTP id af79cd13be357-95c5f1f897dmr2239590385a.72.1798492117607;
        Mon, 28 Dec 2026 13:08:37 -0800 (PST)
Received: from fedora (ec2-52-70-167-183.compute-1.amazonaws.com. [52.70.167.183])
        by smtp.gmail.com with ESMTPSA id af79cd13be357-951df9f7de6sm2206175685a.26.2026.12.28.13.08.37
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 28 Dec 2026 13:08:37 -0800 (PST)
From: Stephen Smalley <stephen.smalley.work@gmail.com>
To: selinux@vger.kernel.org
Cc: plautrba@redhat.com,
	omosnacek@gmail.com,
	jason@perfinion.com,
	jwcart2@gmail.com,
	cathy.hu@suse.com,
	Stephen Smalley <stephen.smalley.work@gmail.com>
Subject: [PATCH 146/423] libselinux: restorecon: digest the path without the alternate root
Date: Mon, 28 Dec 2026 16:01:37 -0500
Message-ID: <20261228210648.3758819-146-stephen.smalley.work@gmail.com>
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

With an alternate root, "setfiles -D -r ROOT" can skip a tree whose
labels have to change.  When ROOT/srv was labeled var_t by a run with
-D, and the file contexts then say usr_t for /srv, the next run says

    Skipping restorecon on directory(ROOT)

and leaves all the labels as they were.  The same run without -D
relabels ROOT/srv.  "fixfiles -D -M" is affected as well, since it
relabels each file system through a temporary root in /run.

Labels are looked up for the path without the alternate root.  The
digest that is stored on a directory (security.sehash) was made from
the entries that match the path as it is on disk, with the root.  For
ROOT=/var/tmp/image that is not much more than the entries for /.*,
and so the digest does not change when the entries for the tree do.

Make the digest from the path that the lookup uses, and read the
stored digest from the directory on disk.  This is done for
selinux_restorecon() and for selinux_restorecon_xattr(), which has to
agree with it.  selinux_restorecon_xattr() now fails with EINVAL for a
directory that is not in the alternate root, as selinux_restorecon()
does.

A directory whose digest cannot be read is relabeled as before, and
nothing changes without an alternate root.  The digests that earlier
runs with an alternate root stored mostly no longer match, which costs
one complete run.

Not changed: the check for sysfs in the walk still uses the path on
disk.

Reference: ANT-2026-5MOYZB7Z
Fixes: e016502c0a26 ("libselinux: Save digest of all partial matches for directory")
Signed-off-by: Stephen Smalley <stephen.smalley.work@gmail.com>
---
 libselinux/src/selinux_restorecon.c           |  96 +++--
 libselinux/tests/.gitignore                   |   1 +
 libselinux/tests/Makefile                     |   7 +
 .../tests/test_restorecon_alt_rootpath.c      | 335 ++++++++++++++++++
 4 files changed, 402 insertions(+), 37 deletions(-)
 create mode 100644 libselinux/tests/test_restorecon_alt_rootpath.c

diff --git a/libselinux/src/selinux_restorecon.c b/libselinux/src/selinux_restorecon.c
index 8b24ffb67f64..572875cd2716 100644
--- a/libselinux/src/selinux_restorecon.c
+++ b/libselinux/src/selinux_restorecon.c
@@ -390,43 +390,69 @@ static uint64_t exclude_non_seclabel_mounts(void)
 	return nfile * 1.05;
 }
 
+/*
+ * Returns the path whose specfile entries the digest of the directory
+ * @pathname has to cover. This is the path looked up by restorecon_sb(),
+ * i.e. @pathname without the alternate rootpath if one is set. Returns NULL
+ * if @pathname is not located in the alternate rootpath.
+ */
+static const char *digest_lookup_path(const char *pathname)
+{
+	if (!rootpath)
+		return pathname;
+
+	if (strncmp(rootpath, pathname, rootpathlen) != 0)
+		return NULL;
+
+	pathname += rootpathlen;
+
+	/* An empty path is actually the root dir of the alt root. */
+	return pathname[0] == '\0' ? "/" : pathname;
+}
+
 /* Called by selinux_restorecon_xattr(3) to build a linked list of entries. */
 static int add_xattr_entry(const char *directory, bool delete_nonmatch,
 			   bool delete_all)
 {
 	char *sha1_buf = NULL;
-	size_t i, digest_len = 0;
+	size_t i;
 	int rc;
 	enum digest_result digest_result;
 	bool match;
 	struct dir_xattr *new_entry;
-	uint8_t *xattr_digest = NULL;
-	uint8_t *calculated_digest = NULL;
+	uint8_t xattr_digest[SHA1_HASH_SIZE];
+	uint8_t calculated_digest[SHA1_HASH_SIZE];
+	const char *lookup_path;
 
 	if (!directory) {
 		errno = EINVAL;
 		return -1;
 	}
 
-	match = selabel_get_digests_all_partial_matches(fc_sehandle, directory,
-							&calculated_digest,
-							&xattr_digest,
-							&digest_len);
+	lookup_path = digest_lookup_path(directory);
+	if (!lookup_path) {
+		selinux_log(SELINUX_ERROR,
+			    "%s is not located in alt_rootpath %s\n", directory,
+			    rootpath);
+		errno = EINVAL;
+		return -1;
+	}
 
-	if (!xattr_digest || !digest_len) {
-		free(calculated_digest);
+	/* The digest is stored on the directory but covers the lookup path. */
+	if (getxattr(directory, RESTORECON_PARTIAL_MATCH_DIGEST, xattr_digest,
+		     SHA1_HASH_SIZE) != SHA1_HASH_SIZE)
 		return 1;
-	}
+
+	match = selabel_hash_all_partial_matches(fc_sehandle, lookup_path,
+						 calculated_digest) &&
+		memcmp(xattr_digest, calculated_digest, SHA1_HASH_SIZE) == 0;
 
 	/* Convert entry to a hex encoded string. */
-	sha1_buf = malloc(digest_len * 2 + 1);
-	if (!sha1_buf) {
-		free(xattr_digest);
-		free(calculated_digest);
+	sha1_buf = malloc(SHA1_HASH_SIZE * 2 + 1);
+	if (!sha1_buf)
 		goto oom;
-	}
 
-	for (i = 0; i < digest_len; i++)
+	for (i = 0; i < SHA1_HASH_SIZE; i++)
 		sprintf((&sha1_buf[i * 2]), "%02x", xattr_digest[i]);
 
 	digest_result = match ? MATCH : NOMATCH;
@@ -442,8 +468,6 @@ static int add_xattr_entry(const char *directory, bool delete_nonmatch,
 			digest_result = ERROR;
 		}
 	}
-	free(xattr_digest);
-	free(calculated_digest);
 
 	/* Now add entries to link list. */
 	new_entry = malloc(sizeof(struct dir_xattr));
@@ -943,35 +967,33 @@ static bool check_context_match_for_dir(const char *pathname,
 					uint8_t digest_out[SHA1_HASH_SIZE],
 					bool *have_digest, bool *stale_digest)
 {
-	bool status;
-	size_t digest_len = 0;
-	uint8_t *read_digest = NULL;
-	uint8_t *calculated_digest = NULL;
+	uint8_t read_digest[SHA1_HASH_SIZE];
+	const char *lookup_path;
+	bool have_read;
 
 	*have_digest = false;
 	*stale_digest = false;
 
-	/* status = true if digests match, false otherwise. */
-	status = selabel_get_digests_all_partial_matches(fc_sehandle, pathname,
-							 &calculated_digest,
-							 &read_digest,
-							 &digest_len);
-	if (status)
-		goto free;
+	/* restorecon_sb() reports a path outside of the alternate rootpath. */
+	lookup_path = digest_lookup_path(pathname);
+	if (!lookup_path)
+		return false;
 
-	*stale_digest = read_digest != NULL;
+	/* The digest is stored on the directory but covers the lookup path. */
+	have_read = getxattr(pathname, RESTORECON_PARTIAL_MATCH_DIGEST,
+			     read_digest, SHA1_HASH_SIZE) == SHA1_HASH_SIZE;
 
 	/* Save digest of all matched contexts for the current directory. */
-	if (calculated_digest) {
-		assert(digest_len == SHA1_HASH_SIZE);
-		memcpy(digest_out, calculated_digest, SHA1_HASH_SIZE);
+	if (selabel_hash_all_partial_matches(fc_sehandle, lookup_path,
+					     digest_out)) {
+		if (have_read &&
+		    memcmp(read_digest, digest_out, SHA1_HASH_SIZE) == 0)
+			return true;
 		*have_digest = true;
 	}
 
-free:
-	free(calculated_digest);
-	free(read_digest);
-	return status;
+	*stale_digest = have_read;
+	return false;
 }
 
 struct walk_level {
diff --git a/libselinux/tests/.gitignore b/libselinux/tests/.gitignore
index c1cb553b6d6a..a2600a9d5522 100644
--- a/libselinux/tests/.gitignore
+++ b/libselinux/tests/.gitignore
@@ -44,6 +44,7 @@ test-restorecon-digest
 /test-avc-netlink-handover
 /test-digest-none
 /test-digest-rule-order
+/test-restorecon-alt-rootpath
 /test-restorecon-foreign-proc
 /test-avc-open-setenforce
 /test-context-check-failure
diff --git a/libselinux/tests/Makefile b/libselinux/tests/Makefile
index 5d62ade70b12..66e0e1a78f45 100644
--- a/libselinux/tests/Makefile
+++ b/libselinux/tests/Makefile
@@ -74,6 +74,7 @@ test: test-restorecon-digest test-restorecon-errors test-restorecon-errno test-r
 	./test-avc-netlink-handover
 	./test-digest-none
 	./test-digest-rule-order
+	./test-restorecon-alt-rootpath
 	./test-restorecon-foreign-proc
 	./test-avc-open-setenforce
 	./test-context-check-failure
@@ -121,6 +122,7 @@ clean:
 	rm -f test-avc-netlink-handover
 	rm -f test-digest-none
 	rm -f test-digest-rule-order
+	rm -f test-restorecon-alt-rootpath
 	rm -f test-restorecon-foreign-proc
 	rm -f test-compare-order
 	rm -f test-validate-lifetime
@@ -262,6 +264,11 @@ test: test-digest-rule-order
 test-digest-rule-order: test_digest_rule_order.c ../src/libselinux.a
 	$(CC) $(CPPFLAGS) $(CFLAGS) $(LDFLAGS) -o $@ $^ $(PCRE_LDLIBS) -ldl -pthread
 
+ALT_ROOTPATH_WRAPS = $(ERROR_WRAPS) getxattr fsetxattr fremovexattr statfs statfs64 fstatfs fstatfs64
+test: test-restorecon-alt-rootpath
+test-restorecon-alt-rootpath: test_restorecon_alt_rootpath.c ../src/libselinux.a
+	$(CC) $(CPPFLAGS) $(CFLAGS) $(LDFLAGS) -o $@ $^ $(addprefix -Wl$(COMMA)--wrap=,$(ALT_ROOTPATH_WRAPS)) $(PCRE_LDLIBS) -ldl -pthread
+
 test: test-avc-open-setenforce
 test-avc-open-setenforce: test_avc_open_setenforce.c ../src/libselinux.a
 	$(CC) $(CPPFLAGS) $(CFLAGS) $(LDFLAGS) -o $@ $^ -Wl,--wrap=security_getenforce,--wrap=security_compute_av_flags_raw $(PCRE_LDLIBS) -ldl -pthread
diff --git a/libselinux/tests/test_restorecon_alt_rootpath.c b/libselinux/tests/test_restorecon_alt_rootpath.c
new file mode 100644
index 000000000000..bd372334745d
--- /dev/null
+++ b/libselinux/tests/test_restorecon_alt_rootpath.c
@@ -0,0 +1,335 @@
+/* SPDX-License-Identifier: CC0-1.0 */
+#define _GNU_SOURCE
+#undef NDEBUG
+#include <assert.h>
+#include <errno.h>
+#include <fcntl.h>
+#include <pthread.h>
+#include <stdbool.h>
+#include <stdio.h>
+#include <stdlib.h>
+#include <string.h>
+#include <sys/stat.h>
+#include <sys/vfs.h>
+#include <sys/wait.h>
+#include <unistd.h>
+#include <linux/magic.h>
+#include <selinux/label.h>
+#include <selinux/restorecon.h>
+
+#define DIGEST_LEN 20
+
+static struct entry {
+	ino_t ino;
+	char context[64];
+	unsigned char hash[DIGEST_LEN];
+	bool labeled, hashed;
+} entries[16];
+static unsigned nentries, lookups;
+static pthread_mutex_t lock = PTHREAD_MUTEX_INITIALIZER;
+
+int __wrap_statfs(const char *path, struct statfs *buf);
+int __wrap_statfs64(const char *path, struct statfs64 *buf);
+int __wrap_fstatfs(int fd, struct statfs *buf);
+int __wrap_fstatfs64(int fd, struct statfs64 *buf);
+int __wrap_getfilecon_raw(const char *path, char **context);
+int __wrap_lgetfilecon_raw(const char *path, char **context);
+int __wrap_setfilecon_raw(const char *path, const char *context);
+int __wrap_lsetfilecon_raw(const char *path, const char *context);
+ssize_t __wrap_getxattr(const char *path, const char *name, void *value,
+			size_t size);
+int __wrap_fsetxattr(int fd, const char *name, const void *value, size_t size,
+		     int flags);
+int __wrap_fremovexattr(int fd, const char *name);
+
+/* Keep digest coverage even when the temporary directory is on tmpfs. */
+static bool is_tmpfs(unsigned long type)
+{
+	return type == TMPFS_MAGIC || type == RAMFS_MAGIC;
+}
+
+int __real_statfs(const char *path, struct statfs *buf);
+int __wrap_statfs(const char *path, struct statfs *buf)
+{
+	int rc = __real_statfs(path, buf);
+	if (!rc && is_tmpfs(buf->f_type))
+		buf->f_type = EXT4_SUPER_MAGIC;
+	return rc;
+}
+int __real_statfs64(const char *path, struct statfs64 *buf);
+int __wrap_statfs64(const char *path, struct statfs64 *buf)
+{
+	int rc = __real_statfs64(path, buf);
+	if (!rc && is_tmpfs(buf->f_type))
+		buf->f_type = EXT4_SUPER_MAGIC;
+	return rc;
+}
+int __real_fstatfs(int fd, struct statfs *buf);
+int __wrap_fstatfs(int fd, struct statfs *buf)
+{
+	int rc = __real_fstatfs(fd, buf);
+	if (!rc && is_tmpfs(buf->f_type))
+		buf->f_type = EXT4_SUPER_MAGIC;
+	return rc;
+}
+int __real_fstatfs64(int fd, struct statfs64 *buf);
+int __wrap_fstatfs64(int fd, struct statfs64 *buf)
+{
+	int rc = __real_fstatfs64(fd, buf);
+	if (!rc && is_tmpfs(buf->f_type))
+		buf->f_type = EXT4_SUPER_MAGIC;
+	return rc;
+}
+
+/* Labels and digests are kept per inode; the caller holds the lock. */
+static struct entry *find_entry(ino_t ino, bool create)
+{
+	for (unsigned i = 0; i < nentries; i++) {
+		if (entries[i].ino == ino)
+			return &entries[i];
+	}
+	if (!create)
+		return NULL;
+	assert(nentries < sizeof(entries) / sizeof(entries[0]));
+	entries[nentries].ino = ino;
+	return &entries[nentries++];
+}
+
+static ino_t path_ino(const char *path, bool follow)
+{
+	struct stat sb;
+	assert((follow ? stat(path, &sb) : lstat(path, &sb)) == 0);
+	return sb.st_ino;
+}
+
+static int get_label(const char *path, bool follow, char **context)
+{
+	ino_t ino = path_ino(path, follow);
+	struct entry *e;
+	assert(pthread_mutex_lock(&lock) == 0);
+	lookups++;
+	e = find_entry(ino, false);
+	*context = e && e->labeled ? strdup(e->context) : NULL;
+	assert(!e || !e->labeled || *context);
+	assert(pthread_mutex_unlock(&lock) == 0);
+	if (*context)
+		return strlen(*context) + 1;
+	errno = ENODATA;
+	return -1;
+}
+
+static int set_label(const char *path, bool follow, const char *context)
+{
+	ino_t ino = path_ino(path, follow);
+	struct entry *e;
+	assert(pthread_mutex_lock(&lock) == 0);
+	e = find_entry(ino, true);
+	assert(strlen(context) < sizeof(e->context));
+	strcpy(e->context, context);
+	e->labeled = true;
+	assert(pthread_mutex_unlock(&lock) == 0);
+	return 0;
+}
+
+int __wrap_getfilecon_raw(const char *path, char **context)
+{
+	return get_label(path, true, context);
+}
+int __wrap_lgetfilecon_raw(const char *path, char **context)
+{
+	return get_label(path, false, context);
+}
+int __wrap_setfilecon_raw(const char *path, const char *context)
+{
+	return set_label(path, true, context);
+}
+int __wrap_lsetfilecon_raw(const char *path, const char *context)
+{
+	return set_label(path, false, context);
+}
+
+ssize_t __wrap_getxattr(const char *path, const char *name, void *value,
+			size_t size)
+{
+	ino_t ino = path_ino(path, true);
+	struct entry *e;
+	bool found;
+	assert(!strcmp(name, "security.sehash") && size >= DIGEST_LEN);
+	assert(pthread_mutex_lock(&lock) == 0);
+	e = find_entry(ino, false);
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
+int __wrap_fsetxattr(int fd, const char *name, const void *value, size_t size,
+		     int flags)
+{
+	struct stat sb;
+	struct entry *e;
+	(void)flags;
+	assert(!strcmp(name, "security.sehash") && size == DIGEST_LEN);
+	assert(fstat(fd, &sb) == 0);
+	assert(pthread_mutex_lock(&lock) == 0);
+	e = find_entry(sb.st_ino, true);
+	memcpy(e->hash, value, DIGEST_LEN);
+	e->hashed = true;
+	assert(pthread_mutex_unlock(&lock) == 0);
+	return 0;
+}
+
+int __wrap_fremovexattr(int fd, const char *name)
+{
+	struct stat sb;
+	struct entry *e;
+	bool found;
+	assert(!strcmp(name, "security.sehash"));
+	assert(fstat(fd, &sb) == 0);
+	assert(pthread_mutex_lock(&lock) == 0);
+	e = find_entry(sb.st_ino, false);
+	found = e && e->hashed;
+	if (found)
+		e->hashed = false;
+	assert(pthread_mutex_unlock(&lock) == 0);
+	if (found)
+		return 0;
+	errno = ENODATA;
+	return -1;
+}
+
+static bool has_label(const char *path, const char *type)
+{
+	struct entry *e = find_entry(path_ino(path, false), false);
+	return e && e->labeled && strstr(e->context, type);
+}
+
+/* The stored digest must be the one of the path looked up for the label. */
+static bool has_digest(struct selabel_handle *h, const char *path,
+		       const char *lookup_path)
+{
+	struct entry *e = find_entry(path_ino(path, false), false);
+	uint8_t expected[DIGEST_LEN];
+	assert(selabel_hash_all_partial_matches(h, lookup_path, expected));
+	return e && e->hashed && !memcmp(e->hash, expected, DIGEST_LEN);
+}
+
+static struct selabel_handle *set_spec(const char *fc, const char *srv_type)
+{
+	struct selinux_opt opts[] = { { SELABEL_OPT_PATH, fc },
+				      { SELABEL_OPT_DIGEST, "1" } };
+	struct selabel_handle *h;
+	FILE *fp = fopen(fc, "we");
+	assert(fp);
+	fprintf(fp, "/.* system_u:object_r:default_t:s0\n");
+	fprintf(fp, "/srv(/.*)? system_u:object_r:%s:s0\n", srv_type);
+	assert(fclose(fp) == 0);
+	h = selabel_open(SELABEL_CTX_FILE, opts, 2);
+	assert(h);
+	/* selinux_restorecon_set_sehandle() closes the previous handle. */
+	selinux_restorecon_set_sehandle(h);
+	return h;
+}
+
+static void run(size_t threads)
+{
+	char tmp[] = "/tmp/restorecon-alt-rootpath-XXXXXX", image[512],
+	     srv[512], file[512], outside[512], fc[512];
+	unsigned flags = SELINUX_RESTORECON_RECURSE |
+			 SELINUX_RESTORECON_IGNORE_MOUNTS |
+			 SELINUX_RESTORECON_SET_SPECFILE_CTX;
+	unsigned xattr_flags = SELINUX_RESTORECON_XATTR_RECURSE |
+			       SELINUX_RESTORECON_XATTR_IGNORE_MOUNTS;
+	struct dir_xattr **xattr_list, *xattr, *next;
+	struct selabel_handle *h;
+	unsigned before, matches;
+	int fd;
+
+	assert(mkdtemp(tmp));
+	snprintf(image, sizeof(image), "%s/image", tmp);
+	snprintf(srv, sizeof(srv), "%s/image/srv", tmp);
+	snprintf(file, sizeof(file), "%s/image/srv/file", tmp);
+	snprintf(outside, sizeof(outside), "%s/o", tmp);
+	snprintf(fc, sizeof(fc), "%s/file_contexts", tmp);
+	assert(mkdir(image, 0700) == 0 && mkdir(srv, 0700) == 0);
+	assert(mkdir(outside, 0700) == 0);
+	fd = open(file, O_CREAT | O_EXCL | O_WRONLY, 0600);
+	assert(fd >= 0 && close(fd) == 0);
+	assert(selinux_restorecon_set_alt_rootpath(image) == 0);
+
+	/* Labels and digests are those of the paths below the alt root. */
+	h = set_spec(fc, "old_t");
+	assert(selinux_restorecon_parallel(image, flags, threads) == 0);
+	assert(has_label(image, ":default_t:"));
+	assert(has_label(srv, ":old_t:") && has_label(file, ":old_t:"));
+	assert(has_digest(h, image, "/") && has_digest(h, srv, "/srv"));
+
+	/* An unchanged specification still skips the tree ... */
+	before = lookups;
+	assert(selinux_restorecon_parallel(image, flags, threads) == 0);
+	assert(lookups == before);
+
+	/* ... and selinux_restorecon_xattr(3) agrees on the digests. */
+	xattr_list = NULL;
+	assert(selinux_restorecon_xattr(image, xattr_flags, &xattr_list) == 0);
+	assert(xattr_list);
+	matches = 0;
+	for (xattr = *xattr_list; xattr; xattr = next) {
+		next = xattr->next;
+		assert(!strcmp(xattr->directory, image) ||
+		       !strcmp(xattr->directory, srv));
+		assert(xattr->result == MATCH);
+		matches++;
+		free(xattr->directory);
+		free(xattr->digest);
+		free(xattr);
+	}
+	assert(matches == 2);
+
+	/* A changed entry below the alt root must relabel the tree. */
+	h = set_spec(fc, "new_t");
+	assert(selinux_restorecon_parallel(image, flags, threads) == 0);
+	assert(has_label(image, ":default_t:"));
+	assert(has_label(srv, ":new_t:") && has_label(file, ":new_t:"));
+	assert(has_digest(h, image, "/") && has_digest(h, srv, "/srv"));
+
+	/* A directory outside of the alt root is rejected without a digest. */
+	assert(selinux_restorecon_parallel(outside, flags, threads) == -1);
+	assert(!find_entry(path_ino(outside, false), false));
+	xattr_list = NULL;
+	errno = 0;
+	assert(selinux_restorecon_xattr(outside, xattr_flags, &xattr_list) ==
+	       -1);
+	assert(errno == EINVAL && !xattr_list);
+
+	selinux_restorecon_set_sehandle(NULL);
+	assert(unlink(file) == 0 && rmdir(srv) == 0 && rmdir(image) == 0);
+	assert(rmdir(outside) == 0 && unlink(fc) == 0 && rmdir(tmp) == 0);
+}
+
+int main(void)
+{
+	const size_t threads[] = { 1, 2, 8 };
+	unsigned cases = 0;
+	for (unsigned t = 0; t < sizeof(threads) / sizeof(threads[0]); t++) {
+		pid_t pid;
+		int status;
+		fflush(NULL);
+		pid = fork();
+		assert(pid >= 0);
+		if (!pid) {
+			alarm(20);
+			run(threads[t]);
+			_exit(0);
+		}
+		assert(waitpid(pid, &status, 0) == pid);
+		assert(WIFEXITED(status) && WEXITSTATUS(status) == 0);
+		cases++;
+	}
+	printf("restorecon-alt-rootpath: %u cases passed\n", cases);
+	return 0;
+}
-- 
2.56.1

