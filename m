Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.222.181
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798492115;
	b=kA3VHtx68MSJut9aSny+a+Ga5Hwyrbia+yrHKj5xqkVOU13U2WcC5vk2Px6lVEC2VAIc
	 Lwy9QwR0t1wOqatODIKh9QqrGm36WM1Kz1SVN5EhHOXz/JQMxl/huhrQkjy45R7iKDxw+
	 XpYLPK+Sa49twBcXDPAFfopRslGj39P10yWlVxVb+7MADhdiylknGK8tvXTRiWViUD4tH
	 vQEhiSl1QWop1/GPgIHDy07/PN1KqbDr+ekomw4sV82cNCRsFUQPqXytb+Z3mWbV6ufZN
	 bXUjhBclVki6TuSok+748hvVYW3ODcF1gKEiPFVjy621l9MWHJHM7/DvA7N20sVfy8A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798492115;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=qgKWv9ejUxC5eFBVUgbv4QxQcA3mZDLguIKFTWd6iQQ=;
	b=Mk5/bTk2yxniPwnEnQKa64EeFcbmGVnptM+Avb5/htLtrwPTKMtdAkJKmR7pIW66aeO8
	 hGeHPzsQqAErM97tJgrLygdGDydx8NcZg0l9Ll5hjMvN3OeKWFFFOQHY7a5/U11jYCDJx
	 iTRN2zyCQXWpw2Rl2o97REa23Ht6wU8j2nc6u8UTZdTw7yRRh4+FH5Q1kDVBrW0XDYkW8
	 3K7ifx3tDOGpRELpsb98fMbCb/wTtGDVkKep+qJvoiEOe3fBIagtLbjQy5BKdQif59+Nv
	 TpjCv/tTOHF0McZUSVDinGm7Ht/YCAto9io3PS7X1IxkJmPp/uq9cSqndDckUbOxi1Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=zNHrspia;
	arc=none smtp.remote-ip=209.85.222.181
Received: from mail-qk1-f181.google.com (mail-qk1-f181.google.com [209.85.222.181])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 38A99606A31F
	for <selinux@vger.kernel.org>; Mon, 28 Dec 2026 21:08:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 38A99606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=zNHrspia
Received: by mail-qk1-f181.google.com with SMTP id af79cd13be357-952e8420bdbso584618585a.2
        for <selinux@vger.kernel.org>; Mon, 28 Dec 2026 13:08:35 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798492114; x=1799096914; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=qgKWv9ejUxC5eFBVUgbv4QxQcA3mZDLguIKFTWd6iQQ=;
        b=zNHrspiatWVJEQiIBqR44LXSnJv8avL2vtUlHCHsIc1hwMPdHrWXVLhSTjDt2ZASuH
         jOmsaKR6XPG2E8OJ4oVJQrPeVKe81swy3JDt84UBLx9zmle3yHyJ3sqIdDLpJSV27LVD
         avHpwPSmXD9TiZWxCMMbe5D+W07JI170c6lkT/GVknoOInAf8btWk894jdKfNqfj6q7Y
         PXf1ctfhpPAlSynhP7/cfBhW3Oq1eCekRQJHCQ1gbw1Uo5EG/bV8LB8Me2aIVHd6CGZQ
         S/7sMT9sMCqXutc7JRzW8NoYJpyFo5zCcfLndEuDQe7a7bFui0UbVMMOPYKmmhxeRaeY
         rZ4w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798492114; x=1799096914;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=qgKWv9ejUxC5eFBVUgbv4QxQcA3mZDLguIKFTWd6iQQ=;
        b=qVG5AHDmhkiXg4SbxVqzuQut/1CvgZVo/oWpnTWQe3GkpxYBo6Ux0P+4RtT2ywMsYd
         4vDPONysK7+pwjWCiq4Rl8cxzasUMVL9Ox0Mla9mZs1cfBfPuwGVqTlqXNJ1V5GaoOWg
         B/QuKZiEU6uw/LS2gqPY4b4OCdxX1WfEP2YfVws42vsP//Nn0odabOeBtilPuvxvjIyi
         Jz1C1GKapoLElA9YTgkBzgJSnspBR6ItykvBcMl+GiFAhqa31K6bHOvyT49xCGeJtCuD
         h7pp9OYCLaufrYvJTOxUrQG+uNH0w7rCRdWb1y/ZeGGXoNErcubKTttLsinirLMAod1C
         QEzQ==
