Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.160.179
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797276835;
	b=ZMsbBI2JJcEcpf8BZ3OpCiIlZXsL0hFU0cAta37kajpKKWay7VLVg27CQA6HaHqIm6eP
	 lHPrOL1xbjXAcqtdu/HmU4SbMrg/msgNl4lNnwF24giTW8m+IL+K1t4bHXhX8HJFe5WL3
	 R5YkR6vcVUIVsnilS/xC0gV0A4pXfV1IRseRL+wE+UNDvR31fTu1WRz+jbtxTd/gPdPca
	 M/u2GKWNRIHuyt9Ehfp7IS6FU38zKogXNdTO7s0xsJfWP3+jhYalrQz4iayzbgYMDTjW+
	 NH8eMdlLRMlB7/57a9RVSE4ywZ0xzsCx8HowkAUqV2+qF9NiNL7rVWvFPQyEtc8kyfg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797276835;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=zpr6WYgAX7pFmKQ2pxZnmcTCNdo0/L4vo3TgyEVZRr8=;
	b=mVDSpsI/vdx7YQK5cgUdb2fF/MBqxC6Purzt4CsGv+bHWXGI0MDV87la86Yf68tRmz7Q
	 3fjb+rbxmHdbYZ/TYew41TRr1eCItuhfgpdCiontx1xsQWYqUmppJXpRmUx1AgUXbxDEm
	 xexWYXxDJEaDv8k9EGQDdK14BzxM+ZW61M4NZd2BEVNK7veaF41rthYhy/UGCvHNY/VQV
	 Ixq81uVOCiZDWQkl1atgy25vM/0Fuo65iaJMZRdQHuSPBnDnt566b1uc9Vuwvk2xzleN1
	 mZzBGTWO5ow2U9jVopK9duIyYy4zg7xrOgVbnrwU+6dZGDWejBRz9BlTmq9aO3H9miA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=fLcHBA08;
	arc=none smtp.remote-ip=209.85.160.179
Received: from mail-qt1-f179.google.com (mail-qt1-f179.google.com [209.85.160.179])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5D50E606A321
	for <selinux@vger.kernel.org>; Mon, 14 Dec 2026 19:33:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5D50E606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=fLcHBA08
Received: by mail-qt1-f179.google.com with SMTP id d75a77b69052e-53634b8328eso33091151cf.0
        for <selinux@vger.kernel.org>; Mon, 14 Dec 2026 11:33:55 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797276834; x=1797881634; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=zpr6WYgAX7pFmKQ2pxZnmcTCNdo0/L4vo3TgyEVZRr8=;
        b=fLcHBA08deT4pgMYoW10xOOBNJ7PBffhBx5pf4uHnM3wyyMBXU1r0rGWtKm3f09GDg
         QfaWHlI15XCQpQ28xb2SQXLiX41F1vve+rDqG8H2IrmL5eCtbVZ7F0gpQUoQj1XCeH3U
         6vaMyDR9tA1OpmbjvF4CjZN0x/NCZT8XtZ53fjU7lsbfUiYORYAsqr/nqKIX+tjVIh+I
         anyR1Ys/4s3hhv/+uwejzPz34uJF2vh+QQK10bki0B+Rtm6HcldKxaHNPYFhfMIpdNym
         75bcbnktdt8u0FgKtjnPChK/17bcKt4uAyft/fypXshi4iRwEWcgNpf1PUx8ptbZcO7v
         XWPg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797276834; x=1797881634;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=zpr6WYgAX7pFmKQ2pxZnmcTCNdo0/L4vo3TgyEVZRr8=;
        b=wnfN5wXHBNbojzpc0jjiJXrhWGGdkWagaPO9cvbCesVu2s8f0iQVl3P743v0hF+xn/
         RoJxTHxXhBfcR4nkDUWsNQCehuVIqFcbpwYkkiSZOeNQ9/5pE2SGLTGp2E1opuode6fP
         vK1C0kYzX5B9/HH6958hfKFRHNfVGi7gVu5PjMwLkwRMHK8/8JRkEKvz2ZBSJzPtU6uG
         IxZDDinELt3XGUgZLNXszEyxF89Fi9pOHH2xO+RwTigObcWJn9KPhk8GgeXWaSaLGorv
         YTVB2KNgIBONl7qcieFDW53j+sMmUz8CXKKdSeFZFmT5wBlwczt9UKyUYZyutgcFAvxr
         k+nA==
