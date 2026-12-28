Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.222.173
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798492069;
	b=vvVrAMmZv2rEnljWHdE7TUPRsVzoqhZaMAK6M06hG+u6bKt+avVVCi7Ss7o/NsPnT+9z
	 RkQz7PBLDFafFMwMGC3faJU3Gl5ht4ha/L9D1HDv+bEvFP5vAb87wuzm0ktfsO30J7UJh
	 uC0+o4X+SiZ/q4I6GEWkjwMUSZ/hcXtMfHLBMLkrQ7xgklrerbdQcFnyxz/lEM98ruywA
	 6OP2LPOokHcQ1vnBhV275Cz/x7cXVTAwMyaQ3CBFl1e5qRLk3BxNA8xB+fcnlMpIZ28g3
	 CQCj8QmBpEOZKQN2skmKw5Ad29cEqhhAtC9eTJTvoOKJ9omHxOulMP4qUodJ3x/4Wwg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798492069;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=/Wh5FJzuRMu1NS5GJXY8S9LBCXvjDT/n3G3lXRwB9qw=;
	b=15bq0d+uVlKmz2Cb3l9l3wEbFt7v6SB1l2AeoCEGS5I6JvVHfcajpRs20Tao3PXD09f7
	 FaNPYtf7Ra4BVOat4VNv4SeI6+8N7BvHjPa8uJb8hU/zetT29D098ssJqUVAFx8YFd4tq
	 p01p8zfYu+K1nT7Y78oTvd+pOh4oYwHbAEwGrNWES+k6ltTUxbZP9KkOs0FgbY5yXTTEp
	 BfGbT56oPBaF16NGm1V9P9JJj0BAZo1VdAdmUP4vxDUFQrbjw0Kvwti6i8YCX4Sh6fViB
	 Cs5LVyAhz/YAb7kn9ZdWVS5XKH687JGjw+qRcqjnib5dTWojY3JvHdfS1G5a1W2DE0Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=APhK8qC4;
	arc=none smtp.remote-ip=209.85.222.173
Received: from mail-qk1-f173.google.com (mail-qk1-f173.google.com [209.85.222.173])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 82921606A696
	for <selinux@vger.kernel.org>; Mon, 28 Dec 2026 21:07:49 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 82921606A696
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=APhK8qC4
Received: by mail-qk1-f173.google.com with SMTP id af79cd13be357-94b0361b7cfso551593985a.3
        for <selinux@vger.kernel.org>; Mon, 28 Dec 2026 13:07:49 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798492068; x=1799096868; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=/Wh5FJzuRMu1NS5GJXY8S9LBCXvjDT/n3G3lXRwB9qw=;
        b=APhK8qC4i36V0TOo48lWJa2WFikxpOPJ9y433qJFplaWUuviYYE5X34jNLVI+KQrsL
         +tV5+8T4r0iz8QMSztxDHw9f3AwqIOCBz91Iol//qHRP9PP5njV1tMQMc6srCPjrb5tB
         JJddaNymDX4nLd+B39knsCgJXCcbx5N9dDnzh3ZS31emCQqVdufm3odbbWivqFLM0J8f
         DxvpcRbdM5DhIGhq51LR216GWgYHhLg8nPJ6VQsYVMCh+ZRSHRhR77sgPjIO1U/yDRvr
         qAtfs6ThZVZaf4Pyt5SOgF0VG+G3RCjpDjSAtKOidJySVBKckXRLHiFkZTKf/yCOw3UE
         99Zw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798492068; x=1799096868;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=/Wh5FJzuRMu1NS5GJXY8S9LBCXvjDT/n3G3lXRwB9qw=;
        b=BM23m23gmg/1UflQhY9tUKvbyTTRWZrk/bDT4y8dJ0XOUB/Rk+cjQ7wttY9xvdf6Xf
         +WzGaNjD0b6JH5RtLdho4+mCSOBEfIjXruZ2PUBpPbQp7v2ICw2Y0ZfLnyfznm88UkVe
         HyulGBb/d+iAhoClkTMOnx0gUB9i836B5Low15IZCqwuDIy7d5GUeoenOwyQOkXyyHsO
         5j/48cF4jRN4583UD8iFLevMpyFmN1N4JuaNnRg5v4DzIFEkGu0qrTclHlsfTV6b+ni8
         72ksFYXFkcGY7wNWllnIKnLJtkdGuuDBpQPJRxm5yy+ha2wkzx7hEaUXPMsP+sV4hhIv
         s9Rg==
