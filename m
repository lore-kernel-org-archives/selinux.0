Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.222.176
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798492054;
	b=yr2NQw4zepXEa5Yj+fZCVQ27dqfmHq06RNWwqjZD2yNQwA/Ed0/efpjttLeTVWrjwv54
	 NlLMWAQnfMQ6nG8OPbUIVjoly1smx/QuLzk5zrGm0OAJTqTcrEM023Cpz0s1/7eP/0bG6
	 iPNo40DrTWICJyWcOWLho3r3HUIE6/EELNaSCAevCOTDjkZ2a0bJQFKvJN7QOYKpwR1JH
	 nrnR+Hc2cCKi4oJsV96OK1U38D3C9couoseJ3HuVzEkaQ4dAVMfM/G4ClEjGi+lv6Z4s8
	 qeq0NbJ08mgxPpQQ2NpG58NiDS5BP13uFeZZURxSiusU+TIsEDAi9SpOe/+Ed9vohnA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798492054;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=dXZfu8uZquN49U5Dqx9XRWIysU3TBLXzaNCUS3Bl2Jo=;
	b=BwkQ7VTrIgAOLFsyksJtqKhEwsJEoxAoOZV4vXnUggSTLFb+npS+c+uC+IrJD/RRYCD9
	 oPtyHtJ8crkByl8FUScGz+cyxONy0KaAv1uzSxT/Fg9I/q6twk9qmn8zagV2SU5pFkbfD
	 s0m8bxAenJ4VEz2MTc5+GdV2EsakA2otP5jiq4iK2okHD6TGmNdm/x+SnuCy3KjltttIC
	 P7YAyZIGfZbtCemLjflJYGZo71K0Ey55pYCOnqDrG0jBbAE1Mfa0a7M8MZH8s2WRRmBgZ
	 kYts7OqordnQlLuo5fJ6c8KhP7zMSn4QxXPnQ7tE4dP3E6t6+9jhtYd/qMZyyVX0XoQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=bpbZFJx+;
	arc=none smtp.remote-ip=209.85.222.176
Received: from mail-qk1-f176.google.com (mail-qk1-f176.google.com [209.85.222.176])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 80F2A606A68B
	for <selinux@vger.kernel.org>; Mon, 28 Dec 2026 21:07:34 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 80F2A606A68B
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=bpbZFJx+
Received: by mail-qk1-f176.google.com with SMTP id af79cd13be357-952e98a9400so662793185a.2
        for <selinux@vger.kernel.org>; Mon, 28 Dec 2026 13:07:34 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798492053; x=1799096853; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=dXZfu8uZquN49U5Dqx9XRWIysU3TBLXzaNCUS3Bl2Jo=;
        b=bpbZFJx+JEdksM5+aoWi4sPwr3+m7cikxq/Qo/PKH2szRfUP/8lu/5ZJW1x6SJ/yWA
         v+lbgb6SyBIJLeRVRUelaLXqZZGAfMSDTbFIrckCKz93LG15KsRq+cq1bcL0nmjRGbEz
         Dt2zp3p7DJir8ZnNHYwA5lm0NCTsvJcPDCniG3+z1k67qSFq2GlK6QA7n2qUFtdQpxPh
         YJO2LTSkNqu/Se5jnH0/uG1dmUVDSGWo8ULA5g6GkjgZDueyRZtF3TtosTS+Qj9nGyej
         vHrBv1Ewarz99Gpf2cEXxoQPOVAX0iTPrF1BJfEGnEfVIcM1pmviGNYV97ywUm4I7+5X
         z1BQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798492053; x=1799096853;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=dXZfu8uZquN49U5Dqx9XRWIysU3TBLXzaNCUS3Bl2Jo=;
        b=fSjOTWes8jrRgQaNWAdsUXhs38NU54/owpQijh99CnRdMJrZd9d1AdTJ9Q905WbjAt
         hpOlkPCRfy/RvkVVHrJwtZrcRmfuP0uIXc2ucuM4f9i156oc890/4AQYkn7wA0pNQ93O
         WR0g2qBLDOTUBiVEtACjgW3lhzK63FHLITugB96Qn02NGpMlDVuB1BmKguZNmEyj4VNU
         rvS+KCxISeIjbSHK6pVfB/oa5qwWzW7fy7+4oszEYhkY43QMiB55pDvozia1PbIXGJYd
         eZqUo9xocKwL3irPsrrPTxbI7M273OM7G82fXdXFyhpgPhuH2nsCFjDyxl/TnqWGMz7c
         H6Gg==
