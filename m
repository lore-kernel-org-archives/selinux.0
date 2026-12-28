Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.222.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798492050;
	b=X7+VWy4gly3j4GTpJfGcQ9+ydi9K8vixowTg+kTqDjmZq7gGY3A7+7F0BKJVG03f45aM
	 i6nSgg+inzcE0kxuQDwIEik+MGb/l1chcuIt+9+/BHtdc7+5ZF3pceJ1dH9l9cu1BvD6N
	 l5M4rk6zkBe3oKEkEVy0pXjUvjwOkgDyvQNWQofz2yhnRUIlcrt+RCpWJyFOhWl1/KOtT
	 yEtrtqRZMhxbx/l7ub7ITIfujr289rm7c8WJaJNaa+4YjL+KPp8meHchHKQ9CDQsycukJ
	 H8xS4g3aFeHB8x2pfDUe1MN13cMNHvjthaH7dDfcI+euixaUCmlXfvnZGE2sR+qn/yg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798492050;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=IyA/CQanJB8aF6+HRMHY4hUSu8w9invQRY5+YZGuDpI=;
	b=gQYgk4a5h+zAHW6JgI/gm2sduBlD8IJCojQc4LXTYIqzIZOMuriMQUyTZZykBubi4gfD
	 SzM7kp5K8obJWT/7o0N599RwiAqBKOU14/KOSkX9XZsa53ISNJYA395i4+ZAxz2+PGvm2
	 zzsjo05OmwgYkudh5BP7LKaa+q3gBD4Go6s7mgb+9AJ+Yw2mW7Z4lON6dWHLyL7Hsxkis
	 ld6ZjzZ/xv9/VcfjbCPAyt9JvYlu10LciRCmlKuCBBKyegmHqcid5xPm6/A2aOeNVDnze
	 3Q6Ak6sN3RzlW7eXuVW4HtkzOGU1rIR8rVJEWUUBtp17Usdrp9bcy69HGxZk8flpWKA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="qoLV/MMH";
	arc=none smtp.remote-ip=209.85.222.172
Received: from mail-qk1-f172.google.com (mail-qk1-f172.google.com [209.85.222.172])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 04D65606A68B
	for <selinux@vger.kernel.org>; Mon, 28 Dec 2026 21:07:29 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 04D65606A68B
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=qoLV/MMH
Received: by mail-qk1-f172.google.com with SMTP id af79cd13be357-954596b8e8cso609875885a.0
        for <selinux@vger.kernel.org>; Mon, 28 Dec 2026 13:07:29 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798492049; x=1799096849; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=IyA/CQanJB8aF6+HRMHY4hUSu8w9invQRY5+YZGuDpI=;
        b=qoLV/MMHP+fII4WBxN4T6QUf0A+OljyZaXZ4WGLP0GG9FLlinlDcLaeyfJFm18oABg
         6EBCUvfJDRnZqWKivQvEwn1UVLXSP4UvysvsgTV36/fUi0VL8882c6tDKki/NvoB5+Iy
         jkDFRqKURWP08eG0zOphV5a1oqIKl8Nlkgk3BEpB3BTersCxeGbjGbhtPCRX68AfDhu9
         RnhcgmAVv0Y9j4jrJfKeLvtUT5RRz0sgfcd50OnL4H+Awl5KhHXXPfDXqpP4UzLHhp3M
         lu+YznNliuzHRzeie8IKc1PgMLQ8vY/wbV2ZKXrlytwCyVVLStvzUUcKliWI9jhIccRH
         JwFA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798492049; x=1799096849;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=IyA/CQanJB8aF6+HRMHY4hUSu8w9invQRY5+YZGuDpI=;
        b=cEiESK9n5vewUma6jAA75wlTQ9GR/irBhe5rLpKBDDMVnSA3PMeuivoTZK3YXKqPYL
         xbCutbI0v5vhNen4+IsoDF2IQ5Nxt934qY8p2+jP05p3b3d8T/1wR6hSlzpwFjXkGGY9
         viQywF+lOAzAOALq1gyMMjCbs1Y+Uab/I+Jjrr9FlzAOu2kqM9U4pvat+JlfZQBPOt5+
         1SC67Dls5pQOM5mghloZ77p6h6Wwb7JS77Ti7zn6iz2moOIVqiSE1zBrqiTThtCRwSmr
         u8yLfuEppNyXsDYQHk7HCm1j0Nl1ycuLsW9uPJ72nkhoFeh3Op7V0GyKNsNd51ykMHFN
         N/Pw==