X-Gm-Message-State: AB4q+uHoHCljVlIP/35godSM3qlqNk3eBPr14/ZK11XNBJ0bjWGIkaOi
	ZaIINU+JzuN895fWpesKHOVrD1zyFz1WjaBvCQ8m1T0uLbchI7QqgXkjWMo2I7uK
X-Gm-Gg: AZFdTZcB9dIGU1nJ8gfUnXezoFEK2pzqR1XaEFu6PJ9yMAFdP7GLPCSELi/sXdWJmxQ
	13qfsTh8R2RntMhfL95gWds9k8yvkTx7jekKlKQD8Cys2K7RI47yxuHxpBtsdnwJ9lW1h0uP/To
	+Le40EAoYSnObkREch6wy5S9UpTLK5hepEVgqyUgYuMIUwqUJtZCZY1t9gyUzF1y5JckUsb4EFQ
	1OFuyH/bZzqOn3vyDwyAm1YB8YWdaDxNemKfZEtw1U6RV+epWe9b0huTGJZsL9GBSSS2cR78SDe
	cICnD5lkj5sU20Y5tf3Qe/tfGfkXCWxxJdWkeOrnSaxJaKZMsj5EH4MNKzgFquX26Ojs/mkELfY
	fJh3BlzEKIC7J1ZXev1K07mKlyTF4ReZQwuDIXGiL3RYMW/Svv8J9O498mL8xSovOMnlSKkmqio
	9n4mj4RBX7MXu0Iic3HFNKYUlxSD8oKxEkzvqrWq119fJC5nMRVPBHTeN9jm6hM4LVsWr4XqNKl
	q0mwymaLeH22LN9axpiu2sEb9TLxwIbPN8fybD+JvoPveDcEGqS2qcyhng7ypU5qIKUY1oPWktL
	M7OpsLVcxmYg1JEbUOHR/+tIblxcV+d8/hrFT0QgX1ijBml0L+t9mBY6BVGVLoQMArPu7JhKtyh
	NLmIBYlv8kYCWle75mHRkpdUv46IOmkSGey+0b9DHRjkmk23IiZT5bwkE2OJkwyb6HIKbcoW7IJ
	Y+vhW4bgeIGk8nSzwoJB4rDQLrhzdrU9YGMeY2ob0NlEXliDW96szFSMv776f7KiM1KpH/
X-Received: by 2002:a05:620a:2a0c:b0:94b:1065:7478 with SMTP id af79cd13be357-9562ad8df8fmr3934179185a.38.1798492068476;
        Mon, 28 Dec 2026 13:07:48 -0800 (PST)
Received: from fedora (ec2-52-70-167-183.compute-1.amazonaws.com. [52.70.167.183])
        by smtp.gmail.com with ESMTPSA id af79cd13be357-951df9f7de6sm2206175685a.26.2026.12.28.13.07.47
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 28 Dec 2026 13:07:48 -0800 (PST)
From: Stephen Smalley <stephen.smalley.work@gmail.com>
To: selinux@vger.kernel.org
Cc: plautrba@redhat.com,
	omosnacek@gmail.com,
	jason@perfinion.com,
	jwcart2@gmail.com,
	cathy.hu@suse.com,
	Stephen Smalley <stephen.smalley.work@gmail.com>
Subject: [PATCH 065/423] libselinux: selinux_restorecon: do not use a /proc that lacks this process
Date: Mon, 28 Dec 2026 16:00:16 -0500
Message-ID: <20261228210648.3758819-65-stephen.smalley.work@gmail.com>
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

setfiles and every other user of selinux_restorecon() label nothing
where /proc is the procfs of a PID namespace that the caller is not
in.  Root is there after entering the mount namespace of a container
alone, or after a chroot to /proc/PID/root:

    # nsenter --mount --target PID setfiles -r tree file_contexts tree
    Could not set context for tree/etc/passwd:  No such file or directory

That is said of each file, and the exit status is 255.  With -i
nothing is said and the status is 0.

The labels are read and set through /proc/self/fd where /proc is a
procfs, and by path where it is not.  Such a /proc is a procfs, but
has no /proc/self.  Whether /proc can be used is also found out once
for the process, at the first call, and a process can have another
root directory at a later one.

Ask for /proc/self/fd itself, and ask at each call of
selinux_restorecon().  The answer is kept with the state of the call,
so that calls in other threads do not change it.

