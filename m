Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.222.178
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798492033;
	b=vWayW3LLxa34unT0pwr1Blnil7pSTLpppT/Wle1x6tZHsQ/22og8ovNLAxHDPq+3J63L
	 t+qXnC3U8grDTWR7BcAMjjy7BWzotfw+hVxfcjZNnGYXgEKUPFTpFzOSfmG61gzD7XQCl
	 4GijxARgHBbdxR7e38Iz+tH1sX5VsNHihz0/bv10A7Lprrvoe68JZrOaiNMR75frkxKAL
	 nuNxvJQHhckU0MBpV0ytzdwNMuEFwIMuT8lYUL5iGy5HV47MsDWv2osULhL9XEXePn7MY
	 KqRZWqudeTv1xTEX4Xp16BfnGO3Iu9U4Mqfisfl9CplaJuQFE8rPHNjph43FDZHQvQg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798492033;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=DWACy/gtiMswl+zhDv24c4W2ddDAyvSu44506x0Jyjc=;
	b=SNgxfumUzgwwc2atjetkk7yIfoIUGQHfOIKeXx6nPMd+wv+smmmCe+hviYPjeiFh3+oW
	 kvllpmE3ZhrT8anhEobZ6Nh5HfHJ3e7N4/bBCCbjOtHARsA1Tlve+yRBQBBiGC2MQNQl8
	 IoWJKMsVQ0WFNMGZMwMtDOJg1Rypal9f1VFYKDnyyIK3mZl9SSfpPn9EB29rNxxRKU0y7
	 uyaCNFaX9PFx34d/iKHuqHLCPec+MtEAhlmagHgA7rAhgqMuLgWCwDo5QdNvzYqX7Eo6V
	 ZF80eRt63STSfQ8cR2D+7tKNBFndpeJaBbALFs809S64KuN1GCDtY2iz6VJNnIwWkSA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=dmrX2Ilc;
	arc=none smtp.remote-ip=209.85.222.178
Received: from mail-qk1-f178.google.com (mail-qk1-f178.google.com [209.85.222.178])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 468CE606A335
	for <selinux@vger.kernel.org>; Mon, 28 Dec 2026 21:07:12 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 468CE606A335
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=dmrX2Ilc
Received: by mail-qk1-f178.google.com with SMTP id af79cd13be357-94b098d8ce5so448327585a.3
        for <selinux@vger.kernel.org>; Mon, 28 Dec 2026 13:07:12 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798492031; x=1799096831; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=DWACy/gtiMswl+zhDv24c4W2ddDAyvSu44506x0Jyjc=;
        b=dmrX2IlcVOZ7Atmp2PrpUB8s5+38+Y6IdcHIwgZW1fO1cfnlA18hTSrVKfHbp76PX7
         y3sg4ps5XitbGX/gqrFXj0EbVoYPfAlKY6EaU9pnbBhGPLYgvsBKDGNcnn/kdRC+v3UU
         hc+HoQaT+328iF0T7SjvDGgRgwRFsBecaUqDFcQns5NLM+2vQ4cPNf/y8ygoPX+I4Ryd
         HEleE3u9pi5vVttITRfyKvo0+mr8mypOTF3VbAoMYG/JQEDoAKwiZ10hJUY5LZG3NOc6
         fcQ/bdL1ywbBi/LJ6CS8bWztb1qPouBuDg9h9TZeCEVrP07aPwO0rP1ASYPjDCmniZ5y
         tfHQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798492031; x=1799096831;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=DWACy/gtiMswl+zhDv24c4W2ddDAyvSu44506x0Jyjc=;
        b=B6kr0Q2IOnrV4rbybF9jyplOtTJTBYxNl89Xxn9jS0SJZYoudDXBeBSIBhTd4uTr62
         g/z0jvNJAE2uC1To/agtRIDaQyn98C9B9oa7sZOtm0AJCqqC+gAJCFtbW9vnns6uJttC
         KP5rkjVd4gp1UCQQaSAvD5i7X3QAiGg97E7A6NSLvKdIqV+Sn6Vgzwq4AxuuVOp+Tk2D
         NbMM4vorYi8dpgwT+9kHTgGdXzStaAVdj/5EmvG2UDO3RrNaTEsoOD/sjkANcveKL4C2
         eoA1LhCa6fZmtDUw9G8jKsgRpSR3Pa8PvC02lc4TAMZGtOBqy09CLFmLN2Zutb3iQqO5
         kqmA==
X-Gm-Message-State: AB4q+uFJsPxb1rrKMTgC9W6W8p9YkQeaZFFj4pM6hxPC/lr/iNJekLHF
	YsMJmqRuY85+IC90eLJxtIvQFDNRcPk1rZsCHh94O59xyYOO0QOBmMMgasIWDuWy
