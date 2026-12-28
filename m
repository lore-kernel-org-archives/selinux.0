Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.222.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798492087;
	b=18vl4vtS+9Y/vu1/4yyhkLNn51Jt4zVd7u0qWvECsbt/DzlPKBE0A6sZgWWOqjL3zDYa
	 DQ1U/hfVanaLnetig8x/qGaVTYL2sdunfkgMKpKQtEz7SuTzirbIzDkIJQglTVKwzXFn9
	 vUOICJP9agvoHrJvwHha8l4dxSu+eaQJGVF+i1Zh6MfvRncWhVjBhlLB8bN9ydWFD84eh
	 xoiPu2io9qODRZ24+fM60N6zusLlHpz5eqerMm2F8fnKIHO8WNvWZLXlZnBXaxmBiUc49
	 9MHu5wORUIfjhDWyYr1Us/Y/sWsH4wFSOO2RU5ihN7dv9G6xIz2oR5MUoIdVb5QKZdw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798492087;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=htoninLqG3wW3Ojb5XM8gA1/vI8aHndR/7WGL/D/byY=;
	b=gfy13P14vyibVc8i7Ulj6L6oovgKCP3Omoh0NllGKrtJyn4Y1dfu2qqPsmo1Uw+atkZU
	 G7G1s5/IORHThNXqZiHMDNXT7M6rdA+px+IrIjMsxG6lTAMFK5xfye+cnrZTPYPw5eOLk
	 1asABg+ZpkJGgcEFTGLoutQjZB1MAQQ0XYQP47r3lI/mBiHfBbCgylMsyBsyQWbw17Uqv
	 5GI7llWo27rC6oouqdR97UIDl+lD7S7gv44TcUNjHl796LDECemwtMFoe9Ou2ADR+i+SE
	 iEPzQ9PHK1D2ZO02uAWSDjBWcRQHHHO+XaiFBEX580alIdrQd43xYoqvvxXiLWKROYQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=w8+CYy2l;
	arc=none smtp.remote-ip=209.85.222.172
Received: from mail-qk1-f172.google.com (mail-qk1-f172.google.com [209.85.222.172])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CD7E4606A69C
	for <selinux@vger.kernel.org>; Mon, 28 Dec 2026 21:08:06 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CD7E4606A69C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=w8+CYy2l
Received: by mail-qk1-f172.google.com with SMTP id af79cd13be357-954596b8e8cso609910585a.0
        for <selinux@vger.kernel.org>; Mon, 28 Dec 2026 13:08:06 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798492086; x=1799096886; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=htoninLqG3wW3Ojb5XM8gA1/vI8aHndR/7WGL/D/byY=;
        b=w8+CYy2lUOhynpU+xI7km9lHMm/+sAb8Q8P2oN8ebKJxlTrE1G7/i+A5vVZmSy+QfL
         X3EM0aoDhy+CGHngDbYyKSKydBbxTAPPwGRl+C11syyRvMKA7axQkSSZ0/MGPFDwCc0B
         mK89jYiK50XoaQUHDPq4f+52eZjp01IXWFmzqWjgUhRw3wAwy/RXu3pt1MKJ2i5upyRw
         TMgPPinaanM5481AF0aK3B2MfNe3FZIh1brqI+0ABLiReaJBax1BX+xMbj+TgLLsAanx
         9L9T/5/YZytDsYMmsYWVyjyGh+vXn2UpgxSacpXSy3KzSTXA29avmr+1JvgLA2IZfPcm
         x01g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798492086; x=1799096886;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=htoninLqG3wW3Ojb5XM8gA1/vI8aHndR/7WGL/D/byY=;
        b=0BtB9ByMKARgFyGDvW6ChHQNV7Ozhl74GZwYLBDJKCf9YkGhd5s0PQZbIt+WLf1RRv
         Cf+wUUIQJtl1s093ftPPHThNgp4xDGD1KVoYyW0WgJIYziUEJ25BN9RJgIK5oFeFUxos
         5gbviOp2FEtMwlO6nC7Qg7kCZTjWqXLpZl9uatWE6H+JNCraemd89pODEK0JIE6C1TZ8
         Nul2tZDsyafVYG4zxkvNhtE79WI2DC7a40xG+GRM3YM7cGK3TdoEna4xUKEtY1QcUQm1
         rbvi0aQxq8Ql5HPS2jG+iv5dkI9/fVMquMdX42fbOLLh0JF98GAQbhWmGp09Yct38sr8
         o3xQ==
