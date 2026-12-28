Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.222.180
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798492063;
	b=BF56MMcZVOgPjEY3A0ZvkEtnXwO2yed3Qn7mSHldXnvV/L+DB+U8nex5/R+dWCmgvoip
	 rzvTOfFj7EGR5aoD2veAPV0rz8MpUj2/ggZkCj+hXBZmozeb4jRdKgluxifiipC6jyggo
	 BioMmzAaMccVd19fgE+OxTGPyOv+O5/p3cuDyebJCSQ5C/DWU0EUQ0ZaP5FTf5PhU9vOb
	 Wy0Mm7pluJ6sSXxQXpjbjZiG7Dl/+7f27PSwW3m/BDTb1qg6BykTQ1imry3Fk1OGKlYIk
	 2KJGPdR6upfOUBqkFxbiIipKvZPQAfiHVzRzNPUs8g9kUUtmzKanbqBGCDapE2+nS0w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798492063;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=qGYVmpUkOYK0Oe81PQEtr5oAz+xaY2z0dZCP1uCRLww=;
	b=ZKIiIWU/jMn8AJqqdmKNH6fYDlG9gNeqtwzAn6BncVwMHzzkRF+7cL2CsBPaMSWpw3mE
	 kgMCpWM8yOwr82z3PYYRzhC4/mPHJXowUT62EFYBXLjvHLIgyo83Jmdt/NKSejIjkvIXT
	 A+D/UtkZTB8cKTB1ztvrWN+gR4w4Cqa054FIBfHOum15zCuBdwgtIr5NNdCOBtAQs6GVA
	 ZDPDB//64XRsfRamWWDwc6UTVM4CkbvLbE8/pEyipdt70yyYfwLpaYQTPAaYrjd2QGH65
	 x6/UuwgGwjlxZPiE+EJsN1TEcBncnS4zNsp+cSLAkIvZxEbmupZCKJxn8Wu+a1yA0eQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=0RcFMhUt;
	arc=none smtp.remote-ip=209.85.222.180
Received: from mail-qk1-f180.google.com (mail-qk1-f180.google.com [209.85.222.180])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DE180606A68B
	for <selinux@vger.kernel.org>; Mon, 28 Dec 2026 21:07:42 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DE180606A68B
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=0RcFMhUt
Received: by mail-qk1-f180.google.com with SMTP id af79cd13be357-952863b7614so887649685a.2
        for <selinux@vger.kernel.org>; Mon, 28 Dec 2026 13:07:42 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798492062; x=1799096862; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=qGYVmpUkOYK0Oe81PQEtr5oAz+xaY2z0dZCP1uCRLww=;
        b=0RcFMhUtwMElDVXn9hk2QWQCX166Z5G+yGEs7yZULnGmdSYdMRSXcJYnKjpvyYsJID
         iCuRXXG4x+ojZ/xTm/NH3wPdr61M6ZJyhNM+qvBRCsJrAnNkEor3QHg6ydsG2r5/JHfe
         ztDkNnx3Ujsrn4Y6x3bROUJgOwANVt5Thy2ETpNf0CPBoTklTZL34DnE0DFlNDefvDWA
         oFyn91M6rjxtpDmQW+hKSeYY9g9XukXZTP5oqP2bJnuHW2qyGgtvUzCi52Ea/6+bL40G
         kF6Soa7KpsA/Yae86oDpyBkRMPXyQbTi5+vNAKOQb8vjyGbQVgiLm0MXP8hTfSBL3yXj
         cwqw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798492062; x=1799096862;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=qGYVmpUkOYK0Oe81PQEtr5oAz+xaY2z0dZCP1uCRLww=;
        b=NsH0lxgPqS2kw02sI0VPlFvgBlRp5VhFxzRIklUIPFjkfG4qXO5BvWFQ63bcjW46y5
         BxklXK3e6+yIMRXpz+180CJriWpJuQm4x6uXNrAfS8U/kGTp7Bnda8SVtLkeqkxbj2E1
         doaouAcX0h/Tv3z09qdwQmPKwxT2/1xIlqG3wnpKZ68bTqckvhYPUZ5EgDfX/BA+ZQn4
         P4txVz3fEsTTIFlqbs2jplTbrpY6e34YoW/xxIpefJv9CIuivNxADKnmtg939XLzJL6r
         XV3SJZ6MS/1hMjoTOevrEmUcrLBVMI3upRWX4FRbxq88lC1HzhTaWvHVo8n63FA95cwX
         wpgA==