X-Gm-Message-State: AB4q+uFxJ23l0vwTwMT+98yU/c5sNGOji8qiqv/ylBBuPjcyLE7jSPmF
	/tmld8Zel9IaMTJhOqgwXg5UKD5gjmnfxeEkTwEQOopauTWOmHGbrC4rQ/SH6nbO
X-Gm-Gg: AZFdTZdaySf00nmlTZINgXKuEqTMoi75kRYRSXB0gw83Slg/Sli5ddyMoGmPolbb4Qj
	vTQM7cqzEbbaEUX7FcPyMkKjxNOu8r4T0bsdCJB06fJfw+bSzOH8fXbFAYLlNR060AXZxwVLmsd
	gCQUUJaE3y5e8dQ9Xi8WH2TFY+VA+SKCm/XUcfls8+QKKrfIlK9xOCIt81mz8sHKakF/ZtdvCyE
	yiYirJ3D1Z21djEdT5yeG3yn15j+h5MELkVA0VYujoowmTn1/pylSHDnnrzRaTXpwo8FcfoEC9c
	6nDeelNUcVijNuKh72oqnvQgKWEQEUKMkTzUsdekzdQjwzgsfgJTeQuhpzFPjialoGASh4z8Xx+
	t9Q1oCvcKTFH8Sv/TYihX7pXio8Cdq2bPHm8fmcKf/h/F6JKT/ipsp/ns1Di+RJUV2WvPOc6Gx7
	MtB3pq+YnsLpFMfNdyJrbz9DGkagy5S7lDr210uHg6nT0jW6ZQBZWqY7I1qKPHmcQ3l6tD7sxX4
	/XktAMiZAI4cAnUFtleypyl5bFBW/10y/jZm7Wu22w+KXH2MBMn6ABI69p/S3zQEgj1UXe9/Fye
	CPz07kzPgpyKKNtRdg21mUWllMw3kWexNaMlBr5NHLb3q5GRcbRpml9L1QQ9G8VzJu7Jq7VwniL
	LW/7/jEK21nqHr/YepAWQvQARCld4CcTb1SSuiMXDkF7rc1vavAkx6v0TDM4BijhzjMSye0IVUC
	gJjPVFgihfTQsR7UjAEje7vGnqR491tqIdV6dJ5izZs7Mqj7HvVfD6/CsEvLGrKEAbIJcg
X-Received: by 2002:a05:620a:c41:b0:952:c6c7:7309 with SMTP id af79cd13be357-9562cda2218mr3898893785a.61.1798492113987;
        Mon, 28 Dec 2026 13:08:33 -0800 (PST)
Received: from fedora (ec2-52-70-167-183.compute-1.amazonaws.com. [52.70.167.183])
        by smtp.gmail.com with ESMTPSA id af79cd13be357-951df9f7de6sm2206175685a.26.2026.12.28.13.08.33
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 28 Dec 2026 13:08:33 -0800 (PST)
From: Stephen Smalley <stephen.smalley.work@gmail.com>
To: selinux@vger.kernel.org
Cc: plautrba@redhat.com,
	omosnacek@gmail.com,
	jason@perfinion.com,
	jwcart2@gmail.com,
	cathy.hu@suse.com,
	Stephen Smalley <stephen.smalley.work@gmail.com>
Subject: [PATCH 140/423] restorecon_xattr: exclude a directory by its canonical name as well
Date: Mon, 28 Dec 2026 16:01:31 -0500
Message-ID: <20261228210648.3758819-140-stephen.smalley.work@gmail.com>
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

restorecon_xattr walks the canonical name of its pathname, and a
directory is excluded when its name in that walk is on the list as a
string.  A directory given with -e by a name that leads through a
symbolic link is therefore not skipped.  With /home a link to
var/home,

    restorecon_xattr -r -e /home/alice /

lists and, with -d or -D, removes the digests below /var/home/alice.

setfiles and restorecon have the same comparison and already exclude
the canonical name next to the name as given, following only links
that no other user can replace.  Move that code from setfiles.c to
restore.c, which the three programs share, and use it for
restorecon_xattr -e.