X-Gm-Message-State: AB4q+uHf5PEjkYZQFqX+/5O1UuwJk/ObWmm6Rm1GYr0T6grj+TaFrdmf
	wQ+ZwT5yVqrO7lAnliLdnVl5AtnO69lCkGH64o5fmjn/LSqafIVDMwgY8Pznjvtx
X-Gm-Gg: AZFdTZdKq5Imsi2xaXoNKJBVC1trPkwZiGIwdQp595RgodmaK3xrvoms/aaSejcSulR
	za7rFwVEB7McXHkLj/iSGfadvg4v1utOlVOLbQMb1J9ZM6ytPGwGNZWM5rzrtTr98ebsMGIJzAQ
	gp3c91Rq9iIE2y14ayLXe8da+bAmHKCenC/L1nTrb68DNSiQTmi7qYxZj5TmLIrLa15MFncXZ7x
	L/TwFCqtjyyqG8xXGtGdLb/fVWkhdHLSLHZm1MKcesgcMRweaqdvNya8wcyYLvUgU5zeAGKNGR8
	BjIKNoHjbu5QJBW16kk7lI9TnuA453QF2oT8+OageQLAEamY+3rOXPAwgp9RctvAsqFwEnH/FO/
	nZnJPeYBCrC4mKbsWtYZEUYM5KYBN5uPTmR8QUdwKFnklrMR6NiCnm0Bak6IXR/miG7aBMPhhKW
	victuXd5J7/gKsgALdy5vdEE34yVJfyKJlJhGYKXrf8+n1lkpKB3K9ujmGPM/9DtRdvSXyp3kdR
	xeLFsaBut6IMbXrRSWy3EjRpq7jmt+Wq47O8tYjn6aef1e7ISkD9yh8U8L2hfKx614dJArXy+XS
	+Hap5N3e8u2lXwYF9j3Zu8NCLeV5tXxHK/aGr9ZOePHGaNVPcfAHhn83tv2kXEo+fCuN3WGV/G2
	nSWJz40+hsD1DbO58kUBLuAgCLLsHiTCWIuPoW8YBs1sYTsgY6Wu6ZuS6WVLyA3U5N7z8CIQNbX
	6GD4rT9nDiVz6dfs1QaBGVsYOItDVCjMgvrvZgRta8jsJAiaA0Lyr4wrjGuEuKox9nujhDVA==
X-Received: by 2002:a05:620a:1991:b0:94e:c429:1f16 with SMTP id af79cd13be357-9562cca67efmr3767528685a.61.1798492085668;
        Mon, 28 Dec 2026 13:08:05 -0800 (PST)
Received: from fedora (ec2-52-70-167-183.compute-1.amazonaws.com. [52.70.167.183])
        by smtp.gmail.com with ESMTPSA id af79cd13be357-951df9f7de6sm2206175685a.26.2026.12.28.13.08.05
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 28 Dec 2026 13:08:05 -0800 (PST)
From: Stephen Smalley <stephen.smalley.work@gmail.com>
To: selinux@vger.kernel.org
Cc: plautrba@redhat.com,
	omosnacek@gmail.com,
	jason@perfinion.com,
	jwcart2@gmail.com,
	cathy.hu@suse.com,
	Stephen Smalley <stephen.smalley.work@gmail.com>
Subject: [PATCH 095/423] libselinux: do not free the entries of a label file that were not read
Date: Mon, 28 Dec 2026 16:00:46 -0500
Message-ID: <20261228210648.3758819-95-stephen.smalley.work@gmail.com>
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

The Android, media and X label backends count the entries of their
file in a first pass and allocate the array for them afterwards.  When
selabel_open() fails between the two, the close handler of the backend
walks as many entries as were counted in an array that does not exist,
and the program ends with a segmentation fault instead of getting NULL
from selabel_open().

For the Android property and service backends, which are built with
LABEL_BACKEND_ANDROID=y or ANDROID_HOST=y, a line without a context,
or with a key that is not valid UTF-8, after a valid line is enough:

    key0 system_u:object_r:test_t:s0
    key

The media and X backends skip such lines and are only affected when
the array cannot be allocated.

The close handlers run for a handle that was not set up completely
since the commit below.  Have each of the three only walk the entries
when the array was allocated.

Reference: ANT-2026-9VDWRASD
Fixes: 5876aca0484f ("libselinux: free data on selabel open failure")
Signed-off-by: Stephen Smalley <stephen.smalley.work@gmail.com>
---
 libselinux/src/label_backends_android.c    |   2 +-
 libselinux/src/label_media.c               |   2 +-
 libselinux/src/label_x.c                   |   2 +-
 libselinux/tests/.gitignore                |   1 +
 libselinux/tests/Makefile                  |   6 ++
 libselinux/tests/test_label_init_failure.c | 118 +++++++++++++++++++++
 6 files changed, 128 insertions(+), 3 deletions(-)
 create mode 100644 libselinux/tests/test_label_init_failure.c