X-Gm-Message-State: AB4q+uHA59Qnh+2nyK3Bb/37Gdb7DqPeGwwcDy+9s4IYYOF+fhoA2GeI
	X8DRnxQXqxi9Yy3WDTqsBKFD0Gkr9YFlxz/rmw6AbqhH6B8NiwTnF/442qwtPgk4
X-Gm-Gg: AZFdTZcK/8HpqdI9BOdQG2ktdU8o7AigC65rrPdTu3arofD9aBM/Uxtsnj/6mjHiQkm
	+ZWaeAxtmmlLCZoxKOoFphU/pCdU1JJdV3WiV2OO6QgFO8xJT0i6cGqs7bqxty7CuyqsqpGvHsf
	uyYGLCYkNPtcZeaIlz4PKoI1j6LyZxp0YFf2KqvBgefVw3rP56jNZd613fNuL6l8MywawQI67pw
	/IBL59V/D07W5Pw2t4wpjwkv/YAfRJjojcJa/dRlG8nvYhE1htsUAme5WtQbRvXKvK176XTz7Yi
	Dxrl5wyW+pO6ywM89/WphVUflZvRjh2do9Wnsb4I3iBgm7i1N3ee9B0aVu1s/NR9d+rXWI1WZhA
	uvfw5W7dYihyPFF3MNKdDJX8QA/yBH1ih2KjFtqT6HmyKQ2eTGezbJPpAWtCv9CW65Ya+6I1lHc
	XqCK+Rkb0O0Kfe/Rx/quU6JmiswEJq2H5wHMvAf6JpgCsLPj2BilwW+xZtQGFb+KQaMHEZjXV65
	w7lGXdJEmhbs0wkBJ3NSQhZJvW80DON6d5D2LzUvSfvqv41lccALHETSc6VamU5m4VdfBwE4EO7
	5c514d9a9DHkzyman/VaJGnt2ZGxtXS+buraxFhCV4OxnexCHzPOiXwocKh0XkTOHSbQggixwQc
	qyP9gh0BSLisp3IS8V5SXXhOrkfDTyFVoGuSiJvc4JjJcV39bGPptKBU9a5qTiu4YUtSJA+2xpC
	tEgJLRKL5O3h6i1Hkm+D9tWpvMR6gmr55Zs56V5GKAU8e1QPCU9mYfdJFsiIy/ukS3b58CGg==
X-Received: by 2002:a05:620a:44ca:b0:94c:a27a:6006 with SMTP id af79cd13be357-956292640dbmr3880736385a.1.1798492061726;
        Mon, 28 Dec 2026 13:07:41 -0800 (PST)
Received: from fedora (ec2-52-70-167-183.compute-1.amazonaws.com. [52.70.167.183])
        by smtp.gmail.com with ESMTPSA id af79cd13be357-951df9f7de6sm2206175685a.26.2026.12.28.13.07.40
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 28 Dec 2026 13:07:41 -0800 (PST)
From: Stephen Smalley <stephen.smalley.work@gmail.com>
To: selinux@vger.kernel.org
Cc: plautrba@redhat.com,
	omosnacek@gmail.com,
	jason@perfinion.com,
	jwcart2@gmail.com,
	cathy.hu@suse.com,
	Stephen Smalley <stephen.smalley.work@gmail.com>
Subject: [PATCH 054/423] restorecond: escape control characters in file names in its own messages
Date: Mon, 28 Dec 2026 16:00:05 -0500
Message-ID: <20261228210648.3758819-54-stephen.smalley.work@gmail.com>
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