X-Gm-Gg: AZFdTZcNmMr1OEC8YvDWJh0fyW4nVDYubSClNYcEmUyaw5sbIQPrY9b/ehEj+CVE8PE
	RKIP9AYQ/6uwF+p888h477UNPfIUTvNlFh2u//JBm7IAnU3ZoOX3gM9c0KIgtPAJFSaBlQ8VloI
	OeyulHQmMHJDhd7G3cM+uQB4lVvxM7nBnQ8HFtp/G330dR2ui7DByQT/L1+YOdcJZspnEjE/N2m
	N8FD3AtjLZvU3omQJa+mU6jDHusU+3fDbfewPCJgFgBHKk/VZtC5gs1q9lDL34WVxebXuHraeKQ
	aaY9iHZrrrvYzsxYlb7PLawzN70skaBx9uBtJU+OmFn9h+xfErWDDJLjPHhDRHg8i7suZVrA2el
	oE+PeJLhfYjD3tw1Uju0UHokZHH4EDhEvpiP+JS+uKphJXbs3+l/2YUNcrnHr4dj1miTHU41i0y
	L+JSY0u17/j10fWQyQMtvAByPCaNoeb6xzWVKHNPnswV+1fdLm8ognGEE4tpw+kZWDlMbuDFUnC
	d2KIj9aHm9WW+KUnjhTxDbvllKt7krh9jjLuubPnAU2DSWtXLWFXCCxQNtpCM00OektA6XOI438
	mk3aaQ4HRo3Ou7cw5gNR30Ktv1eIvGw8dnamz43TwP1Sgl0F1PKVwTvlEKdLLsYwpJx11J55FKj
	8ypOW3lt9cHqPuIUhXDHUrGWypYVEH6TGMaBYK2rMh9H/5AarmKBNyEtsT7QImhH4fMjNhSt4a2
	rpAwovJV9dwoNeMPJprzMZTfILsOqXD1cKbRceWxamgqdwUwXarQjk8d1Ao3NgzjX8Ga2N
X-Received: by 2002:a05:620a:aa02:b0:94c:91de:9070 with SMTP id af79cd13be357-9562d93af9amr3012915085a.43.1798492030973;
        Mon, 28 Dec 2026 13:07:10 -0800 (PST)
Received: from fedora (ec2-52-70-167-183.compute-1.amazonaws.com. [52.70.167.183])
        by smtp.gmail.com with ESMTPSA id af79cd13be357-951df9f7de6sm2206175685a.26.2026.12.28.13.07.10
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 28 Dec 2026 13:07:10 -0800 (PST)
From: Stephen Smalley <stephen.smalley.work@gmail.com>
To: selinux@vger.kernel.org
Cc: plautrba@redhat.com,
	omosnacek@gmail.com,
	jason@perfinion.com,
	jwcart2@gmail.com,
	cathy.hu@suse.com,
	Stephen Smalley <stephen.smalley.work@gmail.com>
Subject: [PATCH 002/423] libselinux: read a class again when a policy load interrupts the read
Date: Mon, 28 Dec 2026 15:59:13 -0500
Message-ID: <20261228210648.3758819-2-stephen.smalley.work@gmail.com>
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

discover_class() reads the value of a class and its permissions from
class/<name> in selinuxfs.  A policy load builds the directories of all
classes anew aside, exchanges the new "class" directory with the one in
place, and then removes the old one with everything below it, name by
name.  A lookup that is below the old directory at that time finds some
names and not others:

- The permissions are removed before the directory that lists them.  A
  lookup that has class/<name>/perms open reads a list that lacks some
  of them, from a directory that still exists.
- Once that directory is removed, the kernel fails getdents() with
  ENOENT, which readdir() reports as the end of the directory.
- A lookup that has reached "class" or class/<name> does not find the
  index.

The class was cached without the permissions that had not been read
yet, or was taken for one that the policy does not define, although the
old and the new policy both define them, and this even when the same
policy is loaded again.

selinux_check_access() cannot tell either from a name that is unknown
to the policy, and allows the access when the policy has
handle_unknown=allow.  A confined root user could get past the passwd
class checks of su or passwd that way by having the check run during a
policy load.

Read a class from one "class" directory: open it once, and reach the
index and the permissions relative to that descriptor.  What is found
below it, and what is not, only counts if that directory was in place
during the whole lookup.  It was, if it is still in place at the end,
because a directory that was replaced does not come back.  The new
directory has the inode number of the old one, so look at the parent
instead: only the directory in place has the root of selinuxfs as its
parent.  If the directory was replaced, whether the lookup had
succeeded, failed or found no such class, read the class again; after
three more attempts fail the lookup with ESTALE, which callers do not
treat as an unknown class.  Fail the lookup as well if the check itself
fails.

