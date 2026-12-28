Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.222.180
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798492054;
	b=MF0F0/ErVomuVmbK6xODkTD7tEll/X65c7xg853igQ3TpGe8wPfv9SbpcYBk4grL10V9
	 0jSotZaqKBfJUmePVbb2C/xnj5LFy9WfJDbaCQU2nQN+M20Zan6zKonWh2EqWU7Wxl+we
	 pYKW0igzPyedK7/WnYvAZmPFpwQnOfUO59xAWHntAw9NqXMOeug51lusrmOsp8MJL2uMu
	 FOFNUCR2pP3i2VRjWjY/p6XkfVlId8pGYDCb0B7DAA+BGBnrThGmjhHPpzKwcNdSzoLd6
	 8WoY4SHcCx5Ugrp+/7ml6EVl84KtI1ApF7sAPP7HGyH5Kw2pUQI7VU9+o024Ao+LpcQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798492054;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=4hN9IBPVX1KUvk7+Hbm+FXxyRw+E+0vgT2dBDWuljoQ=;
	b=AGI4cXsLHtH/OGRSr3wIpyvZ2sJkJpJEl7Mbh1Xc/IH1A2IFXNtnXET9TskiUKBuNpA0
	 YjhIVUHTONWHqjp46bG9QVlHpVhw+EACDtiXIekekKTzsA89oxxAm7wKxkwfe3qts6uUY
	 K/5teNexDYdV/sAS0BU+x2dz3kjYcnr59glbgJRrj/8ny8ulgT5Eh6FBccqd9Pub0lifI
	 ZTMiMfwGwHWu3E9dyAVVEK25Y72z5/gxnol7uszPUI/PTtPOOW61NS/oRYblXO4R8keDs
	 AfOGulFrfLD/JGGUGf70/oEGiuBxc/+D9n8WAZU+Z4ni/F7kZUOBWZ0eo7Vx+/hO/LA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=cYX3yqru;
	arc=none smtp.remote-ip=209.85.222.180
Received: from mail-qk1-f180.google.com (mail-qk1-f180.google.com [209.85.222.180])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 10E4F606A68C
	for <selinux@vger.kernel.org>; Mon, 28 Dec 2026 21:07:33 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 10E4F606A68C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=cYX3yqru
Received: by mail-qk1-f180.google.com with SMTP id af79cd13be357-952863b7614so887634685a.2
        for <selinux@vger.kernel.org>; Mon, 28 Dec 2026 13:07:33 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798492053; x=1799096853; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=4hN9IBPVX1KUvk7+Hbm+FXxyRw+E+0vgT2dBDWuljoQ=;
        b=cYX3yqrudcE4nThn9bcKmdp8LFR5XM52hmmAfW8Xv7a116KOA6HYbFvKI/m/AnHZhm
         IWX8nIYESJVOxPzQ8BBGVoPQ0Fvp6PQCE9F2KNh2ZJmeh5vDM0adW/Sj4+CqP47QTDhK
         CUAN/p+9F4HIhCKdQnU4v9LcaCwTRLW0mDsm5iu4Q96CuaEgppew6HzH90hOf2rZV4p/
         Yl8z+b8KBOFWvuZI/xlRI9PgaQzaWqqDGm/P8B5yOViH+ctipWC9us4xDNOxKJJ41UFg
         ObtyIZ8pfqrEjSn54DaYsbMfoUIOa1TdsszTb3RJathPlCg/BfE9C/SamV7CHCt4b/rq
         DDOw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798492053; x=1799096853;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=4hN9IBPVX1KUvk7+Hbm+FXxyRw+E+0vgT2dBDWuljoQ=;
        b=rl/1172T2CUvGQvbQew7lDl1CrRPFH5zFfKqRRKGxpdxnQk5+H58scKulGkeJGBMk/
         MCnoW42LD1uOmzUtHlabIH4TzSg1owzFYU0pzfr1GuIomvOfIXxU/mZQ8AZWqDhNMM7n
         9bqbm/0lFp2yxegtcOxATuzcBBCLI2fhAf3zYdfYoKevXAX8ujkjyd3si06I80VGsrsp
         TRGw5ochR7Y5zbPC2jX2+2jxpLnOUIRe4LTPa8+iR8BGz8HTgzi/aQYvCo78hS3hzxKX
         CH+1Io6oGX4i+bNbnvOPtLdWPzBaN7oDRQkCtQrcYIr1T5b5A1nV6AkG8bL/LIfFlIYm
         ubHg==
