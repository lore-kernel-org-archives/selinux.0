Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.160.181
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796933608;
	b=djvbDGlDTc1JlQDEc9KWu4EgIaoOaQj0wqinpQh/GtyV/A94NMK0tsVI1i0Bkwp2rS5D
	 pwQWNDrYUBJvVmrOEHKytEuXYSiLw3sYSwgsB9JBLMx++IYCyYywAPpjfDTXr8d+Zjtmp
	 9WmHFbo2OAVO3XHYrnp+2eSrubnl8Ab+pJftShg1LiHFgFYD2lvSkhKBc5lApl0Qb5PBV
	 PQqD6z+eHmpKCz3Zk2aNPKfE0ebVlAjINfV4S9WjFCOjy1H3wl3Q3Y254QoYVpaCKKWf4
	 QCfLsGB678csLoQl4SxXQtAHU05qNjpwGIQgMu0XH44UMUfLRBJF8PriKpe7gxV78Wg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796933608;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=OxaI2WzajJMo7jsGrfn4Qrh9907Qljd/KhZuPlqWrkA=;
	b=X+lbl22Wp7Gx2fSR0Nz41ltzM+IJlLncEvLy0gN26q/YCLCGbC8zxXtaCTQjs99KtKf6
	 gQK1qWsMWxfI9Cf0W9dbjyu3HLxkTZnKCfxL5sYRLOX96p0O5LIeUqDl2Mzfw/win9DRt
	 EsSTe2cTAOitsRH6lnx85AdR5slJd/ma3w/b+Y3WBQjPH4i5kQ/DG8ONsz26rFeFiW8iN
	 sVTBLhJjrHmw1wUT/XBD6Dz0+PU2tyLIORmxh8T6q5yUOFq4dhK1i8JcI9QN2U8McOyv9
	 MwPzPqGK2CQCuDME6tZ9a19JYX+NQ4n3nqwocKGA2MlbdktGQAC5XwUd5dDukY8i1sw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=uzRA5ZWQ;
	arc=none smtp.remote-ip=209.85.160.181
Received: from mail-qt1-f181.google.com (mail-qt1-f181.google.com [209.85.160.181])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E1868606A336
	for <selinux@vger.kernel.org>; Thu, 10 Dec 2026 20:13:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E1868606A336
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=uzRA5ZWQ
Received: by mail-qt1-f181.google.com with SMTP id d75a77b69052e-5364d86f7f0so1222091cf.1
        for <selinux@vger.kernel.org>; Thu, 10 Dec 2026 12:13:27 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796933607; x=1797538407; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=OxaI2WzajJMo7jsGrfn4Qrh9907Qljd/KhZuPlqWrkA=;
        b=uzRA5ZWQ4v1ys6I8aw26oonOQEczFOIEexaxWKGzdCiJbO2/s0r5gy93jk6p8SwVHU
         SSr3AxSAv3UkSb6pjsFjmb+M1ihxy/VUauDBmyiEtfvKJdQUtxsfcT72va+jt7vdyUNe
         3hf1EL5DlUGhkoAAmG1zFcK40D6hihoQauKIpHOzSIaJLhdpMceUpt8tfXc3CqsBzF/Y
         e5KSqPMT/M0usklSz0RtARHjIoOLcvxJ3a2jWQR8sppVqQD7V/eIKOQJdg8eQlg43SnW
         stOXV0bqVe1kyJvayqpA/CIbfR0dMMvGl5SApEoj6ZB4FpalIPmrlmxa51ktJpFWwpaz
         dctA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796933607; x=1797538407;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=OxaI2WzajJMo7jsGrfn4Qrh9907Qljd/KhZuPlqWrkA=;
        b=dx8/YAvYLJhnJVLo9lz0QWx+iIw7CzKIqelkgi0XRsHDS3HnUu2S/b5uOrAke7hSOW
         Lf4y32lWhk4iAnESekpRrofDYOFmroUrIvH4CxTh784+RBwogLKK3XU9tP4Fvy0YFMtD
         XEyVPFMX37OLlobKYTwkvY7gDdKXi5xUEfeoZIMyHrlbGbkJogHuuRvf7lcSfGkmhcVw
         IILYgfg6lNkAGIaMUFsC1CmAQQZHq73YyQQH/k+TQGOBbNumI/3AN3dGkTheE09XHUm6
         iGl/WsRsJcKms9rowdZWQQW7kqs7aSuTOPQoXtMCPIJpr9FC3sd9jOvdFyjwx93WELTX
         x46A==
