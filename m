Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.222.171
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798492049;
	b=XJ6zPcegz/JdxQCztEvd5RvjRBTAYV+uDx9IT9J5Xcro0cIB8eZ4NpVES0M8zyUUZOIX
	 9KnFeWKcYEfO98TPo81sg2qK1Gb2EKB/61VWmkyvjaEjIg7ikzu2ToeMddiGcNyVHTrCk
	 FM5R4ESQtTsL7H9JSUdHUPMGgJuH8BK81iyIO09AEMiHR284XUzaGWRS+64zpK0zAWzNC
	 21BlM8jNmvBvI9hoHCEb53Z7cWVDsEE+aqXmvniLGStojzA1dZhcZ/n/NZ6AgFw9Lel3D
	 I77Dl8lXfwMg+FjHCcGq7Dhhr9Xc6nYe4J6DOKBsB3m6grZfuQS81W79QsLnmFtsmag==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798492049;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=DjEmYlscN7gLPdkt9ZLiDTDcGXflfGRHkl6+t/Y4CSs=;
	b=HxY6V2kRhMdQ/So3Wruy3z0pHAE78Siy9ySbymp7cInEqkxWk5GAP3FdKOvnOfJBMLKu
	 E9spVQXhP6kvldKUzxfVUDlaYHADDb5ey+GTYpDaweWyc6pCpge8ozjAy8dj66RTKQr3w
	 aKvmocCZ5/rGMAwa0k7MOqfz1diBgXfhBmY0Vz5CixpDphy2/GI4qEciFl5Kyk8uIiq9L
	 vL/gFcO4OLLpx5MZwBoeAVP0xukBLJpRibIFAcMxrwZT+wPkOC4TS6UEeNQhbWDnVPS3f
	 u19vTMgdpidhnFPICZoSRqYaNHplqaJJd1IFdOLjELW9Gdv+AwkxZKtDG2koJImIiHw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=mTeMbS7t;
	arc=none smtp.remote-ip=209.85.222.171
Received: from mail-qk1-f171.google.com (mail-qk1-f171.google.com [209.85.222.171])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C1B9C606A68B
	for <selinux@vger.kernel.org>; Mon, 28 Dec 2026 21:07:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C1B9C606A68B
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=mTeMbS7t
Received: by mail-qk1-f171.google.com with SMTP id af79cd13be357-94caa6bc4d1so767015085a.1
        for <selinux@vger.kernel.org>; Mon, 28 Dec 2026 13:07:28 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798492048; x=1799096848; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=DjEmYlscN7gLPdkt9ZLiDTDcGXflfGRHkl6+t/Y4CSs=;
        b=mTeMbS7tgk2n22tyOnJqLDvteSQeADrJQkhWK6FZ2NTcSGQZiw8vu+tX+7et/bTM4F
         AObGW2L64zaNpHx8Ge6zWXIbmaiP2NyjRmjb335m0LWcvqV1tI7WauRkiUhv3pZzTK/y
         NcbCZcXqWVpsbJ1g/RkRP9Lmns8TXnHtL3vUQ4VMKHW8wlwz5eTYCm2meNTbaY9rYrS4
         MeE3RaOsR8CO5+aSOaLxqz0pOYJzKBfdvQRJLU783lo00CIaC7Vll31exUk8iHhIUZSt
         ZI2rV1Jzmu2uVZXlK93Qoky/PX4kl0kpnjaVE3+CrxL84/NPkpD16GPzcKgvt+ahhoLm
         c+kw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798492048; x=1799096848;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=DjEmYlscN7gLPdkt9ZLiDTDcGXflfGRHkl6+t/Y4CSs=;
        b=GOSrPDD1P7YCtsUmSLHIF9oA8jxxFopZxksHQ8RCo+VLMtcjTbG+G/1Gu/D8FSIzoV
         zDC6D63M48Dr9mi6MqWLP/FuOCrEsa3lAzcRmd3Sc1UWIXEPAclsIjjNn9F/FBJyspP0
         b0bT3Lq3hzHoxge1FdhiLNiPKH6nlRev0HyTunSgdK/hHrtD5/kXWhJw5a3eAJGAd6s2
         eYqX46tSYed7HqvseCz5hBZnGzYOoMgt5cFeLgj+PkYiumohL8DRx+azpnAwEjMEqUYX
         VgNth9hyflBRBGfzYx8V8pMdVod+IZY3otnPVnMpBDprFfa6gTd2zgEltp1O50IQrv8t
         IXgA==