X-Gm-Message-State: AB4q+uGkBEMToAbfdterax9WvCKID2EFpNHyyH5Twekgb1vKYgyacwDF
	0CetMtKaWNRZcgC2NOXmbM8/kRMRQ3AWxnzF6yQqKKUFfFXDqyANzVK5lifhFRwo
X-Gm-Gg: AZFdTZfIS6E24eafkPOYqavw3Ox4jNmVUoIdY1ueflccTb3dVHXbminzvaDC6t7E3Ua
	+1gwmgMfjMebET0vvwHmaQsWZIBPnDDJzf+9luNzk9XRvClek/okD//b45D3YI+6+bgIbjSA8H1
	tBGkSlVDiYp/8qHWbQ82HHbQzERe6NY7gv9elCJ+G1FK/TNz4Vy1puQoo61noXT0H3weB8h2ar3
	bPktEP4euxobj69aJZkgYTAmYPYF7CsKO9hNCxdw0wd10DgFpG41xrFf+/z5VEvPXj0j7iEQPiK
	hMWT0jqyMTozOxDlsWJNwLRaLUk36PRFDUxPnomKRNgQ62AA5FSaQu8y/sNP3IldaSCRnGJHhuO
	lostUfhuCQejmSG4baCQkXNnis+n9rEN+lBmln8a9hONnDFIfKAMIj/XRKJxgjHHPzs5GIQ8JIA
	YP2/py4SdMarZ5/x7oXJE3EMaZZG4mYzxRG2xa++RJi6uWuEIxq5yXeQIIRG3DEg7v0RA+9TTku
	xPG+We79zIkt0nCY2YmOJNSexd4ZcGD8ffd0y++pXTDEUrEW6311zOEBWR8/LxPAsnzO1hx2Uo3
	f9fHAG0/X6FYwImVNbttx21V8pvXHju2ua3CfjfcEsP/lWdBNNvvQ4y/iqrmkmNa9MxS/uyt6Wl
	s127fUKMA7P977NC0pxT66+NH+32zAx33fOhfLUkAS5CQ8c4OPbS1jVoEgmj0e07HDVvV/ILK8y
	XGYj03bfYHUMgGbkXieNG/lc6a+28fBrHfI2LOjIBX9QeCI6EHCK7WMFIbEN5miyGGQhXPd+SPU
	foY9v1B0gbuA2Rm3Q==
X-Received: by 2002:a05:620a:31a3:b0:954:f292:c4a4 with SMTP id af79cd13be357-9562c6cf904mr3874900885a.72.1798492052965;
        Mon, 28 Dec 2026 13:07:32 -0800 (PST)
Received: from fedora (ec2-52-70-167-183.compute-1.amazonaws.com. [52.70.167.183])
        by smtp.gmail.com with ESMTPSA id af79cd13be357-951df9f7de6sm2206175685a.26.2026.12.28.13.07.32
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 28 Dec 2026 13:07:32 -0800 (PST)
From: Stephen Smalley <stephen.smalley.work@gmail.com>
To: selinux@vger.kernel.org
Cc: plautrba@redhat.com,
	omosnacek@gmail.com,
	jason@perfinion.com,
	jwcart2@gmail.com,
	cathy.hu@suse.com,
	Stephen Smalley <stephen.smalley.work@gmail.com>
