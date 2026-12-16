Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.219.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797437736;
	b=mI6pxNO/tqNdyVxY+/GCtcmfkzduAG00tkbGayUedt1KARseObko4A4NBA9+aJROsSnF
	 7NdKZNde1XDHDjthJA5G5I2Xuy+fiFNrj1NNYaeVD5frqpaT+snNgvcCtGyRl3KCP6MZ3
	 Mr/u6qNcox5eikb4UZ8FjwewyHVPI5osxQmtVL19NzU4rw6TNCUBy+ozp9IQu6+tc8S+s
	 uNRQWqweY1zQd+etn8FP6hJVmdRTWROOWGQAZqyFpQrbKpEqSuhqaLb21o84KLiKI5oNT
	 hjj3Nl+uLnex0o98epi8FAaGNOzth3YGg6+Bv8VoYC6ESrYYeiRb1BfvyQdh2RPIXyA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797437736;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=tQyoiK0Y8XQeWAoTOyVXJbzK3NmoSXK6tkSH7L203Dw=;
	b=aqchKlBAmuTdki4A4X+q6TNvMJkJSFpDfT8jQgqvpyfWBADFHqlDlS+m8aXFYjwpBusD
	 xfizaIn+HIcDro60drBp+A7FyiZlusBvxM4fAa6JBCgKg4qysp2LH3I/brFx94mDYdT7V
	 SH+a1AlY36V5VOALoHueV7Z9jVfPCx1G8Y35tGV8eKyXSFI4D7kTA6FCSqAwoCrwNMB75
	 Ue8iGTHk42H0biiY3NQ+aGXVpFRirLSJfc6kFcrSjtwHcmNJBUbC6tQg3pk/LE3s2xgVj
	 AL5q89rlGDJkF9XwzNyPenb3D/I+zndxWYimHeoN1Fn2qJkaZFmgad6nu8XFufG8pLw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=J3Jhkk+6;
	arc=none smtp.remote-ip=209.85.219.50
