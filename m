Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.222.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798492147;
	b=tyzE6mnotzDIc/lFX0VD6tyVrjjJE76W2sFrAu/9qejzZKioUgxYCREwSt/62tRJyMUb
	 lK8jN3ic1S0kxM34vLJ3VqBfKlVBwTRyoN3tNZudoPVWENlOXBUEusafLn1wZz6+h6KTO
	 zBPQlmrPdnEAPbpt8oAj8N3U5xhEC0AyKcleLTERH7l2yoMpKhkC5oDGXmMyTGKbLpdTE
	 wE3zt43Gl87DPH5s8vyBqRRpGTpfC8AsJ9bIiB5aKfDuWTogbGfAaOsphOtFCh7OGZPAC
	 nZIgxOpDrybfeqc28jxGvWJIG4trZRaGsqSkobQHIf10z8zRMKppaY50OY+NdNAdlGw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798492147;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=gbO24HCkQEvndGDTeEVHWTqROAH1OwiB6UkFq3uNS5o=;
	b=g03Y1sDj4hmU41FOv/HoEm/QjSkAAtytGpC9Bd5NgZ2MRYoc3pHZiiHNZOYHLxY8JYPM
	 lGJjUTUyUhEKKFh2QCTW2UCxC/RFAQEyubBF2fwoTZRHM7xAKZ9M9brgSTkQ/VDVOkB3E
	 4R53a17EkXquWMxriarAKTpvZT+RlhNyopy2fcZDufVvHsYFkq8uFienY9WGkl/a5/nLZ
	 3t4Ajq7Nd7fRb/HTySogXXPTn2yuBh2W8OzHt4B2Js+ppVuafC6GTCTlYkTGyUcjPF833
	 zgF8M5fandu+LZwqvi0t2CrL7LmfCyoHwJ26gS4lbKQUVmUVeupPdOdGbkcSCO+6/OA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=qPaOHruP;
	arc=none smtp.remote-ip=209.85.222.172
Received: from mail-qk1-f172.google.com (mail-qk1-f172.google.com [209.85.222.172])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D1B0B606A68A
	for <selinux@vger.kernel.org>; Mon, 28 Dec 2026 21:09:06 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D1B0B606A68A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=qPaOHruP
Received: by mail-qk1-f172.google.com with SMTP id af79cd13be357-952e98a9400so662893285a.2
        for <selinux@vger.kernel.org>; Mon, 28 Dec 2026 13:09:06 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798492146; x=1799096946; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=gbO24HCkQEvndGDTeEVHWTqROAH1OwiB6UkFq3uNS5o=;
        b=qPaOHruPQsU7NQ64FojDfgn1Sbm8AiTPFfnsu+ixdY1HPlyqj0Tdgal1yYQlHsu/Xp
         zBLxEz7ZCY0JgsrS5xe/ancx+kEXH/2P5HOd4CPAesuYYUZ2C7x2W/RTa9bDqYXTkNs+
         opk6h7sSJlGNYYx3wXQqlcduS64ErtKTx2/VBbyYVB9l85x2Z4rvdIOW/K7Eo33heeNp
         iWGe9/wVofzYdGBTJhXNLzxafEj8rZbYAZlVSfqf9qcugV4/RviHTr21Q7GGPpLWQmoY
         4WwfgcBe+706dmzZsGdIaGgrLJ1k2DBBDMQMhf0zuhZJkfVL3eEfFIfb2eFUyqsMHHyW
         RHwg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798492146; x=1799096946;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=gbO24HCkQEvndGDTeEVHWTqROAH1OwiB6UkFq3uNS5o=;
        b=uLgMYqB+jl3AJf8wW+gGzXzWzV+8EZQaj7gXFH6MJlqHc2nWHlpmoBiVs+2Rjea+0x
         s5p5BrD2r8rkmAVgyBRXMHwGtGrqRYjIgOZH8QhbnxKckEsAEAywo1TxwSfHdJZRZH3D
         VHEAU/ya6CRNxmmjrNZ8TlTHphRyOZwIYtaZOX6CC82IZFxV31mreGEKuZXX9RDktl8K
         IF5mG964jqhd/fBIAfRFmy4EBHrtfTmEjouv+lBsXUhmkfIbd/uPnqdYW2NgkDxcG07D
         8BozUYPhZTZRwO7rUWhQwpBWqdvzfW16k4RbvD6lp/H88Ft5T0hE5zpWiRs46F/1ZgyA
         Iy1A==
