Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.222.169
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798492186;
	b=UOmdWfKzLd+YgYMBr61vtAi/6g49rGeBca8jMYOUcSO2i+6IPdsEyUqMdE2ebAEdo3fU
	 gYZwqPe49iYOwLpwjMUqOo+KmlByFHuPYJvdRRIRx9hs0idaKyCK8uWCnz6oCMlVoa3VQ
	 4ibKEieanXYdR31I66d0+uRv0bmM1MajXwAOhE4VvdmfWEmwl2yTHUawYEPSchWdcD71J
	 IoCQgPPK6/Z0JRg4g6UuaEnqY0IRO5JKQ3/JUaEXHNYUdwfDSs/3gDCxWPHNA3KpPZgc6
	 lDRESoJNjW2AmlwcvEVe3CJEb3UpSr0ATMVKbdVIWev5HtIoQa5VH0sFr79Fia0yrsQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798492186;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=WIurq7Xegm5Lc6GD5hKrl4DW4AXeYnyZSTeeySDy258=;
	b=nLRN/o6VcY82Xj2En7MtdlV69DZzVqjBRnkgAuAWhQDLYngTyDb7ZQZLVuR/zW7f8QVC
	 JXfyBd2dTSHQKOKaddxcaUFBrwbPent5FTy6W4BlwtZ52U5JFpG2F1z2NVMo5Xqtpsrub
	 sLSXiv+5weQBvVXlHUcRQEBKddbw/vmTJJ2B6WGCvOidv7FTeF18Mtj/FZjp46Z4OPnOl
	 DUR4JpVtis3EqMaODBDEqqTDlRiLa7E+HSefe6dT0TyMrdEsWJrGFfP+xtuU4pwfNAUO1
	 wlgCl6WQw/kCFvHfzpgcC/iTWkH3cS4h6xJwQK0ulzAAv5pvFEU8dJkj/YzuNKZhZFA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=PGJsT9rJ;
	arc=none smtp.remote-ip=209.85.222.169
Received: from mail-qk1-f169.google.com (mail-qk1-f169.google.com [209.85.222.169])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4A60C606A69F
	for <selinux@vger.kernel.org>; Mon, 28 Dec 2026 21:09:46 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4A60C606A69F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=PGJsT9rJ
Received: by mail-qk1-f169.google.com with SMTP id af79cd13be357-9524f0aecfdso711703385a.2
        for <selinux@vger.kernel.org>; Mon, 28 Dec 2026 13:09:46 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798492185; x=1799096985; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=WIurq7Xegm5Lc6GD5hKrl4DW4AXeYnyZSTeeySDy258=;
        b=PGJsT9rJ6e4UBzF6rPOxFg0W2hpTq7hsNMSnMa7H5WtQcb5NGo2vJEAxC0Bcjzpwnm
         fMGPTWcGsizOjqVHH5uf/r3HUwedrijalf2VVsEJKFAggAQyDOsddNfSMkHNRbkY6Qi3
         mnYPbp2MS8JCSkLID/Pu4oCARYm1P3vBU8+zHwZffp3aqpUevU6wXIS0dhS72zWYTpRF
         On5nUEala6HXl7AlzKMyXf5W9xF5FiEK86GkYlbvov+g0Shsghhe9dEyL2nUYjZMs3qM
         qgWmpnGxSMGiQGDm0OjWpUG4MpsKLci2O4S4LiQhS5CuvIWph2uKxCeeTY9AtKkQijvL
         Tlzg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798492185; x=1799096985;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=WIurq7Xegm5Lc6GD5hKrl4DW4AXeYnyZSTeeySDy258=;
        b=kb2zH95ea1la+jjL4V9cgy51ot/XeMfzISltZ3RG0ZdO53q5p8OxVyoFhc36V/OJEY
         EFreeNGsundFPD59/3s8t78kgG5tFDopm1tuR3Xga74CSq7eAT1mBn6evv2NmHkkFB6E
         8RZBI70oToi+SnXO1b6fXplQAFB33BwRYKe88xNBNLtOLrnKkRiiIIEoWJAUd7I/FlVL
         DKJFrTirdzLZS/6CLfCuKMDoUvaNStjaApfRUxvm2yVhGV4143W9MkV49Ln1Pukl0EV5
         qi0jZ9m1yO4Jfk9PPFcU4UilZtQeMCvrQ9L8HFSdSdvr5JyT7n/bOMJXHUGnHk+Gtvdb
         sLAg==
