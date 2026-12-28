Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.222.177
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798492117;
	b=SK4IWxur0JpvpH19U8PLYnH6G4H2He/1kIlNtrm7vdn3ttpRC7bJufvjyAM6bnqWVkpG
	 1UFF2NDPWHbNOLtzk0dMBhw/kp23bp/mqFMtUsHXaGZL+4S3EjyJsbPyxVfCIevmA5wXR
	 YAWqjRUt8SsyIR209LGUgGY8Q306+9l1pX1rzeJ9Kb5qkBUX8mKew/X7WcvX27/seIIxv
	 Mloyr4trZ6G6V+MvFuSlISolU58BscWMAym77NEIaqwa1wAvWC6ARy1AShu45WR/hNy6Q
	 7lMroM+JoYGHkRFcgE5L439vo+xDFZvV6Hj0fCxYPr6G7+KnCHgn68o2DjctgM6+qxQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798492117;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=Rix6ovV7BuV2+x4ZcvUaWV7C+CzbN6LBev4EoQBvfs0=;
	b=gpyTPZ/X1tVTsd0lLhLIAmAblYc+e4ciQCGgzoipWZ4OkDonHqjTPXhN7notwhtqN2z2
	 1x/7HCbx+iy98L+EF8kwPq/JBcfUrafb6GMFHANPOykkzTOWUfWRfNKplTsSfpP8jirJ0
	 LQgI44YSVgNj7H2B8pw9lH8aZAHxHcESlAna6e/k36koBkYGMveO95nMOcagkPw8V4lEI
	 /TBVkXca7iYRuhKnLelai35tcS6UkQS4oo6crkJt5MdD6OBACZ6RNI55VCs45qA6rrgfS
	 ylbmc87ckcC47QEYudWg2TUIjqH4SB7e6MMNSoUpZcSeTWnfFODN0c70ivtn6dfhDTA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=PUjFKVra;
	arc=none smtp.remote-ip=209.85.222.177
Received: from mail-qk1-f177.google.com (mail-qk1-f177.google.com [209.85.222.177])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7A2DD606A31F
	for <selinux@vger.kernel.org>; Mon, 28 Dec 2026 21:08:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7A2DD606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=PUjFKVra
Received: by mail-qk1-f177.google.com with SMTP id af79cd13be357-94c9138f7edso725162985a.1
        for <selinux@vger.kernel.org>; Mon, 28 Dec 2026 13:08:37 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798492116; x=1799096916; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Rix6ovV7BuV2+x4ZcvUaWV7C+CzbN6LBev4EoQBvfs0=;
        b=PUjFKVraQQf0YRbp0AtFzZssozK5Yv2wAojkoSm1JIGnujxSqainhJNc3URkiPYfOe
         V/+YdgmZq/uHztRD1aSyVYpWn+c8a6zD6k0dJeJOMBXriGappHwnDn+0tce6nj3xi09J
         GrhI/uCfq8NMvfaGZqHO3aJwsjXHqQbOYX0ZH4nGAhh32CYGGU33tluomOMsalJzcQdJ
         dGW3VUHh+CdNb1nnkiOLWeMUaMe4hy6MsU1Ip2bFtiGkUTBEBqTp8SVx89tmJAa1NDb6
         /DHb3a15850mDSVjQ3NsZREZ1jh4x099HqOfruU6sMi3MZwLSe5cLmGDh/bMrEutx0MN
         aZZQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798492116; x=1799096916;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=Rix6ovV7BuV2+x4ZcvUaWV7C+CzbN6LBev4EoQBvfs0=;
        b=2jFmj0imW0JNWxaFuyQt3pqBOeCrld7pqnX7BDUopOSCvGker1NqxV+efjkBht+Gj2
         FdmibVCIXRicxo/2rLlneg3UnPIK+ATfg3O+oiYuyPL6WHRsHsk3XQyK/m9DS63848zr
         APwf0oJ4xe5JYmw00M1JN+PB3BsVPcU59etWRUzwkdvC6WOM3zERNN69fQ3KzLo8vtOB
         oN/vXK1gFKezas5uQApO6pvNuVmML8Lpyn7zfceDO05rZfdMOZ4fydaIxziNh/hXWimm
         Tk4u/l/t22XQL66rcUfifxjwknfhazG5pcvnOdLo76gob+qVADXvZSapXrU4CXfyRBkL
         /Z/w==
