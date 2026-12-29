Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.160.171
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798552944;
	b=BAMgudkhG/6I0b1qsxaqaTiMuJDEorMgfnJUWJMtcpYnh0Nnm9rV57dwMNmVc9PhmmIW
	 XV0+WIYLtElHRKc+2dvY+X6ri77McYlmTOymLeUCTvngnTlD5+9cPWo1rziXhnBnARHxr
	 EdANIfqA8WXa3ONV7OSObs+uYiWINg2OOOGNIXaSOuZUFLwhfsdbghYNVqEhDvwC1zFvi
	 fSVCsOzSgqbzVoRJxZAfVZMiGRnyrav48cX163LrPCB4zRQiKmFnmxWL4LSz8HrPpTpVV
	 4Cuu4r6V5ECgjdzgennH3Ud/LOkmPQ/hY9Dyyuaqck8HDM2BGnEGXnhIX16nuIcFeRw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798552944;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=JFTv/szdHCa9Wi++YKsffzB0yonwIObSW5XYvQIu+as=;
	b=VB0JHjuZX+IOnrjN5rQismIrL9mlN45BnYtncl1iEzkDl9zO9KuQOHrk20y131N2wXMg
	 5dxMoQDQR6GpZNSIhMk0DBABt6Y6nftpgsXy7iHIKIN8xDPCRwjGXN8/96jLDKpy0anuY
	 CuUgKHxekGpk2mfaBW/b/UVOUEUriSXw2AxU4a/+x0wtOwdZeJJYDRIgCht7DEuWQ8B9C
	 sd7bU0pbmsbE+7IJMMJtAB/2fdWXGhj7A6n5VMz83ajJhORmraACQTK26zVsBBn9JVe9l
	 DYBel2CoHJK2LLEtu4zEw+GBrSs0BS+8g1uo7IiAi7kbwQpC0RxuoQKstdkGl4ZwybQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=jefgpXHK;
	arc=none smtp.remote-ip=209.85.160.171
Received: from mail-qt1-f171.google.com (mail-qt1-f171.google.com [209.85.160.171])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AA071606A31F
	for <selinux@vger.kernel.org>; Tue, 29 Dec 2026 14:02:23 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AA071606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=jefgpXHK
Received: by mail-qt1-f171.google.com with SMTP id d75a77b69052e-55eba406428so73178161cf.0
        for <selinux@vger.kernel.org>; Tue, 29 Dec 2026 06:02:23 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798552943; x=1799157743; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=JFTv/szdHCa9Wi++YKsffzB0yonwIObSW5XYvQIu+as=;
        b=jefgpXHKsRXvrdlV4Mv4QEKR7vUHkbT9tPBVcobn4PYln6rq5zP0dQeV3exhiOgXSj
         EG4W3cpQQFDVqq/qCgGU3eUq6BDs720YGuf++PFbHxo5fDNOi49CncfFvZVl2fV8wptt
         i1tcIbnQ3dqXNGkpOb3erzj4qd0RODsDVP5N75iNreiuVwZ8QcnAxEq4aDLc/CIXWFVv
         wTP5Z6K57CE1QU+6uKE7mAKXS7WwIPSW6oz2eHekns1jfQ+NZfXzvjt4H9so1J/6oBHp
         oewfmGcTvgUMtus3+MwAio6wxTj8JIQGJxvwlIDC5X/LviI9HgJRCb7fAJO7phvdLXkQ
         OiVQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798552943; x=1799157743;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=JFTv/szdHCa9Wi++YKsffzB0yonwIObSW5XYvQIu+as=;
        b=vgnKcO5rdPFzg415hFoDpkhnXCiLwqe4eo0H0OKTokT+36XzUsYrMfiVN/K9osKxgU
         OC54XshKc88c29Pvl2zuqeBkxYV1/jBc4dk2KYeuL+gvkTyI3nSZMeqrF/ve6pCvsPNc
         JYKaXemvYXLlVtI2S+T5FxfyWzeGFPI967cOZkg4FBWGzHf6LHz7Yi6Z6pCzTMzelWJ3
         6PyaU9OVC3hu5D7EOYNeXAe5LlylNAudJatnhnjDF/a0kAQ15dHK2hZ6Kbknf1NX2Qju
         6WfNV+YLRRTra3p9TMVNyr0PnJ6AkC27rz/4bfbEUxwpqJqdyumCQ9PANMYVt71frWLy
         Nadw==
