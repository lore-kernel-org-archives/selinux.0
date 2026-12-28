Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.222.175
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798492152;
	b=2EovgrDFv7Wp1g5uHhIuL2MI8zCAiYRfKVi2vKVEY7i90M1yEh6Xykm3CBITOmJq+Hay
	 OzgGBFt5xtkz/Nwbh3XA6DM4R4UfDup/QZCBZBpQA6ANBxkjdW+IR7YWeIX63/kTrFoKR
	 OSV60bobbd1IMwyl70pLbTxKlN1FChq5LSRhdbW/8bpe0MSX5hAveqYaNByGrMZCR/jyP
	 /lkjAinMUnT7L2xW7TrJui7CP2UppECs0NUWCrYUBWQ0AQQredlo5Lw2lQJqu627lZWvO
	 lWBNm//kJLHdbNIMzqKPUQSI3bHfj5okViAY/S9GEBSi8jKqu74Xyom3BfnifJn3meg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798492152;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=qPgVgNze8uL5VBdmrCBF0mp6rpj7LUUgAMi27khKNwk=;
	b=5YevNT8uQEu8Nd8uq2W9kdNzoUTGWTWJkfX+1b+vfRmvEHb342DzDWKeJhYlV5EbwZ8J
	 aW8ltW7Is2dmSY3X+cHjASLRxRHfyec8Klaf4GOH2cEU+fxkg9PfUVyf47jk2qMNAsmwz
	 hyYiG/DnYsRwiLZqq3wFuYygA4QpEIQXRGDpceTUcM8pYB7r/cZ4KSonSn/ZzXnDDAXuJ
	 GKS6o2f0LzG5cS/Vty1mq2hzI5Lr6lANyNIF8SEUR1uEYMtn/pjmUb4JYr87/rK9igYdl
	 lnIDlW1pUx5x7NrqtEA1H7XrS5Cg3n/WozTp9EIIu22IQeJuW3CBEhqahE/JS7duZhA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=OsYZ411Q;
	arc=none smtp.remote-ip=209.85.222.175
Received: from mail-qk1-f175.google.com (mail-qk1-f175.google.com [209.85.222.175])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 82DB6606A68E
	for <selinux@vger.kernel.org>; Mon, 28 Dec 2026 21:09:12 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 82DB6606A68E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=OsYZ411Q
Received: by mail-qk1-f175.google.com with SMTP id af79cd13be357-95460a4e78cso689601485a.0
        for <selinux@vger.kernel.org>; Mon, 28 Dec 2026 13:09:12 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798492151; x=1799096951; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=qPgVgNze8uL5VBdmrCBF0mp6rpj7LUUgAMi27khKNwk=;
        b=OsYZ411QmYBvPJxI2UtNUhya80V1yx5Hbn8aggj068bDR2paThxAQxAdufT/Rb8ZL2
         zlm1y8gJgXGG2j89DArcaDIJNVcbuhWq60SOsAYPJrwtJ/0u8bi8/otq6dATkxpr2xHp
         RLBYk6Q1PR1Aum7Gvk66tZaGJ7s57AWKpjy/wohJtd7m3fACCRSTYtLADXoGmqgBuwB5
         OYzGrBMKEf1aj8ZDebAgOuNSgFuTnGHU5WjKG8oNJpndoZUpi0YmWXBikE+O3UkcDt4a
         WLi3NnV8/3D7KUf0JT3Z8oCMjsUUqjLhpaDc45mboWXOD5imr6ptjJxLMBqifiW+GICB
         j4JA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798492151; x=1799096951;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=qPgVgNze8uL5VBdmrCBF0mp6rpj7LUUgAMi27khKNwk=;
        b=Ibgk+/JpmrfeT3uVZCWgx1gzNNIqReVvZaeALd/hXlzqKSUziLOzJ7qp1HCHWuebUW
         9TCo1giiknfg90tVIYXJfHDQG3aq/SD0qCw/TKFHEeh6lzJRBXIhUouZBWpF/euRwtJP
         rz7iixfCeWGVaUl2/Xt00LYzjH6G+1b3W4INcR3WhZzVNvPHBv4CVpWCeDxZDe9uFaHT
         JbISpicnJXLkELpBJT6UPRFn+SApgG+U0l/MXpkWYzMqHrOe3Ql8x7RDgnnYJAO1rNW9
         Ia5MHYPyEOZ7biTxCY2QZRjCTzizh9ojD0/S0OyYoMUcPCQrkianQgpPDO4QQ/XGYmML
         L8/w==
X-Gm-Message-State: AB4q+uEcOuBrQuXw27ed2WEbe1Vn+BEEH+a0quUOzO1kAFNTEGlA5o2p
	662dmAzYpoXU4lJGxuLG5B4QOJmbFf77HCIZDVxTh7soI5yaAZ5It2chbVvCWzIg