Commit 1bbe5b7834e3 ("restorecond: install a libselinux log callback
that escapes control characters in messages written to stderr") covers
the messages of libselinux. restorecond itself still writes the name of
a file that it cannot relabel as it is, to stderr with -u and to the
system log otherwise, and the name of each event with -d. The name is
the choice of whoever puts a file into a watched directory, for example
a group-writable ~/public_html of another user: with a newline in it,
the rest of the name is a line of its own in the output of that user's
restorecond.

Write control characters as \ooo in the "Unable to relabel" and "Unable
to watch" messages and in the debug line for an event.

Reference: ANT-2026-H3Y3NA82
Signed-off-by: Stephen Smalley <stephen.smalley.work@gmail.com>
---
 restorecond/.gitignore              |   1 +
 restorecond/Makefile                |   8 +-
 restorecond/tests/test_log_escape.c | 171 ++++++++++++++++++++++++++++
 restorecond/watch.c                 |  91 ++++++++-------
 4 files changed, 230 insertions(+), 41 deletions(-)
 create mode 100644 restorecond/tests/test_log_escape.c

diff --git a/restorecond/.gitignore b/restorecond/.gitignore
index c4c73c8f6d9c..e4553747618b 100644
--- a/restorecond/.gitignore
+++ b/restorecond/.gitignore
@@ -1,3 +1,4 @@
 restorecond
 tests/test_watch_dots
+tests/test_log_escape
 tests/test_watch_openat2
diff --git a/restorecond/Makefile b/restorecond/Makefile
index 5f68b1ad4343..f222c82472f5 100644
--- a/restorecond/Makefile
+++ b/restorecond/Makefile
@@ -57,14 +57,18 @@ relabel: install
 	/sbin/restorecon $(DESTDIR)$(SBINDIR)/restorecond 
 
 clean:
-	-rm -f restorecond *.o *~ tests/test_watch_dots tests/test_watch_openat2
+	-rm -f restorecond *.o *~ tests/test_watch_dots tests/test_log_escape tests/test_watch_openat2
 
 tests/test_watch_dots: tests/test_watch_dots.c watch.c stringslist.o restorecond.h
 	$(CC) $(CPPFLAGS) $(CFLAGS) $(LDFLAGS) -o $@ $< stringslist.o $(LDLIBS)
 
+tests/test_log_escape: tests/test_log_escape.c watch.c stringslist.o restorecond.h
+	$(CC) $(CPPFLAGS) $(CFLAGS) $(LDFLAGS) -o $@ $< stringslist.o $(LDLIBS)
+
 tests/test_watch_openat2: tests/test_watch_openat2.c watch.o stringslist.o utmpwatcher.o restorecond.h
 	$(CC) $(CPPFLAGS) $(CFLAGS) $(LDFLAGS) -o $@ $< watch.o stringslist.o utmpwatcher.o $(LDLIBS)
 
-test: tests/test_watch_dots tests/test_watch_openat2
+test: tests/test_watch_dots tests/test_log_escape tests/test_watch_openat2
 	./tests/test_watch_dots
+	./tests/test_log_escape
 	./tests/test_watch_openat2
diff --git a/restorecond/tests/test_log_escape.c b/restorecond/tests/test_log_escape.c
new file mode 100644
index 000000000000..fef857b1ec11
--- /dev/null
+++ b/restorecond/tests/test_log_escape.c
@@ -0,0 +1,171 @@
+/*
+ * Check that restorecond writes the control characters of a file name as
+ * \ooo in its own messages.
+ *
+ * When a file cannot be relabeled, restorecond says so with its name, and
+ * the name is the choice of whoever put the file into a watched directory:
+ * with a newline in it, the rest of the name was a line of its own.
+ *
+ * watch.c is compiled into the test, with selinux_restorecon() replaced by
+ * a function that fails, so that neither SELinux nor root is needed.
+ */
+#define _GNU_SOURCE
+#include <sys/inotify.h>
+#include <sys/stat.h>
+#include <fcntl.h>
+#include <limits.h>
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
+int test_selinux_restorecon(const char *pathname __attribute__((unused)),
+			    unsigned int flags __attribute__((unused)))
+{
+	errno = EPERM;
+	return -1;
+}
+
+#define NAME "page\nUnable to relabel (forged) \033[31mline"
+#define ESCAPED "page\\012Unable to relabel (forged) \\033[31mline"
+
+static char top[PATH_MAX];
+static char messages[PATH_MAX];
+static int failures;
+
+static int saved = -1;
+
+/* Have what follows written to a file in place of stderr or stdout. */
+static void capture(FILE *stream)
+{
+	int fd;
+
+	fflush(stream);
+	saved = dup(fileno(stream));
+	fd = open(messages, O_WRONLY | O_CREAT | O_TRUNC, 0600);
+	if (saved < 0 || fd < 0 || dup2(fd, fileno(stream)) < 0)
+		exitApp(messages);
+	close(fd);
+}
+
+/* Check that this one line was written to the file, and nothing else. */
+static void check(const char *what, FILE *stream, const char *line)
+{
+	char buf[2 * PATH_MAX];
+	ssize_t len;
+	int fd, ok;
+
+	fflush(stream);
+	if (dup2(saved, fileno(stream)) < 0)
+		exitApp("dup2");
+	close(saved);
+
+	fd = open(messages, O_RDONLY);
+	len = fd < 0 ? -1 : read(fd, buf, sizeof(buf) - 1);
+	if (len < 0)
+		exitApp(messages);
+	close(fd);
+	buf[len] = '\0';
+
+	ok = !strcmp(buf, line);
+	printf("%s: %s\n", ok ? "ok" : "FAIL", what);
+	if (!ok)
+		failures++;
+}
+
+int main(void)
+{
+	char *path, *line;
+	const char *tmpdir = getenv("TMPDIR");
+	int fd;
+
+	snprintf(top, sizeof(top), "%s/restorecond-test.XXXXXX",
+		 tmpdir ? tmpdir : "/tmp");
+	if (!mkdtemp(top) || !realpath(top, messages))
+		exitApp(top);
+	strcpy(top, messages);
+	strcat(messages, "/messages");
+
+	if (asprintf(&path, "%s/dir/%s", top, NAME) < 0 ||
+	    asprintf(&line, "Unable to relabel (%s/dir/%s) %s\n", top, ESCAPED,
+		     strerror(EPERM)) < 0)
+		exitApp("asprintf");
+	*strrchr(path, '/') = '\0';
+	if (mkdir(path, 0700) < 0)
+		exitApp(path);
+	*strchr(path, '\0') = '/';
+	fd = open(path, O_WRONLY | O_CREAT | O_EXCL, 0600);
+	if (fd < 0)
+		exitApp(path);
+	close(fd);
+	strcpy(strrchr(path, '/'), "/*");
+
+	fd = inotify_init();
+	if (fd < 0)
+		exitApp("inotify_init");
+
+	/* the scan of the directory when it is added to the watch list */
+	capture(stderr);
+	watch_list_add(fd, path);
+	check("the name of a file found in a directory is escaped", stderr,
+	      line);
+
+	/* the event for a file that was created or moved there later */
+	capture(stderr);
+	watch_list_find(firstDir->wd, NAME);
+	check("the name of a file of an event is escaped", stderr, line);
+
+	free(line);
+	if (asprintf(&line, "%d: File=%s\n", firstDir->wd + 1, ESCAPED) < 0)
+		exitApp("asprintf");
+	/* an event of a directory that is not watched: only the event is shown */
+	debug_mode = 1;
+	capture(stdout);
+	watch_list_find(firstDir->wd + 1, NAME);
+	debug_mode = 0;
+	check("the name of a file is escaped in the debug output", stdout,
+	      line);
+
+	watch_list_free(fd);
+	close(fd);
+	free(line);
+	free(path);
+	if (asprintf(&line, "rm -rf '%s'", top) < 0)
+		return 2;
+	fd = system(line);
+	free(line);
+	if (fd != 0)
+		return 2;
+	return failures ? 1 : 0;
+}
diff --git a/restorecond/watch.c b/restorecond/watch.c
index d48515458b63..d3b5c168e3be 100644
--- a/restorecond/watch.c
+++ b/restorecond/watch.c
@@ -204,6 +204,42 @@ static int has_dot_component(const char *path)
 	return 0;
 }
 