X-Gm-Message-State: AB4q+uH/b6HNwlsMrMzPj2meZ88Pceh2EpBA/xnx6CFnX6KND/X9F9Tw
	Kinw+QbP1EvFLCdlTtXC2x28DKr1UFQq+GdgDBWFSTI7DB1uy9DLNs3yTW1jz8lR
X-Gm-Gg: AZFdTZclGbfE8UtSzFXys927O6wv1ZtwvRoNmJnRXZYm9d0mbjAWR2D15vVG69m7Yn9
	7VxHzklF9NfwzVyaTzPyyDbBTmQPT/9rPNhUllB2H6/VDdgp+BIijhfWJNZwbrGZJx/WQjR/fGe
	Qwi1M3BedUnYDD7npdUeZMzbaY7Iyh1OctqozU0jU1aiV6jllAGTpCtI6DQOcnA2IVKBK4HXVfd
	u7oIr3myaLR+1LQxZuMUJZ9fbvwnoQ/UPDvd6IVf5qujoV9ER74tU9n5nAbJIomlR7m80/Veia2
	oY0pQLd90UL1c7J5JcokbGZgkqvgik3O2AvbvzhHr3KH4iVsHMKh45G4Qb2kXHX0f9G9YLBQFV9
	/aq03rtG0zMY/9617ur0Hs+3EZlXff11Vz6xpk3i3B2Ok/uvhEoSI6YFqolquaw0A/EbY/ets/h
	06wVbVFwDPEJccqdPYB4FTyw2lK2BAFBjLHBWs7y3F/mgsQeeFe7Axgm2jqy8ZIXw0WekqDYfzu
	HIMzOW6ajXjNoMFNxx6pBFTqYKYaPVZOLJTYwALcC9YiA5bJhhI3ZlsjMDzTevPzwPWc1Q9FvWY
	6yYjLAWhRvw261kXxVUI7n1BHFPvne9J8e844A8//++iOlFtuNiMsMRZfWwm0ynrUtcFE7Fjopw
	0vqT9bUWaw5j3Gy0TUzi2368UmsNHbFZ+Y2tC3gMdSvlf5NMGxIYOlq+yKhXxrlEBpf1SRPEFks
	yMfRn82HXfJFXq2NzDjL99pWek7BXw8PrdyFIUIQ00cMxbjXReInkqbELMYmBXmMOpofqm
X-Received: by 2002:a05:620a:4091:b0:94c:8fef:6d5b with SMTP id af79cd13be357-9562b93e29cmr4498015385a.36.1798492145777;
        Mon, 28 Dec 2026 13:09:05 -0800 (PST)
Received: from fedora (ec2-52-70-167-183.compute-1.amazonaws.com. [52.70.167.183])
        by smtp.gmail.com with ESMTPSA id af79cd13be357-951df9f7de6sm2206175685a.26.2026.12.28.13.09.05
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 28 Dec 2026 13:09:05 -0800 (PST)
From: Stephen Smalley <stephen.smalley.work@gmail.com>
To: selinux@vger.kernel.org
Cc: plautrba@redhat.com,
	omosnacek@gmail.com,
	jason@perfinion.com,
	jwcart2@gmail.com,
	cathy.hu@suse.com,
	Stephen Smalley <stephen.smalley.work@gmail.com>
