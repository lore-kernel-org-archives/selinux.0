Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.222.169
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798492141;
	b=B3NI3raB7jw9rcettOq6Sdo12fjREQLo2ZYLB9kqgALT/lIG0jbJDZ2A5iHev/MZ4Bzc
	 lXcryJV1ItIco0DXsAP/XGXmxqleYhUicTlpeWrCi2Ei2HnSTIBoyHBvfAPUzEzPQ0P4Y
	 UiwwtwDMjRdclHM37kzxKqUi7YxQiMSMVcvQknJc41MQ+Ecseg+BcoRKi4tOnTm5p97yP
	 pXFKFGH0agV6FEg+GGT0c2P/bfS+vMu4W8YW8LSP5EqTSanWpxUiuB4z16e3ZEa8KB69N
	 7L42Fo1152+A/+kbYdIlrHqfVm9Cy0S8iU6vnl9ojwvKVxvZY/WMmZVThIqmYtzg4/A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798492141;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=Xc951M+AYzCX12tCTtEPnJElokNW/9JKNQStawlB/TU=;
	b=y8J50LRBvxMzHol2M4olLzabyTc7C+ksdvR0zFwRi6VzCFiNUPkBwAeBzKagVj4wybyg
	 +YYq7csB69Giauwb66wx2tzZBTPSgKG7/n5nztSqfyWm6g3zzl1cesprAZaHZFlt3C4q8
	 sO08rpy4ieudryvFgiANzPYkZkYCQXBG6yMBg0scPRqe5VoAO288hxoqG3f3vnuLvEZR/
	 v4r2Ey/491SvvdR/FLokF8lMDZsjyy9NpmCXFPqSxSuot1bkjKGnroLV54rXUFS5q5ZAY
	 xHeAtioGXqJWbdubnJ45rnwcqYktb5L6POiYAdEkBVc7RCFZk60rSSkKBm1ZjfAraxw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=PbN8sxEp;
	arc=none smtp.remote-ip=209.85.222.169
Received: from mail-qk1-f169.google.com (mail-qk1-f169.google.com [209.85.222.169])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 615DF606A68C
	for <selinux@vger.kernel.org>; Mon, 28 Dec 2026 21:09:01 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 615DF606A68C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=PbN8sxEp
Received: by mail-qk1-f169.google.com with SMTP id af79cd13be357-94c9138f7edso725190585a.1
        for <selinux@vger.kernel.org>; Mon, 28 Dec 2026 13:09:01 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798492140; x=1799096940; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Xc951M+AYzCX12tCTtEPnJElokNW/9JKNQStawlB/TU=;
        b=PbN8sxEpR5GrxrxTYJrOjnsZt7Rtr/4fVY/NCIPL39AqQgkYUwUqwECp0zWS07wBq/
         hzdNb2pK6sa+LLTvpJtm8VGHhkQwXFQLvYtLAfdy2CWbjsLbN3LjSVyv935gHiIGd7/9
         5TeRwlgV/OtCleSm04BLbp9yaDP0e6t5Uu5USKrUWAGJnRSDevjiGFTBvQkD+u7yCPaD
         o6k79ySv1DGOft4gbJD7FnsduXx7tNQsQFb0TIyL5KbLTNaHW8/IzVmLoY6TpZxj/h2b
         eNPiolmiky4eHvBGbMvqX2oj/kNYE5I1e1ejWFGaC8SaiCufyh9K8TyD9MwTUrNy+SnY
         0d3w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798492140; x=1799096940;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=Xc951M+AYzCX12tCTtEPnJElokNW/9JKNQStawlB/TU=;
        b=rP0tW/pnKfJBV56FHJgh2uFKCT8ByP7WGRcRpzMC+6w0JXFHrzlP2uaV9WXVBcdZIT
         LhF2KO0UzlBC/+Gzj/NgEMIEVaGNrBOVKHMUuK+jY0S8Phtuk8FIRKQ5+vKt3ra95rv9
         s/pWEmf9bpa/dN3k1zHlldP9E8B5VqfgzMtxXYq42iQwNurCed2Nj03FRoQGMxogQKk4
         sra+So+91G9ZwzeJ71PU8SWKDvN7EEnlGbuRjRcAe4SVVKd8MN3fizPNqcixN4I04gHV
         kgRQmoL/2lPwY2EnGuFslHCVZ0+Hs9CkJTiFyB/thpDkZWL3mYbG1LNtAYWovo+VKGcu
         AgQw==
