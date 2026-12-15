Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.160.178
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797367678;
	b=dL9wcyIlkr+ur7lSfFE0slj/m1fPrKSKtFvT1WEvh4q61oGcqqh9Ij0ocPQ8tbvJYII7
	 Q2++ajLa+E/SlrqsJqq1JwGaaYEESfah/dAbg7xotIptRQTsqfMH9LLw9dbWZryw1vRVJ
	 7fSL+gccYkoW2Dejqs9h/fXL1vfCmK3SFYt3TrktmN1WrF57X5HuT+kEk87DU3HvW6pXl
	 /MaiHDnGouWg1r4kFJJ1rwQOtURoriuM6TTmk4cQeZ1YEUDFKywXR7DruWqWPnOU8iqGb
	 VdfqD6E1zcj2PxaD1Jr+FleM5lXh6NgRbsy3zn5hAm2xiEKT6Ot9VGo5ZsNvxcBydow==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797367678;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=ESx3+fyCebrEyzj7NMc50JXm7+nOgYma/9S2l5TW3Cs=;
	b=DhTl5s6kSibMiCxr74I/QN/ZcPxjnh1w7OAWZZWhSowPHKe4F2iOEC3iIQoEggeLDWa+
	 VvRLs83F+FllMoL6NKR/TG7NqrUYv/D+5DXYu8DLXb083VZ5UPjsB4tK1Yc2vnrWcDg1q
	 C++eWGc4tqW0tEjdI5WXLYpq1Y/wqn5WYNyH0TblrfH59czDXeF8Ww/MUpKeIEEdIfTeX
	 beMoNgkhaKrJRjHJ88BrgyE82auZGEmrv1FlfLsIGZ50z1G+eZyOoEeYBE1chSmjQlNR+
	 NthPk0RYpr5dzsKwzTHgwQQlvfgBLRjRizRZ3Q/0RRzomSaNBxolIGXRQ/wKi3vvBGA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=B157dPkd;
	arc=none smtp.remote-ip=209.85.160.178
Received: from mail-qt1-f178.google.com (mail-qt1-f178.google.com [209.85.160.178])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DF863606A31D
	for <selinux@vger.kernel.org>; Tue, 15 Dec 2026 20:47:57 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DF863606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=B157dPkd
Received: by mail-qt1-f178.google.com with SMTP id d75a77b69052e-5603b5ce4e7so6607481cf.0
        for <selinux@vger.kernel.org>; Tue, 15 Dec 2026 12:47:57 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797367677; x=1797972477; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=ESx3+fyCebrEyzj7NMc50JXm7+nOgYma/9S2l5TW3Cs=;
        b=B157dPkd0OkHYeY7sjtWSNWNHc+X5+B/XN2Z/ovA3Ka6zqV8XHJ0C6fNztRCEKCSed
         Y+kQ1uLprJGDQJlpN8e5rYWRVMQqxtR5buHySpX3y87wfGPnpsJni7Wqu4oCHGZs8/Mq
         gMZyIc0sA4qIpHjaIIlUf0Q3f5TFcgvTvy4x4YFT0MDf1O/QtYAp2YYgXD36C9QOD6zA
         Kr+LeRn9DnqQYSYGoOKSnTCrjOTQbRQkv9TM/N79I3ZRxZeINoqrpc+ChS+PvpINzOko
         WCguvIBXZT9ZORIY41Nl1E56NqgiwgfcwMVnSJDt6b9G+2jJntk1/4nBEdi2Q/D5tTx/
         uhfA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797367677; x=1797972477;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ESx3+fyCebrEyzj7NMc50JXm7+nOgYma/9S2l5TW3Cs=;
        b=wtam6a0WSxuHOqRy1y5499hBV6L8IGh1rxa0nn1HiyKY16g+uRPvT0H50Tqxh5oOLD
         qgrPhvcmRNaYLa/Bd+3acak9QtDvsHhqYHsU79WtVNFCkxkwC+4qDxxUahem1t3rp4lw
         w/PCZjNshf/xzPmsvX6Q1hX1N9MtgcfE7WtoVkB9hZByGnQy/NFayBEQSgiS5AIe0h8K
         pOHjOXBWSiQKzzWAymNiM2KQV3z3NulyVZF+xBZeFrdcy9ojD1qup3gDEdZ0/pRaU6Ue
         M1Oyhp5UUkaDUXpTi8pXL9HbC1JvAcQacxuQIbJBBoUT2luB76m/WxWIo8/wVfO9YgkG
         MXsQ==
