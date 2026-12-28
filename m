Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.222.176
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798492171;
	b=UVyFghzzyTPQjFWapJViC7paWH487RfhDjS8xn/CzCQqIhWOGhMlR7EmoIkdTygNxhWq
	 estML2wu8kwrEvtwB43GvkcMtUHgG62cVw0EjV65t6C4T8sESIq3YOZ3z5/niyVmfEtiC
	 h2xf1IBTAUcj0hVOcDM3T+qS3umMviK1tVW095KD9lbo3O0mw+v7U4w8D/PxVmVgPccg6
	 sFo4Q0CxIfFLL0teis6/eOhgdmA2RG/PEsGCmdcxDbkV5fiN1MkZK3nVKgIgK29UscrkB
	 6J6vxW+ihKDhkoogy4RdkRfLS6/kZ2V348fmnKJlnyAiJKmw/bx9ZUHgl6PUXtf6DYg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798492171;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=JD6EVdyGS2jCkcrBWahkj46e1Xi92wCJVuA/56IKOlQ=;
	b=sID5Hui7+s11yEnVyS4I4ibLuMex+0Ywn9t7iuboJxgS9MeuULRuPwgmwfwELVkytosp
	 +qjebKCZV6dbvtMOfrfINCiPsb29Lf4SJ3V53qClIdBMTa7vRGEu4ds7Xo++4c3J3ZG9o
	 jWRKrf/v/H4p15M4rFQtwL0Td3m9bEPhxSwcPROKD4OOl+bSigQAcKXwr2ssPJ1nHDU0B
	 FIaiX6MekYFj82tlZWHPT1DhkcRIco/K8z+vetxdh87zyF/JEPCB53N37SN2zcIO7/eJc
	 XJY4UEDb9gmtJmiXZWe/A4sBYhO4QdEUJ2Qqnjfn4Z1CcUIacXpbgIYZgtt236RyufQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=NR8T8NfB;
	arc=none smtp.remote-ip=209.85.222.176
Received: from mail-qk1-f176.google.com (mail-qk1-f176.google.com [209.85.222.176])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D5E5F606A6A7
	for <selinux@vger.kernel.org>; Mon, 28 Dec 2026 21:09:30 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D5E5F606A6A7
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=NR8T8NfB
Received: by mail-qk1-f176.google.com with SMTP id af79cd13be357-96409406075so169640085a.3
        for <selinux@vger.kernel.org>; Mon, 28 Dec 2026 13:09:30 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798492170; x=1799096970; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=JD6EVdyGS2jCkcrBWahkj46e1Xi92wCJVuA/56IKOlQ=;
        b=NR8T8NfBSTE75Jbr15ses9UhmGQUrNLjuk7fqtCU0Yb9UMzGd8GZynWAN3UJk5u9ES
         X7fvZ8KftRaz5bByvtuXWhptFwBEG91pYDUYj+ROX02f16H1DChLekJ9OTGSR7d+MfQh
         GxJA++2PBCN8+gawInEkMeTfqj3Bcgc5uw2S0M0JkTHliyt6IgIsCk4eL37M1KNNS3H+
         m3xDuhzVwzYnj5M1UDTdGonY8abqQANE0GWe1X++wP4GGHpaAImxCZujqpI0FTLWp7Kb
         fwU0yqcnZzBLzMOzwYJAmulmFWS3uRWn1t4gi1ogTUB95om92x2r+qiDt32YnAZFZH83
         b8/A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798492170; x=1799096970;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=JD6EVdyGS2jCkcrBWahkj46e1Xi92wCJVuA/56IKOlQ=;
        b=p/ZNzIsuNTXf9yQJyUYDHxnZNWU+/WdPgLfva9j4NQQc7T98YtIGtOdFfG4EWyO9zk
         I2C2b+9N+eMHTHsg86QIn1eSF1ntodukr8Ph0TW1r5qO7vQcHDjUhnCfmC8IhpJae8RN
         v26T2Tf12BDKss+e744xsjJT/krLVD2ZvQFeN9VFYByczsIr0TmIAthW5tuwtoUaQoji
         PaQv6dir5DawVdLAKx/uwXcmeScl9SlTiFtFiQwwgfy8B+qmptZy162H3+3uplUc46GW
         PqGQzaWTnCBnUlhY8ZnxNc2/0RwPpLTq8j4OWALO20OLb//E3R01+/4Y1JH5pbr9hNwj
         BSYA==
X-Gm-Message-State: AB4q+uFdT19591AbzSCvh8jNQfS5FmTEkj2I2Gd2YUJX2rTZtKXEdUy/
	1R+F+MtAo08NIET2FGU6tOUkJPxQmCh4cyxD5+RPark5idjdyS2qIS5wHCs8gAcF