Reference: ANT-2026-21TU75CF
Fixes: 67bc978bfaf9 ("libselinux: restorecon: revisit pinning files to avoid TOCTOU issues")
Signed-off-by: Stephen Smalley <stephen.smalley.work@gmail.com>
---
 libselinux/src/selinux_restorecon.c           |  26 ++-
 libselinux/tests/.gitignore                   |   1 +
 libselinux/tests/Makefile                     |   6 +
 .../tests/test_restorecon_foreign_proc.c      | 156 ++++++++++++++++++
 4 files changed, 180 insertions(+), 9 deletions(-)
 create mode 100644 libselinux/tests/test_restorecon_foreign_proc.c

diff --git a/libselinux/src/selinux_restorecon.c b/libselinux/src/selinux_restorecon.c
index 2a72e5ac4235..d4165ddd0d66 100644
--- a/libselinux/src/selinux_restorecon.c
+++ b/libselinux/src/selinux_restorecon.c
@@ -97,22 +97,29 @@ struct rest_flags {
 	bool count_errors;
 	bool count_relabeled;
 	bool skip_multilink;
+	bool have_proc;
 };
 
-static bool have_proc;
-
+/*
+ * Whether /proc/self/fd names the files that this process has open. A procfs
+ * alone does not say so: the one of a PID namespace that the caller is not
+ * in, as in the mount namespace of a container that was entered by itself,
+ * has no /proc/self. The answer is for one call: the caller can have another
+ * root directory or mount namespace at the next.
+ */
 static bool probe_proc(void)
 {
 	struct statfs sb;
 
-	if (statfs("/proc", &sb) < 0)
+	if (statfs("/proc/self/fd", &sb) < 0)
 		return false;
 	if (sb.f_type != PROC_SUPER_MAGIC)
 		return false;
 	return true;
 }
 
-static int fd_path_getfilecon(int fd, const char *pathname, char **con)
+static int fd_path_getfilecon(int fd, const char *pathname, char **con,
+			      bool have_proc)
 {
 	char proc_path[32];
 	int rc;
@@ -128,7 +135,8 @@ static int fd_path_getfilecon(int fd, const char *pathname, char **con)
 	return lgetfilecon_raw(pathname, con);
 }
 
-static int fd_path_setfilecon(int fd, const char *pathname, char *con)
+static int fd_path_setfilecon(int fd, const char *pathname, char *con,
+			      bool have_proc)
 {
 	char proc_path[32];
 	int rc;
@@ -156,8 +164,6 @@ static void restorecon_init(void)
 	efile_count = 0;
 	if (!ignore_mounts)
 		efile_count = exclude_non_seclabel_mounts();
-
-	have_proc = probe_proc();
 }
 
 static pthread_once_t fc_once = PTHREAD_ONCE_INIT;