X-Gm-Message-State: APuU4Z9c7ttf6ItEeDjeIkeE9ViJRvtyamn+Y9ZtVSvBEgXaKRrW5xhJ
	B7t5N8/v/uUNL1RXW/QG+uJu1/VWw9us4VfvL3QbIu9/gxw0HrMzMfJzZBSUqRoe
X-Gm-Gg: AZFdTZe8fo/7KsBb+9CzXQrUljkEqHZ2Uv+QtCKD7wIZmFNgi1mSo0q2Bbs4vwNeLGq
	iOkCvRWFr9UuzpGUEAUWfPi/H5uIEcwxWWC/MOv4w4J7h2Y/sYD/YRxYp9CZcYhpJLqeKLoTfXJ
	6L7n2wM+aw3+6b6sDhL8d1pCWuJZqX99dYDhT/KRw68AZ66g631aekPTOkuU1Bj/Y9YiK+sdKKe
	QYf/IIsDNl0GDW0SVFlSWKyVBOVzSZEGEN6d2jASNR81/6JX/YiMgP8RbjHi87oZOcTdk7Olu5W
	nmFVZ2AgSiLWkx6j8dRwpVC0dMBg8qDYEx3YdqlHU1I8xaOjdRlui5MropB/UGYW0oz/ngfmDLI
	Il/iE52MnLCF+/QQgz1vQEgGq7hn9lcArzCIzVBgMFmW1cjHD7gwYSTykU/TRZBIrG/aAyZsZ1q
	Jx/Z2yNMxGY28zCMZ7YA9wzWlfHOnzOvgxUitHnmNJefXCP86ZkKm2RpdgFrUocEmLCxlee0BKP
	ZJpZXCv3GAACOSruSzuhredCtlixcnyEcW5HKDsvP/iJpGWmRApaRwN1ON3P/SXexfMeKlftULv
	q+noMbX4E5o1mOFHPSWDqZj2cl3SoxwgMhjR1UQON7/oc89zoBSiHA56NdAOBB0nXWT+k5/Sd3q
	chScpDGtS2DVDO04jwy/74KeI/1XQzQdACGCoR/Y2HDZwe2IeJGIuj67RY9btoCTmyNuDdhYlEb
	LvyahfhcV2UMYOG7qYcarRRybYTkZMk8YB01We5T6j2bdIvQ0=
X-Received: by 2002:ac8:5755:0:b0:537:cc9a:a8fb with SMTP id d75a77b69052e-55e990cf273mr13237021cf.33.1796933606821;
        Thu, 10 Dec 2026 12:13:26 -0800 (PST)
Received: from fedora (ec2-52-70-167-183.compute-1.amazonaws.com. [52.70.167.183])
        by smtp.gmail.com with ESMTPSA id d75a77b69052e-55e9a78f1b2sm1545971cf.23.2026.12.10.12.13.26
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 12:13:26 -0800 (PST)
From: Stephen Smalley <stephen.smalley.work@gmail.com>
To: selinux@vger.kernel.org
Cc: plautrba@redhat.com,
	omosnacek@gmail.com,
	jason@perfinion.com,
	jwcart2@gmail.com,
	cathy.hu@suse.com,
	Stephen Smalley <stephen.smalley.work@gmail.com>
Subject: [PATCH 7/9] libsemanage: skip a ro-store-root that is the writable store
Date: Thu, 10 Dec 2026 15:13:06 -0500
Message-ID: <20261210201308.28330-7-stephen.smalley.work@gmail.com>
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

