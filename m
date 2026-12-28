Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.222.178
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798492068;
	b=hU0fURXC56G/QsoSPNqLBxeNn/EdvBBZzGvdRqkRuzb4YpqdewRp65eJ8/ttsbmbor7o
	 cMTrk+nOFsATajMnF7D/Y382jlx2Dg3Gzcpl0g+Fhthu6C3334kdwB3jvYcaRiMnQwuWj
	 1B1Os/zG++DtGFUei9bo7QPvowCsZBZdHTqwETrjkxQ+UUq//NwMc4xZkEFcOFJI8P3Jc
	 aSz7rFlWxXmySnTUD8D1UWx/5bhBx1zSn6Hgl5eV59zVhl3kg2DxQIOdvyTB/COvuEU0m
	 G7HtZpm8yE875/HelBbyvwVpKNXaJXCZuwv/Czy02nYZ1NbNs1Ud3pUE6Y2MO6I6KgA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798492068;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=ZPUGB6OmOmIfAOQ89pC2B2DRqzyXRdGcFNxu1CWVqNw=;
	b=iKK5BPvNfjaUIBdLsDS1/nW4vzO5Igp2LkoTUgC9EDk6I69WozHPEOPGaprpF/GMTcLt
	 pokDd8qFbGoTSwuEgNVeH+f8n/Q15iDt1RCKb7bYyvPbcNViHK67CmHueN7PsksM4yGfL
	 TUrezv+1detBHCZO2FOS1Yw/Wtv+Lrj3PmznVkq4WRyfDNRdFnc2t0nl5+3HNhBYKXxX4
	 dVdFO2QObeE8NBYTtBKCLgGPRDyzkslHkKpOUMaV/qPKUWE6lotNUsDTeg6NVtzOJ2qrx
	 FBhRpAoUMje8ce50yuIraWDXePPpQLAcODV/Ay0Psk74XWLhdVolqpAoZVjhXC6cT6w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=kjiBzKFq;
	arc=none smtp.remote-ip=209.85.222.178
Received: from mail-qk1-f178.google.com (mail-qk1-f178.google.com [209.85.222.178])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2AA6E606A69A
	for <selinux@vger.kernel.org>; Mon, 28 Dec 2026 21:07:48 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2AA6E606A69A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=kjiBzKFq
Received: by mail-qk1-f178.google.com with SMTP id af79cd13be357-95157d59e0cso623386685a.2
        for <selinux@vger.kernel.org>; Mon, 28 Dec 2026 13:07:48 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798492067; x=1799096867; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ZPUGB6OmOmIfAOQ89pC2B2DRqzyXRdGcFNxu1CWVqNw=;
        b=kjiBzKFqMpAAbea5H3Fu1u5XI4MGafa2QFnaPRbJvmSUNuI7ag8XhcslaBO1v+2077
         QArccwYWcLlaZjIY5owPGI4w3DTaFG/HwRsyxX2TA5UUDm4r/v7GXxZW87aMLuEtidsY
         VDGgpF5H4KsmQgEZZ2NoJ2UcKpmeseclWGDzTUO3tmK9OVp9BtU6sufKLWfuWngKgqSF
         Txx8S0698i+9KstQT7qVMVXrVKXILDeLQb/7cqA54tdoHUszBNVcF+EIPulAdyP8fIwx
         ITA07Ea93YnM7VEuKZFakVsB5lnusLX6SmxAClXYS12xNg6u915dGdFrxfutZ4t7W3Bk
         3jqg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798492067; x=1799096867;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=ZPUGB6OmOmIfAOQ89pC2B2DRqzyXRdGcFNxu1CWVqNw=;
        b=ncjbhwkf/h1p8S1NIpE/UOJ4aR8K8npj/vTiSEEqq4fZTzQcvk+ZybwdkLKIlOcT3U
         bl0j7UAcGwbLkpIqFPTHMhGww2I6DdOcVVrTQdwgidBWLcCQWTRAXJ+QN0dTikjqeKuj
         /jdR8YM/ninUQ8NyVYQR/zdb+HKBLC60wSCXY+OLxfURXUPYnZwi7fOcXEWMrgb3y8oT
         D3TGYie58yO2oK1a/0Dlwfj/nm1BpjUACa2OWfwKcEwEyDhfRbXAZt+faFvTJicOR19b
         MQiFoWZl00zSsybTfXJbhTqMScSbW3y5lmcLqgFpSXM5uc6XASdHP3X6vW1PLm4l8hKZ
         vy3g==
X-Gm-Message-State: AB4q+uEuY4KGtGjipp2/Q6tPklkzZ48MLiIh7trakBI8aYgjClLZKDSe
	3ZMT8lAFAmL5OYyRm8Dj0LDlhQfNzkhLzI/h+vVGOJ9O88Tqd70yUqPXIg/0kMg+