@@ -827,7 +833,7 @@ static int restorecon_sb(int fd, const char *pathname, const struct stat *sb,
 		selinux_log(SELINUX_INFO, "%s matched by %s\n", pathname,
 			    newcon);
 
-	if (fd_path_getfilecon(fd, pathname, &curcon) < 0) {
+	if (fd_path_getfilecon(fd, pathname, &curcon, flags->have_proc) < 0) {
 		/* Ignore files removed during relabeling if ignore_noent is set */
 		if (flags->ignore_noent && errno == ENOENT)
 			goto out;
@@ -871,7 +877,8 @@ static int restorecon_sb(int fd, const char *pathname, const struct stat *sb,
 		}
 
 		if (!flags->nochange) {
-			if (fd_path_setfilecon(fd, pathname, newcon) < 0) {
+			if (fd_path_setfilecon(fd, pathname, newcon,
+					       flags->have_proc) < 0) {
 				/* Ignore files removed during relabeling if ignore_noent is set */
 				if (flags->ignore_noent && errno == ENOENT) {
 					goto out;
@@ -1659,6 +1666,7 @@ static int selinux_restorecon_common(const char *pathname_orig,
 		(restorecon_flags & SELINUX_RESTORECON_IGNORE_NOENTRY) ? true :
 									 false;
 	state.flags.warnonnomatch = true;
+	state.flags.have_proc = probe_proc();
 	state.flags.conflicterror =
 		(restorecon_flags & SELINUX_RESTORECON_CONFLICT_ERROR) ? true :
 									 false;
diff --git a/libselinux/tests/.gitignore b/libselinux/tests/.gitignore
index 4cfd89f9247d..cf7e6426b4da 100644
--- a/libselinux/tests/.gitignore
+++ b/libselinux/tests/.gitignore
@@ -38,3 +38,4 @@ test-restorecon-digest
 /test-restorecon-openat2
 /test-mutex-init-missing
 /test-digest-none
+/test-restorecon-foreign-proc
diff --git a/libselinux/tests/Makefile b/libselinux/tests/Makefile
index 89e8802e4e64..bfd22ac53184 100644
--- a/libselinux/tests/Makefile
+++ b/libselinux/tests/Makefile
@@ -68,6 +68,7 @@ test: test-restorecon-digest test-restorecon-errors test-restorecon-errno test-r
 	./test-restorecon-openat2
 	./test-mutex-init-missing
 	./test-digest-none
+	./test-restorecon-foreign-proc
 
 clean:
 	rm -f test-context-level
@@ -99,6 +100,7 @@ clean:
 	rm -f test-restorecon-openat2
 	rm -f test-mutex-init-missing
 	rm -f test-digest-none
+	rm -f test-restorecon-foreign-proc
 
 test-restorecon-exclude: test_restorecon_exclude.c ../src/libselinux.a
 	$(CC) $(CPPFLAGS) $(CFLAGS) $(LDFLAGS) -o $@ $^ $(addprefix -Wl$(COMMA)--wrap=,$(EXCLUDE_WRAPS)) $(PCRE_LDLIBS) -ldl -pthread
@@ -214,3 +216,7 @@ test-mutex-init-missing: test_mutex_init_missing.c ../src/libselinux.a
 test: test-digest-none
 test-digest-none: test_digest_none.c ../src/libselinux.a
 	$(CC) $(CPPFLAGS) $(CFLAGS) $(LDFLAGS) -o $@ $^ -Wl,--wrap=getfilecon_raw,--wrap=setfilecon_raw,--wrap=getxattr,--wrap=fsetxattr,--wrap=fremovexattr,--wrap=fstatfs,--wrap=fstatfs64 $(PCRE_LDLIBS) -ldl -pthread
+
+test: test-restorecon-foreign-proc
+test-restorecon-foreign-proc: test_restorecon_foreign_proc.c ../src/libselinux.a
+	$(CC) $(CPPFLAGS) $(CFLAGS) $(LDFLAGS) -o $@ $^ $(addprefix -Wl$(COMMA)--wrap=,$(ERROR_WRAPS) statfs statfs64) $(PCRE_LDLIBS) -ldl -pthread
diff --git a/libselinux/tests/test_restorecon_foreign_proc.c b/libselinux/tests/test_restorecon_foreign_proc.c
new file mode 100644
index 000000000000..244fecb88136
--- /dev/null
+++ b/libselinux/tests/test_restorecon_foreign_proc.c
@@ -0,0 +1,156 @@
+/* SPDX-License-Identifier: CC0-1.0 */
+#define _GNU_SOURCE
+#undef NDEBUG
+#include <assert.h>
+#include <errno.h>
+#include <fcntl.h>
+#include <stdbool.h>
+#include <stdio.h>
+#include <stdlib.h>
+#include <string.h>
+#include <sys/vfs.h>
+#include <sys/wait.h>
+#include <unistd.h>
+#include <linux/magic.h>
+#include <selinux/label.h>
+#include <selinux/restorecon.h>
+
+/* The /proc that the wrappers below present to the library. */
+enum proc_kind {
+	OWN_PROC, /* a procfs that has the calling process in it */
+	FOREIGN_PROC, /* a procfs of a PID namespace the caller is not in */
+	NO_PROC, /* something other than a procfs */
+	PROC_KINDS
+};
+
+static enum proc_kind proc_kind;
+static unsigned int labeled_by_fd, labeled_by_path;
+
+static bool missing(const char *path)
+{
+	if (proc_kind == OWN_PROC || strncmp(path, "/proc/self", 10) != 0)
+		return false;
+	errno = ENOENT;
+	return true;
+}
+
+#define WRAP_STATFS(name, type)                          \
+	int __real_##name(const char *path, type *buf);  \
+	int __wrap_##name(const char *path, type *buf);  \
+	int __wrap_##name(const char *path, type *buf)   \
+	{                                                \
+		if (strncmp(path, "/proc", 5) != 0)      \
+			return __real_##name(path, buf); \
+		if (missing(path))                       \
+			return -1;                       \
+		memset(buf, 0, sizeof(*buf));            \
+		if (proc_kind != NO_PROC)                \
+			buf->f_type = PROC_SUPER_MAGIC;  \
+		return 0;                                \
+	}
+WRAP_STATFS(statfs, struct statfs)
+WRAP_STATFS(statfs64, struct statfs64)
+
+int __wrap_getfilecon_raw(const char *path, char **context);
+int __wrap_lgetfilecon_raw(const char *path, char **context);
+int __wrap_setfilecon_raw(const char *path, const char *context);
+int __wrap_lsetfilecon_raw(const char *path, const char *context);
+
+int __wrap_getfilecon_raw(const char *path, char **context)
+{
+	*context = NULL;
+	if (!missing(path))
+		errno = ENODATA;
+	return -1;
+}
+
+int __wrap_lgetfilecon_raw(const char *path, char **context)
+{
+	return __wrap_getfilecon_raw(path, context);
+}
+
+int __wrap_setfilecon_raw(const char *path, const char *context)
+{
+	(void)context;
+	if (missing(path))
+		return -1;
+	__atomic_add_fetch(&labeled_by_fd, 1, __ATOMIC_RELAXED);
+	return 0;
+}
+
+int __wrap_lsetfilecon_raw(const char *path, const char *context)
+{
+	(void)path;
+	(void)context;
+	__atomic_add_fetch(&labeled_by_path, 1, __ATOMIC_RELAXED);
+	return 0;
+}
+
+/*
+ * Relabel a tree with the /proc of @before, then with the one of @kind: a
+ * process can have another root directory at its second call.
+ */
+static void run_case(enum proc_kind before, enum proc_kind kind,
+		     unsigned int mode, size_t threads)
+{
+	char root[] = "/tmp/restorecon-foreign-proc-XXXXXX";
+	char file[256], fc[256];
+
+	alarm(15);
+	assert(mkdtemp(root));
+	assert(snprintf(file, sizeof(file), "%s/child", root) > 0);
+	assert(snprintf(fc, sizeof(fc), "%s.fc", root) > 0);
+	int fd = open(file, O_CREAT | O_EXCL | O_WRONLY, 0600);
+	assert(fd >= 0 && close(fd) == 0);
+	FILE *fp = fopen(fc, "w");
+	assert(fp);
+	assert(fprintf(fp, "%s(/.*)? system_u:object_r:test_t:s0\n", root) > 0);
+	assert(fclose(fp) == 0);
+	struct selinux_opt option = { SELABEL_OPT_PATH, fc };
+	struct selabel_handle *handle =
+		selabel_open(SELABEL_CTX_FILE, &option, 1);
+	assert(handle);
+	selinux_restorecon_set_sehandle(handle);
+
+	unsigned int flags = SELINUX_RESTORECON_RECURSE |
+			     SELINUX_RESTORECON_IGNORE_MOUNTS | mode;
+	proc_kind = before;
+	assert(selinux_restorecon_parallel(root, flags, threads) == 0);
+	labeled_by_fd = 0;
+	labeled_by_path = 0;
+	proc_kind = kind;
+	int rc = selinux_restorecon_parallel(root, flags, threads);
+	assert(unlink(file) == 0 && rmdir(root) == 0 && unlink(fc) == 0);
+	assert(rc == 0);
+	/* Only a /proc/self/fd that resolves may be used to reach an object. */
+	assert(labeled_by_fd == (kind == OWN_PROC ? 2 : 0));
+	assert(labeled_by_path == (kind == OWN_PROC ? 0 : 2));
+	selinux_restorecon_set_sehandle(NULL);
+}
+
+int main(void)
+{
+	const size_t threads[] = { 1, 2, 8 };
+	const unsigned int modes[] = { 0, SELINUX_RESTORECON_IGNORE_NOENTRY };
+	unsigned int cases = 0;
+
+	for (int before = 0; before < PROC_KINDS; before++)
+		for (int kind = 0; kind < PROC_KINDS; kind++)
+			for (size_t m = 0; m < 2; m++)
+				for (size_t t = 0; t < 3; t++) {
+					pid_t pid = fork();
+					int status;
+					assert(pid >= 0);
+					if (!pid) {
+						run_case(before, kind, modes[m],
+							 threads[t]);
+						_exit(0);
+					}
+					assert(waitpid(pid, &status, 0) == pid);
+					assert(WIFEXITED(status) &&
+					       WEXITSTATUS(status) == 0);
+					cases++;
+				}
+	printf("Restorecon with a foreign /proc: %u cases passed.\n", cases);
+	return 0;
+}
-- 
2.56.1

