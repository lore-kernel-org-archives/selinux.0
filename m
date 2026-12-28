Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.222.181
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798492062;
	b=Qh8xJaw74Km0AuVuVUDOC9h13wuz7nnaAnAE2srCyM5v2gKtDlydPi52oss6QbEiF2w2
	 V1LQFjoR8CYMFScBgJImA3pEk8Jl+zvMQwROa31Ooq2VYtOtnj73Ulp2hpqrhLKRVOEz2
	 hM1xz6tuUbcK6B7efGQXI+NmuMWpxYrCVn6Iz8i4GmxdvysU+ZkhNBhHwTbTBx9+RvTDm
	 zNVWIaAPVRATamjwTK/yQFj4nNxj3pS2rKCV0yBe2621nAMrmE+pbj+5cy33ZJ/hh8nAw
	 CSz/q0q64LbEvegP9VWJFxeXkpg7rrdlogaOSGfcNmR4CAnp17RQhmeYw3QmxjEqjRA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798492062;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=KKxVB60mKUx1lYhDUNT01MIc5G3nnI1bs+q3Rey0R4g=;
	b=tepK87nq4fiI2cwQLqyb+J2QwcoGKHf9OU1jOD68+fkGY4o4kcHOXhyw0x7D78redCVF
	 Y7xX2uDqjz5kULb5aNyHq4py1d2CICTzAM13A77kxjrfDHnoZw39DUBwEwAp4k8qjPidk
	 Ss202MtaS70XIsX6ztCkBXw4NOmduOq4sp/NMFB2AlSCkxwSdFYxVUSYL8yJlyZ0LGEN2
	 3CiX93HQTuKk7fQeoHmOxSJtBwvm72MPn7KgzgTk1z3p/VeENwh+Iq1puER3G88NyJ49G
	 FR3JZeF5218MBo6QBUq2i1jEJzXa75Pw/IZoZKKqtzCemzQywbd122ZrNr25wOG4jcw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=RyAXa6dq;
	arc=none smtp.remote-ip=209.85.222.181
Received: from mail-qk1-f181.google.com (mail-qk1-f181.google.com [209.85.222.181])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D6454606A692
	for <selinux@vger.kernel.org>; Mon, 28 Dec 2026 21:07:41 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D6454606A692
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=RyAXa6dq
Received: by mail-qk1-f181.google.com with SMTP id af79cd13be357-952e98a9400so662801085a.2
        for <selinux@vger.kernel.org>; Mon, 28 Dec 2026 13:07:41 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798492061; x=1799096861; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=KKxVB60mKUx1lYhDUNT01MIc5G3nnI1bs+q3Rey0R4g=;
        b=RyAXa6dqAaNcX+kl1S3J3cZrXjI5k05Ubeq1kuAass5ZjHJP0KLxVTFe5q3BtXOKTV
         NHyQAAhx/pjltfSiZJyncx1rdyCsNwsf65dXWncZ9AEQMMkjqnojQIXlrvBFPGLhTdhL
         G8EL1pc0s1WcAUkAXYzTHvtcmXl/wPsAzjbnKI84Od1xiHvo9+B2u32x/rbG6HXrQY/g
         khLKZpOLimieq23j5o1Kajt9Gw9G+WL6dr42e1Fi9k03knvlbNaKUf6UNTmnrTOSIQOA
         PUWlQbZZ4JHYM4wJXtoOr/9zy5e6gK17Gel6/fQK4XLsYBHjWjJPcLxq31tO8mBOdYHH
         kwyg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798492061; x=1799096861;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=KKxVB60mKUx1lYhDUNT01MIc5G3nnI1bs+q3Rey0R4g=;
        b=Ujjpi0kYh7Dwjw8lThfP6gp1HcQuUZJbwBcXejC6MLAtOiL0S4w9WMbqZM0lbxcfDA
         tzw1UNjFq0DXgjcpTHLRp4lBe/kGx0ECqy76vUPuYp8N9nWJs3C1/VDPsXv+hfkDUHcf
         SpzoMx6Gt7ve4UbXXvu4fXtPFhybB1uSL6a7jDtUiqXLgxsGdr10TdTWNOh0EtqcVrAP
         TOSpBSsuUl6u5Ontaw+/xYaYBFRzjI+IZFHE6x/9P2ksTcOAlmUWJW0tuW8q5+oCDr9w
         wX8/0VQQLeI0qXufS2f05fWS5QQGMcBuSIouhSBJbd7uv5aAIB/FNpFo9ozjWD/jIASO
         BTAw==
