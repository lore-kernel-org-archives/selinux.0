Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.160.174
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797276836;
	b=CE49/KcxEDG3lOgajG8t+ws7NqEdNVYSIBC+S9xrM8e1jkfX7KYVzvoSSgK4GitQ1xJS
	 j2rmMsdYiEVwlleW5YPQg9+FKYBISYMUche1m4QSckY4l0nWv38IgTF9noPlZnPCisPC8
	 uAiSSWiHfH2J1rRXDryuWeBeTnnXPZRkiqBgZ2XiWHEytOmO32cnQ8a2lB5hGjzhs6Qbr
	 SKhdsMUiOv35hrFDaRG2eh1wPyQWl3T110slxo82wADeZnYlal0SsSP3zwxlYpetb7YTl
	 XA/+npppr1YV+h2Yyjd9U86zqXe1DAtvWwRWBiWqD41kxPiDHHObXZev5TSxD8Z2EnA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797276836;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=shoLTH/2dqwfoWwqM2qvnPm7XzgAQOdPE+yOMvMfdo8=;
	b=EsH2C2994okTPDyiO90peUc5agBlmYDo7MAOyD64SuBf78YFyFNSkIMDEWKZTim8qpz5
	 gBNjtvQf2v3D5c218IlVEtlytiLe0QHL/fmj6kj/rilHTqK0HEu0AwuA8cLO3En2TRVZ4
	 p6/TgKJj5PU595lRUx6eDN3ueF6iM8EAzAkECR8QPYMMac5VGG5S3T3gef/BP7edIRhvN
	 ZXtVJbgpi188VoDYZ7298VW7fvc0Os5dCirpvHUHyw4fhf0ZEbghFL+NhHVf2GLnEIs11
	 5VpsC7o43rfAVkaVJ4INnN6Gaw1JH+DoMxV7io2GZmsANN/iRMzdCDqp1mVKEJu4sRA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Ntpn4gTl;
	arc=none smtp.remote-ip=209.85.160.174
Received: from mail-qt1-f174.google.com (mail-qt1-f174.google.com [209.85.160.174])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E257C606A322
	for <selinux@vger.kernel.org>; Mon, 14 Dec 2026 19:33:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E257C606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Ntpn4gTl
Received: by mail-qt1-f174.google.com with SMTP id d75a77b69052e-5364d86f7f0so41690571cf.1
        for <selinux@vger.kernel.org>; Mon, 14 Dec 2026 11:33:55 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797276835; x=1797881635; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=shoLTH/2dqwfoWwqM2qvnPm7XzgAQOdPE+yOMvMfdo8=;
        b=Ntpn4gTlNSjr1C8DW41CtQZwkiE3HJdV6IrXzLl99qJFBCWnBxAm/ACkNTzEpTpefO
         vphP4wEc2rpHVypucvdybvSDmx8Z4sdbSDWVChse1D5xTLB+Gxs0Y6uvL8iFDmjsztq3
         OmFaMHqMLfX93mk8wS/rjdTNcJUWyNY7c8lg9ZfQ3wKVraLsWHRwMF1ZYGKoDYvyKrTM
         HGgUHh950uG/TfEAMjQHSIOdPW43vCGaBXTqeKiSNxD7agWgiTaU0CF7QRw+rDWRweLV
         8VJ8fMiVd5TcxNTJtxFhmxI7Lkwng/pRIp9jA5Upw68flb7EWZWwJv95xTKCrD6iltBW
         JfpQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797276835; x=1797881635;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=shoLTH/2dqwfoWwqM2qvnPm7XzgAQOdPE+yOMvMfdo8=;
        b=coMi1htmtUtt0VvY3LBRfkKJFlI5itT7fSVBXeNPgeHLk7/ppBSpNxdfcbSIDcUCvB
         6Cl5wdj37H+43YB0Xga8Vv0aTbZeWhhzpREc0fPpOCC90YMsVqw2Ll7Ebevuo5Q7Ohe6
         AAdmrjKQMjEmSFIE2wsH5ivQNaR6FLNqs6AlIB2hUmKpwjPjfsCERx31UniYYVznHzLR
         RZtkqmuMjlukLzUsGI0KP5RRZJwakDnXsoaDYrJnSIHXUn/WrxjIB+gANklW2u8ciAl7
         0nIwFDoCCBSA9o4ZnNbuMqEzkc+uHMdBBuK3kewilMgWz3hv4gn9QNgRoF+cTMeTM6Qk
         nM7Q==
