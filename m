Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.160.180
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798492059;
	b=PNvk5NcpEJTHxFjFus24lgOlV28VO9yAeXECYyAkJZ20mo/HcKnM/EKrJTHpHtn9IG3F
	 UNoj0BcekaEXX5wZWGETRByq5EGcw30TSuxruZeIgwSvrJmyv1ZslbhZ+Glh6t7sc9laV
	 7Dp/7Lm7qvWcL0zTCOESJlK7FtcYCxDpP1hOCTI7iEIKQSsbZu9mYy4dzkf7ylysrpYYp
	 0opp95VUa5cRjygPZSiUVG3WZIJOHlM2lrvWe4ok7S7u/lqnDNTyIXzMsHN0mQ0Nyag+O
	 tUexpKO9e6Vp5g/I5pDSMjHQS7Ium8+8PF035+/mUQhsXydAjlubtIL+pEm6lr0poSA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798492059;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=loZRO7iO2TZVZ9u+IYnTtoijNaPYKcioT2dG4QVhgnw=;
	b=R+kc04da/TDyB7mpA6dER5aEquRfgzyG1Ox2BVOeZyG0UMRnVyO9O2frYOuY7eXZq2wE
	 BnfFaSwE7f6moHJ8eQRATDSkHGnsr4V31GDOjEV7noG3L5+4dNIGoz4NhB+EzGVqo8vVV
	 18dlySRbW89IjV5rzrVR6M3RJmkqzWgk9tp5d1d8cJ2/vMZTR1nDKqeApv5jPRwIGHNm5
	 W8rJR/0ruxMFpc4+U95UEEMT70qdR2U6qsXRjpzOjclOQfQbBA21OArF+ZK4v9CXAsnvp
	 p3jVWdgvPNgp0AZ2XOjN13EhbR+z4dl74i8bhWZHdS+NIcaZY05IX9gJTdMsPYrYFug==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="Lu+y9G/q";
	arc=none smtp.remote-ip=209.85.160.180
Received: from mail-qt1-f180.google.com (mail-qt1-f180.google.com [209.85.160.180])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A05ED606A693
	for <selinux@vger.kernel.org>; Mon, 28 Dec 2026 21:07:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A05ED606A693
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Lu+y9G/q
Received: by mail-qt1-f180.google.com with SMTP id d75a77b69052e-5607159eb85so69103381cf.3
        for <selinux@vger.kernel.org>; Mon, 28 Dec 2026 13:07:38 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798492058; x=1799096858; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=loZRO7iO2TZVZ9u+IYnTtoijNaPYKcioT2dG4QVhgnw=;
        b=Lu+y9G/qb4UF/J5bKSN46lCbO/bXUN9+UO3oTOdKuPEIZ8wyXdltV14EtkGW9DkgPe
         tMENn+cqFKP55xoPf+P0QP5TYB5FgvvSeKmFDRfM6gjrKXWVzrHF7yoNTUB6tR4pWnQ7
         z24VywT7P0aUVjSWpeOo1z1ldhZHBk3uam6FqmG0e9GQpw3lX+JLlLirLKrVGWYMOr+3
         yeLwldXwvvkMvNJqDp+ywR8t0M9Pyn/6ilPMSTOYQpphTZpQ3d1cf1hFf2ZeM59xcc7P
         JwAsJHmjtvlnELrOSuKGFhRuhI31f9z8uif/y63Kdvh5FVIBssG4iHa13KOqyl0KkFsS
         bUaA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798492058; x=1799096858;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=loZRO7iO2TZVZ9u+IYnTtoijNaPYKcioT2dG4QVhgnw=;
        b=eqS4RAQfijYkH7TaY2DEyEE6pSjNM0z+AQUlZSKslWhbvrP2dBaf7CI/GRtXNJJ/9V
         l2qOYf/60+svJIbWX9Prpn+hk3tSSybjnZTIH0IvuFHlNBw0eOFMtTfE6RYiRC8fAtUB
         V3J88mXC8iYEmUe0Z+zb1OhcJb6tcbFfIbRNf04x9+W/7kFN0IQyYiYpr9KNrhtFXHhx
         XODGUCSGUHUJZ8g4NiDaMI4uPGEFoQkdNbf0ZRfhIjPB3YLXd4/nH6zVdYeDFhitlhQG
         BbjVBoYUcU5sjZteX4lnMJKFvIpKjDK4DRH+biAy3TCuMqe+6oB/jdB+dGiFki7Dntnw
         dl1g==
