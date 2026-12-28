Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.222.176
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798492099;
	b=fNlB+qEF0IvyBTwDPeWxc5n56N/0pnMOsJIZLPBzo/8+EWr5i4kurp92oHvzoMRcgFaC
	 EjPy7Rx+u1xcn4NA+D8yoUE0wP2HVanI7JEKE7SZg6NuubPa17ZzDxpBRf8udJI6lUHDg
	 l8v0DrkCgeYI8H+ervFNTy/SIbyFeYffxxx5LUw/g1RJcPmdYTTPoqF2SXYKYr1mKuM73
	 qStx4EHuVq7a3jpU9iVZPzliXfKGn5wWDSJb5MdY8K4Rk2Kf2Pn948ApdBo5FQgxeYtgN
	 FaYU6XjrI9O2fEeKNobgChuhH+v0X65LFws7VWUb9Nq+kZ8zVVFn6XOEHd/jg+Ajwyg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798492099;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=aJ9qiVbG2eP75XfodtgwOcmxrFEJBCMNJ1s5TJA/EVs=;
	b=YwLKFTBlRVdbm2sH9q8/uXrYavItos8I4Pozdl2sbvO2Ob7cUHLBZjwLmH9EUpCs15ws
	 WrBtlkgf3aoR9I95J8gCiR+mHyuPB+Rg+AxMRSsnbi0L0/TH8Wf/BKS+BXWIejIwIQ8pU
	 0dQCzHGg8V64A//HdIxLyz3oDtinpJIwkPI8x3Tdzj2CAURDjCwKtqfQmz2z0zgcBjoHr
	 lro4HVGOWvKv2fcdlePZAOvKbIK6hRWqAasI12sI8tdGSBGgvRYJVkZikboQooTgHzANA
	 zZgFA5FNf2//J05EJRMIeIcAlSaXXQ9dsIdG7GKJlH1NF6GsLFybEIKfvSFI3M4ynjA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=vzc9l5hb;
	arc=none smtp.remote-ip=209.85.222.176
Received: from mail-qk1-f176.google.com (mail-qk1-f176.google.com [209.85.222.176])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B41DC606A335
	for <selinux@vger.kernel.org>; Mon, 28 Dec 2026 21:08:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B41DC606A335
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=vzc9l5hb
Received: by mail-qk1-f176.google.com with SMTP id af79cd13be357-952e66f8555so694896585a.1
        for <selinux@vger.kernel.org>; Mon, 28 Dec 2026 13:08:18 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798492098; x=1799096898; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=aJ9qiVbG2eP75XfodtgwOcmxrFEJBCMNJ1s5TJA/EVs=;
        b=vzc9l5hbNwV34apI+fJZuc1mF+/5yHMDstMUw9Y3277X5KszFmUCQKcqq+k1AgkJL3
         zkTdTeey+bmNWT4NA73WLtgAcMns8yyTPtPD7OkJYffUTLHE8OYNqVTm0udfaIiNIMHf
         EDWw6pybrB2Qa4NsV6KHswwE1/KDqLIQ4nppTCWQvTyrvMU+NG3UpbXw/mVARYYaIcN5
         2mNRcvtN3eq97MPMUsWenWzXLzsgQ4foO+EKhTqJI6zYEW+3mTG5UPx2QakFiZExeYVv
         nahbV31Ov9gsNAAK2uyibK9Fli/Ae9DgTk4fJ8CODXinJEBcfC6dRSp52gzhRyBam6Vs
         SvMg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798492098; x=1799096898;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=aJ9qiVbG2eP75XfodtgwOcmxrFEJBCMNJ1s5TJA/EVs=;
        b=Hi2OzkqKqUXt1mc2ZISYVfTRskZ1Quv/aUSzv2M07QG7uDQmHZ849VzoioYhFXcq5S
         chkFovEnP0YgXOVs9a9l5d2ZSAxuEyfom8/d8aRxUcMbJYxMWq2E5c2wh8qkwxegrXJ6
         nA/DAVh8L2jOQut9NCnQtQWAnhKASneJMiI6kVGCT0UX/P3WnCJVPY+gQI0EvAnLdrsq
         OhThafauPwyFI5mM9BJwiMdD96De/T+xvfEmB35Bt+h4WymOafLmZlUqB9M3k4THW0nd
         05SKlW4HG1EhWG2GbkJH9wW33Mp0Mh0CN7cxUGDC7jjkqk5r6uIsDSAcFmdbKYaJ9jLA
         boNA==