X-Gm-Message-State: APuU4Z8NlkztF1RmZ/Xs+iIGe986nxEQjqYR7i8dEkBbYh5n5ADr8eqA
	ahWv8xwj6NDaLLuunE4fniz4BeKo/5DHQlt3fj6c2N9/S269Sgjx2V/jy69u76au
X-Gm-Gg: AZFdTZeyQHW34SmjQwrx8LGhQGmzgUGzGuK9uv90xe28FQ6KbnbFalQm51xSe/4GgSb
	6fE083pww7GFSO442GZz/zVFVLvSADRI38lzNl0q1t8enYI5rYMa/WZLlbM+dqJpIhtZ8oMAxsN
	fqu8V/CGUdmK1rzztuYoqJO8wzWka9/wGMO27aGRw6qocnolE77mwGvNGQH9NSYIkZpPRvJrcEx
	Nhp9JB+XveZGo1bUsSuRNz0Fla/AOuyOKd/LV3dECrdFRwNAPCoR19kMe+VXZX88Avkyia6uIes
	Exhi0J1OXrkG8t2xN+sTSi8Q1nGDLAjBFQogo8CxYXFqFvt6i6zm5gnDob40SuRDi/qhJeWUi8p
	qAgWvOren4QJgzzgTpWqeZ1o1DM7PvGF8sXBl9CybllK+mNalSQxgIfv/9Lkd+KN7GS87YC3TLq
	fD8FlmM3FDylDBzBCbUHDhp5gCRCJan/t1BZcvtlFtRlcfF5aSeVUQ+2LHQRWBhOunXPuofCkYi
	TUXdO3hnDF9QVbnWzrLk+C+/SwCtUvkeDeovvxx05ym5Jp3+oVDfLnz5am/4L8I+ejz4WnCG1kk
	WYBjlOKGXwauV12bJ77A1R9OWzhjL3kwG68FL5y4EBlkQBPZqb9y+ptaMpgcmHL0TVgFbqgTSCq
	4F328uGkwsfCeQvKWIA67DURnuvFWrdINKrtejYYb4sygeXFufsQbAVhAgfoYwQs7VbPpzLcBU+
	cWFppZUlzP7FtqvRCWRzkiaB9GMEIR42xVsJDr/MIjiFQ0gvCt1ba2bL388rVvwNAd3JZn
X-Received: by 2002:a05:622a:103a:b0:533:983b:e53f with SMTP id d75a77b69052e-5602fe2622dmr728831cf.59.1797276834712;
        Mon, 14 Dec 2026 11:33:54 -0800 (PST)
Received: from fedora (ec2-52-70-167-183.compute-1.amazonaws.com. [52.70.167.183])
        by smtp.gmail.com with ESMTPSA id d75a77b69052e-55f2a4e198esm47996151cf.3.2026.12.14.11.33.54
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 11:33:54 -0800 (PST)
From: Stephen Smalley <stephen.smalley.work@gmail.com>
To: selinux@vger.kernel.org
Cc: Stephen Smalley <stephen.smalley.work@gmail.com>
Subject: [RFC PATCH v2 08/33] libsemanage: keep file databases cleared when ro-store-root is set
Date: Mon, 14 Dec 2026 14:32:27 -0500
Message-ID: <20261214193253.234257-8-stephen.smalley.work@gmail.com>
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

When the enabled modules yield no seusers or users_extra records,
semanage_direct_commit() calls clear() on the policy database, so that
the commit writes an empty file plus the local records. For a file
database this is dbase_llist_clear(): it installs an empty, modified
cache at the current serial, but it does not go through
dbase_file_cache(), so cache_in_transaction keeps the value it got in
dbase_file_init() or in the last read outside of the transaction.

With ro-store-root set, the next cache() of that database, in
semanage_base_merge_components() of the same commit, takes the cleared
cache for a view from before the transaction, drops it together with
its modified flag and reads the old file back from the sandbox.
Removing or disabling the last module with selinuxuser or userprefix
statements then succeeds, but its login mappings stay in seusers and
its prefixes in users_extra, also after further rebuilds, and the
logins keep the SELinux user that was meant to be revoked.

