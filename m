Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.222.174
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797365396;
	b=Fu9IQSoApUljy5wvuo37vNYr+gqbwNupj8bdKh9ya3aeWPK2rVmMUUPzWUTWTkBo2Lh+
	 dLMcGPC+TPT/btaxumUkoVd14rf+LBGKZ70IrNZQ4nXQaIF8DS+VLv7C2FnnKY7VSn4My
	 R6Ioovo2oQsFVMRz/mE8xItzhZzVGLjVWZmdcYgvrPLUfxxehC9Pnb9G9tPghhxq8jgfD
	 6j1iDA8hZyJc5T9l1+dS+jIW2xCmf4HYPeiRVOIIjeWLUxjfXM4me0Phkd4QvpexrUZL+
	 fvpnASDzbredLxRSkYLFDkuxeU2o1dczjeGH6Qq2w0lJheW0BiNTb1LplA657cATXGw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797365396;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=SCaWV69Y/H4W0PASzAi8QbFEUvf7CDX4OXuB/i2PzL0=;
	b=UVv/ZGYvNHZ7DBLEWp9WaJEN8N94AAmE+qdTBd6RbsODuxCkBMuOfFvvIlkcIe+Gbw3S
	 Xo/tWlNhcDIDxhV/jOX4noGmCWYSrMiSnMgBxIkBlqRemMyX/dirg0TmjkIPTdGIfTrVd
	 IK2yBOjfSFoJbxnbV/u4r4twyyGZIkBeiPovYt29ODkIdPmmMY83M4y9AH4R25I7c2d3y
	 oWMcBRuVMigEye+qz+0SeS7STtmt5lSM30UTyy/p+miqsogpQRzE/ipBi7Va8zpjQqsTu
	 VflpA7jvcwqmzai8s6dcz1sCi4kIsb2zbglpD1P0C/iYAmfm9UQHuvpu06O0eGfevKw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=rajAhO0K;
	arc=none smtp.remote-ip=209.85.222.174
Received: from mail-qk1-f174.google.com (mail-qk1-f174.google.com [209.85.222.174])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D1FA0606A321
	for <selinux@vger.kernel.org>; Tue, 15 Dec 2026 20:09:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D1FA0606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=rajAhO0K
Received: by mail-qk1-f174.google.com with SMTP id af79cd13be357-94a7badcc59so103477785a.2
        for <selinux@vger.kernel.org>; Tue, 15 Dec 2026 12:09:55 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797365395; x=1797970195; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=SCaWV69Y/H4W0PASzAi8QbFEUvf7CDX4OXuB/i2PzL0=;
        b=rajAhO0Ko3bfgqFMF6IZYz2Ia+g9oftc+k0H1Le+k8ndeL/aq/mxfJ6+uIcbGg9aEe
         Thd8sCPHsXQIqdv8C2J1Fr6o3Rf7mYaQGkSh9JiSxzmjkUdSzp6J7bbW7NT5hGPgSuPi
         gBz2lOxjrGvprtbX1bihbaT3cq7XUdtjv9bB+WgjbynJgR0PuAbmrv8pz6NsHpOUuqYF
         JP3E1+oO1VSAFjuw+3utxgw94IUHw1w1EIx6qjS2qCiUjBfDJL3Ro0NibcyQSKc6VQrB
         SP2atTOwBe6VimZCCwohK/dTfeSnyWP/2d9wZWBd3N7QGieYsoocyPD8mhHBW7tiX59a
         SdGA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797365395; x=1797970195;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=SCaWV69Y/H4W0PASzAi8QbFEUvf7CDX4OXuB/i2PzL0=;
        b=gYY13MZgrRCCAcIcz1BprRcvbpELRsPHmHs75bAPr0pzcr3ZQB6Kw/Iv37/HYEEI+4
         6lsa4W82xGQ07RR5GN+oD6+XhJO8VIa+FnGPjp+64tswMe+5RVtgWytJv5MBTElFs79R
         v1AKR16Ls3tGZp12sT4Cusmu30JiQSD5OS2ERpbYJFLspzigWaWuVV0gLgn1AgSUTaS+
         hikP0UJMpc7xDYUJTuUsJaTjPN7VJUD7Ex6d9SCnMUrg7+Q5pXMA5E5pTbdRp+tUAy1I
         ldu/vJX2kysS1DKloNPjd26BqvuonUuCdophwCPNU7iaSqoroD9BfkSaZ5tVvGljZeXp
         lg5g==