X-Gm-Message-State: AB4q+uG6B+PpQBUmcv0Aohh5v6EWxiVPdaDUbIK+HyNUxZFRgp55B1lA
	a0H5BXB6nKboxnGVKTWgizj8v9CB4iJ2BKzHlDXteYgUUCAymUJqHydzhWqbqZpC
X-Gm-Gg: AZFdTZdjmOe0H/hU3pj8rpZGGS/MQrEUgx9oLpojSjVEShiFFIZ9GXfUF119K2F/e8c
	2+wtTn9QUZZglGsNB7efI2SUvFGKFt2REkClpav80DwSSbaY5aC5HWqfB0X1/W7Gc3VkPR5QiX0
	BUYHiAO32rw/BVC9xkRST3f4urEgQmr1yGKOJCyVN8NnQzRyDSlfNxwXnA9JZ3PgDkkmMXdNKQx
	vvMZIjviMU3r9QKuEi5+Ew+aUEbZZAsBweuWDq4VY3F+o6VdJLDcrDFbRbNossEPV+f6P0d6we5
	6URC0nKpzU5U8O+gzd9HAoe1Sy5JqV1kUw7MN41lKjDQwFsd5dGU90UrGQTWglDLsX/nqNWrbEu
	ZErIR69qiA8KlCkQjj9YlN9bN5RiPCoUH11gQrcOJKrpBu/gKEK27hIZsqbDMIvDkoaEM9Hhwc3
	WAohx6b+mrNX9E4G5Q+cPhPgPq8tBW42SBtf1VjxP84vCzlprkkVs9DMs1DV+DAnMptzCVu/e8Q
	80i9BhzntOWBWl+8MIwQUkCfc2rw5dl1xg8ig9ZhOTRvpY4HNGn5nZf74VmO70hHJGw/hYjYl98
	0gUoGpE4ytLsu0CVrEzGFk1Yi7RJDtmcFBXxTtF4kiouIVjg8auAHCGFoLHbgFDPwRsf0fvNtgh
	R2WiTikJXUKNoinChWvyHqEm+o0o0EgTCAg8nQ2kVwO4iKbXbty5yMmqYRzYv+nLSgjRupKDtGB
	cKlbRhCaDD0W9m/rP152CgHTntP+d+mibiHpix4h7v51foJ8Z6/lybLaX6XAWCxzGtiRLC
X-Received: by 2002:a05:620a:408b:b0:94c:e893:69e3 with SMTP id af79cd13be357-9562c4d974bmr3763168185a.66.1798492140502;
        Mon, 28 Dec 2026 13:09:00 -0800 (PST)
Received: from fedora (ec2-52-70-167-183.compute-1.amazonaws.com. [52.70.167.183])
        by smtp.gmail.com with ESMTPSA id af79cd13be357-951df9f7de6sm2206175685a.26.2026.12.28.13.09.00
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 28 Dec 2026 13:09:00 -0800 (PST)
From: Stephen Smalley <stephen.smalley.work@gmail.com>
To: selinux@vger.kernel.org
Cc: plautrba@redhat.com,
	omosnacek@gmail.com,
	jason@perfinion.com,
	jwcart2@gmail.com,
	cathy.hu@suse.com,
	Stephen Smalley <stephen.smalley.work@gmail.com>
Subject: [PATCH 185/423] libsemanage: name a policy package after its header whatever the case of .pp
Date: Mon, 28 Dec 2026 16:02:16 -0500
Message-ID: <20261228210648.3758819-185-stephen.smalley.work@gmail.com>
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

"semodule -i APP.PP" installs the policy package as a module named
APP, the name of the file.  A module app that is already installed is
not replaced: both are in the store, and nothing says so.

A package is named after the name in its header only when the
extension of the file is "pp" in lower case, while the compiler for
the file is looked up with the extension in lower case, so that the
file is still compiled as a policy package.

Compare the extension without regard to case.

Reference: ANT-2026-ZTQ95T7X
Fixes: 7a728e46a500 ("libsemanage: Use pp module name instead of filename")
Signed-off-by: Stephen Smalley <stephen.smalley.work@gmail.com>
---
 libsemanage/src/direct_api.c                  |   2 +-
 libsemanage/tests/.gitignore                  |   1 +
 libsemanage/tests/Makefile                    |   6 +
 .../tests/regression/test_install_file_ext.c  | 164 ++++++++++++++++++
 4 files changed, 172 insertions(+), 1 deletion(-)
 create mode 100644 libsemanage/tests/regression/test_install_file_ext.c