+/*
+ * Return a copy of name with its control characters written as \ooo, as
+ * the messages of libselinux are written: the name of a file can hold a
+ * newline, and with it a line of the choosing of whoever made the file.
+ */
+static char *escape_name(const char *name)
+{
+	char *buf, *p;
+
+	buf = calloc(strlen(name) + 1, 4);
+	if (!buf)
+		exitApp("Out of Memory");
+
+	for (p = buf; *name; name++) {
+		unsigned char c = (unsigned char)*name;
+
+		if (c < 0x20 || c == 0x7f)
+			p += sprintf(p, "\\%03o", c);
+		else
+			*p++ = (char)c;
+	}
+	return buf;
+}
+
+/* Tell the user or the system log that path could not be dealt with. */
+static void report(const char *what, const char *path, const char *why)
+{
+	char *name = escape_name(path);
+
+	if (!run_as_user)
+		syslog(LOG_ERR, "%s (%s) %s\n", what, name, why);
+	else
+		fprintf(stderr, "%s (%s) %s\n", what, name, why);
+	free(name);
+}
+
 void watch_list_add(int fd, const char *path)
 {
 	char procfd[32];
@@ -228,14 +264,7 @@ void watch_list_add(int fd, const char *path)
 	 * maintains the account chooses it.
 	 */
 	if (strchr(path, '/') && has_dot_component(dir)) {
-		if (!run_as_user)
-			syslog(LOG_ERR,
-			       "Unable to watch (%s): . or .. in the path\n",
-			       path);
-		else
-			fprintf(stderr,
-				"Unable to watch (%s): . or .. in the path\n",
-				path);
+		report("Unable to watch", path, ". or .. in the path");
 		free(xb);
 		free(xd);
 		return;
@@ -269,13 +298,10 @@ void watch_list_add(int fd, const char *path)
 	}
 
 	if (ptr->wd == -1) {
+		const char *why = strerror(errno);
+
 		free(ptr);
-		if (!run_as_user)
-			syslog(LOG_ERR, "Unable to watch (%s) %s\n", path,
-			       strerror(errno));
-		else
-			fprintf(stderr, "Unable to watch (%s) %s\n", path,
-				strerror(errno));
+		report("Unable to watch", path, why);
 		goto end;
 	}
 
@@ -313,16 +339,9 @@ end:
 				continue;
 			if (selinux_restorecon(p, r_opts.restorecon_flags) <
 			    0) {
-				if (errno != ENOENT) {
-					if (!run_as_user)
-						syslog(LOG_ERR,
-						       "Unable to relabel (%s) %s\n",
-						       p, strerror(errno));
-					else
-						fprintf(stderr,
-							"Unable to relabel (%s) %s\n",
-							p, strerror(errno));
-				}
+				if (errno != ENOENT)
+					report("Unable to relabel", p,
+					       strerror(errno));
 			}
 		}
 		globfree(&globbuf);
@@ -344,8 +363,12 @@ int watch_list_find(int wd, const char *file)
 
 	ptr = firstDir;
 
-	if (debug_mode)
-		printf("%d: File=%s\n", wd, file);
+	if (debug_mode) {
+		char *name = escape_name(file);
+
+		printf("%d: File=%s\n", wd, name);
+		free(name);
+	}
 	while (ptr != NULL) {
 		if (ptr->wd == wd) {
 			int exact = 0;
@@ -358,19 +381,9 @@ int watch_list_find(int wd, const char *file)
 				if (selinux_restorecon(
 					    path, r_opts.restorecon_flags) <
 				    0) {
-					if (errno != ENOENT) {
-						if (!run_as_user)
-							syslog(LOG_ERR,
-							       "Unable to relabel (%s) %s\n",
-							       path,
-							       strerror(errno));
-						else
-							fprintf(stderr,
-								"Unable to relabel (%s) %s\n",
-								path,
-								strerror(
-									errno));
-					}
+					if (errno != ENOENT)
+						report("Unable to relabel",
+						       path, strerror(errno));
 				}
 
 				free(path);
-- 
2.56.1