Give the file database a clear() of its own that records the
transaction state the cleared cache belongs to, as cache() does for a
cache it loads. All four callers in semanage_direct_commit() and the
child databases cleared by dbase_join_flush() are covered.

Add a regression test that installs and removes such a module in a
store with an empty read-only store root, and checks both databases
through the public API. It fails without this fix.

Fixes: fe595f540127 ("libsemanage: preserve read-only store overrides")
Reference: ANT-2026-JJAPSE3S
Signed-off-by: Stephen Smalley <stephen.smalley.work@gmail.com>
---
 libsemanage/src/database_file.c               |  13 +-
 libsemanage/tests/.gitignore                  |   1 +
 libsemanage/tests/Makefile                    |   7 +-
 .../tests/regression/test_ro_store_clear.c    | 234 ++++++++++++++++++
 4 files changed, 253 insertions(+), 2 deletions(-)
 create mode 100644 libsemanage/tests/regression/test_ro_store_clear.c

diff --git a/libsemanage/src/database_file.c b/libsemanage/src/database_file.c
index b57bbb2ce5f6..125072b217f8 100644
--- a/libsemanage/src/database_file.c
+++ b/libsemanage/src/database_file.c
@@ -121,6 +121,17 @@ err:
 	return STATUS_ERR;
 }
 
