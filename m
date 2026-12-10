Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.160.169
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796933606;
	b=LcGLIkTqSZEebU5U5mR1x/qhFQKy5XO4ujRm33XWzHBQXVA2slFhPnPvFNBNgRV9cgTK
	 lQaU8IVx/V/ZFeqUNZxFJWf9mnavqiCwRab1u+dfbvj8HtQSSMi/c1oAWOO97xGwAHb85
	 7jg7b/+Tc+rE5bwxYWgKNUY1yushbziqOw5i862Lp2YsjibEjAurEA4poPzdLFfjGxJHz
	 5/8nHw93NldMtMipFWhibZAGk+AQGOUqhF/PkMtywX0qBjldFNXP7Ng25qNGjXp6mfkrt
	 ZGAer0vT5v64Pp1n/6sWh7P7mNtFyEQJsQjvZsqQtGRJZmG9qqhTozJGLOrPWLWRJ2A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796933606;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=aELL650WYaEsx7Fv/uSk9KuJE5rdZ/GFPjos1e6twoY=;
	b=YsZoM1ag8LsYFOnpHJP15xsOByphcWI4z16V46zEH7LzfU6ZJQw/f0lWbRS7AUCyENXD
	 +4GzjEcGR9QxzjE0r2Ht93/K2DrPaLUvWQIU8BIojPc0absDaIFQ6Ue+t+ox44kHd448T
	 dHVpQ0n3rX5OVcEZcju+hppoioeIhQcT5ce+eeosALc6HlhNzBJmrwklTWplA6BE81NKy
	 dG1gellmrbGmZdPGTl/rhCcrez45n718URonl4IACZSoRrxHIjhHQxHDmqpWDka+FBAdt
	 cVXiPgXNAWzzy26LQhXY4DFoVNf5UPBzFRufD7QO2+kzvWYxS2HYjbvI8Rx4XazaMdQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=mxhYX6Dl;
	arc=none smtp.remote-ip=209.85.160.169
Received: from mail-qt1-f169.google.com (mail-qt1-f169.google.com [209.85.160.169])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BE200606A31A
	for <selinux@vger.kernel.org>; Thu, 10 Dec 2026 20:13:25 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BE200606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=mxhYX6Dl
Received: by mail-qt1-f169.google.com with SMTP id d75a77b69052e-55e297d7a51so835991cf.0
        for <selinux@vger.kernel.org>; Thu, 10 Dec 2026 12:13:25 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796933605; x=1797538405; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=aELL650WYaEsx7Fv/uSk9KuJE5rdZ/GFPjos1e6twoY=;
        b=mxhYX6DlQ0KczdEzipxR9W9a+nzTfdpIjMSvADPeqQChabwpM2VGdcs9akO5sC836d
         IDBDOs+7gHbCP8QzUgT2UDn/XYCwJJH7RuhRSfHpnhBojflv0trOdGpjmMj7R6FX7bdS
         lWyq0pQSxwP3r7x9o46NHd60rtOUXSTbiV0CVC/L/uCobl+2Kos8/HAFFdL/dmiVJtMK
         36WurUYyWX42oYcvRrFKLAoJusOCNMvxyhq8PayOST5gQ9fUAoxHb/spw8lOqAZ+oPI5
         E96tFNK99KxATMKe+di01BpDtcjRMBJeg6h5lazbKRUR1p6hwjxzI8HoqfxSG8hLJ01l
         0WPQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796933605; x=1797538405;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=aELL650WYaEsx7Fv/uSk9KuJE5rdZ/GFPjos1e6twoY=;
        b=Bp81Vzr+EWPOZK/oeWRP9MNuUzeSJgNcytDT696O/x8dr1HKahwlG9AI4l960Qwq0n
         M0HTdcX4FMRNmknef5YngYQuU5RxxmC+RXZwsSsMPxxBZMu2WPgRNPOAQLk+15dHHMso
         pmnRNEK32sKTgT0BmvoPJiINckzfvNLIhI9fMMNZlN/U3wzAadzYcIjqKK9bv355jHT6
         G813086lqZ8jQwgMT5MYLsgkDjXgHxS4dpYb6YOqfLBkB+Lk6q8Auorjvsf4WAHRN+45
         u9ZocPM52BeXbKCsMbccxlFnjalhhmWBYOVqcM4go5zOPjWmmh5pu/z36POFwVkSVwp/
         gNvQ==
