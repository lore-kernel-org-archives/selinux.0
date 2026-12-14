Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797262855;
	b=ren1MroVT+B7Gg2w3VecZNKi0fvxSfe89SYIi+4Ian0ewCwCSDKR1JSr2HH3rWCmZxue
	 edkgmReHCg1XmewHyA7m8+6HQdMs4g3xg/U28s/BbIerhK6aMleTrwmNMh8TkcwEtznnk
	 UHbRDcKrqkJUM5TZHrYhjeOqZ3sB7P7QGCOJuz1dmX2pezyFYS/HNewEovt53bWyoKT9K
	 IKDjTjXiulMOYtIBjBFv7jBSh9mqqd6pFFMBgX5hA7M0LgR8FcVVE72ICiG9kIoRT4A69
	 4VrAc4eMFY6OH0CPxfzWAEmR9F+615uei+gsCRqjAq2/pX5qrLDDl2duLcoNM59DjHg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797262855;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Subject:Date:
	 Message-ID:Content-Type:Content-Transfer-Encoding:MIME-Version;
	bh=bRkgLYn76PqYYyTLXgcnqX8mVTQfvoEWdE947Nc2npI=;
	b=2SFOe0CpfOl8+YW6gmJkqxKME0G9r47dKGnRTzg/w5rG4wekDquNgcJB3mEOJBGBVicA
	 kxvbmdUKljLKhETQheSr7MSPzQ8wwHOEdSVpEIbff61P8bkxstR2fqzPk/e7V+nsXOb4O
	 xE4Kyj0kX/LX7WAjAjZSlv4hqcUr8/k0BY2Mxn5lx7Gqe2G9CKoGm+M7Xs7ClQxZrsUQ2
	 ZHQITOjb1S+4bRgqQOAv9dK8cp2zjElNoZd8OIeeo9hcgf6O45GxEHCfsw8CrqFgdnwxB
	 8QNQL9Txe5sMiY9tJfzGy9JnQBfjwBLttbrnwM/aRHZHfPdFcojZ05jWCVbry7Z0qJg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=T32TBYZv;
	arc=none smtp.remote-ip=209.85.221.52