X-Gm-Message-State: AB4q+uFdd1alA1PGLSjGHAlpyxnrq1JTWhMvxq/wh6rDX1kZPY18Hgp2
	/9IoX1TYgsMGDRJp9pbbNku6uviXDK8jyjxXxIzdo/HuiWSwkyJRJBU317VqCnJJ
X-Gm-Gg: AZFdTZdKC83duk8laIba4FztsmQm0E7GW804aFQyaB82aooqaVrXYXKiTRFjHARpII1
	Q5Vtg4NNYf/exKHvtpA4XR4PD5Wl+WLcMtSDHvMnyqBF7hGHgeEy2pLSqVf0UUTCay1kGaHN9fV
	HB+lT7844soACGtVLTKA7hTawWhboSD5UtKy5B65RuXSXmZ8rnqBgetd77yrbbnj1CMRFggSBhY
	BDFS7Don43jesLK9feaHxHyMFMA+5WYicqHSmh9pWqB6cDxdmHAc02u2b6hkv6/OKq+xzyG1ax5
	dbTj7Hyh8fNUmfJUtqq84SSWbVpOCGjYtcK0Gnz8/K1xwqzcoeKm2MMQeYMK/cjx4H4Wnbsl1FV
	czzqlRonlWQUiAd9aUhjBMxTqpRz+oAW9dMkrbdmPEa+nx1e9DeY0FMvXPQ08GZq3Jm0cI2EgmI
	af0Z/Nlz01f0idRMYO/sde7Sch9y/SKawP9V0d4CHUsI1ApZdkPqVOR1zdKn+EQqG4yhwlh3B1d
	rLEaEhRb+ZtFzXKtO9cxXSdJtWUrBZQwODcxf0RwjF3xx6C30GmsSKvSfFnkmDMinwjueI7CIuj
	iFMDjef85kQ2GUtj/3ZsreQDk+IK45x7I5ttJvw/OhK6qYrZE52iEGN9VV6b9qc2oXANA7U7UBa
	w23qqCEEIhhzGziHEgKkqAVZ+Vmrf+bi/sdw/keWZfrxuo+oOKxYXxIJBETPYQRercBc749b3MU
	4Tp2QTbygFeEjwIgoyqSIFolEB6UHgVI7Xmr8ra8ZafAzeuT0ucGo7p0RPAefofwZCH1Ks
X-Received: by 2002:a05:620a:3f97:b0:94c:9738:ee21 with SMTP id af79cd13be357-9562c5d1dc2mr3828627385a.72.1798492053496;
        Mon, 28 Dec 2026 13:07:33 -0800 (PST)
Received: from fedora (ec2-52-70-167-183.compute-1.amazonaws.com. [52.70.167.183])
        by smtp.gmail.com with ESMTPSA id af79cd13be357-951df9f7de6sm2206175685a.26.2026.12.28.13.07.33
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 28 Dec 2026 13:07:33 -0800 (PST)
From: Stephen Smalley <stephen.smalley.work@gmail.com>
To: selinux@vger.kernel.org
Cc: plautrba@redhat.com,
	omosnacek@gmail.com,
	jason@perfinion.com,
	jwcart2@gmail.com,
	cathy.hu@suse.com,
	Stephen Smalley <stephen.smalley.work@gmail.com>
Subject: [PATCH 040/423] libselinux: initialize mutexes when pthread_mutex_init() is not linked
Date: Mon, 28 Dec 2026 15:59:51 -0500
Message-ID: <20261228210648.3758819-40-stephen.smalley.work@gmail.com>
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

A program that is linked statically against glibc and libselinux.a, and
that does not use pthread_mutex_init() itself, can hang in its first
call into the AVC.  With glibc 2.41,

    void *volatile p = calloc(1, sizeof(pthread_mutex_t));

    free(p);
    selinux_check_access(scon, tcon, "service", "stop", NULL);

never returns.  The same program returns when it is linked with
-Wl,-u,pthread_mutex_init, or dynamically.