X-Gm-Message-State: AB4q+uFjWTSm+4hkDD5IwVKl5CCnQT+CYng7LkXXQbZ9GM8w2rVJTZQm
	NLj7oY6bch5D4Q4hTYZgYjpb5Tne63RliF1jh9lR+rMC1XaPBfAu3cNxvI+pjO0J
X-Gm-Gg: AZFdTZfbN/bqvRZYmg98dGU8DLrUF+o9c2VaDHSRQtopafW9pHdxpCbtbf5gUk6h8n+
	qxoDzeirA4NWvQW59ZvgxqBn23yS26Tst3GJrLIyIj1Fjykvd/3mxX8EXjoieic9+nW1tBXwtIp
	vwV1fWle4V1lD+ccgeiSopHRpcH/Yf9r+Mg5c781kezSL8h6U7KBC3qij0TPkcKZkNIR3OUD/CW
	qB+nfVbFNadc/7wnPPuH/8v0F4ATWefhi2LMbJLQnvg0tuaRwbTIXTzcegLLNfXRZlJ2dIos/kn
	vVWPYXFHm2/vaBWSTjwD2EAAUg6VOb8TygQjruxE3LKEXxdDvKIaWA1fqhGL4Y7A7p7Yl4jTmrV
	h2+F4g4g+BKADdRWdA3fvOkKhOCsxttZ/Jr1y/nOhsoPVVfpNL+t4BLOHLJVLZDTu3F/a1dNHYk
	QVtmBXDuqxNfT7k5n6RMpQ7MnCYdfWwqFNd3dwA0YuAC045LO0mEbxSsvlAMi6pZLiuPoFvr+ZL
	P4Vy0ghtgxLMo5mnEDiqfRyFY9WgRr/2Ov6y5AokollIrzZBhUy17gzMGe+rCbB5vkEos5s9Rku
	qOTRqCv3NSYGJvitNeABW3wKAH1sX2G08bEt2/nLnXZRtUp6cWUESZDIqqv810wz7ai2qvTYQfe
	+NILIhRAs8toGuqK2QVG59Lq0gRlm5FPR/0eq5zokje8df+UWyxox752u1+0Tjbbm1zKJ4PEkaL
	DBAILi+uiMM5f/LyQ+D/qPHcBkeaN6iW4kMK21gpVMFXWlt9pOd0pLTMxzo+URZ6yR6l3U
X-Received: by 2002:a05:620a:454c:b0:953:de73:456d with SMTP id af79cd13be357-9562b55358bmr3841482285a.16.1798492047700;
        Mon, 28 Dec 2026 13:07:27 -0800 (PST)
Received: from fedora (ec2-52-70-167-183.compute-1.amazonaws.com. [52.70.167.183])
        by smtp.gmail.com with ESMTPSA id af79cd13be357-951df9f7de6sm2206175685a.26.2026.12.28.13.07.27
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 28 Dec 2026 13:07:27 -0800 (PST)
From: Stephen Smalley <stephen.smalley.work@gmail.com>
To: selinux@vger.kernel.org
Cc: plautrba@redhat.com,
	omosnacek@gmail.com,
	jason@perfinion.com,
	jwcart2@gmail.com,
	cathy.hu@suse.com,
	Stephen Smalley <stephen.smalley.work@gmail.com>
Subject: [PATCH 030/423] libsemanage: do not drop a read-only module that cannot be read
Date: Mon, 28 Dec 2026 15:59:41 -0500
Message-ID: <20261228210648.3758819-30-stephen.smalley.work@gmail.com>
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

With ro-store-root set, a rebuild compiles an HLL module of a read-only
store and keeps the CIL in the writable store.  When the module is later
withdrawn from the read-only store, orphan_cil_cache() recognises what
is left in the writable store as a cache and leaves it out of the module
list.

To find out whether the module was withdrawn, it asks
semanage_module_find_path() for the language file.  That function takes
any failure of access(2) in a read-only root for "not in this root" and
then returns the path in the writable root, where a cache never has a
language file.  So a module that is still in its read-only root, but
cannot be read there, is left out like one that was withdrawn: semodule
-B says nothing about it, exits with status 0 and installs a policy
without the module, and a module of the same name at a lower priority
takes effect again.  This happens when the directory of the module
cannot be searched, when its language file is missing beside the source,
and when the directory was replaced by a file or by a link that leads
nowhere.  Before the CIL is cached, the same rebuild fails and the
installed policy stays.