Subject: [PATCH 039/423] libselinux, restorecond: use the older lookup when openat2() is not permitted
Date: Mon, 28 Dec 2026 15:59:50 -0500
Message-ID: <20261228210648.3758819-39-stephen.smalley.work@gmail.com>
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

Under a seccomp filter that answers openat2() with EPERM, as a list of
allowed system calls that was written before openat2() does, setfiles
and restorecon label nothing and exit with status 255:

    # restorecon -R /srv
    open(/srv) failed: Operation not permitted

safe_open() tries openat2() since commit 3d578b7b730c ("libselinux:
selinux_restorecon: use openat2 if defined") and goes on to open the
path component by component, as it did before, only for ENOSYS and
EINVAL.  The copy of the function in restorecond does the same since
commit 448c264868d2 ("restorecond: use openat2 if defined"), and under
such a filter restorecond watches nothing.

Go on for EPERM as well, in both.  The lookup that follows refuses a
symbolic link in the path like the one with openat2(), and where the
error is not from a filter, it meets what cannot be opened again and
reports it.

Not changed: pin_dir() of seunshare, which falls back to a plain open()
for ENOSYS and EINVAL only.

Reference: ANT-2026-J1PA3Q2A
Fixes: 3d578b7b730c ("libselinux: selinux_restorecon: use openat2 if defined")
Fixes: 448c264868d2 ("restorecond: use openat2 if defined")
Signed-off-by: Stephen Smalley <stephen.smalley.work@gmail.com>
---
 libselinux/src/selinux_restorecon.c        |   3 +-
 libselinux/tests/.gitignore                |   1 +
 libselinux/tests/Makefile                  |   7 +-
 libselinux/tests/test_restorecon_openat2.c | 157 +++++++++++++++++++++
 restorecond/.gitignore                     |   1 +
 restorecond/Makefile                       |   8 +-
 restorecond/tests/test_watch_openat2.c     | 135 ++++++++++++++++++
 restorecond/watch.c                        |   3 +-
 8 files changed, 310 insertions(+), 5 deletions(-)
 create mode 100644 libselinux/tests/test_restorecon_openat2.c
 create mode 100644 restorecond/tests/test_watch_openat2.c

diff --git a/libselinux/src/selinux_restorecon.c b/libselinux/src/selinux_restorecon.c
index 633d06cd413b..1d2af2e2b09a 100644
--- a/libselinux/src/selinux_restorecon.c
+++ b/libselinux/src/selinux_restorecon.c
@@ -1176,7 +1176,8 @@ static int safe_open(const char *path, struct stat *sb)
 		return nfd;
 	}
 
-	if (errno != ENOSYS && errno != EINVAL)
+	/* A seccomp filter that predates openat2 may deny it with EPERM. */
+	if (errno != ENOSYS && errno != EINVAL && errno != EPERM)
 		return -1;
 #endif
 
diff --git a/libselinux/tests/.gitignore b/libselinux/tests/.gitignore
index 1f04e03ee69a..dc5f2a7b2580 100644
--- a/libselinux/tests/.gitignore
+++ b/libselinux/tests/.gitignore
@@ -34,3 +34,4 @@ test-restorecon-digest
 /test-regex-stems
 /test-label-read-error
 /test-default-lookup-error
+/test-restorecon-openat2
diff --git a/libselinux/tests/Makefile b/libselinux/tests/Makefile
index 4f563804ebb4..008d94411736 100644
--- a/libselinux/tests/Makefile
+++ b/libselinux/tests/Makefile
@@ -26,7 +26,7 @@ test: test-context-level
 test-context-level: test_context_level.c ../src/libselinux.a
 	$(CC) $(CPPFLAGS) $(CFLAGS) $(LDFLAGS) -o $@ $^ -Wl,--wrap=getcon,--wrap=security_check_context,--wrap=context_new,--wrap=context_range_set,--wrap=context_to_str $(PCRE_LDLIBS) -ldl -pthread
 