X-Gm-Gg: AZFdTZeMgU2txutQOVmWN3w984mnQ16VUhAThYXEkHXA1dCId5WU7aQKKkomYheBNQP
	fOuwp8v2SmRcTBnqwXy/KEi2AU+VmcYn7sCCETnOveaEFLMldVnKC0moRUm5Npoos5nkH/WqCB0
	Ra3fjS+OEWMDqJfTySBgiAsG+XnpwButsCphcurTyXF+e9lmVGdIiZkLRjbzNHgsO8SsZintd6e
	JwcsE15n1cPbrQ9vTWORtXgJlbv3UunqL5sqGbn1PkqyiH5KTiVI5oY8B825l6UWl9pS8qrxBYw
	8x/9JtPgAX7m8q2s1H5oAHLPByOAcu6K/nKFCYaLo1DsF+N3k6yt1UBWIGb+FnP4G05pOKVYplz
	FILEIc+xXPUXW3fMB+AIhor/hZep2NCzZY5tKBA5pp1Iw1JH1w3rk0PSIcU6PlnMMX5azWkN/v5
	GMFia4382lchuRqjPVT4RZV4+hMZWkhyUMIksNOfjt/32ijBXvUUj8cPuAwGtcRZfGJuxEd9+6t
	SjDzY+aPhkL5TuCNZeAFlkqbxYCNlpV7I9DeHOgYothKBilY2Z4zHbMwzt2dphz8HmENyMlakLV
	GvR8c6w8f+lRBOWjYbK4mu72vT2o2p1Kvmq9NKr00LUXZ+pfkYOp/ft0z95EbB1/NHvkigoCwqJ
	oMpqBxb899vaWGHfNPultapFBAMKg5ae+m9ykhewZ1DOybBBDS6L0vhCA1ZLx2scp8UeZK3qXeM
	I89oF8lla2Yve/RD9bXpQv5mm6+HrmwcmtktTqzIhvw34ayaHtruaD8GBH1ypQiaJVytR5
X-Received: by 2002:a05:620a:2408:10b0:94a:d096:ffa2 with SMTP id af79cd13be357-9562c4d96d7mr2793393885a.64.1798492151332;
        Mon, 28 Dec 2026 13:09:11 -0800 (PST)
Received: from fedora (ec2-52-70-167-183.compute-1.amazonaws.com. [52.70.167.183])
        by smtp.gmail.com with ESMTPSA id af79cd13be357-951df9f7de6sm2206175685a.26.2026.12.28.13.09.10
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 28 Dec 2026 13:09:11 -0800 (PST)
From: Stephen Smalley <stephen.smalley.work@gmail.com>
To: selinux@vger.kernel.org
Cc: plautrba@redhat.com,
	omosnacek@gmail.com,
	jason@perfinion.com,
	jwcart2@gmail.com,
	cathy.hu@suse.com,
	Stephen Smalley <stephen.smalley.work@gmail.com>
Subject: [PATCH 204/423] libselinux: selinux_raw_context_to_color(): fail when there is no mcstransd
Date: Mon, 28 Dec 2026 16:02:35 -0500
Message-ID: <20261228210648.3758819-204-stephen.smalley.work@gmail.com>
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

When mcstransd is not running, selinux_raw_context_to_color() returns
0 and gives a copy of the context as the color string.
selinux_raw_context_to_color(3) says that it returns -1 with errno set
to ENOENT then.  A caller that checks the result as documented, as
"secon --color" does, goes on to read a context as a list of colors.

The branch for a system without the daemon was written as for the two
translation functions, where the context itself is the right answer.

Set *transp to NULL and errno to ENOENT and return -1.  The Python
binding raises OSError for it, as for the other failures.

Reference: ANT-2026-YBG9BLJ0
Fixes: a03f006d7e02 ("libselinux: setrans_client: minimize overhead when mcstransd is not present.")
Signed-off-by: Stephen Smalley <stephen.smalley.work@gmail.com>
---
 libselinux/src/setrans_client.c              |   6 +-
 libselinux/tests/.gitignore                  |   1 +
 libselinux/tests/Makefile                    |   6 +
 libselinux/tests/test_raw_context_to_color.c | 168 +++++++++++++++++++
 4 files changed, 179 insertions(+), 2 deletions(-)
 create mode 100644 libselinux/tests/test_raw_context_to_color.c

diff --git a/libselinux/src/setrans_client.c b/libselinux/src/setrans_client.c
index 46cbde79858a..129d545448b4 100644
--- a/libselinux/src/setrans_client.c
+++ b/libselinux/src/setrans_client.c
@@ -416,9 +416,11 @@ int selinux_raw_context_to_color(const char *raw, char **transp)
 	__selinux_once(once, init_context_translations);
 	init_thread_destructor();
 