X-Gm-Gg: AZFdTZdFt23mLxzB29FnaI3x4PGz3tSBqjkF1g8cbdvYkS3zms5MVu2viHYKFvK6eZm
	KSjYTXJh1tFum9KKq0KtUV4mcpqfb8al66R6XdWyUsfKHVCcqeDUqqZZLpG9DiTiPGa8DXatcmb
	chO3RWR1KAybNPvmq9x48fe4+9B8UUSHwVR3EX8sLQO27Ryxz+xZz6K4GJ+uMzzD2tXd8oXeiVI
	kJ3cX54ULx7ggH34tU2WOsPRe/bDz09I1TWLLLnicLekPhfIAa3Ea5u1bAH7tk7EpaVOS2WM7Ci
	Auu7AJXobwCG/mAvz4JSPBqGLCDDqbIqgGBaKnLlnokdOKFcb8F5OvIp/C4og+JBcZY5YFV3Mhl
	OjFwqGt0Ug5lJhx7/XebwKAxTr1EwFBA1KfL78RjvdDU2yVct8SNdlmSGXefmPqiTSlv8/Zvstd
	VEUycrxLz9xrWie0j+o5JrJOzG7Ax9vNBZjUaPHGKo6rvOXQbEY7EiemezkUWM27lq0Den4wl4Y
	OfPFN20nCRzloIomxW3MwnT/rcSseB8INRk5zMJLV2s6gtjmxz5zt1mINTd1EerVzYL+6DbzbI6
	UFw+ALvWP6xgOvUCppGrPxo50dJRN7RoEncXzrFS6iIM4v0esD4E/SaDrT8KVEO2oF+cwMO/6qo
	Qu24ZTv4aKJuqu9XW6IJ2ra//iNgVYLJvsrfAGBCmUPA0UpQvvoQjfVF9KptybeLhE+wEJ76iNi
	j/dJPjM37MeJhBp3SR24FYFdUAjOGzHXu9JmCZZFCfVd4lsopJcbIsAmY8vC1I6EYxMPna
X-Received: by 2002:a05:620a:3708:b0:964:2580:4fa with SMTP id af79cd13be357-964258009b5mr817482885a.27.1798492067049;
        Mon, 28 Dec 2026 13:07:47 -0800 (PST)
Received: from fedora (ec2-52-70-167-183.compute-1.amazonaws.com. [52.70.167.183])
        by smtp.gmail.com with ESMTPSA id af79cd13be357-951df9f7de6sm2206175685a.26.2026.12.28.13.07.46
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 28 Dec 2026 13:07:46 -0800 (PST)
From: Stephen Smalley <stephen.smalley.work@gmail.com>
To: selinux@vger.kernel.org
Cc: plautrba@redhat.com,
	omosnacek@gmail.com,
	jason@perfinion.com,
	jwcart2@gmail.com,
	cathy.hu@suse.com,
	Stephen Smalley <stephen.smalley.work@gmail.com>
Subject: [PATCH 063/423] restorecond: serve a user whose home directory is named through a link
Date: Mon, 28 Dec 2026 16:00:14 -0500
Message-ID: <20261228210648.3758819-63-stephen.smalley.work@gmail.com>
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