Fixes: d59932a7ce03 ("policycoreutils: Resolve path in restorecon_xattr")
Reference: ANT-2026-266CFNBX
Signed-off-by: Stephen Smalley <stephen.smalley.work@gmail.com>
---
 policycoreutils/.gitignore                    |   1 +
 policycoreutils/setfiles/Makefile             |  12 +-
 policycoreutils/setfiles/restore.c            | 198 ++++++++++++++++++
 policycoreutils/setfiles/restore.h            |   1 +
 policycoreutils/setfiles/restorecon_xattr.8   |   6 +
 policycoreutils/setfiles/restorecon_xattr.c   |   2 +-
 policycoreutils/setfiles/setfiles.c           | 198 +-----------------
 .../setfiles/tests/test_xattr_exclude.c       | 183 ++++++++++++++++
 8 files changed, 401 insertions(+), 200 deletions(-)
 create mode 100644 policycoreutils/setfiles/tests/test_xattr_exclude.c

diff --git a/policycoreutils/.gitignore b/policycoreutils/.gitignore
index 035b39c6e16d..db1c6569d6ea 100644
--- a/policycoreutils/.gitignore
+++ b/policycoreutils/.gitignore
@@ -13,6 +13,7 @@ setfiles/restorecon_xattr
 setfiles/setfiles
 setfiles/tests/test-glob-dots
 setfiles/tests/test-restorecon-count
+setfiles/tests/test-xattr-exclude
 setfiles/tests/test-setfiles-audit
 setsebool/setsebool
 unsetfiles/unsetfiles
diff --git a/policycoreutils/setfiles/Makefile b/policycoreutils/setfiles/Makefile
index 82d0d9ba41f4..c7b45e3b9fa3 100644
--- a/policycoreutils/setfiles/Makefile
+++ b/policycoreutils/setfiles/Makefile
@@ -35,6 +35,13 @@ tests/test-restorecon-count: tests/test_restorecon_count.c setfiles.c restore.c
 tests/test-glob-dots: tests/test_glob_dots.c restore.c
 	$(CC) $(CPPFLAGS) $(CFLAGS) $(LDFLAGS) -o $@ $^ -Wl,--wrap=selinux_restorecon_parallel $(LDLIBS)
 
+XATTR_TEST_WRAPS = main is_selinux_enabled selabel_open selabel_close \
+	selinux_restorecon_set_sehandle selinux_restorecon_set_exclude_list \
+	selinux_restorecon_xattr
+
+tests/test-xattr-exclude: tests/test_xattr_exclude.c restorecon_xattr.c restore.c
+	$(CC) $(CPPFLAGS) $(CFLAGS) $(LDFLAGS) -o $@ $^ $(addprefix -Wl$(COMMA)--wrap=,$(XATTR_TEST_WRAPS)) $(LDLIBS)
+
 AUDIT_TEST_WRAPS = main is_selinux_enabled selabel_open selabel_close \
 	selinux_restorecon_set_sehandle selinux_restorecon_parallel \
 	selinux_restorecon_get_skipped_errors \
@@ -43,9 +50,10 @@ AUDIT_TEST_WRAPS = main is_selinux_enabled selabel_open selabel_close \
 tests/test-setfiles-audit: tests/test_setfiles_audit.c setfiles.c restore.c
 	$(CC) $(CPPFLAGS) $(CFLAGS) $(LDFLAGS) -o $@ $^ $(addprefix -Wl$(COMMA)--wrap=,$(AUDIT_TEST_WRAPS)) $(LDLIBS)
 
-test: tests/test-restorecon-count tests/test-glob-dots
+test: tests/test-restorecon-count tests/test-glob-dots tests/test-xattr-exclude
 	./tests/test-restorecon-count
 	./tests/test-glob-dots
+	./tests/test-xattr-exclude
 
 # The audit record is only sent in a build with libaudit.
 ifeq ($(AUDITH), y)
@@ -72,7 +80,7 @@ install: all
 	done
 
 clean:
-	rm -f setfiles restorecon restorecon_xattr *.o tests/test-restorecon-count tests/test-glob-dots tests/test-setfiles-audit
+	rm -f setfiles restorecon restorecon_xattr *.o tests/test-restorecon-count tests/test-glob-dots tests/test-xattr-exclude tests/test-setfiles-audit
 
 relabel: install
 	$(DESTDIR)$(SBINDIR)/restorecon $(DESTDIR)$(SBINDIR)/setfiles $(DESTDIR)$(SBINDIR)/restorecon_xattr
diff --git a/policycoreutils/setfiles/restore.c b/policycoreutils/setfiles/restore.c
index b69b7ed7c425..24c896f510d0 100644
--- a/policycoreutils/setfiles/restore.c
+++ b/policycoreutils/setfiles/restore.c
@@ -5,9 +5,11 @@
 
 #include "restore.h"
 #include <dirent.h>