+	/* A raw context is not a color string: fail without mcstransd. */
 	if (!has_setrans) {
-		*transp = strdup(raw);
-		goto out;
+		*transp = NULL;
+		errno = ENOENT;
+		return -1;
 	}
 
 	if (prev_r2c_raw && strcmp(prev_r2c_raw, raw) == 0) {
diff --git a/libselinux/tests/.gitignore b/libselinux/tests/.gitignore
index 6b479f7292e9..700fa204d712 100644
--- a/libselinux/tests/.gitignore
+++ b/libselinux/tests/.gitignore
@@ -42,6 +42,7 @@ test-restorecon-digest
 /test-restorecon-relabeled
 /test-literal-duplicates
 /test-avc-netlink-handover
+/test-raw-context-to-color
 /test-digest-none
 /test-digest-rule-order
 /test-restorecon-alt-rootpath
diff --git a/libselinux/tests/Makefile b/libselinux/tests/Makefile
index ade435f72e59..5a859fd19196 100644
--- a/libselinux/tests/Makefile
+++ b/libselinux/tests/Makefile
@@ -72,6 +72,7 @@ test: test-restorecon-digest test-restorecon-errors test-restorecon-errno test-r
 	./test-restorecon-relabeled
 	./test-literal-duplicates ../utils/sefcontext_compile
 	./test-avc-netlink-handover
+	./test-raw-context-to-color
 	./test-digest-none
 	./test-digest-rule-order
 	./test-restorecon-alt-rootpath
@@ -124,6 +125,7 @@ clean:
 	rm -f test-literal-duplicates
 	rm -f test-avc-netlink-handover
 	rm -f test-digest-none
+	rm -f test-raw-context-to-color
 	rm -f test-digest-rule-order
 	rm -f test-restorecon-alt-rootpath
 	rm -f test-restorecon-foreign-proc
@@ -270,6 +272,10 @@ test-digest-rule-order: test_digest_rule_order.c ../src/libselinux.a
 
 ALT_ROOTPATH_WRAPS = $(ERROR_WRAPS) getxattr fgetxattr fsetxattr fremovexattr statfs statfs64 fstatfs fstatfs64
 test: test-restorecon-alt-rootpath
+
+test: test-raw-context-to-color
+test-raw-context-to-color: test_raw_context_to_color.c ../src/libselinux.a
+	$(CC) $(CPPFLAGS) $(CFLAGS) $(LDFLAGS) -o $@ $^ -Wl,--wrap=access,--wrap=connect $(PCRE_LDLIBS) -ldl -pthread
 test-restorecon-alt-rootpath: test_restorecon_alt_rootpath.c ../src/libselinux.a
 	$(CC) $(CPPFLAGS) $(CFLAGS) $(LDFLAGS) -o $@ $^ $(addprefix -Wl$(COMMA)--wrap=,$(ALT_ROOTPATH_WRAPS)) $(PCRE_LDLIBS) -ldl -pthread
 
diff --git a/libselinux/tests/test_raw_context_to_color.c b/libselinux/tests/test_raw_context_to_color.c
new file mode 100644
index 000000000000..00e918079826
--- /dev/null
+++ b/libselinux/tests/test_raw_context_to_color.c
@@ -0,0 +1,168 @@
+/* SPDX-License-Identifier: CC0-1.0 */
+#define _GNU_SOURCE
+#undef NDEBUG
+#include <assert.h>
+#include <errno.h>
+#include <stdbool.h>
+#include <stdint.h>
+#include <stdio.h>
+#include <stdlib.h>
+#include <string.h>
+#include <sys/socket.h>
+#include <sys/un.h>
+#include <sys/wait.h>
+#include <unistd.h>
+#include <selinux/selinux.h>
+#include "setrans_internal.h"
+
+#define RAW "system_u:object_r:etc_t:s0"
+#define OTHER "system_u:object_r:usr_t:s0"
+#define COLORS "#000000 #ffffff #000000 #ffffff #d2b48c #ffa500 #000000 #008000"
+
+static bool daemon_present;
+static struct sockaddr_un daemon_addr;
+static unsigned connects;
+
+int __real_access(const char *path, int mode);
+int __real_connect(int fd, const struct sockaddr *addr, socklen_t len);
+
+int __wrap_access(const char *path, int mode);
+int __wrap_connect(int fd, const struct sockaddr *addr, socklen_t len);
+
+/* Decide what libselinux finds when it first looks for the mcstransd socket. */
+int __wrap_access(const char *path, int mode)
+{
+	if (strcmp(path, SETRANS_UNIX_SOCKET) != 0)
+		return __real_access(path, mode);
+	if (daemon_present)
+		return 0;
+	errno = ENOENT;
+	return -1;
+}
+
+/* Never talk to a real mcstransd: every connection goes to the stand-in. */
+int __wrap_connect(int fd, const struct sockaddr *addr, socklen_t len)
+{
+	(void)addr;
+	(void)len;
+	connects++;
+	return __real_connect(fd, (const struct sockaddr *)&daemon_addr,
+			      sizeof(daemon_addr));
+}
+
+/* Answer one request with COLORS, as mcstransd does for a known context. */
+static void serve_colors(int listener)
+{
+	uint32_t request[3];
+	uint32_t reply[3] = { RAW_CONTEXT_TO_COLOR, sizeof(COLORS), 0 };
+	char data[sizeof(RAW) + 1];
+	int fd = accept(listener, NULL, NULL);
+
+	assert(fd >= 0);
+	assert(recv(fd, request, sizeof(request), MSG_WAITALL) ==
+	       (ssize_t)sizeof(request));
+	assert(request[0] == RAW_CONTEXT_TO_COLOR);
+	assert(request[1] == sizeof(RAW) && request[2] == 1);
+	assert(recv(fd, data, sizeof(data), MSG_WAITALL) ==
+	       (ssize_t)sizeof(data));
+	assert(memcmp(data, RAW, sizeof(RAW)) == 0);
+	assert(write(fd, reply, sizeof(reply)) == (ssize_t)sizeof(reply));
+	assert(write(fd, COLORS, sizeof(COLORS)) == (ssize_t)sizeof(COLORS));
+	close(fd);
+}
+
+static void without_daemon(void)
+{
+	char stale[] = "stale";
+	char *out = stale;
+
+	/* The first call finds no socket: this is not a success. */
+	errno = 0;
+	assert(selinux_raw_context_to_color(RAW, &out) == -1);
+	assert(errno == ENOENT);
+	assert(!out);
+
+	/* Later calls skip the socket check and must still set errno. */
+	out = stale;
+	errno = 0;
+	assert(selinux_raw_context_to_color(RAW, &out) == -1);
+	assert(errno == ENOENT);
+	assert(!out);
+
+	/* Translation has a meaningful fallback, the context itself. */
+	assert(selinux_raw_to_trans_context(RAW, &out) == 0);
+	assert(out && strcmp(out, RAW) == 0);
+	free(out);
+	assert(selinux_trans_to_raw_context(RAW, &out) == 0);
+	assert(out && strcmp(out, RAW) == 0);
+	free(out);
+
+	/* None of this may cost a connection attempt. */
+	assert(connects == 0);
+}
+
+static void with_daemon(void)
+{
+	char dir[] = "/tmp/test-raw-context-to-color-XXXXXX";
+	char *out = NULL;
+	int listener, status;
+	pid_t pid;
+
+	assert(mkdtemp(dir));
+	daemon_addr.sun_family = AF_UNIX;
+	snprintf(daemon_addr.sun_path, sizeof(daemon_addr.sun_path), "%s/s",
+		 dir);
+	listener = socket(AF_UNIX, SOCK_STREAM, 0);
+	assert(listener >= 0);
+	assert(bind(listener, (const struct sockaddr *)&daemon_addr,
+		    sizeof(daemon_addr)) == 0);
+	assert(listen(listener, 1) == 0);
+	pid = fork();
+	assert(pid >= 0);
+	if (pid == 0) {
+		serve_colors(listener);
+		_exit(0);
+	}
+	close(listener);
+	daemon_present = true;
+
+	/* Asked once, then answered from the per-thread cache. */
+	for (unsigned i = 0; i < 2; i++) {
+		assert(selinux_raw_context_to_color(RAW, &out) == 0);
+		assert(out && strcmp(out, COLORS) == 0);
+		free(out);
+	}
+	assert(connects == 1);
+
+	/* A daemon that went away is reported like one that never ran. */
+	assert(waitpid(pid, &status, 0) == pid);
+	assert(WIFEXITED(status) && WEXITSTATUS(status) == 0);
+	assert(unlink(daemon_addr.sun_path) == 0);
+	assert(rmdir(dir) == 0);
+	assert(selinux_raw_context_to_color(OTHER, &out) == -1);
+	assert(!out);
+	assert(connects == 2);
+}
+
+/* libselinux looks for the socket once per process: one process per case. */
+static void run(void (*scenario)(void))
+{
+	int status;
+	pid_t pid = fork();
+
+	assert(pid >= 0);
+	if (pid == 0) {
+		scenario();
+		_exit(0);
+	}
+	assert(waitpid(pid, &status, 0) == pid);
+	assert(WIFEXITED(status) && WEXITSTATUS(status) == 0);
+}
+
+int main(void)
+{
+	run(without_daemon);
+	run(with_daemon);
+	puts("raw context to color: absent and present mcstransd cases passed");
+	return 0;
+}
-- 
2.56.1