X-Gm-Message-State: AB4q+uF9wNJDkKKAn1FYH/x51sDZlp3gPxuldPec1gdLV2xO7Rs3EWOl
	j+G0lPNfnV0jXYnSK3zVetG/tmfeQjG7NvXy8w+0yagQ8lerAZbGwRVEKHuo1EmT
X-Gm-Gg: AZFdTZchRGs6a4o7Ahv4UPAt9jn1M0QAuuzU1iGJnnSA20w3INGU8f309VCqdsFjCCC
	wAr7LvtL0CgRpWUpVUf8/+5wHnRhwt+G2sJtnG9q66qks3bKOqxwohdBSoLZwhvve9hgcKR5ED7
	jvDTcq7M/MTveNuc186UdYpBqXBj2xr2FdECfb0vRR8YyPM5eFQ2sL/w2CJ0pwOcdDGHzN7etDq
	vK5fK8aD5QDfOHIYuBfGuZwz9tfa7BuDYErvNRcow7mqtJ6qnoFWAqYgpaWtBMDjZFlD+PIjreK
	eq1u9ghtRkOzKQ8x/wgITmqomRWtu4ei1nyUwdkvSbGmb9itaTJ8/hk0q/ncNZdu5busialCBHL
	qcse5Fu3zcSQ6CELc27ycN80V6jjg+rgy8XgpETf8SgcCITM68pHXR49dvFUnBmcSNauiNp59L0
	HaBMUd7gKeevCtAkbDZtbCPQ+/UfArClbJRJ9PaPisnkfbP1KjznGQ0Hq4uuErMgVPvBWmtqpEJ
	vOyJr6GBJipluDcJnpwjThiSbI8FnOCPeCtIKdJiNk+ot9IcffFadZ6hpkLFu9MTvQjJYI/LKsc
	Snlcchoq5qswA/j1weJ3UoWupVipFsvCqSv19khPafejNsgvFEViDJPhN+D7dHqZcIsZznTLwZV
	AB4MWieaeC2o7BV58uv8fVyNrpAC9g+uDeaEsEg6NB+dFFR+UQmXn77AJYnoc7IffY60II2Jghc
	Xmdx5gc4uEoX0lCOC3kb7Xq12kSL34HeXpD7I53WDWPM8pDmyMiw4H+jmYtJ7A7GCeehA0
X-Received: by 2002:a05:620a:461f:b0:94c:f0da:7ebc with SMTP id af79cd13be357-955a2ef31d8mr3932795385a.38.1798492097645;
        Mon, 28 Dec 2026 13:08:17 -0800 (PST)
Received: from fedora (ec2-52-70-167-183.compute-1.amazonaws.com. [52.70.167.183])
        by smtp.gmail.com with ESMTPSA id af79cd13be357-951df9f7de6sm2206175685a.26.2026.12.28.13.08.17
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 28 Dec 2026 13:08:17 -0800 (PST)
From: Stephen Smalley <stephen.smalley.work@gmail.com>
To: selinux@vger.kernel.org
Cc: plautrba@redhat.com,
	omosnacek@gmail.com,
	jason@perfinion.com,
	jwcart2@gmail.com,
	cathy.hu@suse.com,
	Stephen Smalley <stephen.smalley.work@gmail.com>
Subject: [PATCH 113/423] libsemanage: notice a changed CIL module with ignore-module-cache
Date: Mon, 28 Dec 2026 16:01:04 -0500
Message-ID: <20261228210648.3758819-113-stephen.smalley.work@gmail.com>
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