-test: test-restorecon-digest test-restorecon-errors test-restorecon-errno test-restorecon-exclude test-restorecon-xdev test-label-init-oom test-label-merge test-substitution-hash test-substitution-restorecon test-readable-fallback test-digest-inputs test-load-policy-version test-auxiliary-duplicates test-android-specfiles test-regex-tls test-policy-root-boundary test-match-limit test-avc-lock-failure test-descendant-oom test-regex-context-lifetime test-avc-stale-locks test-check-access-unknown test-regex-context-exit test-precompiled-regex-anchoring test-class-lookup-failure test-restorecon-customizable test-seuser-group-lookup test-none-precedence test-regex-stems test-label-read-error
+test: test-restorecon-digest test-restorecon-errors test-restorecon-errno test-restorecon-exclude test-restorecon-xdev test-label-init-oom test-label-merge test-substitution-hash test-substitution-restorecon test-readable-fallback test-digest-inputs test-load-policy-version test-auxiliary-duplicates test-android-specfiles test-regex-tls test-policy-root-boundary test-match-limit test-avc-lock-failure test-descendant-oom test-regex-context-lifetime test-avc-stale-locks test-check-access-unknown test-regex-context-exit test-precompiled-regex-anchoring test-class-lookup-failure test-restorecon-customizable test-seuser-group-lookup test-none-precedence test-regex-stems test-label-read-error test-restorecon-openat2
 	./test-restorecon-digest
 	./test-restorecon-errors
 	./test-restorecon-errno
@@ -64,6 +64,7 @@ test: test-restorecon-digest test-restorecon-errors test-restorecon-errno test-r
 	./test-regex-stems ../utils/sefcontext_compile
 	./test-label-read-error ../utils/sefcontext_compile
 	./test-default-lookup-error ../utils/sefcontext_compile
+	./test-restorecon-openat2
 
 clean:
 	rm -f test-context-level
@@ -91,6 +92,7 @@ clean:
 	rm -f test-none-precedence
 	rm -f test-regex-stems
 	rm -f test-label-read-error
+	rm -f test-restorecon-openat2
 
 test-restorecon-exclude: test_restorecon_exclude.c ../src/libselinux.a
 	$(CC) $(CPPFLAGS) $(CFLAGS) $(LDFLAGS) -o $@ $^ $(addprefix -Wl$(COMMA)--wrap=,$(EXCLUDE_WRAPS)) $(PCRE_LDLIBS) -ldl -pthread
@@ -192,3 +194,6 @@ test-regex-stems: test_regex_stems.c ../src/libselinux.a
 
 test-label-read-error: test_label_read_error.c ../src/libselinux.a
 	$(CC) $(CPPFLAGS) $(CFLAGS) $(LDFLAGS) -o $@ $^ -Wl,--wrap=getline,--wrap=__getdelim $(PCRE_LDLIBS) -ldl -pthread