Look at the directory of the module in each read-only root instead.  A
root has the module if the directory holds a language or an HLL file;
then semanage_direct_get_module_info() reads it, or reports what is
wrong with it.  A root that cannot be examined, for any reason other
than that the directory is not there, fails the call with a message that
names the module and the root.

A directory that holds neither file is still taken for what a commit on
that root left there, the CIL compiled from the HLL module of another
root, and not for a damaged module: nothing on disk tells the two apart.

Reference: ANT-2026-8UKYL6OS
Fixes: 2e995eba1307 ("libsemanage: tell the CIL cache of a read-only module from a local module")
Signed-off-by: Stephen Smalley <stephen.smalley.work@gmail.com>
---
 libsemanage/src/direct_api.c                  |  19 +-
 libsemanage/src/modules.c                     |  42 +++++
 libsemanage/src/modules.h                     |  10 ++
 libsemanage/tests/.gitignore                  |   1 +
 libsemanage/tests/Makefile                    |   6 +
 .../regression/test_ro_store_unreadable.c     | 170 ++++++++++++++++++
 6 files changed, 239 insertions(+), 9 deletions(-)
 create mode 100644 libsemanage/tests/regression/test_ro_store_unreadable.c

diff --git a/libsemanage/src/direct_api.c b/libsemanage/src/direct_api.c
index e87c05dff672..eae5fc75f337 100644
--- a/libsemanage/src/direct_api.c
+++ b/libsemanage/src/direct_api.c
@@ -96,12 +96,16 @@ static int semanage_direct_get_module_info(semanage_handle_t *sh,
 					   semanage_module_info_t **modinfo);
 
 /* A vendor HLL cache has a regular writable CIL but no writable HLL
- * or language file. Missing metadata alone does not identify a cache. */
+ * or language file. Missing metadata alone does not identify a cache.
+ * It is an orphan when no read-only root has the module any more; a root
+ * where that cannot be told fails the call, the module may still be there. */
 static int orphan_cil_cache(semanage_handle_t *sh,
 			    const semanage_module_info_t *modinfo)
 {
 	struct stat st;
 	char path[PATH_MAX];
+	unsigned int i;
+	int ret;
 
 	if (semanage_module_get_path(sh, modinfo, SEMANAGE_MODULE_PATH_LANG_EXT,
 				     path, sizeof(path)) < 0)
@@ -122,14 +126,11 @@ static int orphan_cil_cache(semanage_handle_t *sh,
 	}
 	if (errno != ENOENT)
 		return -1;
-	if (semanage_module_find_path(sh, modinfo,
-				      SEMANAGE_MODULE_PATH_LANG_EXT, path,
-				      sizeof(path)) < 0)
-		return -1;
-	if (lstat(path, &st) == 0)
-		return 0;
-	if (errno != ENOENT)
-		return -1;
+	for (i = 0; i < semanage_ro_root_count(); i++) {
+		ret = semanage_module_in_ro_root(sh, i, modinfo);
+		if (ret != 0)
+			return ret < 0 ? -1 : 0;
+	}
 	if (semanage_module_get_path(sh, modinfo, SEMANAGE_MODULE_PATH_CIL,
 				     path, sizeof(path)) < 0)
 		return -1;
diff --git a/libsemanage/src/modules.c b/libsemanage/src/modules.c
index a8b70eb03032..bf6524d2cffe 100644
--- a/libsemanage/src/modules.c
+++ b/libsemanage/src/modules.c
@@ -609,6 +609,48 @@ int semanage_module_find_path(semanage_handle_t *sh,
 					  modinfo, type, path, len);
 }
 