X-Gm-Message-State: AB4q+uF7fgnwN6rLyDxhIZA3+6vTfFdgy3giBgiKMcQ//JzbSJdDP2jX
	0barv71r4MSPYdNje5RC5MEN2FQsYSxDq39vzqeVl7LiGyEUBqZpAL5smVJImLTd
X-Gm-Gg: AZFdTZeIZSmYPsW+7Uyx1SPaf7ihoPx1wh4m7suZf/JOHPc37bLFCctt+8z5LrL56Dq
	Xwb1Rsul+a6p4lVqvGpN4wu0Ud9r5pKPAX5OgUY5yaLjXz/tBgZxzpJihPX6ceW1ENJ+QaPxyrQ
	AnAMUAyG6ce3EldRKvquoHIyn3HHFUdQRHBZTjOhJi3AEe7plEth1VdzX0uwJ60ynBvMpFPMVUO
	e+A1LZPz9A4sTHCagdYeyzQ2UcRfHVTy7K07gqFy7tjTGsWQyYU+sVatkTNxl8nIlt/JLD2l14m
	TY5PDfRZUXdvqst7U3chUhM+UNxKO61RZo/+eJMGDaKBHfKQEq4/aRwpVM6QJu6Gub6zM2dMfbW
	G79jzUzcfHxplBHG6LJ3aEsILljeip3gVlS5R7m59e2m3yCnDaREcvOfDlNWo4Cgoj8SfPgBM9Q
	lsFTclv5WivQXKChWbXON5bC77AHo3VQJlnSZZoFIlaLu7lZ+IPNtxlV5w+y8AtL6i/U8mOI2di
	OQ0KdxkYYY4CvSckl9EQsjn+hWRM0FJl47dI4a9WA0iUthSTr2qTst6zaTOjQrjkgGKQSgdp+iZ
	e9L3SIC7Z6g7jPJUFdMbEw/OCdpquQpM6A7VjYCj1YTKQsXfog8hIzCHSGqc8howDOeFaW6i3Rz
	vqWit9K3yiBOlZJsSMZj0FbZ5g//JGsZBCXa2WdQ5UhOHLxjuBrmDKOPt+z6SYzCcAcs+fZMoFz
	pzoA6LfcKCwP8nDjny8MDyCPiDFsbl8mktj2qQ5i9klEeIcPq/ZStB9ECrJannmYFSZ25z
X-Received: by 2002:a05:620a:408b:b0:949:7bb1:ac5d with SMTP id af79cd13be357-9562b93e290mr3871524685a.38.1798492060849;
        Mon, 28 Dec 2026 13:07:40 -0800 (PST)
Received: from fedora (ec2-52-70-167-183.compute-1.amazonaws.com. [52.70.167.183])
        by smtp.gmail.com with ESMTPSA id af79cd13be357-951df9f7de6sm2206175685a.26.2026.12.28.13.07.40
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 28 Dec 2026 13:07:40 -0800 (PST)
From: Stephen Smalley <stephen.smalley.work@gmail.com>
To: selinux@vger.kernel.org
Cc: plautrba@redhat.com,
	omosnacek@gmail.com,
	jason@perfinion.com,
	jwcart2@gmail.com,
	cathy.hu@suse.com,
	Stephen Smalley <stephen.smalley.work@gmail.com>
Subject: [PATCH 053/423] restorecond: refuse paths with a "." or ".." component
Date: Mon, 28 Dec 2026 16:00:04 -0500
Message-ID: <20261228210648.3758819-53-stephen.smalley.work@gmail.com>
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

For a "~" entry of its configuration, the system restorecond puts the
home directory of each logged-in user in front of the entry, as the
account has it, and both opens the result and hands it to
selinux_restorecon(), which looks the label up by the path it is given.
With a home directory of /etc/../home/alice and the entry "~/*", the
files of /home/alice are found and get the labels that file_contexts
has for files in /etc; with /home/mallory/../../etc/app, the files of
/etc/app get those of a home directory. The directory is watched under
the same name, so files created later are relabeled in the same way.
Whoever maintains the account in a directory service chooses its home
directory.

Do not watch a directory whose path has a "." or ".." component, and
say so. The home directory is also part of the pattern that selects the
files, where ".?" matches "..", so skip every match with such a
component, not only the ones that end in it.

Reference: ANT-2026-G7GCUK94
Signed-off-by: Stephen Smalley <stephen.smalley.work@gmail.com>
---
 restorecond/.gitignore              |   1 +
 restorecond/Makefile                |   8 +-
 restorecond/tests/test_watch_dots.c | 148 ++++++++++++++++++++++++++++
 restorecond/watch.c                 |  43 +++++++-
 4 files changed, 193 insertions(+), 7 deletions(-)
 create mode 100644 restorecond/tests/test_watch_dots.c