X-Gm-Message-State: APuU4Z/Is4Svcvk4Mzb+SJy1xXcv03Sbio+COJvE8DDMRcJ4wCjbXApq
	JR0asKuWFfU7xGgIQe+koTc3FTeglvvWyur3jHeCjRI+E8ukRVO2Dy8SVX6Ysb/I
X-Gm-Gg: AZFdTZffJFNkFuqwf1KZQukVLwSVSrpNdW0xsgLVr6HN356KVE1ml44erZcQWqlAOH3
	MLalKTf96vqD+1M1KO8pFlBdXO+FgAgm19zjkD830cipBruI/H0bMEPRkejX8bfwCzBXwNRyZ+w
	D9qB/dLq8Oqug/642VEtUluywemZmIizVAYKWOGI9xFOd/w5ENsgtajY8YCJioKooYJwSlEE93Q
	OTl/Gx8FVdJIDnhG3FNT3rbSx3owt2XfOlWTmmpX6NFcu4X6iE8ACgrUtDAjg00IhP8/dKUJCKp
	XlnqutwZ7a+m0MciFr/deYfph57gtKGI7dhlhJ+CVLxMgi7JRmwFcfFcCDCd3HGEKssabWWnyYT
	jnesrOEd9jibkAbVLph278fYlO/Bjzx9AhkMjHrTk4HdHGxsNbLo98drJXD1gKeW5xK6g063UAz
	3hcxCnULPqEs+4YZjlIjaVCZfXHdu1CDgIPkTE+CzOPaUuDE24W5/xRzHsYGN0+7NsSVb6YhN0e
	OypM2ocbExmMbQbZhYj5mG82Y6I+72oWyelsftz59kifFXm4GTmvfuXjLosrFi89isrrLZJEYmW
	KG3yql3zdEataDF46Bv33NLhSm582+K51TCkjaYhBDb31WGQzgZxuDVHKTWmGdQsekRuhMDpnF7
	HEfs97myJQOyjOeAx6fGx9OcZ57OHLOiEzDBV8BXKgDDaVDy2JLy3WHx9LRVXwhS1IeRXFU4uqT
	mVkpV8sva4195cu7Fdf+F4jjjawzubbBrNizcSdHBAV3BgrGVRJ6OyqdfbwFZqj4QK8mFN
X-Received: by 2002:ac8:5fc9:0:b0:55d:330f:e2d5 with SMTP id d75a77b69052e-55eab5a3f65mr143864651cf.35.1797276834255;
        Mon, 14 Dec 2026 11:33:54 -0800 (PST)
Received: from fedora (ec2-52-70-167-183.compute-1.amazonaws.com. [52.70.167.183])
        by smtp.gmail.com with ESMTPSA id d75a77b69052e-55f2a4e198esm47996151cf.3.2026.12.14.11.33.53
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 11:33:53 -0800 (PST)
From: Stephen Smalley <stephen.smalley.work@gmail.com>
To: selinux@vger.kernel.org
Cc: Stephen Smalley <stephen.smalley.work@gmail.com>
Subject: [RFC PATCH v2 07/33] libsemanage: look up the installed module before writing the new one
Date: Mon, 14 Dec 2026 14:32:26 -0500
Message-ID: <20261214193253.234257-7-stephen.smalley.work@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261214193253.234257-1-stephen.smalley.work@gmail.com>
References: <20261214193253.234257-1-stephen.smalley.work@gmail.com>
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

semanage_direct_set_module_info() gives a module that is installed
without an explicit enabled status the status of the module of that
name that is already installed, and enables it when there is none.
The lookup for the installed module ran after the directory and the
lang_ext file of the new module had been written, so it always found
the module being installed and took its status from
modules/disabled/<name>, whether or not a module of that name existed
before.