X-Gm-Message-State: AB4q+uEw/wBS/tEsAH3u0u0wHRu/cwCLyUBnqtvo9EflXCGOzNBNhyVi
	RGkYiV8mqEFY096zLyjHndzDqNFn/k/V/tY3DfdFgpAbSdBhtE+IDXr7vE+g4mZu
X-Gm-Gg: AZFdTZcX0VP4j1tuYwz0nT27VrfYH6iN1aXkJef3VVrae4/O+4Lu39FcqcZcipy0A/r
	Obbe+oQNe4Cm2bARDtDm5qBv0SaczSctLct7d9/+C/CCy1M5DcCooqH9ANDv6970YsgzLghaVEb
	Xk0zrSUfRBlq+MYVakJFI2KQXES80u+yKcKa08D84pQGUMwB5zEHZl8Zxyo8Nkw4TjXZpNIUvaX
	B7r3lHzl/0ipp9DK5kAcvVx1qDD/3/MNMvCIQotpnqX0rTdHDmPAff8NTp8S/xEb1+U0eLBR1rP
	DulgVmkcbwQY3QTcdZB0APxAKjXv29Y7p67i39Gr9RmxnoLOwaGe6DFxf1hBOt3fnKAbaOoSSw7
	0+0WnXDitelXzKVI9KhHjV/vw9RzdALE6HsIWhwrVwJzfE2OFW7LnU9f/csuLCMqV8Ncsw3X04k
	Z34TCPaG/7P6MonTzBf8xRJ2m43h4ymO5reIWQ/rF89Zdn9Y6xmdajNGj4DtokHd7NPPhT8zLeF
	X3Q283hRrD6DQnv/DJwqWDMhtgEu2D8gtXf4UYjx6dcuTJrTCIp6w2HDnmhDNkZGSP/TQ9ejt6g
	udkV76WTyjA2PP38pVdgTYFiYpQpVmpCTebyc9dj25PpSPTAZrq3XgHHJlDwf0Yd/nacGJYZrsU
	lPqQ7uI6lMcZW+NVKRYTKqxgocrw3gdy9DvAfxc74CIFibRYP1JGEjTZupTiyUrNQgyeI2Ygtzq
	8i2zNodW+WzwcrpKmSTWGi0KdVnaM3BCAnwj0/iip94hpGWaneKx6rzkxvyhVemZYrVEb0
X-Received: by 2002:a05:620a:44d2:b0:93c:2c15:e510 with SMTP id af79cd13be357-94d46a994a4mr67472685a.37.1797367676650;
        Tue, 15 Dec 2026 12:47:56 -0800 (PST)
Received: from fedora (ec2-52-70-167-183.compute-1.amazonaws.com. [52.70.167.183])
        by smtp.gmail.com with ESMTPSA id af79cd13be357-94d3eb8a4c1sm30682285a.31.2026.12.15.12.47.56
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 12:47:56 -0800 (PST)
From: Stephen Smalley <stephen.smalley.work@gmail.com>
To: selinux@vger.kernel.org
Cc: plautrba@redhat.com,
	omosnacek@gmail.com,
	jason@perfinion.com,
	jwcart2@gmail.com,
	cathy.hu@suse.com,
	Stephen Smalley <stephen.smalley.work@gmail.com>
Subject: [PATCH 1/2] libselinux: fail getseuserbyname() when seusers cannot be read
Date: Tue, 15 Dec 2026 15:47:36 -0500
Message-ID: <20261215204737.557745-1-stephen.smalley.work@gmail.com>
X-Mailer: git-send-email 2.56.1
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

getseuserbyname() takes every failure to open seusers as "there are no
mappings" and returns the Linux user name as the SELinux user, e.g. with
EMFILE in a process that has no descriptor left. For some names, like
root, such an SELinux user can exist. It also takes a read error for the
end of the file. libsemanage writes the entries of users after
__default__, so a user with an entry of their own then gets the default
mapping instead.