+#include <fcntl.h>
 #include <glob.h>
 #include <stdbool.h>
 #include <sys/stat.h>
+#include <unistd.h>
 
 #ifndef GLOB_BRACE
 #define GLOB_BRACE 0
@@ -247,3 +249,199 @@ void add_exclude(const char *directory)
 	exclude_count++;
 	exclude_list[exclude_count] = NULL;
 }
+
+/* Symbolic links to follow in the name of an excluded directory */
+#define EXCLUDE_MAX_LINKS 40
+
+/*
+ * Whether nobody but root and the caller can put a name into the directory
+ * dirfd or take one out of it: it belongs to one of them, and no other user
+ * can write to it unless it has the sticky bit.
+ */
+static bool private_dir(int dirfd)
+{
+	struct stat sb;
+
+	if (fstatat(dirfd, "", &sb, AT_EMPTY_PATH) < 0)
+		return false;
+	if (sb.st_uid != 0 && sb.st_uid != geteuid())
+		return false;
+	return !(sb.st_mode & (S_IWGRP | S_IWOTH)) || (sb.st_mode & S_ISVTX);
+}
+
+/*
+ * Canonicalize the absolute pathname name like realpath(3), but only follow
+ * the symbolic links that belong to root or to the caller, and only where
+ * no other user can replace them: in a directory of root or of the caller
+ * that others cannot write to, or that has the sticky bit. Whoever owns or
+ * can write to a directory that the name leads through can put a link
+ * there, and could otherwise have any directory excluded, e.g. /etc.
+ * This is the rule of resolve_exclude() in fixfiles, which passes the names
+ * of fixfiles_exclude_dirs on with -e: keep the two the same.
+ *
+ * Such a user can also exchange what is there at any time. So each name is
+ * opened once, in the directory that the walk has reached and without
+ * following a link, and the owner and the target are those of the link that
+ * this has opened: no name is looked up a second time.
+ *
+ * Returns the canonical pathname, or NULL with errno set. If a link that is
+ * not followed is in the way, errno is EPERM and *link is its name.
+ */
+static char *resolve_exclude(const char *name, char **link)
+{
+	const int dirflags = O_PATH | O_DIRECTORY | O_CLOEXEC;
+	char *out = strdup("/"), *rest = strdup(name), *next = NULL;
+	/* one more than a target can have, to tell one that is cut off */
+	char target[PATH_MAX + 1];
+	const char *p = rest;
+	unsigned int links = 0;
+	/* the directory out, and what a name in it has opened */
+	int dirfd, fd = -1;
+	struct stat sb;
+	size_t len;
+	ssize_t n;
+	int saved;
+
+	*link = NULL;
+	dirfd = open("/", dirflags);
+	if (!out || !rest)
+		goto oom;
+	if (dirfd < 0)
+		goto err;
+
+	for (;;) {
+		p += strspn(p, "/");
+		len = strcspn(p, "/");
+		if (!len)
+			break;
+
+		if (len == 1 && p[0] == '.') {
+			p += len;
+			continue;
+		}
+		if (len == 2 && p[0] == '.' && p[1] == '.') {
+			/* out has no symbolic links: drop its last name */
+			char *slash = strrchr(out, '/');
+
+			fd = openat(dirfd, "..", dirflags | O_NOFOLLOW);
+			if (fd < 0)
+				goto err;
+			close(dirfd);
+			dirfd = fd;
+			fd = -1;
+			slash[slash == out ? 1 : 0] = '\0';
+			p += len;
+			continue;
+		}
+
+		if (asprintf(&next, "%s/%.*s", out[1] ? out : "", (int)len, p) <
+		    0) {
+			next = NULL;
+			goto oom;
+		}
+		fd = openat(dirfd, strrchr(next, '/') + 1,
+			    O_PATH | O_NOFOLLOW | O_CLOEXEC);
+		if (fd < 0 || fstatat(fd, "", &sb, AT_EMPTY_PATH) < 0)
+			goto err;
+
+		if (!S_ISLNK(sb.st_mode)) {
+			/* A name after it fails unless this is a directory. */
+			close(dirfd);
+			dirfd = fd;
+			fd = -1;
+			free(out);
+			out = next;
+			next = NULL;
+			p += len;
+			continue;
+		}
+
+		if ((sb.st_uid != 0 && sb.st_uid != geteuid()) ||
+		    !private_dir(dirfd)) {
+			*link = next;
+			next = NULL;
+			errno = EPERM;
+			goto err;
+		}
+		if (++links > EXCLUDE_MAX_LINKS) {
+			errno = ELOOP;
+			goto err;
+		}
+		/* the target of the link that was opened and looked at */
+		n = readlinkat(fd, "", target, sizeof(target));
+		if (n < 0)
+			goto err;
+		if ((size_t)n >= sizeof(target)) {
+			errno = ENAMETOOLONG;
+			goto err;
+		}
+		target[n] = '\0';
+		close(fd);
+		fd = -1;
+		free(next);
+
+		/* Go on with the target, then with what follows the link. */
+		if (asprintf(&next, "%s/%s", target, p + len) < 0) {
+			next = NULL;
+			goto oom;
+		}
+		free(rest);
+		rest = next;
+		next = NULL;
+		p = rest;
+		if (target[0] == '/') {
+			fd = open("/", dirflags);
+			if (fd < 0)
+				goto err;
+			close(dirfd);
+			dirfd = fd;
+			fd = -1;
+			out[1] = '\0';
+		}
+	}
+
+	close(dirfd);
+	free(rest);
+	return out;
+
+oom:
+	errno = ENOMEM;
+err:
+	saved = errno;
+	if (dirfd >= 0)
+		close(dirfd);
+	if (fd >= 0)
+		close(fd);
+	free(out);
+	free(rest);
+	free(next);
+	errno = saved;
+	return NULL;
+}
+
+/*
+ * Exclude a directory. The excluded directories are matched as strings against
+ * the pathnames to label, which SELINUX_RESTORECON_REALPATH canonicalizes, so
+ * exclude the canonical name as well.
+ */
+void exclude_directory(const char *progname, const char *arg)
+{
+	char *resolved, *link;
+
+	add_exclude(arg);
+
+	resolved = resolve_exclude(arg, &link);
+	if (!resolved && errno == ENOMEM) {
+		fprintf(stderr, "%s:  out of memory while excluding %s\n",
+			progname, arg);
+		exit(-1);
+	}
+	if (link)
+		fprintf(stderr,
+			"%s:  %s is a symbolic link that another user owns or can replace: not excluding the directory that %s leads to\n",
+			progname, link, arg);
+	if (resolved && strcmp(resolved, arg) != 0)
+		add_exclude(resolved);
+	free(resolved);
+	free(link);
+}
diff --git a/policycoreutils/setfiles/restore.h b/policycoreutils/setfiles/restore.h
index 36bb11422f6b..63a49dd2a4e8 100644
--- a/policycoreutils/setfiles/restore.h
+++ b/policycoreutils/setfiles/restore.h
@@ -53,6 +53,7 @@ struct restore_opts {
 void restore_init(struct restore_opts *opts);
 void restore_finish(void);
 void add_exclude(const char *directory);
+void exclude_directory(const char *progname, const char *arg);
 int process_path(const char *path, struct restore_opts *opts, size_t nthreads,
 		 long unsigned *skipped_errors, long unsigned *relabeled_files);
 int process_glob(char *name, struct restore_opts *opts, size_t nthreads,
diff --git a/policycoreutils/setfiles/restorecon_xattr.8 b/policycoreutils/setfiles/restorecon_xattr.8
index 51d12a4dbb80..eaa90cde2aae 100644
--- a/policycoreutils/setfiles/restorecon_xattr.8
+++ b/policycoreutils/setfiles/restorecon_xattr.8
@@ -96,6 +96,12 @@ directory digest entries, and is shown for reference only).
 .I directory
 .br
 directory to exclude (repeat option for more than one directory).
+If the name leads through symbolic links, the directory that it leads to is
+excluded, under the rules that
+.BR setfiles (8)
+has for its
+.B \-e
+option.
 .TP
 .B \-f
 .I specfile
diff --git a/policycoreutils/setfiles/restorecon_xattr.c b/policycoreutils/setfiles/restorecon_xattr.c
index e8604ec63c29..9a9dd6cd948d 100644
--- a/policycoreutils/setfiles/restorecon_xattr.c
+++ b/policycoreutils/setfiles/restorecon_xattr.c
@@ -88,7 +88,7 @@ int main(int argc, char **argv)
 					optarg, strerror(errno));
 				break;
 			}