With ro-store-root that file can outlive its module: a module of a
read-only store is disabled in the writable store and a later vendor
update drops the module, without semanage_direct_remove_key() ever
being called for it. semodule -i of a module of that name then
succeeds without a message and leaves the new module disabled, so its
rules and file contexts are missing from the policy. The "will be
disabled after install" warning of semanage_direct_install_info() is
not printed because its lookup runs before anything is written and
correctly finds no module. ro-store-root, and with it this case, is
new in 3.12-rc1 (commit a5190d4eab56).

Do the lookup before the module is written. With no module of that
name installed the new module is enabled and
semanage_module_set_enabled() removes the stale disabled file. A
module that replaces or overrides a disabled one is left disabled as
before.

If the only disabled file for the name is in a read-only store, the
installation now fails with the existing "is disabled by the read-only
store" error instead of silently installing a module that cannot be
enabled.

Add a standalone regression test that installs a module over a stale
disabled file and over disabled modules in the read-only and in the
writable store. It fails without this fix.

Fixes: d4048fa52268 ("libsemanage: get/set module info and enabled status")
Reference: ANT-2026-4PE9KW46
Signed-off-by: Stephen Smalley <stephen.smalley.work@gmail.com>
---
 libsemanage/src/direct_api.c                  |  48 +++---
 libsemanage/tests/.gitignore                  |   1 +
 libsemanage/tests/Makefile                    |   7 +-
 .../regression/test_install_stale_disabled.c  | 146 ++++++++++++++++++
 4 files changed, 180 insertions(+), 22 deletions(-)
 create mode 100644 libsemanage/tests/regression/test_install_stale_disabled.c