A class that has an index and no directory of permissions, or a
permission that was listed and cannot be opened, is no error of its own
either: only a policy load takes them away.  Read the class again then
as well, within the same limit, whether the directory was replaced or
not, as is done when the index is not found.

A lookup now needs three descriptors at a time instead of two.

Nothing is read from the root of selinuxfs and from "class", names are
only looked up below them, so open the two with O_PATH: that takes
search permission on them and not read permission, as the lookup by
pathname did.

Kernels before 5.10 empty and fill the one "class" directory in place.
A lookup during a policy load there is read again when it finds the
permissions gone, and can otherwise miss a class or a permission as
before.

Fixes: c7d749efe2fa ("libselinux: take security_deny_unknown into account")
Reference: ANT-2026-ZKZW91Q1
Signed-off-by: Stephen Smalley <stephen.smalley.work@gmail.com>
---
 libselinux/src/stringrep.c                   | 256 +++++++++++----
 libselinux/tests/Makefile                    |   2 +-
 libselinux/tests/test_class_lookup_failure.c | 317 ++++++++++++++++++-
 3 files changed, 501 insertions(+), 74 deletions(-)

diff --git a/libselinux/src/stringrep.c b/libselinux/src/stringrep.c
index a06284b4e18b..a709e267b894 100644
--- a/libselinux/src/stringrep.c
+++ b/libselinux/src/stringrep.c
@@ -7,6 +7,7 @@
 #include <limits.h>
 #include <unistd.h>
 #include <errno.h>
+#include <stdbool.h>
 #include <stddef.h>
 #include <stdio.h>
 #include <stdlib.h>
@@ -52,84 +53,117 @@ get_class_cache_entry_value(security_class_t c)
 	return node;
 }
 