X-Gm-Message-State: APuU4Z/T4R2PLQM+qiCywEUBqoxH+C3kz5nsX7k11ZFXd5EzthsRc4gl
	WQwA4DRLn7PNInJynMMfwdbPqs3TgQ54RXdimVNm52xFR1ahKWQb5c1g92/jgYyP
X-Gm-Gg: AZFdTZf9oko4KNvc8P+yyTT3u/7GwgYiy2Te/GZypMjJMVdRxhlg62e5WZeWCHhVL/c
	0IQOO3IX87V/G3wCtmdBZ8EX+/q+LXoj7S97rjbXC3F33m+ovf6TypngsfCP9r8nGU9mgddww+e
	obFmwQcDv7jyGlWPkKYFb36YyokmtFMDuZseIZu7RamPEt2hfrUhtp2cwIauaEyhhIPPRxn+eO/
	V2yQK3dm4qj04gg1hVVxHRtJrtg4VHXm6APqJtHd+o+E589MRX2EhaZF9rA9t+4s8yy5IdHGOLM
	NCvfaZ/JyGdpkzak4sOZZvDEZhbZFXsf6oOE+I5cwwlbwpq4JskWuERd8fedf9gk/guyWoiBsm4
	8FSAS9Xzs+ZIVxwITU74qvTu/ASVmSwBWnnkkb0AlkrN2xF/23fusjnlXsAK2hBvI9oedSBUBwX
	sOh2GpED755VKTkaW4s/buGnFwkUMYlu8YWTZM3obtEG6CCsCe3olQWYX+j0r3yWtUlle3tvmAP
	Z45vk2HQ9ApiYFbI/ZO0AmhtFjZghdEi/CFDyUWuNk1pekCljqhvrcTgQjIn8hopV6YYiMv1KVL
	xVpzbVyGL+ZtrJIbIlPyPZ5Zo+T7PLgDuKnVKrng2F/Mu+zUcj7Xk6p7xPA1Qoyemj3Vu3vpcX9
	G8WhYOly6ki8rys/Qa/Mw4SH9mPTdEJtr8ZJ1QsJhrmLuNd0TachqGoqg0mdvfkFiN8hcuXLGSR
	K98AX/Kl2nc8Bpf2J+628enf1Z5B/3oT2bEDuf8udaF4GPUQ==
X-Received: by 2002:a05:622a:1ba1:b0:536:5bb2:545d with SMTP id d75a77b69052e-55e9920e3b3mr13715741cf.56.1796933604613;
        Thu, 10 Dec 2026 12:13:24 -0800 (PST)
Received: from fedora (ec2-52-70-167-183.compute-1.amazonaws.com. [52.70.167.183])
        by smtp.gmail.com with ESMTPSA id d75a77b69052e-55e9a78f1b2sm1545971cf.23.2026.12.10.12.13.24
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 12:13:24 -0800 (PST)
From: Stephen Smalley <stephen.smalley.work@gmail.com>
To: selinux@vger.kernel.org
Cc: plautrba@redhat.com,
	omosnacek@gmail.com,
	jason@perfinion.com,
	jwcart2@gmail.com,
	cathy.hu@suse.com,
	Stephen Smalley <stephen.smalley.work@gmail.com>
Subject: [PATCH 4/9] libsemanage: read policy records from a read-only store
Date: Thu, 10 Dec 2026 15:13:03 -0500
Message-ID: <20261210201308.28330-4-stephen.smalley.work@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261210201308.28330-1-stephen.smalley.work@gmail.com>
References: <20261210201308.28330-1-stephen.smalley.work@gmail.com>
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

Reference: ANT-2026-GSKKJRAO
Signed-off-by: Stephen Smalley <stephen.smalley.work@gmail.com>
---
 libsemanage/src/database_policydb.c           |   9 ++
 libsemanage/tests/.gitignore                  |   1 +
 libsemanage/tests/Makefile                    |   8 +-
 .../tests/regression/test_ro_store_policydb.c | 116 ++++++++++++++++++
 4 files changed, 132 insertions(+), 2 deletions(-)
 create mode 100644 libsemanage/tests/regression/test_ro_store_policydb.c

