Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.222.180
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798492163;
	b=jv5JecUfw5Q2AIVNTYY7pmR7CZdsVDnXbTArFOfeK/yOsUnmim316x6hWsZXZbt8LlSe
	 59qDthZulrAz7E1TxAgQnwjY0vxQlXj2DhfuDTYnoKWtygX5zjE+qRNUU9TSbmLbg1Rx4
	 IYq4ZRPpqoeEJWjKuxCDXJw9xKKvyB18bM2F+6th8RzH5jHv8LkK5xvrL01RzTApq8sc9
	 vFxkVAKaBkq7I9wPtPF09czwXPadUBQkG7u5sHLoStTET7MRTkgXZYOOVs5aFJ91dOYnx
	 Gjl2/pY841t3vu2+bX4wM+Zi4WIyrVbaQahsMHIMk4qExobnaYmwZjaKOo0HazMUZsg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798492163;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=xrv1xsKwsQzHo8kqVo1ZCC4kojwF9BMeggU1iY5Ep5k=;
	b=QfSSS7A9pGGMxLz7eWbiLB37A3JgE3iFhZUKHm13A2dgb+a4QcJf75UokNAKq85EQNKa
	 CXGgWfRTR+Znxi8GpPlzjq7aO4ooUlQT3lorkpxIjlUKfv/UgzzzclHAHXj7W+9qYagON
	 I5ZwVTWLvLTFIm/ZZN7btD2VsL6VBfYa6pkPrCy/1K6e6jsTTW0qE2I3Pc/nSWhvBT8Wk
	 5T/iXIMSqxh0pt4i5uEQRbPBgpWETJOVvcl6+btGbLLfSxALybXu9imhWRaDO2LnV40ST
	 +O7TIbUiTipz6yI6G7Wy4khAmujrNgQPDskuZ2B4O5iVnlZ30qZQaVpr2erJR8RZO0w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=kc7qx1Ak;
	arc=none smtp.remote-ip=209.85.222.180
Received: from mail-qk1-f180.google.com (mail-qk1-f180.google.com [209.85.222.180])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BB83F606A698
	for <selinux@vger.kernel.org>; Mon, 28 Dec 2026 21:09:22 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BB83F606A698
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=kc7qx1Ak
Received: by mail-qk1-f180.google.com with SMTP id af79cd13be357-952e66f8555so694966685a.1
        for <selinux@vger.kernel.org>; Mon, 28 Dec 2026 13:09:22 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798492162; x=1799096962; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=xrv1xsKwsQzHo8kqVo1ZCC4kojwF9BMeggU1iY5Ep5k=;
        b=kc7qx1AknpAbv7wid/FZRRSHuf2wGLbliGqTrpmakgetmcfEIaS7RL9ro0e4YOEzXI
         7HgFdPG+Mim1oi5rOK/nBI8BzBOFkuHbc0rO5TuqcxVC2gnwiMMKUVCfcK9C3fW2gZFs
         hsrrL9OzMMerynridiW2aBOLzmiLi+KCOBBZSjDPiOfLKpkWOpB47IZGDiAare3tDuZY
         1ppZbZWIOQ+yqE8zFBFKDBQwJJKI51Fa5je7S1P9d6VlACWAtFWzI5Iu2WxgHVK36p/Q
         HPjUwr5KLwREL19kuE9ZTdxOS6B0ty7XFdNIufi6O4o7VUzHry7WohjQtX77Fy1Pg9Ps
         1YmA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798492162; x=1799096962;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=xrv1xsKwsQzHo8kqVo1ZCC4kojwF9BMeggU1iY5Ep5k=;
        b=FJFhFfU4tRrLApGz81wIOV2ZcuCe6yktJs6rWQO+zpRnlYeRxRekSJMNgeB4AGfUBx
         An3H2CUoghIuYXpDFgYvyyrqHO1D5NKC935BEnVWUnnpE2BMnKGgII2XF3WfNp5lbEDX
         Ub8ccoNa6FfNBDJU0GHRZHB4luL5pI8KzuaNQW31rV+YGEhY0z6CMZ+h/531XBU/iv1/
         IpKeC9qEUc06dBbMtyKItOo9c+konQgksQPoHvON7rdGDeisy/EN0oPsGeeH0AVqmvvJ
         YHPEPRQK1zhuKx2/OG0rcWf8SYr/uca5nT3v0OqIUp8OadkKPZuvyvceFX2EmWTt/+BA
         yTfg==
X-Gm-Message-State: AB4q+uHlhll7av6wnPfz4o26LgH3BUnVilW702i78GlHQVG02JVjDzYf
	R/22fm7UOEQqlY6cP/pZSjGUP6RV0qsuuc/G1mhCyaAmnPR85L5YJcvR4L5a1N1C