+
+test-restorecon-openat2: test_restorecon_openat2.c ../src/libselinux.a
+	$(CC) $(CPPFLAGS) $(CFLAGS) $(LDFLAGS) -o $@ $^ $(addprefix -Wl$(COMMA)--wrap=,$(ERROR_WRAPS)) $(PCRE_LDLIBS) -ldl -pthread
diff --git a/libselinux/tests/test_restorecon_openat2.c b/libselinux/tests/test_restorecon_openat2.c
new file mode 100644
index 000000000000..c74b0bad56dd
--- /dev/null
+++ b/libselinux/tests/test_restorecon_openat2.c
@@ -0,0 +1,157 @@
+/* SPDX-License-Identifier: CC0-1.0 */
+#define _GNU_SOURCE
+#undef NDEBUG
+#include <assert.h>
+#include <errno.h>
+#include <fcntl.h>
+#include <stdbool.h>
+#include <stddef.h>
+#include <stdio.h>
+#include <stdlib.h>
+#include <sys/prctl.h>
+#include <sys/stat.h>
+#include <sys/syscall.h>
+#include <sys/wait.h>
+#include <unistd.h>
+#include <linux/filter.h>
+#include <linux/seccomp.h>
+#include <selinux/label.h>
+#include <selinux/restorecon.h>
+
+#define SKIPPED 77
+
+static unsigned int labeled;
+
+int __wrap_getfilecon_raw(const char *path, char **context);
+int __wrap_lgetfilecon_raw(const char *path, char **context);
+int __wrap_setfilecon_raw(const char *path, const char *context);
+int __wrap_lsetfilecon_raw(const char *path, const char *context);
+
+int __wrap_getfilecon_raw(const char *path, char **context)
+{
+	(void)path;
+	*context = NULL;
+	errno = ENODATA;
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
+	(void)path;
+	(void)context;
+	labeled++;
+	return 0;
+}
+
+int __wrap_lsetfilecon_raw(const char *path, const char *context)
+{
+	return __wrap_setfilecon_raw(path, context);
+}
+
+/* Let openat2(2) fail with @answer; every other system call is allowed. */
+static int filter_openat2(int answer)
+{
+#ifdef __NR_openat2
+	struct sock_filter filter[] = {
+		BPF_STMT(BPF_LD | BPF_W | BPF_ABS,
+			 offsetof(struct seccomp_data, nr)),
+		BPF_JUMP(BPF_JMP | BPF_JEQ | BPF_K, __NR_openat2, 0, 1),
+		BPF_STMT(BPF_RET | BPF_K, SECCOMP_RET_ERRNO | answer),
+		BPF_STMT(BPF_RET | BPF_K, SECCOMP_RET_ALLOW),
+	};
+	struct sock_fprog program = {
+		.len = sizeof(filter) / sizeof(filter[0]),
+		.filter = filter,
+	};
+
+	if (prctl(PR_SET_NO_NEW_PRIVS, 1, 0, 0, 0) < 0)
+		return -1;
+	return prctl(PR_SET_SECCOMP, SECCOMP_MODE_FILTER, &program);
+#else
+	(void)answer;
+	return -1;
+#endif
+}
+
+static void run_case(int answer, bool fallback)
+{
+	char root[] = "/tmp/restorecon-openat2-XXXXXX";
+	char dir[256], file[256], link[256], linked[256], fc[256];
+	unsigned int flags = SELINUX_RESTORECON_RECURSE |
+			     SELINUX_RESTORECON_IGNORE_MOUNTS |
+			     SELINUX_RESTORECON_SET_SPECFILE_CTX;
+
+	alarm(15);
+	if (filter_openat2(answer) < 0)
+		_exit(SKIPPED);
+
+	assert(mkdtemp(root));
+	assert(snprintf(dir, sizeof(dir), "%s/dir", root) > 0);
+	assert(snprintf(file, sizeof(file), "%s/dir/file", root) > 0);
+	assert(snprintf(link, sizeof(link), "%s/link", root) > 0);
+	assert(snprintf(linked, sizeof(linked), "%s/link/file", root) > 0);
+	assert(snprintf(fc, sizeof(fc), "%s.fc", root) > 0);
+	assert(mkdir(dir, 0700) == 0 && symlink("dir", link) == 0);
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
+	if (fallback) {
+		assert(selinux_restorecon(dir, flags) == 0);
+		assert(labeled == 2);
+		/* The older lookup refuses an intermediate symlink as well. */
+		assert(selinux_restorecon(linked, flags) == -1);
+		assert(errno == ELOOP && labeled == 2);
+	} else {
+		assert(selinux_restorecon(dir, flags) == -1);
+		assert(errno == answer && labeled == 0);
+	}
+
+	assert(unlink(file) == 0 && unlink(link) == 0 && unlink(fc) == 0);
+	assert(rmdir(dir) == 0 && rmdir(root) == 0);
+	selinux_restorecon_set_sehandle(NULL);
+}
+
+int main(void)
+{
+	const struct {
+		int answer;
+		bool fallback;
+	} cases[] = {
+		{ ENOSYS, true },  { EINVAL, true }, { EPERM, true },
+		{ EACCES, false }, { ELOOP, false },
+	};
+	size_t i;
+
+	for (i = 0; i < sizeof(cases) / sizeof(cases[0]); i++) {
+		pid_t pid = fork();
+		int status;
+		assert(pid >= 0);
+		if (!pid) {
+			run_case(cases[i].answer, cases[i].fallback);
+			_exit(0);
+		}
+		assert(waitpid(pid, &status, 0) == pid);
+		assert(WIFEXITED(status));
+		if (WEXITSTATUS(status) == SKIPPED) {
+			printf("Restorecon openat2: skipped, seccomp cannot filter openat2 here.\n");
+			return 0;
+		}
+		assert(WEXITSTATUS(status) == 0);
+	}
+	printf("Restorecon openat2: %zu cases passed.\n", i);
+	return 0;
+}
diff --git a/restorecond/.gitignore b/restorecond/.gitignore
index f1284291f5f1..6fa052e0d921 100644
--- a/restorecond/.gitignore
+++ b/restorecond/.gitignore
@@ -1 +1,2 @@
 restorecond