X-Gm-Message-State: AB4q+uEW7srhThIi+7OxIz6m3C/AJsxMi4SX6aObarlk6GQLhpM9KgOU
	BsY5vnX7P/8OyllAsnYCJN8o9TWgZ5VowOgodPTtf4hFX+pQNliE1Q7ns5aSgPRE
X-Gm-Gg: AZFdTZcSynRlbY++X6QtIywi+d6C5/odfpQAkhniMx24cKwJZcuKetY/LhwSnpBIwFJ
	mAVtynZrufdvFYVBKhvjtTSKhr5DQhbwgxSTAapDim8uh+GetGB3FvHxqKrOQdmaPtn1YT9q/Wh
	MI9qrwvfRWbtWKjAnfnUqL1Iq9cbyURGEoC3woP58TYSAFQKV1PLk4LSleStZ6ilEtmvi2dZv1S
	PZGXMzeYEHw0RtKpFIZaukVZQoRXYFxMfJVcK5/Ik4N8T9sE+dEDBThZeK03Cx3hrvh2yP/tQEt
	mpxjhCORewQ+eA0XFi33Tvwg65VIeXYXXn2upF+J8Hyi6GMQGaRwHr0Qt/F2WhxomwQY0Q6YOv6
	/JYTfuhmAsl8hIxkqmXmd1IPtkd4HdmlArvDAKMiwnu0brnvEPSSzHHvl3uSfmwiQQuQakCbFXb
	N6mz1LQy0grooX6wqpbeI+TMOIJTjzV4wGQjaIBgOG3qD7jTi79OBVT0OZPftd+PHEUkCWOkHYr
	x3vv/ReyxfNG5XAzcFuhZa9Zpv+XdaLl0OspHFXFVZwmzBooTCs4WuRzG2SpcFE097xpzrmwm/F
	ue/8nlVh+oPXua2ex4K+MWBkxqQL31Gz95501DWiEUV6ATgwBOa/5QKMRk8WrMzSMWEsZ+qyOoF
	FbaVe3/YJGgdWQKqr7Z+VLrJJNJ71AgxPpVYBhwEtehKGhMJ76H7BK9PD4KLsqRW5XEJPxZWSoD
	JG7HVC3IOy/ebyQ4Jfuu0gn/WyBqBfM8D/Zn09R5M6bked9mXLpaWCOfxDuBEHcKJx0oxgrXh4A
	djTBTH9NvO6//TGEQ==
X-Received: by 2002:a05:620a:46aa:b0:93f:1e3c:4a31 with SMTP id af79cd13be357-9562b5555c2mr4030923585a.61.1798492057546;
        Mon, 28 Dec 2026 13:07:37 -0800 (PST)
Received: from fedora (ec2-52-70-167-183.compute-1.amazonaws.com. [52.70.167.183])
        by smtp.gmail.com with ESMTPSA id af79cd13be357-951df9f7de6sm2206175685a.26.2026.12.28.13.07.37
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 28 Dec 2026 13:07:37 -0800 (PST)
From: Stephen Smalley <stephen.smalley.work@gmail.com>
To: selinux@vger.kernel.org
Cc: plautrba@redhat.com,
	omosnacek@gmail.com,
	jason@perfinion.com,
	jwcart2@gmail.com,
	cathy.hu@suse.com,
	Stephen Smalley <stephen.smalley.work@gmail.com>
Subject: [PATCH 047/423] libsemanage: do not block on the input of a module compiler
Date: Mon, 28 Dec 2026 15:59:58 -0500
Message-ID: <20261228210648.3758819-47-stephen.smalley.work@gmail.com>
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

semodule -i does not return when the compiler of a module writes its
output while it is still reading its input, and the module is larger
than the pipes hold.  It holds the transaction lock all the while.
The compiler waits for its output to be read, and libsemanage waits in
a write() to the compiler's input: poll() says that the pipe can be
written to, but a write of more than the pipe has room for sleeps
until all of it is written, and the output is not read in the
meantime.