-static struct discover_class_node *discover_class(const char *s)
+/*
+ * A policy load builds the directories of all classes anew aside, exchanges
+ * the new "class" directory with the one in place, and then removes the old
+ * one with all that is below it, name by name. A lookup that goes on below
+ * the old directory finds some names and not others, long before the
+ * directories that it has open are removed themselves: a class or a
+ * permission that the old and the new policy both define can be missing.
+ *
+ * So what is found, and what is not found, below a "class" directory only
+ * counts if that directory was in place all the time. It is, if it is still
+ * in place afterwards: one that has been replaced does not come back. The
+ * new directory has the inode number of the old one, but the old one is no
+ * longer in the root directory of selinuxfs.
+ *
+ * Returns 1 if class_fd is in place, 0 if it has been replaced, and -1 if
+ * that cannot be told.
+ */
+static int class_dir_in_place(int class_fd, const struct stat *root)
 {
-	int fd, ret, saved_errno;
-	const int entry_errno = errno;
+	struct stat parent;
+
+	if (fstatat(class_fd, "..", &parent, 0) < 0) {
+		/* removed, so not in place */
+		return errno == ENOENT ? 0 : -1;
+	}
+
+	return parent.st_dev == root->st_dev && parent.st_ino == root->st_ino;
+}
+
+/*
+ * Read the value and the permissions of the class s into node, all from the
+ * "class" directory that is in place when the lookup starts.
+ *
+ * Returns 0 on success and -1 on failure with errno set: to EINVAL only if
+ * the loaded policy does not define the class, and to ESTALE if a policy
+ * load has replaced the directory meanwhile, in which case nothing that
+ * was read or not found there has a meaning, or has taken away a part of
+ * the class that was there.
+ */
+static int read_class(const char *s, struct discover_class_node *node)
+{
+	int root_fd, class_fd = -1, fd = -1, ret, saved_errno, rc = -1;
 	char path[PATH_MAX];
 	char buf[20];
 	DIR *dir = NULL;
 	struct dirent *dentry;
-	size_t i;
-
-	struct discover_class_node *node;
+	struct stat root;
 
 	/*
-	 * On failure errno is EINVAL only if the loaded policy does not
-	 * define the class. Any other value means that the lookup itself
-	 * failed, and callers must not treat the class as unknown.
+	 * Names are looked up below these two directories, and nothing is
+	 * read from them: that takes search permission, as a lookup by
+	 * pathname does, not read permission. A kernel without O_PATH
+	 * ignores it; one that has it may not have fstat() for it yet.
 	 */
-	if (!selinux_mnt) {
-		errno = EINVAL;
-		return NULL;
-	}
-
-	if (strchr(s, '/') != NULL) {
-		errno = EINVAL;
-		return NULL;
+	root_fd = open(selinux_mnt, O_PATH | O_DIRECTORY | O_CLOEXEC);
+	if (root_fd < 0)
+		goto unknown;
+
+	if (fstatat(root_fd, ".", &root, 0) < 0) {
+		saved_errno = errno;
+		close(root_fd);
+		errno = saved_errno;
+		goto out;
 	}
 
-	/* allocate a node */
-	node = calloc(1, sizeof(struct discover_class_node));
-	if (node == NULL)
-		return NULL;
-
-	/* allocate array for perms */
-	node->perms = calloc(MAXVECTORS, sizeof(char *));
-	if (node->perms == NULL)
-		goto err;
-
-	/* load up the name */
-	node->name = strdup(s);
-	if (node->name == NULL)
-		goto err;
+	class_fd = openat(root_fd, "class", O_PATH | O_DIRECTORY | O_CLOEXEC);
+	saved_errno = errno;
+	close(root_fd);
+	errno = saved_errno;
+	if (class_fd < 0)
+		goto unknown;
 
 	/* load up class index */
-	ret = snprintf(path, sizeof path, "%s/class/%s/index", selinux_mnt, s);
+	ret = snprintf(path, sizeof path, "%s/index", s);
 	if (ret < 0 || (size_t)ret >= sizeof path) {
 		errno = ENAMETOOLONG;
-		goto err;
+		goto out;
 	}
 
-	fd = open(path, O_RDONLY | O_CLOEXEC);
-	if (fd < 0) {
-		/* selinuxfs has no entry: the policy lacks the class */
-		if (errno == ENOENT)
-			errno = EINVAL;
-		goto err;
-	}
+	fd = openat(class_fd, path, O_RDONLY | O_CLOEXEC);
+	if (fd < 0)
+		goto unknown;
 
 	memset(buf, 0, sizeof(buf));
 	ret = read(fd, buf, sizeof(buf) - 1);
 	if (ret < 0)
-		goto err_close;
+		goto out;
 	close(fd);
+	fd = -1;
 
 	if (sscanf(buf, "%hu", &node->value) != 1) {
 		errno = EIO;
-		goto err;
+		goto out;
 	}
 
 	/* load up permission indices */
-	ret = snprintf(path, sizeof path, "%s/class/%s/perms", selinux_mnt, s);
+	ret = snprintf(path, sizeof path, "%s/perms", s);
 	if (ret < 0 || (size_t)ret >= sizeof path) {
 		errno = ENAMETOOLONG;
-		goto err;
+		goto out;
 	}
 
-	dir = opendir(path);
+	fd = openat(class_fd, path, O_RDONLY | O_DIRECTORY | O_CLOEXEC);
+	if (fd < 0)
+		goto vanished;
+
+	dir = fdopendir(fd);
 	if (dir == NULL)
-		goto err;
+		goto out;
+	/* closedir() closes it */
+	fd = -1;
 
 	for (;;) {
 		unsigned int value;
@@ -141,67 +175,153 @@ static struct discover_class_node *discover_class(const char *s)
 		if (dentry == NULL) {
 			/* a short list would make defined permissions unknown */
 			if (errno)
-				goto err;
+				goto out;
 			break;
 		}
 
-		ret = snprintf(path, sizeof path, "%s/class/%s/perms/%s",
-			       selinux_mnt, s, dentry->d_name);
-		if (ret < 0 || (size_t)ret >= sizeof path) {
-			errno = ENAMETOOLONG;
-			goto err;
-		}
-
-		fd = open(path, O_RDONLY | O_CLOEXEC);
+		fd = openat(dirfd(dir), dentry->d_name, O_RDONLY | O_CLOEXEC);
 		if (fd < 0)
-			goto err;
+			goto vanished;
 
 		if (fstat(fd, &m) < 0)
-			goto err_close;
+			goto out;
 
 		if (m.st_mode & S_IFDIR) {
 			close(fd);
+			fd = -1;
 			continue;
 		}
 
 		memset(buf, 0, sizeof(buf));
 		ret = read(fd, buf, sizeof(buf) - 1);
 		if (ret < 0)
-			goto err_close;
+			goto out;
 		close(fd);
+		fd = -1;
 
 		if (sscanf(buf, "%u", &value) != 1) {
 			errno = EIO;
-			goto err;
+			goto out;
 		}
 
 		if (value == 0 || value > MAXVECTORS) {
 			errno = EIO;
-			goto err;
+			goto out;
 		}
 
 		node->perms[value - 1] = strdup(dentry->d_name);
 		if (node->perms[value - 1] == NULL)
+			goto out;
+	}
+
+	rc = 0;
+	goto out;
+
+vanished:
+	/*
+	 * The class has an index, and its permissions, or one that was just
+	 * listed, are not there: only a policy load takes them away, also one
+	 * that leaves the directory in place, as before Linux 5.10.
+	 */
+	if (errno == ENOENT)
+		errno = ESTALE;
+	goto out;
+
+unknown:
+	/* selinuxfs has no entry: the policy lacks the class */
+	if (errno == ENOENT)
+		errno = EINVAL;
+out:
+	saved_errno = errno;
+	if (class_fd >= 0) {
+		/*
+		 * Neither the end of the permissions nor a failure, least of
+		 * all a missing entry, means what it says if a policy load has
+		 * replaced the directory. Nor if that cannot be ruled out.
+		 */
+		ret = class_dir_in_place(class_fd, &root);
+		if (ret < 0) {
+			/* callers take EINVAL for an undefined class */
+			saved_errno = errno == EINVAL ? ESTALE : errno;
+			rc = -1;
+		} else if (ret == 0) {
+			saved_errno = ESTALE;
+			rc = -1;
+		}
+		close(class_fd);
+	}
+	if (dir)
+		closedir(dir);
+	if (fd >= 0)
+		close(fd);
+	errno = saved_errno;
+	return rc;
+}
+
+static struct discover_class_node *discover_class(const char *s)
+{
+	int saved_errno;
+	unsigned int tries = 0;
+	const int entry_errno = errno;
+	size_t i;
+
+	struct discover_class_node *node;
+
+	/*
+	 * On failure errno is EINVAL only if the loaded policy does not
+	 * define the class. Any other value means that the lookup itself
+	 * failed, and callers must not treat the class as unknown.
+	 */
+	if (!selinux_mnt) {
+		errno = EINVAL;
+		return NULL;
+	}
+
+	if (strchr(s, '/') != NULL) {
+		errno = EINVAL;
+		return NULL;
+	}
+
+	/* allocate a node */
+	node = calloc(1, sizeof(struct discover_class_node));
+	if (node == NULL)
+		return NULL;
+
+	/* allocate array for perms */
+	node->perms = calloc(MAXVECTORS, sizeof(char *));
+	if (node->perms == NULL)
+		goto err;
+
+	/* load up the name */
+	node->name = strdup(s);
+	if (node->name == NULL)
+		goto err;
+
+	/*
+	 * Read the class again when a policy load has replaced the classes
+	 * during the read. A lookup that keeps being overtaken fails with
+	 * ESTALE: it has not found out whether the class is defined.
+	 */
+	while (read_class(s, node) < 0) {
+		if (errno != ESTALE || tries++ == 3)
 			goto err;
+
+		for (i = 0; i < MAXVECTORS; i++) {
+			free(node->perms[i]);
+			node->perms[i] = NULL;
+		}
 	}
-	closedir(dir);
 
-	/* the loop above clears errno, which a success must not do */
+	/* reading the directory clears errno, which a success must not do */
 	errno = entry_errno;
 	return node;
 
-err_close:
-	saved_errno = errno;
-	close(fd);
-	errno = saved_errno;
 err:
 	/*
 	 * Callers tell an undefined class (EINVAL) from a failed lookup by
 	 * errno, so keep the cleanup from changing it.
 	 */
 	saved_errno = errno;
-	if (dir)
-		closedir(dir);
 	if (node->perms) {
 		for (i = 0; i < MAXVECTORS; i++)
 			free(node->perms[i]);
diff --git a/libselinux/tests/Makefile b/libselinux/tests/Makefile
index 15bb968f75bb..970ad4ecba84 100644
--- a/libselinux/tests/Makefile
+++ b/libselinux/tests/Makefile
@@ -164,7 +164,7 @@ test-precompiled-regex-anchoring: test_precompiled_regex_anchoring.c ../src/libs
 	$(CC) $(CPPFLAGS) $(CFLAGS) -DUSE_PCRE2 -DPCRE2_CODE_UNIT_WIDTH=8 $(LDFLAGS) -o $@ $^ $(PCRE_LDLIBS) -ldl -pthread
 
 test-class-lookup-failure: test_class_lookup_failure.c ../src/libselinux.a
-	$(CC) $(CPPFLAGS) $(CFLAGS) $(LDFLAGS) -o $@ $^ -Wl,--wrap=is_selinux_enabled,--wrap=security_getenforce,--wrap=selinux_status_open,--wrap=selinux_status_close,--wrap=selinux_status_updated,--wrap=getprevcon_raw,--wrap=security_compute_av_flags_raw $(PCRE_LDLIBS) -ldl -pthread
+	$(CC) $(CPPFLAGS) $(CFLAGS) $(LDFLAGS) -o $@ $^ -Wl,--wrap=is_selinux_enabled,--wrap=security_getenforce,--wrap=selinux_status_open,--wrap=selinux_status_close,--wrap=selinux_status_updated,--wrap=getprevcon_raw,--wrap=security_compute_av_flags_raw,--wrap=readdir,--wrap=readdir64,--wrap=openat,--wrap=openat64 $(PCRE_LDLIBS) -ldl -pthread
 
 test-restorecon-customizable: test_restorecon_customizable.c ../src/libselinux.a
 	$(CC) $(CPPFLAGS) $(CFLAGS) $(LDFLAGS) -o $@ $^ -Wl,--wrap=getfilecon_raw,--wrap=lgetfilecon_raw,--wrap=setfilecon_raw,--wrap=lsetfilecon_raw,--wrap=fopen,--wrap=fopen64 $(PCRE_LDLIBS) -ldl -pthread
diff --git a/libselinux/tests/test_class_lookup_failure.c b/libselinux/tests/test_class_lookup_failure.c
index d89d9b134908..5ee8d2baf9dc 100644
--- a/libselinux/tests/test_class_lookup_failure.c
+++ b/libselinux/tests/test_class_lookup_failure.c
@@ -1,6 +1,7 @@
 #define _GNU_SOURCE
 #undef NDEBUG
 #include <assert.h>
+#include <dirent.h>
 #include <errno.h>
 #include <fcntl.h>
 #include <ftw.h>
@@ -27,10 +28,36 @@ int __wrap_security_compute_av_flags_raw(const char *scon, const char *tcon,
 					 security_class_t tclass,
 					 access_vector_t requested,
 					 struct av_decision *avd);
+struct dirent *__wrap_readdir(DIR *dir);
+struct dirent *__real_readdir(DIR *dir);
+struct dirent64 *__wrap_readdir64(DIR *dir);
+struct dirent64 *__real_readdir64(DIR *dir);
+int __wrap_openat(int dirfd, const char *path, int flags, ...);
+int __real_openat(int dirfd, const char *path, int flags, ...);
+int __wrap_openat64(int dirfd, const char *path, int flags, ...);
+int __real_openat64(int dirfd, const char *path, int flags, ...);
+
+/* How far a policy load has got when the lookup goes on. */
+enum progress {
+	EXCHANGED, /* the new classes are in place, the old ones complete */
+	START_REMOVED, /* the first name of the old ones is removed */
+	CLASS_UNREADABLE, /* not a load: the "class" directory is closed off */
+	REMOVED, /* the old ones are removed */
+};
 
 static char root[] = "/tmp/class-lookup-failure-XXXXXX";
 static int held[MAX_FDS];
-static unsigned nheld, decisions;
+static unsigned nheld, decisions, cases;
+/* The readdir() call of the library during which a policy is loaded. */
+static int load_at = -1;
+static int load_again;
+static enum progress load_progress = REMOVED;
+/* The number of lookups of a class index during which a policy is loaded. */
+static int load_at_index;
+/* The same for the permissions of a class, after its index was read. */
+static int load_at_perms;
+/* The number of such lookups for which the permissions are away, in place. */
+static int perms_away;
 
 int __wrap_is_selinux_enabled(void)
 {
@@ -121,6 +148,133 @@ static int rm(const char *path, const struct stat *sb, int flag,
 	return remove(path);
 }
 
+/*
+ * Load the same policy again the way the kernel does: build the new
+ * classes aside, exchange the new "class" directory with the one in place
+ * and remove the old one, the names in it first. The lookup can go on at
+ * any point of that.
+ */
+static void load_policy(enum progress progress)
+{
+	char old[64], new[64], tmp[128];
+
+	snprintf(old, sizeof(old), "%s/class", root);
+	if (progress == CLASS_UNREADABLE) {
+		assert(chmod(old, 0) == 0);
+		return;
+	}
+
+	/* Finish a load that was left at an earlier point. */
+	snprintf(tmp, sizeof(tmp), "%s/.swapover", root);
+	assert(nftw(tmp, rm, 8, FTW_DEPTH | FTW_PHYS) == 0 || errno == ENOENT);
+
+	put(".swapover/class/service/index", "2");
+	put(".swapover/class/service/perms/start", "1");
+	put(".swapover/class/service/perms/stop", "2");
+	put(".swapover/class/service/perms/status", "3");
+	put(".swapover/class/service/perms/reload", "4");
+	put(".swapover/class/service/perms/enable", "5");
+	put(".swapover/class/passwd/index", "3");
+	put(".swapover/class/passwd/perms/passwd", "1");
+	snprintf(new, sizeof(new), "%s/.swapover/class", root);
+	snprintf(tmp, sizeof(tmp), "%s/.swapover/old", root);
+	assert(rename(old, tmp) == 0 && rename(new, old) == 0);
+	if (progress == EXCHANGED)
+		return;
+
+	if (progress == START_REMOVED) {
+		snprintf(tmp, sizeof(tmp),
+			 "%s/.swapover/old/service/perms/start", root);
+		assert(unlink(tmp) == 0);
+		return;
+	}
+
+	snprintf(tmp, sizeof(tmp), "%s/.swapover", root);
+	assert(nftw(tmp, rm, 8, FTW_DEPTH | FTW_PHYS) == 0);
+}
+
+static void load_during_readdir(void)
+{
+	const int saved_errno = errno;
+
+	if (load_at >= 0 && load_at-- == 0) {
+		load_policy(load_progress);
+		if (load_again)
+			load_at = 0;
+	}
+	/* readdir() only sets errno when it fails */
+	errno = saved_errno;
+}
+
+struct dirent *__wrap_readdir(DIR *dir)
+{
+	load_during_readdir();
+	return __real_readdir(dir);
+}
+
+struct dirent64 *__wrap_readdir64(DIR *dir)
+{
+	load_during_readdir();
+	return __real_readdir64(dir);
+}
+
+/*
+ * A load when the lookup has reached the "class" directory and is on its
+ * way to the index. The library opens nothing with O_CREAT here: there is
+ * no mode.
+ */
+static void load_before_index(const char *path)
+{
+	size_t len = strlen(path);
+
+	if (load_at_index && len > 6 && !strcmp(path + len - 6, "/index")) {
+		load_at_index--;
+		load_policy(load_progress);
+	}
+	if (load_at_perms && len > 6 && !strcmp(path + len - 6, "/perms")) {
+		load_at_perms--;
+		load_policy(load_progress);
+	}
+}
+
+/*
+ * Kernels before Linux 5.10 empty the "class" directory and fill it again
+ * where it is. Have a lookup that has read the index of a class find the
+ * permissions gone, and put them back for the next one.
+ */
+static int open_perms_away(int dirfd, const char *path, int flags)
+{
+	char perms[128], away[128];
+	int fd, saved_errno;
+
+	snprintf(perms, sizeof(perms), "%s/class/%s", root, path);
+	snprintf(away, sizeof(away), "%s/away", root);
+	assert(rename(perms, away) == 0);
+	fd = __real_openat(dirfd, path, flags);
+	saved_errno = errno;
+	assert(rename(away, perms) == 0);
+	errno = saved_errno;
+	return fd;
+}
+
+int __wrap_openat(int dirfd, const char *path, int flags, ...)
+{
+	size_t len = strlen(path);
+
+	load_before_index(path);
+	if (perms_away && len > 6 && !strcmp(path + len - 6, "/perms")) {
+		perms_away--;
+		return open_perms_away(dirfd, path, flags);
+	}
+	return __real_openat(dirfd, path, flags);
+}
+
+int __wrap_openat64(int dirfd, const char *path, int flags, ...)
+{
+	/* the same without a mode */
+	return __wrap_openat(dirfd, path, flags);
+}
+
 /* Use up the descriptors of the process, except for "spare" of them. */
 static void exhaust_descriptors(unsigned spare)
 {
@@ -179,12 +333,21 @@ int main(void)
 	put_class("passwd", "3");
 
 	/*
-	 * A policy load empties the class cache. With one descriptor left
-	 * the next lookup reads the class index but not its permissions.
+	 * A policy load empties the class cache. With few descriptors left
+	 * the next lookup does not get to the class, or to its permissions.
 	 * That is a failure, not a class that the policy does not define.
 	 */
+	for (unsigned spare = 1; spare <= 2; spare++) {
+		selinux_flush_class_cache();
+		exhaust_descriptors(spare);
+		errno = 0;
+		assert(string_to_security_class("service") == 0);
+		assert(errno == EMFILE);
+		release_descriptors();
+	}
+	/* With two it reads the class index but none of its permissions. */
 	selinux_flush_class_cache();
-	exhaust_descriptors(1);
+	exhaust_descriptors(2);
 	errno = 0;
 	assert(selinux_check_access(SCON, TCON, "service", "start", NULL) ==
 	       -1);
@@ -209,7 +372,151 @@ int main(void)
 	assert(errno == ERANGE);
 	assert(string_to_security_class("nosuchclass") == 0);
 
+	/*
+	 * A policy load replaces the classes and removes the old ones, name
+	 * by name. A lookup that has the permissions of a class open then
+	 * misses some: at once, with the directory still there, or when the
+	 * removed directory reports its end. They are not unknown: the class
+	 * is read again, at whatever point of the lookup and of the load the
+	 * two meet, and the access is denied as the policy says.
+	 */
+	load_policy(REMOVED);
+	for (enum progress progress = EXCHANGED; progress <= REMOVED;
+	     progress++) {
+		if (progress == CLASS_UNREADABLE)
+			continue;
+		/* ".", "..", five permissions and the end */
+		for (int at = 0; at < 8; at++) {
+			selinux_flush_class_cache();
+			load_progress = progress;
+			load_at = at;
+			errno = 0;
+			assert(selinux_check_access(SCON, TCON, "service",
+						    "start", NULL) == -1);
+			assert(errno == EACCES && load_at == -1);
+			assert(string_to_av_perm(
+				       string_to_security_class("service"),
+				       "start") != 0);
+			cases++;
+		}
+
+		/*
+		 * Nor is the class unknown when the load came while the
+		 * lookup was on its way to the index, once or twice in a row.
+		 */
+		for (int loads = 1; loads <= 2; loads++) {
+			selinux_flush_class_cache();
+			load_at_index = loads;
+			errno = 0;
+			assert(selinux_check_access(SCON, TCON, "service",
+						    "start", NULL) == -1);
+			assert(errno == EACCES && load_at_index == 0);
+			cases++;
+		}
+
+		/* Nor when it came between the index and the permissions. */
+		for (int loads = 1; loads <= 2; loads++) {
+			selinux_flush_class_cache();
+			load_at_perms = loads;
+			errno = 0;
+			assert(selinux_check_access(SCON, TCON, "service",
+						    "start", NULL) == -1);
+			assert(errno == EACCES && load_at_perms == 0);
+			cases++;
+		}
+
+		/* A class that no policy defines stays unknown. */
+		selinux_flush_class_cache();
+		load_at_index = 1;
+		errno = 0;
+		assert(string_to_security_class("nosuchclass") == 0);
+		assert(errno == EINVAL && load_at_index == 0);
+		cases++;
+
+		/* A lookup that keeps being overtaken by a load fails. */
+		selinux_flush_class_cache();
+		load_at = 0;
+		load_again = 1;
+		decisions = 0;
+		errno = 0;
+		assert(selinux_check_access(SCON, TCON, "service", "start",
+					    NULL) == -1);
+		assert(errno == ESTALE && decisions == 0);
+		load_at = -1;
+		load_again = 0;
+		load_at_index = 100;
+		errno = 0;
+		assert(string_to_security_class("service") == 0);
+		assert(errno == ESTALE && load_at_index == 96);
+		errno = 0;
+		assert(string_to_security_class("nosuchclass") == 0);
+		assert(errno == ESTALE && load_at_index == 92);
+		load_at_index = 0;
+		assert(string_to_security_class("service") != 0);
+		cases += 3;
+	}
+	load_policy(REMOVED);
+
+	/*
+	 * A load that leaves the "class" directory in place and takes the
+	 * permissions of a class away after its index was read: the class is
+	 * read again as well, and the lookup fails if that keeps happening.
+	 */
+	selinux_flush_class_cache();
+	perms_away = 1;
+	errno = 0;
+	assert(selinux_check_access(SCON, TCON, "service", "start", NULL) ==
+	       -1);
+	assert(errno == EACCES && perms_away == 0);
+	selinux_flush_class_cache();
+	perms_away = 100;
+	errno = 0;
+	assert(string_to_security_class("service") == 0);
+	assert(errno == ESTALE && perms_away == 96);
+	perms_away = 0;
+	assert(string_to_security_class("service") != 0);
+	cases += 2;
+
+	/*
+	 * A lookup that cannot tell whether the classes were replaced fails,
+	 * here at the end of the permissions. Root can always tell.
+	 */
+	if (geteuid() != 0) {
+		char class_dir[64];
+
+		selinux_flush_class_cache();
+		load_progress = CLASS_UNREADABLE;
+		load_at = 7;
+		errno = 0;
+		assert(string_to_security_class("service") == 0);
+		assert(errno == EACCES && load_at == -1);
+		snprintf(class_dir, sizeof(class_dir), "%s/class", root);
+		assert(chmod(class_dir, 0700) == 0);
+		assert(string_to_security_class("service") != 0);
+		cases++;
+
+		/*
+		 * The directories above a class only need to be searched,
+		 * as for a lookup by pathname.
+		 */
+		for (int i = 0; i < 3; i++) {
+			selinux_flush_class_cache();
+			assert(chmod(root, i == 1 ? 0700 : 0111) == 0);
+			assert(chmod(class_dir, i == 0 ? 0700 : 0111) == 0);
+			errno = 0;
+			/* 1 and 1 with the mapping that is set above */
+			assert(string_to_security_class("service") == 1);
+			assert(string_to_av_perm(1, "start") == 1);
+			assert(string_to_security_class("nosuchclass") == 0);
+			assert(errno == EINVAL);
+			cases++;
+		}
+		assert(chmod(root, 0700) == 0);
+		assert(chmod(class_dir, 0700) == 0);
+	}
+
 	assert(nftw(root, rm, 8, FTW_DEPTH | FTW_PHYS) == 0);
-	puts("class lookup failure: 4 descriptor-exhaustion cases and unknown-class controls passed");
+	printf("class lookup failure: 6 descriptor-exhaustion cases, %u policy-load cases and unknown-class controls passed\n",
+	       cases);
 	return 0;
 }
-- 
2.56.1