Subject: [PATCH 194/423] libselinux: read the mounts again when they have changed
Date: Mon, 28 Dec 2026 16:02:25 -0500
Message-ID: <20261228210648.3758819-194-stephen.smalley.work@gmail.com>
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

selinux_restorecon() excludes the mount points of file systems that
have no seclabel option.  It reads /proc/mounts for them in the first
call of a process and never again.  A program that runs for long, like
restorecond, goes on skipping a path where such a file system was
mounted when it started, without a message and with 0 as the result:
a file that is moved there after the unmount keeps its label until
the daemon is restarted.  And a file system that is mounted later is
not excluded.

Keep /proc/mounts open.  The kernel reports a change of the mount
table to poll() as POLLERR | POLLPRI, once for each open file: ask at
the start of a call, and read the mounts again if there was a change.
This is one poll() for a call, and nothing more while the mount table
stays as it is.

The list is replaced only while no other call of selinux_restorecon()
or selinux_restorecon_xattr() is running in the process, as those use
it without a lock.  What the caller excluded stays excluded.

Fixes: f2e77865e144 ("libselinux: Add setfiles support to selinux_restorecon(3)")
Reference: ANT-2026-AFS8X2Z8
Signed-off-by: Stephen Smalley <stephen.smalley.work@gmail.com>
---
 libselinux/man/man3/selinux_restorecon.3      |   3 +
 .../man/man3/selinux_restorecon_xattr.3       |   3 +
 libselinux/src/selinux_restorecon.c           | 116 ++++++++--
 libselinux/tests/.gitignore                   |   1 +
 libselinux/tests/Makefile                     |   7 +
 libselinux/tests/test_restorecon_mounts.c     | 209 ++++++++++++++++++
 6 files changed, 318 insertions(+), 21 deletions(-)
 create mode 100644 libselinux/tests/test_restorecon_mounts.c

diff --git a/libselinux/man/man3/selinux_restorecon.3 b/libselinux/man/man3/selinux_restorecon.3
index 11e6b47b61a8..97604d34fff5 100644
--- a/libselinux/man/man3/selinux_restorecon.3
+++ b/libselinux/man/man3/selinux_restorecon.3
@@ -248,6 +248,9 @@ to obtain a list of non-seclabel mounts to be excluded from relabeling checks
 unless the
 .B SELINUX_RESTORECON_IGNORE_MOUNTS
 flag has been set.
+A later call reads
+.B /proc/mounts
+again when the mount table has changed since.
 .RE
 .sp
 .BR selinux_restorecon_parallel()
diff --git a/libselinux/man/man3/selinux_restorecon_xattr.3 b/libselinux/man/man3/selinux_restorecon_xattr.3
index 2174c8e6fed6..3292a0a399b8 100644
--- a/libselinux/man/man3/selinux_restorecon_xattr.3
+++ b/libselinux/man/man3/selinux_restorecon_xattr.3
@@ -138,6 +138,9 @@ reads
 to obtain a list of non-seclabel mounts to be excluded from searches unless the
 .B SELINUX_RESTORECON_XATTR_IGNORE_MOUNTS
 flag has been set.
+A later call reads
+.B /proc/mounts
+again when the mount table has changed since.
 .IP "3." 4
 .B RAMFS
 and
diff --git a/libselinux/src/selinux_restorecon.c b/libselinux/src/selinux_restorecon.c
index 364499df41ec..1a1115c7df20 100644
--- a/libselinux/src/selinux_restorecon.c
+++ b/libselinux/src/selinux_restorecon.c
@@ -18,6 +18,7 @@
 #include <dirent.h>
 #include <inttypes.h>
 #include <limits.h>
+#include <poll.h>
 #include <stdint.h>
 #include <sys/types.h>
 #include <sys/stat.h>
@@ -61,6 +62,11 @@ static bool ignore_mounts;
 static uint64_t exclude_non_seclabel_mounts(void);
 static int exclude_count = 0;
 static struct edir *exclude_lst = NULL;