diff --git a/libsemanage/src/direct_api.c b/libsemanage/src/direct_api.c
index 18ff7d0afa9c..5bda2f05e56e 100644
--- a/libsemanage/src/direct_api.c
+++ b/libsemanage/src/direct_api.c
@@ -2650,6 +2650,33 @@ semanage_direct_set_module_info(semanage_handle_t *sh,
 
 	sh->modules_modified = 1;
 
+	ret = semanage_module_key_set_name(sh, &modkey, modinfo->name);
+	if (ret != 0) {
+		status = -1;
+		goto cleanup;
+	}
+
+	if (modinfo->enabled == -1) {
+		/* default to enabled */
+		enabled = 1;
+
+		/*
+		 * Check if a module is already installed. This must be done
+		 * before the module is written below: afterwards the lookup
+		 * always finds the module being installed, which would then
+		 * inherit a stale disabled file left behind by a module that
+		 * no longer exists in any store.
+		 */
+		ret = semanage_module_get_module_info(sh, &modkey,
+						      &modinfo_tmp);
+		if (ret == 0) {
+			/* set enabled status to current one */
+			enabled = modinfo_tmp->enabled;
+		}
+	} else {
+		enabled = modinfo->enabled;
+	}
+
 	/* check for modules path, create if missing */
 	path = semanage_path(SEMANAGE_TMP, SEMANAGE_MODULES);
 
@@ -2712,27 +2739,6 @@ semanage_direct_set_module_info(semanage_handle_t *sh,
 		goto cleanup;
 	}
 
-	ret = semanage_module_key_set_name(sh, &modkey, modinfo->name);
-	if (ret != 0) {
-		status = -1;
-		goto cleanup;
-	}
-
-	if (modinfo->enabled == -1) {
-		/* default to enabled */
-		enabled = 1;
-
-		/* check if a module is already installed */
-		ret = semanage_module_get_module_info(sh, &modkey,
-						      &modinfo_tmp);
-		if (ret == 0) {
-			/* set enabled status to current one */
-			enabled = modinfo_tmp->enabled;
-		}
-	} else {
-		enabled = modinfo->enabled;
-	}
-
 	ret = semanage_module_set_enabled(sh, &modkey, enabled);
 	if (ret != 0) {
 		status = -1;
diff --git a/libsemanage/tests/.gitignore b/libsemanage/tests/.gitignore
index af2b90c2729b..c3b06b671ac7 100644
--- a/libsemanage/tests/.gitignore
+++ b/libsemanage/tests/.gitignore
@@ -1,6 +1,7 @@
 libsemanage-tests
 *.policy
 test-genhomedircon-parent
+test-install-stale-disabled
 /test-config-empty
 test-ro-store-policydb
 /test-ro-store-self
diff --git a/libsemanage/tests/Makefile b/libsemanage/tests/Makefile
index 2cb3abce9b6a..000510907d92 100644
--- a/libsemanage/tests/Makefile
+++ b/libsemanage/tests/Makefile
@@ -25,14 +25,16 @@ clean distclean:
 	rm -f test-genhomedircon-parent test-ro-store-policydb
 	rm -f test-ro-store-self
 	rm -f test-read-lock-release
+	rm -f test-install-stale-disabled
 
-test: all test-genhomedircon-parent test-ro-store-policydb test-read-lock-release
+test: all test-genhomedircon-parent test-ro-store-policydb test-read-lock-release test-install-stale-disabled
 	./$(EXECUTABLE)
 	./test-config-empty
 	./test-genhomedircon-parent
 	./test-ro-store-policydb
 	./test-ro-store-self
 	./test-read-lock-release
+	./test-install-stale-disabled
 
 test-config-empty: regression/test_config_empty.c ../src/libsemanage.a
 	$(CC) $(CFLAGS) $(LDFLAGS) -o $@ $^ -Wl,--wrap=strdup $(LDLIBS)
@@ -51,6 +53,9 @@ test-genhomedircon-parent: regression/test_genhomedircon_parent.c ../src/genhome
 test-ro-store-policydb: regression/test_ro_store_policydb.c ../src/libsemanage.a
 	$(CC) $(CPPFLAGS) $(CFLAGS) $(LDFLAGS) -o $@ $^ $(LDLIBS)
 
+test-install-stale-disabled: regression/test_install_stale_disabled.c ../src/libsemanage.a
+	$(CC) $(CFLAGS) $(LDFLAGS) -o $@ $^ $(LDLIBS)
+
 # Requires SWIG, Python development headers and the built shared library.
 PYTHON ?= python3
 .PHONY: test-python-module-buffer
diff --git a/libsemanage/tests/regression/test_install_stale_disabled.c b/libsemanage/tests/regression/test_install_stale_disabled.c
new file mode 100644
index 000000000000..c449a494b529
--- /dev/null
+++ b/libsemanage/tests/regression/test_install_stale_disabled.c
@@ -0,0 +1,146 @@
+/* SPDX-License-Identifier: CC0-1.0 */
+#ifndef _GNU_SOURCE
+#define _GNU_SOURCE
+#endif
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
+#define STORE "/store/targeted/active/modules"
+#define RO_STORE "/vendor/targeted/active/modules"
+#define MODULE_NAME "payroll"
+
+static char root[] = "/tmp/semanage-stale-disabled-XXXXXX";
+static char cil[] = "(type payroll_t)\n";
+
+static int remove_entry(const char *path, const struct stat *sb, int flag,
+			struct FTW *ftw)
+{
+	(void)sb;
+	(void)flag;
+	(void)ftw;
+	return remove(path);
+}
+
+static void remove_tree(const char *relative)
+{
+	char path[PATH_MAX];
+	struct stat sb;
+
+	snprintf(path, sizeof(path), "%s%s", root, relative);
+	if (lstat(path, &sb) == 0)
+		assert(nftw(path, remove_entry, 16, FTW_DEPTH | FTW_PHYS) == 0);
+}
+
+/* Create @relative below the test root, with every missing parent. */
+static void write_file(const char *relative, const char *text)
+{
+	char path[PATH_MAX];
+	FILE *fp;
+	char *p;
+
+	snprintf(path, sizeof(path), "%s%s", root, relative);
+	for (p = path + strlen(root) + 1; (p = strchr(p, '/')); p++) {
+		*p = '\0';
+		assert(mkdir(path, 0700) == 0 || access(path, F_OK) == 0);
+		*p = '/';
+	}
+	fp = fopen(path, "w");
+	assert(fp);
+	assert(fputs(text, fp) >= 0);
+	assert(fclose(fp) == 0);
+}
+
+static void ignore_messages(void *arg, semanage_handle_t *sh, const char *fmt,
+			    ...)
+{
+	(void)arg;
+	(void)sh;
+	(void)fmt;
+}
+
+/*
+ * Install MODULE_NAME with the default enabled status at @priority on
+ * top of the stores as they are on disk and return the status it ends
+ * up with in the transaction, which is then dropped.
+ */
+static int install_default(uint16_t priority)
+{
+	semanage_module_key_t *modkey = NULL;
+	semanage_handle_t *sh;
+	int enabled = -1;
+
+	sh = semanage_handle_create();
+	assert(sh);
+	semanage_msg_set_callback(sh, ignore_messages, NULL);
+	semanage_set_create_store(sh, 1);
+	semanage_set_reload(sh, 0);
+	semanage_set_store_root(sh, "/store");
+	semanage_select_store(sh, "targeted", SEMANAGE_CON_DIRECT);
+	assert(semanage_connect(sh) >= 0);
+	assert(semanage_begin_transaction(sh) >= 0);
+
+	assert(semanage_set_default_priority(sh, priority) == 0);
+	assert(semanage_module_install(sh, cil, strlen(cil), MODULE_NAME,
+				       "cil") == 0);
+
+	assert(semanage_module_key_create(sh, &modkey) == 0);
+	assert(semanage_module_key_set_name(sh, modkey, MODULE_NAME) == 0);
+	assert(semanage_module_get_enabled(sh, modkey, &enabled) == 0);
+	assert(semanage_module_key_destroy(sh, modkey) == 0);
+	free(modkey);
+
+	assert(semanage_disconnect(sh) >= 0);
+	semanage_handle_destroy(sh);
+
+	remove_tree("/store");
+	remove_tree("/vendor");
+	return enabled;
+}
+
+int main(void)
+{
+	assert(mkdtemp(root));
+	write_file("/etc/selinux/semanage.conf", "ro-store-root = /vendor\n");
+	assert(semanage_set_root(root) == 0);
+
+	/* No module of that name anywhere: installed enabled. */
+	assert(install_default(400) == 1);
+
+	/*
+	 * A read-only store module was disabled and the read-only store
+	 * has since dropped it. Only the disabled file is left in the
+	 * writable store, and it must not disable a newly installed module.
+	 */
+	write_file(STORE "/disabled/" MODULE_NAME, "");
+	assert(install_default(400) == 1);
+
+	/* A disabled read-only store module is overridden: stays disabled. */
+	write_file(RO_STORE "/100/" MODULE_NAME "/cil", cil);
+	write_file(RO_STORE "/100/" MODULE_NAME "/lang_ext", "cil");
+	write_file(STORE "/disabled/" MODULE_NAME, "");
+	assert(install_default(400) == 0);
+
+	/* A disabled writable store module is replaced: stays disabled. */
+	write_file(STORE "/400/" MODULE_NAME "/cil", cil);
+	write_file(STORE "/400/" MODULE_NAME "/lang_ext", "cil");
+	write_file(STORE "/disabled/" MODULE_NAME, "");
+	assert(install_default(400) == 0);
+
+	/* ... also when it is installed at another priority. */
+	write_file(STORE "/400/" MODULE_NAME "/cil", cil);
+	write_file(STORE "/400/" MODULE_NAME "/lang_ext", "cil");
+	write_file(STORE "/disabled/" MODULE_NAME, "");
+	assert(install_default(100) == 0);
+
+	remove_tree("");
+	printf("Stale disabled module files: 5 cases passed.\n");
+	return 0;
+}
-- 
2.56.1