X-Gm-Message-State: AB4q+uFuqGnIL4zk/xoQ3SHIrdfShPIY+56/V+P0tdnIFd/Wy+FuMM2L
	PUyJHaYxsjd2hKmCjIsSh30JFep6DKa5Z6mfuOoV1hiQtPTGOyfRjydlw5PsXQrk
X-Gm-Gg: AZFdTZdbWbzyKhGMrA20FnkASiLZ+8OlJukKvaaW+eUJ5Wq9aMA2oZkGoAmJF0sHJME
	Hwh4b3X53u3Z5SwWPf22N3mzUTUmMogSuZHmNmfupVLIOlgvaLdifOpKueA752MlQyP/3uf0IQ5
	wvZHTGvmkByyjBsl82zi0VEPt1bjAMvaR4UA7rhG4m9RLRQNufEkCLuD5a539YwXm6eyTp9xvJi
	tGRRjxW9Id03jRgatourFxXekYWt5PTOu7r1fm/4K/I0WX0KoMxrcHwLoXtbhyusUxtHLONC5fL
	rpI1MP5jnwSchcCKwMOxtGCxit+8nKVSBWWsXwBrvXWAxV4cbllv7r6VgDz1hq5kf1Ghi5GQ9Bf
	OXWYpKetX/GNL8HwFxJuO1/8Vq3ScVWBuhKqwUYm4hvLos+b8v1JnLbPtRt07n7mj0TXPe+KCP2
	wc0YU8v+DAGOv7i4QZpyGfsZRYLRcgfwCCaqHp/l4e5S8OvSmzsjCM8x415XKz+vreBXMQ6as+8
	5ar1+Pus8Lw3Ig8bJMjtSSIx3N82t3fazvVHQQJJfscGFkeuek7dUI+ZHjDs7iQLXGW60SLQIVb
	CLWOk7Fnd60hJHQPphl85u9ixJyEhFB1BofPaSlwgLP4J79Cdmw+mmK0gZney9Lw+hOwb4+Dqtr
	rP/GLNqMr9bFRZnLss5cizxd0DdhkE3l/YY/dwZvc66JdQz+gpYZBAygLF6PZE4if9yLeWF9WLa
	5uA4TOFsbMhCUyN8vECXXGmD7s6nitjB5sxSyJg9L+A+3LzPlgsGpiUxmqBwLdmYBx5qlg
X-Received: by 2002:a05:620a:288d:b0:93f:643f:4f5b with SMTP id af79cd13be357-94d4924c6bbmr45662085a.48.1797365394659;
        Tue, 15 Dec 2026 12:09:54 -0800 (PST)
Received: from fedora (ec2-52-70-167-183.compute-1.amazonaws.com. [52.70.167.183])
        by smtp.gmail.com with ESMTPSA id af79cd13be357-94d3f26c51csm23112685a.36.2026.12.15.12.09.54
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 12:09:54 -0800 (PST)
From: Stephen Smalley <stephen.smalley.work@gmail.com>
To: selinux@vger.kernel.org
Cc: plautrba@redhat.com,
	omosnacek@gmail.com,
	jason@perfinion.com,
	jwcart2@gmail.com,
	cathy.hu@suse.com,
	Stephen Smalley <stephen.smalley.work@gmail.com>
Subject: [PATCH v3 02/42] libselinux: test unknown classes and permissions in selinux_check_access()
Date: Tue, 15 Dec 2026 15:08:57 -0500
Message-ID: <20261215200938.397364-2-stephen.smalley.work@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261215200938.397364-1-stephen.smalley.work@gmail.com>
References: <20261215200938.397364-1-stephen.smalley.work@gmail.com>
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