X-Gm-Message-State: AB4q+uE7KUEDks1gWLvkY1Pv5eJQ57y7qlKntqLydmy2yA+83bY3oPyB
	GSRc8ePP5TUEpkFTuLknJIbnXxVk1GrBlZAl4l8tME4fkTbyqyOyv6zU0Ch4Ywxj
X-Gm-Gg: AZFdTZdtk+FW/MwAVEURnnPpqsn7yjAOyDcBjp6fCso/4yajf0DnQTC2fUeA8I6tG86
	yO/Ie4y8ZXDFuClUk/9MNoKmwf2N+n9rz+POUoRIdxvyXJCEzCPYD/QDbAKsCvgiKrUnqViDDQ/
	2zX2tbSfebm6CfGayFlK1ipqbL8MIkmYMM90EfD1elg3XpFy6nvjCzpE4eXNzuLVEVACm8VzVex
	JZanjTvOE4HiI6W5lYjxPadfvRyrwgrVBne5EYcHVzOLq2DeSUEVI8OmxgKFxsEL7rhFklP5lAM
	yPySV5SFnTlwOESNmDX2Enx4D8KbeX2ccNHaKGF27628V/VcZEZd+UbCenfH/P7vHyGEyu3hf2o
	9ZrsCTt7h2uAJ/ol6tnC2Dc83zXRN12owN6Rvc/uHtud3YnWp5mZ7NYXhZI27OE9jdCojNStwps
	/JzXiNq/byIJnVzRjvBjai530BYMXUONhJUOvqtaTZn7bnrJDuonwo2iPlYGJluWP1q6YSITOcu
	GSKPHoy2STXb2ZyetEWa9swlMnhpALERcH6qMyjSKDPIoApGKze77018NRmrrn8zoLMGeohENwx
	+oEfZBGGLsb2DmFofFn0C7YGjHBsBaq8SjmJvS/5eXQiIhQALkA9aCzxP8xiPJbs8xulvagBjTe
	coavLWjY4lSQhy9T0POy3eKm6ageK4kLIcOOZfP4MIyXQ2eZ72Qrk8mGgcrjV2qxjfQAO3wBAMO
	0uP1iUiPyI7RVqz72mhT37uvr+3N7RtGDaecwoEN7FfJHrIX3otJNB6hi4CohzJW+dJdcpM5UkD
	aKNEzOZE8pRs9oJsQ==
X-Received: by 2002:a05:620a:f04:b0:94a:934:6e97 with SMTP id af79cd13be357-9562be121f0mr3732989485a.50.1798492116314;
        Mon, 28 Dec 2026 13:08:36 -0800 (PST)
Received: from fedora (ec2-52-70-167-183.compute-1.amazonaws.com. [52.70.167.183])
        by smtp.gmail.com with ESMTPSA id af79cd13be357-951df9f7de6sm2206175685a.26.2026.12.28.13.08.35
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 28 Dec 2026 13:08:36 -0800 (PST)
From: Stephen Smalley <stephen.smalley.work@gmail.com>
To: selinux@vger.kernel.org
Cc: plautrba@redhat.com,
	omosnacek@gmail.com,
	jason@perfinion.com,
	jwcart2@gmail.com,
	cathy.hu@suse.com,
	Stephen Smalley <stephen.smalley.work@gmail.com>
Subject: [PATCH 144/423] libselinux: get_ordered_context_list(): fail if a context cannot be checked
Date: Mon, 28 Dec 2026 16:01:35 -0500
Message-ID: <20261228210648.3758819-144-stephen.smalley.work@gmail.com>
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