ro-store-root may name the store that is being written to. A vendor
that ships /usr/lib/selinux/semanage.conf with

    ro-store-root = /usr/lib/selinux

and maintains that store at image build time with
"semodule -S /usr/lib/selinux" gets exactly that, as does a
ro-store-root that repeats store-root. semanage_init_ro_store_paths()
then registers the writable store as a read-only fallback for itself,
so within a transaction every lookup that misses in the sandbox falls
back to the ACTIVE tree of the same store, which the sandbox is about
to replace.

As a result "semodule -r NAME" succeeds and NAME is no longer listed,
but the kernel policy built and installed by that very commit still
contains NAME's rules, until something else rebuilds the policy.
Likewise "semodule -e NAME" after "semodule -d NAME" is refused with
"disabled by the read-only store", because the marker removed from the
sandbox is found again in ACTIVE.

Do not register a read-only root whose store directory is the writable
store, compared by name and, to cover a trailing slash or a symbolic
link, by device and inode. With only such roots listed the behavior is
that of an unset ro-store-root; other listed roots keep their order.

Add a standalone regression test that lists the writable store root
under three names in front of a real read-only root and checks that
only the latter is registered, and that a module removed in a
transaction is no longer listed in it while the read-only root's
module still is.

Fixes: 50ea7ade2b2f ("libsemanage: accept a list of read-only fallback store roots")
Reference: ANT-2026-L31PZ5MG
Signed-off-by: Stephen Smalley <stephen.smalley.work@gmail.com>
---
 libsemanage/man/man5/semanage.conf.5          |   5 +
 libsemanage/src/semanage_store.c              |  43 +++++-
 libsemanage/tests/.gitignore                  |   1 +
 libsemanage/tests/Makefile                    |   7 +-
 .../tests/regression/test_ro_store_self.c     | 138 ++++++++++++++++++
 5 files changed, 185 insertions(+), 9 deletions(-)
 create mode 100644 libsemanage/tests/regression/test_ro_store_self.c

diff --git a/libsemanage/man/man5/semanage.conf.5 b/libsemanage/man/man5/semanage.conf.5
index d7eb0b6d94fa..3be3f6c03f61 100644
--- a/libsemanage/man/man5/semanage.conf.5
+++ b/libsemanage/man/man5/semanage.conf.5
@@ -61,6 +61,11 @@ on a module that exists only in a read-only root is refused (use
 to disable it), as is
 .B semodule \-e
 on a module that a read-only root marks disabled.
+A listed root that is
+.B store-root
+itself, as when the store below it is being maintained with
+.BR "semodule \-S" ,
+is ignored.
 Unset by default, in which case only
 .B store-root
 is searched and behavior is unchanged.