X-Gm-Message-State: AB4q+uHO7MKuRSfBfMXjpMu+IiPLXwtuWTvQljZYC0he4Qk0W0a8ejFC
	M66JzYIBN3kPJdhWUHn70MrWV/a+8eJ860e8LzEb+IWqgnp2kU1MumN32JnhGS3x
X-Gm-Gg: AZFdTZeMSJtDehlzKDxipkRKmKP4qcG+IZg8UCXvXJv5Py3wMMLrAquFBYhdcotXKhw
	S12M6Cf6+2/OOtnhZNjbAF7Iz+plwW8nmTMETzogi2M7Pby/lg2yTujpW3e7LJZwijhhxBZMCx6
	tEX8EMqNXyQGKyy1cuJSfgCuImeJXb4w4kgO1oxx3f4C8UMs9p3Yu+DJcY+3Zch/Bd00o4XzWpI
	eUwUQIUyT0KX1KPFpVSZxRjFB0+jdfiRfhCwmXx0o2O6pgnHhpPakda6aKfdzpXWln1UP9u7kfE
	BCpoOATZ4ZLCxeYib5mYIDoQyD+/k6jM5sHs5Qd3DlZyY4F1ShT0OzzGs3c3bZmSoL7innHyiAn
	wDD3ucsSco79XQDO4w5L3VDkGMyh6Ors+3zSnumxW7F3jgltMCPH22kXJU5YFaXXLNLDrbmXBmw
	srmao0hQHY1b9sDy6P/8Bw0uzt+Um1zQNMByAcHUeK64F7nLHAoR6s+GcRdfrK2bthhWCInFQj2
	0MupUm37IZATSLPDUrneQJGlF+tpmXK1eeZs2NQIRggiejzQ1JCVXNR535MXpClrL4PKxWTAeUj
	mpFiNOty4FsiwvRPOsMkFjWvHVlyodoSHgr4slmDx7DISW0iEm/gSiGU1J7E5s/QG0vWYDyjaAS
	nMqu2GDqaJy1JfmulyS59xBXPd+zCT9kRNF3R0Y1EH+Ys7q71aH465E1t2c0+Z86lIvTx5FSnbt
	SxIgjg/ZwlyLj+LQ/Axo7nIqE9uTkdzye9TS9wCltNKJOuE/9uQmxbIW8gfq915gr2KBwBIQDta
	hMajVLJMcZ4LoJMFA==
X-Received: by 2002:a05:620a:46a5:b0:93f:3e45:a419 with SMTP id af79cd13be357-9562c7c7f11mr3953580585a.38.1798492185138;
        Mon, 28 Dec 2026 13:09:45 -0800 (PST)
Received: from fedora (ec2-52-70-167-183.compute-1.amazonaws.com. [52.70.167.183])
        by smtp.gmail.com with ESMTPSA id af79cd13be357-951df9f7de6sm2206175685a.26.2026.12.28.13.09.44
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 28 Dec 2026 13:09:44 -0800 (PST)
From: Stephen Smalley <stephen.smalley.work@gmail.com>
To: selinux@vger.kernel.org
Cc: plautrba@redhat.com,
	omosnacek@gmail.com,
	jason@perfinion.com,
	jwcart2@gmail.com,
	cathy.hu@suse.com,
	Stephen Smalley <stephen.smalley.work@gmail.com>
Subject: [PATCH 263/423] libsemanage: drop the cached records when a commit fails
Date: Mon, 28 Dec 2026 16:03:34 -0500
Message-ID: <20261228210648.3758819-263-stephen.smalley.work@gmail.com>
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

semanage_commit() ends the transaction whether the commit succeeds or
not, but after a failed one the handle kept the records that it had
cached, with the changes of that transaction.  A cache is read again
when the commit number of the store differs from the one it was read
at, and a failed commit leaves that number as it is.  So the handle
went on reporting records that were never stored, and its next
transaction committed them:

- Where the commit fails before the records are written, as for a
  module that does not compile, the databases are still marked as
  modified, and the next commit on the handle stores what the failed
  transaction added, changed and deleted.
- A record that the policy rejects, such as a port with a type that it
  does not have, makes every later commit on the handle fail.
- Where it fails after they are written, as for file contexts that do
  not compile, the next commit merges the cached records into the
  policy and the installed seusers, and writes them with the first
  change to their database.