With "ignore-module-cache = true" in semanage.conf, or semodule -C,
"semodule --refresh" does not notice that a CIL module of the store
was replaced, as a package manager replaces one.  It exits with status
0 and leaves the policy that was built from the old module: rules that
the new module no longer has stay, and those that it adds are not
loaded, until something else has the policy rebuilt.

--refresh compares a checksum of the modules.  The CIL file of a
module is added to it only where the cache of CIL files is used, and
with the cache ignored only the compiled modules are, when they are
compiled.  A CIL module is not compiled, and its CIL file is its
source, not a cache.

Always add the CIL file of a CIL module to the checksum.  The checksum
of a store without ignore-module-cache does not change.

Reference: ANT-2026-KA3ZGTQP
Fixes: 286a679fadc4 ("libsemanage: optionally rebuild policy when modules are changed externally")
Signed-off-by: Stephen Smalley <stephen.smalley.work@gmail.com>
---
 libsemanage/src/direct_api.c                  |  10 +-
 libsemanage/tests/.gitignore                  |   1 +
 libsemanage/tests/Makefile                    |   6 +
 .../regression/test_refresh_cil_checksum.c    | 197 ++++++++++++++++++
 4 files changed, 212 insertions(+), 2 deletions(-)
 create mode 100644 libsemanage/tests/regression/test_refresh_cil_checksum.c