Received: from mail-qv1-f50.google.com (mail-qv1-f50.google.com [209.85.219.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DA7CA606A327
	for <selinux@vger.kernel.org>; Wed, 16 Dec 2026 16:15:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DA7CA606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=J3Jhkk+6
Received: by mail-qv1-f50.google.com with SMTP id 6a1803df08f44-920fed989b2so18486346d6.2
        for <selinux@vger.kernel.org>; Wed, 16 Dec 2026 08:15:35 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797437735; x=1798042535; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=tQyoiK0Y8XQeWAoTOyVXJbzK3NmoSXK6tkSH7L203Dw=;
        b=J3Jhkk+6K4sTgtGI1K3Hn7lgii4rPWNKzfLXHpYW60XaeXQ3zD74gCAZqCZuy+4Xn6
         N3eJdQiJa0Ah690snVEPJvuHJ3pEQQMjCsGAeDd7eXM7OCsKUfL/2kOtiSidfi2Y2m3O
         yCB0AVQax+RNugqrdBUm/1XcOV8C3UcZMjSyt/g4eJE3L1MyL16NFTzcxhiahAt9neND
         z8HKlII/Y4r63x9gU8UImcYJpacnuQEG9SdK/EL1YUMILuguQeWt+PD2Xv0fR/Y/zCo1
         fVZnMgfBYYJ1Mp1t+UrY6EayHR+7G1ciY8Z4GRyiyTKGOn61V1kHqOnVTps/HYHLiyKv
         k1aQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797437735; x=1798042535;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=tQyoiK0Y8XQeWAoTOyVXJbzK3NmoSXK6tkSH7L203Dw=;
        b=jiJFi3Uwzr5xxtz8zsv10rxqD3+LIGkMLzdUecCy9bR9VldhCwyODnUuI3mDyxIkR0
         u6V8bPEzQDuyOy5j4PZ5yENyG0ktNG6ZU+wY0QjUcrPORGgmfxZDDV1f0YoIqol0EFbh
         nAvPjDWe92HreDHLh3CCGppOX4sLJjlytsr99nXmax0z4bTWZ/NqJxHnfcEa4yIqkxrR
         v0GOdlxNOmfeKN0XfD2ogzBuU4uhDabp56vBEOte7k/SpUm9i6c20BZfO34xaP6RqjVz
         UEa+nHuX2B4izVAr0RRq8aaPD1y7Bzpo0Eqnnu4Crdzci+XLPbYuzn07NASi13Ywsxgr
         7Rsw==
X-Gm-Message-State: AB4q+uF2sl1Lbt6YReYmg/FZgEuOkzOvlo9S6cuLG5u3hgdpPW5U5Jbp
	Tj+YXXiX3TFRBNMVTxNzEn6/B4WMZd+PEgyzvqpsrnUL2PB0UFme2WKf1Z5uGZJc
X-Gm-Gg: AZFdTZdeht7flvu9+1gzVO9m1gWviVCPTRxqNYVvOPS1XVSdqmqh+UbF86c5YJsxy9s
	LUOp5JnwpdrDuddOLdELHrkaPSrGYCIM/ozJTRxNegu5RIQVmy35qWujy11RCiRxWlvx6mjskNi
	EJjMTfb6RTgh3Tn9qFTalkuqFdsvvSMThSTU7Catgb1lcpED7aKzDGxngSwjHFLNK4HtOYpRhO3
	vPbACnTxAxL1ZnkuOC7kaa8Kv84seQnWIJz8cZc580nfmhesX5Vf6HLXiCHvPEjUQM87HTFtlEK
	HjF8n9BA5ypeyJf4qQMwIkOuEQ4rhC2T6YpYdqakz1t09ukpe172PY5x39KR56HLF5c5g+xDmsM
	LvHOY119u/WQK8BGxicf0MvjgJ6xugNjoxo7pb0ikr/nzzsl6AcBu0X5XoMoqEPJ/5CJ7PCFCWM
	BxaOTxSDnxlvpvBcupRoOHknFSCSlSL7Aot83T+I88jOn4DFs72/5UHt9AEvSRG6eZAqk6Nfhhi
	ZAUa5Y7MuuAGUN8wc2928Ic2KxzL8mrC5sG8BnkK2P+cEq00RsF6ByCsUnbxxzZo+/DXClhX7jh
	XjvYaDcYMig04zy1Dv22BefTLwZmDQUTXKn9mV4Xom1GoYgKzEWdw+HXzjFgJv1efNr1rshx92s
	My9b2LFJ9DiJq47aueGbiZLMibV5sL8tQH+O1qjkb2rQhieASIsNgERP0S2RioWb8L3lz1Zxcf+
	j4tyyKaTO+sZamoxspaXAB2cgafCkz+orYMUO35werk6MzYUpjstIWzx7wUg2+m32grDDA
X-Received: by 2002:a05:6214:4903:b0:921:231f:b614 with SMTP id 6a1803df08f44-924358f163dmr51035246d6.39.1797437734481;
        Wed, 16 Dec 2026 08:15:34 -0800 (PST)
Received: from fedora (ec2-52-70-167-183.compute-1.amazonaws.com. [52.70.167.183])
        by smtp.gmail.com with ESMTPSA id 6a1803df08f44-924358474acsm21417566d6.35.2026.12.16.08.15.33
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 08:15:34 -0800 (PST)
From: Stephen Smalley <stephen.smalley.work@gmail.com>
To: selinux@vger.kernel.org
Cc: plautrba@redhat.com,
	omosnacek@gmail.com,
	jason@perfinion.com,
	jwcart2@gmail.com,
	cathy.hu@suse.com,
	Stephen Smalley <stephen.smalley.work@gmail.com>
Subject: [PATCH v4 11/34] libsemanage: keep file databases cleared when ro-store-root is set
Date: Wed, 16 Dec 2026 11:14:46 -0500
Message-ID: <20261216161510.920406-11-stephen.smalley.work@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261216161510.920406-1-stephen.smalley.work@gmail.com>
References: <20261216161510.920406-1-stephen.smalley.work@gmail.com>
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
cache it loads. The callers that update seusers and users_extra in a
commit and the child databases cleared by dbase_join_flush() are covered.

This makes the records go away in the commit that removes the module. A
later commit that does not rebuild the policy can still bring them back
from the seusers.linked and users_extra.linked files; that also happens
without ro-store-root and is fixed separately.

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
index af2b90c2729b..5b0a0a86102d 100644
--- a/libsemanage/tests/.gitignore
+++ b/libsemanage/tests/.gitignore
@@ -5,3 +5,4 @@ test-genhomedircon-parent
 test-ro-store-policydb
 /test-ro-store-self
 test-read-lock-release
+/test-ro-store-clear
diff --git a/libsemanage/tests/Makefile b/libsemanage/tests/Makefile
index 2cb3abce9b6a..58808ec5df7a 100644
--- a/libsemanage/tests/Makefile
+++ b/libsemanage/tests/Makefile
@@ -25,14 +25,16 @@ clean distclean:
 	rm -f test-genhomedircon-parent test-ro-store-policydb
 	rm -f test-ro-store-self
 	rm -f test-read-lock-release
+	rm -f test-ro-store-clear
 
-test: all test-genhomedircon-parent test-ro-store-policydb test-read-lock-release
+test: all test-genhomedircon-parent test-ro-store-policydb test-read-lock-release test-ro-store-clear
 	./$(EXECUTABLE)
 	./test-config-empty
 	./test-genhomedircon-parent
 	./test-ro-store-policydb
 	./test-ro-store-self
 	./test-read-lock-release
+	./test-ro-store-clear
 
 test-config-empty: regression/test_config_empty.c ../src/libsemanage.a
 	$(CC) $(CFLAGS) $(LDFLAGS) -o $@ $^ -Wl,--wrap=strdup $(LDLIBS)
@@ -51,6 +53,9 @@ test-genhomedircon-parent: regression/test_genhomedircon_parent.c ../src/genhome
 test-ro-store-policydb: regression/test_ro_store_policydb.c ../src/libsemanage.a
 	$(CC) $(CPPFLAGS) $(CFLAGS) $(LDFLAGS) -o $@ $^ $(LDLIBS)
 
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