diff --git a/libsemanage/src/database_policydb.c b/libsemanage/src/database_policydb.c
index f65b475ca7c1..df9fee7dcb76 100644
--- a/libsemanage/src/database_policydb.c
+++ b/libsemanage/src/database_policydb.c
@@ -14,6 +14,7 @@ typedef struct dbase_policydb dbase_t;
 #include <stdio.h>
 #include <stdio_ext.h>
 #include <errno.h>
+#include <unistd.h>
 
 #include <sepol/policydb.h>
 
@@ -99,6 +100,14 @@ static int dbase_policydb_cache(semanage_handle_t *handle,
 
 	fname = dbase->path[handle->is_in_transaction];
 
+	/* Until the first local commit neither the writable store nor a
+	 * sandbox copied from it has a kernel policy; the policy in force
+	 * is then the one of a ro-store-root. */
+	if (semanage_ro_root_count() > 0 && access(fname, F_OK) != 0 &&
+	    errno == ENOENT)
+		fname = semanage_path_read(SEMANAGE_ACTIVE,
+					   SEMANAGE_STORE_KERNEL);
+
 	if (sepol_policydb_create(&policydb) < 0) {
 		ERR(handle, "could not create policydb object");
 		goto err;
diff --git a/libsemanage/tests/.gitignore b/libsemanage/tests/.gitignore
index ba101a56bc83..7e9560e539dc 100644
--- a/libsemanage/tests/.gitignore
+++ b/libsemanage/tests/.gitignore
@@ -2,3 +2,4 @@ libsemanage-tests
 *.policy
 test-genhomedircon-parent
 /test-config-empty
+test-ro-store-policydb
diff --git a/libsemanage/tests/Makefile b/libsemanage/tests/Makefile
index 72b86cc7c5de..3588c5b29346 100644
--- a/libsemanage/tests/Makefile
+++ b/libsemanage/tests/Makefile
@@ -22,12 +22,13 @@ $(EXECUTABLE): $(OBJECTS) ../src/libsemanage.a
 
 clean distclean:
 	rm -rf $(OBJECTS) $(POLICIES) $(EXECUTABLE) test-config-empty
-	rm -f test-genhomedircon-parent
+	rm -f test-genhomedircon-parent test-ro-store-policydb
 
-test: all test-genhomedircon-parent
+test: all test-genhomedircon-parent test-ro-store-policydb
 	./$(EXECUTABLE)
 	./test-config-empty
 	./test-genhomedircon-parent
+	./test-ro-store-policydb
 
 test-config-empty: regression/test_config_empty.c ../src/libsemanage.a
 	$(CC) $(CFLAGS) $(LDFLAGS) -o $@ $^ -Wl,--wrap=strdup $(LDLIBS)
@@ -37,6 +38,9 @@ COMMA := ,
 test-genhomedircon-parent: regression/test_genhomedircon_parent.c ../src/genhomedircon.c ../src/path_subs.c ../src/libsemanage.a
 	$(CC) $(CPPFLAGS) $(CFLAGS) -D_GNU_SOURCE -ffunction-sections -fdata-sections $(LDFLAGS) -Wl,--gc-sections -o $@ $< ../src/path_subs.c ../src/libsemanage.a $(addprefix -Wl$(COMMA)--wrap=,$(PARENT_WRAPS)) $(LDLIBS)
 
+test-ro-store-policydb: regression/test_ro_store_policydb.c ../src/libsemanage.a
+	$(CC) $(CPPFLAGS) $(CFLAGS) $(LDFLAGS) -o $@ $^ $(LDLIBS)
+
 # Requires SWIG, Python development headers and the built shared library.
 PYTHON ?= python3
 .PHONY: test-python-module-buffer
diff --git a/libsemanage/tests/regression/test_ro_store_policydb.c b/libsemanage/tests/regression/test_ro_store_policydb.c
new file mode 100644
index 000000000000..ff58f4521f41
--- /dev/null
+++ b/libsemanage/tests/regression/test_ro_store_policydb.c
@@ -0,0 +1,116 @@
+/* SPDX-License-Identifier: CC0-1.0 */
+#define _GNU_SOURCE
+#undef NDEBUG
+#include <assert.h>
+#include <errno.h>
+#include <ftw.h>
+#include <stdio.h>
+#include <stdlib.h>
+#include <sys/stat.h>
+#include <semanage/semanage.h>
+
+static char root[] = "/tmp/semanage-ro-store-XXXXXX";
+
+static void make_dir(const char *dir)
+{
+	char path[256];
+
+	snprintf(path, sizeof(path), "%s%s", root, dir);
+	assert(mkdir(path, 0700) == 0 || errno == EEXIST);
+}
+
+static void write_file(const char *file, const char *data, size_t len)
+{
+	char path[256];
+	FILE *fp;
+
+	snprintf(path, sizeof(path), "%s%s", root, file);
+	fp = fopen(path, "w");
+	assert(fp);
+	assert(fwrite(data, 1, len, fp) == len);
+	assert(fclose(fp) == 0);
+}
+
+static void install_policy(const char *policy, const char *file)
+{
+	static char data[65536];
+	FILE *fp = fopen(policy, "r");
+	size_t len;
+
+	assert(fp);
+	len = fread(data, 1, sizeof(data), fp);
+	assert(len > 0 && len < sizeof(data));
+	assert(fclose(fp) == 0);
+	write_file(file, data, len);
+}
+
+static int remove_entry(const char *path, const struct stat *sb, int type,
+			struct FTW *ftw)
+{
+	(void)sb;
+	(void)type;
+	(void)ftw;
+	return remove(path);
+}
+
+/* Ask a new handle for a boolean and a port of the policy. */
+static void check(int in_transaction, int expect_bool, int expect_port)
+{
+	semanage_handle_t *sh = semanage_handle_create();
+	semanage_bool_key_t *bool_key;
+	semanage_port_key_t *port_key;
+	int bool_exists = -1, port_exists = -1;
+
+	assert(sh);
+	semanage_select_store(sh, "store", SEMANAGE_CON_DIRECT);
+	assert(semanage_connect(sh) >= 0);
+	if (in_transaction)
+		assert(semanage_begin_transaction(sh) >= 0);
+
+	assert(semanage_bool_key_create(sh, "first_bool", &bool_key) >= 0);
+	assert(semanage_port_key_create(sh, 80, 80, SEMANAGE_PROTO_TCP,
+					&port_key) >= 0);
+	assert(semanage_bool_exists(sh, bool_key, &bool_exists) >= 0);
+	assert(semanage_port_exists(sh, port_key, &port_exists) >= 0);
+	assert(bool_exists == expect_bool);
+	assert(port_exists == expect_port);
+
+	semanage_bool_key_free(bool_key);
+	semanage_port_key_free(port_key);
+	assert(semanage_disconnect(sh) >= 0);
+	semanage_handle_destroy(sh);
+}
+
+int main(void)
+{
+	const char conf[] = "store-root = /rw\nro-store-root = /ro\n";
+
+	assert(mkdtemp(root));
+	make_dir("/etc");
+	make_dir("/etc/selinux");
+	write_file("/etc/selinux/semanage.conf", conf, sizeof(conf) - 1);
+	assert(semanage_set_root(root) == 0);
+
+	/* Only the read-only store has a policy: it defines the records,
+	 * outside a transaction and in one that was begun on a writable
+	 * store without a policy. */
+	make_dir("/ro");
+	make_dir("/ro/store");
+	make_dir("/ro/store/active");
+	install_policy("test_bool.policy", "/ro/store/active/policy.kern");
+	check(0, 1, 0);
+	check(1, 1, 0);
+	check(0, 1, 0);
+
+	/* A policy in the writable store shadows the read-only one. */
+	make_dir("/rw");
+	make_dir("/rw/store");
+	make_dir("/rw/store/active");
+	install_policy("test_port.policy", "/rw/store/active/policy.kern");
+	check(0, 0, 1);
+	check(1, 0, 1);
+
+	assert(nftw(root, remove_entry, 16, FTW_DEPTH | FTW_PHYS) == 0);
+	printf("Read-only store policy records: 5 cases passed.\n");
+	return 0;
+}
-- 
2.56.1