X-Gm-Message-State: AB4q+uGEKy7SFUfivtz6K7OA3lJNWOUJF+KRbMx8J73qyJgUwxwf/69M
	OfCtna0VcBGdH703qC1RXD2RqAPqMby8XF6SFmQCdnD/dB3P+xyOTqMvXZzAxwoQ
X-Gm-Gg: AZFdTZcTXKXt9oGwO0fKKT1kRFSmd9YH0gnPwRCiMQhUUpTT+FlGF9kwei1i+KGZRsj
	HLWhzIoH7/Flsng4Gb5vmUxbHwD5sNkIa61GF+CJiMHkSho0cl7BlY+aDdNcx5aYNx0YEx64oGt
	eacX32l61qks4G3HX9y1QWFoLBhYUwnXuZM/tvScDAtn2K2nzGWCXFq2ScOduElugzFxv6WH1Kw
	WSx/PZ2nXbY5X87ZQcqqITa6m7mCKXR4tvWRs/FyiI6AbdM2YlzwFbWyTXhU/A2ac+bDYILIURc
	wnyRkZQpGc3UAYWiFBXWsyrHiermEfyCxF781JS9Eqf3zr+0pNXNOi/hP6ADVNXsq3PHJh69KmU
	FA7veOYxMqZ7CxtmdeUcGvO2YJAeZDRwQ+MoC3WWVHk0tt6PSZIfxBJ2+1oHCnYYVJZDuD/j7pm
	6jpGDqroRVszBuDiNL526PiG30v7L4plMXFQkgcko/XComGDo1j9gSoKuZrYcJuqOiohnhd5cos
	aZbE5F5VJT6BZKKUP2k9yrAztUYcEZcfAsSCutinNq42a+SrVqD9z1diEb21UWI5R69eOB6TpTI
	g/QJupNJ5uerX9tvgQzUQN/q0e4kdR5jVAlAk3X9zYNcCSLKmgWJAuO+V9GM0g0ecFJnfmQG7gj
	q6ZLfCtOFXSW530VlSj3V3H9V/eYN7MJSJqYAF63DMWVmeSgJdUopt80qx1h5poJk1MbRN0ScbT
	SUGXdD27dXHbVMwEztfZYlmSsdF9vrJ/UuX1RxCkn93X3oiXtlJbIsShXKnVosSZI+oCzI
X-Received: by 2002:a05:622a:552:b0:560:8eaa:ea13 with SMTP id d75a77b69052e-5608f4c3fe5mr365389131cf.38.1798552942539;
        Tue, 29 Dec 2026 06:02:22 -0800 (PST)
Received: from fedora (ec2-52-70-167-183.compute-1.amazonaws.com. [52.70.167.183])
        by smtp.gmail.com with ESMTPSA id d75a77b69052e-5606e99ffffsm244570621cf.13.2026.12.29.06.02.21
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 29 Dec 2026 06:02:22 -0800 (PST)
From: Stephen Smalley <stephen.smalley.work@gmail.com>
To: selinux@vger.kernel.org
Cc: plautrba@redhat.com,
	omosnacek@gmail.com,
	jason@perfinion.com,
	jwcart2@gmail.com,
	cathy.hu@suse.com,
	Stephen Smalley <stephen.smalley.work@gmail.com>
Subject: [PATCH 1/2] libselinux: do not abort at exit with two copies of the library loaded
Date: Tue, 29 Dec 2026 09:02:01 -0500
Message-ID: <20261229140203.3824633-1-stephen.smalley.work@gmail.com>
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

