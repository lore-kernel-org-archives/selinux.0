Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.222.170
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798492052;
	b=pNtA+D7JLNyppndMSrSGNpQGC8VUviQwrwlT1JRrv+L10VI1RyhkuN4eevjU+xbhqsDV
	 LIMxHw74P70QywBVYErRm3kNACty7O/LFE2nrA10uYZtao4cuiVFP/JSlZsdMFpeVRl9p
	 XaFWH/xZ+Mj2tdDeQ7p+Jd6y0JUHmF4Z/+LTS7/VhRK2XP03AjzNBn1DhxbgwMK0WST/r
	 Ds8SSjvxAMivKWNsHyyVygjHpuvXDTvGpZwIFFLjNuH0FgSY8ZubHdVZ80pDxZClyt1ZB
	 0psRbzQKNeR+ijyNTesbuZSpFb0Z6f9az/yF0piL80z1/RtzTd1dUmcRdyWHaMz7uVA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798492052;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=N+FnNmnZTTRtznl40W8qpvNw5kXeImNjgiA1mQdhvWA=;
	b=DR0WWAw3YoU4pYWhhEWZGF6Duc+Pq+O3TwnCUg7cSqHkOpVKgfy3shZ90hDCF639BZjD
	 K1S8ecs9EOXVpL5x35wuZ59LnwA4KP5nHbFnUd4RSDNfvts4JSuWATRnZexCEhxemV3lb
	 n6Wpob9/rCyrxgvwuJM61CcHFrN79BJtDfuMT0OrlsfdVWYn/Xs9e6EEORxSwYz3lfgy3
	 RgseKxGI7JwEvURlgG/gIgEXytnVEnAiKg0ATu35y+6nS+XyF2vIqedc9oXPP+yJ+kP+d
	 UFmWbkfUX1b0BRMv/bexB0zHmLMueHW4s4PhqSXMUYnlu5c3rH0ljqYQhtuAxdPt9OA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Wqp3ZEuQ;
	arc=none smtp.remote-ip=209.85.222.170
Received: from mail-qk1-f170.google.com (mail-qk1-f170.google.com [209.85.222.170])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2EBCB606A68D
	for <selinux@vger.kernel.org>; Mon, 28 Dec 2026 21:07:32 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2EBCB606A68D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Wqp3ZEuQ
Received: by mail-qk1-f170.google.com with SMTP id af79cd13be357-94c649bfee7so428051085a.0
        for <selinux@vger.kernel.org>; Mon, 28 Dec 2026 13:07:32 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798492051; x=1799096851; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=N+FnNmnZTTRtznl40W8qpvNw5kXeImNjgiA1mQdhvWA=;
        b=Wqp3ZEuQ5xDJFNc/dnzKY6fZ0AwTMSzD1UXNkF9upFIT8cnORsBfAO70pN7PtCRXPx
         0rVsuj4EmVhX4k7B2S+Yf1a8Nrz3Jt1zuWrWHmEzmza3zzWQXW5+VQ7U2CuHmt8eAq6U
         uySZo5aIWex/4NdQorg7lPMMyGyTKRc5Z2cOZ/m72blI+/HN4GX8AIew1vk4w86kMHnS
         aCTEk1JQrRt8/nHHIglKquGRDaaxvNAvoMLhJGbobeuL+oFotsM5SMolw7/FC/uK69rq
         POKaPE7SUROLsuf/4IKzv2ERWaeyCsolxKVXDdmsSO5bLtvZe3ejRJ2MG9YRd3yxuVRq
         3vZg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798492051; x=1799096851;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=N+FnNmnZTTRtznl40W8qpvNw5kXeImNjgiA1mQdhvWA=;
        b=zz2CVuzqfdRpE9gdij5+Z1MIMvWE5NvSCB4nt8ulni71XMl8fpxtgEWUgoX+WZdfev
         ttgrOPg6iGjhGUfmUkzWN9+Iq/Nv41QTgVQLNiSNFc9mGmWM1Y27t+CY5IeZAqq+upqD
         1zVYAU0psDllhg8fWE9maQD4KO7oDKbSLFX89z6puwKVLX33pvfejP3IYxqjUuOFRRpC
         dytno8Z2TgLHUEO/r8WVoUXyNPfCd8NAxvD9ceLLXWp2n23+HBDH37Cu4RrlF2P43P+k
         Fq8OwRc6ol+cDS5Z2SdIW6106ryNYpGUTXS3B+AI5BBHHAOFYWLzJ4favZ/+mK4bPORA
         3C1w==