libselinux refers to the pthread functions through weak symbols, and
each of them is resolved on its own.  A weak reference does not take an
object out of libc.a: the static program has pthread_mutex_lock() and
pthread_mutex_unlock(), which other parts of libc bring in, but not
pthread_mutex_init(), and __pthread_mutex_init() then does nothing.
Since commit a21061f5f335 ("libselinux: avc: use pthread mutexes by
default when no lock callbacks set"), avc_alloc_lock() passes memory
from malloc() to that macro when the application has set no lock
callbacks, and avc_get_lock() locks whatever the heap has left there.

Store PTHREAD_MUTEX_INITIALIZER in the mutex when pthread_mutex_init()
is missing.  Both users of the macro, the AVC and the regex_lock of an
entry of a compiled file_contexts file, ask for the default attributes,
so the result is the same as that of the function.  The regex_lock is
in memory from calloc() and was not affected.

selinux_restorecon_parallel() makes the same assumption.  Since commit
311a562a042f ("libselinux: wait for relabel completion before writing
digests") it calls pthread_mutex_init() itself, and a static program
that has the thread and condition variable functions, but not that
one, calls a null address when it asks for more than one thread.  On
aarch64 a static link makes that call a no-op and the relabel fails with
what was left in the result register as errno.  Add
pthread_mutex_init() to the functions that parallel relabeling needs,
so that such a program relabels with one thread and gets the existing
warning, and use the wrapper for the one pthread_mutex_destroy() call
that had none.

The new test makes pthread_mutex_init() an undefined weak symbol of an
ordinary link, with --wrap and no wrapper function, fills what malloc()
returns with a pattern, and checks that no mutex is locked in that
state and that a relabel with two threads completes.

Not changed: a program that has pthread_mutex_init() runs the same code
as before, and libselinux.so exports and needs the same symbols.

Reference: ANT-2026-LOTIBM7J
Fixes: a21061f5f335 ("libselinux: avc: use pthread mutexes by default when no lock callbacks set")
Signed-off-by: Stephen Smalley <stephen.smalley.work@gmail.com>
---
 libselinux/src/selinux_internal.h          |  16 ++-
 libselinux/src/selinux_restorecon.c        |   2 +-
 libselinux/tests/.gitignore                |   1 +
 libselinux/tests/Makefile                  |   7 +-
 libselinux/tests/test_mutex_init_missing.c | 148 +++++++++++++++++++++
 5 files changed, 167 insertions(+), 7 deletions(-)
 create mode 100644 libselinux/tests/test_mutex_init_missing.c

diff --git a/libselinux/src/selinux_internal.h b/libselinux/src/selinux_internal.h
index f6cf071f30f4..4fc69fa9f1e1 100644
--- a/libselinux/src/selinux_internal.h
+++ b/libselinux/src/selinux_internal.h
@@ -56,10 +56,16 @@ extern void selinux_string_to_class_perm(const char *class, const char *perm,
 #pragma weak pthread_mutex_lock
 #pragma weak pthread_mutex_unlock
 
-#define __pthread_mutex_init(LOCK, ATTR)                \
-	do {                                            \
-		if (pthread_mutex_init != NULL)         \
-			pthread_mutex_init(LOCK, ATTR); \
+/*
+ * Each weak symbol is resolved on its own: a static binary can end up with
+ * pthread_mutex_lock() but without pthread_mutex_init().
+ */
+#define __pthread_mutex_init(LOCK, ATTR)                                      \
+	do {                                                                  \
+		if (pthread_mutex_init != NULL)                               \
+			pthread_mutex_init(LOCK, ATTR);                       \
+		else                                                          \
+			*(LOCK) = (pthread_mutex_t)PTHREAD_MUTEX_INITIALIZER; \
 	} while (0)
 
 #define __pthread_mutex_destroy(LOCK)                \
@@ -92,7 +98,7 @@ extern void selinux_string_to_class_perm(const char *class, const char *perm,
 #define __pthread_supported                                                  \
 	(pthread_create && pthread_join && pthread_cond_init &&              \
 	 pthread_cond_destroy && pthread_cond_signal && pthread_cond_wait && \
-	 pthread_cond_broadcast)
+	 pthread_cond_broadcast && pthread_mutex_init)
 
 #define SELINUXDIR "/etc/selinux/"
 #define SELINUXCONFIG SELINUXDIR "config"
diff --git a/libselinux/src/selinux_restorecon.c b/libselinux/src/selinux_restorecon.c
index 1d2af2e2b09a..1ff3da77f7e1 100644
--- a/libselinux/src/selinux_restorecon.c
+++ b/libselinux/src/selinux_restorecon.c
@@ -1889,7 +1889,7 @@ static int selinux_restorecon_common(const char *pathname_orig,
 		}
 		rc = pthread_cond_init(&state.idle, NULL);
 		if (rc) {
-			pthread_mutex_destroy(&state.mutex);
+			__pthread_mutex_destroy(&state.mutex);
 			free(threads);
 			errno = rc;
 			error = -1;
diff --git a/libselinux/tests/.gitignore b/libselinux/tests/.gitignore
index dc5f2a7b2580..6c69b9f5dbbe 100644
--- a/libselinux/tests/.gitignore
+++ b/libselinux/tests/.gitignore
@@ -35,3 +35,4 @@ test-restorecon-digest
 /test-label-read-error
 /test-default-lookup-error
 /test-restorecon-openat2
+/test-mutex-init-missing
diff --git a/libselinux/tests/Makefile b/libselinux/tests/Makefile
index 008d94411736..45a513aa4e7d 100644
--- a/libselinux/tests/Makefile
+++ b/libselinux/tests/Makefile
@@ -26,7 +26,7 @@ test: test-context-level
 test-context-level: test_context_level.c ../src/libselinux.a
 	$(CC) $(CPPFLAGS) $(CFLAGS) $(LDFLAGS) -o $@ $^ -Wl,--wrap=getcon,--wrap=security_check_context,--wrap=context_new,--wrap=context_range_set,--wrap=context_to_str $(PCRE_LDLIBS) -ldl -pthread
 
-test: test-restorecon-digest test-restorecon-errors test-restorecon-errno test-restorecon-exclude test-restorecon-xdev test-label-init-oom test-label-merge test-substitution-hash test-substitution-restorecon test-readable-fallback test-digest-inputs test-load-policy-version test-auxiliary-duplicates test-android-specfiles test-regex-tls test-policy-root-boundary test-match-limit test-avc-lock-failure test-descendant-oom test-regex-context-lifetime test-avc-stale-locks test-check-access-unknown test-regex-context-exit test-precompiled-regex-anchoring test-class-lookup-failure test-restorecon-customizable test-seuser-group-lookup test-none-precedence test-regex-stems test-label-read-error test-restorecon-openat2
+test: test-restorecon-digest test-restorecon-errors test-restorecon-errno test-restorecon-exclude test-restorecon-xdev test-label-init-oom test-label-merge test-substitution-hash test-substitution-restorecon test-readable-fallback test-digest-inputs test-load-policy-version test-auxiliary-duplicates test-android-specfiles test-regex-tls test-policy-root-boundary test-match-limit test-avc-lock-failure test-descendant-oom test-regex-context-lifetime test-avc-stale-locks test-check-access-unknown test-regex-context-exit test-precompiled-regex-anchoring test-class-lookup-failure test-restorecon-customizable test-seuser-group-lookup test-none-precedence test-regex-stems test-label-read-error test-restorecon-openat2 test-mutex-init-missing
 	./test-restorecon-digest
 	./test-restorecon-errors
 	./test-restorecon-errno
@@ -65,6 +65,7 @@ test: test-restorecon-digest test-restorecon-errors test-restorecon-errno test-r
 	./test-label-read-error ../utils/sefcontext_compile
 	./test-default-lookup-error ../utils/sefcontext_compile
 	./test-restorecon-openat2
+	./test-mutex-init-missing
 
 clean:
 	rm -f test-context-level
@@ -93,6 +94,7 @@ clean:
 	rm -f test-regex-stems
 	rm -f test-label-read-error
 	rm -f test-restorecon-openat2
+	rm -f test-mutex-init-missing
 
 test-restorecon-exclude: test_restorecon_exclude.c ../src/libselinux.a
 	$(CC) $(CPPFLAGS) $(CFLAGS) $(LDFLAGS) -o $@ $^ $(addprefix -Wl$(COMMA)--wrap=,$(EXCLUDE_WRAPS)) $(PCRE_LDLIBS) -ldl -pthread
@@ -197,3 +199,6 @@ test-label-read-error: test_label_read_error.c ../src/libselinux.a
 
 test-restorecon-openat2: test_restorecon_openat2.c ../src/libselinux.a
 	$(CC) $(CPPFLAGS) $(CFLAGS) $(LDFLAGS) -o $@ $^ $(addprefix -Wl$(COMMA)--wrap=,$(ERROR_WRAPS)) $(PCRE_LDLIBS) -ldl -pthread
+
+test-mutex-init-missing: test_mutex_init_missing.c ../src/libselinux.a
+	$(CC) $(CPPFLAGS) $(CFLAGS) $(LDFLAGS) -o $@ $^ -Wl,--wrap=malloc,--wrap=pthread_mutex_init,--wrap=pthread_mutex_lock,--wrap=security_getenforce,--wrap=selinux_status_open,--wrap=selinux_status_close,--wrap=getfilecon_raw,--wrap=lgetfilecon_raw $(PCRE_LDLIBS) -ldl -pthread
diff --git a/libselinux/tests/test_mutex_init_missing.c b/libselinux/tests/test_mutex_init_missing.c
new file mode 100644
index 000000000000..ea878629ecd9
--- /dev/null
+++ b/libselinux/tests/test_mutex_init_missing.c
@@ -0,0 +1,148 @@
+/*
+ * libselinux refers to the pthread functions weakly, so a static program can
+ * have pthread_mutex_lock() linked in while pthread_mutex_init() is absent.
+ * Reproduce that with --wrap=pthread_mutex_init and no wrapper definition.
+ */
+#define _GNU_SOURCE
+#undef NDEBUG
+#include <assert.h>
+#include <errno.h>
+#include <pthread.h>
+#include <selinux/avc.h>
+#include <selinux/label.h>
+#include <selinux/restorecon.h>
+#include <stdio.h>
+#include <stdlib.h>
+#include <string.h>
+#include <unistd.h>
+
+#pragma weak pthread_mutex_init
+
+#define STALE_BYTE 0xa5
+
+static unsigned locks, visited;
+
+void *__real_malloc(size_t size);
+int __real_pthread_mutex_lock(pthread_mutex_t *m);
+
+void *__wrap_malloc(size_t size);
+int __wrap_pthread_mutex_lock(pthread_mutex_t *m);
+int __wrap_security_getenforce(void);
+int __wrap_selinux_status_open(int fallback);
+void __wrap_selinux_status_close(void);
+int __wrap_getfilecon_raw(const char *path, char **context);
+int __wrap_lgetfilecon_raw(const char *path, char **context);
+
+/* Never return zeroed memory: fill each allocation with a known pattern. */
+void *__wrap_malloc(size_t size)
+{
+	void *p = __real_malloc(size);
+
+	if (p)
+		memset(p, STALE_BYTE, size);
+	return p;
+}
+
+int __wrap_pthread_mutex_lock(pthread_mutex_t *m)
+{
+	unsigned char stale[sizeof(*m)];
+
+	memset(stale, STALE_BYTE, sizeof(stale));
+	assert(memcmp(m, stale, sizeof(stale)) != 0);
+	assert(__real_pthread_mutex_lock(m) == 0);
+	locks++;
+	return 0;
+}
+
+int __wrap_security_getenforce(void)
+{
+	return 1;
+}
+
+int __wrap_selinux_status_open(int fallback)
+{
+	(void)fallback;
+	return 0;
+}
+
+void __wrap_selinux_status_close(void)
+{
+}
+
+int __wrap_getfilecon_raw(const char *path, char **context)
+{
+	(void)path;
+	visited++;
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
+static int quiet_log(int type, const char *fmt, ...)
+{
+	(void)type;
+	(void)fmt;
+	return 0;
+}
+
+/* The AVC's own locks have to be usable by the time they are first taken. */
+static void check_avc(void)
+{
+	security_id_t sid;
+
+	assert(avc_open(NULL, 0) == 0);
+	locks = 0;
+	assert(avc_context_to_sid_raw("system_u:object_r:test_t:s0", &sid) ==
+	       0);
+	assert(locks == 1);
+	/* this goes through avc_log_lock too */
+	avc_sid_stats();
+	assert(locks >= 3);
+	avc_destroy();
+}
+
+/* Asking for two threads has to degrade to a single-threaded relabel. */
+static void check_restorecon(void)
+{
+	char root[] = "/tmp/selinux-mutex-init-XXXXXX";
+	char fc[sizeof(root) + 3];
+	struct selinux_opt options[] = { { SELABEL_OPT_PATH, fc } };
+	unsigned int flags = SELINUX_RESTORECON_RECURSE |
+			     SELINUX_RESTORECON_IGNORE_MOUNTS |
+			     SELINUX_RESTORECON_NOCHANGE;
+	struct selabel_handle *handle;
+	FILE *fp;
+
+	assert(mkdtemp(root));
+	snprintf(fc, sizeof(fc), "%s.fc", root);
+	fp = fopen(fc, "w");
+	assert(fp);
+	assert(fprintf(fp, "%s(/.*)? system_u:object_r:test_t:s0\n", root) > 0);
+	assert(fclose(fp) == 0);
+	handle = selabel_open(SELABEL_CTX_FILE, options, 1);
+	assert(handle);
+	selinux_restorecon_set_sehandle(handle);
+	assert(selinux_restorecon_parallel(root, flags, 2) == 0);
+	assert(visited == 1);
+	selinux_restorecon_set_sehandle(NULL);
+	assert(unlink(fc) == 0);
+	assert(rmdir(root) == 0);
+}
+
+int main(void)
+{
+	union selinux_callback cb = { .func_log = quiet_log };
+
+	assert(pthread_mutex_init == NULL);
+	selinux_set_callback(SELINUX_CB_LOG, cb);
+	alarm(15);
+	check_avc();
+	check_restorecon();
+	puts("Missing pthread_mutex_init: AVC and restorecon passed");
+	return 0;
+}
-- 
2.56.1

