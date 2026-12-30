Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.219.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798660223;
	b=J2WiT0HJc937y4PguHfSlg2FUPYU4Kd49xfR8uXqqBbaofLZFDgzB5djnzcGxxAjBflE
	 oJnYVlSNpx6okpEzashr2lhN9ICoyZYeu5br0y/hJ5Q4NjTtKgal6TGXylsXgHYWMCOUB
	 A1iNeYkf2Ww/NnQ638oRUgO6LT5pcAlqTzPpzZo/9k/i+rZ5C214qTxCQqFhpXfSMIo9i
	 CCO4PIX8h78/X1l3VL1jbkPHutDLEUjJZwYGaXH28Vu9Vy/S7WrwryA0kkWCCsV3SKZG9
	 0r33tlX3C6T5yTWc1Jxqbtxi0nv22M3OJJuQwQsQxt54J3MRrnsaHrGqms2EaOHg2jg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798660223;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=H4Qp+8MjqQpshmWEFERNDGCCgwSDi63nRbV7TmussNE=;
	b=fDLfFAcQobedvQS0Q15mywnDZ0dwY6sRPKlg5XJfpCImU9ecJPyNsEQHYUBuROo5wrY+
	 TzZhuB8K/4VtW282sTx97bsKEumVeoT8xhY0QIJgrQkpsZpT5viaExlkscKg6f9mhqB6K
	 L/vA7gVgyHLKo4nUcpop+rHDebsreSoFLPqrhAfe3ytFvnGqJ5qnlLYxG+vJZfuJB9mrS
	 uJTyoPMKPZqZFvxAOZFq2VFNaqFGxeJeY14vfgLEWw+J7h8RuI1Oq1Oh7ZiSbz8TpUlPp
	 XLEN9qIHRFQU52YbibZEr+cAGM7bZ/FjCYhtgMVpg6ta8YvmnFkOxRu2gZoUwqRunLw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=dBYLceU2;
	arc=none smtp.remote-ip=209.85.219.46