X-Gm-Gg: AZFdTZfnNpZayJCMFHwvzTH98S15BZHpwP//YA0mdvBQEW2pXFw1Fj8IlNwMJkcxwYK
	H9sZMjkm/ymOD/BSdJI9ZwTOe0Te49WnQwy0zwQ+UmiSoimMlM60pwQ2IiyD7KC9fEQb5K7f506
	EmlruTdE7S8sxVxOcny8Vla5TFL8W4OykDEuklTd1fLVgTkmwMTgFSp+7tljRtppKhWYzYs4RKP
	ZgtCNAFvoLhgxIWsc3K5li8o/sHMX8VK/+Yb39F6bPGMBoZojkGzkOh62VKpJHSGsYtTT8K3e9a
	2plPKBeHlD6EaVmyz/WBxcvi63XyGn5Tp3FInJ0nIMKB9MWCVCaHN+sNvqkecP7SQRELtp7Rb8H
	7qhtnTT+rfbdGyrk3myeeQnXmdtkDeH9soL1lsTVHnzDX/Izxdym2FZuUAqdVeRd6L/j1F+JCcR
	dwCV+Z326R1aYIBdE5c/YpVhZ4iHrB1VpwWpKwFVNZOsS+yTEGp4XAhRZUvd/mEKJjwAAo1SCwB
	pKITomVUp6Y6Z0CHLqdX8NxLgW4GUf3JXV3JIrekuHArXjnxmkSFCHga7+z1GPXHADS/dNQgVnP
	FqasHvIp0aTSsjxhjsviWjO7GvVAXBc7k5CbPVpKrgKPiUDtJD2Gl3w8Y/2ywzOSk8W/3V9lpQV
	etYBlrAo+uTl85T7Eht0qHfQ2rkpcwq/dkDxf35pYHR481Cn+tV39QwMGXmi++dsmyEHidPhypA
	LEXDmW/SGG4HIhfBVu6qo+quMO7qb4qdmkOc1TIK8b088p5SrdKHxr9xjemX48jRjU8758
X-Received: by 2002:a05:620a:461e:b0:949:7acd:3c37 with SMTP id af79cd13be357-9562ba34309mr3858607585a.66.1798492169774;
        Mon, 28 Dec 2026 13:09:29 -0800 (PST)
Received: from fedora (ec2-52-70-167-183.compute-1.amazonaws.com. [52.70.167.183])
        by smtp.gmail.com with ESMTPSA id af79cd13be357-951df9f7de6sm2206175685a.26.2026.12.28.13.09.29
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 28 Dec 2026 13:09:29 -0800 (PST)
From: Stephen Smalley <stephen.smalley.work@gmail.com>
To: selinux@vger.kernel.org
Cc: plautrba@redhat.com,
	omosnacek@gmail.com,
	jason@perfinion.com,
	jwcart2@gmail.com,
	cathy.hu@suse.com,
	Stephen Smalley <stephen.smalley.work@gmail.com>
Subject: [PATCH 236/423] libsemanage: fail a commit that leaves no enabled module
Date: Mon, 28 Dec 2026 16:03:07 -0500
Message-ID: <20261228210648.3758819-236-stephen.smalley.work@gmail.com>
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

When a transaction removes or disables the last enabled module,
semanage_commit() returns success, and nothing is changed: the module
is still there and enabled afterwards.

A policy cannot be built from no modules, so the commit leaves early
when there are none, with the return value of the call before, which
is 0, and the changes of the transaction are thrown away.  Report an
error there when the transaction changed the modules:

    No enabled modules would remain, unable to commit module changes.

A commit that changed no module still returns success on a store
without enabled modules, as "semodule -B" on an empty store does.

Fixes: ddaa6e6ecac1 ("libsemanage: use libcil for compiling modules")
Reference: ANT-2026-FUGEXIOJ
Signed-off-by: Stephen Smalley <stephen.smalley.work@gmail.com>
---
 libsemanage/src/direct_api.c                  |  11 +-
 libsemanage/tests/.gitignore                  |   1 +
 libsemanage/tests/Makefile                    |   6 +
 .../regression/test_commit_last_module.c      | 190 ++++++++++++++++++
 4 files changed, 207 insertions(+), 1 deletion(-)
 create mode 100644 libsemanage/tests/regression/test_commit_last_module.c

diff --git a/libsemanage/src/direct_api.c b/libsemanage/src/direct_api.c
index 00de8f31e387..8b021c8c842a 100644
--- a/libsemanage/src/direct_api.c
+++ b/libsemanage/src/direct_api.c
@@ -1578,8 +1578,17 @@ static int semanage_direct_commit(semanage_handle_t *sh)
 			goto cleanup;
 		}
 