"restorecond -u" relabels nothing and exits with status 0 when the
home directory of the account goes through a symbolic link, as
/home/alice on a system where root has made /home a link to
/srv/home.  For each "~" line of restorecond_user.conf it says

    Unable to watch (/home/alice/*) Too many levels of symbolic links

and with no directory to watch it ends.  With /srv/home/alice in the
account the same home is served.

The home directory is put in front of the "~" entries as the account
has it.  The entries are opened, and the files are relabeled, without
following a link in any part of the path.

Resolve the home directory once when restorecond starts.  It then
watches and relabels the files by their real path, which is also how
restorecon labels a file that is named through a link: on a system
with /home as a link to /srv/home the files get the labels that the
file contexts give for /srv/home, so such a system needs an
equivalence for it, as it does for any relabel.  A link below the home
directory is refused as before, and so is a home directory that
becomes a link later.

Not changed: the system instance, which runs as root and takes the
home directories of the users that are logged in as the accounts have
them, still does not follow a link on the way to one of them.

Reference: ANT-2026-KFYLV307
Fixes: 67bc978bfaf9 ("libselinux: restorecon: revisit pinning files to avoid TOCTOU issues")
Fixes: d97979f1b53a ("restorecond: pin watched directories")
Signed-off-by: Stephen Smalley <stephen.smalley.work@gmail.com>
---
 restorecond/.gitignore               |   1 +
 restorecond/Makefile                 |   8 +-
 restorecond/restorecond.c            |   2 +-
 restorecond/restorecond.h            |   1 +
 restorecond/tests/test_linked_home.c | 192 +++++++++++++++++++++++++++
 restorecond/watch.c                  |  15 +++
 6 files changed, 216 insertions(+), 3 deletions(-)
 create mode 100644 restorecond/tests/test_linked_home.c

diff --git a/restorecond/.gitignore b/restorecond/.gitignore
index 2edddf869e3b..6e49ab0602a7 100644
--- a/restorecond/.gitignore
+++ b/restorecond/.gitignore
@@ -2,4 +2,5 @@ restorecond
 tests/test_watch_dots
 tests/test_user_stdin
 tests/test_log_escape
+tests/test_linked_home
 tests/test_watch_openat2
diff --git a/restorecond/Makefile b/restorecond/Makefile
index 066692be8acb..32508753f8bd 100644
--- a/restorecond/Makefile
+++ b/restorecond/Makefile
@@ -57,7 +57,7 @@ relabel: install
 	/sbin/restorecon $(DESTDIR)$(SBINDIR)/restorecond 
 
 clean:
-	-rm -f restorecond *.o *~ tests/test_watch_dots tests/test_log_escape tests/test_user_stdin tests/test_watch_openat2
+	-rm -f restorecond *.o *~ tests/test_watch_dots tests/test_log_escape tests/test_linked_home tests/test_user_stdin tests/test_watch_openat2
 
 tests/test_watch_dots: tests/test_watch_dots.c watch.c stringslist.o restorecond.h
 	$(CC) $(CPPFLAGS) $(CFLAGS) $(LDFLAGS) -o $@ $< stringslist.o $(LDLIBS)
@@ -65,14 +65,18 @@ tests/test_watch_dots: tests/test_watch_dots.c watch.c stringslist.o restorecond
 tests/test_log_escape: tests/test_log_escape.c watch.c stringslist.o restorecond.h
 	$(CC) $(CPPFLAGS) $(CFLAGS) $(LDFLAGS) -o $@ $< stringslist.o $(LDLIBS)
 
+tests/test_linked_home: tests/test_linked_home.c watch.c stringslist.o restorecond.h
+	$(CC) $(CPPFLAGS) $(CFLAGS) $(LDFLAGS) -o $@ $< stringslist.o $(LDLIBS)
+
 tests/test_user_stdin: tests/test_user_stdin.c user.c restorecond.h
 	$(CC) $(CPPFLAGS) $(CFLAGS) $(LDFLAGS) -o $@ $< $(LDLIBS)
 
 tests/test_watch_openat2: tests/test_watch_openat2.c watch.o stringslist.o utmpwatcher.o restorecond.h
 	$(CC) $(CPPFLAGS) $(CFLAGS) $(LDFLAGS) -o $@ $< watch.o stringslist.o utmpwatcher.o $(LDLIBS)
 
-test: tests/test_watch_dots tests/test_log_escape tests/test_user_stdin tests/test_watch_openat2
+test: tests/test_watch_dots tests/test_log_escape tests/test_linked_home tests/test_user_stdin tests/test_watch_openat2
 	./tests/test_watch_dots
 	./tests/test_log_escape
+	./tests/test_linked_home
 	./tests/test_user_stdin
 	./tests/test_watch_openat2
diff --git a/restorecond/restorecond.c b/restorecond/restorecond.c
index 495bf1971330..a8bb9399dae7 100644
--- a/restorecond/restorecond.c
+++ b/restorecond/restorecond.c
@@ -237,7 +237,7 @@ int main(int argc, char **argv)
 	if (!pwd)
 		exitApp("getpwuid");
 
-	homedir = strdup(pwd->pw_dir);
+	homedir = watch_homedir(pwd->pw_dir);
 	if (!homedir)
 		exitApp("strdup");
 
diff --git a/restorecond/restorecond.h b/restorecond/restorecond.h
index 7e209226d840..c7611c7ef06d 100644
--- a/restorecond/restorecond.h
+++ b/restorecond/restorecond.h
@@ -37,6 +37,7 @@ extern int server(int, const char *watch_file);
 
 extern void exitApp(const char *msg) __attribute__((__noreturn__));
 extern void read_config(int fd, const char *watch_file);
+extern char *watch_homedir(const char *dir);
 
 extern int watch(int fd, const char *watch_file);
 extern void watch_list_add(int inotify_fd, const char *path);
diff --git a/restorecond/tests/test_linked_home.c b/restorecond/tests/test_linked_home.c
new file mode 100644
index 000000000000..4415e03eb9b3
--- /dev/null
+++ b/restorecond/tests/test_linked_home.c
@@ -0,0 +1,192 @@
+/*
+ * Check that the instance of a user watches and relabels a home directory
+ * that the account names through a symbolic link, as /home/alice where
+ * /home is a link to /srv/home.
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
+/* The file contexts are not reloaded here. */
+void restore_refresh(struct restore_opts *opts __attribute__((unused)))
+{
+}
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
+static char *name(const char *rest)
+{
+	char *path;
+
+	if (asprintf(&path, "%s/%s", top, rest) < 0)
+		exitApp("asprintf");
+	return path;
+}
+
+static void make_dir(const char *rest)
+{
+	char *path = name(rest);
+
+	if (mkdir(path, 0700) < 0)
+		exitApp(path);
+	free(path);
+}
+
+static void make_link(const char *target, const char *rest)
+{
+	char *path = name(rest);
+
+	if (symlink(target, path) < 0)
+		exitApp(path);
+	free(path);
+}
+
+/*
+ * Read a configuration with the one entry @entry for a user with the home
+ * directory @home. Return whether a file is relabeled, and whether the
+ * directory is watched in *watched.
+ */
+static int relabels(int fd, const char *home, const char *entry, int *watched)
+{
+	char *conf = name("etc/restorecond_user.conf");
+	FILE *fp = fopen(conf, "w");
+
+	if (!fp || fprintf(fp, "%s\n", entry) < 0 || fclose(fp) != 0)
+		exitApp(conf);
+	relabeled[0] = '\0';
+	homedir = home;
+	read_config(fd, conf);
+	free(conf);
+	*watched = !watch_list_isempty();
+	watch_list_free(fd);
+	return relabeled[0] != '\0';
+}
+
+int main(void)
+{
+	char expected[2 * PATH_MAX];
+	const char *tmpdir = getenv("TMPDIR");
+	char *account, *real, *home;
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
+	make_dir("srv");
+	make_dir("srv/home");
+	make_dir("srv/home/alice");
+	make_dir("srv/home/alice/notes");
+	make_dir("srv/home/alice/secret");
+	make_dir("srv/home/alice/secret/key");
+	make_link("srv/home", "home");
+	make_link("secret", "srv/home/alice/link");
+
+	fd = inotify_init();
+	if (fd < 0) {
+		perror("inotify_init");
+		return 2;
+	}
+
+	/* the home directory as the account has it, and where it is */
+	account = name("home/alice");
+	real = name("srv/home/alice");
+
+	check("the name of the account is not watched as it is",
+	      !relabels(fd, account, "~/*", &watched) && !watched);
+
+	home = watch_homedir(account);
+	check("the home directory is resolved", home && !strcmp(home, real));
+	snprintf(expected, sizeof(expected), "%s/link\n%s/notes\n%s/secret\n",
+		 real, real, real);
+	check("its files are watched and relabeled by their real path",
+	      home && relabels(fd, home, "~/*", &watched) && watched &&
+		      !strcmp(relabeled, expected));
+	check("a link below the home directory is still refused",
+	      home && !relabels(fd, home, "~/link/*", &watched) && !watched);
+	free(home);
+
+	home = watch_homedir(real);
+	check("a home directory without links stays as it is",
+	      home && !strcmp(home, real));
+	free(home);
+
+	free(account);
+	account = name("home/bob");
+	home = watch_homedir(account);
+	check("a home directory that is not there stays as it is",
+	      home && !strcmp(home, account));
+	free(home);
+	free(account);
+	free(real);
+
+	close(fd);
+	snprintf(expected, sizeof(expected), "rm -rf '%s'", top);
+	if (system(expected) != 0)
+		return 2;
+	return failures ? 1 : 0;
+}
diff --git a/restorecond/watch.c b/restorecond/watch.c
index d3b5c168e3be..1f9f0ca42ff7 100644
--- a/restorecond/watch.c
+++ b/restorecond/watch.c
@@ -481,6 +481,21 @@ int watch(int fd, const char *watch_file)
 	return 0;
 }
 
+/*
+ * The home directory of the user that this instance runs for, without the
+ * symbolic links that the path of the account goes through, as /home when
+ * it is a link to /srv/home. The "~" entries are opened without following
+ * links, and are labeled by the path that they are opened by, as restorecon
+ * labels a file by its real path. Returns @dir itself when it cannot be
+ * resolved, and NULL without memory.
+ */
+char *watch_homedir(const char *dir)
+{
+	char *path = realpath(dir, NULL);
+
+	return path ? path : strdup(dir);
+}
+
 static void process_config(int fd, FILE *cfg)
 {
 	char *line_buf = NULL;
-- 
2.56.1