Received: from mail-qv1-f46.google.com (mail-qv1-f46.google.com [209.85.219.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1E424606A31F
	for <selinux@vger.kernel.org>; Wed, 30 Dec 2026 19:50:22 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1E424606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=dBYLceU2
Received: by mail-qv1-f46.google.com with SMTP id 6a1803df08f44-924a08243a5so49604696d6.1
        for <selinux@vger.kernel.org>; Wed, 30 Dec 2026 11:50:22 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798660222; x=1799265022; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=H4Qp+8MjqQpshmWEFERNDGCCgwSDi63nRbV7TmussNE=;
        b=dBYLceU2zKJPyUuCZlWiBEs3miMXJrdB2Ue5KlFgT/aN5kdaHWxppkTqdsr634aDpq
         XdgRabzytIoZ/DAf949nJWfuaMGAaohUqk7AqPbvxwXp1eRzkt2+Z72paCcOHLli9sbK
         iFzOOJ95YDUvNP3VPdlhwA+OlmT8tExZamv4Lc22Dg3s2hP2W4OzcsLcbJ1zGQTMlaSe
         xuXpFxuLu0k0EpMRC47RKy+TEYAk8WOEfPqG56cXtgata3CNb8wmCOdq5XnsvG6DKriP
         Q2YKg+i6hVWP2Y9Zvhk1DeO8qSrE3/jc5RABgqE6NCa/N+qXm3q6rdTGzPrfMNfPMcwd
         ep+Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798660222; x=1799265022;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=H4Qp+8MjqQpshmWEFERNDGCCgwSDi63nRbV7TmussNE=;
        b=iWbnEerqDypPAAgfH6d2SjQWxoCvNhFloBRNLgSN6/bCt+XOOZP9fozpJoH5vAjANO
         Lvfm5LnlDnWgIPNfZt1RFJ1xGuc7KYmYsgh4aMfSzhqp0cJtmtnjiRbnBqKOi5U4uM3B
         GgUqdHykDGZijnzO92dUqQPY4wL63tciXo8pUGapH77uEnJ6lTSHz4zTuXCbxL009OKm
         i3FT+WrBAPBCo8XtZu5hCf/+aEBBGUYOdoitOlg+SgIVX6A1PXyfZ4Xv6Bo5mhMo3/7i
         4G5fX9cucBLEMy3Rbb5Xehhc6Cb/6TtDJYK4DgklXglTB4g9unWOkUqpkGZhwZW7QBv5
         A/Hg==
X-Gm-Message-State: AB4q+uGueL6nKEmiUdDQkkO4nDRvU8cQ9Z91YHTt7tTVu4Bq172F7hDo
	9gydYoDY0gyMHaSGz/iYM7Fa2NdNf7Ch7bOZD0k94Af30+rJx9c2EkrC2dtRPLPW
X-Gm-Gg: AZFdTZeUML7oufpC0r6qKafqeKY6uoav+JvNKvZ0vKz5atBn538sIlliMz5wUdL4LW/
	V9C1M/3m+ViLF285PviQaxvLP6WTbZU7pu46M2BEm6shvRMe2bVCan9YsvrieZ7Vzwm4KFIp9a8
	j+aaoJdeL72xavOPW/WiH8ai5urBFxH8xgObn/5QVVAko+xpGUSVWFqWdkmmGauFxTa3LtR93an
	h2WwmbJlS9aHOhZ6PLHWwQezETPcYVK8bfT8+nmdi5kPemPDTd0Bb5usfL3bded+TMVj3fSmlhD
	hdkcWP6rLUJ7cApCgARrjchxgVb+los0ZELsx2wSb+UI3pgVkJOQj85nVD2393jQ8nDLnhMbVsH
	hZbNgTrebQrwUL3vxrqNe2ElUhXqW/OGTTousYIXyVFaceR30961mepsf6kQOkFay7ODAwVhlYD
	AWytT/pNFqlvjtjgmouIwOnPp6t0FdmbAysDMofIc2IzhZZ/3c1k+HInkiezx5+3LpdHVn4tVZC
	gKv8Ath27oNS03W9zW8O1ua5fUm1t5stvVhqXnfGCNe0t/BaP3LKktKoYNx32n07dz015qIEkof
	dmnpMUVKBZBz7gQZ4su+P7sXGkvAejcYYAVJfzNn+cOAmpQZAz4OOvdjWIrjEAmehNx0N9Nab0k
	CMwidLfHuSaBqVxwzxTWqTVSrKPmbI6IWIOgYNeTneW26Z2Va08EI28WhX3lmh2IcPp+vLVURjs
	oufSv8nZZS5bROQAa9P1C6NWpDUnBFHbGngeaLD1emr/oqOanCUjiJ0oUzeiNHmJ5DDt+r
X-Received: by 2002:a05:6214:19e6:b0:924:968e:4e38 with SMTP id 6a1803df08f44-9249fe47b1cmr491640716d6.23.1798660221638;
        Wed, 30 Dec 2026 11:50:21 -0800 (PST)
Received: from fedora (ec2-52-70-167-183.compute-1.amazonaws.com. [52.70.167.183])
        by smtp.gmail.com with ESMTPSA id 6a1803df08f44-9248314a9basm269284746d6.21.2026.12.30.11.50.21
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 30 Dec 2026 11:50:21 -0800 (PST)
From: Stephen Smalley <stephen.smalley.work@gmail.com>
To: selinux@vger.kernel.org
Cc: plautrba@redhat.com,
	omosnacek@gmail.com,
	jason@perfinion.com,
	jwcart2@gmail.com,
	cathy.hu@suse.com,
	Stephen Smalley <stephen.smalley.work@gmail.com>
Subject: [PATCH 01/37] libselinux: do not abort at exit with two copies of the library loaded
Date: Wed, 30 Dec 2026 14:47:31 -0500
Message-ID: <20261230194807.4107545-2-stephen.smalley.work@gmail.com>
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

Since commit 4f00cb83682b ("libselinux: do not read a failed strdup()
at start as SELinux disabled"), released in 3.12.2, set_selinuxmnt()
stores a static buffer in selinux_mnt when the mount point is
/sys/fs/selinux, and fini_selinuxmnt() frees selinux_mnt unless it
points to that buffer.

selinux_mnt is an exported variable.  A program that is linked with
libselinux.a and also loads libselinux.so, as sefcontext_compile is,
has two copies of the library and one selinux_mnt for both, but each
copy has a static buffer of its own.  The constructor of the shared
library stores its buffer, and the destructor of the copy in the
program does not know it and passes it to free():

  $ make -C libselinux
  $ LD_LIBRARY_PATH=libselinux/src \
	libselinux/utils/sefcontext_compile -o out file_contexts
  free(): invalid size
  Aborted

The output file is complete by then, but the exit status is not 0, and
libsemanage takes that as a failure to compile the file contexts.

This happens when the calls inside libselinux.so are bound to its own
functions, so that its constructor calls its own set_selinuxmnt(): with
the default CFLAGS of libselinux/src/Makefile, which have
-fno-semantic-interposition, or with -Wl,-Bsymbolic-functions in
LDFLAGS.  A build from the top-level Makefile has neither; there the
call goes to the copy in the program, which stores a buffer that it
knows, and nothing shows.  A sefcontext_compile from an earlier release
aborts in the same way with such a 3.12.2 libselinux.so, because its
fini_selinuxmnt() frees whatever selinux_mnt holds.

So selinux_mnt may only hold memory from malloc().  Copy every mount
point with strdup() again and free it without a condition.

This brings back what that commit was written for: if the strdup() in
the constructor fails, selinux_mnt stays NULL and SELinux is taken to
be disabled.  That needs another fix, one that does not change what
selinux_mnt may point to.

Replace the test of the static buffer by one that checks that what the
constructor and set_selinuxmnt() store comes from strdup() and is
freed once, by fini_selinuxmnt() and by a plain free() as the
destructor of another copy calls it.

Fixes: 4f00cb83682b ("libselinux: do not read a failed strdup() at start as SELinux disabled")
Signed-off-by: Stephen Smalley <stephen.smalley.work@gmail.com>
---
patch 1 is unchanged but the original send was incomplete due to
gmail restrictions. These patches are the fixes on top of 3.12.2
which either fix regressions in 3.12.2, 3.12.1, or 3.12.

 libselinux/src/init.c                   |  21 ++--
 libselinux/tests/.gitignore             |   2 +-
 libselinux/tests/Makefile               |  10 +-
 libselinux/tests/test_selinuxmnt_heap.c |  99 +++++++++++++++
 libselinux/tests/test_selinuxmnt_oom.c  | 157 ------------------------
 5 files changed, 113 insertions(+), 176 deletions(-)
 create mode 100644 libselinux/tests/test_selinuxmnt_heap.c
 delete mode 100644 libselinux/tests/test_selinuxmnt_oom.c

diff --git a/libselinux/src/init.c b/libselinux/src/init.c
index ee9090968f8b..1111d9da64e1 100644
--- a/libselinux/src/init.c
+++ b/libselinux/src/init.c
@@ -16,13 +16,6 @@
 #include "selinux_internal.h"
 #include "setrans_internal.h"
 
-/*
- * The default mount point is kept in static storage: the constructor has no
- * way to report an allocation failure, and a NULL selinux_mnt means that
- * SELinux is disabled.
- */
-static char default_selinuxmnt[] = SELINUXMNT;
-
 char *selinux_mnt = NULL;
 size_t selinux_page_size = 0;
 
@@ -97,17 +90,19 @@ static void init_selinuxmnt(void)
 
 void fini_selinuxmnt(void)
 {
-	if (selinux_mnt != default_selinuxmnt)
-		free(selinux_mnt);
+	free(selinux_mnt);
 	selinux_mnt = NULL;
 }
 
+/*
+ * selinux_mnt is exported, so every copy of the library in a process uses the
+ * same pointer, and each of them frees it in fini_selinuxmnt(): a program
+ * linked with libselinux.a that also loads libselinux.so has two.  It must
+ * therefore only ever hold memory from malloc().
+ */
 void set_selinuxmnt(const char *mnt)
 {
-	if (strcmp(mnt, SELINUXMNT) == 0)
-		selinux_mnt = default_selinuxmnt;
-	else
-		selinux_mnt = strdup(mnt);
+	selinux_mnt = strdup(mnt);
 }
 
 static void init_lib(void) __attribute__((constructor));
diff --git a/libselinux/tests/.gitignore b/libselinux/tests/.gitignore
index bd8762a13935..b7f21ac1c005 100644
--- a/libselinux/tests/.gitignore
+++ b/libselinux/tests/.gitignore
@@ -55,7 +55,7 @@ test-restorecon-digest
 /test-context-check-failure
 /test-restorecon-xattr-symlink
 /test-setexecfilecon
-/test-selinuxmnt-oom
+/test-selinuxmnt-heap
 /test-substitution-oom
 /test-netlink-overrun
 /test-config-mode
diff --git a/libselinux/tests/Makefile b/libselinux/tests/Makefile
index 8e2247f24e1e..a8ca55e62ca7 100644
--- a/libselinux/tests/Makefile
+++ b/libselinux/tests/Makefile
@@ -93,7 +93,7 @@ test: test-restorecon-digest test-restorecon-errors test-restorecon-errno test-r
 	./test-context-check-failure
 	./test-restorecon-xattr-symlink
 	./test-setexecfilecon
-	./test-selinuxmnt-oom
+	./test-selinuxmnt-heap
 	./test-substitution-oom
 	./test-netlink-overrun
 	./test-config-mode
@@ -113,7 +113,7 @@ clean:
 	rm -f test-config-mode
 	rm -f test-netlink-overrun
 	rm -f test-substitution-oom
-	rm -f test-selinuxmnt-oom
+	rm -f test-selinuxmnt-heap
 	rm -f test-setexecfilecon
 	rm -f test-restorecon-xattr-symlink
 	rm -f test-avc-open-setenforce
@@ -347,9 +347,9 @@ test: test-setexecfilecon
 test-setexecfilecon: test_setexecfilecon.c ../src/libselinux.a
 	$(CC) $(CPPFLAGS) $(CFLAGS) $(LDFLAGS) -o $@ $^ $(addprefix -Wl$(COMMA)--wrap=,$(SETEXECFILECON_WRAPS)) $(PCRE_LDLIBS) -ldl -pthread
 
-SELINUXMNT_WRAPS = strdup free statfs statfs64 statvfs statvfs64 access
-test: test-selinuxmnt-oom
-test-selinuxmnt-oom: test_selinuxmnt_oom.c ../src/libselinux.a
+SELINUXMNT_WRAPS = strdup free
+test: test-selinuxmnt-heap
+test-selinuxmnt-heap: test_selinuxmnt_heap.c ../src/libselinux.a
 	$(CC) $(CPPFLAGS) $(CFLAGS) $(LDFLAGS) -o $@ $^ $(addprefix -Wl$(COMMA)--wrap=,$(SELINUXMNT_WRAPS)) $(PCRE_LDLIBS) -ldl -pthread
 
 test: test-config-mode
diff --git a/libselinux/tests/test_selinuxmnt_heap.c b/libselinux/tests/test_selinuxmnt_heap.c
new file mode 100644
index 000000000000..a696278f6c2b
--- /dev/null
+++ b/libselinux/tests/test_selinuxmnt_heap.c
@@ -0,0 +1,99 @@
+#define _GNU_SOURCE
+#undef NDEBUG
+#include <assert.h>
+#include <stdio.h>
+#include <stdlib.h>
+#include <string.h>
+#include <selinux/selinux.h>
+
+#include "policy.h"
+
+/*
+ * selinux_mnt is an exported variable.  A process that holds two copies of
+ * the library, such as a program linked with libselinux.a that also loads
+ * libselinux.so, has one selinux_mnt for both, and the destructor of each
+ * copy passes it to free().  Whatever one copy stores there must be memory
+ * that another copy, of this or of an earlier release, may free.
+ */
+
+static char *heap_copy;
+static unsigned int copies, released, bad_frees;
+
+char *__real_strdup(const char *text);
+char *__wrap_strdup(const char *text);
+char *__wrap_strdup(const char *text)
+{
+	heap_copy = __real_strdup(text);
+	copies++;
+	return heap_copy;
+}
+
+void __real_free(void *ptr);
+void __wrap_free(void *ptr);
+void __wrap_free(void *ptr)
+{
+	if (ptr && ptr == heap_copy) {
+		released++;
+		heap_copy = NULL;
+	} else if (ptr && ptr == selinux_mnt) {
+		/* Not obtained from strdup(): free() would abort. */
+		bad_frees++;
+		return;
+	}
+	__real_free(ptr);
+}
+
+/* What the destructor of another copy of the library does. */
+static void other_copy_fini(void)
+{
+	free(selinux_mnt);
+	selinux_mnt = NULL;
+}
+
+static void check_set(const char *mnt)
+{
+	unsigned int before = copies;
+
+	set_selinuxmnt(mnt);
+	assert(copies == before + 1);
+	assert(selinux_mnt && selinux_mnt == heap_copy && selinux_mnt != mnt);
+	assert(!strcmp(selinux_mnt, mnt));
+}
+
+static void check_released(unsigned int expected)
+{
+	assert(selinux_mnt == NULL && heap_copy == NULL);
+	assert(released == expected && bad_frees == 0);
+}
+
+int main(void)
+{
+	unsigned int cases = 0, expected = 0;
+
+	/* What the constructor stored, if this host has selinuxfs. */
+	if (selinux_mnt) {
+		assert(copies == 1 && selinux_mnt == heap_copy);
+		expected++;
+	}
+	other_copy_fini();
+	check_released(expected);
+	cases++;
+
+	/* The usual mount point, freed by another copy and by this one. */
+	check_set(SELINUXMNT);
+	other_copy_fini();
+	check_released(++expected);
+	check_set(SELINUXMNT);
+	fini_selinuxmnt();
+	check_released(++expected);
+	cases++;
+
+	/* Any other mount point. */
+	check_set("/tmp/selinuxfs");
+	other_copy_fini();
+	check_released(++expected);
+	cases++;
+
+	printf("selinuxmnt-heap: %u cases passed\n", cases);
+	return 0;
+}
diff --git a/libselinux/tests/test_selinuxmnt_oom.c b/libselinux/tests/test_selinuxmnt_oom.c
deleted file mode 100644
index 3816835a05cd..000000000000
--- a/libselinux/tests/test_selinuxmnt_oom.c
+++ /dev/null
@@ -1,157 +0,0 @@
-#define _GNU_SOURCE
-#undef NDEBUG
-#include <assert.h>
-#include <errno.h>
-#include <stdbool.h>
-#include <stdio.h>
-#include <stdlib.h>
-#include <string.h>
-#include <sys/statvfs.h>
-#include <sys/vfs.h>
-#include <unistd.h>
-#include <selinux/selinux.h>
-
-#include "policy.h"
-
-/* Allocation fails from the start, i.e. while the library constructor runs. */
-static bool fail_strdup = true;
-static char *heap_copy;
-static unsigned int faults, released, bad_frees;
-
-char *__real_strdup(const char *text);
-char *__wrap_strdup(const char *text);
-char *__wrap_strdup(const char *text)
-{
-	if (fail_strdup) {
-		faults++;
-		errno = ENOMEM;
-		return NULL;
-	}
-	heap_copy = __real_strdup(text);
-	return heap_copy;
-}
-
-void __real_free(void *ptr);
-void __wrap_free(void *ptr);
-void __wrap_free(void *ptr)
-{
-	if (ptr && ptr == heap_copy) {
-		released++;
-		heap_copy = NULL;
-	} else if (ptr && ptr == selinux_mnt) {
-		/* Not obtained from strdup(): must not reach free(). */
-		bad_frees++;
-		return;
-	}
-	__real_free(ptr);
-}
-
-/* Present a read/write selinuxfs at the default mount point. */
-int __real_statfs(const char *path, struct statfs *buf);
-int __wrap_statfs(const char *path, struct statfs *buf);
-int __wrap_statfs(const char *path, struct statfs *buf)
-{
-	if (strcmp(path, SELINUXMNT))
-		return __real_statfs(path, buf);
-	memset(buf, 0, sizeof(*buf));
-	buf->f_type = SELINUX_MAGIC;
-	return 0;
-}
-
-int __real_statfs64(const char *path, struct statfs64 *buf);
-int __wrap_statfs64(const char *path, struct statfs64 *buf);
-int __wrap_statfs64(const char *path, struct statfs64 *buf)
-{
-	if (strcmp(path, SELINUXMNT))
-		return __real_statfs64(path, buf);
-	memset(buf, 0, sizeof(*buf));
-	buf->f_type = SELINUX_MAGIC;
-	return 0;
-}
-
-int __real_statvfs(const char *path, struct statvfs *buf);
-int __wrap_statvfs(const char *path, struct statvfs *buf);
-int __wrap_statvfs(const char *path, struct statvfs *buf)
-{
-	if (strcmp(path, SELINUXMNT))
-		return __real_statvfs(path, buf);
-	memset(buf, 0, sizeof(*buf));
-	return 0;
-}
-
-int __real_statvfs64(const char *path, struct statvfs64 *buf);
-int __wrap_statvfs64(const char *path, struct statvfs64 *buf);
-int __wrap_statvfs64(const char *path, struct statvfs64 *buf)
-{
-	if (strcmp(path, SELINUXMNT))
-		return __real_statvfs64(path, buf);
-	memset(buf, 0, sizeof(*buf));
-	return 0;
-}
-
-/* Present an SELinux configuration file, whatever the host has. */
-int __real_access(const char *path, int mode);
-int __wrap_access(const char *path, int mode);
-int __wrap_access(const char *path, int mode)
-{
-	size_t len = strlen(path);
-
-	if (len >= 7 && !strcmp(path + len - 7, "/config"))
-		return 0;
-	return __real_access(path, mode);
-}
-
-static void check_default(void)
-{
-	assert(selinux_mnt && !strcmp(selinux_mnt, SELINUXMNT));
-	assert(is_selinux_enabled() == 1);
-}
-
-static void check_unset(void)
-{
-	fini_selinuxmnt();
-	assert(selinux_mnt == NULL);
-	assert(is_selinux_enabled() == 0);
-	assert(bad_frees == 0);
-}
-
-int main(void)
-{
-	char mnt[] = SELINUXMNT, other[] = "/tmp/selinuxfs";
-	unsigned int cases = 0;
-
-	/*
-	 * The constructor found selinuxfs while no memory was available:
-	 * SELinux must not be reported as disabled.
-	 */
-	check_default();
-	cases++;
-
-	/* The same for a caller that sets the default mount point again. */
-	check_unset();
-	set_selinuxmnt(mnt);
-	memset(mnt, 'x', sizeof(mnt) - 1);
-	check_default();
-	check_unset();
-	assert(heap_copy == NULL && released == 0);
-	cases++;
-
-	/* Any other mount point is still copied, and released once. */
-	fail_strdup = false;
-	faults = 0;
-	set_selinuxmnt(other);
-	assert(faults == 0 && heap_copy && selinux_mnt == heap_copy);
-	assert(selinux_mnt != other && !strcmp(selinux_mnt, other));
-	check_unset();
-	assert(heap_copy == NULL && released == 1);
-	cases++;
-
-	/* The default mount point remains usable afterwards. */
-	set_selinuxmnt(SELINUXMNT);
-	check_default();
-	check_unset();
-	cases++;
-
-	printf("selinuxmnt-oom: %u cases passed\n", cases);
-	return 0;
-}
-- 
2.56.1