Cover how selinux_check_access() treats a class or permission that the
policy does not define when deny_unknown is set: it is denied in enforcing
mode and allowed in permissive mode, a mode fixed with AVC_OPT_SETENFORCE
before the first check is kept, and in netlink fallback mode a lost
setenforce notification does not matter.

The test uses a scratch selinuxfs with a status page, and the cases fail
without commits 0d8c770ad74e ("libselinux: Allow unknown permissions in
permissive mode"), b2419af80406 ("libselinux: do not reopen a running AVC
in selinux_check_access()") and 220989cfab93 ("libselinux: use the current
enforcing mode for unknown perms in fallback mode") respectively.

Signed-off-by: Stephen Smalley <stephen.smalley.work@gmail.com>
---
 libselinux/tests/.gitignore                  |   1 +
 libselinux/tests/Makefile                    |   7 +-
 libselinux/tests/test_check_access_unknown.c | 199 +++++++++++++++++++
 3 files changed, 206 insertions(+), 1 deletion(-)
 create mode 100644 libselinux/tests/test_check_access_unknown.c

diff --git a/libselinux/tests/.gitignore b/libselinux/tests/.gitignore
index ff1c6a7314c4..38b3abd51d7a 100644
--- a/libselinux/tests/.gitignore
+++ b/libselinux/tests/.gitignore
@@ -21,3 +21,4 @@ test-restorecon-digest
 /test-regex-context-lifetime
 /test-context-level
 /test-avc-stale-locks
+/test-check-access-unknown
diff --git a/libselinux/tests/Makefile b/libselinux/tests/Makefile
index 96fbae27c416..29eb975ad63a 100644
--- a/libselinux/tests/Makefile
+++ b/libselinux/tests/Makefile
@@ -26,7 +26,7 @@ test: test-context-level
 test-context-level: test_context_level.c ../src/libselinux.a
 	$(CC) $(CPPFLAGS) $(CFLAGS) $(LDFLAGS) -o $@ $^ -Wl,--wrap=getcon,--wrap=security_check_context,--wrap=context_new,--wrap=context_range_set,--wrap=context_to_str $(PCRE_LDLIBS) -ldl -pthread
 
-test: test-restorecon-digest test-restorecon-errors test-restorecon-errno test-restorecon-exclude test-restorecon-xdev test-label-init-oom test-label-merge test-substitution-hash test-substitution-restorecon test-readable-fallback test-digest-inputs test-load-policy-version test-auxiliary-duplicates test-android-specfiles test-regex-tls test-policy-root-boundary test-match-limit test-avc-lock-failure test-descendant-oom test-regex-context-lifetime test-avc-stale-locks
+test: test-restorecon-digest test-restorecon-errors test-restorecon-errno test-restorecon-exclude test-restorecon-xdev test-label-init-oom test-label-merge test-substitution-hash test-substitution-restorecon test-readable-fallback test-digest-inputs test-load-policy-version test-auxiliary-duplicates test-android-specfiles test-regex-tls test-policy-root-boundary test-match-limit test-avc-lock-failure test-descendant-oom test-regex-context-lifetime test-avc-stale-locks test-check-access-unknown
 	./test-restorecon-digest
 	./test-restorecon-errors
 	./test-restorecon-errno
@@ -50,6 +50,7 @@ test: test-restorecon-digest test-restorecon-errors test-restorecon-errno test-r
 	./test-regex-context-lifetime ../src/libselinux.so.1
 	./test-context-level
 	./test-avc-stale-locks
+	./test-check-access-unknown
 
 clean:
 	rm -f test-context-level
@@ -64,6 +65,7 @@ clean:
 	rm -f test-descendant-oom
 	rm -f test-regex-context-lifetime
 	rm -f test-avc-stale-locks
+	rm -f test-check-access-unknown
 
 test-restorecon-exclude: test_restorecon_exclude.c ../src/libselinux.a
 	$(CC) $(CPPFLAGS) $(CFLAGS) $(LDFLAGS) -o $@ $^ $(addprefix -Wl$(COMMA)--wrap=,$(EXCLUDE_WRAPS)) $(PCRE_LDLIBS) -ldl -pthread
@@ -115,6 +117,9 @@ test-avc-lock-failure: test_avc_lock_failure.c ../src/libselinux.a
 test-avc-stale-locks: test_avc_stale_locks.c ../src/libselinux.a
 	$(CC) $(CPPFLAGS) $(CFLAGS) $(LDFLAGS) -o $@ $^ -Wl,--wrap=malloc,--wrap=pthread_mutex_init,--wrap=pthread_mutex_destroy,--wrap=pthread_mutex_lock $(PCRE_LDLIBS) -ldl -pthread
 
+test-check-access-unknown: test_check_access_unknown.c ../src/libselinux.a
+	$(CC) $(CPPFLAGS) $(CFLAGS) $(LDFLAGS) -o $@ $^ -Wl,--wrap=is_selinux_enabled,--wrap=avc_netlink_open,--wrap=avc_netlink_check_nb $(PCRE_LDLIBS) -ldl -pthread
+
 test-descendant-oom: test_descendant_oom.c ../src/libselinux.a
 	$(CC) $(CPPFLAGS) $(CFLAGS) $(LDFLAGS) -o $@ $^ -Wl,--wrap=malloc,--wrap=calloc,--wrap=free,--wrap=getxattr $(PCRE_LDLIBS) -ldl -pthread
 
diff --git a/libselinux/tests/test_check_access_unknown.c b/libselinux/tests/test_check_access_unknown.c
new file mode 100644
index 000000000000..1cd89008ed4b
--- /dev/null
+++ b/libselinux/tests/test_check_access_unknown.c
@@ -0,0 +1,199 @@
+#define _GNU_SOURCE
+#undef NDEBUG
+#include <assert.h>
+#include <errno.h>
+#include <ftw.h>
+#include <stdint.h>
+#include <stdio.h>
+#include <stdlib.h>
+#include <string.h>
+#include <sys/stat.h>
+#include <sys/wait.h>
+#include <unistd.h>
+#include <selinux/avc.h>
+#include <selinux/selinux.h>
+
+#define SCON "user_u:user_r:user_t:s0"
+#define TCON "system_u:object_r:etc_t:s0"
+
+int __wrap_is_selinux_enabled(void);
+int __wrap_avc_netlink_open(int blocking);
+int __wrap_avc_netlink_check_nb(void);
+
+static char root[] = "/tmp/check-access-unknown-XXXXXX";
+static unsigned cases;
+
+int __wrap_is_selinux_enabled(void)
+{
+	return 1;
+}
+
+/* A netlink socket on which every notification is lost. */
+int __wrap_avc_netlink_open(int blocking)
+{
+	(void)blocking;
+	return 0;
+}
+
+int __wrap_avc_netlink_check_nb(void)
+{
+	return 0;
+}
+
+static int __attribute__((format(printf, 2, 3))) quiet(int type,
+						       const char *fmt, ...)
+{
+	(void)type;
+	(void)fmt;
+	return 0;
+}
+
+static void put(const char *name, const void *data, size_t len)
+{
+	char path[128], *slash;
+	FILE *fp;
+
+	snprintf(path, sizeof(path), "%s/%s", root, name);
+	for (slash = path + strlen(root); (slash = strchr(slash + 1, '/'));) {
+		*slash = '\0';
+		assert(mkdir(path, 0700) == 0 || errno == EEXIST);
+		*slash = '/';
+	}
+	/* keep the inode: the status page may be mapped */
+	fp = fopen(path, access(path, F_OK) == 0 ? "r+" : "w");
+	assert(fp && fwrite(data, 1, len, fp) == len && fclose(fp) == 0);
+}
+
+/* What setenforce changes: the enforce file and the status page. */
+static void set_mode(int enforcing)
+{
+	static uint32_t sequence;
+	const uint32_t page[5] = { 1, sequence += 2, (uint32_t)enforcing, 1,
+				   1 };
+
+	put("enforce", enforcing ? "1" : "0", 1);
+	put("status", page, sizeof(page));
+}
+
+static void set_deny_unknown(int deny)
+{
+	put("deny_unknown", deny ? "1" : "0", 1);
+}
+
+static void open_avc(const char *enforcing)
+{
+	const struct selinux_opt opt = { AVC_OPT_SETENFORCE, enforcing };
+
+	assert(avc_open(&opt, 1) == 0);
+}
+
+/* Check an unknown class and an unknown permission of a known class. */
+static void expect_unknown(int allowed)
+{
+	static const char *const unknown[][2] = { { "nosuchclass", "start" },
+						  { "service", "nosuchperm" } };
+	size_t i;
+
+	for (i = 0; i < 2; i++) {
+		errno = 0;
+		assert(selinux_check_access(SCON, TCON, unknown[i][0],
+					    unknown[i][1],
+					    NULL) == (allowed ? 0 : -1));
+		assert(allowed || errno == EINVAL);
+	}
+}
+
+static void follows_system_mode(void)
+{
+	set_mode(1);
+	expect_unknown(0);
+	set_mode(0);
+	expect_unknown(1);
+	set_mode(1);
+	expect_unknown(0);
+	set_deny_unknown(0);
+	expect_unknown(1);
+}
+
+/* AVC_OPT_SETENFORCE fixes the mode, whatever the system mode is. */
+static void fixed_enforcing(void)
+{
+	set_mode(0);
+	open_avc("1");
+	expect_unknown(0);
+	set_mode(1);
+	set_mode(0);
+	expect_unknown(0);
+}
+
+static void fixed_permissive(void)
+{
+	set_mode(1);
+	open_avc(NULL);
+	expect_unknown(1);
+	set_mode(0);
+	set_mode(1);
+	expect_unknown(1);
+}
+
+/* Without a status page the mode must not depend on notifications. */
+static void lost_notification(void)
+{
+	char path[128];
+
+	set_mode(1);
+	snprintf(path, sizeof(path), "%s/status", root);
+	assert(unlink(path) == 0);
+	assert(selinux_status_open(1) == 1);
+	expect_unknown(0);
+	put("enforce", "0", 1);
+	expect_unknown(1);
+	put("enforce", "1", 1);
+	expect_unknown(0);
+}
+
+static int rm(const char *path, const struct stat *sb, int flag,
+	      struct FTW *ftw)
+{
+	(void)sb;
+	(void)flag;
+	(void)ftw;
+	return remove(path);
+}
+
+/* The AVC is opened once per process, so each case needs its own. */
+static void run(void (*test)(void))
+{
+	int status;
+	pid_t pid;
+
+	set_deny_unknown(1);
+	pid = fork();
+	assert(pid >= 0);
+	if (pid == 0) {
+		test();
+		_exit(0);
+	}
+	assert(waitpid(pid, &status, 0) == pid);
+	assert(WIFEXITED(status) && WEXITSTATUS(status) == 0);
+	cases++;
+}
+
+int main(void)
+{
+	assert(mkdtemp(root));
+	put("class/service/index", "2", 1);
+	put("class/service/perms/start", "1", 1);
+	set_selinuxmnt(root);
+	selinux_set_callback(SELINUX_CB_LOG,
+			     (union selinux_callback){ .func_log = quiet });
+
+	run(follows_system_mode);
+	run(fixed_enforcing);
+	run(fixed_permissive);
+	run(lost_notification);
+
+	assert(nftw(root, rm, 8, FTW_DEPTH | FTW_PHYS) == 0);
+	printf("unknown classes and permissions: %u cases passed\n", cases);
+	return 0;
+}
-- 
2.56.1