diff --git a/restorecond/.gitignore b/restorecond/.gitignore
index 6fa052e0d921..c4c73c8f6d9c 100644
--- a/restorecond/.gitignore
+++ b/restorecond/.gitignore
@@ -1,2 +1,3 @@
 restorecond
+tests/test_watch_dots
 tests/test_watch_openat2
diff --git a/restorecond/Makefile b/restorecond/Makefile
index bf3643dda373..5f68b1ad4343 100644
--- a/restorecond/Makefile
+++ b/restorecond/Makefile
@@ -57,10 +57,14 @@ relabel: install
 	/sbin/restorecon $(DESTDIR)$(SBINDIR)/restorecond 
 
 clean:
-	-rm -f restorecond *.o *~ tests/test_watch_openat2
+	-rm -f restorecond *.o *~ tests/test_watch_dots tests/test_watch_openat2
+
+tests/test_watch_dots: tests/test_watch_dots.c watch.c stringslist.o restorecond.h
+	$(CC) $(CPPFLAGS) $(CFLAGS) $(LDFLAGS) -o $@ $< stringslist.o $(LDLIBS)
 
 tests/test_watch_openat2: tests/test_watch_openat2.c watch.o stringslist.o utmpwatcher.o restorecond.h
 	$(CC) $(CPPFLAGS) $(CFLAGS) $(LDFLAGS) -o $@ $< watch.o stringslist.o utmpwatcher.o $(LDLIBS)
 
-test: tests/test_watch_openat2
+test: tests/test_watch_dots tests/test_watch_openat2
+	./tests/test_watch_dots
 	./tests/test_watch_openat2
diff --git a/restorecond/tests/test_watch_dots.c b/restorecond/tests/test_watch_dots.c
new file mode 100644
index 000000000000..8552638d5d12
--- /dev/null
+++ b/restorecond/tests/test_watch_dots.c
@@ -0,0 +1,148 @@
+/*
+ * Check that restorecond does not relabel files through a path with a "."
+ * or ".." component.
+ *
+ * The home directory of a user is put in front of the "~" entries of the
+ * configuration, as the account has it. selinux_restorecon() looks the
+ * label up by the path it is given, so for a home of /etc/../home/user the
+ * files of /home/user got the labels of files in /etc.
+ *
+ * watch.c is compiled into the test, with selinux_restorecon() replaced by
+ * a function that records its path, so that neither SELinux nor root is
+ * needed.
+ */
+#define _GNU_SOURCE
+#include <sys/inotify.h>
+#include <sys/stat.h>
+#include <limits.h>
+#include <stdarg.h>
+#include <stdio.h>
+#include <stdlib.h>
+#include <string.h>
+#include <unistd.h>
+
+#define selinux_restorecon test_selinux_restorecon
+#include "../watch.c"
+
+int debug_mode = 0;
+int run_as_user = 1;
+int master_wd = -1;
+const char *homedir = "/";
+volatile sig_atomic_t terminate = 0;
+struct restore_opts r_opts;
+
+void exitApp(const char *msg)
+{
+	perror(msg);
+	exit(2);
+}
+
+int utmpwatcher_handle(int inotify_fd __attribute__((unused)),
+		       int wd __attribute__((unused)))
+{
+	return 0;
+}
+
+void utmpwatcher_add(int inotify_fd __attribute__((unused)),
+		     const char *path __attribute__((unused)))
+{
+}
+
+void utmpwatcher_free(void)
+{
+}
+
+/* The paths that restorecond asked to have relabeled, one per line. */
+static char relabeled[8 * PATH_MAX];
+
+int test_selinux_restorecon(const char *pathname,
+			    unsigned int flags __attribute__((unused)))
+{
+	strcat(relabeled, pathname);
+	strcat(relabeled, "\n");
+	return 0;
+}
+
+static char top[PATH_MAX];
+static int failures;
+
+static void check(const char *what, int ok)
+{
+	printf("%s: %s\n", ok ? "ok" : "FAIL", what);
+	if (!ok)
+		failures++;
+}
+
+static void make_dir(const char *name)
+{
+	char *path;
+
+	if (asprintf(&path, "%s/%s", top, name) < 0)
+		exitApp("asprintf");
+	if (mkdir(path, 0700) < 0)
+		exitApp(path);
+	free(path);
+}
+
+/*
+ * Give restorecond the entry "/ *" for a user with the given home directory
+ * below the test directory. Return whether it has a file relabeled, and
+ * whether it watches the directory in *watched.
+ */
+static int relabels(int fd, const char *home, int *watched)
+{
+	char *path;
+
+	relabeled[0] = '\0';
+	if (asprintf(&path, "%s/%s/*", top, home) < 0)
+		exitApp("asprintf");
+	watch_list_add(fd, path);
+	free(path);
+	*watched = !watch_list_isempty();
+	watch_list_free(fd);
+	return relabeled[0] != '\0';
+}
+
+int main(void)
+{
+	char expected[2 * PATH_MAX];
+	const char *tmpdir = getenv("TMPDIR");
+	int fd, watched;
+
+	snprintf(top, sizeof(top), "%s/restorecond-test.XXXXXX",
+		 tmpdir ? tmpdir : "/tmp");
+	if (!mkdtemp(top) || !realpath(top, expected)) {
+		perror(top);
+		return 2;
+	}
+	strcpy(top, expected);
+	make_dir("etc");
+	make_dir("home");
+	make_dir("home/alice");
+	make_dir("home/alice/notes");
+
+	fd = inotify_init();
+	if (fd < 0) {
+		perror("inotify_init");
+		return 2;
+	}
+
+	snprintf(expected, sizeof(expected), "%s/home/alice/notes\n", top);
+	check("a home directory is watched and its files are relabeled",
+	      relabels(fd, "home/alice", &watched) && watched &&
+		      !strcmp(relabeled, expected));
+	check("a home directory with .. is refused",
+	      !relabels(fd, "etc/../home/alice", &watched) && !watched);
+	check("a home directory with . is refused",
+	      !relabels(fd, "home/./alice", &watched) && !watched);
+	check("a home directory that ends in .. is refused",
+	      !relabels(fd, "home/alice/notes/..", &watched) && !watched);
+	check("a pattern that matches .. relabels nothing",
+	      !relabels(fd, "etc/.?/home/alice", &watched) && !watched);
+
+	close(fd);
+	snprintf(expected, sizeof(expected), "rm -rf '%s'", top);
+	if (system(expected) != 0)
+		return 2;
+	return failures ? 1 : 0;
+}
diff --git a/restorecond/watch.c b/restorecond/watch.c
index f8a7bc5b6702..d48515458b63 100644
--- a/restorecond/watch.c
+++ b/restorecond/watch.c
@@ -186,6 +186,24 @@ static int nofollow_lstat(const char *path, struct stat *sb)
 	return lstat(path, sb);
 }
 