X-Gm-Message-State: AB4q+uH/PYR/saHtChNeiBGY+uZNqPVw0iFMo6yl9WVOkeJ5fmkH0dDS
	zUfGOe+MhtD122zzkzq31dfRitSW/e4KB3zBaNL7fFHM3eQG5EIcN0mcCZsZPf3T
X-Gm-Gg: AZFdTZeaC6OvT7Kp1pWUKHG02tTlfX9oYalzuWca+S4uoOuqakAIEyqSwUoNCucy7zR
	Mq9+TseRX07mXcfd9t7IcPFUiiFGiKHWVOW8eZIp9sJxKw9YmDTo5FCPrU0lxVyA+7aIpXvQQ3I
	Y1uDbPzIroJFjIFzyoZuT9pM5PYlrTRRp0oj0mUb0dIAnxe5b/JZBN6CZ9sWW/oFVA6jvfkwLCn
	tMt3Sh9jhMZSDVT6WxuI6YILYAs+Mc6QT0Tp7OPAHojSPVKWEHjKNipYd53+cx5B22BIFdZHBfG
	uq4/O+1J821ekQwpsuvdn20TnqgZpI5rTbjio6CaWU11s6K+hZBqMOmK0WvRxOOXwiYADLr8rnA
	tzj0ird4ZcG+z8+QHXQjsLjSMxm0oirFf/vhYFHs7nlG+INaCAdbghlA6nm7StF5rPXpL/aheoV
	2RTjzoGn+4hbGxHuDBEoroT1FDlxaJ1zp+7z3tWuSMuuCyJuq1W3mvIHOwndSQcZ0wBR38Fp9SM
	DG1KiZG00P+FVyVRUQ3O8ICRz/tjliyZpJ4WZK9+pMmln+RkYJCxRPZG/7AND+sBvmZENtmDre0
	I8VY8i1JWAfhw1L/oXD+wgctsM92Yt+O6jhxedh4z1df7BJFYF7Q4UAB4zi8EZE8yd0hAi2+Ysz
	mrCIrhO6NwS6Hp+VlK/mCaWU1wAXRys4Lc/nM/hf50D03Fre3tNru+Ngt9+sgBP1T1Vf5mrt9UE
	7P+YjX+YMjdmEpgH014sJNwjQ39Kj8rtJKo/rU08e4ByVbhh5Ne1SrUlYHWimE7XbBLNuv
X-Received: by 2002:a05:620a:44c8:b0:94c:993a:82dd with SMTP id af79cd13be357-9562d1841d1mr3770902785a.16.1798492051086;
        Mon, 28 Dec 2026 13:07:31 -0800 (PST)
Received: from fedora (ec2-52-70-167-183.compute-1.amazonaws.com. [52.70.167.183])
        by smtp.gmail.com with ESMTPSA id af79cd13be357-951df9f7de6sm2206175685a.26.2026.12.28.13.07.30
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 28 Dec 2026 13:07:30 -0800 (PST)
From: Stephen Smalley <stephen.smalley.work@gmail.com>
To: selinux@vger.kernel.org
Cc: plautrba@redhat.com,
	omosnacek@gmail.com,
	jason@perfinion.com,
	jwcart2@gmail.com,
	cathy.hu@suse.com,
	Stephen Smalley <stephen.smalley.work@gmail.com>
Subject: [PATCH 036/423] libsemanage: take a CIL module from the root that has its language file
Date: Mon, 28 Dec 2026 15:59:47 -0500
Message-ID: <20261228210648.3758819-36-stephen.smalley.work@gmail.com>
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