semanage_commit_components() drops the caches when its own flush fails,
and the users have been dropped at the end of every commit since
c1f1718be6bf ("libsemanage: use the users being committed, not a stale
cache").  Drop the caches of all databases of the handle when a commit
fails, so that it reads the store again.  The sandbox of the failed
transaction, with its modules and the files of its records, is replaced
when the next one begins, so a caller that tries again has to make its
changes again in any case.

semodule, setsebool and semanage exit when a commit fails.  This is for
programs that keep using the handle.

The new test makes a commit fail in each of the three ways after
adding a port, a login, a user and a file context, setting a boolean
and deleting a port, and then looks for those changes on the handle,
in its next transaction and, after that one is committed, on a new
handle and in the installed seusers.

Reference: ANT-2026-WVLA55TL
Fixes: 13cd4c896068 ("initial import from svn trunk revision 2950")
Signed-off-by: Stephen Smalley <stephen.smalley.work@gmail.com>
---
 libsemanage/src/direct_api.c                  |  11 +-
 libsemanage/tests/.gitignore                  |   1 +
 libsemanage/tests/Makefile                    |   6 +
 .../tests/regression/test_failed_commit.c     | 440 ++++++++++++++++++
 4 files changed, 457 insertions(+), 1 deletion(-)
 create mode 100644 libsemanage/tests/regression/test_failed_commit.c

diff --git a/libsemanage/src/direct_api.c b/libsemanage/src/direct_api.c
index 8b021c8c842a..1c7ead04bda8 100644
--- a/libsemanage/src/direct_api.c
+++ b/libsemanage/src/direct_api.c
@@ -1992,9 +1992,18 @@ cleanup:
 	/* Set commit_err so other functions can detect any errors. Note that
 	 * retval > 0 will be the commit number.
 	 */
-	if (retval < 0)
+	if (retval < 0) {
 		sh->commit_err = retval;
 
+		/* The transaction is over and nothing of it is in the store,
+		 * whose commit number is unchanged: the cached records would
+		 * pass for current, with the changes of this transaction.
+		 * Drop them all, so that the handle reads the store again and
+		 * its next commit does not write them. */
+		for (i = 0; i < DBASE_COUNT; i++)
+			sh->dbase[i].dtable->drop_cache(sh->dbase[i].dbase);
+	}
+
 	if (semanage_remove_tmps(sh) != 0)
 		retval = -1;
 
diff --git a/libsemanage/tests/.gitignore b/libsemanage/tests/.gitignore
index ffe22ca0d6ed..136a5edd5c63 100644
--- a/libsemanage/tests/.gitignore
+++ b/libsemanage/tests/.gitignore
@@ -3,6 +3,7 @@ libsemanage-tests
 test-genhomedircon-parent
 test-install-stale-disabled
 /test-config-empty
+/test-failed-commit
 /test-failed-install
 test-ro-store-policydb
 /test-ro-store-cil-cache
diff --git a/libsemanage/tests/Makefile b/libsemanage/tests/Makefile
index 5e8f8f64e2aa..89876c0f54fe 100644
--- a/libsemanage/tests/Makefile
+++ b/libsemanage/tests/Makefile
@@ -56,6 +56,7 @@ clean distclean:
 	rm -f test-genhomedircon-context
 	rm -f test-copy-file-tmp
 	rm -f test-pending-user
+	rm -f test-failed-commit
 
 test: all test-genhomedircon-parent test-ro-store-policydb test-read-lock-release test-install-stale-disabled test-ro-store-clear test-genhomedircon-user-home test-genhomedircon-default-root test-pending-user test-genhomedircon-minuid test-genhomedircon-conflict
 	./$(EXECUTABLE)
@@ -71,6 +72,7 @@ test: all test-genhomedircon-parent test-ro-store-policydb test-read-lock-releas
 	./test-genhomedircon-default-root
 	./test-genhomedircon-conflict
 	./test-pending-user
+	./test-failed-commit
 	./test-failed-install
 	./test-ro-store-unreadable
 	./test-ro-store-cil-cache
@@ -108,6 +110,10 @@ test-read-lock-release: regression/test_read_lock_release.c ../src/libsemanage.a
 test-pending-user: regression/test_pending_user.c ../src/libsemanage.a
 	$(CC) $(CFLAGS) $(LDFLAGS) -o $@ $^ $(LDLIBS)
 
+test: test-failed-commit
+test-failed-commit: regression/test_failed_commit.c ../src/libsemanage.a
+	$(CC) $(CFLAGS) $(LDFLAGS) -o $@ $^ $(LDLIBS)
+
 test: test-failed-install
 test-failed-install: regression/test_failed_install.c ../src/libsemanage.a
 	$(CC) $(CFLAGS) $(LDFLAGS) -o $@ $^ $(LDLIBS)
diff --git a/libsemanage/tests/regression/test_failed_commit.c b/libsemanage/tests/regression/test_failed_commit.c
new file mode 100644
index 000000000000..b68c9c9ba862
--- /dev/null
+++ b/libsemanage/tests/regression/test_failed_commit.c
@@ -0,0 +1,440 @@
+/* SPDX-License-Identifier: CC0-1.0 */
+/* Use a handle again after a commit on it has failed. */
+#define _GNU_SOURCE
+#undef NDEBUG
+#include <assert.h>
+#include <ftw.h>
+#include <limits.h>
+#include <stdio.h>
+#include <stdlib.h>
+#include <string.h>
+#include <sys/stat.h>
+#include <sys/wait.h>
+#include <unistd.h>
+#include <semanage/semanage.h>
+
+static char root[] = "/tmp/semanage-failed-commit-XXXXXX";
+
+static const char base[] =
+	"(typeattribute cil_gen_require)\n"
+	"(roleattribute cil_gen_require)\n"
+	"(handleunknown allow)\n"
+	"(mls true)\n"
+	"(sid security)\n"
+	"(sidorder (security))\n"
+	"(sensitivity s0)\n"
+	"(sensitivityorder (s0))\n"
+	"(type test_t)\n"
+	"(type port_t)\n"
+	"(role object_r)\n"
+	"(role test_r)\n"
+	"(roletype object_r test_t)\n"
+	"(roletype object_r port_t)\n"
+	"(roletype test_r test_t)\n"
+	"(user system_u)\n"
+	"(userrole system_u object_r)\n"
+	"(userrole system_u test_r)\n"
+	"(userlevel system_u (s0))\n"
+	"(userrange system_u ((s0) (s0)))\n"
+	"(sidcontext security (system_u object_r test_t ((s0) (s0))))\n"
+	"(class test_class (test_perm))\n"
+	"(classorder (test_class))\n"
+	"(boolean test_bool false)\n"
+	"(allow test_t self (test_class (test_perm)))\n";
+
+/* A module that does not compile: the commit fails before the merge. */
+static const char broken[] =
+	"(allow missing_t self (test_class (test_perm)))\n";
+
+#define PORT_CON "system_u:object_r:port_t:s0"
+#define FILE_CON "system_u:object_r:test_t:s0"
+
+/* How the commit of the first transaction fails. */
+enum failure {
+	BROKEN_MODULE, /* a module does not compile */
+	BAD_RECORD, /* a port with a type that the policy does not have */
+	AFTER_FLUSH, /* the records are written, the file contexts fail */
+};
+
+static const char *const names[] = {
+	"a module that does not compile",
+	"a record that the policy rejects",
+	"a failure after the records are written",
+};
+
+static int failures;
+
+static void check(int ok, const char *when, const char *what)
+{
+	if (ok)
+		return;
+	printf("  %s: %s\n", when, what);
+	failures++;
+}
+
+static void make_dir(const char *dir)
+{
+	char path[PATH_MAX];
+
+	snprintf(path, sizeof(path), "%s%s", root, dir);
+	assert(mkdir(path, 0700) == 0);
+}
+
+static void write_file(const char *file, const char *text)
+{
+	char path[PATH_MAX];
+	FILE *fp;
+
+	snprintf(path, sizeof(path), "%s%s", root, file);
+	fp = fopen(path, "w");
+	assert(fp);
+	assert(fputs(text, fp) >= 0);
+	assert(fclose(fp) == 0);
+}
+
+/* The program that the commit runs on the file contexts. */
+static void set_compiler(const char *program)
+{
+	char path[PATH_MAX];
+
+	snprintf(path, sizeof(path), "%s/compile", root);
+	assert(unlink(path) == 0 || access(path, F_OK) != 0);
+	assert(symlink(program, path) == 0);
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
+static semanage_handle_t *connect_store(void)
+{
+	semanage_handle_t *sh = semanage_handle_create();
+
+	assert(sh);
+	/* The commits that fail report it; the test says what it finds. */
+	semanage_msg_set_callback(sh, NULL, NULL);
+	semanage_set_store_root(sh, "");
+	semanage_select_store(sh, "store", SEMANAGE_CON_DIRECT);
+	semanage_set_reload(sh, 0);
+	semanage_set_check_contexts(sh, 0);
+	assert(semanage_connect(sh) >= 0);
+	return sh;
+}
+
+static void end(semanage_handle_t *sh)
+{
+	assert(semanage_disconnect(sh) >= 0);
+	semanage_handle_destroy(sh);
+}
+
+static void set_port(semanage_handle_t *sh, int number, const char *context)
+{
+	semanage_port_key_t *key;
+	semanage_port_t *port;
+	semanage_context_t *con;
+
+	assert(semanage_port_key_create(sh, number, number, SEMANAGE_PROTO_TCP,
+					&key) >= 0);
+	assert(semanage_port_create(sh, &port) >= 0);
+	semanage_port_set_port(port, number);
+	semanage_port_set_proto(port, SEMANAGE_PROTO_TCP);
+	assert(semanage_context_from_string(sh, context, &con) >= 0);
+	assert(semanage_port_set_con(sh, port, con) >= 0);
+	assert(semanage_port_modify_local(sh, key, port) >= 0);
+	semanage_context_free(con);
+	semanage_port_free(port);
+	semanage_port_key_free(key);
+}
+
+static void del_port(semanage_handle_t *sh, int number)
+{
+	semanage_port_key_t *key;
+
+	assert(semanage_port_key_create(sh, number, number, SEMANAGE_PROTO_TCP,
+					&key) >= 0);
+	assert(semanage_port_del_local(sh, key) >= 0);
+	semanage_port_key_free(key);
+}
+
+/* Whether a port has a local record (bit 0) and is in the policy (bit 1). */
+static int has_port(semanage_handle_t *sh, int number)
+{
+	semanage_port_key_t *key;
+	int local = -1, policy = -1;
+
+	assert(semanage_port_key_create(sh, number, number, SEMANAGE_PROTO_TCP,
+					&key) >= 0);
+	assert(semanage_port_exists_local(sh, key, &local) >= 0);
+	assert(semanage_port_exists(sh, key, &policy) >= 0);
+	semanage_port_key_free(key);
+	return (local ? 1 : 0) | (policy ? 2 : 0);
+}
+
+static void set_bool(semanage_handle_t *sh, const char *name, int value)
+{
+	semanage_bool_key_t *key;
+	semanage_bool_t *boolean;
+
+	assert(semanage_bool_key_create(sh, name, &key) >= 0);
+	assert(semanage_bool_create(sh, &boolean) >= 0);
+	assert(semanage_bool_set_name(sh, boolean, name) >= 0);
+	semanage_bool_set_value(boolean, value);
+	assert(semanage_bool_modify_local(sh, key, boolean) >= 0);
+	semanage_bool_free(boolean);
+	semanage_bool_key_free(key);
+}
+
+static int has_bool(semanage_handle_t *sh, const char *name)
+{
+	semanage_bool_key_t *key;
+	int local = -1;
+
+	assert(semanage_bool_key_create(sh, name, &key) >= 0);
+	assert(semanage_bool_exists_local(sh, key, &local) >= 0);
+	semanage_bool_key_free(key);
+	return local;
+}
+
+static void set_login(semanage_handle_t *sh, const char *name)
+{
+	semanage_seuser_key_t *key;
+	semanage_seuser_t *seuser;
+
+	assert(semanage_seuser_key_create(sh, name, &key) >= 0);
+	assert(semanage_seuser_create(sh, &seuser) >= 0);
+	assert(semanage_seuser_set_name(sh, seuser, name) >= 0);
+	assert(semanage_seuser_set_sename(sh, seuser, "system_u") >= 0);
+	assert(semanage_seuser_set_mlsrange(sh, seuser, "s0") >= 0);
+	assert(semanage_seuser_modify_local(sh, key, seuser) >= 0);
+	semanage_seuser_free(seuser);
+	semanage_seuser_key_free(key);
+}
+
+static int has_login(semanage_handle_t *sh, const char *name)
+{
+	semanage_seuser_key_t *key;
+	int local = -1, policy = -1;
+
+	assert(semanage_seuser_key_create(sh, name, &key) >= 0);
+	assert(semanage_seuser_exists_local(sh, key, &local) >= 0);
+	assert(semanage_seuser_exists(sh, key, &policy) >= 0);
+	semanage_seuser_key_free(key);
+	return (local ? 1 : 0) | (policy ? 2 : 0);
+}
+
+static void set_user(semanage_handle_t *sh, const char *name)
+{
+	semanage_user_key_t *key;
+	semanage_user_t *user;
+
+	assert(semanage_user_key_create(sh, name, &key) >= 0);
+	assert(semanage_user_create(sh, &user) >= 0);
+	assert(semanage_user_set_name(sh, user, name) >= 0);
+	assert(semanage_user_set_prefix(sh, user, "user") >= 0);
+	assert(semanage_user_set_mlslevel(sh, user, "s0") >= 0);
+	assert(semanage_user_set_mlsrange(sh, user, "s0") >= 0);
+	assert(semanage_user_add_role(sh, user, "test_r") >= 0);
+	assert(semanage_user_modify_local(sh, key, user) >= 0);
+	semanage_user_free(user);
+	semanage_user_key_free(key);
+}
+
+static int has_user(semanage_handle_t *sh, const char *name)
+{
+	semanage_user_key_t *key;
+	int local = -1, policy = -1;
+
+	assert(semanage_user_key_create(sh, name, &key) >= 0);
+	assert(semanage_user_exists_local(sh, key, &local) >= 0);
+	assert(semanage_user_exists(sh, key, &policy) >= 0);
+	semanage_user_key_free(key);
+	return (local ? 1 : 0) | (policy ? 2 : 0);
+}
+
+static void set_fcontext(semanage_handle_t *sh, const char *expr)
+{
+	semanage_fcontext_key_t *key;
+	semanage_fcontext_t *fcontext;
+	semanage_context_t *con;
+
+	assert(semanage_fcontext_key_create(sh, expr, SEMANAGE_FCONTEXT_ALL,
+					    &key) >= 0);
+	assert(semanage_fcontext_create(sh, &fcontext) >= 0);
+	assert(semanage_fcontext_set_expr(sh, fcontext, expr) >= 0);
+	semanage_fcontext_set_type(fcontext, SEMANAGE_FCONTEXT_ALL);
+	assert(semanage_context_from_string(sh, FILE_CON, &con) >= 0);
+	assert(semanage_fcontext_set_con(sh, fcontext, con) >= 0);
+	assert(semanage_fcontext_modify_local(sh, key, fcontext) >= 0);
+	semanage_context_free(con);
+	semanage_fcontext_free(fcontext);
+	semanage_fcontext_key_free(key);
+}
+
+static int has_fcontext(semanage_handle_t *sh, const char *expr)
+{
+	semanage_fcontext_key_t *key;
+	int local = -1;
+
+	assert(semanage_fcontext_key_create(sh, expr, SEMANAGE_FCONTEXT_ALL,
+					    &key) >= 0);
+	assert(semanage_fcontext_exists_local(sh, key, &local) >= 0);
+	semanage_fcontext_key_free(key);
+	return local;
+}
+
+/* The line of a login in the installed seusers file. */
+static int installed_login(const char *name)
+{
+	char path[PATH_MAX], line[256];
+	size_t len = strlen(name);
+	int found = 0;
+	FILE *fp;
+
+	snprintf(path, sizeof(path), "%s/etc/selinux/store/seusers", root);
+	fp = fopen(path, "r");
+	assert(fp);
+	while (fgets(line, sizeof(line), fp))
+		if (!strncmp(line, name, len) && line[len] == ':')
+			found = 1;
+	fclose(fp);
+	return found;
+}
+
+/*
+ * Nothing of the failed transaction is there: its additions are neither
+ * local records nor in the policy, and the local port that it deleted is
+ * both.
+ */
+static void check_unchanged(semanage_handle_t *sh, const char *when)
+{
+	check(has_port(sh, 8080) == 0, when, "the added port is there");
+	check(has_port(sh, 8081) == 3, when, "the deleted port is gone");
+	check(has_bool(sh, "test_bool") == 0, when, "the boolean is set");
+	check(has_login(sh, "failed") == 0, when, "the added login is there");
+	check(has_user(sh, "failed_u") == 0, when, "the added user is there");
+	check(has_fcontext(sh, "/failed") == 0, when,
+	      "the added file context is there");
+}
+
+static void test_failed_commit(enum failure how)
+{
+	semanage_handle_t *sh = connect_store();
+	semanage_handle_t *other;
+
+	/* Read each kind of record before the transaction. */
+	check_unchanged(sh, "before the transaction");
+
+	assert(semanage_begin_transaction(sh) >= 0);
+	set_port(sh, 8080, PORT_CON);
+	del_port(sh, 8081);
+	set_bool(sh, "test_bool", 1);
+	set_login(sh, "failed");
+	set_user(sh, "failed_u");
+	set_fcontext(sh, "/failed");
+	if (how == BROKEN_MODULE)
+		assert(semanage_module_install(sh, (char *)broken,
+					       sizeof(broken) - 1, "broken",
+					       "cil") >= 0);
+	if (how == BAD_RECORD)
+		set_port(sh, 8082, "system_u:object_r:missing_t:s0");
+	if (how == AFTER_FLUSH)
+		set_compiler("/bin/false");
+	assert(semanage_commit(sh) < 0);
+	set_compiler("/bin/true");
+
+	check_unchanged(sh, "after the failed commit");
+
+	/* Another handle sees the store. */
+	other = connect_store();
+	check_unchanged(other, "on another handle");
+	end(other);
+
+	/* The next transaction on the handle only adds another port. */
+	assert(semanage_begin_transaction(sh) >= 0);
+	check_unchanged(sh, "in the next transaction");
+	set_port(sh, 9090, PORT_CON);
+	check(semanage_commit(sh) >= 0, "the next transaction",
+	      "its commit fails");
+	check(has_port(sh, 9090) == 3, "after the next commit",
+	      "its port is not there");
+	check_unchanged(sh, "after the next commit");
+	end(sh);
+
+	other = connect_store();
+	check(has_port(other, 9090) == 3, "on a new handle",
+	      "the port of the next transaction is not there");
+	check_unchanged(other, "on a new handle");
+	check(!installed_login("failed"), "on a new handle",
+	      "the added login is in the installed seusers");
+	end(other);
+}
+
+/* A store with one local port, in a directory of its own. */
+static void make_store(void)
+{
+	semanage_handle_t *sh;
+	char conf[PATH_MAX + 128];
+
+	assert(mkdtemp(root));
+	make_dir("/etc");
+	make_dir("/etc/selinux");
+	snprintf(conf, sizeof(conf),
+		 "usepasswd = false\n[sefcontext_compile]\n"
+		 "path = %s/compile\nargs = $@\n[end]\n",
+		 root);
+	write_file("/etc/selinux/semanage.conf", conf);
+	set_compiler("/bin/true");
+	make_dir("/store");
+	make_dir("/store/active");
+	make_dir("/store/active/modules");
+	make_dir("/store/active/modules/100");
+	make_dir("/store/active/modules/100/base");
+	write_file("/store/active/modules/100/base/cil", base);
+	write_file("/store/active/modules/100/base/lang_ext", "cil");
+	assert(semanage_set_root(root) == 0);
+
+	sh = connect_store();
+	assert(semanage_begin_transaction(sh) >= 0);
+	semanage_set_rebuild(sh, 1);
+	set_port(sh, 8081, PORT_CON);
+	assert(semanage_commit(sh) >= 0);
+	end(sh);
+}
+
+int main(void)
+{
+	unsigned int i;
+	int status, failed = 0;
+	pid_t pid;
+
+	setvbuf(stdout, NULL, _IOLBF, 0);
+	for (i = 0; i < sizeof(names) / sizeof(names[0]); i++) {
+		/* Each case in a process and in a store of its own. */
+		fflush(stdout);
+		pid = fork();
+		assert(pid >= 0);
+		if (!pid) {
+			printf("Failed commit, %s:\n", names[i]);
+			make_store();
+			test_failed_commit(i);
+			assert(nftw(root, remove_entry, 16,
+				    FTW_DEPTH | FTW_PHYS) == 0);
+			fflush(stdout);
+			_exit(failures ? 1 : 0);
+		}
+		assert(waitpid(pid, &status, 0) == pid);
+		if (!WIFEXITED(status) || WEXITSTATUS(status))
+			failed = 1;
+	}
+
+	if (failed) {
+		printf("Failed commit: FAILED.\n");
+		return 1;
+	}
+	printf("Failed commit: passed.\n");
+	return 0;
+}
-- 
2.56.1