diff --git a/libselinux/src/label_backends_android.c b/libselinux/src/label_backends_android.c
index 3c3f5d3af6b9..9e4b01b1c584 100644
--- a/libselinux/src/label_backends_android.c
+++ b/libselinux/src/label_backends_android.c
@@ -264,7 +264,7 @@ static void closef(struct selabel_handle *rec)
 	if (!data)
 		return;
 
-	for (i = 0; i < data->nspec; i++) {
+	for (i = 0; data->spec_arr && i < data->nspec; i++) {
 		spec = &data->spec_arr[i];
 		free(spec->property_key);
 		free(spec->lr.ctx_raw);
diff --git a/libselinux/src/label_media.c b/libselinux/src/label_media.c
index 9ac905622314..1099ee6bb86c 100644
--- a/libselinux/src/label_media.c
+++ b/libselinux/src/label_media.c
@@ -181,7 +181,7 @@ static void close(struct selabel_handle *rec)
 
 	spec_arr = data->spec_arr;
 
-	for (i = 0; i < data->nspec; i++) {
+	for (i = 0; spec_arr && i < data->nspec; i++) {
 		spec = &spec_arr[i];
 		free(spec->key);
 		free(spec->lr.ctx_raw);
diff --git a/libselinux/src/label_x.c b/libselinux/src/label_x.c
index 8028097a93f2..cef5a5d4ea5b 100644
--- a/libselinux/src/label_x.c
+++ b/libselinux/src/label_x.c
@@ -211,7 +211,7 @@ static void close(struct selabel_handle *rec)
 
 	spec_arr = data->spec_arr;
 
-	for (i = 0; i < data->nspec; i++) {
+	for (i = 0; spec_arr && i < data->nspec; i++) {
 		spec = &spec_arr[i];
 		free(spec->key);
 		free(spec->lr.ctx_raw);
diff --git a/libselinux/tests/.gitignore b/libselinux/tests/.gitignore
index f5b4e8bc7b5c..3e9496d4aed0 100644
--- a/libselinux/tests/.gitignore
+++ b/libselinux/tests/.gitignore
@@ -44,4 +44,5 @@ test-restorecon-digest
 /test-digest-none
 /test-digest-rule-order
 /test-restorecon-foreign-proc
+/test-label-init-failure
 /test-compare-order
diff --git a/libselinux/tests/Makefile b/libselinux/tests/Makefile
index eb7132b75219..4f847341e3be 100644
--- a/libselinux/tests/Makefile
+++ b/libselinux/tests/Makefile
@@ -74,6 +74,7 @@ test: test-restorecon-digest test-restorecon-errors test-restorecon-errno test-r
 	./test-digest-none
 	./test-digest-rule-order
 	./test-restorecon-foreign-proc
+	./test-label-init-failure
 	./test-compare-order ../utils/sefcontext_compile
 
 clean:
@@ -113,6 +114,7 @@ clean:
 	rm -f test-digest-rule-order
 	rm -f test-restorecon-foreign-proc
 	rm -f test-compare-order
+	rm -f test-label-init-failure
 
 test-restorecon-exclude: test_restorecon_exclude.c ../src/libselinux.a
 	$(CC) $(CPPFLAGS) $(CFLAGS) $(LDFLAGS) -o $@ $^ $(addprefix -Wl$(COMMA)--wrap=,$(EXCLUDE_WRAPS)) $(PCRE_LDLIBS) -ldl -pthread
@@ -245,6 +247,10 @@ test: test-digest-rule-order
 test-digest-rule-order: test_digest_rule_order.c ../src/libselinux.a
 	$(CC) $(CPPFLAGS) $(CFLAGS) $(LDFLAGS) -o $@ $^ $(PCRE_LDLIBS) -ldl -pthread
 
+test: test-label-init-failure
+test-label-init-failure: test_label_init_failure.c android-label.o android-backend.o ../src/libselinux.a
+	$(CC) $(CPPFLAGS) $(CFLAGS) $(LDFLAGS) -o $@ $^ -Wl,--wrap=calloc $(PCRE_LDLIBS) -ldl -pthread
+
 test: test-restorecon-foreign-proc
 test-restorecon-foreign-proc: test_restorecon_foreign_proc.c ../src/libselinux.a
 	$(CC) $(CPPFLAGS) $(CFLAGS) $(LDFLAGS) -o $@ $^ $(addprefix -Wl$(COMMA)--wrap=,$(ERROR_WRAPS) statfs statfs64) $(PCRE_LDLIBS) -ldl -pthread
diff --git a/libselinux/tests/test_label_init_failure.c b/libselinux/tests/test_label_init_failure.c
new file mode 100644
index 000000000000..9a8283b20ce9
--- /dev/null
+++ b/libselinux/tests/test_label_init_failure.c
@@ -0,0 +1,118 @@
+/* SPDX-License-Identifier: CC0-1.0 */
+/*
+ * The Android, media and X backends go over their specification file twice:
+ * the first pass only counts the entries, and the array they are stored in
+ * is allocated once that pass is done. When something goes wrong between
+ * the counting and the allocation, selabel_open() must return NULL with
+ * errno set.
+ */
+#define _GNU_SOURCE
+#undef NDEBUG
+#include <assert.h>
+#include <errno.h>
+#include <stdbool.h>
+#include <stdio.h>
+#include <stdlib.h>
+#include <unistd.h>
+#include <selinux/label.h>
+#include <selinux/selinux.h>
+
+#define NSPEC 5
+
+static char path[256];
+static bool fail_array;
+static unsigned int faults, cases;
+
+void *__real_calloc(size_t n, size_t size);
+void *__wrap_calloc(size_t n, size_t size);
+void *__wrap_calloc(size_t n, size_t size)
+{
+	/* Only the specification array is requested with NSPEC members. */
+	if (fail_array && n == NSPEC) {
+		faults++;
+		errno = ENOMEM;
+		return NULL;
+	}
+	return __real_calloc(n, size);
+}
+
+static int quiet_log(int type, const char *fmt, ...)
+{
+	(void)type;
+	(void)fmt;
+	return 0;
+}
+
+/* Create the file with count valid entries and text appended to them. */
+static void write_specs(const char *prefix, unsigned int count,
+			const char *text)
+{
+	FILE *fp = fopen(path, "we");
+	unsigned int i;
+
+	assert(fp);
+	for (i = 0; i < count; i++)
+		assert(fprintf(fp, "%skey%u system_u:object_r:test_t:s0\n",
+			       prefix, i) > 0);
+	assert(fputs(text, fp) >= 0 && fclose(fp) == 0);
+}
+
+static struct selabel_handle *open_specs(unsigned int backend)
+{
+	struct selinux_opt opt = { SELABEL_OPT_PATH, path };
+
+	cases++;
+	errno = 0;
+	return selabel_open(backend, &opt, 1);
+}
+
+/* One valid entry has been counted when the backend rejects the line. */
+static void check_rejected(unsigned int backend, const char *line)
+{
+	write_specs("", 1, line);
+	assert(!open_specs(backend) && errno == EINVAL);
+}
+
+/* NSPEC entries have been counted when the array cannot be allocated. */
+static void check_array_oom(unsigned int backend, const char *prefix)
+{
+	struct selabel_handle *handle;
+
+	write_specs(prefix, NSPEC, "");
+	faults = 0;
+	fail_array = true;
+	handle = open_specs(backend);
+	fail_array = false;
+	assert(!handle && errno == ENOMEM && faults == 1);
+
+	/* With memory available the very same file has to load. */
+	handle = open_specs(backend);
+	assert(handle);
+	selabel_close(handle);
+}
+
+int main(void)
+{
+	char dir[] = "/tmp/selinux-label-init-failure-XXXXXX";
+	union selinux_callback cb = { .func_log = quiet_log };
+	unsigned int backend;
+
+	selinux_set_callback(SELINUX_CB_LOG, cb);
+	assert(mkdtemp(dir));
+	snprintf(path, sizeof(path), "%s/contexts", dir);
+
+	for (backend = SELABEL_CTX_ANDROID_PROP;
+	     backend <= SELABEL_CTX_ANDROID_SERVICE; backend++) {
+		/* an entry that lacks its context */
+		check_rejected(backend, "key\n");
+		/* an entry whose key is not UTF-8 */
+		check_rejected(backend, "\xff system_u:object_r:test_t:s0\n");
+		check_array_oom(backend, "");
+	}
+	check_array_oom(SELABEL_CTX_MEDIA, "");
+	check_array_oom(SELABEL_CTX_X, "property ");
+
+	assert(unlink(path) == 0 && rmdir(dir) == 0);
+	printf("label-init-failure: %u cases passed\n", cases);
+	return 0;
+}
-- 
2.56.1