-			add_exclude(optarg);
+			exclude_directory("restorecon_xattr", optarg);
 			break;
 		case 'f':
 			fc_file = optarg;
diff --git a/policycoreutils/setfiles/setfiles.c b/policycoreutils/setfiles/setfiles.c
index d14a681647ab..e3a02c5e7126 100644
--- a/policycoreutils/setfiles/setfiles.c
+++ b/policycoreutils/setfiles/setfiles.c
@@ -69,202 +69,6 @@ static void set_rootpath(const char *arg)
 	}
 }
 
-/* Symbolic links to follow in the name of an excluded directory */
-#define EXCLUDE_MAX_LINKS 40
-
-/*
- * Whether nobody but root and the caller can put a name into the directory
- * dirfd or take one out of it: it belongs to one of them, and no other user
- * can write to it unless it has the sticky bit.
- */
-static bool private_dir(int dirfd)
-{
-	struct stat sb;
-
-	if (fstatat(dirfd, "", &sb, AT_EMPTY_PATH) < 0)
-		return false;
-	if (sb.st_uid != 0 && sb.st_uid != geteuid())
-		return false;
-	return !(sb.st_mode & (S_IWGRP | S_IWOTH)) || (sb.st_mode & S_ISVTX);
-}
-
-/*
- * Canonicalize the absolute pathname name like realpath(3), but only follow
- * the symbolic links that belong to root or to the caller, and only where
- * no other user can replace them: in a directory of root or of the caller
- * that others cannot write to, or that has the sticky bit. Whoever owns or
- * can write to a directory that the name leads through can put a link
- * there, and could otherwise have any directory excluded, e.g. /etc.
- * This is the rule of resolve_exclude() in fixfiles, which passes the names
- * of fixfiles_exclude_dirs on with -e: keep the two the same.
- *
- * Such a user can also exchange what is there at any time. So each name is
- * opened once, in the directory that the walk has reached and without
- * following a link, and the owner and the target are those of the link that
- * this has opened: no name is looked up a second time.
- *
- * Returns the canonical pathname, or NULL with errno set. If a link that is
- * not followed is in the way, errno is EPERM and *link is its name.
- */
-static char *resolve_exclude(const char *name, char **link)
-{
-	const int dirflags = O_PATH | O_DIRECTORY | O_CLOEXEC;
-	char *out = strdup("/"), *rest = strdup(name), *next = NULL;
-	/* one more than a target can have, to tell one that is cut off */
-	char target[PATH_MAX + 1];
-	const char *p = rest;
-	unsigned int links = 0;
-	/* the directory out, and what a name in it has opened */
-	int dirfd, fd = -1;
-	struct stat sb;
-	size_t len;
-	ssize_t n;
-	int saved;
-
-	*link = NULL;
-	dirfd = open("/", dirflags);
-	if (!out || !rest)
-		goto oom;
-	if (dirfd < 0)
-		goto err;
-
-	for (;;) {
-		p += strspn(p, "/");
-		len = strcspn(p, "/");
-		if (!len)
-			break;
-
-		if (len == 1 && p[0] == '.') {
-			p += len;
-			continue;
-		}
-		if (len == 2 && p[0] == '.' && p[1] == '.') {
-			/* out has no symbolic links: drop its last name */
-			char *slash = strrchr(out, '/');
-
-			fd = openat(dirfd, "..", dirflags | O_NOFOLLOW);
-			if (fd < 0)
-				goto err;
-			close(dirfd);
-			dirfd = fd;
-			fd = -1;
-			slash[slash == out ? 1 : 0] = '\0';
-			p += len;
-			continue;
-		}
-
-		if (asprintf(&next, "%s/%.*s", out[1] ? out : "", (int)len, p) <
-		    0) {
-			next = NULL;
-			goto oom;
-		}
-		fd = openat(dirfd, strrchr(next, '/') + 1,
-			    O_PATH | O_NOFOLLOW | O_CLOEXEC);
-		if (fd < 0 || fstatat(fd, "", &sb, AT_EMPTY_PATH) < 0)
-			goto err;
-
-		if (!S_ISLNK(sb.st_mode)) {
-			/* A name after it fails unless this is a directory. */
-			close(dirfd);
-			dirfd = fd;
-			fd = -1;
-			free(out);
-			out = next;
-			next = NULL;
-			p += len;
-			continue;
-		}
-
-		if ((sb.st_uid != 0 && sb.st_uid != geteuid()) ||
-		    !private_dir(dirfd)) {
-			*link = next;
-			next = NULL;
-			errno = EPERM;
-			goto err;
-		}
-		if (++links > EXCLUDE_MAX_LINKS) {
-			errno = ELOOP;
-			goto err;
-		}
-		/* the target of the link that was opened and looked at */
-		n = readlinkat(fd, "", target, sizeof(target));
-		if (n < 0)
-			goto err;
-		if ((size_t)n >= sizeof(target)) {
-			errno = ENAMETOOLONG;
-			goto err;
-		}
-		target[n] = '\0';
-		close(fd);
-		fd = -1;
-		free(next);
-
-		/* Go on with the target, then with what follows the link. */
-		if (asprintf(&next, "%s/%s", target, p + len) < 0) {
-			next = NULL;
-			goto oom;
-		}
-		free(rest);
-		rest = next;
-		next = NULL;
-		p = rest;
-		if (target[0] == '/') {
-			fd = open("/", dirflags);
-			if (fd < 0)
-				goto err;
-			close(dirfd);
-			dirfd = fd;
-			fd = -1;
-			out[1] = '\0';
-		}
-	}
-
-	close(dirfd);
-	free(rest);
-	return out;
-
-oom:
-	errno = ENOMEM;
-err:
-	saved = errno;
-	if (dirfd >= 0)
-		close(dirfd);
-	if (fd >= 0)
-		close(fd);
-	free(out);
-	free(rest);
-	free(next);
-	errno = saved;
-	return NULL;
-}
-
-/*
- * Exclude a directory. The excluded directories are matched as strings against
- * the pathnames to label, which SELINUX_RESTORECON_REALPATH canonicalizes, so
- * exclude the canonical name as well.
- */
-static void exclude_directory(const char *arg)
-{
-	char *resolved, *link;
-
-	add_exclude(arg);
-
-	resolved = resolve_exclude(arg, &link);
-	if (!resolved && errno == ENOMEM) {
-		fprintf(stderr, "%s:  out of memory while excluding %s\n",
-			r_opts.progname, arg);
-		exit(-1);
-	}
-	if (link)
-		fprintf(stderr,
-			"%s:  %s is a symbolic link that another user owns or can replace: not excluding the directory that %s leads to\n",
-			r_opts.progname, link, arg);
-	if (resolved && strcmp(resolved, arg) != 0)
-		add_exclude(resolved);
-	free(resolved);
-	free(link);
-}
-
 /*
  * Parse a thread count, as given by the -T option or the
  * RESTORECON_THREADS environment variable.  Returns -1 on invalid input.
@@ -503,7 +307,7 @@ int main(int argc, char **argv)
 					optarg, strerror(errno));
 				break;
 			}
-			exclude_directory(optarg);
+			exclude_directory(r_opts.progname, optarg);
 			break;
 		case 'f':
 			use_input_file = 1;
diff --git a/policycoreutils/setfiles/tests/test_xattr_exclude.c b/policycoreutils/setfiles/tests/test_xattr_exclude.c
new file mode 100644
index 000000000000..790c2ecb83cf
--- /dev/null
+++ b/policycoreutils/setfiles/tests/test_xattr_exclude.c
@@ -0,0 +1,183 @@
+/* SPDX-License-Identifier: CC0-1.0 */
+/*
+ * Run restorecon_xattr's main() against stand-ins for the libselinux calls
+ * and check which directories it excludes for -e.  The walk is over the
+ * canonical name of the pathname, so a directory that is named through a
+ * symbolic link has to be excluded by its canonical name as well.
+ */
+#define _GNU_SOURCE
+#undef NDEBUG
+#include <assert.h>
+#include <limits.h>
+#include <stdbool.h>
+#include <stdio.h>
+#include <stdlib.h>
+#include <string.h>
+#include <sys/stat.h>
+#include <sys/wait.h>
+#include <unistd.h>
+#include <selinux/selinux.h>
+#include <selinux/label.h>
+#include <selinux/restorecon.h>
+
+int __real_main(int argc, char **argv);
+int __wrap_main(void);
+int __wrap_is_selinux_enabled(void);
+struct selabel_handle *__wrap_selabel_open(unsigned int backend,
+					   const struct selinux_opt *opts,
+					   unsigned nopts);
+void __wrap_selabel_close(struct selabel_handle *handle);
+void __wrap_selinux_restorecon_set_sehandle(struct selabel_handle *handle);
+void __wrap_selinux_restorecon_set_exclude_list(const char **exclude_list);
+int __wrap_selinux_restorecon_xattr(const char *pathname,
+				    unsigned int xattr_flags,
+				    struct dir_xattr ***xattr_list);
+
+/* The directories that the walk has to skip, and those it was told to. */
+static const char *expected[4];
+static const char **excluded;
+static bool walked;
+
+int __wrap_is_selinux_enabled(void)
+{
+	return 1;
+}
+
+struct selabel_handle *__wrap_selabel_open(unsigned int backend,
+					   const struct selinux_opt *opts,
+					   unsigned nopts)
+{
+	static long handle;
+
+	(void)backend;
+	(void)opts;
+	(void)nopts;
+	return (void *)&handle;
+}
+
+void __wrap_selabel_close(struct selabel_handle *handle)
+{
+	(void)handle;
+}
+
+void __wrap_selinux_restorecon_set_sehandle(struct selabel_handle *handle)
+{
+	(void)handle;
+}
+
+void __wrap_selinux_restorecon_set_exclude_list(const char **exclude_list)
+{
+	excluded = exclude_list;
+}
+
+static bool is_excluded(const char *directory)
+{
+	size_t i;
+
+	for (i = 0; excluded && excluded[i]; i++) {
+		if (strcmp(excluded[i], directory) == 0)
+			return true;
+	}
+	return false;
+}
+
+int __wrap_selinux_restorecon_xattr(const char *pathname,
+				    unsigned int xattr_flags,
+				    struct dir_xattr ***xattr_list)
+{
+	size_t i, n = 0;
+
+	(void)pathname;
+	(void)xattr_flags;
+	(void)xattr_list;
+
+	for (i = 0; expected[i]; i++)
+		assert(is_excluded(expected[i]));
+	while (excluded && excluded[n])
+		n++;
+	assert(n == i);
+	walked = true;
+	return 0;
+}
+
+static void run_case(const char *exclude, const char *pathname,
+		     const char *want1, const char *want2)
+{
+	char *argv[] = { strdup("restorecon_xattr"),
+			 strdup("-r"),
+			 strdup("-e"),
+			 strdup(exclude),
+			 strdup(pathname),
+			 NULL };
+	int status;
+	pid_t pid;
+
+	expected[0] = want1;
+	expected[1] = want2;
+	expected[2] = NULL;
+
+	pid = fork();
+	assert(pid >= 0);
+	if (!pid) {
+		alarm(15);
+		/* tell the parent that the walk was reached */
+		exit(__real_main(5, argv) == 0 && walked ? 42 : 1);
+	}
+	assert(waitpid(pid, &status, 0) == pid);
+	assert(WIFEXITED(status) && WEXITSTATUS(status) == 42);
+	free(argv[0]);
+	free(argv[1]);
+	free(argv[2]);
+	free(argv[3]);
+	free(argv[4]);
+}
+
+static char *path(const char *base, const char *name)
+{
+	char *p;
+
+	assert(asprintf(&p, "%s/%s", base, name) > 0);
+	return p;
+}
+
+int __wrap_main(void)
+{
+	char template[] = "/tmp/test-xattr-exclude-XXXXXX";
+	char *base, *real, *dir, *link, *linked, *dotted, *missing;
+
+	assert(mkdtemp(template));
+	base = realpath(template, NULL);
+	assert(base);
+
+	real = path(base, "real");
+	dir = path(base, "real/dir");
+	link = path(base, "link");
+	linked = path(base, "link/dir");
+	dotted = path(base, "real/../real/./dir");
+	missing = path(base, "link/missing");
+	assert(mkdir(real, 0700) == 0 && mkdir(dir, 0700) == 0);
+	assert(symlink("real", link) == 0);
+
+	/* a canonical name is excluded once, as given */
+	run_case(dir, base, dir, NULL);
+	/* a name through a link: as given and by its canonical name */
+	run_case(linked, base, linked, dir);
+	run_case(dotted, link, dotted, dir);
+	/* the link itself: also what it leads to */
+	run_case(link, base, link, real);
+	/* a name that is not there is ignored, and nothing is excluded */
+	run_case(missing, base, NULL, NULL);
+
+	assert(unlink(link) == 0 && rmdir(dir) == 0 && rmdir(real) == 0);
+	assert(rmdir(base) == 0);
+	free(base);
+	free(real);
+	free(dir);
+	free(link);
+	free(linked);
+	free(dotted);
+	free(missing);
+
+	printf("restorecon_xattr -e: 5 cases passed\n");
+	return 0;
+}
-- 
2.56.1