diff --git a/libsemanage/src/direct_api.c b/libsemanage/src/direct_api.c
index 16dcae929594..8c895bc86cc5 100644
--- a/libsemanage/src/direct_api.c
+++ b/libsemanage/src/direct_api.c
@@ -1287,8 +1287,14 @@ semanage_compile_hll_modules(semanage_handle_t *sh,
 		if (status != 0)
 			return -1;
 
-		/* RO sources can change independently of the writable CIL cache. */
-		if (!external_hll && !semanage_get_ignore_module_cache(sh)) {
+		/*
+		 * RO sources can change independently of the writable CIL
+		 * cache. A CIL module has no cache to ignore: its CIL file
+		 * is the source and semanage_compile_module() does not
+		 * checksum it.
+		 */
+		if (!strcasecmp(modinfos[i].lang_ext, "cil") ||
+		    (!external_hll && !semanage_get_ignore_module_cache(sh))) {
 			status = stat(cil_path, &sb);
 			if (status == 0) {
 				status = map_compressed_file(sh, cil_path,
diff --git a/libsemanage/tests/.gitignore b/libsemanage/tests/.gitignore
index ff28449b3d26..b6697cf82280 100644
--- a/libsemanage/tests/.gitignore
+++ b/libsemanage/tests/.gitignore
@@ -19,5 +19,6 @@ test-genhomedircon-default-root
 /test-check-ext-changes
 /test-port-legacy-range
 /test-setfiles-link
+/test-refresh-cil-checksum
 /test-hll-filter
 test-genhomedircon-conflict
diff --git a/libsemanage/tests/Makefile b/libsemanage/tests/Makefile
index 31cff8bfc62c..a474632565f6 100644
--- a/libsemanage/tests/Makefile
+++ b/libsemanage/tests/Makefile
@@ -40,6 +40,7 @@ clean distclean:
 	rm -f test-ro-store-commit-num
 	rm -f test-check-ext-changes
 	rm -f test-setfiles-link
+	rm -f test-refresh-cil-checksum
 	rm -f test-pending-user
 
 test: all test-genhomedircon-parent test-ro-store-policydb test-read-lock-release test-install-stale-disabled test-ro-store-clear test-genhomedircon-user-home test-genhomedircon-default-root test-pending-user test-genhomedircon-minuid test-genhomedircon-conflict
@@ -64,6 +65,7 @@ test: all test-genhomedircon-parent test-ro-store-policydb test-read-lock-releas
 	./test-check-ext-changes
 	./test-port-legacy-range
 	./test-setfiles-link
+	./test-refresh-cil-checksum
 	./test-hll-filter
 
 test-config-empty: regression/test_config_empty.c ../src/libsemanage.a
@@ -144,6 +146,10 @@ test: test-setfiles-link
 test-setfiles-link: regression/test_setfiles_link.c ../src/libsemanage.a
 	$(CC) $(CPPFLAGS) $(CFLAGS) $(LDFLAGS) -o $@ $^ $(LDLIBS)
 
+test: test-refresh-cil-checksum
+test-refresh-cil-checksum: regression/test_refresh_cil_checksum.c ../src/libsemanage.a
+	$(CC) $(CPPFLAGS) $(CFLAGS) $(LDFLAGS) -o $@ $^ $(LDLIBS)
+
 test: test-hll-filter
 test-hll-filter: regression/test_hll_filter.c ../src/libsemanage.a
 	$(CC) $(CPPFLAGS) $(CFLAGS) $(LDFLAGS) -o $@ $^ $(LDLIBS)
diff --git a/libsemanage/tests/regression/test_refresh_cil_checksum.c b/libsemanage/tests/regression/test_refresh_cil_checksum.c
new file mode 100644
index 000000000000..0c523b625840
--- /dev/null
+++ b/libsemanage/tests/regression/test_refresh_cil_checksum.c
@@ -0,0 +1,197 @@
+/* SPDX-License-Identifier: CC0-1.0 */
+#define _GNU_SOURCE
+#undef NDEBUG
+#include <assert.h>
+#include <ftw.h>
+#include <limits.h>
+#include <stdio.h>
+#include <stdlib.h>
+#include <string.h>
+#include <sys/stat.h>
+#include <unistd.h>
+#include <semanage/semanage.h>
+
+#define STORE "refresh"
+#define PKG_CIL "var/lib/selinux/" STORE "/active/modules/400/pkg/cil"
+
+/* Helpers are stubbed out: the test never labels files or loads policy. */
+static const char semanage_conf[] = "module-store = direct\n"
+				    "bzip-blocksize = 0\n"
+				    "disable-genhomedircon = true\n"
+				    "relabel_store = false\n"
+				    "[setfiles]\n"
+				    "path = /bin/true\n"
+				    "[end]\n"
+				    "[sefcontext_compile]\n"
+				    "path = /bin/true\n"
+				    "[end]\n";
+
+static char base_cil[] =
+	"(handleunknown allow)\n"
+	"(mls true)\n"
+	"(sid kernel)\n"
+	"(sidorder (kernel))\n"
+	"(sensitivity s0)\n"
+	"(sensitivityorder (s0))\n"
+	"(class file (read write))\n"
+	"(classorder (file))\n"
+	"(typeattribute cil_gen_require)\n"
+	"(roleattribute cil_gen_require)\n"
+	"(type kernel_t)\n"
+	"(role object_r)\n"
+	"(roletype object_r kernel_t)\n"
+	"(user system_u)\n"
+	"(userrole system_u object_r)\n"
+	"(userlevel system_u (s0))\n"
+	"(userrange system_u ((s0) (s0)))\n"
+	"(userprefix system_u user)\n"
+	"(selinuxuserdefault system_u ((s0) (s0)))\n"
+	"(sidcontext kernel (system_u object_r kernel_t ((s0) (s0))))\n"
+	"(allow kernel_t kernel_t (file (read)))\n";
+
+/* The two versions of a packaged CIL module; each declares its own boolean. */
+static char pkg_v1_cil[] = "(boolean pkg_v1 false)\n";
+static char pkg_v2_cil[] = "(boolean pkg_v2 false)\n";
+
+static char root[] = "/tmp/semanage-refresh-XXXXXX";
+static char store[] = STORE;
+
+static void write_file(const char *relpath, const char *text)
+{
+	char path[PATH_MAX];
+	FILE *fp;
+
+	snprintf(path, sizeof(path), "%s/%s", root, relpath);
+	fp = fopen(path, "w");
+	assert(fp);
+	assert(fputs(text, fp) >= 0);
+	assert(fclose(fp) == 0);
+}
+
+static void make_dir(const char *relpath)
+{
+	char path[PATH_MAX];
+
+	snprintf(path, sizeof(path), "%s/%s", root, relpath);
+	assert(mkdir(path, 0700) == 0);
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
+/*
+ * Every commit warns that genhomedircon is disabled and, unless run as root,
+ * that the store files could not be given to root.
+ */
+static void __attribute__((format(printf, 3, 4)))
+msg_handler(void *arg, semanage_handle_t *sh, const char *fmt, ...)
+{
+	(void)arg;
+	(void)sh;
+	(void)fmt;
+}
+
+static semanage_handle_t *open_store(int ignore_module_cache)
+{
+	semanage_handle_t *sh = semanage_handle_create();
+
+	assert(sh);
+	semanage_msg_set_callback(sh, msg_handler, NULL);
+	semanage_select_store(sh, store, SEMANAGE_CON_DIRECT);
+	semanage_set_create_store(sh, 1);
+	semanage_set_reload(sh, 0);
+	semanage_set_check_contexts(sh, 0);
+	semanage_set_ignore_module_cache(sh, ignore_module_cache);
+	assert(semanage_connect(sh) >= 0);
+	return sh;
+}
+
+static void close_store(semanage_handle_t *sh)
+{
+	assert(semanage_disconnect(sh) >= 0);
+	semanage_handle_destroy(sh);
+}
+
+static void install_cil(semanage_handle_t *sh, const char *name, char *cil)
+{
+	int rc = semanage_module_install(sh, cil, strlen(cil), name, "cil");
+
+	assert(rc >= 0);
+}
+
+static int bool_exists(semanage_handle_t *sh, const char *name)
+{
+	semanage_bool_key_t *key = NULL;
+	int exists = -1;
+
+	assert(semanage_bool_key_create(sh, name, &key) >= 0);
+	assert(semanage_bool_exists(sh, key, &exists) >= 0);
+	semanage_bool_key_free(key);
+	return exists;
+}
+
+/*
+ * Install the base policy and version 1 of the package, let a package
+ * manager replace the module's CIL file in the store, and refresh.
+ */
+static void test_refresh(int ignore_module_cache)
+{
+	semanage_handle_t *sh;
+
+	sh = open_store(ignore_module_cache);
+	assert(semanage_begin_transaction(sh) >= 0);
+	install_cil(sh, "base", base_cil);
+	install_cil(sh, "pkg", pkg_v1_cil);
+	assert(semanage_commit(sh) >= 0);
+	assert(bool_exists(sh, "pkg_v1") == 1);
+	assert(bool_exists(sh, "pkg_v2") == 0);
+	close_store(sh);
+
+	/* A refresh of an unchanged store leaves version 1 in place. */
+	sh = open_store(ignore_module_cache);
+	semanage_set_check_ext_changes(sh, 1);
+	assert(semanage_begin_transaction(sh) >= 0);
+	assert(semanage_commit(sh) >= 0);
+	assert(bool_exists(sh, "pkg_v1") == 1);
+	assert(bool_exists(sh, "pkg_v2") == 0);
+	close_store(sh);
+
+	write_file(PKG_CIL, pkg_v2_cil);
+
+	/* A refresh after the external change rebuilds it from version 2. */
+	sh = open_store(ignore_module_cache);
+	semanage_set_check_ext_changes(sh, 1);
+	assert(semanage_begin_transaction(sh) >= 0);
+	assert(semanage_commit(sh) >= 0);
+	assert(bool_exists(sh, "pkg_v1") == 0);
+	assert(bool_exists(sh, "pkg_v2") == 1);
+	close_store(sh);
+
+	printf("CIL module refresh, ignore-module-cache=%d: passed.\n",
+	       ignore_module_cache);
+}
+
+int main(void)
+{
+	assert(mkdtemp(root));
+	make_dir("etc");
+	make_dir("etc/selinux");
+	make_dir("var");
+	make_dir("var/lib");
+	make_dir("var/lib/selinux");
+	write_file("etc/selinux/semanage.conf", semanage_conf);
+	assert(semanage_set_root(root) == 0);
+
+	/* Both cases share the store: installing version 1 starts each one. */
+	test_refresh(0);
+	test_refresh(1);
+
+	assert(nftw(root, remove_entry, 16, FTW_DEPTH | FTW_PHYS) == 0);
+	return 0;
+}
-- 
2.56.1

