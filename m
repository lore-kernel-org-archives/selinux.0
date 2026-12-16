Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.219.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797437741;
	b=B99YUIR3FjYdxYXR8efHQddaeQ7Ff9cXLsCI5k7rlElF8OCX4saUlJsamGDSZjcyR74u
	 1JV1daPJ0BffY88qJXarhSqpo/RT1JM90wWept+FgJdfPzETzSDIhTB96KJyIuQAp4y3i
	 RPEHrKlw+6PVxY3ZUfqii6Y9H6hF+4l1DzszIMNr+vl3CfqK7NwRBPFP/nHLz+4V9jian
	 cmzPrw+hznrUb6AEMi9pKNvthk846YyxxH9+nvQxcsbCVQgpY/8vuw+zlxNzBcGCGJ7Zy
	 2AjqOX95rD9s8x3XKMTg/Nkm7iaO+mYsTtP63n8DDW832yzTMCCKSUC6NPGkOb0A42g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797437741;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=Yo1ssjTp6fcVvdaqP+KgervwWxc/RsSaO8NTxp4Nip0=;
	b=oD1+of31I9+wsf2c4bgpj2HUo2tXmWp8BcsqNUTw2tcI0vN05usWAvUoABCMtr8WPesM
	 Vb5phaKpyFYATTJ9DO+O0GDZmwJHAf+RZA5CuhSyoq9vh/hdrUrF7Buc7ncVBVyFBON9h
	 n3e6YkOfu8ofJS5xFhQ3EvBP5uC+/OgMS6R3IDmCkx+JiPaevuAzUmDuOseVeNTrQe5AE
	 jJIG/N3KVYyzEYbb8H286Q0xKoBN+twWDq54p/hAWqdYTS4b4ImkuHT5Xx2oUDmmSON+t
	 CkHk2dG/mgwzUWFTYLCDp9hSCb02d35t8/dGCgIQKGKfDxfpaHqkr0OSaQXmm73outA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=B22SFla2;
	arc=none smtp.remote-ip=209.85.219.44