-		/* No modules - nothing to rebuild. */
+		/*
+		 * No modules - nothing to rebuild. A policy cannot be built
+		 * without modules, so module changes that leave none enabled
+		 * cannot be committed: fail instead of silently dropping them.
+		 */
 		if (num_modinfos == 0) {
+			if (sh->modules_modified) {
+				ERR(sh,
+				    "No enabled modules would remain, unable to commit module changes.");
+				retval = -1;
+			}
 			goto cleanup;
 		}
 
diff --git a/libsemanage/tests/.gitignore b/libsemanage/tests/.gitignore
index 1bd16c76dc44..ffe22ca0d6ed 100644
--- a/libsemanage/tests/.gitignore
+++ b/libsemanage/tests/.gitignore
@@ -34,4 +34,5 @@ test-genhomedircon-default-root
 /test-copy-file-tmp
 /test-hll-filter
 test-active-modules-error
+test-commit-last-module
 test-genhomedircon-conflict
diff --git a/libsemanage/tests/Makefile b/libsemanage/tests/Makefile
index aad73ce71fb7..5e8f8f64e2aa 100644
--- a/libsemanage/tests/Makefile
+++ b/libsemanage/tests/Makefile
@@ -25,6 +25,7 @@ clean distclean:
 	rm -f test-genhomedircon-parent test-ro-store-policydb
 	rm -f test-ro-store-self
 	rm -f test-active-modules-error
+	rm -f test-commit-last-module
 	rm -f test-read-lock-release
 	rm -f test-install-stale-disabled
 	rm -f test-ro-store-clear
@@ -81,6 +82,7 @@ test: all test-genhomedircon-parent test-ro-store-policydb test-read-lock-releas
 	./test-check-ext-changes
 	./test-activedb-flush
 	./test-active-modules-error
+	./test-commit-last-module
 	./test-port-legacy-range
 	./test-setfiles-link
 	./test-refresh-cil-checksum
@@ -183,6 +185,10 @@ test-python-module-buffer:
 test-python-module-strings:
 	$(PYTHON) regression/test_module_strings.py
 
+test: test-commit-last-module
+test-commit-last-module: regression/test_commit_last_module.c ../src/libsemanage.a
+	$(CC) $(CPPFLAGS) $(CFLAGS) $(LDFLAGS) -o $@ $^ $(LDLIBS)
+
 ALLOC_WRAPS = malloc calloc realloc strdup
 test: test-active-modules-error
 test-active-modules-error: regression/test_active_modules_error.c ../src/libsemanage.a