A commit on a read-only store root (semodule -S) compiles the HLL
modules that it finds in the other roots and keeps the CIL in the root
that it commits, in the directory that a module of that name and
priority would have there.  When a root listed later in ro-store-root
then ships the module as a CIL module, semanage_module_find_path()
still returns the "cil" file of the earlier root, the first one that it
finds: semodule -B exits with status 0, semodule -lfull shows the module
as cil, and the policy is built from the CIL of the old HLL module.
Rules that the new module no longer has stay, and the ones that it adds
are missing.  semodule -c -E extracts the old CIL as well.

Commit 2e995eba1307 ("libsemanage: tell the CIL cache of a read-only
module from a local module") skips such a cache in the writable root,
which has no language file beside it.  Do the same in every root: the
CIL of a CIL module is the one in the first root, writable or read-only,
that has the language file of the module.

A CIL module whose own root has lost the "cil" file is now an error,
where the file of another root was used before.

Not changed: once the later root drops the module altogether, what the
earlier root kept is still listed as a module without a language file.
Unless the writable root has a cache of the module as well, semodule
fails until the directory is removed.

Reference: ANT-2026-CN2WZ97S
Fixes: fe595f540127 ("libsemanage: preserve read-only store overrides")
Signed-off-by: Stephen Smalley <stephen.smalley.work@gmail.com>
---
 libsemanage/src/modules.c                     |  38 +++--
 libsemanage/tests/.gitignore                  |   1 +
 libsemanage/tests/Makefile                    |   6 +
 .../regression/test_ro_store_cil_cache.c      | 155 ++++++++++++++++++
 4 files changed, 183 insertions(+), 17 deletions(-)
 create mode 100644 libsemanage/tests/regression/test_ro_store_cil_cache.c

diff --git a/libsemanage/src/modules.c b/libsemanage/src/modules.c
index bf6524d2cffe..c86d3fbe53e7 100644
--- a/libsemanage/src/modules.c
+++ b/libsemanage/src/modules.c
@@ -564,34 +564,38 @@ int semanage_module_find_path(semanage_handle_t *sh,
 			      enum semanage_module_path_type type, char *path,
 			      size_t len)
 {
-	unsigned int i = 0, n = semanage_ro_root_count();
+	unsigned int i, n = semanage_ro_root_count();
 	const char *root;
-	char hll_path[PATH_MAX];
-	int ret;
+	char hll_path[PATH_MAX], lang_ext_path[PATH_MAX];
+	int cil_module, ret;
 
 	/*
-	 * A CIL module of the writable root has lang_ext beside it. Without
-	 * that, the root holds at most the cache compiled from a read-only
-	 * HLL module, which is stale once that module has become a CIL one.
+	 * The root that holds a CIL module has lang_ext beside it. A root
+	 * without that, writable or read-only, holds at most the cache
+	 * compiled from the HLL module of another root, which is stale once
+	 * that module has become a CIL one.
 	 */
-	if (n > 0 && type == SEMANAGE_MODULE_PATH_CIL &&
-	    !strcasecmp(modinfo->lang_ext, "cil")) {
-		ret = semanage_module_get_path(
-			sh, modinfo, SEMANAGE_MODULE_PATH_LANG_EXT, path, len);
-		if (ret != 0)
-			return ret;
-		if (access(path, F_OK) != 0)
-			i = 1;
-	}
+	cil_module = n > 0 && type == SEMANAGE_MODULE_PATH_CIL &&
+		     !strcasecmp(modinfo->lang_ext, "cil");
 
-	for (;; i++) {
+	for (i = 0;; i++) {
 		root = (i == 0) ?
 			       semanage_module_write_root(sh) :
 			       semanage_ro_active_path(i - 1, SEMANAGE_MODULES);
 		ret = semanage_module_build_path(sh, root, modinfo, type, path,
 						 len);
-		if (ret != 0 || access(path, F_OK) == 0)
+		if (ret != 0)
 			return ret;
+		if (cil_module) {
+			ret = semanage_module_build_path(
+				sh, root, modinfo,
+				SEMANAGE_MODULE_PATH_LANG_EXT, lang_ext_path,
+				sizeof(lang_ext_path));
+			if (ret != 0 || access(lang_ext_path, F_OK) == 0)
+				return ret;
+		} else if (access(path, F_OK) == 0) {
+			return 0;
+		}
 
 		if (type == SEMANAGE_MODULE_PATH_CIL) {
 			ret = semanage_module_build_path(
diff --git a/libsemanage/tests/.gitignore b/libsemanage/tests/.gitignore
index df100e3c5d9b..7b543b01cdc6 100644
--- a/libsemanage/tests/.gitignore
+++ b/libsemanage/tests/.gitignore
@@ -4,6 +4,7 @@ test-genhomedircon-parent
 test-install-stale-disabled
 /test-config-empty
 test-ro-store-policydb
+/test-ro-store-cil-cache
 /test-ro-store-records
 /test-ro-store-self
 /test-ro-store-unreadable
diff --git a/libsemanage/tests/Makefile b/libsemanage/tests/Makefile
index e6e15c729440..02f795772e24 100644
--- a/libsemanage/tests/Makefile
+++ b/libsemanage/tests/Makefile
@@ -32,6 +32,7 @@ clean distclean:
 	rm -f test-genhomedircon-default-root
 	rm -f test-genhomedircon-conflict
 	rm -f test-ro-store-unreadable
+	rm -f test-ro-store-cil-cache
 	rm -f test-ro-store-records
 	rm -f test-pending-user
 
@@ -50,6 +51,7 @@ test: all test-genhomedircon-parent test-ro-store-policydb test-read-lock-releas
 	./test-genhomedircon-conflict
 	./test-pending-user
 	./test-ro-store-unreadable
+	./test-ro-store-cil-cache
 	./test-ro-store-records
 
 test-config-empty: regression/test_config_empty.c ../src/libsemanage.a
@@ -78,6 +80,10 @@ test-install-stale-disabled: regression/test_install_stale_disabled.c ../src/lib
 test-ro-store-clear: regression/test_ro_store_clear.c ../src/libsemanage.a
 	$(CC) $(CFLAGS) $(LDFLAGS) -o $@ $^ $(LDLIBS)
 
+test: test-ro-store-cil-cache
+test-ro-store-cil-cache: regression/test_ro_store_cil_cache.c ../src/libsemanage.a
+	$(CC) $(CFLAGS) $(LDFLAGS) -o $@ $^ $(LDLIBS)
+
 test: test-ro-store-records
 test-ro-store-records: regression/test_ro_store_records.c ../src/libsemanage.a
 	$(CC) $(CFLAGS) $(LDFLAGS) -o $@ $^ $(LDLIBS)
diff --git a/libsemanage/tests/regression/test_ro_store_cil_cache.c b/libsemanage/tests/regression/test_ro_store_cil_cache.c
new file mode 100644
index 000000000000..179a979d4cbd
--- /dev/null
+++ b/libsemanage/tests/regression/test_ro_store_cil_cache.c
@@ -0,0 +1,155 @@
+/* SPDX-License-Identifier: CC0-1.0 */
+#define _GNU_SOURCE
+#undef NDEBUG
+#include <assert.h>
+#include <ftw.h>
+#include <limits.h>
+#include <stdbool.h>
+#include <stdio.h>
+#include <stdlib.h>
+#include <string.h>
+#include <unistd.h>
+#include <sys/mman.h>
+#include <sys/stat.h>
+#include <semanage/semanage.h>
+
+static char root[] = "/tmp/semanage-ro-cil-cache-XXXXXX";
+
+#define MODULES "/targeted/active/modules"
+#define MODULE MODULES "/100/vmod"
+
+/* Prefix @path with the temporary root of this test. */
+static const char *in_root(const char *path)
+{
+	static char buf[PATH_MAX];
+
+	assert(snprintf(buf, sizeof(buf), "%s%s", root, path) <
+	       (int)sizeof(buf));
+	return buf;
+}
+
+static void make_dirs(const char *path)
+{
+	char buf[PATH_MAX], *p;
+
+	strcpy(buf, in_root(path));
+	for (p = buf + strlen(root) + 1; (p = strchr(p, '/')); p++) {
+		*p = '\0';
+		assert(mkdir(buf, 0700) == 0 || access(buf, F_OK) == 0);
+		*p = '/';
+	}
+	assert(mkdir(buf, 0700) == 0 || access(buf, F_OK) == 0);
+}
+
+static void write_file(const char *path, const char *text)
+{
+	FILE *fp = fopen(in_root(path), "w");
+
+	assert(fp);
+	assert(fputs(text, fp) >= 0);
+	assert(fclose(fp) == 0);
+}
+
+static void remove_file(const char *path)
+{
+	assert(unlink(in_root(path)) == 0);
+}
+
+/*
+ * True when extracting the CIL of vmod yields exactly @text or, with a
+ * NULL @text, when the extraction fails.
+ */
+static bool has_cil(semanage_handle_t *sh, const char *text)
+{
+	semanage_module_key_t *modkey = NULL;
+	semanage_module_info_t *modinfo = NULL;
+	void *data = NULL;
+	size_t len = 0;
+	bool match;
+
+	assert(!semanage_module_key_create(sh, &modkey));
+	assert(!semanage_module_key_set_name(sh, modkey, "vmod"));
+	assert(!semanage_module_key_set_priority(sh, modkey, 100));
+	if (semanage_module_extract(sh, modkey, 1, &data, &len, &modinfo)) {
+		match = !text;
+	} else {
+		match = text && len == strlen(text) && !memcmp(data, text, len);
+		assert(munmap(data, len) == 0);
+		semanage_module_info_destroy(sh, modinfo);
+		free(modinfo);
+	}
+	semanage_module_key_destroy(sh, modkey);
+	free(modkey);
+	return match;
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
+	semanage_handle_t *sh;
+
+	assert(mkdtemp(root));
+	make_dirs("/etc/selinux");
+	write_file("/etc/selinux/semanage.conf",
+		   "ro-store-root = /first:/second\n");
+	make_dirs("/writable" MODULES);
+
+	/*
+	 * vmod was an HLL module of /second when a commit on /first compiled
+	 * it and kept the result there. Since then /second ships vmod as a
+	 * CIL module.
+	 */
+	make_dirs("/first" MODULE);
+	write_file("/first" MODULE "/cil", "cache");
+	make_dirs("/second" MODULE);
+	write_file("/second" MODULE "/cil", "second");
+	write_file("/second" MODULE "/lang_ext", "cil");
+
+	assert(semanage_set_root(root) == 0);
+	sh = semanage_handle_create();
+	assert(sh);
+	semanage_msg_set_callback(sh, NULL, NULL);
+	semanage_set_store_root(sh, "/writable");
+	semanage_select_store(sh, "targeted", SEMANAGE_CON_DIRECT);
+	assert(semanage_connect(sh) >= 0);
+
+	/* A cache in /first, or in /writable too, does not hide the module. */
+	assert(has_cil(sh, "second"));
+	make_dirs("/writable" MODULE);
+	write_file("/writable" MODULE "/cil", "cache");
+	assert(has_cil(sh, "second"));
+
+	/* A module that lost its CIL is not read from a cache instead. */
+	remove_file("/second" MODULE "/cil");
+	assert(has_cil(sh, NULL));
+	write_file("/second" MODULE "/cil", "second");
+
+	/* Inside a transaction the answer is the same. */
+	assert(semanage_begin_transaction(sh) >= 0);
+	assert(has_cil(sh, "second"));
+	assert(semanage_disconnect(sh) >= 0);
+	assert(semanage_connect(sh) >= 0);
+
+	/* A real module in the first root keeps its precedence. */
+	write_file("/first" MODULE "/lang_ext", "cil");
+	write_file("/first" MODULE "/cil", "first");
+	assert(has_cil(sh, "first"));
+
+	/* So does one in the writable root. */
+	write_file("/writable" MODULE "/lang_ext", "cil");
+	write_file("/writable" MODULE "/cil", "writable");
+	assert(has_cil(sh, "writable"));
+
+	assert(semanage_disconnect(sh) >= 0);
+	semanage_handle_destroy(sh);
+	assert(nftw(root, remove_entry, 16, FTW_DEPTH | FTW_PHYS) == 0);
+	printf("CIL cache in a read-only store root: passed.\n");
+	return 0;
+}
-- 
2.56.1