Received: from mail-qv1-f44.google.com (mail-qv1-f44.google.com [209.85.219.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7F62D606A327
	for <selinux@vger.kernel.org>; Wed, 16 Dec 2026 16:15:40 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7F62D606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=B22SFla2
Received: by mail-qv1-f44.google.com with SMTP id 6a1803df08f44-9243be03094so5336556d6.1
        for <selinux@vger.kernel.org>; Wed, 16 Dec 2026 08:15:40 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797437739; x=1798042539; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Yo1ssjTp6fcVvdaqP+KgervwWxc/RsSaO8NTxp4Nip0=;
        b=B22SFla2oM6X4bm3A3rRVJdMoaZ9Gz61zif9rkkADnne/C/lpW0A3Tn4gCKS7R4Bnz
         FeBe2+nAq/LuQs5+nJ2d63oFFNyeId0xA9d+ZIPGswvvt+PB4C0EeLLNnd1m4xIQr/PD
         qlcKvVr64EFYA8FT9K11wQV3z8yUuvNXmaP0/ZP7muTjvHWBi8yNmMWUT3YgOc+0DyX9
         elx7gcj9Hav+v6LjX+TZ3fGzrI+FOKQEVVkHF1Ntac3izDaCQEm/pLLBc5la2zLM7FHV
         h7RuWblwtVTmTHts1PKu+IPoNElKxIXg+7ZOC94gkSRZygoxv+fDYi0kDGLAHg1zBgv3
         Odog==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797437739; x=1798042539;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=Yo1ssjTp6fcVvdaqP+KgervwWxc/RsSaO8NTxp4Nip0=;
        b=nbMVNy+PhQc4i3mInTTgMzV/8HRcKruc895yPgbNaFuNCftal9OgrduujGQ0P+pzsU
         mXV/DUNaIaH4vCfNIPQBouT4CXT1xQKJykYUKZsQ/j4nYduvewiah+K5sXjAYr7HsL82
         bcSs1cQVp3EQ9qU1EcblJ5SIWrm9CkknAEK7Bq1dBomdRsVS9BZKCYFJXqPQMHUl7O3x
         0wQoy/M4+UhzNmkBAP08ziVEJ8kNoYK7IWfS/dMtAY26FK8ETB5ntbheDPv8AEvSKJDv
         9HiGwN8Rio5YmfFfXp/2pTjXPBCJYEuCHk+RwhWr+UOH9ps9l+3/guL27UvQrQIW+imf
         i9MA==
X-Gm-Message-State: AB4q+uGnPKBAzHVCFkTuQ/OcoCGPM/zeGJx3XfrW51hHJaPzLvt9e86u
	+qRcQjZtyTyGt1gr/1tASotryW3yexqErG0hBoWExgpLxAB6QaCu/5obgzQ629Ol
X-Gm-Gg: AZFdTZcToZuw4EQ94vH1wZeta+bnDZsNuVMMJIlBe0CBtM8bjHcA3r/HscUJ/jAsBFp
	Vuf10qriWvCm4c4urfA35UaQbsFyjHC9hKXXEjwvstzGnrwNU0l/L3kEOXDuY6Q4YLzcSBKt0bk
	XLGX26mXmhMu2jyjuAQkOWGeLPxFX55r4lBo9s3TQoO+vpy5Or0ttLuPQyw0xfOZgntnFkBlg5F
	Jd+SbW8WE9APTsCYvlFDNcd2HJZlXBqNsI7k15g2BAqmiwLykNTtGoC3G9GZtdmJv/JG0k3m6oL
	rTCvbcvqhIhQRAQj4ASOSH82IPZm4AVExs8F32c11YiqiEFH8K4MqmTfEe3qzygIlHF09x35uOd
	kMSaPIt78Tsg9csseLeNP/h3o/2r7dwPC2ygwuSEv/U2/y25h+qgI0fHDi1xS1seOutziMYfMW3
	NKdw2GryVZAJccPSI4vWjWAtjPqnQbHiAHKmGIcsBSvuEC3LURTlAUJqadVMTgY9lXt+jrnUkbg
	vm/1aERixpZ6LRPnRw0jqOmJ2eRiIySTpw0RaMwGEIQdnhp32DfhEwDukGuNvK5b/q+iuvjbrNr
	/aFm/earrv6ff0CegTlvojcCIIGbpreVcBTQrGHHF5OqVH/KUTKX8sewlR4cy+Sir2tPS6KY8CR
	nC8VxahqC4WerTdS1xDjtzEdSco44JPpnjJx/GVEdnvP0ESGlAmA5Uvv1fu7O/wOuwQKAe+2u8T
	CyKwIP37/YUmWhGM+/vpBsFT0E/OTiYciSQ980+2SjH6VNudeBtKRakdtd/v4RRPuOL4fa
X-Received: by 2002:a05:6214:3292:b0:921:dff9:a102 with SMTP id 6a1803df08f44-924358f5f61mr57854096d6.57.1797437738922;
        Wed, 16 Dec 2026 08:15:38 -0800 (PST)
Received: from fedora (ec2-52-70-167-183.compute-1.amazonaws.com. [52.70.167.183])
        by smtp.gmail.com with ESMTPSA id 6a1803df08f44-924358474acsm21417566d6.35.2026.12.16.08.15.38
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 08:15:38 -0800 (PST)
From: Stephen Smalley <stephen.smalley.work@gmail.com>
To: selinux@vger.kernel.org
Cc: plautrba@redhat.com,
	omosnacek@gmail.com,
	jason@perfinion.com,
	jwcart2@gmail.com,
	cathy.hu@suse.com,
	Stephen Smalley <stephen.smalley.work@gmail.com>
Subject: [PATCH v4 18/34] libselinux: preload customizable_types for restorecon, retry failed loads
Date: Wed, 16 Dec 2026 11:14:53 -0500
Message-ID: <20261216161510.920406-18-stephen.smalley.work@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261216161510.920406-1-stephen.smalley.work@gmail.com>
References: <20261216161510.920406-1-stephen.smalley.work@gmail.com>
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

selinux_restorecon(3) leaves a file with a customizable type alone only
if is_context_customizable() returns 1. That function reads
customizable_types once per process, under pthread_once, when it is
first called, which is at the first label mismatch of the walk, and
keeps a failed read for the rest of the process. Since commit
67bc978bfaf9 ("libselinux: restorecon: revisit pinning files to avoid
TOCTOU issues"), the walk holds a descriptor per directory level, so
the owner of a directory in the tree can nest it deep enough for that
read to fail with EMFILE. The rest of the run, which may continue into
other users' trees, then resets customizable types such as
container_file_t to their file_contexts type, silently and with exit
status 0.

Read the list before the walk starts, while few descriptors are open,
and stop latching failures: only ENOENT, for a missing or empty file,
means that no type is customizable and is kept; after any other error
the next call reads the file again. is_context_customizable() now sets
errno on failure, as is_context_customizable(3) now documents.

A read error is not the end of the file: do not take a directory for an
empty file, nor use the types read before the error as the list. Read the
file in a single pass, so that there is no second one that can come out
shorter than the first.

pthread_once() let the next caller start over if a thread was canceled
while it read the file. Keep that: read the file without holding the
mutex that replaces it, which also means that nobody has to wait for a
read that blocks, and release the file and the memory if the thread is
canceled.

Unlike commit d7165a88cc81, reverted in commit 857c3e114990, a list
that cannot be read does not stop restorecon. If the read before the
walk fails with an error other than ENOENT, log a warning and go on: a
file with a customizable type is then relabeled as before, unless a
later check succeeds in reading the list.

Note for maintainers: a list that keeps failing for a reason other than
ENOENT, e.g. EACCES for a caller whose domain may not read it, is read
again by every is_context_customizable() call, that is, for every file
whose label differs, at the cost of one failed open each. This was
preferred to remembering such a failure, which a transient error (the
EMFILE above) cannot be told apart from.

Add test-restorecon-customizable, which runs the walk with the read
failing never, during the walk, only before the walk, and always, and
checks which reads are retried, and test-customizable-load, which covers
cancellation, a directory in place of the file, a read error in the
middle of it, and several threads that load the list at once.

Reference: ANT-2026-NYZBT40P
Fixes: 67bc978bfaf9 ("libselinux: restorecon: revisit pinning files to avoid TOCTOU issues")
Signed-off-by: Stephen Smalley <stephen.smalley.work@gmail.com>
---
 libselinux/man/man3/is_context_customizable.3 |  10 +-
 libselinux/src/is_customizable_type.c         | 186 ++++++++---
 libselinux/src/selinux_internal.h             |   1 +
 libselinux/src/selinux_restorecon.c           |  14 +
 libselinux/tests/.gitignore                   |   2 +
 libselinux/tests/Makefile                     |  13 +-
 libselinux/tests/test_customizable_load.c     | 242 ++++++++++++++
 .../tests/test_restorecon_customizable.c      | 306 ++++++++++++++++++
 8 files changed, 728 insertions(+), 46 deletions(-)
 create mode 100644 libselinux/tests/test_customizable_load.c
 create mode 100644 libselinux/tests/test_restorecon_customizable.c

diff --git a/libselinux/man/man3/is_context_customizable.3 b/libselinux/man/man3/is_context_customizable.3
index 3c04f377ca2c..dff6c339d6d5 100644
--- a/libselinux/man/man3/is_context_customizable.3
+++ b/libselinux/man/man3/is_context_customizable.3
@@ -15,7 +15,15 @@ administrators set on files, usually to allow certain domains to share the file
 .
 .SH "RETURN VALUE"
 Returns 1 if security context is customizable or 0 if it is not.
-Returns \-1 on error.
+Returns \-1 on error and sets
+.I errno
+appropriately;
+.B ENOENT
+means that the file is missing or empty, so that no type is customizable.
+The file is read once per process.
+If reading it fails for another reason, such as
+.BR EMFILE ,
+it is read again on the next call.
 .
 .SH "FILE"
 .TP
diff --git a/libselinux/src/is_customizable_type.c b/libselinux/src/is_customizable_type.c
index b39539bdee85..150c627c9dc5 100644
--- a/libselinux/src/is_customizable_type.c
+++ b/libselinux/src/is_customizable_type.c
@@ -6,64 +6,162 @@
 #include <ctype.h>
 #include <pwd.h>
 #include <limits.h>
+#include <stdbool.h>
 #include "selinux_internal.h"
 #include "context_internal.h"
 
 static char **customizable_list = NULL;
-static pthread_once_t customizable_once = PTHREAD_ONCE_INIT;
+/* Whether no types are defined: there is no file, or an empty one */
+static bool customizable_none;
+static pthread_mutex_t customizable_lock = PTHREAD_MUTEX_INITIALIZER;
 
-static void customizable_init(void)
-{
+struct customizable_read {
 	FILE *fp;
 	char *buf;
-	unsigned int ctr = 0, i;
-	char **list = NULL;
+	/* NULL-terminated unless it is NULL */
+	char **list;
+	size_t num, alloc;
+};
 
-	fp = selinux_policy_fopen(selinux_customizable_types_path(), "re");
-	if (!fp)
+static void free_list(char **list)
+{
+	if (!list)
 		return;
+	for (size_t i = 0; list[i]; i++)
+		free(list[i]);
+	free(list);
+}
 
-	buf = malloc(selinux_page_size);
-	if (!buf) {
-		fclose(fp);
-		return;
+/* Also runs if the thread is canceled during the read. */
+static void customizable_read_cleanup(void *arg)
+{
+	struct customizable_read *rd = arg;
+
+	free(rd->buf);
+	free_list(rd->list);
+	if (rd->fp)
+		fclose_errno_safe(rd->fp);
+}
+
+/*
+ * Not inlined: clang takes it for granted that stdio functions do not unwind
+ * the stack, and leaves out the cleanup for a thread that is canceled in one
+ * if it sees the call next to pthread_cleanup_push().
+ */
+static int __attribute__((noinline))
+customizable_read_lines(struct customizable_read *rd)
+{
+	rd->fp = selinux_policy_fopen(selinux_customizable_types_path(), "re");
+	if (!rd->fp)
+		return -1;
+
+	rd->buf = malloc(selinux_page_size);
+	if (!rd->buf)
+		return -1;
+
+	for (;;) {
+		errno = 0;
+		if (!fgets_unlocked(rd->buf, selinux_page_size, rd->fp))
+			break;
+
+		/* Keep room for the terminating NULL. */
+		if (rd->alloc - rd->num < 2) {
+			size_t alloc = rd->alloc ? 2 * rd->alloc : 16;
+			char **tmp = reallocarray(rd->list, alloc,
+						  sizeof(*rd->list));
+
+			if (!tmp)
+				return -1;
+			rd->list = tmp;
+			rd->list[rd->num] = NULL;
+			rd->alloc = alloc;
+		}
+
+		if (rd->buf[0] && rd->buf[strlen(rd->buf) - 1] == '\n')
+			rd->buf[strlen(rd->buf) - 1] = '\0';
+		rd->list[rd->num] = strdup(rd->buf);
+		if (!rd->list[rd->num])
+			return -1;
+		rd->list[++rd->num] = NULL;
 	}
-	while (fgets_unlocked(buf, selinux_page_size, fp) && ctr < UINT_MAX) {
-		ctr++;
+
+	/* A list cut short by an error is not the list. */
+	if (ferror(rd->fp) || !feof(rd->fp)) {
+		if (!errno)
+			errno = EIO;
+		return -1;
 	}
 
-	if (fseek(fp, 0L, SEEK_SET) == -1) {
-		free(buf);
-		fclose(fp);
-		return;
+	if (!rd->num) {
+		errno = ENOENT;
+		return -1;
 	}
+	return 0;
+}
 
-	if (ctr) {
-		list = calloc(ctr + 1, sizeof(char *));
-		if (list) {
-			i = 0;
-			while (fgets_unlocked(buf, selinux_page_size, fp) &&
-			       i < ctr) {
-				if (buf[0] && buf[strlen(buf) - 1] == '\n')
-					buf[strlen(buf) - 1] = '\0';
-				list[i] = strdup(buf);
-				if (!list[i]) {
-					unsigned int j;
-					for (j = 0; j < i; j++)
-						free(list[j]);
-					free(list);
-					list = NULL;
-					break;
-				}
-				i++;
-			}
-		}
+/* Read the list of customizable types.  Returns 0 or -1 with errno set,
+ * to ENOENT if no types are defined (no file, or an empty one). */
+static int customizable_read(char ***list)
+{
+	struct customizable_read rd = {};
+	int rc, saved;
+
+	pthread_cleanup_push(customizable_read_cleanup, &rd);
+	rc = customizable_read_lines(&rd);
+	saved = errno;
+	if (!rc) {
+		*list = rd.list;
+		rd.list = NULL;
 	}
-	fclose(fp);
-	free(buf);
-	if (!list)
-		return;
-	customizable_list = list;
+	pthread_cleanup_pop(1);
+
+	errno = saved;
+	return rc;
+}
+
+/* Load the list of customizable types unless it is loaded or known not
+ * to exist.  A load that fails for another reason, such as EMFILE or
+ * ENOMEM, is retried on the next call.  Returns 0 or -1 with errno set,
+ * to ENOENT if no types are defined.
+ *
+ * The file is read without holding the lock: the read can block, and the
+ * thread can be canceled in it. */
+int selinux_customizable_types_load(void)
+{
+	char **list = NULL;
+	bool loaded, none;
+	int rc, saved;
+
+	__pthread_mutex_lock(&customizable_lock);
+	loaded = customizable_list != NULL;
+	none = customizable_none;
+	__pthread_mutex_unlock(&customizable_lock);
+
+	if (loaded)
+		return 0;
+	if (none) {
+		errno = ENOENT;
+		return -1;
+	}
+
+	rc = customizable_read(&list);
+	saved = errno;
+
+	__pthread_mutex_lock(&customizable_lock);
+	if (customizable_list) {
+		/* Another thread was faster. */
+		rc = 0;
+	} else if (!rc) {
+		customizable_list = list;
+		list = NULL;
+	} else if (saved == ENOENT) {
+		customizable_none = true;
+	}
+	__pthread_mutex_unlock(&customizable_lock);
+
+	free_list(list);
+	errno = saved;
+	return rc;
 }
 
 int is_context_customizable(const char *scontext)
@@ -72,8 +170,7 @@ int is_context_customizable(const char *scontext)
 	const char *type;
 	context_t c;
 
-	__selinux_once(customizable_once, customizable_init);
-	if (!customizable_list)
+	if (selinux_customizable_types_load() < 0)
 		return -1;
 
 	c = context_new(scontext);
@@ -83,6 +180,7 @@ int is_context_customizable(const char *scontext)
 	type = context_type_get(c);
 	if (!type) {
 		context_free(c);
+		errno = EINVAL;
 		return -1;
 	}
 
diff --git a/libselinux/src/selinux_internal.h b/libselinux/src/selinux_internal.h
index 717a578dd0a7..da7c801385b0 100644
--- a/libselinux/src/selinux_internal.h
+++ b/libselinux/src/selinux_internal.h
@@ -7,6 +7,7 @@
 #include <stdio.h>
 
 extern int require_seusers;
+extern int selinux_customizable_types_load(void);
 extern size_t selinux_page_size;
 
 /* Look up a class and one of its permissions in a single class cache entry. */
diff --git a/libselinux/src/selinux_restorecon.c b/libselinux/src/selinux_restorecon.c
index b0745e3772f5..4afcbe3bd02b 100644
--- a/libselinux/src/selinux_restorecon.c
+++ b/libselinux/src/selinux_restorecon.c
@@ -1646,6 +1646,20 @@ static int selinux_restorecon_common(const char *pathname_orig,
 	if (!fc_sehandle)
 		return -1;
 
+	/*
+	 * Load the customizable types before the tree walk: the walk keeps
+	 * a descriptor open per directory level, so the owner of a deep
+	 * tree could otherwise make the load fail.  If the list cannot be
+	 * read now, warn and go on: a file with a customizable type is then
+	 * relabeled unless a later check, which retries the load, succeeds.
+	 */
+	if (!state.flags.set_specctx && selinux_customizable_types_load() < 0 &&
+	    errno != ENOENT)
+		selinux_log(
+			SELINUX_WARNING,
+			"Could not read %s: %m; customizable types may be reset\n",
+			selinux_customizable_types_path());
+
 	/*
 	 * If selabel_no_digest = true then no digest has been requested by
 	 * an external selabel_open(3) call.
diff --git a/libselinux/tests/.gitignore b/libselinux/tests/.gitignore
index b083a5b25dd9..d50e9b444646 100644
--- a/libselinux/tests/.gitignore
+++ b/libselinux/tests/.gitignore
@@ -26,3 +26,5 @@ test-restorecon-digest
 /test-avc-stale-locks
 /test-check-access-unknown
 /test-class-lookup-failure
+/test-restorecon-customizable
+/test-customizable-load
diff --git a/libselinux/tests/Makefile b/libselinux/tests/Makefile
index 1b83cc012c3d..28c011429fb8 100644
--- a/libselinux/tests/Makefile
+++ b/libselinux/tests/Makefile
@@ -26,7 +26,7 @@ test: test-context-level
 test-context-level: test_context_level.c ../src/libselinux.a
 	$(CC) $(CPPFLAGS) $(CFLAGS) $(LDFLAGS) -o $@ $^ -Wl,--wrap=getcon,--wrap=security_check_context,--wrap=context_new,--wrap=context_range_set,--wrap=context_to_str $(PCRE_LDLIBS) -ldl -pthread
 
-test: test-restorecon-digest test-restorecon-errors test-restorecon-errno test-restorecon-exclude test-restorecon-xdev test-label-init-oom test-label-merge test-substitution-hash test-substitution-restorecon test-readable-fallback test-digest-inputs test-load-policy-version test-auxiliary-duplicates test-android-specfiles test-regex-tls test-policy-root-boundary test-match-limit test-avc-lock-failure test-descendant-oom test-regex-context-lifetime test-avc-stale-locks test-check-access-unknown test-regex-context-exit test-precompiled-regex-anchoring test-class-lookup-failure
+test: test-restorecon-digest test-restorecon-errors test-restorecon-errno test-restorecon-exclude test-restorecon-xdev test-label-init-oom test-label-merge test-substitution-hash test-substitution-restorecon test-readable-fallback test-digest-inputs test-load-policy-version test-auxiliary-duplicates test-android-specfiles test-regex-tls test-policy-root-boundary test-match-limit test-avc-lock-failure test-descendant-oom test-regex-context-lifetime test-avc-stale-locks test-check-access-unknown test-regex-context-exit test-precompiled-regex-anchoring test-class-lookup-failure test-restorecon-customizable
 	./test-restorecon-digest
 	./test-restorecon-errors
 	./test-restorecon-errno
@@ -55,6 +55,8 @@ test: test-restorecon-digest test-restorecon-errors test-restorecon-errno test-r
 	./test-avc-stale-locks
 	./test-check-access-unknown
 	./test-class-lookup-failure
+	./test-restorecon-customizable
+	./test-customizable-load
 
 clean:
 	rm -f test-context-level
@@ -74,6 +76,8 @@ clean:
 	rm -f test-regex-context-exit
 	rm -f test-precompiled-regex-anchoring
 	rm -f test-class-lookup-failure
+	rm -f test-restorecon-customizable
+	rm -f test-customizable-load
 
 test-restorecon-exclude: test_restorecon_exclude.c ../src/libselinux.a
 	$(CC) $(CPPFLAGS) $(CFLAGS) $(LDFLAGS) -o $@ $^ $(addprefix -Wl$(COMMA)--wrap=,$(EXCLUDE_WRAPS)) $(PCRE_LDLIBS) -ldl -pthread
@@ -146,3 +150,10 @@ test-precompiled-regex-anchoring: test_precompiled_regex_anchoring.c ../src/libs
 
 test-class-lookup-failure: test_class_lookup_failure.c ../src/libselinux.a
 	$(CC) $(CPPFLAGS) $(CFLAGS) $(LDFLAGS) -o $@ $^ -Wl,--wrap=is_selinux_enabled,--wrap=security_getenforce,--wrap=selinux_status_open,--wrap=selinux_status_close,--wrap=selinux_status_updated,--wrap=getprevcon_raw,--wrap=security_compute_av_flags_raw $(PCRE_LDLIBS) -ldl -pthread
+
+test-restorecon-customizable: test_restorecon_customizable.c ../src/libselinux.a
+	$(CC) $(CPPFLAGS) $(CFLAGS) $(LDFLAGS) -o $@ $^ -Wl,--wrap=getfilecon_raw,--wrap=lgetfilecon_raw,--wrap=setfilecon_raw,--wrap=lsetfilecon_raw,--wrap=fopen,--wrap=fopen64 $(PCRE_LDLIBS) -ldl -pthread
+
+test: test-customizable-load
+test-customizable-load: test_customizable_load.c ../src/libselinux.a
+	$(CC) $(CPPFLAGS) $(CFLAGS) $(LDFLAGS) -o $@ $^ -Wl,--wrap=fopen,--wrap=fopen64 $(PCRE_LDLIBS) -ldl -pthread
diff --git a/libselinux/tests/test_customizable_load.c b/libselinux/tests/test_customizable_load.c
new file mode 100644
index 000000000000..0dcec233e383
--- /dev/null
+++ b/libselinux/tests/test_customizable_load.c
@@ -0,0 +1,242 @@
+/* SPDX-License-Identifier: CC0-1.0 */
+#define _GNU_SOURCE
+#undef NDEBUG
+#include <assert.h>
+#include <dirent.h>
+#include <errno.h>
+#include <fcntl.h>
+#include <poll.h>
+#include <pthread.h>
+#include <stdbool.h>
+#include <stdio.h>
+#include <stdlib.h>
+#include <string.h>
+#include <sys/ioctl.h>
+#include <sys/stat.h>
+#include <sys/wait.h>
+#include <unistd.h>
+#include <selinux/selinux.h>
+
+/*
+ * The list of customizable types is loaded once, but a load that fails or
+ * that is canceled must not be kept, nor keep others from loading it.
+ */
+
+#define CUSTOM_CONTEXT "system_u:object_r:custom_t:s0"
+#define OTHER_CONTEXT "system_u:object_r:other_t:s0"
+
+static char policy[] = "/tmp/customizable-load-XXXXXX";
+static char contexts[64], types[96];
+static bool read_error;
+static unsigned int opens;
+
+FILE *__real_fopen(const char *path, const char *mode);
+FILE *__wrap_fopen(const char *path, const char *mode);
+FILE *__real_fopen64(const char *path, const char *mode);
+FILE *__wrap_fopen64(const char *path, const char *mode);
+
+/* Return a type with the first read, and fail the second one. */
+static ssize_t failing_read(void *cookie, char *buf, size_t size)
+{
+	static const char first[] = "shared_t\n";
+	bool *done = cookie;
+
+	if (*done) {
+		errno = ETIMEDOUT;
+		return -1;
+	}
+	*done = true;
+	assert(size >= sizeof(first) - 1);
+	memcpy(buf, first, sizeof(first) - 1);
+	return sizeof(first) - 1;
+}
+
+static FILE *open_types(const char *path, const char *mode, bool *handled)
+{
+	static bool done;
+
+	*handled = false;
+	if (strcmp(path, types) != 0 || mode[0] != 'r')
+		return NULL;
+	__atomic_add_fetch(&opens, 1, __ATOMIC_SEQ_CST);
+	if (!read_error)
+		return NULL;
+	*handled = true;
+	done = false;
+	return fopencookie(&done, "r",
+			   (cookie_io_functions_t){ .read = failing_read });
+}
+
+FILE *__wrap_fopen(const char *path, const char *mode)
+{
+	bool handled;
+	FILE *fp = open_types(path, mode, &handled);
+
+	return handled ? fp : __real_fopen(path, mode);
+}
+
+FILE *__wrap_fopen64(const char *path, const char *mode)
+{
+	bool handled;
+	FILE *fp = open_types(path, mode, &handled);
+
+	return handled ? fp : __real_fopen64(path, mode);
+}
+
+static unsigned int count_fds(void)
+{
+	DIR *dir = opendir("/proc/self/fd");
+	unsigned int num = 0;
+
+	assert(dir);
+	while (readdir(dir))
+		num++;
+	assert(closedir(dir) == 0);
+	return num;
+}
+
+static void put_types(void)
+{
+	FILE *fp = fopen(types, "we");
+
+	assert(fp && fputs("shared_t\ncustom_t", fp) >= 0 && fclose(fp) == 0);
+}
+
+static void check_loaded(void)
+{
+	assert(is_context_customizable(CUSTOM_CONTEXT) == 1);
+	assert(is_context_customizable(OTHER_CONTEXT) == 0);
+}
+
+static void check_fails(int error)
+{
+	errno = 0;
+	assert(is_context_customizable(CUSTOM_CONTEXT) == -1);
+	assert(errno == error);
+}
+
+static void *load(void *arg)
+{
+	(void)arg;
+	(void)is_context_customizable(CUSTOM_CONTEXT);
+	return NULL;
+}
+
+/* Cancel a thread that waits for the rest of the file. */
+static void test_cancel(void)
+{
+	static const char part[] = "shared_t\ncus";
+	unsigned int fds = count_fds();
+	pthread_t thread;
+	void *result;
+	int fd, left;
+
+	assert(mkfifo(types, 0600) == 0);
+	fd = open(types, O_RDWR | O_CLOEXEC);
+	assert(fd >= 0);
+	assert(write(fd, part, sizeof(part) - 1) == sizeof(part) - 1);
+	assert(pthread_create(&thread, NULL, load, NULL) == 0);
+	do {
+		poll(NULL, 0, 1);
+		assert(ioctl(fd, FIONREAD, &left) == 0);
+	} while (left > 0);
+	/* It has read that part: let it get into the next read. */
+	poll(NULL, 0, 50);
+
+	/* Others do not wait for it. */
+	assert(unlink(types) == 0 && mkdir(types, 0700) == 0);
+	check_fails(EISDIR);
+
+	assert(pthread_cancel(thread) == 0);
+	assert(pthread_join(thread, &result) == 0);
+	assert(result == PTHREAD_CANCELED);
+	assert(close(fd) == 0);
+	assert(count_fds() == fds);
+
+	assert(rmdir(types) == 0);
+	put_types();
+	check_loaded();
+}
+
+/* A directory can be opened, but not read. */
+static void test_directory(void)
+{
+	assert(mkdir(types, 0700) == 0);
+	check_fails(EISDIR);
+	check_fails(EISDIR);
+	assert(rmdir(types) == 0);
+	put_types();
+	check_loaded();
+}
+
+/* An error after some of the types must not result in a shorter list. */
+static void test_read_error(void)
+{
+	put_types();
+	read_error = true;
+	check_fails(ETIMEDOUT);
+	check_fails(ETIMEDOUT);
+	read_error = false;
+	check_loaded();
+	/* Once loaded the file is not needed any more. */
+	assert(opens == 3);
+	assert(truncate(types, 0) == 0);
+	check_loaded();
+	assert(opens == 3);
+}
+
+/* Enough types for the list to grow, with and without a race to load it. */
+static void test_many(void)
+{
+	pthread_t threads[8];
+	char context[64];
+	FILE *fp = fopen(types, "we");
+
+	assert(fp);
+	for (unsigned int i = 0; i < 1000; i++)
+		assert(fprintf(fp, "type%u_t\n", i) > 0);
+	assert(fclose(fp) == 0);
+
+	for (unsigned int i = 0; i < 8; i++)
+		assert(pthread_create(&threads[i], NULL, load, NULL) == 0);
+	for (unsigned int i = 0; i < 8; i++)
+		assert(pthread_join(threads[i], NULL) == 0);
+	for (unsigned int i = 0; i < 1001; i++) {
+		snprintf(context, sizeof(context), "u:r:type%u_t:s0", i);
+		assert(is_context_customizable(context) == (i < 1000));
+	}
+}
+
+int main(void)
+{
+	void (*const tests[])(void) = { test_cancel, test_directory,
+					test_read_error, test_many };
+	const size_t num = sizeof(tests) / sizeof(tests[0]);
+
+	assert(mkdtemp(policy));
+	assert(snprintf(contexts, sizeof(contexts), "%s/contexts", policy) > 0);
+	assert(snprintf(types, sizeof(types), "%s/customizable_types",
+			contexts) > 0);
+	assert(mkdir(contexts, 0700) == 0);
+	assert(selinux_set_policy_root(policy) == 0);
+
+	/* The list is loaded once per process: one process per test. */
+	for (size_t i = 0; i < num; i++) {
+		pid_t pid = fork();
+		int status;
+
+		assert(pid >= 0);
+		if (!pid) {
+			alarm(20);
+			tests[i]();
+			_exit(0);
+		}
+		assert(waitpid(pid, &status, 0) == pid);
+		assert(WIFEXITED(status) && WEXITSTATUS(status) == 0);
+		assert(unlink(types) == 0);
+	}
+
+	assert(rmdir(contexts) == 0 && rmdir(policy) == 0);
+	printf("Customizable types load: %zu cases passed.\n", num);
+	return 0;
+}
diff --git a/libselinux/tests/test_restorecon_customizable.c b/libselinux/tests/test_restorecon_customizable.c
new file mode 100644
index 000000000000..28b9762c8e0f
--- /dev/null
+++ b/libselinux/tests/test_restorecon_customizable.c
@@ -0,0 +1,306 @@
+/* SPDX-License-Identifier: CC0-1.0 */
+#define _GNU_SOURCE
+#undef NDEBUG
+#include <assert.h>
+#include <errno.h>
+#include <stdarg.h>
+#include <stdbool.h>
+#include <stdio.h>
+#include <stdlib.h>
+#include <string.h>
+#include <sys/stat.h>
+#include <sys/wait.h>
+#include <unistd.h>
+#include <selinux/label.h>
+#include <selinux/restorecon.h>
+#include <selinux/selinux.h>
+
+/* What file_contexts specifies, and that type with the level of the file. */
+#define DEFAULT_CONTEXT "system_u:object_r:default_t:s0"
+#define RESET_CONTEXT "system_u:object_r:default_t:s0:c1,c2"
+#define CUSTOM_CONTEXT "system_u:object_r:custom_t:s0:c1,c2"
+#define OTHER_CONTEXT "system_u:object_r:other_t:s0:c1,c2"
+
+/* When the open of the customizable_types file fails with EMFILE. */
+enum open_fault {
+	NEVER,
+	/* Once the tree walk has read a label: descriptors ran out. */
+	IN_WALK,
+	/* Only the first open, before the walk: a transient failure. */
+	FIRST,
+	ALWAYS
+};
+
+static enum open_fault open_fault;
+static const char *file_context;
+static bool walking;
+static unsigned int attempts, opens, failed_opens, warnings;
+static char last_context[128];
+
+int __wrap_getfilecon_raw(const char *path, char **context);
+int __wrap_lgetfilecon_raw(const char *path, char **context);
+int __wrap_setfilecon_raw(const char *path, const char *context);
+int __wrap_lsetfilecon_raw(const char *path, const char *context);
+FILE *__real_fopen(const char *path, const char *mode);
+FILE *__wrap_fopen(const char *path, const char *mode);
+FILE *__real_fopen64(const char *path, const char *mode);
+FILE *__wrap_fopen64(const char *path, const char *mode);
+
+/* The directory is labeled as specified, the file as the case asks. */
+int __wrap_getfilecon_raw(const char *path, char **context)
+{
+	struct stat sb;
+
+	assert(stat(path, &sb) == 0);
+	*context = strdup(S_ISREG(sb.st_mode) ? file_context : DEFAULT_CONTEXT);
+	assert(*context);
+	__atomic_store_n(&walking, true, __ATOMIC_RELAXED);
+	return strlen(*context) + 1;
+}
+
+int __wrap_lgetfilecon_raw(const char *path, char **context)
+{
+	return __wrap_getfilecon_raw(path, context);
+}
+
+int __wrap_setfilecon_raw(const char *path, const char *context)
+{
+	struct stat sb;
+
+	assert(stat(path, &sb) == 0);
+	assert(S_ISREG(sb.st_mode));
+	assert(strlen(context) < sizeof(last_context));
+	strcpy(last_context, context);
+	__atomic_add_fetch(&attempts, 1, __ATOMIC_RELAXED);
+	return 0;
+}
+
+int __wrap_lsetfilecon_raw(const char *path, const char *context)
+{
+	return __wrap_setfilecon_raw(path, context);
+}
+
+static bool fail_open(const char *path, const char *mode)
+{
+	const char *name = strrchr(path, '/');
+
+	/* Only the library's loads, not this test writing the file. */
+	if (!name || strcmp(name, "/customizable_types") != 0 || mode[0] != 'r')
+		return false;
+	if (__atomic_add_fetch(&opens, 1, __ATOMIC_RELAXED) > 1 &&
+	    open_fault == FIRST)
+		return false;
+	if (open_fault == NEVER ||
+	    (open_fault == IN_WALK &&
+	     !__atomic_load_n(&walking, __ATOMIC_RELAXED)))
+		return false;
+	__atomic_add_fetch(&failed_opens, 1, __ATOMIC_RELAXED);
+	errno = EMFILE;
+	return true;
+}
+
+FILE *__wrap_fopen(const char *path, const char *mode)
+{
+	return fail_open(path, mode) ? NULL : __real_fopen(path, mode);
+}
+
+FILE *__wrap_fopen64(const char *path, const char *mode)
+{
+	return fail_open(path, mode) ? NULL : __real_fopen64(path, mode);
+}
+
+static int __attribute__((format(printf, 2, 3)))
+log_callback(int type, const char *fmt, ...)
+{
+	char msg[512];
+	va_list ap;
+
+	va_start(ap, fmt);
+	vsnprintf(msg, sizeof(msg), fmt, ap);
+	va_end(ap);
+	if (type == SELINUX_WARNING && strstr(msg, "customizable_types") &&
+	    strstr(msg, strerror(EMFILE)))
+		__atomic_add_fetch(&warnings, 1, __ATOMIC_RELAXED);
+	return 0;
+}
+
+static const struct test_case {
+	/* Content of customizable_types, NULL for no such file. */
+	const char *types;
+	enum open_fault open_fault;
+	const char *file_context;
+	/* NULL if the file must keep its context. */
+	const char *relabeled_to;
+	/* Whether the load before the walk fails, with a warning. */
+	bool warning;
+} cases[] = {
+	/* A listed type is kept, any other type is reset. */
+	{ "shared_t\ncustom_t\n", NEVER, CUSTOM_CONTEXT, NULL, false },
+	{ "shared_t\ncustom_t\n", NEVER, OTHER_CONTEXT, RESET_CONTEXT, false },
+	/* Without customizable types every type is reset. */
+	{ NULL, NEVER, CUSTOM_CONTEXT, RESET_CONTEXT, false },
+	{ "", NEVER, CUSTOM_CONTEXT, RESET_CONTEXT, false },
+	/* The list is read before the walk can use up the descriptors. */
+	{ "custom_t\n", IN_WALK, CUSTOM_CONTEXT, NULL, false },
+	{ "custom_t\n", IN_WALK, OTHER_CONTEXT, RESET_CONTEXT, false },
+	/* A failed load is retried when a file needs the list. */
+	{ "custom_t\n", FIRST, CUSTOM_CONTEXT, NULL, true },
+	{ "custom_t\n", FIRST, OTHER_CONTEXT, RESET_CONTEXT, true },
+	/* A list that cannot be read does not stop the relabel. */
+	{ "custom_t\n", ALWAYS, CUSTOM_CONTEXT, RESET_CONTEXT, true },
+	{ "custom_t\n", ALWAYS, OTHER_CONTEXT, RESET_CONTEXT, true },
+};
+
+static void run_case(size_t threads, const struct test_case *test)
+{
+	char top[] = "/tmp/restorecon-customizable-XXXXXX";
+	char tree[256], file[256], fc[256], policy[256], contexts[256];
+	char types[256];
+	unsigned int flags = SELINUX_RESTORECON_RECURSE |
+			     SELINUX_RESTORECON_IGNORE_MOUNTS |
+			     SELINUX_RESTORECON_SKIP_DIGEST;
+	FILE *fp;
+	int rc;
+
+	alarm(15);
+	assert(mkdtemp(top));
+	assert(snprintf(tree, sizeof(tree), "%s/tree", top) > 0);
+	assert(snprintf(file, sizeof(file), "%s/child", tree) > 0);
+	assert(snprintf(fc, sizeof(fc), "%s/file_contexts", top) > 0);
+	assert(snprintf(policy, sizeof(policy), "%s/policy", top) > 0);
+	assert(snprintf(contexts, sizeof(contexts), "%s/contexts", policy) > 0);
+	assert(snprintf(types, sizeof(types), "%s/customizable_types",
+			contexts) > 0);
+	assert(mkdir(tree, 0700) == 0 && mkdir(policy, 0700) == 0 &&
+	       mkdir(contexts, 0700) == 0);
+	fp = fopen(file, "w");
+	assert(fp && fclose(fp) == 0);
+	fp = fopen(fc, "w");
+	assert(fp);
+	assert(fprintf(fp, "%s(/.*)? %s\n", tree, DEFAULT_CONTEXT) > 0);
+	assert(fclose(fp) == 0);
+	if (test->types) {
+		fp = fopen(types, "w");
+		assert(fp && fputs(test->types, fp) >= 0 && fclose(fp) == 0);
+	}
+	assert(selinux_set_policy_root(policy) == 0);
+	assert(!strcmp(selinux_customizable_types_path(), types));
+
+	struct selinux_opt option = { SELABEL_OPT_PATH, fc };
+	struct selabel_handle *handle =
+		selabel_open(SELABEL_CTX_FILE, &option, 1);
+	assert(handle);
+	selinux_restorecon_set_sehandle(handle);
+
+	open_fault = test->open_fault;
+	file_context = test->file_context;
+	selinux_set_callback(SELINUX_CB_LOG,
+			     (union selinux_callback){ .func_log =
+							       log_callback });
+	if (threads == 1)
+		rc = selinux_restorecon(tree, flags);
+	else
+		rc = selinux_restorecon_parallel(tree, flags, threads);
+	assert(rc == 0);
+	assert(warnings == (test->warning ? 1 : 0));
+	if (test->open_fault == FIRST)
+		assert(failed_opens == 1 && opens == 2);
+	if (test->open_fault == ALWAYS)
+		assert(failed_opens == opens && opens >= 2);
+	if (test->relabeled_to) {
+		assert(attempts == 1);
+		assert(!strcmp(last_context, test->relabeled_to));
+	} else {
+		assert(attempts == 0);
+	}
+
+	open_fault = NEVER;
+	if (test->types)
+		assert(unlink(types) == 0);
+	assert(unlink(file) == 0 && unlink(fc) == 0);
+	assert(rmdir(tree) == 0 && rmdir(contexts) == 0);
+	assert(rmdir(policy) == 0 && rmdir(top) == 0);
+	selinux_restorecon_set_sehandle(NULL);
+}
+
+/* Only a list that does not exist is not looked for again. */
+static void check_retry(const char *types, int expected_errno)
+{
+	char policy[] = "/tmp/customizable-retry-XXXXXX";
+	char contexts[256], path[256];
+	FILE *fp;
+
+	assert(mkdtemp(policy));
+	assert(snprintf(contexts, sizeof(contexts), "%s/contexts", policy) > 0);
+	assert(snprintf(path, sizeof(path), "%s/customizable_types", contexts) >
+	       0);
+	assert(mkdir(contexts, 0700) == 0);
+	if (types) {
+		fp = fopen(path, "w");
+		assert(fp && fputs(types, fp) >= 0 && fclose(fp) == 0);
+	}
+	assert(selinux_set_policy_root(policy) == 0);
+	open_fault = expected_errno == EMFILE ? ALWAYS : NEVER;
+	for (int i = 0; i < 3; i++) {
+		errno = 0;
+		assert(is_context_customizable(CUSTOM_CONTEXT) == -1);
+		assert(errno == expected_errno);
+	}
+	assert(opens == (expected_errno == EMFILE ? 3 : 1));
+	/* Once it can be read, the list is used. */
+	if (expected_errno == EMFILE) {
+		open_fault = NEVER;
+		assert(is_context_customizable(CUSTOM_CONTEXT) == 1);
+		assert(is_context_customizable(OTHER_CONTEXT) == 0);
+		assert(opens == 4);
+	}
+	if (types)
+		assert(unlink(path) == 0);
+	assert(rmdir(contexts) == 0 && rmdir(policy) == 0);
+}
+
+int main(void)
+{
+	const size_t threads[] = { 1, 2 };
+	unsigned int passed = 0;
+
+	/* The list is read once per process: one process per case. */
+	for (size_t i = 0; i < sizeof(threads) / sizeof(threads[0]); i++) {
+		for (size_t j = 0; j < sizeof(cases) / sizeof(cases[0]); j++) {
+			pid_t pid = fork();
+			int status;
+
+			assert(pid >= 0);
+			if (!pid) {
+				run_case(threads[i], &cases[j]);
+				_exit(0);
+			}
+			assert(waitpid(pid, &status, 0) == pid);
+			assert(WIFEXITED(status) && WEXITSTATUS(status) == 0);
+			passed++;
+		}
+	}
+	/* No file, an empty file, and one that cannot be opened. */
+	const struct {
+		const char *types;
+		int expected_errno;
+	} retries[] = { { NULL, ENOENT },
+			{ "", ENOENT },
+			{ "custom_t\n", EMFILE } };
+	for (size_t i = 0; i < sizeof(retries) / sizeof(retries[0]); i++) {
+		pid_t pid = fork();
+		int status;
+
+		assert(pid >= 0);
+		if (!pid) {
+			check_retry(retries[i].types,
+				    retries[i].expected_errno);
+			_exit(0);
+		}
+		assert(waitpid(pid, &status, 0) == pid);
+		assert(WIFEXITED(status) && WEXITSTATUS(status) == 0);
+		passed++;
+	}
+	printf("Restorecon customizable types: %u cases passed.\n", passed);
+	return 0;
+}
-- 
2.56.1