+tests/test_watch_openat2
diff --git a/restorecond/Makefile b/restorecond/Makefile
index 5e0bd2ecf761..bf3643dda373 100644
--- a/restorecond/Makefile
+++ b/restorecond/Makefile
@@ -57,6 +57,10 @@ relabel: install
 	/sbin/restorecon $(DESTDIR)$(SBINDIR)/restorecond 
 
 clean:
-	-rm -f restorecond *.o *~
+	-rm -f restorecond *.o *~ tests/test_watch_openat2
 
-test:
+tests/test_watch_openat2: tests/test_watch_openat2.c watch.o stringslist.o utmpwatcher.o restorecond.h
+	$(CC) $(CPPFLAGS) $(CFLAGS) $(LDFLAGS) -o $@ $< watch.o stringslist.o utmpwatcher.o $(LDLIBS)
+
+test: tests/test_watch_openat2
+	./tests/test_watch_openat2
diff --git a/restorecond/tests/test_watch_openat2.c b/restorecond/tests/test_watch_openat2.c
new file mode 100644
index 000000000000..f3bb178be30b
--- /dev/null
+++ b/restorecond/tests/test_watch_openat2.c
@@ -0,0 +1,135 @@
+/* SPDX-License-Identifier: CC0-1.0 */
+#define _GNU_SOURCE
+#undef NDEBUG
+#include <assert.h>
+#include <errno.h>
+#include <fcntl.h>
+#include <stdbool.h>
+#include <stddef.h>
+#include <sys/inotify.h>
+#include <sys/prctl.h>
+#include <sys/syscall.h>
+#include <sys/wait.h>
+#include <unistd.h>
+#include <linux/filter.h>
+#include <linux/seccomp.h>
+#include "../restore.h"
+#include "../restorecond.h"
+
+#define SKIPPED 77
+
+int debug_mode;
+const char *homedir;
+volatile sig_atomic_t terminate;
+int master_wd = -1;
+int run_as_user = 1;
+struct restore_opts r_opts;
+
+static unsigned int relabeled;
+
+void exitApp(const char *msg)
+{
+	perror(msg);
+	abort();
+}
+
+int selinux_restorecon(const char *pathname, unsigned int restorecon_flags)
+{
+	(void)pathname;
+	(void)restorecon_flags;
+	relabeled++;
+	return 0;
+}
+
+/* Let openat2(2) fail with @answer; every other system call is allowed. */
+static int filter_openat2(int answer)
+{
+#ifdef __NR_openat2
+	struct sock_filter filter[] = {
+		BPF_STMT(BPF_LD | BPF_W | BPF_ABS,
+			 offsetof(struct seccomp_data, nr)),
+		BPF_JUMP(BPF_JMP | BPF_JEQ | BPF_K, __NR_openat2, 0, 1),
+		BPF_STMT(BPF_RET | BPF_K, SECCOMP_RET_ERRNO | answer),
+		BPF_STMT(BPF_RET | BPF_K, SECCOMP_RET_ALLOW),
+	};
+	struct sock_fprog program = {
+		.len = sizeof(filter) / sizeof(filter[0]),
+		.filter = filter,
+	};
+
+	if (prctl(PR_SET_NO_NEW_PRIVS, 1, 0, 0, 0) < 0)
+		return -1;
+	return prctl(PR_SET_SECCOMP, SECCOMP_MODE_FILTER, &program);
+#else
+	(void)answer;
+	return -1;
+#endif
+}
+
+static void run_case(int answer, bool fallback)
+{
+	char root[] = "/tmp/restorecond-openat2-XXXXXX";
+	char dir[256], file[256], link[256], direct[256], linked[256];
+
+	alarm(15);
+	if (filter_openat2(answer) < 0)
+		_exit(SKIPPED);
+
+	assert(mkdtemp(root));
+	assert(snprintf(dir, sizeof(dir), "%s/dir", root) > 0);
+	assert(snprintf(file, sizeof(file), "%s/dir/file", root) > 0);
+	assert(snprintf(link, sizeof(link), "%s/link", root) > 0);
+	assert(snprintf(direct, sizeof(direct), "%s/dir/f*", root) > 0);
+	assert(snprintf(linked, sizeof(linked), "%s/link/dir/f*", root) > 0);
+	assert(mkdir(dir, 0700) == 0 && symlink(".", link) == 0);
+	int fd = open(file, O_CREAT | O_EXCL | O_WRONLY, 0600);
+	assert(fd >= 0 && close(fd) == 0);
+	fd = inotify_init();
+	assert(fd >= 0);
+
+	/* A symlink in the middle of the path is refused either way. */
+	watch_list_add(fd, linked);
+	assert(watch_list_isempty() && relabeled == 0);
+
+	watch_list_add(fd, direct);
+	if (fallback)
+		assert(!watch_list_isempty() && relabeled == 1);
+	else
+		assert(watch_list_isempty() && relabeled == 0);
+
+	watch_list_free(fd);
+	assert(close(fd) == 0);
+	assert(unlink(file) == 0 && unlink(link) == 0);
+	assert(rmdir(dir) == 0 && rmdir(root) == 0);
+}
+
+int main(void)
+{
+	const struct {
+		int answer;
+		bool fallback;
+	} cases[] = {
+		{ ENOSYS, true },  { EINVAL, true }, { EPERM, true },
+		{ EACCES, false }, { ELOOP, false },
+	};
+	size_t i;
+
+	for (i = 0; i < sizeof(cases) / sizeof(cases[0]); i++) {
+		pid_t pid = fork();
+		int status;
+		assert(pid >= 0);
+		if (!pid) {
+			run_case(cases[i].answer, cases[i].fallback);
+			_exit(0);
+		}
+		assert(waitpid(pid, &status, 0) == pid);
+		assert(WIFEXITED(status));
+		if (WEXITSTATUS(status) == SKIPPED) {
+			printf("Watch openat2: skipped, seccomp cannot filter openat2 here.\n");
+			return 0;
+		}
+		assert(WEXITSTATUS(status) == 0);
+	}
+	printf("Watch openat2: %zu cases passed.\n", i);
+	return 0;
+}
diff --git a/restorecond/watch.c b/restorecond/watch.c
index 0324b737e962..f8a7bc5b6702 100644
--- a/restorecond/watch.c
+++ b/restorecond/watch.c
@@ -91,7 +91,8 @@ static int safe_open(const char *path, struct stat *sb)
 		return nfd;
 	}
 
-	if (errno != ENOSYS && errno != EINVAL)
+	/* A seccomp filter that predates openat2 may deny it with EPERM. */
+	if (errno != ENOSYS && errno != EINVAL && errno != EPERM)
 		return -1;
 #endif
 
-- 
2.56.1

