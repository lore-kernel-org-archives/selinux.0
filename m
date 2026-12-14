Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.160.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797275864;
	b=pJQVpkCOXIFLILyia1YG2UQr69x2SJbGL4vnVu7kVQwALr6GLQPT94WqDj2UwQSLNstv
	 K2xtJmNcrFZFTmVPq+CUMbxu0YLm3jzvvT199hxdnndFy54LpKdiu13iKxGN6feHRzRrR
	 8iw8PEhEBy4gBWn7UMEnnNwT6O2YK7ctN3V1Srqs/tfaYiGDb7Bk2X1elniw3ykxImp5y
	 fj9+dUISP43IG/zzc7L/K9whxtaSDzpDhYOA+qd1Xag8NYmBuvaI7AmjQErSykmoOA7kv
	 QnGLN/Z5FNcu4epdQ4ejZ1r/a6GEHzX6c1Dx2/9d/TVqfCxA5GDPFAAtFR17d1ikn8g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797275864;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=zpr6WYgAX7pFmKQ2pxZnmcTCNdo0/L4vo3TgyEVZRr8=;
	b=nakxWvdQK5KsY4MIWwl44x3bpca60Mc/jZfmvRgHXVfmPwFS0fTmhF05p3gz4vVRDWHY
	 GezNWs7pYdg0Uhmgyb9hvoIww8coLOZD5vN5ZVvbEh2nEVYu10xxs4DAPw9kw2w29isyZ
	 EpYKw8AEBXM8uYDNfpZfxsNArjN4sI1GwgXhOBcyNUWMJw2MqEHWmeRtdh3O0TA2FySuK
	 jjWrdznj1ZNppZ/XnnasOOWUB2n9ilwrLOJxCNHLIAvvKSW4wBZSd769AZKOdt+cxfDTL
	 K7Y2QwmFA1zwPw/xnzaQNDkyyWHopkhmlKWOS0F+V5qMPH3JAgu+MEYP8pGcX7/bqhg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=JPE27uFD;
	arc=none smtp.remote-ip=209.85.160.172
Received: from mail-qt1-f172.google.com (mail-qt1-f172.google.com [209.85.160.172])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B4686606A32E
	for <selinux@vger.kernel.org>; Mon, 14 Dec 2026 19:17:43 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B4686606A32E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=JPE27uFD
Received: by mail-qt1-f172.google.com with SMTP id d75a77b69052e-55f5a373d85so18829641cf.2
        for <selinux@vger.kernel.org>; Mon, 14 Dec 2026 11:17:43 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797275863; x=1797880663; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=zpr6WYgAX7pFmKQ2pxZnmcTCNdo0/L4vo3TgyEVZRr8=;
        b=JPE27uFDCffyVypHAze614kUi+DN7ssKH7tuG+DVAttk5hK3EelbJO3aU4tP2tOY9c
         8BXbL+Y0ZrK/1EN2QmJih57asxIPTi/kvWLRj64FnWIt276aAhZiEFPPsG7+nUZtKMnc
         MjlOmydsH0BJGxdz4e9UNX2skQrjgNpxPvbG5FqWNaYWW0Nj38kGDDMsu/LDy+WoBc42
         aNBIz7Cr7chtPH0vH4m0b24rEhV/w/AJ/FdLn5A+PViDoCBZ2G+esuPVi92B2p/vIcsx
         kXx6va5nJ9SyAraRpAja520TsPsBFmPM0bnaqvpVindj5EPzAV48QyFUjkOvSXk3wCXy
         rzCw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797275863; x=1797880663;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=zpr6WYgAX7pFmKQ2pxZnmcTCNdo0/L4vo3TgyEVZRr8=;
        b=FekxYl+b/9OlhAAQCBgqIcG8komL5dm0T02PJCQfgqom2z31JwwUCdMu50LMGb/UQM
         nkRcszQcsg8YJPzCs35wEJvatjy6KoE8oiez8wVElBZTPrLvNCscIj1gh2e9oTqqQMxD
         tPUOaDgccPHbBGzoGsejupoFvHPDA4Ek2BJaPkOjKcEYt+nrlYCWXRev4a0y8QIgMP+S
         0CZTNOXY4TOXTeMk9rBq5fEZ7zPjoV/Tm+yiMEY6o890FM44YTVZd3gFFTZUd7Bzandi
         mSwvoXl27xFvdaxHFz/NFTI+uVdQG/I4xuSqmoiBhdcGYnBxN+nuGMY8PdRoiLD8TjCe
         vepQ==