Received: from mail-wr1-f52.google.com (mail-wr1-f52.google.com [209.85.221.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8FBA9606A327
	for <selinux@vger.kernel.org>; Mon, 14 Dec 2026 15:40:54 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8FBA9606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=T32TBYZv
Received: by mail-wr1-f52.google.com with SMTP id ffacd0b85a97d-4acb44dcd7bso2607649f8f.0
        for <selinux@vger.kernel.org>; Mon, 14 Dec 2026 07:40:54 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797262853; x=1797867653; darn=vger.kernel.org;
        h=mime-version:content-transfer-encoding:content-type:message-id:date
         :subject:to:from:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=bRkgLYn76PqYYyTLXgcnqX8mVTQfvoEWdE947Nc2npI=;
        b=T32TBYZvzDqg3Vn1FdUv4mHRxXKrsJmk0clC/WtZy66xw2EI7JMlGTZib1Ae+gF9cr
         FKWh5qJc39Nwhl8QPiuH5+ZKvx6kptpvjSKa7YiZluaWyA9/x4Qgv233uj+lwdwpkKM5
         /8XoDdQH4U6wQAiLQcqesCq7uQu5lmgw5TBWyxLOP+vjLWgicJS5hbFiqazDhTJ3j+ku
         3gLbojJg9hihwAomLhiRmT1qJdShVxus+sW+K8v8EEYMYTLCQYqDsX0D3jkXtMzn36Ra
         tSFI46ja6PtU15GtmgOiSxFnTJ5K59idL5c05sGeDJDVQsAFybtt1apErDw844NiAUF+
         /O/g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797262853; x=1797867653;
        h=mime-version:content-transfer-encoding:content-type:message-id:date
         :subject:to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=bRkgLYn76PqYYyTLXgcnqX8mVTQfvoEWdE947Nc2npI=;
        b=YUdkIgmoG/GtKgy8MSp4PdLhMKjunr56iWKKfIcfxmnO+gOV5yJ9R+czQkC3yhCS6J
         Mq8wcM1aYGZjW7GBhQNSBPWP8HSfMI5kaaNx8rQ1VuoA5LSWZ1WjtBI3TgXlNCsKLk5O
         HHnXzpLPZVVRCXkl9wXYFoDJA6aLk+l4ENPYHcU9PWyEZide2aNYV5Y9iSHMLC1kPzAj
         eo9fyL9Jm7QbaqcGZ5fzQ0e0PMgvDNL5TLW371GBczX5BasBUAerk0AjESWHm9BMm0u4
         qn0t5YA4IpLINvU9B/OqfOGgB39i117U00SOkWbEpKNhldTn+5hTc71FB4Uq2wt7AtLR
         4FNQ==
X-Gm-Message-State: AB4q+uHjghsLt+Mmxymr+fQPk+37OdzduVFn68RfcuZmWmnIAPrZteF/
	/ssTQFwkg9Nag3O8YfSDKnhWHpKJWgtsEFXB7dnugWSe+DjtbSDCFccFt2qrlWtwKr4=
X-Gm-Gg: AZFdTZf4VJ8HRH/Xlsrug6t9JjQkOKK/eUhXLoq2OXBVrnvjwF7UllnR0w1bWdmwzpf
	6/V71wYbQsgTbfgeZbUrFmmFP205AXhKyNZ2sY+7+1Ek1LmA6CReodVklOb+6OaoVCkHrttH9rv
	Od+XCi/kJCAECK8PJGGyDKB6bg5TijjmWa809vHzvmQMX8I1Bg1NfkvWNfqiHSymQSwCWXjUZJC
	7OPed7V8c6PkG1tSkUP2dB2sRa2Apm4wYz/su3u+52kE6toeHowEvYZQQsCN+QaPVEgBionXLZG
	awnm9jjvWAUAuvOP6gqIWTO0IJwWKItEWTS8Yu2YrL9N1jdiZBzQ8CwKy3oOeeg8J6or1qsNJhs
	Jzppjs8mdbH55IC/zy1fLIbW12+swOkYyZeLBhFOVTERXv4B9633utXgKTYqCqJzT0I+qnvGP1W
	5O5pM3MAHDhUdXSKtO5+8pw9D5sD+5D8/PFKsGCmkWbsMu7gVSneQJB4hT7wetjp5q6+EJ8JEwr
	Qub1EkCktStGs/vpBUkRsvxtz89Y34mL6g7eRfeykwh+oxKRy0CGtZ+JFKn4r+jEPnoacL7Zq51
	l8XCOQOaNoOWQVzlg8nFap352yg5wYR/PfmZco0b6Jsa9I/Eo4qf6/ckycTxhLfRyN1BqzqL+GL
	+om+aOSDM
X-Received: by 2002:a05:6000:430c:b0:492:ac00:b3b7 with SMTP id ffacd0b85a97d-4e5587fe309mr11730756f8f.27.1797262852679;
        Mon, 14 Dec 2026 07:40:52 -0800 (PST)
Received: from ubuntu-testserver01.home (83.29.14.164.ipv4.supernova.orange.pl. [83.29.14.164])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e64cc9ce04sm10043052f8f.40.2026.12.14.07.40.52
        for <selinux@vger.kernel.org>
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 07:40:52 -0800 (PST)
From: Viktor Pashaiev <w.paszajew@gmail.com>
To: selinux@vger.kernel.org
Subject: [PATCH] libselinux: wrap glibc IEEE128 asprintf and time64 fstat
 redirects in tests
Date: Mon, 14 Dec 2026 16:40:51 +0100
Message-ID: <179726285193.1837000.7501490325389337581@gmail.com>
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

On ppc64el (-mabi=ieeelongdouble), glibc redirects asprintf/__asprintf_chk
to __asprintfieee128/__asprintf_chkieee128, bypassing test-label-init-oom.
On 32-bit targets with _TIME_BITS=64 (e.g. armhf), glibc redirects
fstat/fstat64 to __fstat64_time64, bypassing test-restorecon-errno and
test-restorecon-xdev.

Wrap those redirected symbols in tests/Makefile and the corresponding
tests, and call __real___fstat64_time64 in test_restorecon_xdev.c when
time64 redirects are active. Verified on amd64, arm64, armhf, ppc64el,
and s390x.

Signed-off-by: Viktor Pashaiev <w.paszajew@gmail.com>
---
 libselinux/tests/Makefile                |  6 +++---
 libselinux/tests/test_label_init_oom.c   | 23 +++++++++++++++++++++++
 libselinux/tests/test_restorecon_errno.c |  4 ++++
 libselinux/tests/test_restorecon_xdev.c  |  9 ++++++++-
 4 files changed, 38 insertions(+), 4 deletions(-)

diff --git a/libselinux/tests/Makefile b/libselinux/tests/Makefile
index 4f9f918a3..8a101fe73 100644
--- a/libselinux/tests/Makefile
+++ b/libselinux/tests/Makefile
@@ -2,12 +2,12 @@ PCRE_LDLIBS ?= -lpcre2-8
 CFLAGS ?= -O2 -g -Wall -Wextra -Werror
 override CFLAGS += -I../include -I../src -pthread -Wno-deprecated-declarations
 PYTHON ?= python3
-INIT_OOM_WRAPS = asprintf __asprintf_chk strdup calloc free
-XDEV_WRAPS = getfilecon_raw lgetfilecon_raw openat openat64 fstat fstat64
+INIT_OOM_WRAPS = asprintf __asprintf_chk __asprintfieee128 __asprintf_chkieee128 strdup calloc free
+XDEV_WRAPS = getfilecon_raw lgetfilecon_raw openat openat64 fstat fstat64 __fstat64_time64
 EXCLUDE_WRAPS = getfilecon_raw lgetfilecon_raw openat openat64
 WRAPS = getfilecon_raw setfilecon_raw getxattr fsetxattr pthread_cond_wait fstatfs fstatfs64
 ERROR_WRAPS = getfilecon_raw setfilecon_raw lgetfilecon_raw lsetfilecon_raw
-ERRNO_WRAPS = $(ERROR_WRAPS) close closedir fdopendir readdir readdir64 fstatfs fstatfs64 openat openat64 fstat fstat64 reallocarray
+ERRNO_WRAPS = $(ERROR_WRAPS) close closedir fdopendir readdir readdir64 fstatfs fstatfs64 openat openat64 fstat fstat64 __fstat64_time64 reallocarray
 
 test-restorecon-digest: test_restorecon_digest.c ../src/libselinux.a
 	$(CC) $(CFLAGS) $(LDFLAGS) -o $@ $^ $(addprefix -Wl$(COMMA)--wrap=,$(WRAPS)) $(PCRE_LDLIBS) -ldl -pthread
diff --git a/libselinux/tests/test_label_init_oom.c b/libselinux/tests/test_label_init_oom.c
index 3cac58c9f..b1beda74b 100644
--- a/libselinux/tests/test_label_init_oom.c
+++ b/libselinux/tests/test_label_init_oom.c
@@ -113,6 +113,29 @@ int __wrap___asprintf_chk(char **out, int flag, const char *format, ...)
 	return rc;
 }
 
+int __wrap___asprintfieee128(char **out, const char *format, ...)
+	__attribute__((format(printf, 2, 3)));
+int __wrap___asprintfieee128(char **out, const char *format, ...)
+{
+	va_list args;
+	va_start(args, format);
+	int rc = allocate_path(out, format, args);
+	va_end(args);
+	return rc;
+}
+
+int __wrap___asprintf_chkieee128(char **out, int flag, const char *format, ...)
+	__attribute__((format(printf, 3, 4)));
+int __wrap___asprintf_chkieee128(char **out, int flag, const char *format, ...)
+{
+	(void)flag;
+	va_list args;
+	va_start(args, format);
+	int rc = allocate_path(out, format, args);
+	va_end(args);
+	return rc;
+}
+
 static void write_context(const char *path, const char *context)
 {
 	FILE *fp = fopen(path, "w");
diff --git a/libselinux/tests/test_restorecon_errno.c b/libselinux/tests/test_restorecon_errno.c
index bda290b21..368f85361 100644
--- a/libselinux/tests/test_restorecon_errno.c
+++ b/libselinux/tests/test_restorecon_errno.c
@@ -117,6 +117,10 @@ WRAP_STATFS(fstatfs64, struct statfs64)
 	}
 WRAP_STAT(fstat, struct stat)
 WRAP_STAT(fstat64, struct stat64)
+#if defined(__USE_TIME64_REDIRECTS) || \
+    (defined(__USE_TIME_BITS64) && defined(__TIMESIZE) && __TIMESIZE == 32)
+WRAP_STAT(__fstat64_time64, struct stat)
+#endif
 
 void *__real_reallocarray(void *ptr, size_t n, size_t size);
 void *__wrap_reallocarray(void *ptr, size_t n, size_t size);
diff --git a/libselinux/tests/test_restorecon_xdev.c b/libselinux/tests/test_restorecon_xdev.c
index 0e05f95ab..62eff1870 100644
--- a/libselinux/tests/test_restorecon_xdev.c
+++ b/libselinux/tests/test_restorecon_xdev.c
@@ -33,6 +33,13 @@ static unsigned int read_attempts, target_labels, other_labels;
 	}
 WRAP_STAT(fstat, stat)
 WRAP_STAT(fstat64, stat64)
+#if defined(__USE_TIME64_REDIRECTS) || \
+    (defined(__USE_TIME_BITS64) && defined(__TIMESIZE) && __TIMESIZE == 32)
+WRAP_STAT(__fstat64_time64, stat)
+#define real_fstat __real___fstat64_time64
+#else
+#define real_fstat __real_fstat
+#endif
 
 /* The pinned inode remains real; only its read-open can be denied. */
 #define WRAP_OPENAT(name)                                             \
@@ -43,7 +50,7 @@ WRAP_STAT(fstat64, stat64)
 		assert(!(flags & O_CREAT));                           \
 		if (!(flags & O_PATH) && !strcmp(path, ".")) {        \
 			struct stat sb;                               \
-			assert(__real_fstat(fd, &sb) == 0);           \
+			assert(real_fstat(fd, &sb) == 0);             \
 			if (sb.st_ino == target_ino &&                \
 			    sb.st_dev == target_dev) {                \
 				__atomic_add_fetch(&read_attempts, 1, \