+/* /proc/mounts, kept open to see when the mount table changes */
+static FILE *mounts_fp;
+/* Calls that use the exclude list: it is brought up to date for the first */
+static unsigned int exclude_users;
+static pthread_mutex_t exclude_mutex = PTHREAD_MUTEX_INITIALIZER;
 static uint64_t fc_count = 0; /* Number of files processed so far */
 static uint64_t efile_count; /* Estimated total number of files */
 static uint64_t progress_total; /* Total used for the progress percentage */
@@ -316,7 +322,8 @@ static bool is_mount_root(int fd, const struct stat *sb)
 }
 
 /*
- * This is called once when selinux_restorecon() is first called.
+ * This is called when selinux_restorecon() is first called, and again when
+ * the mount table has changed since.
  * Searches /proc/mounts for all file systems that do not support extended
  * attributes and adds them to the exclude directory table.  File systems
  * that support security labels have the seclabel option, return
@@ -338,7 +345,11 @@ static uint64_t exclude_non_seclabel_mounts(void)
 	if (is_selinux_enabled() <= 0)
 		return 0;
 
-	fp = fopen("/proc/mounts", "re");
+	if (mounts_fp)
+		rewind(mounts_fp);
+	else
+		mounts_fp = fopen("/proc/mounts", "re");
+	fp = mounts_fp;
 	if (!fp)
 		return 0;
 
@@ -385,11 +396,52 @@ static uint64_t exclude_non_seclabel_mounts(void)
 	}
 
 	free(buf);
-	fclose(fp);
 	/* return estimated #Files + 5% for directories and hard links */
 	return nfile * 1.05;
 }
 
+/*
+ * A call that uses the exclude list starts.  If no other call is using the
+ * list and the mount table has changed since it was read, read it again: a
+ * program that runs for long, like restorecond, would go on excluding a
+ * path where a file system without seclabel was once mounted, and would not
+ * exclude a new one.  The kernel reports a change as POLLERR | POLLPRI,
+ * once for each open file.
+ */
+static void exclude_list_get(void)
+{
+	struct pollfd pfd;
+	int i;
+
+	__pthread_mutex_lock(&exclude_mutex);
+	if (exclude_users++ == 0 && mounts_fp) {
+		pfd.fd = fileno(mounts_fp);
+		pfd.events = POLLPRI;
+		pfd.revents = 0;
+		if (poll(&pfd, 1, 0) > 0 &&
+		    (pfd.revents & (POLLERR | POLLPRI))) {
+			/* Forget the mounts, and keep what the caller excluded */
+			for (i = 0; i < exclude_count;) {
+				if (exclude_lst[i].caller_excluded) {
+					i++;
+					continue;
+				}
+				free(exclude_lst[i].directory);
+				exclude_lst[i] = exclude_lst[--exclude_count];
+			}
+			efile_count = exclude_non_seclabel_mounts();
+		}
+	}
+	__pthread_mutex_unlock(&exclude_mutex);
+}
+
+static void exclude_list_put(void)
+{
+	__pthread_mutex_lock(&exclude_mutex);
+	exclude_users--;
+	__pthread_mutex_unlock(&exclude_mutex);
+}
+
 /*
  * Returns the path whose specfile entries the digest of the directory
  * @pathname has to cover. This is the path looked up by restorecon_sb(),
@@ -1647,9 +1699,8 @@ unlock:
 	return NULL;
 }
 
-static int selinux_restorecon_common(const char *pathname_orig,
-				     unsigned int restorecon_flags,
-				     size_t nthreads)
+static int restorecon_tree(const char *pathname_orig,
+			   unsigned int restorecon_flags, size_t nthreads)
 {
 	struct rest_state state;
 	int top_fd;
@@ -1697,9 +1748,6 @@ static int selinux_restorecon_common(const char *pathname_orig,
 	state.flags.conflicterror =
 		(restorecon_flags & SELINUX_RESTORECON_CONFLICT_ERROR) ? true :
 									 false;
-	ignore_mounts = (restorecon_flags & SELINUX_RESTORECON_IGNORE_MOUNTS) ?
-				true :
-				false;
 	state.ignore_digest =
 		(restorecon_flags & SELINUX_RESTORECON_IGNORE_DIGEST) ? true :
 									false;
@@ -1737,8 +1785,6 @@ static int selinux_restorecon_common(const char *pathname_orig,
 	if (state.flags.verbose && state.flags.progress)
 		state.flags.verbose = false;
 
-	__selinux_once(fc_once, restorecon_init);
-
 	if (!fc_sehandle)
 		return -1;
 
@@ -2036,6 +2082,23 @@ realpatherr:
 	goto cleanup;
 }
 
+static int selinux_restorecon_common(const char *pathname_orig,
+				     unsigned int restorecon_flags,
+				     size_t nthreads)
+{
+	int rc;
+
+	ignore_mounts = (restorecon_flags & SELINUX_RESTORECON_IGNORE_MOUNTS) ?
+				true :
+				false;
+	__selinux_once(fc_once, restorecon_init);
+
+	exclude_list_get();
+	rc = restorecon_tree(pathname_orig, restorecon_flags, nthreads);
+	exclude_list_put();
+	return rc;
+}
+
 /*
  * Public API
  */