Use the Linux user name only if seusers does not exist, and fail with the
error otherwise. Fail as well if reading stops before the end of the file,
unless the entry for the user was already found: that one overrides all
others.

This includes EACCES. A caller that may not read seusers was given the
Linux user name until now and gets an error instead.

Add cases for these failures to test-seuser-group-lookup, and document
them in getseuserbyname(3).

This can be squashed into patch 25/42 of the v3 series, "libselinux: fail
getseuserbyname() when a user or group lookup fails", which does the same
for the lookups of the user and its groups.

Fixes: 13cd4c896068 ("initial import from svn trunk revision 2950")
Signed-off-by: Stephen Smalley <stephen.smalley.work@gmail.com>
---
 libselinux/man/man3/getseuserbyname.3       | 10 +++
 libselinux/src/seusers.c                    | 20 ++++-
 libselinux/tests/Makefile                   |  2 +-
 libselinux/tests/test_seuser_group_lookup.c | 88 ++++++++++++++++++++-
 4 files changed, 115 insertions(+), 5 deletions(-)

diff --git a/libselinux/man/man3/getseuserbyname.3 b/libselinux/man/man3/getseuserbyname.3
index c231e65fb281..5bd2e88ef914 100644
--- a/libselinux/man/man3/getseuserbyname.3
+++ b/libselinux/man/man3/getseuserbyname.3
@@ -28,6 +28,16 @@ is set appropriately.
 The errors documented for the
 .BR stat (2)
 system call are also applicable here.
+
+If the
+.I seusers
+file does not exist, the Linux username is returned as the SELinux username,
+with no level.  If the file exists but cannot be opened or read, for example
+because of
+.B EACCES
+or
+.BR EMFILE ,
+the function fails.
 .
 .SH "SEE ALSO"
 .BR selinux "(8)"
diff --git a/libselinux/src/seusers.c b/libselinux/src/seusers.c
index 29d407a881f5..f3012e360b04 100644
--- a/libselinux/src/seusers.c
+++ b/libselinux/src/seusers.c
@@ -252,8 +252,12 @@ int getseuserbyname(const char *name, char **r_seuser, char **r_level)
 		giderr = errno;
 
 	cfg = selinux_policy_fopen(selinux_usersconf_path(), "re");
-	if (!cfg)
+	if (!cfg) {
+		/* Only a missing file means that there are no mappings. */
+		if (errno != ENOENT)
+			return -1;
 		goto nomatch;
+	}
 
 	__fsetlocking(cfg, FSETLOCKING_BYCALLER);
 	while (getline(&buffer, &size, cfg) > 0) {
@@ -302,6 +306,20 @@ int getseuserbyname(const char *name, char **r_seuser, char **r_level)
 		seuser = NULL;
 	}
 
+	/* getline() also returns -1 on an error. An entry for the user, which
+	   overrides the others, may be in the part that was not read. */
+	if (!seuser && (ferror(cfg) || !feof(cfg))) {
+		rc = errno ? errno : EIO;
+		free(buffer);
+		fclose(cfg);
+		free(defaultseuser);
+		free(defaultlevel);
+		free(groupseuser);
+		free(grouplevel);
+		errno = rc;
+		return -1;
+	}
+
 	free(buffer);
 	fclose(cfg);
 
diff --git a/libselinux/tests/Makefile b/libselinux/tests/Makefile
index 72fe801730d1..bbaec69373ae 100644
--- a/libselinux/tests/Makefile
+++ b/libselinux/tests/Makefile
@@ -174,7 +174,7 @@ test-customizable-load: test_customizable_load.c ../src/libselinux.a
 	$(CC) $(CPPFLAGS) $(CFLAGS) $(LDFLAGS) -o $@ $^ -Wl,--wrap=fopen,--wrap=fopen64 $(PCRE_LDLIBS) -ldl -pthread
 
 test-seuser-group-lookup: test_seuser_group_lookup.c ../src/libselinux.a