diff --git a/libsemanage/tests/regression/test_commit_last_module.c b/libsemanage/tests/regression/test_commit_last_module.c
new file mode 100644
index 000000000000..11e5a7cf5038
--- /dev/null
+++ b/libsemanage/tests/regression/test_commit_last_module.c
@@ -0,0 +1,190 @@
+/* SPDX-License-Identifier: CC0-1.0 */
+/*
+ * A policy cannot be built without modules, so a transaction that removes or
+ * disables the last enabled module cannot be committed. semanage_commit() has
+ * to report that instead of returning success and discarding the change.
+ */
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
+#include <selinux/selinux.h>
+#include <semanage/semanage.h>
+
+/* The smallest policy that builds on its own. */
+static char base_cil[] =
+	"(handleunknown allow)\n"
+	"(mls true)\n"
+	"(class file (read write))\n"
+	"(classorder (file))\n"
+	"(sensitivity s0)\n"
+	"(sensitivityorder (s0))\n"
+	"(sid kernel)\n"
+	"(sidorder (kernel))\n"
+	"(user system_u)\n"
+	"(role system_r)\n"
+	"(type kernel_t)\n"
+	"(userrole system_u system_r)\n"
+	"(userlevel system_u (s0))\n"
+	"(userrange system_u ((s0) (s0)))\n"
+	"(roletype system_r kernel_t)\n"
+	"(sidcontext kernel (system_u system_r kernel_t ((s0) (s0))))\n"
+	"(allow kernel_t kernel_t (file (read)))\n";
+
+static char extra_cil[] = "(type extra_t)\n"
+			  "(allow kernel_t extra_t (file (read)))\n";
+
+/* Keep the commits self-contained: no helper from the host is needed. */
+static const char semanage_conf[] = "disable-genhomedircon = true\n"
+				    "[sefcontext_compile]\n"
+				    "path = /bin/true\n"
+				    "args = $@\n"
+				    "[end]\n";
+
+static void quiet(void *arg, semanage_handle_t *handle, const char *fmt, ...)
+{
+	(void)arg;
+	(void)handle;
+	(void)fmt;
+}
+
+/* selinux_restorecon(3) complains on hosts without a file contexts file. */
+static int quiet_selinux(int type, const char *fmt, ...)
+{
+	(void)type;
+	(void)fmt;
+	return 0;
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
+static void create_root(char *root)
+{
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
+	assert(fputs(semanage_conf, fp) >= 0);
+	assert(fclose(fp) == 0);
+	assert(semanage_set_root(root) == 0);
+}
+
+static semanage_handle_t *connect_store(const char *name)
+{
+	semanage_handle_t *sh = semanage_handle_create();
+
+	assert(sh);
+	semanage_msg_set_callback(sh, quiet, NULL);
+	semanage_select_store(sh, name, SEMANAGE_CON_DIRECT);
+	semanage_set_create_store(sh, 1);
+	semanage_set_reload(sh, 0);
+	semanage_set_check_contexts(sh, 0);
+	assert(semanage_connect(sh) >= 0);
+	return sh;
+}
+
+static void disconnect_store(semanage_handle_t *sh)
+{
+	assert(semanage_disconnect(sh) >= 0);
+	semanage_handle_destroy(sh);
+}
+
+/* Returns the number of enabled modules, which have to include @expect. */
+static int enabled_modules(semanage_handle_t *sh, const char *expect)
+{
+	semanage_module_info_t *list = NULL, *info;
+	int i, num = 0, found = 0;
+	const char *name;
+
+	assert(semanage_module_list(sh, &list, &num) >= 0);
+	for (i = 0; i < num; i++) {
+		info = semanage_module_list_nth(list, i);
+		assert(semanage_module_info_get_name(sh, info, &name) == 0);
+		found |= expect && !strcmp(name, expect);
+		assert(semanage_module_info_destroy(sh, info) == 0);
+	}
+	free(list);
+	assert(found || !expect);
+	return num;
+}
+
+int main(void)
+{
+	char root[] = "/tmp/semanage-commit-XXXXXX";
+	char base[] = "base", extra[] = "extra";
+	semanage_module_key_t *key = NULL;
+	union selinux_callback cb = { .func_log = quiet_selinux };
+	semanage_handle_t *sh;
+	int first;
+
+	selinux_set_callback(SELINUX_CB_LOG, cb);
+	create_root(root);
+	sh = connect_store("regress");
+
+	/* Rebuilding a store without any module still has nothing to do. */
+	semanage_set_rebuild(sh, 1);
+	assert(semanage_begin_transaction(sh) >= 0);
+	assert(semanage_commit(sh) >= 0);
+	assert(enabled_modules(sh, NULL) == 0);
+	semanage_set_rebuild(sh, 0);
+
+	/* With two modules the commit builds and installs a policy. */
+	assert(semanage_module_install(sh, base_cil, strlen(base_cil), base,
+				       "cil") == 0);
+	assert(semanage_module_install(sh, extra_cil, strlen(extra_cil), extra,
+				       "cil") == 0);
+	first = semanage_commit(sh);
+	assert(first > 0);
+	assert(enabled_modules(sh, extra) == 2);
+
+	/* Removing a module while another one stays enabled still works. */
+	assert(semanage_module_remove(sh, extra) == 0);
+	assert(semanage_commit(sh) > first);
+	assert(enabled_modules(sh, base) == 1);
+
+	/* Removing the last module fails and leaves it installed. */
+	assert(semanage_module_remove(sh, base) == 0);
+	assert(semanage_commit(sh) < 0);
+	assert(enabled_modules(sh, base) == 1);
+
+	/* Disabling the last module fails and leaves it enabled. */
+	assert(semanage_module_key_create(sh, &key) == 0);
+	assert(semanage_module_key_set_name(sh, key, base) == 0);
+	assert(semanage_module_set_enabled(sh, key, 0) == 0);
+	assert(semanage_commit(sh) < 0);
+	assert(enabled_modules(sh, base) == 1);
+	assert(semanage_module_key_destroy(sh, key) == 0);
+	free(key);
+
+	/* The failed commits did not break the store for later ones. */
+	assert(semanage_module_install(sh, extra_cil, strlen(extra_cil), extra,
+				       "cil") == 0);
+	assert(semanage_commit(sh) > first);
+	assert(enabled_modules(sh, extra) == 2);
+	disconnect_store(sh);
+
+	assert(nftw(root, remove_entry, 16, FTW_DEPTH | FTW_PHYS) == 0);
+	printf("Commit without enabled modules: 6 cases passed.\n");
+	return 0;
+}
-- 
2.56.1