diff --git a/libsemanage/src/semanage_store.c b/libsemanage/src/semanage_store.c
index 067643adb432..bc7179a8f0df 100644
--- a/libsemanage/src/semanage_store.c
+++ b/libsemanage/src/semanage_store.c
@@ -208,7 +208,9 @@ static int semanage_init_store_paths(const char *root)
 
 static int semanage_init_ro_store_paths(semanage_handle_t *sh)
 {
-	unsigned int i, j, n = sh->conf->n_ro_store_roots;
+	unsigned int i, j, k = 0, n = sh->conf->n_ro_store_roots;
+	struct stat sb, store_sb;
+	char *store;
 
 	if (n == 0)
 		return 0;
@@ -218,18 +220,43 @@ static int semanage_init_ro_store_paths(semanage_handle_t *sh)
 	if (!semanage_ro_active_paths)
 		return -1;
 
-	for (i = 0; i < n; i++)
+	for (i = 0; i < n; i++) {
+		if (asprintf(&store, "%s%s/%s", semanage_root(),
+			     sh->conf->ro_store_root_paths[i],
+			     sh->conf->store_path) < 0)
+			return -1;
+
+		/*
+		 * The writable store is not a fallback for itself, e.g. when
+		 * the store that ro-store-root names is the one being
+		 * maintained (semodule -S): its ACTIVE tree would show
+		 * through what a transaction removed from the sandbox.
+		 * Compare by name and, for another spelling of the same
+		 * directory (trailing slash, symlink), by identity.
+		 */
+		if (strcmp(store, semanage_files[SEMANAGE_ROOT]) == 0 ||
+		    (stat(store, &sb) == 0 &&
+		     stat(semanage_files[SEMANAGE_ROOT], &store_sb) == 0 &&
+		     sb.st_dev == store_sb.st_dev &&
+		     sb.st_ino == store_sb.st_ino)) {
+			free(store);
+			continue;
+		}
+
 		for (j = 0; j < SEMANAGE_STORE_NUM_PATHS; j++) {
 			if (asprintf(&semanage_ro_active_paths
-					     [i * SEMANAGE_STORE_NUM_PATHS + j],
-				     "%s%s/%s%s%s", semanage_root(),
-				     sh->conf->ro_store_root_paths[i],
-				     sh->conf->store_path,
+					     [k * SEMANAGE_STORE_NUM_PATHS + j],
+				     "%s%s%s", store,
 				     semanage_store_paths[SEMANAGE_ACTIVE],
-				     semanage_sandbox_paths[j]) < 0)
+				     semanage_sandbox_paths[j]) < 0) {
+				free(store);
 				return -1;
+			}
 		}
-	semanage_n_ro_roots = n;
+		free(store);
+		k++;
+	}
+	semanage_n_ro_roots = k;
 	return 0;
 }
 
diff --git a/libsemanage/tests/.gitignore b/libsemanage/tests/.gitignore
index 7e9560e539dc..18c12ad053d2 100644
--- a/libsemanage/tests/.gitignore
+++ b/libsemanage/tests/.gitignore
@@ -3,3 +3,4 @@ libsemanage-tests
 test-genhomedircon-parent
 /test-config-empty
 test-ro-store-policydb
+/test-ro-store-self
diff --git a/libsemanage/tests/Makefile b/libsemanage/tests/Makefile
index 3588c5b29346..12842ecbaf80 100644
--- a/libsemanage/tests/Makefile
+++ b/libsemanage/tests/Makefile
@@ -12,7 +12,7 @@ override LDLIBS += -lcunit -lbz2 -laudit -lselinux -lsepol
 OBJECTS = $(SOURCES:.c=.o)
 POLICIES = $(CILS:.cil=.policy)
 
-all: $(EXECUTABLE) $(POLICIES) test-config-empty
+all: $(EXECUTABLE) $(POLICIES) test-config-empty test-ro-store-self
 
 $(EXECUTABLE): $(OBJECTS) ../src/libsemanage.a
 	$(CC) $(LDFLAGS) -o $@ $^ $(LDLIBS)
@@ -23,16 +23,21 @@ $(EXECUTABLE): $(OBJECTS) ../src/libsemanage.a
 clean distclean:
 	rm -rf $(OBJECTS) $(POLICIES) $(EXECUTABLE) test-config-empty
 	rm -f test-genhomedircon-parent test-ro-store-policydb
+	rm -f test-ro-store-self
 
 test: all test-genhomedircon-parent test-ro-store-policydb
 	./$(EXECUTABLE)
 	./test-config-empty
 	./test-genhomedircon-parent
 	./test-ro-store-policydb
+	./test-ro-store-self
 
 test-config-empty: regression/test_config_empty.c ../src/libsemanage.a
 	$(CC) $(CFLAGS) $(LDFLAGS) -o $@ $^ -Wl,--wrap=strdup $(LDLIBS)
 
+test-ro-store-self: regression/test_ro_store_self.c ../src/libsemanage.a
+	$(CC) $(CFLAGS) $(LDFLAGS) -o $@ $^ $(LDLIBS)
+
 PARENT_WRAPS = semanage_findval sepol_context_check getpwent setpwent endpwent fopen stat semanage_fcontext_iterate asprintf
 COMMA := ,
 test-genhomedircon-parent: regression/test_genhomedircon_parent.c ../src/genhomedircon.c ../src/path_subs.c ../src/libsemanage.a