If the check of a candidate context fails for a reason other than the
context, such as no free file descriptor or no memory,
get_ordered_context_list() leaves the candidate out as if the policy
had refused it, and returns success.  The caller gets the candidates
that follow it, or, if none is left, only the failsafe context;
nothing is logged.  A process with one free descriptor gets the
failsafe context for every user, since the candidates are checked
while the file with them is open and the failsafe one is not.

The same holds for get_default_context() and the other functions that
are built on the list.

get_context_user() does not look at errno when
security_check_context() fails.  Take only EINVAL and ENOENT for a
context that is not valid, log any other error and let the functions
fail with it.

Reference: ANT-2026-TE1CG2QU
Fixes: 1f89c4e7879f ("libselinux: Eliminate use of security_compute_user()")
Signed-off-by: Stephen Smalley <stephen.smalley.work@gmail.com>
---
 libselinux/src/get_context_list.c             |  31 ++-
 libselinux/tests/.gitignore                   |   1 +
 libselinux/tests/Makefile                     |   6 +
 libselinux/tests/test_context_check_failure.c | 246 ++++++++++++++++++
 4 files changed, 283 insertions(+), 1 deletion(-)
 create mode 100644 libselinux/tests/test_context_check_failure.c

diff --git a/libselinux/src/get_context_list.c b/libselinux/src/get_context_list.c
index 06cec418b442..31fee474159f 100644
--- a/libselinux/src/get_context_list.c
+++ b/libselinux/src/get_context_list.c
@@ -119,7 +119,7 @@ static int get_context_user(FILE *fp, context_t fromcon, const char *user,
 	char *usercon_str2;
 	context_t usercon;
 
-	int rc;
+	int rc, saved_errno;
 
 	errno = EINVAL;
 
@@ -260,6 +260,19 @@ static int get_context_user(FILE *fp, context_t fromcon, const char *user,
 			usercon_str2 = NULL;
 			new_reachable[*nreachable + 1] = NULL;
 			*nreachable += 1;
+		} else if (errno != EINVAL && errno != ENOENT) {
+			/* The context was not rejected: it could not be
+			   checked.  Return -2 so that the caller fails
+			   rather than treat it as unreachable. */
+			saved_errno = errno;
+			selinux_log(SELINUX_ERROR,
+				    "%s: can't check context %s: %m\n",
+				    __FUNCTION__, usercon_str2);
+			free(usercon_str2);
+			context_free(usercon);
+			errno = saved_errno;
+			rc = -2;
+			goto out;
 		}
 		free(usercon_str2);
 		context_free(usercon);
@@ -432,6 +445,10 @@ static int get_ordered_context_list_internal(const char *user,
 		rc = get_context_user(fp, con, user, &reachable, &nreachable);
 
 		fclose_errno_safe(fp);
+		if (rc == -2) {
+			free(fname);
+			goto unchecked;
+		}
 		if (rc < 0 && errno != ENOENT) {
 			selinux_log(
 				SELINUX_ERROR,
@@ -446,6 +463,8 @@ static int get_ordered_context_list_internal(const char *user,
 		__fsetlocking(fp, FSETLOCKING_BYCALLER);
 		rc = get_context_user(fp, con, user, &reachable, &nreachable);
 		fclose_errno_safe(fp);
+		if (rc == -2)
+			goto unchecked;
 		if (rc < 0 && errno != ENOENT) {
 			selinux_log(
 				SELINUX_ERROR,
@@ -488,4 +507,14 @@ failsafe:
 	}
 	nreachable = 1; /* one context in the list */
 	goto out;
+
+unchecked:
+	/* A candidate context could not be checked, which does not make it
+	   unreachable: fail instead of returning the contexts that follow it
+	   or the failsafe context in its place. */
+	freeconary(reachable);
+	reachable = NULL;
+	nreachable = 0;
+	rc = -1;
+	goto out;
 }
diff --git a/libselinux/tests/.gitignore b/libselinux/tests/.gitignore
index a04f45e3f5bc..e3d5767adea1 100644
--- a/libselinux/tests/.gitignore
+++ b/libselinux/tests/.gitignore
@@ -46,6 +46,7 @@ test-restorecon-digest
 /test-digest-rule-order
 /test-restorecon-foreign-proc
 /test-avc-open-setenforce
+/test-context-check-failure
 /test-label-init-failure
 /test-compare-order
 /test-validate-lifetime
diff --git a/libselinux/tests/Makefile b/libselinux/tests/Makefile
index f470e608b90a..79434067fb36 100644
--- a/libselinux/tests/Makefile
+++ b/libselinux/tests/Makefile
@@ -76,6 +76,7 @@ test: test-restorecon-digest test-restorecon-errors test-restorecon-errno test-r
 	./test-digest-rule-order
 	./test-restorecon-foreign-proc
 	./test-avc-open-setenforce
+	./test-context-check-failure
 	./test-label-init-failure
 	./test-compare-order ../utils/sefcontext_compile
 	./test-validate-lifetime
@@ -83,6 +84,7 @@ test: test-restorecon-digest test-restorecon-errors test-restorecon-errno test-r
 
 clean:
 	rm -f test-avc-open-setenforce
+	rm -f test-context-check-failure
 	rm -f test-context-level
 	rm -f test-restorecon-digest test-restorecon-errors test-restorecon-errno test-restorecon-exclude test-restorecon-xdev test-label-init-oom test-label-merge test-substitution-hash test-substitution-restorecon test-readable-fallback test-digest-inputs
 	rm -f test-restorecon-stale-digest
@@ -262,6 +264,10 @@ test: test-avc-open-setenforce
 test-avc-open-setenforce: test_avc_open_setenforce.c ../src/libselinux.a
 	$(CC) $(CPPFLAGS) $(CFLAGS) $(LDFLAGS) -o $@ $^ -Wl,--wrap=security_getenforce,--wrap=security_compute_av_flags_raw $(PCRE_LDLIBS) -ldl -pthread
 
+test: test-context-check-failure
+test-context-check-failure: test_context_check_failure.c ../src/libselinux.a
+	$(CC) $(CPPFLAGS) $(CFLAGS) $(LDFLAGS) -o $@ $^ -Wl,--wrap=security_check_context $(PCRE_LDLIBS) -ldl -pthread
+
 test: test-label-init-failure
 test-label-init-failure: test_label_init_failure.c android-label.o android-backend.o ../src/libselinux.a
 	$(CC) $(CPPFLAGS) $(CFLAGS) $(LDFLAGS) -o $@ $^ -Wl,--wrap=calloc $(PCRE_LDLIBS) -ldl -pthread
diff --git a/libselinux/tests/test_context_check_failure.c b/libselinux/tests/test_context_check_failure.c
new file mode 100644
index 000000000000..7c56a6527888
--- /dev/null
+++ b/libselinux/tests/test_context_check_failure.c
@@ -0,0 +1,246 @@
+#define _GNU_SOURCE
+#include <assert.h>
+#include <errno.h>
+#include <fcntl.h>
+#include <stdarg.h>
+#include <stdio.h>
+#include <stdlib.h>
+#include <string.h>
+#include <sys/resource.h>
+#include <sys/stat.h>
+#include <unistd.h>
+#include <selinux/context.h>
+#include <selinux/get_context_list.h>
+#include <selinux/selinux.h>
+
+#define FROMCON "system_u:source_r:source_t:s0"
+#define NAPIS 6
+
+int __wrap_security_check_context(const char *con);
+int __real_security_check_context(const char *con);
+
+/* errno for the check of each candidate, 0 if it is valid. */
+static int first_errno, second_errno;
+static int real_check;
+static unsigned int failsafe_checks, logged, cases;
+
+int __wrap_security_check_context(const char *con)
+{
+	int err = 0;
+
+	if (real_check)
+		return __real_security_check_context(con);
+
+	if (strstr(con, ":failsafe_t:"))
+		failsafe_checks++;
+	else if (strstr(con, ":first_t:"))
+		err = first_errno;
+	else
+		err = second_errno;
+	if (err) {
+		errno = err;
+		return -1;
+	}
+	return 0;
+}
+
+static int count_log(int type __attribute__((unused)),
+		     const char *fmt __attribute__((unused)), ...)
+{
+	logged++;
+	return 0;
+}
+
+static void put_file(const char *path, const char *text)
+{
+	FILE *fp = fopen(path, "w");
+
+	assert(fp);
+	assert(fputs(text, fp) >= 0);
+	assert(fclose(fp) == 0);
+}
+
+/*
+ * Returns the number of contexts found and the type of the first one, or -1
+ * with errno set after checking that the caller's pointer was left alone.
+ */
+static int lookup(int api, char *type, size_t type_len)
+{
+	char *sentinel = (char *)&cases;
+	char *one = sentinel;
+	char **list = (char **)&cases;
+	context_t con;
+	int rc, saved_errno;
+
+	failsafe_checks = logged = 0;
+	errno = 0;
+	switch (api) {
+	case 0:
+		rc = get_ordered_context_list("test_u", FROMCON, &list);
+		break;
+	case 1:
+		rc = get_ordered_context_list_with_level("test_u", "s0",
+							 FROMCON, &list);
+		break;
+	case 2:
+		rc = get_default_context("test_u", FROMCON, &one);
+		break;
+	case 3:
+		rc = get_default_context_with_level("test_u", "s0", FROMCON,
+						    &one);
+		break;
+	case 4:
+		rc = get_default_context_with_role("test_u", "session_r",
+						   FROMCON, &one);
+		break;
+	default:
+		rc = get_default_context_with_rolelevel("test_u", "session_r",
+							"s0", FROMCON, &one);
+		break;
+	}
+	saved_errno = errno;
+	cases++;
+
+	if (rc < 0) {
+		assert(rc == -1);
+		assert(one == sentinel && list == (char **)&cases);
+		errno = saved_errno;
+		return -1;
+	}
+	if (api < 2) {
+		assert(rc > 0 && list[rc] == NULL);
+		one = strdup(list[0]);
+		assert(one);
+		freeconary(list);
+	} else {
+		assert(rc == 0);
+		rc = 1;
+	}
+	con = context_new(one);
+	assert(con);
+	assert(!strcmp(context_user_get(con), "test_u"));
+	assert(!strcmp(context_role_get(con), "session_r"));
+	assert(strlen(context_type_get(con)) < type_len);
+	strcpy(type, context_type_get(con));
+	context_free(con);
+	freecon(one);
+	return rc;
+}
+
+/* Leave the process with exactly one descriptor it can still open. */
+static void one_free_descriptor(struct rlimit *saved)
+{
+	struct rlimit limit;
+	int fd = open("/dev/null", O_RDONLY);
+
+	assert(fd >= 0);
+	assert(close(fd) == 0);
+	assert(getrlimit(RLIMIT_NOFILE, saved) == 0);
+	limit = *saved;
+	limit.rlim_cur = fd + 1;
+	assert(setrlimit(RLIMIT_NOFILE, &limit) == 0);
+}
+
+int main(void)
+{
+	static const struct {
+		int first_errno, second_errno;
+		int count; /* list length, or -1 and the errno below */
+		const char *type; /* of the first context */
+		int error;
+	} checks[] = {
+		{ 0, 0, 2, "first_t", 0 },
+		{ EINVAL, 0, 1, "second_t", 0 },
+		/* Every candidate rejected, or no selinuxfs: failsafe. */
+		{ EINVAL, EINVAL, 1, "failsafe_t", 0 },
+		{ ENOENT, ENOENT, 1, "failsafe_t", 0 },
+		/* A candidate that could not be checked: no answer. */
+		{ EMFILE, EMFILE, -1, "", EMFILE },
+		{ ENOMEM, 0, -1, "", ENOMEM },
+		{ 0, EACCES, -1, "", EACCES },
+		{ EINVAL, ENFILE, -1, "", ENFILE },
+	};
+	const char *entries =
+		"source_r:source_t:s0 session_r:first_t:s0 session_r:second_t:s0\n";
+	char root[] = "/tmp/selinux-context-check-XXXXXX";
+	char contexts[256], users[256], user[256], defaults[256], failsafe[256];
+	char selinuxfs[256], check[256], type[64];
+	union selinux_callback cb = { .func_log = count_log };
+	struct rlimit saved;
+	int rc;
+
+	assert(mkdtemp(root));
+	assert(snprintf(contexts, sizeof(contexts), "%s/contexts", root) > 0);
+	assert(snprintf(users, sizeof(users), "%s/contexts/users", root) > 0);
+	assert(snprintf(user, sizeof(user), "%s/contexts/users/test_u", root) >
+	       0);
+	assert(snprintf(defaults, sizeof(defaults),
+			"%s/contexts/default_contexts", root) > 0);
+	assert(snprintf(failsafe, sizeof(failsafe),
+			"%s/contexts/failsafe_context", root) > 0);
+	assert(snprintf(selinuxfs, sizeof(selinuxfs), "%s/selinuxfs", root) >
+	       0);
+	assert(snprintf(check, sizeof(check), "%s/selinuxfs/context", root) >
+	       0);
+	assert(mkdir(contexts, 0700) == 0);
+	assert(mkdir(users, 0700) == 0);
+	assert(mkdir(selinuxfs, 0700) == 0);
+	assert(selinux_set_policy_root(root) == 0);
+	selinux_set_callback(SELINUX_CB_LOG, cb);
+	put_file(failsafe, "session_r:failsafe_t:s0\n");
+
+	/* The candidates come from the per-user file, then the global one. */
+	for (int global = 0; global < 2; global++) {
+		put_file(user, global ? "" : entries);
+		put_file(defaults, global ? entries : "");
+		for (size_t i = 0; i < sizeof(checks) / sizeof(checks[0]); i++)
+			for (int api = 0; api < NAPIS; api++) {
+				int fallback =
+					!strcmp(checks[i].type, "failsafe_t");
+
+				first_errno = checks[i].first_errno;
+				second_errno = checks[i].second_errno;
+				rc = lookup(api, type, sizeof(type));
+				assert(failsafe_checks == (unsigned)fallback);
+				if (checks[i].count < 0) {
+					assert(rc == -1);
+					assert(errno == checks[i].error);
+					assert(logged);
+					continue;
+				}
+				assert(rc == (api < 2 ? checks[i].count : 1));
+				assert(!strcmp(type, checks[i].type));
+			}
+	}
+
+	/*
+	 * The same with the real check against a stand-in for selinuxfs that
+	 * accepts every context. The configuration file is open while its
+	 * candidates are checked, the failsafe one is not: with a single free
+	 * descriptor only the failsafe context can be checked.
+	 */
+	put_file(check, "");
+	set_selinuxmnt(selinuxfs);
+	real_check = 1;
+	for (int api = 0; api < NAPIS; api++) {
+		rc = lookup(api, type, sizeof(type));
+		assert(rc == (api < 2 ? 2 : 1) && !strcmp(type, "first_t"));
+
+		one_free_descriptor(&saved);
+		rc = lookup(api, type, sizeof(type));
+		assert(rc == -1 && errno == EMFILE);
+		assert(logged);
+		assert(setrlimit(RLIMIT_NOFILE, &saved) == 0);
+	}
+
+	assert(unlink(check) == 0);
+	assert(rmdir(selinuxfs) == 0);
+	assert(unlink(user) == 0);
+	assert(unlink(defaults) == 0);
+	assert(unlink(failsafe) == 0);
+	assert(rmdir(users) == 0);
+	assert(rmdir(contexts) == 0);
+	assert(rmdir(root) == 0);
+	printf("PASS %u context-check cases\n", cases);
+	return 0;
+}
-- 
2.56.1