X-Gm-Gg: AZFdTZde2AlgH6SrVRcdcwz+eY96o2yDfIjCo7U6dCmCAWGMcUioM7Rjwo6zhSUbq+2
	ig245YzMkZoKKo408LO2irBgtzefuYPFTb57vzHz/Tr0cfUmxiE0XSwL0fSnPDyvwuDL7wJSu0J
	X4nkw7PbB9595A9YstCj0r12W5JENn8TMY0ZJcTyhYR20NbUdT2RVL+Thy2e/p+M0tQr+Mm86Wa
	NPqUjWNpFhvM7kscHukveBZNtLxp9zZ99E6emTIDHJ+XZh8Wyv/XFXFux4B28Y7U1sZ1iIADSEr
	TCtV7GeYLOj2AxQ6Xo+bW/BqKrBa2KQOxdzUeEFRfRE3Js1QSiJR3/KUz2PofGFYAdVYImgSGKm
	D051Ew3zZN9IZEaEBJtkT8ayJULKWkdE7HtYGYmos47XBguMUxRHTnAP2kSJj5WLNgqKjpX2/UE
	ClOsfqfEByXi5Hjz1WfSEzxE3nP4NeNiqf65xZ7JLaNJXehwo4V6U0gXu9jlRx0geFlI+oVANBL
	+9wCbyjQY0M7C0u6rQ3PtiKiX3pYv+rWVPnQKFpy6YShEOiD8HHT85cesLqRlqBZvYIIl8Fk/AP
	Fwi/Iq9ahV7rNGxDzZed6qKsgVXMXNRwTGNX2AY2giSzFoPLWBi46o73Z3IUIELh4jAeCa4q+CX
	vY9mBYDjxMo4MBBv8UTHLpSUvm2MmsfAsOz9LG2i4MpmBnqf8l89wHQjxOl9M57zXG7xvFB95Yk
	CGvZxZzOyNbKsZMDs7m4CZ1ZnOsrzPY38M9bYDx4NPBghsOXHCGovipF/Q73y54B1A16V8
X-Received: by 2002:a05:620a:2a16:b0:954:4681:7d24 with SMTP id af79cd13be357-9562c8c0c51mr3464050385a.40.1798492161777;
        Mon, 28 Dec 2026 13:09:21 -0800 (PST)
Received: from fedora (ec2-52-70-167-183.compute-1.amazonaws.com. [52.70.167.183])
        by smtp.gmail.com with ESMTPSA id af79cd13be357-951df9f7de6sm2206175685a.26.2026.12.28.13.09.21
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 28 Dec 2026 13:09:21 -0800 (PST)
From: Stephen Smalley <stephen.smalley.work@gmail.com>
To: selinux@vger.kernel.org
Cc: plautrba@redhat.com,
	omosnacek@gmail.com,
	jason@perfinion.com,
	jwcart2@gmail.com,
	cathy.hu@suse.com,
	Stephen Smalley <stephen.smalley.work@gmail.com>
Subject: [PATCH 222/423] libsemanage: do not copy a file through the name of a module with .tmp
Date: Mon, 28 Dec 2026 16:02:53 -0500
Message-ID: <20261228210648.3758819-222-stephen.smalley.work@gmail.com>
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

A file is copied by writing it to the name of the destination with
.tmp at its end, which is then renamed.  The directory modules/disabled
of a store has an empty file for each module that is disabled, named
after the module, and a.tmp is a valid name for a module.  When the
store is copied at the start of a transaction and the modules a and
a.tmp are both disabled, the copy of the file a goes through a.tmp.
Where the directory lists a.tmp first, its copy is lost in that, and
the module a.tmp is enabled again by a transaction that has nothing to
do with it, with no message.

End the name of the temporary file with ~tmp.  A module name has no
tilde, and the name is as long as before, so that a store with the
longest names can still be copied.

Reference: ANT-2026-8T87Y8V3
Signed-off-by: Stephen Smalley <stephen.smalley.work@gmail.com>
---
 libsemanage/src/semanage_store.c              |   8 +-
 libsemanage/tests/.gitignore                  |   1 +
 libsemanage/tests/Makefile                    |   6 +
 .../tests/regression/test_copy_file_tmp.c     | 131 ++++++++++++++++++
 .../tests/regression/test_failed_install.c    |   4 +-
 5 files changed, 147 insertions(+), 3 deletions(-)
 create mode 100644 libsemanage/tests/regression/test_copy_file_tmp.c