-	$(CC) $(CPPFLAGS) $(CFLAGS) $(LDFLAGS) -o $@ $^ -Wl,--wrap=is_selinux_mls_enabled,--wrap=getpwnam_r,--wrap=getgrnam_r,--wrap=getgrouplist,--wrap=malloc,--wrap=calloc $(PCRE_LDLIBS) -ldl -pthread
+	$(CC) $(CPPFLAGS) $(CFLAGS) $(LDFLAGS) -o $@ $^ -Wl,--wrap=is_selinux_mls_enabled,--wrap=getpwnam_r,--wrap=getgrnam_r,--wrap=getgrouplist,--wrap=malloc,--wrap=calloc,--wrap=getline,--wrap=__getdelim $(PCRE_LDLIBS) -ldl -pthread
 
 test-none-precedence: test_none_precedence.c ../src/libselinux.a
 	$(CC) $(CPPFLAGS) $(CFLAGS) $(LDFLAGS) -o $@ $^ $(PCRE_LDLIBS) -ldl -pthread
diff --git a/libselinux/tests/test_seuser_group_lookup.c b/libselinux/tests/test_seuser_group_lookup.c
index 846e022f1597..e173d5c48494 100644
--- a/libselinux/tests/test_seuser_group_lookup.c
+++ b/libselinux/tests/test_seuser_group_lookup.c
@@ -7,12 +7,15 @@
 #include <stdio.h>
 #include <stdlib.h>
 #include <string.h>
+#include <sys/resource.h>
+#include <sys/stat.h>
 #include <unistd.h>
 #include <selinux/selinux.h>
 
 /*
  * getseuserbyname() must not treat a failed user or group lookup as "not
  * a member": only an entry for the user itself may still decide the mapping.
+ * Nor may it treat a seusers file that cannot be read as missing or complete.
  * The passwd and group databases are replaced by the fakes below, so the
  * test depends on no host account and changes no host configuration.
  */
@@ -28,6 +31,10 @@ void *__wrap_malloc(size_t size);
 void *__real_malloc(size_t size);
 void *__wrap_calloc(size_t nmemb, size_t size);
 void *__real_calloc(size_t nmemb, size_t size);
+/* getline(3) is an inline wrapper of __getdelim() in optimized glibc builds. */
+ssize_t __real___getdelim(char **line, size_t *n, int delim, FILE *fp);
+ssize_t __wrap___getdelim(char **line, size_t *n, int delim, FILE *fp);
+ssize_t __wrap_getline(char **line, size_t *n, FILE *fp);
 
 #define GID_STAFF 100
 #define GID_CONFINED 200
@@ -45,6 +52,9 @@ enum fault {
 	FAULT_LIST_OOM, /* the group list cannot be allocated */
 	FAULT_LIST_GROWN, /* the group list grew between the two calls */
 	FAULT_LIST_PARTIAL, /* the group list lacks a group, without an error */
+	FAULT_SEUSERS_OPEN, /* no descriptor is left to open seusers */
+	FAULT_SEUSERS_PERM, /* seusers must not be read */
+	FAULT_SEUSERS_READ, /* reading seusers fails after the default */
 };
 
 static enum fault fault;
@@ -52,6 +62,7 @@ static const char *fault_group;
 static unsigned int grnam_calls, fault_hits, cases;
 static int fail_malloc, fail_calloc;
 static unsigned int logged;
+static char seusers[256];
 
 static int __attribute__((format(printf, 2, 3)))
 log_callback(int type, const char *fmt, ...)
@@ -196,6 +207,34 @@ void *__wrap_calloc(size_t nmemb, size_t size)
 	return __real_calloc(nmemb, size);
 }
 
