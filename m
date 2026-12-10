Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.219.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796920781;
	b=vtkmTTTATJGgNp18wJAEr23So0fy1Pg0uAR1+enZaRaXk/K7BP9JTqa69HMVB9+qX4ma
	 C44ZU62zh4JZKTmatlHknoEmMue3ixbsTHqGs+t7cXl4eUbb/va+kazMZwVIuZCe/zXM8
	 oFbpI4UdJ405tcfY8UuJRwN3X4cM9CaYzLPkih4Xl0Y3JXgN3QT/YJTPvycgbK8p6wsJo
	 neCsrVp/RGgzzyW5oyCfpf+Kirnxz3F+SjTNM4GwEsYhBxbyHdKuqPPWIaYRUkQlVb2FK
	 pq6YPvZs9T8UUAXzCKb3EAd2RJFveBr64BMuDVCW+ND8xq3jiXXXsfn1JsboOdzrvWg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796920781;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=t8zcZq7NshMsALax7W5Tfn+ik10sSO/UVjqjCfDJF7U=;
	b=DnR9LlNJvMjXA9NMmdMSGnDCh9gwtHtC6uPs5/6pB7D+GitjZ7iqF2/fU7Lfg5y2T5yu
	 yzpuDR0us8+g7tEm+F/vMdW2kJZAbU6q0i0kfF1zZu84YNkt1pudUKyWKgomv2wAXpqEw
	 d1vi+pDADgIcetHRLrq1f/KR9iF2uyDHMVLmR1auuFZlQkOYPokkFi5+bUUlh5KTKsQcy
	 vpObJrlN4bBe7I/8KHjfP2y1POv7vv4aDoonItaNlKimptg2iC7l1OLrNAcP07/rWRUfp
	 tUg5O3GzqdWYw47vqjHaByOAkajDM7COwg8J9uIEc9Ud1QHA8cf5eL8zLzvCmATXpjQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=KWyrJf6c;
	arc=none smtp.remote-ip=209.85.219.50