X-Gm-Message-State: AB4q+uFILj0R4kq+htdXgUEB1EqI6/lECTb69hWuOTsg3uCVZFxFLeXr
	rq3bMB0T+rU3kDI6boXq3BwBmTnxhi2zHwEvA+EgZd8r1dsEReREpNH7l48VV0vx
X-Gm-Gg: AZFdTZe8DD6WPXkJvmvJgInfAA3GRdWumlg2thr0/rDD2TzVULLqZC+4NRte+mv/g3H
	aHqSJN81JC8La/zM4WpzhG1BIGNvAAF1ZXT+5O1irThx8EIFNo7/jtdMUIPiVJJqBWL03+V1/3O
	xkZd9DyX223rRlyc3ywrhFlZUyKewlW2warvy1ANad22Da4nWs2d308P4q7WKPJS/dgcDCcsm8B
	ZeVZY0e2OEyShnV72ChhRMvJpqaLiZaACoC66iK9E51IiKlhTzp92KU8zH9TauG5LP6mRvlsa+M
	wdE0GJNqgvwrERHdXMlrpHauH337K4aJz+yaoJx+lGfooZHm+4q+/uVQ1J2jKqvuHmoURTG18dW
	u6pHmrRCioMcozAlD1yyFnuctofD1C/HgCFM+PamB0032t/AqFGu0vyUJls3ieDSlGD9fBFH4u0
	DiQEfQRqCOsaeOsC0E2jJacoH27DjKV6KaBMaL1IN4Pb2P84QeOEz0H/a+NPgOFiZmsg6579NiE
	semgsugaiYReAD5Hrl110W8skwnKbe1Kk+JcTNqb39mHbJC33Plxl6Yfc1O+0dRO2S/4i+/I9Ba
	PtexPR5c5NWZxqC0iTrAE+Ck+WtyIQ3U8qWknpaeGe8oKbL0XqdR4efhWzazasCyzSSOU821uxH
	KcspgrVrVy1IE6x92LES+DlPnQj2qX9Y9y+pHgqbtuJ+wyM22jtAwusLLSdyEln14VpiOr2htus
	GIg2i1rCzfcTZzOAWFog3WwBTf/WC5FE8P4gIW8k6gAhvqlGOSA0/fUo1Wb0L2vnl992vy
X-Received: by 2002:a05:620a:4611:b0:952:7177:b893 with SMTP id af79cd13be357-9562c6ca6acmr3811319585a.43.1798492048955;
        Mon, 28 Dec 2026 13:07:28 -0800 (PST)
Received: from fedora (ec2-52-70-167-183.compute-1.amazonaws.com. [52.70.167.183])
        by smtp.gmail.com with ESMTPSA id af79cd13be357-951df9f7de6sm2206175685a.26.2026.12.28.13.07.28
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 28 Dec 2026 13:07:28 -0800 (PST)
From: Stephen Smalley <stephen.smalley.work@gmail.com>
To: selinux@vger.kernel.org
Cc: plautrba@redhat.com,
	omosnacek@gmail.com,
	jason@perfinion.com,
	jwcart2@gmail.com,
	cathy.hu@suse.com,
	Stephen Smalley <stephen.smalley.work@gmail.com>