diff --git a/libsemanage/src/semanage_store.c b/libsemanage/src/semanage_store.c
index 0e1c95cf6e83..a3819486d7ac 100644
--- a/libsemanage/src/semanage_store.c
+++ b/libsemanage/src/semanage_store.c
@@ -979,7 +979,13 @@ int semanage_copy_file(semanage_handle_t *sh, const char *src, const char *dst,
 	char buf[4192];
 	mode_t mask;
 
-	n = snprintf(tmp, PATH_MAX, "%s.tmp", dst);
+	/*
+	 * The copy is first written to a file next to dst.  Its name must not
+	 * be one that another file of that directory can have: the files in
+	 * modules/disabled are named after modules, "NAME.tmp" is the name
+	 * of a module, and '~' is a character that no module name has.
+	 */
+	n = snprintf(tmp, PATH_MAX, "%s~tmp", dst);
 	if (n < 0 || n >= PATH_MAX)
 		return -1;
 
diff --git a/libsemanage/tests/.gitignore b/libsemanage/tests/.gitignore
index 080ec9c8d866..57f46a7985e8 100644
--- a/libsemanage/tests/.gitignore
+++ b/libsemanage/tests/.gitignore
@@ -31,5 +31,6 @@ test-genhomedircon-default-root
 /test-genhomedircon-null-user
 /test-genhomedircon-member-name
 /test-genhomedircon-context
+/test-copy-file-tmp
 /test-hll-filter
 test-genhomedircon-conflict
diff --git a/libsemanage/tests/Makefile b/libsemanage/tests/Makefile
index f405ab001eff..57cf67e9bbae 100644
--- a/libsemanage/tests/Makefile
+++ b/libsemanage/tests/Makefile
@@ -52,6 +52,7 @@ clean distclean:
 	rm -f test-genhomedircon-null-user
 	rm -f test-genhomedircon-member-name
 	rm -f test-genhomedircon-context
+	rm -f test-copy-file-tmp
 	rm -f test-pending-user
 
 test: all test-genhomedircon-parent test-ro-store-policydb test-read-lock-release test-install-stale-disabled test-ro-store-clear test-genhomedircon-user-home test-genhomedircon-default-root test-pending-user test-genhomedircon-minuid test-genhomedircon-conflict
@@ -88,6 +89,7 @@ test: all test-genhomedircon-parent test-ro-store-policydb test-read-lock-releas
 	./test-genhomedircon-null-user
 	./test-genhomedircon-member-name
 	./test-genhomedircon-context
+	./test-copy-file-tmp
 	./test-hll-filter
 
 test-config-empty: regression/test_config_empty.c ../src/libsemanage.a
@@ -216,6 +218,10 @@ CONTEXT_WRAPS = sepol_context_check sepol_policydb_mls_enabled
 test-genhomedircon-context: regression/test_genhomedircon_context.c ../src/genhomedircon.c ../src/libsemanage.a
 	$(CC) $(CPPFLAGS) $(CFLAGS) $(LDFLAGS) -o $@ $< ../src/libsemanage.a $(addprefix -Wl$(COMMA)--wrap=,$(CONTEXT_WRAPS)) $(LDLIBS)
 
+test: test-copy-file-tmp
+test-copy-file-tmp: regression/test_copy_file_tmp.c ../src/libsemanage.a
+	$(CC) $(CPPFLAGS) $(CFLAGS) $(LDFLAGS) -o $@ $^ $(LDLIBS)
+
 test: test-refresh-cil-checksum
 test-refresh-cil-checksum: regression/test_refresh_cil_checksum.c ../src/libsemanage.a
 	$(CC) $(CPPFLAGS) $(CFLAGS) $(LDFLAGS) -o $@ $^ $(LDLIBS)
diff --git a/libsemanage/tests/regression/test_copy_file_tmp.c b/libsemanage/tests/regression/test_copy_file_tmp.c
new file mode 100644
index 000000000000..160f8b5a4e73
--- /dev/null
+++ b/libsemanage/tests/regression/test_copy_file_tmp.c
@@ -0,0 +1,131 @@
+/* SPDX-License-Identifier: CC0-1.0 */
+#define _GNU_SOURCE
+#undef NDEBUG
+#include <assert.h>
+#include <dirent.h>
+#include <limits.h>
+#include <stdio.h>
+#include <stdlib.h>
+#include <string.h>
+#include <sys/stat.h>
+#include <unistd.h>
+#include <semanage/semanage.h>
+#include "modules.h"
+#include "semanage_store.h"
+
+/*
+ * semanage_copy_file() writes to a temporary file next to its destination.
+ * When a directory of disabled module markers is copied, that temporary
+ * file must not be the marker of another module: copying "web" used to go
+ * through "web.tmp" and so removed the marker of a module of that name.
+ */
+
+static char dir[] = "/tmp/semanage-copy-file-XXXXXX";
+
+static void path_of(char *path, const char *sub, const char *name)
+{
+	int n = snprintf(path, PATH_MAX, "%s/%s/%s", dir, sub, name);
+	assert(n > 0 && n < PATH_MAX);
+}
+
+/* Create src/NAME, with NAME as its content. */
+static void create(const char *name)
+{
+	char path[PATH_MAX];
+	FILE *fp;
+
+	assert(semanage_module_validate_name(name) == 0);
+	path_of(path, "src", name);
+	fp = fopen(path, "w");
+	assert(fp);
+	assert(fputs(name, fp) >= 0);
+	assert(fclose(fp) == 0);
+}
+
+static void copy(semanage_handle_t *sh, const char *name)
+{
+	char src[PATH_MAX], dst[PATH_MAX];
+
+	path_of(src, "src", name);
+	path_of(dst, "dst", name);
+	assert(semanage_copy_file(sh, src, dst, S_IRUSR | S_IWUSR, false) == 0);
+}
+
+/* dst/NAME must exist and have the content of src/NAME. */
+static void check(const char *name)
+{
+	char path[PATH_MAX], buf[64];
+	FILE *fp;
+	size_t len;
+
+	path_of(path, "dst", name);
+	fp = fopen(path, "r");
+	assert(fp);
+	len = fread(buf, 1, sizeof(buf) - 1, fp);
+	assert(fclose(fp) == 0);
+	buf[len] = '\0';
+	assert(strcmp(buf, name) == 0);
+}
+
+static unsigned count(const char *sub)
+{
+	char path[PATH_MAX];
+	struct dirent *d;
+	unsigned n = 0;
+	DIR *dp;
+
+	path_of(path, sub, "");
+	dp = opendir(path);
+	assert(dp);
+	while ((d = readdir(dp)) != NULL) {
+		if (strcmp(d->d_name, ".") && strcmp(d->d_name, ".."))
+			n++;
+	}
+	assert(closedir(dp) == 0);
+	return n;
+}
+
+int main(void)
+{
+	/* In the order in which the directory is copied: the first pair has
+	 * NAME.tmp before NAME, the second one NAME before NAME.tmp. */
+	const char *names[] = { "web.tmp", "web", "app", "app.tmp" };
+	const size_t len = sizeof(names) / sizeof(names[0]);
+	semanage_handle_t *sh;
+	char path[PATH_MAX];
+	size_t i;
+
+	sh = semanage_handle_create();
+	assert(sh);
+	/* No warning about the owner of the copies when not run as root. */
+	semanage_msg_set_callback(sh, NULL, NULL);
+
+	assert(mkdtemp(dir));
+	path_of(path, "src", "");
+	assert(mkdir(path, S_IRWXU) == 0);
+	path_of(path, "dst", "");
+	assert(mkdir(path, S_IRWXU) == 0);
+
+	for (i = 0; i < len; i++)
+		create(names[i]);
+	for (i = 0; i < len; i++)
+		copy(sh, names[i]);
+
+	/* Every file is copied and no temporary file is left behind. */
+	for (i = 0; i < len; i++)
+		check(names[i]);
+	assert(count("dst") == len);
+	assert(count("src") == len);
+
+	/* Copying over existing files keeps all of them as well. */
+	for (i = 0; i < len; i++)
+		copy(sh, names[i]);
+	for (i = 0; i < len; i++)
+		check(names[i]);
+	assert(count("dst") == len);
+
+	assert(semanage_remove_directory(dir) == 0);
+	semanage_handle_destroy(sh);
+	printf("semanage_copy_file temporary names: %zu files passed.\n", len);
+	return 0;
+}
diff --git a/libsemanage/tests/regression/test_failed_install.c b/libsemanage/tests/regression/test_failed_install.c
index c97941f420c3..a381e0b9f132 100644
--- a/libsemanage/tests/regression/test_failed_install.c
+++ b/libsemanage/tests/regression/test_failed_install.c
@@ -449,7 +449,7 @@ static void test_failed_install(enum failure how)
 
 	/* The name that the copy of the last file is written to is taken. */
 	if (how == COPY)
-		assert(mkdir(INSTALLED "/seusers.tmp", 0700) == 0);
+		assert(mkdir(INSTALLED "/seusers~tmp", 0700) == 0);
 	else
 		write_file("load.sh.refuse", "\n");
 
@@ -461,7 +461,7 @@ static void test_failed_install(enum failure how)
 	assert(commit(sh) < 0);
 
 	if (how == COPY)
-		assert(rmdir(INSTALLED "/seusers.tmp") == 0);
+		assert(rmdir(INSTALLED "/seusers~tmp") == 0);
 	else
 		assert(unlink("load.sh.refuse") == 0);
 
-- 
2.56.1