Received: from mail-qv1-f50.google.com (mail-qv1-f50.google.com [209.85.219.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 22226606A31A
	for <selinux@vger.kernel.org>; Thu, 10 Dec 2026 16:39:40 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 22226606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=KWyrJf6c
Received: by mail-qv1-f50.google.com with SMTP id 6a1803df08f44-921cf98f9e4so113316d6.3
        for <selinux@vger.kernel.org>; Thu, 10 Dec 2026 08:39:40 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796920780; x=1797525580; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=t8zcZq7NshMsALax7W5Tfn+ik10sSO/UVjqjCfDJF7U=;
        b=KWyrJf6cXLi17Na/zZbxRtoe0S+/hX5yavitvuxr4sRAe8YRvKDtjDVvQ2F3KuxmqW
         wMNUZt8DNeO4FGF89/QCVv7RlnLGUAO2e9sfTSyz/J4LlHhSYTBoLGo1HWWWJr4CRBXa
         JKll1ah0YAcxAiUPRe5DsG+3XcmoeVCCIsO1dLuYnaW4QevOpfAGrDz2yVd1HeMJfgPZ
         /+P3ehcOkQ/wjfuq/93P8gy0KDiuRjeQIBuCjAPVSokYD8kA2VRmLdMdmIuBHd+On578
         e+lQZXZddLq0t0CcqXxXFk0nVMCdW7LYRMYJIPrAYk1f8XA6jnWySPRN8rOXcd6JFyUz
         IX/A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796920780; x=1797525580;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=t8zcZq7NshMsALax7W5Tfn+ik10sSO/UVjqjCfDJF7U=;
        b=yK+OxGKu8/I71XtRy9y/wj8g43JdDMMCcWp9pXtYVD7A1NS3E2Qb9EqTSeOiaqlm0n
         1KDWl0pxO43EOdHe3oUz/T8+H3xu+otpLBqmzMUaHTrcU29RqGgOC9v2FaKGfoJDoSZv
         pc2Wboaa4sd4EAPAzXy31lRPd2T9mxj9mKK198XKmOfeLwx6Nvydtlh5bUi3zDxbOBwD
         EFqAuWNx/cKBORiA8QDUtFJQ/BFSQPjxCfeNtjynbMURMMkVFUcat9nuoway95Y1Whj5
         /Y5qIx09/AIfgrWofgXzaIyIVCvbQ1+Fw9Ai+yI4TadKtx93dSy+eXFeyvsjNNfEJJTc
         YZPw==
X-Gm-Message-State: AB4q+uEf4KRpff8c6RRNcSDGHhSRrmOVmg/CcrggqfJfXN0yYobnSEuR
	4kv3TD8s2pWH1m+5xD9+4rPVMahuMoX/GgCKZEk0j7FG2xJVIyqG8MV1PPDZna/B
X-Gm-Gg: AZFdTZeBmndJVJCyAt8+F0D0fX2uHH0GEon50fdIvfhlQom8lQ6SF0Akepb9qIu5RDr
	22NItdH7m9hG9yZLN5Ba5jm4Kibtn/L0C4Cm+St9YeWFL4PBf5xIOStYWXpeWPPMPWafWCJrkXr
	hRP3juRpiybG8aZ/2OkYnt0N1Nw2TDoDjjXJkJ7lv5a1Tjm+xx7Jg2GHsK1ZVHFGqx9dIEu6xxT
	VcgQG93K2ryuwg20kkO9HW/oBsWHD3fC/hzn8+z6lGfGfb2/Tz62LYpEDG1OtzHQn9cmyyDk3XM
	19VXkPUCHcdmrNr9ZkRvRoSBljfhT1rOxkXYEh4MuCBAStylfZr4zeSojdp17IBWzKKCPOywaFO
	ddtohq1JXBKu+JJ8WC1ygmrVVeRnv5V1p5Oaq84Xi6sChBs2B93z1B8NGG7o6M6jbNJmpLkZCXY
	FKiHIujtS8EfHNwqyqsnW1GkVGDIZCwsCrsDxt0ymEJbJSWkE34aBFCFCF9dnnLkOkgcDHm0jzp
	+PRQNP4alz0JL36M2NKtWgsjppX4lzxZKatKLpKICWsP1y4PuA5pkGJoSb/BSD4qXpJ0aoMVTox
	WRTHb294Fq9DQtOavRfn4/IMsooNsFWz8DQ3iG/h05t8INh656BeSLiwahsAgzIf6H8Xno7Td4g
	xcF553lKTylS4Wx6+lJabkt/hRgSCu8XjeHNvbujzlwSN1xPZ04BIpZ1+9W/wqoYOfOplkW9z+g
	kQOUJpxSfWHYUwYoghAsPJeO8cBlqgPiOOpq6OmZTijohR4t4/AxWCUwsmIIxjqbvrUQ==
X-Received: by 2002:ad4:5748:0:b0:921:8138:40bd with SMTP id 6a1803df08f44-923c36f169dmr104509566d6.30.1796920779314;
        Thu, 10 Dec 2026 08:39:39 -0800 (PST)
Received: from fedora (ec2-52-70-167-183.compute-1.amazonaws.com. [52.70.167.183])
        by smtp.gmail.com with ESMTPSA id 6a1803df08f44-923c318a79dsm45013926d6.39.2026.12.10.08.39.38
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 08:39:39 -0800 (PST)
From: Stephen Smalley <stephen.smalley.work@gmail.com>
To: selinux@vger.kernel.org
Cc: Stephen Smalley <stephen.smalley.work@gmail.com>
Subject: [RFC PATCH 05/35] libselinux: clear the AVC lock pointers when the locks are freed and skip the lock in avc_ss_reset() while the AVC is not running
Date: Thu, 10 Dec 2026 11:38:49 -0500
Message-ID: <20261210163920.26034-5-stephen.smalley.work@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261210163920.26034-1-stephen.smalley.work@gmail.com>
References: <20261210163920.26034-1-stephen.smalley.work@gmail.com>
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

Reference: ANT-2026-0DAFQ478
---
 libselinux/src/avc.c                    |  10 +
 libselinux/tests/.gitignore             |   1 +
 libselinux/tests/Makefile               |   7 +-
 libselinux/tests/test_avc_stale_locks.c | 262 ++++++++++++++++++++++++
 4 files changed, 279 insertions(+), 1 deletion(-)
 create mode 100644 libselinux/tests/test_avc_stale_locks.c

diff --git a/libselinux/src/avc.c b/libselinux/src/avc.c
index e9def111e8f0..ccd0ccccb4a0 100644
--- a/libselinux/src/avc.c
+++ b/libselinux/src/avc.c
@@ -165,6 +165,8 @@ static int avc_init_internal(const char *prefix,
 	if (!avc_func_alloc_lock && (!avc_lock || !avc_log_lock)) {
 		avc_free_lock(avc_lock);
 		avc_free_lock(avc_log_lock);
+		avc_lock = NULL;
+		avc_log_lock = NULL;
 		errno = ENOMEM;
 		return -1;
 	}
@@ -239,6 +241,8 @@ err_sidtab:
 err_locks:
 	avc_free_lock(avc_lock);
 	avc_free_lock(avc_log_lock);
+	avc_lock = NULL;
+	avc_log_lock = NULL;
 	return rc;
 }
 
@@ -591,6 +595,8 @@ void avc_destroy(void)
 	sidtab_destroy(&avc_sidtab);
 	avc_free_lock(avc_lock);
 	avc_free_lock(avc_log_lock);
+	avc_lock = NULL;
+	avc_log_lock = NULL;
 	avc_free(avc_audit_buf);
 	avc_running = 0;
 }
@@ -1132,6 +1138,10 @@ int avc_ss_reset(uint32_t seqno)
 
 	rc = avc_reset();
 
+	/* the locks only exist while the AVC is running */
+	if (!avc_running)
+		return rc;
+
 	avc_get_lock(avc_lock);
 	if (seqno > avc_cache.latest_notif)
 		avc_cache.latest_notif = seqno;
diff --git a/libselinux/tests/.gitignore b/libselinux/tests/.gitignore
index ce2c26fc504c..ff1c6a7314c4 100644
--- a/libselinux/tests/.gitignore
+++ b/libselinux/tests/.gitignore
@@ -20,3 +20,4 @@ test-restorecon-digest
 /test-descendant-oom
 /test-regex-context-lifetime
 /test-context-level
+/test-avc-stale-locks
diff --git a/libselinux/tests/Makefile b/libselinux/tests/Makefile
index 531c46dff62c..4f9f918a33b5 100644
--- a/libselinux/tests/Makefile
+++ b/libselinux/tests/Makefile
@@ -26,7 +26,7 @@ test: test-context-level
 test-context-level: test_context_level.c ../src/libselinux.a
 	$(CC) $(CPPFLAGS) $(CFLAGS) $(LDFLAGS) -o $@ $^ -Wl,--wrap=getcon,--wrap=security_check_context,--wrap=context_new,--wrap=context_range_set,--wrap=context_to_str $(PCRE_LDLIBS) -ldl -pthread
 
-test: test-restorecon-digest test-restorecon-errors test-restorecon-errno test-restorecon-exclude test-restorecon-xdev test-label-init-oom test-label-merge test-substitution-hash test-substitution-restorecon test-readable-fallback test-digest-inputs test-load-policy-version test-auxiliary-duplicates test-android-specfiles test-regex-tls test-policy-root-boundary test-match-limit test-avc-lock-failure test-descendant-oom test-regex-context-lifetime
+test: test-restorecon-digest test-restorecon-errors test-restorecon-errno test-restorecon-exclude test-restorecon-xdev test-label-init-oom test-label-merge test-substitution-hash test-substitution-restorecon test-readable-fallback test-digest-inputs test-load-policy-version test-auxiliary-duplicates test-android-specfiles test-regex-tls test-policy-root-boundary test-match-limit test-avc-lock-failure test-descendant-oom test-regex-context-lifetime test-avc-stale-locks
 	./test-restorecon-digest
 	./test-restorecon-errors
 	./test-restorecon-errno
@@ -49,6 +49,7 @@ test: test-restorecon-digest test-restorecon-errors test-restorecon-errno test-r
 	./test-descendant-oom
 	./test-regex-context-lifetime ../src/libselinux.so.1
 	./test-context-level
+	./test-avc-stale-locks
 
 clean:
 	rm -f test-context-level
@@ -62,6 +63,7 @@ clean:
 	rm -f test-avc-lock-failure
 	rm -f test-descendant-oom
 	rm -f test-regex-context-lifetime
+	rm -f test-avc-stale-locks
 
 test-restorecon-exclude: test_restorecon_exclude.c ../src/libselinux.a
 	$(CC) $(CFLAGS) $(LDFLAGS) -o $@ $^ $(addprefix -Wl$(COMMA)--wrap=,$(EXCLUDE_WRAPS)) $(PCRE_LDLIBS) -ldl -pthread
@@ -110,6 +112,9 @@ test-match-limit: test_match_limit.c ../src/libselinux.a
 test-avc-lock-failure: test_avc_lock_failure.c ../src/libselinux.a
 	$(CC) $(CPPFLAGS) $(CFLAGS) $(LDFLAGS) -o $@ $^ -Wl,--wrap=malloc,--wrap=free,--wrap=security_getenforce,--wrap=selinux_status_open,--wrap=selinux_status_close $(PCRE_LDLIBS) -ldl -pthread
 
+test-avc-stale-locks: test_avc_stale_locks.c ../src/libselinux.a
+	$(CC) $(CPPFLAGS) $(CFLAGS) $(LDFLAGS) -o $@ $^ -Wl,--wrap=malloc,--wrap=pthread_mutex_init,--wrap=pthread_mutex_destroy,--wrap=pthread_mutex_lock $(PCRE_LDLIBS) -ldl -pthread
+
 test-descendant-oom: test_descendant_oom.c ../src/libselinux.a
 	$(CC) $(CPPFLAGS) $(CFLAGS) $(LDFLAGS) -o $@ $^ -Wl,--wrap=malloc,--wrap=free,--wrap=getxattr $(PCRE_LDLIBS) -ldl -pthread
 
diff --git a/libselinux/tests/test_avc_stale_locks.c b/libselinux/tests/test_avc_stale_locks.c
new file mode 100644
index 000000000000..4b733ebc0eb1
--- /dev/null
+++ b/libselinux/tests/test_avc_stale_locks.c
@@ -0,0 +1,262 @@
+/*
+ * The AVC locks are released when avc_open()/avc_init() fails and when
+ * avc_destroy() is called. A policy load seen through the status page still
+ * reaches avc_ss_reset() afterwards; it must not use the released locks.
+ */
+#define _GNU_SOURCE
+#include <assert.h>
+#include <errno.h>
+#include <fcntl.h>
+#include <pthread.h>
+#include <selinux/avc.h>
+#include <selinux/selinux.h>
+#include <stdbool.h>
+#include <stdint.h>
+#include <stdio.h>
+#include <stdlib.h>
+#include <unistd.h>
+
+#define MAX_TRACKED 8
+
+/* struct selinux_status_t as exported by the kernel */
+static struct {
+	uint32_t version;
+	uint32_t sequence;
+	uint32_t enforcing;
+	uint32_t policyload;
+	uint32_t deny_unknown;
+} status = { 1, 2, 1, 1, 1 };
+
+static char mnt[] = "/tmp/selinux-avc-stale-locks-XXXXXX";
+static char path[sizeof(mnt) + 16];
+static int status_fd = -1;
+
+static pthread_mutex_t *destroyed[MAX_TRACKED];
+static unsigned mutex_destroys, stale_mutex_locks;
+static unsigned malloc_calls, malloc_fail_at;
+
+static struct token {
+	bool live;
+} tokens[MAX_TRACKED];
+static unsigned ntokens, token_gets, token_frees, stale_token_gets;
+
+void *__real_malloc(size_t size);
+int __real_pthread_mutex_init(pthread_mutex_t *m,
+			      const pthread_mutexattr_t *attr);
+int __real_pthread_mutex_destroy(pthread_mutex_t *m);
+int __real_pthread_mutex_lock(pthread_mutex_t *m);
+
+void *__wrap_malloc(size_t size);
+int __wrap_pthread_mutex_init(pthread_mutex_t *m,
+			      const pthread_mutexattr_t *attr);
+int __wrap_pthread_mutex_destroy(pthread_mutex_t *m);
+int __wrap_pthread_mutex_lock(pthread_mutex_t *m);
+
+void *__wrap_malloc(size_t size)
+{
+	if (malloc_fail_at && ++malloc_calls == malloc_fail_at) {
+		errno = ENOMEM;
+		return NULL;
+	}
+	return __real_malloc(size);
+}
+
+int __wrap_pthread_mutex_init(pthread_mutex_t *m,
+			      const pthread_mutexattr_t *attr)
+{
+	for (unsigned i = 0; i < MAX_TRACKED; i++) {
+		if (destroyed[i] == m)
+			destroyed[i] = NULL;
+	}
+	return __real_pthread_mutex_init(m, attr);
+}
+
+int __wrap_pthread_mutex_destroy(pthread_mutex_t *m)
+{
+	unsigned i;
+
+	for (i = 0; i < MAX_TRACKED && destroyed[i]; i++) {
+	}
+	assert(i < MAX_TRACKED);
+	destroyed[i] = m;
+	mutex_destroys++;
+	return __real_pthread_mutex_destroy(m);
+}
+
+/* Record, rather than perform, an attempt to lock a destroyed mutex. */
+int __wrap_pthread_mutex_lock(pthread_mutex_t *m)
+{
+	for (unsigned i = 0; i < MAX_TRACKED; i++) {
+		if (destroyed[i] == m) {
+			stale_mutex_locks++;
+			return EINVAL;
+		}
+	}
+	return __real_pthread_mutex_lock(m);
+}
+
+static void *token_alloc(void)
+{
+	assert(ntokens < MAX_TRACKED);
+	tokens[ntokens].live = true;
+	return &tokens[ntokens++];
+}
+
+static void token_get(void *p)
+{
+	struct token *t = p;
+
+	if (!t || !t->live)
+		stale_token_gets++;
+	token_gets++;
+}
+
+static void token_release(void *p)
+{
+	(void)p;
+}
+
+static void token_free(void *p)
+{
+	struct token *t = p;
+
+	assert(t && t->live);
+	t->live = false;
+	token_frees++;
+}
+
+static int quiet_log(int type, const char *fmt, ...)
+{
+	(void)type;
+	(void)fmt;
+	return 0;
+}
+
+/* With no enforce file security_getenforce() fails, and so does avc_open(). */
+static void set_enforce_file(bool present)
+{
+	int fd;
+
+	snprintf(path, sizeof(path), "%s/enforce", mnt);
+	if (!present) {
+		assert(unlink(path) == 0 || errno == ENOENT);
+		return;
+	}
+	fd = open(path, O_WRONLY | O_CREAT | O_TRUNC | O_CLOEXEC, 0600);
+	assert(fd >= 0);
+	assert(write(fd, "1", 1) == 1);
+	close(fd);
+}
+
+static void write_status(void)
+{
+	assert(pwrite(status_fd, &status, sizeof(status), 0) ==
+	       (ssize_t)sizeof(status));
+}
+
+/* What the kernel does to the status page on a policy load. */
+static void policy_load(void)
+{
+	status.sequence += 2;
+	status.policyload++;
+	write_status();
+}
+
+/* (Re)attach to the status page; the first update only records its state. */
+static void open_status(void)
+{
+	assert(selinux_status_open(0) == 0);
+	assert(selinux_status_updated() == 0);
+}
+
+/* A policy load must be processed without touching a released lock. */
+static void check_policy_load(void)
+{
+	policy_load();
+	assert(selinux_status_updated() == 1);
+	assert(stale_mutex_locks == 0);
+	assert(stale_token_gets == 0);
+}
+
+/*
+ * avc_av_stats() takes the AVC lock without requiring a running AVC; after a
+ * failed avc_open() the cache is empty and only the lock can be stale.
+ */
+static void check_av_stats(void)
+{
+	avc_av_stats();
+	assert(stale_mutex_locks == 0);
+}
+
+int main(void)
+{
+	struct avc_lock_callback lock_cb = { token_alloc, token_get,
+					     token_release, token_free };
+	union selinux_callback cb = { .func_log = quiet_log };
+	long pagesize = sysconf(_SC_PAGESIZE);
+
+	selinux_set_callback(SELINUX_CB_LOG, cb);
+
+	/* a directory that answers like selinuxfs */
+	assert(pagesize > 0);
+	assert(mkdtemp(mnt));
+	snprintf(path, sizeof(path), "%s/status", mnt);
+	status_fd = open(path, O_RDWR | O_CREAT | O_EXCL | O_CLOEXEC, 0600);
+	assert(status_fd >= 0);
+	assert(ftruncate(status_fd, pagesize) == 0);
+	write_status();
+	set_selinuxmnt(mnt);
+	open_status();
+
+	/* default pthread locks: the second lock cannot be allocated */
+	set_enforce_file(true);
+	malloc_fail_at = 2;
+	errno = 0;
+	assert(avc_open(NULL, 0) == -1 && errno == ENOMEM);
+	malloc_fail_at = 0;
+	assert(mutex_destroys == 1);
+	check_policy_load();
+	check_av_stats();
+
+	/* default pthread locks: avc_open() fails after both were allocated */
+	set_enforce_file(false);
+	assert(avc_open(NULL, 0) == -1);
+	assert(mutex_destroys == 3);
+	check_policy_load();
+	check_av_stats();
+
+	/* default pthread locks: avc_destroy() */
+	set_enforce_file(true);
+	assert(avc_open(NULL, 0) == 0);
+	check_policy_load();
+	avc_destroy();
+	assert(mutex_destroys == 5);
+	open_status();
+	check_policy_load();
+
+	/* application lock callbacks: avc_init() fails */
+	set_enforce_file(false);
+	assert(avc_init("test", NULL, NULL, NULL, &lock_cb) == -1);
+	assert(ntokens == 2 && token_frees == 2);
+	check_policy_load();
+
+	/* application lock callbacks: avc_destroy() */
+	set_enforce_file(true);
+	assert(avc_init("test", NULL, NULL, NULL, &lock_cb) == 0);
+	token_gets = 0;
+	check_policy_load();
+	assert(token_gets);
+	avc_destroy();
+	assert(ntokens == 4 && token_frees == 4);
+	open_status();
+	check_policy_load();
+
+	selinux_status_close();
+	close(status_fd);
+	set_enforce_file(false);
+	snprintf(path, sizeof(path), "%s/status", mnt);
+	assert(unlink(path) == 0);
+	assert(rmdir(mnt) == 0);
+	puts("AVC stale locks: policy loads after failed open and destroy passed");
+	return 0;
+}
-- 
2.56.1