Make the end of the input pipe that libsemanage writes to
non-blocking.  The loop already goes on after a short write and after
EAGAIN.  The end that the compiler reads from is not changed.

The pp compiler reads all of its input before it writes anything, and
is not affected.

Reference: ANT-2026-GVSQ63MN
Fixes: 1a3f981924eb ("libsemanage: semanage_pipe_data(): multiplex the compiler pipes")
Signed-off-by: Stephen Smalley <stephen.smalley.work@gmail.com>
---
 libsemanage/src/direct_api.c                  |   7 ++
 libsemanage/tests/.gitignore                  |   1 +
 libsemanage/tests/Makefile                    |   6 ++
 .../tests/regression/test_hll_filter.c        | 100 ++++++++++++++++++
 4 files changed, 114 insertions(+)
 create mode 100644 libsemanage/tests/regression/test_hll_filter.c

diff --git a/libsemanage/src/direct_api.c b/libsemanage/src/direct_api.c
index eae5fc75f337..7b0f4f09bef7 100644
--- a/libsemanage/src/direct_api.c
+++ b/libsemanage/src/direct_api.c
@@ -860,6 +860,13 @@ static int semanage_pipe_data(semanage_handle_t *sh, const char *path,
 		ERR(sh, "Unable to create pipe for input pipe.");
 		goto cleanup;
 	}