+/*
+ * Return whether path has a "." or ".." component. The file such a path
+ * leads to is not the one whose label file_contexts is asked for: for
+ * /etc/../home/user/file, that is the label of a file in /etc.
+ */
+static int has_dot_component(const char *path)
+{
+	while (*path) {
+		size_t len = strcspn(path, "/");
+
+		if (len && len <= 2 && path[0] == '.' && path[len - 1] == '.')
+			return 1;
+		path += len;
+		path += strspn(path, "/");
+	}
+	return 0;
+}
+
 void watch_list_add(int fd, const char *path)
 {
 	char procfd[32];
@@ -204,7 +222,24 @@ void watch_list_add(int fd, const char *path)
 	char *file = basename(xb);
 	char *dir = dirname(xd);
 	ptr = firstDir;
-	int len;
+
+	/*
+	 * The home directory of a user is part of the path, and whoever
+	 * maintains the account chooses it.
+	 */
+	if (strchr(path, '/') && has_dot_component(dir)) {
+		if (!run_as_user)
+			syslog(LOG_ERR,
+			       "Unable to watch (%s): . or .. in the path\n",
+			       path);
+		else
+			fprintf(stderr,
+				"Unable to watch (%s): . or .. in the path\n",
+				path);
+		free(xb);
+		free(xd);
+		return;
+	}
 
 	while (ptr != NULL) {
 		if (strcmp(dir, ptr->dir) == 0) {
@@ -273,10 +308,8 @@ end:
 		for (i = 0; i < globbuf.gl_pathc; i++) {
 			const char *p = globbuf.gl_pathv[i];
 
-			len = strlen(p) - 2;
-			if (len > 0 && strcmp(&p[len--], "/.") == 0)
-				continue;
-			if (len > 0 && strcmp(&p[len], "/..") == 0)
+			/* a pattern can match "." and ".." anywhere */
+			if (has_dot_component(p))
 				continue;
 			if (selinux_restorecon(p, r_opts.restorecon_flags) <
 			    0) {
-- 
2.56.1