X-Gm-Message-State: APuU4Z9YrivNzKpOB6CuVA5a7kpC6JET9JR+5I81hA+srCX3r8Wo15jD
	cLkXThSesYofb+PN6/uSYg/3SMkESH0tyLr1hJ3XZfBHnfZk3VIIvRLYb60dVEJv
X-Gm-Gg: AZFdTZdKVfPtqmAclGMubLsPsNZ6TrYCIo5YlTdz4RY85xzi/GcR3lBM5ztfnvcoK6i
	vam08OpSO7gbSQw2qx0T7ohLhGAONPv/LJo09/TiQCgeU6cWCAa5g5xLz4n5Wx0SS30C3wt9ewn
	OXCXaNrLdpMIWc4nl9pMGaLs8JLh/I8Ob6i95EgYCyaVLhWOS9+4SJMi3BabfofArtabIfgtSpw
	Xkq99/FhtgEvoBFARGa51PKMvqWHU3e9NL1n6ZMsO2DaABiUFKkB0vl7PKKK2U9QjkqSLaYD/U2
	CwJozR9oo0U5SJXpI6UZ9FggfWrMm8ShI8Pfk8Pj805emejTMDtnMoEgTlS8eHWxKsr1lqoPAog
	x4RybVkmlvSyqJIv+EnE04nWSXbByySZ9ncTaPbrOGeTLhnUHwAhoWRIeoUG0iLdpQ6pT5kwZUZ
	0jWf8NHOzStTj/S9rcaKioPRsgSk1b7lpC/HpmAKnP/ibEoxdrRkqevxR74VixL/IOKE/LOfXrA
	7lX3PfHYE+xo54+Enm2u8NyAMWUkIysRkGdPx/stzHepabajxDFL2AijYU0ag8FdLFkFRpyMkCz
	iWbBfPMrhjVCrZ7LUD+M1ugPQ2i5j4D5acL8v+gMEsjFtHncRpH9OcGCMZrLDfrv4Y0bNQ8o5x4
	KP1aCXnXvOZk/WJV30WPfuvfNvpI/YTQqGivMvMpZ2vTKsixeThBEJbny3zfZkpD2MLIjyLDD9N
	q92g4CqEGowgMKAMleIYsUo91HYbmKlxoveVHH0R0Wv/jjhdwAp/nfrepjKZywWFRPocXm
X-Received: by 2002:a05:622a:4fcd:b0:560:2bff:4e44 with SMTP id d75a77b69052e-5602bff54ecmr17209301cf.55.1797275862505;
        Mon, 14 Dec 2026 11:17:42 -0800 (PST)
Received: from fedora (ec2-52-70-167-183.compute-1.amazonaws.com. [52.70.167.183])
        by smtp.gmail.com with ESMTPSA id d75a77b69052e-55f2fd49a91sm47384401cf.13.2026.12.14.11.17.42
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 11:17:42 -0800 (PST)
From: Stephen Smalley <stephen.smalley.work@gmail.com>
To: selinux@vger.kernel.org
Cc: Stephen Smalley <stephen.smalley.work@gmail.com>
Subject: [RFC PATCH 07/33] libsemanage: look up the installed module before writing the new one
Date: Mon, 14 Dec 2026 14:16:35 -0500
Message-ID: <20261214191702.217800-7-stephen.smalley.work@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261214191702.217800-1-stephen.smalley.work@gmail.com>
References: <20261214191702.217800-1-stephen.smalley.work@gmail.com>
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