@@ -2169,11 +2232,8 @@ static int open_dir_nofollow(const char *path)
 	return rdfd;
 }
 
-/* selinux_restorecon_xattr(3)
- * Find RESTORECON_PARTIAL_MATCH_DIGEST entries.
- */
-int selinux_restorecon_xattr(const char *pathname, unsigned int xattr_flags,
-			     struct dir_xattr ***xattr_list)
+static int restorecon_xattr(const char *pathname, unsigned int xattr_flags,
+			    struct dir_xattr ***xattr_list)
 {
 	bool recurse = (xattr_flags & SELINUX_RESTORECON_XATTR_RECURSE) ? true :
 									  false;
@@ -2186,9 +2246,6 @@ int selinux_restorecon_xattr(const char *pathname, unsigned int xattr_flags,
 		(xattr_flags & SELINUX_RESTORECON_XATTR_DELETE_ALL_DIGESTS) ?
 			true :
 			false;
-	ignore_mounts = (xattr_flags & SELINUX_RESTORECON_XATTR_IGNORE_MOUNTS) ?
-				true :
-				false;
 
 	int rc, fd, fts_flags, saved_errno;
 	struct stat sb;
@@ -2198,8 +2255,6 @@ int selinux_restorecon_xattr(const char *pathname, unsigned int xattr_flags,
 	FTSENT *ftsent;
 	char *paths[2] = { NULL, NULL };
 
-	__selinux_once(fc_once, restorecon_init);
-
 	if (!fc_sehandle)
 		return -1;
 
@@ -2352,6 +2407,25 @@ cleanup:
 	return -1;
 }
 
+/* selinux_restorecon_xattr(3)
+ * Find RESTORECON_PARTIAL_MATCH_DIGEST entries.
+ */
+int selinux_restorecon_xattr(const char *pathname, unsigned int xattr_flags,
+			     struct dir_xattr ***xattr_list)
+{
+	int rc;
+
+	ignore_mounts = (xattr_flags & SELINUX_RESTORECON_XATTR_IGNORE_MOUNTS) ?
+				true :
+				false;
+	__selinux_once(fc_once, restorecon_init);
+
+	exclude_list_get();
+	rc = restorecon_xattr(pathname, xattr_flags, xattr_list);
+	exclude_list_put();
+	return rc;
+}
+
 long unsigned selinux_restorecon_get_skipped_errors(void)
 {
 	return skipped_errors;
diff --git a/libselinux/tests/.gitignore b/libselinux/tests/.gitignore
index 73438d09a578..6b479f7292e9 100644
--- a/libselinux/tests/.gitignore
+++ b/libselinux/tests/.gitignore
@@ -54,3 +54,4 @@ test-restorecon-digest
 /test-validate-lifetime
 /test-matchpathcon-verify
 /test-class-cache-flush
+/test-restorecon-mounts
diff --git a/libselinux/tests/Makefile b/libselinux/tests/Makefile
index 612f99920612..ade435f72e59 100644
--- a/libselinux/tests/Makefile
+++ b/libselinux/tests/Makefile
@@ -83,6 +83,7 @@ test: test-restorecon-digest test-restorecon-errors test-restorecon-errno test-r
 	./test-compare-order ../utils/sefcontext_compile
 	./test-validate-lifetime
 	./test-matchpathcon-verify
+	./test-restorecon-mounts
 	./test-class-cache-flush
 
 clean:
@@ -129,6 +130,7 @@ clean:
 	rm -f test-compare-order
 	rm -f test-validate-lifetime
 	rm -f test-matchpathcon-verify
+	rm -f test-restorecon-mounts
 	rm -f test-class-cache-flush
 	rm -f test-label-init-failure
 
@@ -304,6 +306,11 @@ test: test-class-cache-flush
 test-class-cache-flush: test_class_cache_flush.c ../src/libselinux.a
 	$(CC) $(CPPFLAGS) $(CFLAGS) $(LDFLAGS) -o $@ $^ -Wl,--wrap=security_compute_av_flags_raw $(PCRE_LDLIBS) -ldl -pthread
 
+MOUNTS_WRAPS = getfilecon_raw lgetfilecon_raw is_selinux_enabled fopen fopen64 poll
+test: test-restorecon-mounts
+test-restorecon-mounts: test_restorecon_mounts.c ../src/libselinux.a
+	$(CC) $(CPPFLAGS) $(CFLAGS) $(LDFLAGS) -o $@ $^ $(addprefix -Wl$(COMMA)--wrap=,$(MOUNTS_WRAPS)) $(PCRE_LDLIBS) -ldl -pthread
+
 test: test-matchpathcon-verify
 test-matchpathcon-verify: test_matchpathcon_verify.c ../utils/matchpathcon.c ../src/libselinux.a
 	$(CC) $(CPPFLAGS) $(CFLAGS) $(LDFLAGS) -o $@ $< ../src/libselinux.a -Wl,--wrap=lgetxattr,--wrap=security_canonicalize_context_raw $(PCRE_LDLIBS) -ldl -pthread
diff --git a/libselinux/tests/test_restorecon_mounts.c b/libselinux/tests/test_restorecon_mounts.c
new file mode 100644
index 000000000000..2a9d59d32030
--- /dev/null
+++ b/libselinux/tests/test_restorecon_mounts.c
@@ -0,0 +1,209 @@
+/* SPDX-License-Identifier: CC0-1.0 */
+#define _GNU_SOURCE
+#undef NDEBUG
+#include <assert.h>
+#include <errno.h>
+#include <fcntl.h>
+#include <limits.h>
+#include <poll.h>
+#include <stdbool.h>
+#include <stdio.h>
+#include <stdlib.h>
+#include <string.h>
+#include <sys/stat.h>
+#include <unistd.h>
+#include <selinux/label.h>
+#include <selinux/restorecon.h>
+
+/*
+ * One directory per mount point: its real name, the way the kernel prints
+ * that name in /proc/mounts, and whether the mount has the seclabel option.
+ */
+static const struct {
+	const char *name;
+	const char *escaped;
+	bool seclabel;
+} mounts[] = {
+	{ "plain", "plain", false },
+	{ "labeled", "labeled", true },
+	{ "other", "other", true },
+};
+#define NMOUNTS (sizeof(mounts) / sizeof(mounts[0]))
+
+static ino_t dir_ino[NMOUNTS], file_ino[NMOUNTS];
+static unsigned int dir_labels[NMOUNTS], file_labels[NMOUNTS];
+static const char *fake_mounts;
+
+/* Describe the mounts to the library without requiring mount privileges. */
+#define WRAP_FOPEN(name)                                          \
+	FILE *__real_##name(const char *path, const char *mode);  \
+	FILE *__wrap_##name(const char *path, const char *mode);  \
+	FILE *__wrap_##name(const char *path, const char *mode)   \
+	{                                                         \
+		if (fake_mounts && !strcmp(path, "/proc/mounts")) \
+			path = fake_mounts;                       \
+		return __real_##name(path, mode);                 \
+	}
+WRAP_FOPEN(fopen)
+WRAP_FOPEN(fopen64)
+
+/*
+ * The kernel reports a change of the mount table to poll(): stand in for
+ * that as well.
+ */
+static bool mounts_changed;
+static unsigned int polled;
+int __wrap_poll(struct pollfd *fds, nfds_t nfds, int timeout);
+int __wrap_poll(struct pollfd *fds, nfds_t nfds, int timeout)
+{
+	assert(nfds == 1 && timeout == 0 && fds[0].events == POLLPRI);
+	polled++;
+	fds[0].revents = mounts_changed ? POLLERR | POLLPRI : 0;
+	mounts_changed = false;
+	return fds[0].revents ? 1 : 0;
+}
+
+int __wrap_is_selinux_enabled(void);
+int __wrap_getfilecon_raw(const char *path, char **context);
+int __wrap_lgetfilecon_raw(const char *path, char **context);
+
+/* /proc/mounts is only consulted when SELinux is enabled. */
+int __wrap_is_selinux_enabled(void)
+{
+	return 1;
+}
+
+int __wrap_getfilecon_raw(const char *path, char **context)
+{
+	struct stat sb;
+	assert(stat(path, &sb) == 0);
+	for (size_t i = 0; i < NMOUNTS; i++) {
+		if (sb.st_ino == dir_ino[i])
+			dir_labels[i]++;
+		else if (sb.st_ino == file_ino[i])
+			file_labels[i]++;
+	}
+	*context = NULL;
+	errno = ENODATA;
+	return -1;
+}
+
+int __wrap_lgetfilecon_raw(const char *path, char **context)
+{
+	return __wrap_getfilecon_raw(path, context);
+}
+
+/* Write the mount table: every directory but @unmounted is a mount point. */
+static void write_mounts(const char *list, const char *root, size_t unmounted,
+			 size_t no_seclabel)
+{
+	FILE *fp = fopen(list, "w");
+	assert(fp);
+	assert(fprintf(fp, "rootfs / rootfs rw,seclabel 0 0\n") > 0);
+	for (size_t i = 0; i < NMOUNTS; i++) {
+		bool seclabel = mounts[i].seclabel && i != no_seclabel;
+		if (i == unmounted)
+			continue;
+		assert(fprintf(fp, "none %s/%s ramfs rw%s 0 0\n", root,
+			       mounts[i].escaped,
+			       seclabel ? ",seclabel" : "") > 0);
+	}
+	assert(fclose(fp) == 0);
+}
+
+/* Relabel the tree and check which directories and files were looked at. */
+static void check(const char *root, const char *what, size_t unmounted,
+		  size_t no_seclabel)
+{
+	unsigned int flags = SELINUX_RESTORECON_RECURSE |
+			     SELINUX_RESTORECON_NOCHANGE |
+			     SELINUX_RESTORECON_SET_SPECFILE_CTX;
+
+	memset(dir_labels, 0, sizeof(dir_labels));
+	memset(file_labels, 0, sizeof(file_labels));
+	assert(selinux_restorecon(root, flags) == 0);
+	for (size_t i = 0; i < NMOUNTS; i++) {
+		unsigned int expected =
+			(mounts[i].seclabel && i != no_seclabel) ||
+					i == unmounted ?
+				1 :
+				0;
+		if (dir_labels[i] != expected || file_labels[i] != expected)
+			fprintf(stderr, "%s: mount point %s:\n", what,
+				mounts[i].escaped);
+		assert(dir_labels[i] == expected);
+		assert(file_labels[i] == expected);
+	}
+}
+
+int main(void)
+{
+	char template[] = "/tmp/restorecon-mounts-XXXXXX";
+	char dir[NMOUNTS][PATH_MAX], file[NMOUNTS][PATH_MAX];
+	char fc[PATH_MAX], list[PATH_MAX];
+	struct stat sb;
+	alarm(15);
+	assert(mkdtemp(template));
+	char *root = realpath(template, NULL);
+	assert(root);
+	assert(snprintf(fc, sizeof(fc), "%s.fc", root) > 0);
+	assert(snprintf(list, sizeof(list), "%s.mounts", root) > 0);
+	FILE *fp = fopen(fc, "w");
+	assert(fp);
+	assert(fprintf(fp, "%s(/.*)? system_u:object_r:test_t:s0\n", root) > 0);
+	assert(fclose(fp) == 0);
+	for (size_t i = 0; i < NMOUNTS; i++) {
+		assert(snprintf(dir[i], sizeof(dir[i]), "%s/%s", root,
+				mounts[i].name) > 0);
+		assert(snprintf(file[i], sizeof(file[i]), "%s/%s/file", root,
+				mounts[i].name) > 0);
+		assert(mkdir(dir[i], 0700) == 0);
+		int fd = open(file[i], O_CREAT | O_EXCL | O_WRONLY, 0600);
+		assert(fd >= 0 && close(fd) == 0);
+		assert(stat(dir[i], &sb) == 0);
+		dir_ino[i] = sb.st_ino;
+		assert(stat(file[i], &sb) == 0);
+		file_ino[i] = sb.st_ino;
+	}
+	write_mounts(list, root, NMOUNTS, NMOUNTS);
+	fake_mounts = list;
+	struct selinux_opt option = { SELABEL_OPT_PATH, fc };
+	struct selabel_handle *handle =
+		selabel_open(SELABEL_CTX_FILE, &option, 1);
+	assert(handle);
+	selinux_restorecon_set_sehandle(handle);
+	check(root, "first call", NMOUNTS, NMOUNTS);
+
+	/*
+	 * "plain" is unmounted and "labeled" is mounted again without
+	 * seclabel.  The table is not read again before the kernel reports
+	 * the change, and then only once.
+	 */
+	write_mounts(list, root, 0, 1);
+	check(root, "no change reported", NMOUNTS, NMOUNTS);
+	mounts_changed = true;
+	check(root, "change reported", 0, 1);
+	write_mounts(list, root, NMOUNTS, NMOUNTS);
+	check(root, "no change reported again", 0, 1);
+	/* one look at the mount table for each call */
+	assert(polled == 4);
+
+	/* what the caller excluded stays excluded */
+	const char *excluded[] = { dir[2], NULL };
+	selinux_restorecon_set_exclude_list(excluded);
+	mounts_changed = true;
+	memset(dir_labels, 0, sizeof(dir_labels));
+	assert(selinux_restorecon(root, SELINUX_RESTORECON_RECURSE |
+						SELINUX_RESTORECON_NOCHANGE) ==
+	       0);
+	assert(dir_labels[0] == 0 && dir_labels[1] == 1 && dir_labels[2] == 0);
+
+	for (size_t i = 0; i < NMOUNTS; i++)
+		assert(unlink(file[i]) == 0 && rmdir(dir[i]) == 0);
+	assert(rmdir(root) == 0 && unlink(fc) == 0 && unlink(list) == 0);
+	selinux_restorecon_set_sehandle(NULL);
+	free(root);
+	printf("Restorecon mount exclusions: %zu mount points and 2 reported changes of the mount table passed.\n",
+	       NMOUNTS);
+	return 0;
+}
-- 
2.56.1