+static ssize_t next_line(char **line, size_t *n, int delim, FILE *fp)
+{
+	static int pending;
+	ssize_t rc;
+
+	if (pending) {
+		pending = 0;
+		fault_hits++;
+		errno = EIO;
+		return -1;
+	}
+	rc = __real___getdelim(line, n, delim, fp);
+	if (fault == FAULT_SEUSERS_READ && rc > 0 &&
+	    !strncmp(*line, "__default__:", 12))
+		pending = 1;
+	return rc;
+}
+
+ssize_t __wrap___getdelim(char **line, size_t *n, int delim, FILE *fp)
+{
+	return next_line(line, n, delim, fp);
+}
+
+ssize_t __wrap_getline(char **line, size_t *n, FILE *fp)
+{
+	return next_line(line, n, '\n', fp);
+}
+
 static void put_file(const char *path, const char *text)
 {
 	FILE *fp = fopen(path, "w");
@@ -215,16 +254,33 @@ static void run_case(int api, const char *name, enum fault how,
 {
 	char *sentinel = (char *)&cases;
 	char *r_seuser = sentinel, *r_level = sentinel;
-	int rc;
+	struct rlimit limit, none;
+	int rc, saved_errno;
 
 	fault = how;
 	fault_group = group;
 	grnam_calls = fault_hits = 0;
+	if (how == FAULT_SEUSERS_OPEN) {
+		assert(getrlimit(RLIMIT_NOFILE, &limit) == 0);
+		none = limit;
+		none.rlim_cur = 0;
+		assert(setrlimit(RLIMIT_NOFILE, &none) == 0);
+		fault_hits++;
+	} else if (how == FAULT_SEUSERS_PERM) {
+		assert(chmod(seusers, 0) == 0);
+		fault_hits++;
+	}
 	errno = ERANGE;
 	if (api == 0)
 		rc = getseuserbyname(name, &r_seuser, &r_level);
 	else
 		rc = getseuser(name, "login", &r_seuser, &r_level);
+	saved_errno = errno;
+	if (how == FAULT_SEUSERS_OPEN)
+		assert(setrlimit(RLIMIT_NOFILE, &limit) == 0);
+	else if (how == FAULT_SEUSERS_PERM)
+		assert(chmod(seusers, 0600) == 0);
+	errno = saved_errno;
 	assert(!fail_malloc && !fail_calloc);
 	assert(grnam_calls == lookups);
 	if (seuser) {
@@ -250,7 +306,6 @@ static void run_case(int api, const char *name, enum fault how,
 int main(void)
 {
 	char root[] = "/tmp/selinux-seuser-group-XXXXXX";
-	char seusers[256];
 	/* libsemanage sorts seusers by name: groups, default, then users. */
 	const char *group_first = "%confined:group_u:s0\n"
 				  "__default__:default_u:s0-s0:c0.c1023\n"
@@ -361,9 +416,36 @@ int main(void)
 		put_file(seusers, "__default__:default_u:s0\n");
 		run_case(api, "alice", FAULT_PWNAM, NULL, "default_u", "s0", 0,
 			 0);
+
+		/*
+		 * If seusers cannot be read, neither the default nor the name
+		 * of the Linux user may stand in for an entry that was missed.
+		 */
+		put_file(seusers, "%confined:group_u:s0\n"
+				  "bob:bob_u:s0\n"
+				  "__default__:default_u:s0\n"
+				  "carol:carol_u:s0\n");
+		run_case(api, "carol", FAULT_SEUSERS_OPEN, NULL, NULL, NULL,
+			 EMFILE, 0);
+		/* Permissions do not stop root. */
+		if (geteuid() != 0)
+			run_case(api, "carol", FAULT_SEUSERS_PERM, NULL, NULL,
+				 NULL, EACCES, 0);
+		run_case(api, "carol", FAULT_NONE, NULL, "carol_u", "s0", 0, 1);
+		run_case(api, "carol", FAULT_SEUSERS_READ, NULL, NULL, NULL,
+			 EIO, 1);
+		/* Even if a group matched: an own entry would override it. */
+		run_case(api, "alice", FAULT_SEUSERS_READ, NULL, NULL, NULL,
+			 EIO, 1);
+		/* An entry for the user before the error is final. */
+		run_case(api, "bob", FAULT_SEUSERS_READ, NULL, "bob_u", "s0", 0,
+			 1);
+
+		/* Without seusers the Linux user name is used. */
+		assert(unlink(seusers) == 0);
+		run_case(api, "alice", FAULT_NONE, NULL, "alice", NULL, 0, 0);
 	}
 
-	assert(unlink(seusers) == 0);
 	assert(rmdir(root) == 0);
 	printf("PASS %u seuser group lookup cases\n", cases);
 	return 0;
-- 
2.56.1