+/* Clear database - the emptied cache belongs to the current
+ * transaction state, so cache() must not drop it as a stale view */
+static int dbase_file_clear(semanage_handle_t *handle, dbase_file_t *dbase)
+{
+	if (dbase_llist_clear(handle, &dbase->llist) < 0)
+		return STATUS_ERR;
+
+	dbase->cache_in_transaction = handle->is_in_transaction;
+	return STATUS_SUCCESS;
+}
+
 /* Flush database to file */
 static int dbase_file_flush(semanage_handle_t *handle, dbase_file_t *dbase)
 {
@@ -233,7 +244,7 @@ dbase_table_t const SEMANAGE_FILE_DTABLE = {
 	.add = (void *)dbase_llist_add,
 	.set = (void *)dbase_llist_set,
 	.del = (void *)dbase_llist_del,
-	.clear = (void *)dbase_llist_clear,
+	.clear = dbase_file_clear,
 	.modify = (void *)dbase_llist_modify,
 	.query = (void *)dbase_llist_query,
 	.count = (void *)dbase_llist_count,
diff --git a/libsemanage/tests/.gitignore b/libsemanage/tests/.gitignore
index c3b06b671ac7..dd1a2c8926d5 100644
--- a/libsemanage/tests/.gitignore
+++ b/libsemanage/tests/.gitignore
@@ -6,3 +6,4 @@ test-install-stale-disabled
 test-ro-store-policydb
 /test-ro-store-self
 test-read-lock-release
+/test-ro-store-clear
diff --git a/libsemanage/tests/Makefile b/libsemanage/tests/Makefile
index 000510907d92..1f3c03d6d34b 100644
--- a/libsemanage/tests/Makefile
+++ b/libsemanage/tests/Makefile
@@ -26,8 +26,9 @@ clean distclean:
 	rm -f test-ro-store-self
 	rm -f test-read-lock-release
 	rm -f test-install-stale-disabled
+	rm -f test-ro-store-clear
 
-test: all test-genhomedircon-parent test-ro-store-policydb test-read-lock-release test-install-stale-disabled
+test: all test-genhomedircon-parent test-ro-store-policydb test-read-lock-release test-install-stale-disabled test-ro-store-clear
 	./$(EXECUTABLE)
 	./test-config-empty
 	./test-genhomedircon-parent
@@ -35,6 +36,7 @@ test: all test-genhomedircon-parent test-ro-store-policydb test-read-lock-releas
 	./test-ro-store-self
 	./test-read-lock-release
 	./test-install-stale-disabled
+	./test-ro-store-clear
 
 test-config-empty: regression/test_config_empty.c ../src/libsemanage.a
 	$(CC) $(CFLAGS) $(LDFLAGS) -o $@ $^ -Wl,--wrap=strdup $(LDLIBS)
@@ -56,6 +58,9 @@ test-ro-store-policydb: regression/test_ro_store_policydb.c ../src/libsemanage.a
 test-install-stale-disabled: regression/test_install_stale_disabled.c ../src/libsemanage.a
 	$(CC) $(CFLAGS) $(LDFLAGS) -o $@ $^ $(LDLIBS)
 
+test-ro-store-clear: regression/test_ro_store_clear.c ../src/libsemanage.a
+	$(CC) $(CFLAGS) $(LDFLAGS) -o $@ $^ $(LDLIBS)
+
 # Requires SWIG, Python development headers and the built shared library.
 PYTHON ?= python3
 .PHONY: test-python-module-buffer
diff --git a/libsemanage/tests/regression/test_ro_store_clear.c b/libsemanage/tests/regression/test_ro_store_clear.c
new file mode 100644
index 000000000000..f97b67e1150a
--- /dev/null
+++ b/libsemanage/tests/regression/test_ro_store_clear.c
@@ -0,0 +1,234 @@
+/* SPDX-License-Identifier: CC0-1.0 */
+#define _GNU_SOURCE
+#undef NDEBUG
+#include <assert.h>
+#include <ftw.h>
+#include <stdarg.h>
+#include <stdio.h>
+#include <stdlib.h>
+#include <string.h>
+#include <sys/stat.h>
+#include <unistd.h>
+#include <semanage/semanage.h>
+
+static const char conf[] = "module-store = direct\n"
+			   "ro-store-root = /ro\n"
+			   "disable-genhomedircon = true\n"
+			   "[sefcontext_compile]\n"
+			   "path = /bin/true\n"
+			   "args = $@\n"
+			   "[end]\n";
+
+/* No selinuxuser and no userprefix statement: only the module has them. */
+static char base[] =
+	"(handleunknown allow)\n"
+	"(mls true)\n"
+	"(sensitivity s0)\n"
+	"(sensitivityorder (s0))\n"
+	"(class file (read))\n"
+	"(classorder (file))\n"
+	"(sid kernel)\n"
+	"(sidorder (kernel))\n"
+	"(sidcontext kernel (system_u object_r kernel_t ((s0) (s0))))\n"
+	"(typeattribute cil_gen_require)\n"
+	"(roleattribute cil_gen_require)\n"
+	"(type kernel_t)\n"
+	"(type user_t)\n"
+	"(type sysadm_t)\n"
+	"(role object_r)\n"
+	"(role user_r)\n"
+	"(role sysadm_r)\n"
+	"(roletype object_r kernel_t)\n"
+	"(roletype user_r user_t)\n"
+	"(roletype sysadm_r sysadm_t)\n"
+	"(allow sysadm_t user_t (file (read)))\n"
+	"(user system_u)\n"
+	"(userrole system_u object_r)\n"
+	"(userlevel system_u (s0))\n"
+	"(userrange system_u ((s0) (s0)))\n"
+	"(user user_u)\n"
+	"(userrole user_u user_r)\n"
+	"(userlevel user_u (s0))\n"
+	"(userrange user_u ((s0) (s0)))\n"
+	"(user sysadm_u)\n"
+	"(userrole sysadm_u sysadm_r)\n"
+	"(userlevel sysadm_u (s0))\n"
+	"(userrange sysadm_u ((s0) (s0)))\n";
+
+static char logins[] = "(selinuxuser alice sysadm_u ((s0) (s0)))\n"
+		       "(userprefix sysadm_u sysadm)\n";
+
+static char root[] = "/tmp/semanage-ro-store-XXXXXX";
+
+static void make_dir(const char *name)
+{
+	char path[256];
+
+	snprintf(path, sizeof(path), "%s%s", root, name);
+	assert(mkdir(path, 0700) == 0);
+}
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
+#ifdef __GNUC__
+__attribute__((format(printf, 3, 4)))
+#endif
+static void log_errors(void *arg, semanage_handle_t *sh, const char *fmt, ...)
+{
+	va_list ap;
+
+	(void)arg;
+	if (semanage_msg_get_level(sh) != SEMANAGE_MSG_ERR)
+		return;
+
+	va_start(ap, fmt);
+	vfprintf(stderr, fmt, ap);
+	va_end(ap);
+	fputc('\n', stderr);
+}
+
+static semanage_handle_t *connect_store(void)
+{
+	semanage_handle_t *sh = semanage_handle_create();
+
+	assert(sh);
+	semanage_msg_set_callback(sh, log_errors, NULL);
+	semanage_set_create_store(sh, 1);
+	semanage_set_reload(sh, 0);
+	semanage_set_check_contexts(sh, 0);
+	semanage_set_store_root(sh, "");
+	semanage_select_store(sh, "store", SEMANAGE_CON_DIRECT);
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
+static semanage_handle_t *begin(void)
+{
+	semanage_handle_t *sh = connect_store();
+
+	assert(semanage_begin_transaction(sh) >= 0);
+	return sh;
+}
+
+static void commit(semanage_handle_t *sh)
+{
+	assert(semanage_commit(sh) >= 0);
+	disconnect_store(sh);
+}
+
+static void install(semanage_handle_t *sh, const char *name, char *cil)
+{
+	int rc = semanage_module_install(sh, cil, strlen(cil), name, "cil");
+
+	assert(rc >= 0);
+}
+
+static void map_default_login(semanage_handle_t *sh, const char *sename)
+{
+	semanage_seuser_key_t *key;
+	semanage_seuser_t *seuser;
+
+	assert(semanage_seuser_key_create(sh, "__default__", &key) >= 0);
+	assert(semanage_seuser_create(sh, &seuser) >= 0);
+	assert(semanage_seuser_set_name(sh, seuser, "__default__") >= 0);
+	assert(semanage_seuser_set_sename(sh, seuser, sename) >= 0);
+	assert(semanage_seuser_set_mlsrange(sh, seuser, "s0") >= 0);
+	assert(semanage_seuser_modify_local(sh, key, seuser) >= 0);
+	semanage_seuser_free(seuser);
+	semanage_seuser_key_free(key);
+}
+
+static int login_exists(semanage_handle_t *sh, const char *name)
+{
+	semanage_seuser_key_t *key;
+	int exists;
+
+	assert(semanage_seuser_key_create(sh, name, &key) >= 0);
+	assert(semanage_seuser_exists(sh, key, &exists) >= 0);
+	semanage_seuser_key_free(key);
+	return exists;
+}
+
+static int user_has_prefix(semanage_handle_t *sh, const char *name,
+			   const char *prefix)
+{
+	semanage_user_key_t *key;
+	semanage_user_t *user;
+	int equal;
+
+	assert(semanage_user_key_create(sh, name, &key) >= 0);
+	assert(semanage_user_query(sh, key, &user) >= 0);
+	equal = !strcmp(semanage_user_get_prefix(user), prefix);
+	semanage_user_free(user);
+	semanage_user_key_free(key);
+	return equal;
+}
+
+/* The records of the module are there or not; the local one always is. */
+static void check_records(int installed)
+{
+	semanage_handle_t *sh = connect_store();
+
+	assert(login_exists(sh, "alice") == installed);
+	assert(login_exists(sh, "__default__"));
+	assert(user_has_prefix(sh, "sysadm_u", "sysadm") == installed);
+	disconnect_store(sh);
+}
+
+int main(void)
+{
+	semanage_handle_t *sh;
+	char name[] = "logins";
+	char path[256];
+	FILE *fp;
+
+	/* A store with an (empty) read-only store root configured. */
+	assert(mkdtemp(root));
+	make_dir("/etc");
+	make_dir("/etc/selinux");
+	make_dir("/ro");
+	snprintf(path, sizeof(path), "%s/etc/selinux/semanage.conf", root);
+	fp = fopen(path, "w");
+	assert(fp);
+	assert(fputs(conf, fp) >= 0);
+	assert(fclose(fp) == 0);
+	assert(semanage_set_root(root) == 0);
+
+	/* The module is the only source of seusers and users_extra records. */
+	sh = begin();
+	install(sh, "base", base);
+	install(sh, name, logins);
+	commit(sh);
+
+	/* A local record, to be merged into the cleared database later. */
+	sh = begin();
+	map_default_login(sh, "user_u");
+	commit(sh);
+	check_records(1);
+
+	/*
+	 * Removing the module leaves no module record: both databases are
+	 * cleared, in a transaction that has not cached them before.
+	 */
+	sh = begin();
+	assert(semanage_module_remove(sh, name) >= 0);
+	commit(sh);
+	check_records(0);
+
+	assert(nftw(root, remove_entry, 16, FTW_DEPTH | FTW_PHYS) == 0);
+	printf("Read-only store root cleared records: passed.\n");
+	return 0;
+}
-- 
2.56.1