Subject: [PATCH 032/423] libsemanage: read the records of a read-only store in a transaction
Date: Mon, 28 Dec 2026 15:59:43 -0500
Message-ID: <20261228210648.3758819-32-stephen.smalley.work@gmail.com>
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

With ro-store-root set and the policy only in the read-only store,
semanage login -l lists the login mappings of the policy, but the first
change to one of them fails:

    # semanage login -m -s system_u root
    ValueError: Login mapping for root is not defined

In the same state, a client that looks up a user of the policy in a
transaction gets it with the prefix "user" in place of the one that the
policy gives it.  When the client changes another field and stores the
user with semanage_user_modify_local(), the commit writes that prefix
to users_extra.local.  The file contexts of the policy are missing in
the transaction as well.

The login mappings, the prefixes and the file contexts of a policy are
in the seusers, users_extra and file_contexts files beside its
policy.kern.  Outside a transaction semanage_path_read() takes each of
them from the read-only store when the writable store does not have it.
A transaction reads the sandbox, a copy of the writable store, and
there only the files of the local records fall back.  Until the first
commit the sandbox has none of the three, so their databases are empty,
as they have been since 3.12.  Since commit b05fa0620ce7 ("libsemanage:
read policy records from a read-only store") a transaction finds the
users in the kernel policy of the read-only store, and
semanage_user_join() gives a user without a prefix record the default
prefix; before that commit the lookup of the user failed.

Let the sandbox fall back for the three files as long as it has no
kernel policy, which is when the policy databases read the one of the
read-only store.  The first commit builds the policy and writes all
three, so the sandbox has its own from then on.  Where the policy has
no login mappings or prefixes, the file is empty since commit
548d3f236219 ("libsemanage: keep file databases cleared when
ro-store-root is set") and hides the one of the read-only store.  Fall
back for file_contexts.homedirs without that condition, as outside a
transaction: a commit writes that file only if genhomedircon is
enabled.

The new test builds a policy, makes its store the read-only one and
compares the lookups in a transaction with those outside of one.

Not changed: a commit made before 548d3f236219 as the first one, with a
policy that has no login mappings or prefixes, left a writable store
with a kernel policy but without seusers and users_extra.  A
transaction on such a store finds no records of that kind, as before,
while a lookup outside of one still takes them from the read-only
store.  The next commit writes the two files.

Reference: ANT-2026-5A3Z6715
Fixes: b05fa0620ce7 ("libsemanage: read policy records from a read-only store")
Signed-off-by: Stephen Smalley <stephen.smalley.work@gmail.com>
---
 libsemanage/src/semanage_store.c              |  22 +-
 libsemanage/tests/.gitignore                  |   1 +
 libsemanage/tests/Makefile                    |   6 +
 .../tests/regression/test_ro_store_records.c  | 256 ++++++++++++++++++
 4 files changed, 281 insertions(+), 4 deletions(-)
 create mode 100644 libsemanage/tests/regression/test_ro_store_records.c

diff --git a/libsemanage/src/semanage_store.c b/libsemanage/src/semanage_store.c
index 8131918c738a..044e03a5f918 100644
--- a/libsemanage/src/semanage_store.c
+++ b/libsemanage/src/semanage_store.c
@@ -568,10 +568,14 @@ const char *semanage_policydb_path(int in_transaction,
 
 /*
  * First-existing of the writable ACTIVE path and each RO ACTIVE path,
- * for read-side lookups. TMP also falls back for local record files;
- * generated policy files and PREVIOUS never fall back. An existing empty
- * writable file shadows the read-only file, including after deleting
- * the last local record.
+ * for read-side lookups. TMP also falls back for local record files and
+ * for file_contexts.homedirs, which a commit without genhomedircon does
+ * not write. For the other record files that a commit generates, TMP
+ * falls back as long as it has no kernel policy: the records are then
+ * those of the read-only policy that semanage_policydb_path() selects.
+ * Other generated policy files and PREVIOUS never fall back. An existing
+ * empty writable file shadows the read-only file, including after
+ * deleting the last local record.
  */
 const char *semanage_path_read(enum semanage_store_defs store,
 			       enum semanage_sandbox_defs file)
@@ -591,6 +595,16 @@ const char *semanage_path_read(enum semanage_store_defs store,
 		case SEMANAGE_USERS_BASE_LOCAL:
 		case SEMANAGE_USERS_EXTRA_LOCAL:
 		case SEMANAGE_STORE_FC_LOCAL:
+		case SEMANAGE_STORE_FC_HOMEDIRS:
+			break;
+		case SEMANAGE_USERS_EXTRA:
+		case SEMANAGE_STORE_FC:
+		case SEMANAGE_STORE_SEUSERS:
+			/* A sandbox with a kernel policy has its records. */
+			if (access(semanage_path(store, SEMANAGE_STORE_KERNEL),
+				   F_OK) == 0 ||
+			    errno != ENOENT)
+				return path;
 			break;
 		default:
 			return path;
diff --git a/libsemanage/tests/.gitignore b/libsemanage/tests/.gitignore
index 8f0b3d122783..df100e3c5d9b 100644
--- a/libsemanage/tests/.gitignore
+++ b/libsemanage/tests/.gitignore
@@ -4,6 +4,7 @@ test-genhomedircon-parent
 test-install-stale-disabled
 /test-config-empty
 test-ro-store-policydb
+/test-ro-store-records
 /test-ro-store-self
 /test-ro-store-unreadable
 test-read-lock-release
diff --git a/libsemanage/tests/Makefile b/libsemanage/tests/Makefile
index 18ecd8ff18eb..e6e15c729440 100644
--- a/libsemanage/tests/Makefile
+++ b/libsemanage/tests/Makefile
@@ -32,6 +32,7 @@ clean distclean:
 	rm -f test-genhomedircon-default-root
 	rm -f test-genhomedircon-conflict
 	rm -f test-ro-store-unreadable
+	rm -f test-ro-store-records
 	rm -f test-pending-user
 
 test: all test-genhomedircon-parent test-ro-store-policydb test-read-lock-release test-install-stale-disabled test-ro-store-clear test-genhomedircon-user-home test-genhomedircon-default-root test-pending-user test-genhomedircon-conflict
@@ -49,6 +50,7 @@ test: all test-genhomedircon-parent test-ro-store-policydb test-read-lock-releas
 	./test-genhomedircon-conflict
 	./test-pending-user
 	./test-ro-store-unreadable
+	./test-ro-store-records
 
 test-config-empty: regression/test_config_empty.c ../src/libsemanage.a
 	$(CC) $(CFLAGS) $(LDFLAGS) -o $@ $^ -Wl,--wrap=strdup $(LDLIBS)
@@ -76,6 +78,10 @@ test-install-stale-disabled: regression/test_install_stale_disabled.c ../src/lib
 test-ro-store-clear: regression/test_ro_store_clear.c ../src/libsemanage.a
 	$(CC) $(CFLAGS) $(LDFLAGS) -o $@ $^ $(LDLIBS)
 
+test: test-ro-store-records
+test-ro-store-records: regression/test_ro_store_records.c ../src/libsemanage.a
+	$(CC) $(CFLAGS) $(LDFLAGS) -o $@ $^ $(LDLIBS)
+
 test: test-ro-store-unreadable
 test-ro-store-unreadable: regression/test_ro_store_unreadable.c ../src/libsemanage.a
 	$(CC) $(CFLAGS) $(LDFLAGS) -o $@ $^ $(LDLIBS)
diff --git a/libsemanage/tests/regression/test_ro_store_records.c b/libsemanage/tests/regression/test_ro_store_records.c
new file mode 100644
index 000000000000..9a60e3d2c863
--- /dev/null
+++ b/libsemanage/tests/regression/test_ro_store_records.c
@@ -0,0 +1,256 @@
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
+static const char conf[] = "module-store = direct\n"
+			   "ro-store-root = /ro\n"
+			   "disable-genhomedircon = true\n"
+			   "[sefcontext_compile]\n"
+			   "path = /bin/true\n"
+			   "args = $@\n"
+			   "[end]\n";
+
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
+	"(type staff_t)\n"
+	"(role object_r)\n"
+	"(role staff_r)\n"
+	"(role sysadm_r)\n"
+	"(roletype object_r kernel_t)\n"
+	"(roletype staff_r staff_t)\n"
+	"(roletype sysadm_r staff_t)\n"
+	"(allow staff_t kernel_t (file (read)))\n"
+	"(user system_u)\n"
+	"(userrole system_u object_r)\n"
+	"(userlevel system_u (s0))\n"
+	"(userrange system_u ((s0) (s0)))\n"
+	"(user staff_u)\n"
+	"(userrole staff_u staff_r)\n"
+	"(userlevel staff_u (s0))\n"
+	"(userrange staff_u ((s0) (s0)))\n"
+	"(user sysadm_u)\n"
+	"(userrole sysadm_u sysadm_r)\n"
+	"(userlevel sysadm_u (s0))\n"
+	"(userrange sysadm_u ((s0) (s0)))\n";
+
+/* What the generated record files of the store are made from. */
+static char records[] =
+	"(userprefix staff_u staff)\n"
+	"(userprefix sysadm_u sysadm)\n"
+	"(selinuxuser root staff_u ((s0) (s0)))\n"
+	"(filecon \"/test\" any (system_u object_r kernel_t ((s0) (s0))))\n";
+
+/* A module of the same name without any of that. */
+static char no_records[] = "(type local_t)\n";
+
+static const char homedirs[] = "/home/[^/]+/.+\tstaff_u:object_r:staff_t:s0\n";
+
+static char root[] = "/tmp/semanage-ro-store-XXXXXX";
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
+static void write_file(const char *path, const char *text)
+{
+	FILE *fp = fopen(in_root(path), "w");
+
+	assert(fp);
+	assert(fputs(text, fp) >= 0);
+	assert(fclose(fp) == 0);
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
+static semanage_handle_t *connect_store(int in_transaction)
+{
+	semanage_handle_t *sh = semanage_handle_create();
+
+	assert(sh);
+	semanage_msg_set_callback(sh, NULL, NULL);
+	semanage_set_create_store(sh, 1);
+	semanage_set_reload(sh, 0);
+	semanage_set_check_contexts(sh, 0);
+	semanage_set_store_root(sh, "");
+	semanage_select_store(sh, "store", SEMANAGE_CON_DIRECT);
+	assert(semanage_connect(sh) >= 0);
+	if (in_transaction)
+		assert(semanage_begin_transaction(sh) >= 0);
+	return sh;
+}
+
+static void disconnect_store(semanage_handle_t *sh)
+{
+	assert(semanage_disconnect(sh) >= 0);
+	semanage_handle_destroy(sh);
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
+/*
+ * Ask a new handle for the records of the policy: the prefix of staff_u,
+ * the login mapping of root, the number of file contexts and the number
+ * of those for home directories.
+ */
+static void check(int in_transaction, const char *prefix, int login,
+		  unsigned int fcontexts, unsigned int home_fcontexts)
+{
+	semanage_handle_t *sh = connect_store(in_transaction);
+	semanage_fcontext_t **list;
+	semanage_user_key_t *user_key;
+	semanage_seuser_key_t *login_key;
+	semanage_user_t *user;
+	unsigned int count, i;
+	int exists;
+
+	assert(semanage_user_key_create(sh, "staff_u", &user_key) >= 0);
+	assert(semanage_user_query(sh, user_key, &user) >= 0);
+	assert(!strcmp(semanage_user_get_prefix(user), prefix));
+	semanage_user_free(user);
+	semanage_user_key_free(user_key);
+
+	assert(semanage_seuser_key_create(sh, "root", &login_key) >= 0);
+	assert(semanage_seuser_exists(sh, login_key, &exists) >= 0);
+	assert(exists == login);
+	semanage_seuser_key_free(login_key);
+
+	assert(semanage_fcontext_count(sh, &count) >= 0);
+	assert(count == fcontexts);
+
+	assert(semanage_fcontext_list_homedirs(sh, &list, &count) >= 0);
+	assert(count == home_fcontexts);
+	for (i = 0; i < count; i++)
+		semanage_fcontext_free(list[i]);
+	free(list);
+
+	disconnect_store(sh);
+}
+
+/*
+ * Give sysadm_u another role the way a client does: look the user up in
+ * the transaction, change it and store it as a local record. The record
+ * has the prefix that the lookup returned.
+ */
+static void add_role(void)
+{
+	semanage_handle_t *sh = connect_store(1);
+	semanage_user_key_t *key;
+	semanage_user_t *user;
+
+	assert(semanage_user_key_create(sh, "sysadm_u", &key) >= 0);
+	assert(semanage_user_query(sh, key, &user) >= 0);
+	assert(semanage_user_add_role(sh, user, "staff_r") >= 0);
+	assert(semanage_user_modify_local(sh, key, user) >= 0);
+	semanage_user_free(user);
+	commit(sh);
+
+	sh = connect_store(0);
+	assert(semanage_user_query_local(sh, key, &user) >= 0);
+	assert(semanage_user_has_role(user, "staff_r"));
+	assert(!strcmp(semanage_user_get_prefix(user), "sysadm"));
+	semanage_user_free(user);
+	semanage_user_key_free(key);
+	disconnect_store(sh);
+}
+
+int main(void)
+{
+	semanage_handle_t *sh;
+	char path[PATH_MAX];
+
+	assert(mkdtemp(root));
+	assert(mkdir(in_root("/etc"), 0700) == 0);
+	assert(mkdir(in_root("/etc/selinux"), 0700) == 0);
+	assert(mkdir(in_root("/ro"), 0700) == 0);
+	write_file("/etc/selinux/semanage.conf", conf);
+	assert(semanage_set_root(root) == 0);
+
+	/*
+	 * Build the policy in the writable store and make that the read-only
+	 * one, so that the policy has no commit in the writable store.
+	 * genhomedircon is disabled: its file is written here.
+	 */
+	sh = connect_store(1);
+	install(sh, "base", base);
+	install(sh, "records", records);
+	commit(sh);
+	write_file("/store/active/file_contexts.homedirs", homedirs);
+	strcpy(path, in_root("/store"));
+	assert(rename(path, in_root("/ro/store")) == 0);
+
+	/* A transaction sees the same records as a lookup outside of one. */
+	check(0, "staff", 1, 1, 1);
+	check(1, "staff", 1, 1, 1);
+
+	/* So the first local change stores the prefix of the policy. */
+	add_role();
+	check(0, "staff", 1, 1, 1);
+	check(1, "staff", 1, 1, 1);
+
+	/*
+	 * A local module replaces the one that the records came from. The
+	 * empty files of this commit hide those of the read-only store,
+	 * except for the one that only genhomedircon writes.
+	 */
+	sh = connect_store(1);
+	install(sh, "records", no_records);
+	commit(sh);
+	check(0, "user", 0, 0, 1);
+	check(1, "user", 0, 0, 1);
+
+	/*
+	 * A commit of an older libsemanage left no file where it had no
+	 * records. The policy is still the local one: a transaction does not
+	 * take the records of the other policy.
+	 */
+	assert(unlink(in_root("/store/active/users_extra")) == 0);
+	assert(unlink(in_root("/store/active/seusers")) == 0);
+	check(1, "user", 0, 0, 1);
+
+	assert(nftw(root, remove_entry, 16, FTW_DEPTH | FTW_PHYS) == 0);
+	printf("Read-only store root records in a transaction: passed.\n");
+	return 0;
+}
-- 
2.56.1