+int semanage_module_in_ro_root(semanage_handle_t *sh, unsigned int idx,
+			       const semanage_module_info_t *modinfo)
+{
+	static const enum semanage_module_path_type files[] = {
+		SEMANAGE_MODULE_PATH_LANG_EXT,
+		SEMANAGE_MODULE_PATH_HLL,
+	};
+	const char *root = semanage_ro_active_path(idx, SEMANAGE_MODULES);
+	char path[PATH_MAX];
+	struct stat st;
+	size_t i;
+
+	if (semanage_module_build_path(sh, root, modinfo,
+				       SEMANAGE_MODULE_PATH_NAME, path,
+				       sizeof(path)) != 0)
+		return -1;
+	if (lstat(path, &st) < 0) {
+		if (errno == ENOENT)
+			return 0;
+		goto err;
+	}
+	/* A link that leads nowhere is not the same as no module. */
+	if (stat(path, &st) < 0)
+		goto err;
+
+	for (i = 0; i < sizeof(files) / sizeof(files[0]); i++) {
+		if (semanage_module_build_path(sh, root, modinfo, files[i],
+					       path, sizeof(path)) != 0)
+			return -1;
+		if (lstat(path, &st) == 0)
+			return 1;
+		if (errno != ENOENT)
+			goto err;
+	}
+	return 0;
+
+err:
+	ERR(sh, "Unable to access module %s at priority %u in %s.",
+	    modinfo->name, modinfo->priority, root);
+	return -1;
+}
+
 /*
  * Unlike semanage_module_find_path(), tell a disabled file that does not exist
  * from one that might: a module must not be enabled because the file that
diff --git a/libsemanage/src/modules.h b/libsemanage/src/modules.h
index 0461c56c3da6..4fd58094242f 100644
--- a/libsemanage/src/modules.h
+++ b/libsemanage/src/modules.h
@@ -110,6 +110,16 @@ int semanage_module_find_path(semanage_handle_t *sh,
 			      enum semanage_module_path_type type, char *path,
 			      size_t len);
 
+/*
+ * Tell whether the ro-store-root modules root @idx has the module: its
+ * directory there holds a language or an HLL file.
+ *
+ * Returns 1 if it has, 0 if it has no such directory or one with neither
+ * file, which is at most a CIL cache, and -1 if that could not be told.
+ */
+int semanage_module_in_ro_root(semanage_handle_t *sh, unsigned int idx,
+			       const semanage_module_info_t *modinfo);
+
 /*
  * Look for the disabled file of the module in the writable, unless @ro_only
  * is set, and in any ro-store-root modules root.
diff --git a/libsemanage/tests/.gitignore b/libsemanage/tests/.gitignore
index 953ec7ed9a4b..8f0b3d122783 100644
--- a/libsemanage/tests/.gitignore
+++ b/libsemanage/tests/.gitignore
@@ -5,6 +5,7 @@ test-install-stale-disabled
 /test-config-empty
 test-ro-store-policydb
 /test-ro-store-self
+/test-ro-store-unreadable
 test-read-lock-release
 /test-ro-store-clear
 /test-stale-linked
diff --git a/libsemanage/tests/Makefile b/libsemanage/tests/Makefile
index fd305cd1d218..18ecd8ff18eb 100644
--- a/libsemanage/tests/Makefile
+++ b/libsemanage/tests/Makefile
@@ -31,6 +31,7 @@ clean distclean:
 	rm -f test-genhomedircon-user-home
 	rm -f test-genhomedircon-default-root
 	rm -f test-genhomedircon-conflict
+	rm -f test-ro-store-unreadable
 	rm -f test-pending-user
 
 test: all test-genhomedircon-parent test-ro-store-policydb test-read-lock-release test-install-stale-disabled test-ro-store-clear test-genhomedircon-user-home test-genhomedircon-default-root test-pending-user test-genhomedircon-conflict
@@ -47,6 +48,7 @@ test: all test-genhomedircon-parent test-ro-store-policydb test-read-lock-releas
 	./test-genhomedircon-default-root
 	./test-genhomedircon-conflict
 	./test-pending-user
+	./test-ro-store-unreadable
 
 test-config-empty: regression/test_config_empty.c ../src/libsemanage.a
 	$(CC) $(CFLAGS) $(LDFLAGS) -o $@ $^ -Wl,--wrap=strdup $(LDLIBS)
@@ -74,6 +76,10 @@ test-install-stale-disabled: regression/test_install_stale_disabled.c ../src/lib
 test-ro-store-clear: regression/test_ro_store_clear.c ../src/libsemanage.a
 	$(CC) $(CFLAGS) $(LDFLAGS) -o $@ $^ $(LDLIBS)
 
+test: test-ro-store-unreadable
+test-ro-store-unreadable: regression/test_ro_store_unreadable.c ../src/libsemanage.a
+	$(CC) $(CFLAGS) $(LDFLAGS) -o $@ $^ $(LDLIBS)
+
 test: test-stale-linked
 test-stale-linked: regression/test_stale_linked.c ../src/libsemanage.a
 	$(CC) $(CFLAGS) $(LDFLAGS) -o $@ $^ $(LDLIBS)
diff --git a/libsemanage/tests/regression/test_ro_store_unreadable.c b/libsemanage/tests/regression/test_ro_store_unreadable.c
new file mode 100644
index 000000000000..c75867d317a7
--- /dev/null
+++ b/libsemanage/tests/regression/test_ro_store_unreadable.c
@@ -0,0 +1,170 @@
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
+#include <sys/stat.h>
+#include <semanage/semanage.h>
+
+static char root[] = "/tmp/semanage-ro-unreadable-XXXXXX";
+
+#define MODULES "/targeted/active/modules"
+#define MODULE MODULES "/100/mod"
+
+/* Prefix @path with the temporary root of this test. */
+static const char *in_root(const char *path)
+{
+	static char buf[2][PATH_MAX];
+	static int n;
+
+	n = !n;
+	assert(snprintf(buf[n], sizeof(buf[n]), "%s%s", root, path) <
+	       (int)sizeof(buf[n]));
+	return buf[n];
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
+static void move(const char *from, const char *to)
+{
+	assert(rename(in_root(from), in_root(to)) == 0);
+}
+
+static void remove_path(const char *path)
+{
+	assert(remove(in_root(path)) == 0);
+}
+
+/* 1 when the module list has mod, 0 when not, -1 when listing fails. */
+static int listed(semanage_handle_t *sh)
+{
+	semanage_module_info_t *modinfos = NULL, *modinfo;
+	const char *modname;
+	int i, n = 0, found = 0;
+
+	if (semanage_module_list_all(sh, &modinfos, &n) != 0)
+		return -1;
+	for (i = 0; i < n; i++) {
+		modinfo = semanage_module_list_nth(modinfos, i);
+		assert(!semanage_module_info_get_name(sh, modinfo, &modname));
+		if (!strcmp(modname, "mod"))
+			found = 1;
+		semanage_module_info_destroy(sh, modinfo);
+	}
+	free(modinfos);
+	return found;
+}
+
+/* States of the module in /second in which nobody can tell whether it is
+ * still there: none of them is a module that was withdrawn. */
+static void check_damaged(semanage_handle_t *sh)
+{
+	if (geteuid() != 0) {
+		assert(chmod(in_root("/second" MODULE), 0) == 0);
+		assert(listed(sh) == -1);
+		assert(chmod(in_root("/second" MODULE), 0700) == 0);
+	}
+
+	/* the language file is gone, the source is not */
+	move("/second" MODULE "/lang_ext", "/saved");
+	assert(listed(sh) == -1);
+	move("/saved", "/second" MODULE "/lang_ext");
+
+	/* a link that leads nowhere, a link to itself, a file */
+	move("/second" MODULE, "/saved");
+	assert(symlink("gone", in_root("/second" MODULE)) == 0);
+	assert(listed(sh) == -1);
+	remove_path("/second" MODULE);
+	assert(symlink("mod", in_root("/second" MODULE)) == 0);
+	assert(listed(sh) == -1);
+	remove_path("/second" MODULE);
+	write_file("/second" MODULE, "");
+	assert(listed(sh) == -1);
+	remove_path("/second" MODULE);
+	move("/saved", "/second" MODULE);
+
+	assert(listed(sh) == 1);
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
+	make_dirs("/first" MODULES);
+
+	/* mod is an HLL module of /second. */
+	make_dirs("/second" MODULE);
+	write_file("/second" MODULE "/hll", "source");
+	write_file("/second" MODULE "/lang_ext", "pp");
+
+	assert(semanage_set_root(root) == 0);
+	sh = semanage_handle_create();
+	assert(sh);
+	semanage_msg_set_callback(sh, NULL, NULL);
+	semanage_set_store_root(sh, "/writable");
+	semanage_select_store(sh, "targeted", SEMANAGE_CON_DIRECT);
+	assert(semanage_connect(sh) >= 0);
+
+	/* Nothing has compiled it yet. */
+	check_damaged(sh);
+
+	/* A rebuild has left its CIL in the writable store. */
+	make_dirs("/writable" MODULE);
+	write_file("/writable" MODULE "/cil", "cache");
+	check_damaged(sh);
+
+	/* So has a commit on /first. */
+	make_dirs("/first" MODULE);
+	write_file("/first" MODULE "/cil", "cache");
+	check_damaged(sh);
+
+	/* Only a module that no root has any more is left out. */
+	move("/second" MODULE, "/saved");
+	assert(listed(sh) == 0);
+	move("/saved", "/second" MODULE);
+	assert(listed(sh) == 1);
+
+	assert(semanage_disconnect(sh) >= 0);
+	semanage_handle_destroy(sh);
+	assert(nftw(root, remove_entry, 16, FTW_DEPTH | FTW_PHYS) == 0);
+	printf("Unreadable module of a read-only store root: passed.\n");
+	return 0;
+}
-- 
2.56.1