+	/* Our write end only; the compiler keeps a blocking stdin. A write()
+	 * that sleeps stops pump_pipes() from draining stdout and stderr. */
+	retval = fcntl(input_fd[PIPE_WRITE], F_SETFL, O_NONBLOCK);
+	if (retval == -1) {
+		ERR(sh, "Unable to make input pipe non-blocking.");
+		goto cleanup;
+	}
 	retval = pipe2(output_fd, O_CLOEXEC);
 	if (retval == -1) {
 		ERR(sh, "Unable to create pipe for output pipe.");
diff --git a/libsemanage/tests/.gitignore b/libsemanage/tests/.gitignore
index bc92d6a98066..e4286bfc3f4a 100644
--- a/libsemanage/tests/.gitignore
+++ b/libsemanage/tests/.gitignore
@@ -15,4 +15,5 @@ test-genhomedircon-user-home
 test-genhomedircon-default-root
 /test-pending-user
 /test-port-legacy-range
+/test-hll-filter
 test-genhomedircon-conflict
diff --git a/libsemanage/tests/Makefile b/libsemanage/tests/Makefile
index bef12b9fe30a..52db6b6831be 100644
--- a/libsemanage/tests/Makefile
+++ b/libsemanage/tests/Makefile
@@ -35,6 +35,7 @@ clean distclean:
 	rm -f test-ro-store-cil-cache
 	rm -f test-ro-store-records
 	rm -f test-port-legacy-range
+	rm -f test-hll-filter
 	rm -f test-pending-user
 
 test: all test-genhomedircon-parent test-ro-store-policydb test-read-lock-release test-install-stale-disabled test-ro-store-clear test-genhomedircon-user-home test-genhomedircon-default-root test-pending-user test-genhomedircon-conflict
@@ -55,6 +56,7 @@ test: all test-genhomedircon-parent test-ro-store-policydb test-read-lock-releas
 	./test-ro-store-cil-cache
 	./test-ro-store-records
 	./test-port-legacy-range
+	./test-hll-filter
 
 test-config-empty: regression/test_config_empty.c ../src/libsemanage.a
 	$(CC) $(CFLAGS) $(LDFLAGS) -o $@ $^ -Wl,--wrap=strdup $(LDLIBS)
@@ -117,3 +119,7 @@ test-python-module-buffer:
 test: test-port-legacy-range
 test-port-legacy-range: regression/test_port_legacy_range.c ../src/libsemanage.a
 	$(CC) $(CPPFLAGS) $(CFLAGS) $(LDFLAGS) -o $@ $^ $(LDLIBS)
+
+test: test-hll-filter
+test-hll-filter: regression/test_hll_filter.c ../src/libsemanage.a
+	$(CC) $(CPPFLAGS) $(CFLAGS) $(LDFLAGS) -o $@ $^ $(LDLIBS)
diff --git a/libsemanage/tests/regression/test_hll_filter.c b/libsemanage/tests/regression/test_hll_filter.c
new file mode 100644
index 000000000000..eb4e94c4db20
--- /dev/null
+++ b/libsemanage/tests/regression/test_hll_filter.c
@@ -0,0 +1,100 @@
+/* SPDX-License-Identifier: CC0-1.0 */
+#define _GNU_SOURCE
+#undef NDEBUG
+#include <assert.h>
+#include <ftw.h>
+#include <limits.h>
+#include <stdio.h>
+#include <stdlib.h>
+#include <string.h>
+#include <unistd.h>
+#include <sys/mman.h>
+#include <sys/stat.h>
+#include <semanage/semanage.h>
+
+/* Far more than the compiler's stdin and stdout pipes can buffer. */
+#define MODULE_SIZE (8 * 1024 * 1024)
+
+static char root[] = "/tmp/semanage-hll-filter-XXXXXX";
+
+/* @path below the test root. */
+static const char *in_root(const char *path)
+{
+	static char buf[PATH_MAX];
+
+	assert(snprintf(buf, sizeof(buf), "%s%s", root, path) <
+	       (int)sizeof(buf));
+	return buf;
+}
+
+static int remove_entry(const char *path,
+			__attribute__((unused)) const struct stat *sb,
+			__attribute__((unused)) int type,
+			__attribute__((unused)) struct FTW *ftw)
+{
+	return remove(path);
+}
+
+int main(void)
+{
+	static char module[MODULE_SIZE];
+	semanage_handle_t *sh;
+	semanage_module_key_t *key;
+	semanage_module_info_t *modinfo;
+	void *cil;
+	size_t i, cil_len;
+	FILE *fp;
+	int rc;
+
+	/* The pattern repeats every 23 bytes, which divides no pipe buffer
+	 * size: input that is dropped or sent twice changes the output. */
+	for (i = 0; i < MODULE_SIZE; i++)
+		module[i] = 'a' + i % 23;
+
+	/* Modules of the language "cat" are compiled by cat(1), which
+	 * starts writing its output long before it has read all input. */
+	assert(mkdtemp(root));
+	assert(mkdir(in_root("/etc"), 0700) == 0);
+	assert(mkdir(in_root("/etc/selinux"), 0700) == 0);
+	fp = fopen(in_root("/etc/selinux/semanage.conf"), "w");
+	assert(fp);
+	assert(fputs("compiler-directory = /bin\n", fp) >= 0);
+	assert(fputs("bzip-blocksize = 0\n", fp) >= 0);
+	assert(fclose(fp) == 0);
+
+	assert(semanage_set_root(root) == 0);
+	sh = semanage_handle_create();
+	assert(sh);
+	/* No warning about the owner of the store when not run as root. */
+	semanage_msg_set_callback(sh, NULL, NULL);
+	semanage_set_store_root(sh, "/store");
+	semanage_select_store(sh, "targeted", SEMANAGE_CON_DIRECT);
+	semanage_set_create_store(sh, 1);
+	assert(semanage_set_default_priority(sh, 100) == 0);
+	assert(semanage_connect(sh) >= 0);
+	rc = semanage_module_install(sh, module, MODULE_SIZE, "large", "cat");
+	assert(rc == 0);
+
+	assert(semanage_module_key_create(sh, &key) == 0);
+	assert(semanage_module_key_set_name(sh, key, "large") == 0);
+	assert(semanage_module_key_set_priority(sh, key, 100) == 0);
+
+	/* A deadlock with the compiler is ended by SIGALRM. */
+	alarm(30);
+	rc = semanage_module_extract(sh, key, 1, &cil, &cil_len, &modinfo);
+	alarm(0);
+	assert(rc == 0);
+	assert(cil_len == MODULE_SIZE);
+	assert(memcmp(cil, module, MODULE_SIZE) == 0);
+
+	assert(munmap(cil, cil_len) == 0);
+	semanage_module_info_destroy(sh, modinfo);
+	free(modinfo);
+	semanage_module_key_destroy(sh, key);
+	free(key);
+	assert(semanage_disconnect(sh) >= 0);
+	semanage_handle_destroy(sh);
+	assert(nftw(root, remove_entry, 16, FTW_DEPTH | FTW_PHYS) == 0);
+	printf("HLL compiler that writes while reading: passed.\n");
+	return 0;
+}
-- 
2.56.1