diff --git a/libsemanage/tests/regression/test_ro_store_self.c b/libsemanage/tests/regression/test_ro_store_self.c
new file mode 100644
index 000000000000..f02d137e01ee
--- /dev/null
+++ b/libsemanage/tests/regression/test_ro_store_self.c
@@ -0,0 +1,138 @@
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
+#include <sys/stat.h>
+#include <semanage/semanage.h>
+#include "semanage_store.h"
+
+static char root[] = "/tmp/semanage-ro-store-XXXXXX";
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
+	assert(mkdir(buf, 0700) == 0);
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
+/* An installed CIL module at priority 100 in the ACTIVE tree of a store. */
+static void make_module(const char *store_root, const char *name)
+{
+	char path[PATH_MAX];
+	int len;
+
+	len = snprintf(path, sizeof(path), "%s/targeted/active/modules/100/%s",
+		       store_root, name);
+	assert(len > 0 && len < (int)sizeof(path) - 16);
+	make_dirs(path);
+	strcpy(path + len, "/cil");
+	write_file(path, "");
+	strcpy(path + len, "/lang_ext");
+	write_file(path, "cil");
+}
+
+static bool is_listed(semanage_handle_t *sh, const char *name)
+{
+	semanage_module_info_t *modinfos = NULL, *modinfo;
+	const char *modname;
+	bool found = false;
+	int i, n = 0;
+
+	assert(semanage_module_list_all(sh, &modinfos, &n) == 0);
+	for (i = 0; i < n; i++) {
+		modinfo = semanage_module_list_nth(modinfos, i);
+		assert(!semanage_module_info_get_name(sh, modinfo, &modname));
+		if (!strcmp(modname, name))
+			found = true;
+		semanage_module_info_destroy(sh, modinfo);
+	}
+	free(modinfos);
+	return found;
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
+	/*
+	 * The writable store root under three names (as is, with a trailing
+	 * slash, through a symbolic link), then a real read-only root.
+	 */
+	write_file("/etc/selinux/semanage.conf",
+		   "ro-store-root = /writable:/writable/:/alias:/vendor\n");
+	make_module("/writable", "local");
+	make_module("/vendor", "vendor");
+	assert(symlink("writable", in_root("/alias")) == 0);
+
+	assert(semanage_set_root(root) == 0);
+	sh = semanage_handle_create();
+	assert(sh);
+	semanage_set_store_root(sh, "/writable");
+	semanage_select_store(sh, "targeted", SEMANAGE_CON_DIRECT);
+	assert(semanage_set_default_priority(sh, 100) == 0);
+	assert(semanage_connect(sh) >= 0);
+
+	/* The writable store is not a fallback for itself. */
+	assert(semanage_ro_root_count() == 1);
+	assert(!strcmp(semanage_ro_active_path(0, SEMANAGE_MODULES),
+		       in_root("/vendor/targeted/active/modules")));
+
+	/*
+	 * So a module removed in a transaction is gone from it and does not
+	 * show through from the ACTIVE tree the sandbox is about to replace.
+	 */
+	assert(semanage_begin_transaction(sh) >= 0);
+	assert(is_listed(sh, "local"));
+	assert(is_listed(sh, "vendor"));
+	assert(semanage_module_remove(sh, (char *)"local") >= 0);
+	assert(!is_listed(sh, "local"));
+	assert(is_listed(sh, "vendor"));
+
+	assert(semanage_disconnect(sh) >= 0);
+	semanage_handle_destroy(sh);
+	assert(nftw(root, remove_entry, 16, FTW_DEPTH | FTW_PHYS) == 0);
+	printf("Read-only store root naming the writable store: passed.\n");
+	return 0;
+}
-- 
2.56.1