diff --git a/libsemanage/src/direct_api.c b/libsemanage/src/direct_api.c
index 8c895bc86cc5..02954062bb25 100644
--- a/libsemanage/src/direct_api.c
+++ b/libsemanage/src/direct_api.c
@@ -2092,7 +2092,7 @@ static int semanage_direct_install_file(semanage_handle_t *sh,
 		lang_ext = separator + 1;
 	}
 
-	if (strcmp(lang_ext, "pp") == 0) {
+	if (strcasecmp(lang_ext, "pp") == 0) {
 		retval = parse_module_headers(sh, contents.data, contents.len,
 					      &module_name, &version);
 		free(version);
diff --git a/libsemanage/tests/.gitignore b/libsemanage/tests/.gitignore
index 66e2fffd9f0e..c36dd14b9e3d 100644
--- a/libsemanage/tests/.gitignore
+++ b/libsemanage/tests/.gitignore
@@ -21,5 +21,6 @@ test-genhomedircon-default-root
 /test-setfiles-link
 /test-refresh-cil-checksum
 /test-genhomedircon-group
+/test-install-file-ext
 /test-hll-filter
 test-genhomedircon-conflict
diff --git a/libsemanage/tests/Makefile b/libsemanage/tests/Makefile
index 73159076b735..357a87ec2669 100644
--- a/libsemanage/tests/Makefile
+++ b/libsemanage/tests/Makefile
@@ -42,6 +42,7 @@ clean distclean:
 	rm -f test-setfiles-link
 	rm -f test-refresh-cil-checksum
 	rm -f test-genhomedircon-group
+	rm -f test-install-file-ext
 	rm -f test-pending-user
 
 test: all test-genhomedircon-parent test-ro-store-policydb test-read-lock-release test-install-stale-disabled test-ro-store-clear test-genhomedircon-user-home test-genhomedircon-default-root test-pending-user test-genhomedircon-minuid test-genhomedircon-conflict
@@ -68,6 +69,7 @@ test: all test-genhomedircon-parent test-ro-store-policydb test-read-lock-releas
 	./test-setfiles-link
 	./test-refresh-cil-checksum
 	./test-genhomedircon-group
+	./test-install-file-ext
 	./test-hll-filter
 
 test-config-empty: regression/test_config_empty.c ../src/libsemanage.a
@@ -148,6 +150,10 @@ test: test-setfiles-link
 test-setfiles-link: regression/test_setfiles_link.c ../src/libsemanage.a
 	$(CC) $(CPPFLAGS) $(CFLAGS) $(LDFLAGS) -o $@ $^ $(LDLIBS)
 
+test: test-install-file-ext
+test-install-file-ext: regression/test_install_file_ext.c ../src/libsemanage.a
+	$(CC) $(CPPFLAGS) $(CFLAGS) $(LDFLAGS) -o $@ $^ $(LDLIBS)
+
 test: test-genhomedircon-group
 GROUP_WRAPS = getgrnam_r getpwnam_r getpwent setpwent endpwent semanage_path_subs_canonicalize semanage_fcontext_iterate
 test-genhomedircon-group: regression/test_genhomedircon_group.c ../src/genhomedircon.c ../src/libsemanage.a
diff --git a/libsemanage/tests/regression/test_install_file_ext.c b/libsemanage/tests/regression/test_install_file_ext.c
new file mode 100644
index 000000000000..8f0454b293cf
--- /dev/null
+++ b/libsemanage/tests/regression/test_install_file_ext.c
@@ -0,0 +1,164 @@
+/* SPDX-License-Identifier: CC0-1.0 */
+#define _GNU_SOURCE
+#undef NDEBUG
+#include <assert.h>
+#include <endian.h>
+#include <ftw.h>
+#include <limits.h>
+#include <stdbool.h>
+#include <stdint.h>
+#include <stdio.h>
+#include <stdlib.h>
+#include <string.h>
+#include <sys/stat.h>
+#include <unistd.h>
+#include <sepol/policydb/module.h>
+#include <sepol/policydb/policydb.h>
+#include <semanage/semanage.h>
+
+static char root[] = "/tmp/semanage-install-file-XXXXXX";
+static semanage_handle_t *sh;
+static unsigned cases;
+
+static void quiet(void *arg, semanage_handle_t *handle, const char *fmt, ...)
+{
+	(void)arg;
+	(void)handle;
+	(void)fmt;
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
+static void put32(FILE *fp, uint32_t value)
+{
+	value = htole32(value);
+	assert(fwrite(&value, sizeof(value), 1, fp) == 1);
+}
+
+static void put_string(FILE *fp, const char *s)
+{
+	put32(fp, strlen(s));
+	assert(fputs(s, fp) >= 0);
+}
+
+/* Only the headers of a policy package are read when it is installed. */
+static void write_package(const char *path)
+{
+	FILE *fp = fopen(path, "w");
+	assert(fp);
+	put32(fp, SEPOL_MODULE_PACKAGE_MAGIC);
+	put32(fp, 1); /* package version */
+	put32(fp, 1); /* number of sections */
+	put32(fp, 4 * sizeof(uint32_t)); /* offset of the module section */
+	put32(fp, POLICYDB_MOD_MAGIC);
+	put_string(fp, POLICYDB_MOD_STRING);
+	put32(fp, POLICY_MOD);
+	put32(fp, MOD_POLICYDB_VERSION_MAX);
+	put32(fp, 0); /* config */
+	put32(fp, 0); /* symbol tables */
+	put32(fp, 0); /* object contexts */
+	put_string(fp, "header");
+	put_string(fp, "1.0");
+	assert(fclose(fp) == 0);
+}
+
+static void write_cil(const char *path)
+{
+	FILE *fp = fopen(path, "w");
+	assert(fp);
+	assert(fputs("(type header_t)\n", fp) >= 0);
+	assert(fclose(fp) == 0);
+}
+
+static bool installed(const char *name, const char *lang_ext)
+{
+	semanage_module_key_t *key = NULL;
+	semanage_module_info_t *info = NULL;
+	const char *ext = NULL;
+	bool found;
+
+	assert(semanage_module_key_create(sh, &key) == 0);
+	assert(semanage_module_key_set_name(sh, key, name) == 0);
+	found = semanage_module_get_module_info(sh, key, &info) == 0;
+	if (found) {
+		assert(semanage_module_info_get_lang_ext(sh, info, &ext) == 0);
+		assert(strcmp(ext, lang_ext) == 0);
+		semanage_module_info_destroy(sh, info);
+		free(info);
+	}
+	semanage_module_key_destroy(sh, key);
+	free(key);
+	return found;
+}
+
+/*
+ * Install filename.@lang_ext and check that the store knows it as @expected
+ * and not as @unexpected.
+ */
+static void check(const char *lang_ext, void (*write_module)(const char *path),
+		  char *expected, const char *unexpected)
+{
+	char path[PATH_MAX];
+
+	snprintf(path, sizeof(path), "%s/filename.%s", root, lang_ext);
+	write_module(path);
+	assert(semanage_module_install_file(sh, path) == 0);
+	assert(installed(expected, lang_ext));
+	assert(!installed(unexpected, lang_ext));
+	assert(semanage_module_remove(sh, expected) == 0);
+	assert(!installed(expected, lang_ext));
+	cases++;
+}
+
+int main(void)
+{
+	char header[] = "header", filename[] = "filename";
+	char path[PATH_MAX];
+	FILE *fp;
+
+	assert(mkdtemp(root));
+	snprintf(path, sizeof(path), "%s/etc", root);
+	assert(mkdir(path, 0700) == 0);
+	snprintf(path, sizeof(path), "%s/etc/selinux", root);
+	assert(mkdir(path, 0700) == 0);
+	snprintf(path, sizeof(path), "%s/etc/selinux/semanage.conf", root);
+	fp = fopen(path, "w");
+	assert(fp);
+	assert(fclose(fp) == 0);
+
+	assert(semanage_set_root(root) == 0);
+	sh = semanage_handle_create();
+	assert(sh);
+	semanage_msg_set_callback(sh, quiet, NULL);
+	semanage_set_create_store(sh, 1);
+	semanage_set_reload(sh, 0);
+	semanage_set_store_root(sh, "");
+	semanage_select_store(sh, "store", SEMANAGE_CON_DIRECT);
+	assert(semanage_connect(sh) >= 0);
+	assert(semanage_begin_transaction(sh) >= 0);
+
+	/*
+	 * A policy package is known by the name in its header, whatever the
+	 * case of its extension: the compiler lookup ignores it as well.
+	 */
+	check("pp", write_package, header, "filename");
+	check("PP", write_package, header, "filename");
+	check("Pp", write_package, header, "filename");
+	check("pP", write_package, header, "filename");
+	/* Other languages have no header and are named after the file. */
+	check("cil", write_cil, filename, "header");
+	check("CIL", write_cil, filename, "header");
+
+	assert(semanage_disconnect(sh) >= 0);
+	semanage_handle_destroy(sh);
+	assert(nftw(root, remove_entry, 16, FTW_DEPTH | FTW_PHYS) == 0);
+	printf("Module names of installed files: %u cases passed.\n", cases);
+	return 0;
+}
-- 
2.56.1

