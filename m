Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.160.181
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797437736;
	b=XBgwvllc89goNrGLNqjbkhGEZ5yo/y9pZ2Y1MxTlDdWEuKv0HojsjTqZwCQX0Evb5mNj
	 RejyX0boHp1YE9bTnI0ZgbT+ON0sH0V79OrKS71QCLiQH6FezVPVOIVlOgsQlOoCW9pFS
	 joEJlkOQy7fr2Qq3VeMYlTeFZzAzceh+1ep/xkD0RoU6iPcns2sAvJBBfZbKDRHuuhb93
	 xtyWmt9uLx5XSoLzyrOM7ymnW0FUAxl60Y8Yyoea/2WgsXB+F/6WfkBf7YrdMrpzciVvV
	 uVklP2MKuFsWGkZ7bSXL3SrLNlh6CIENxL/ytEU2HUGo/4rNv4tokRoQFbN7J6U28qw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797437736;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=nBdsc+uXPivW82Iet+7zaXy/VxqpdxPa1ptLS+sFzZU=;
	b=RU/F+dwKd8EwqAv7mOyP+BEkHkDYUmJ76T7ohN3DKHAa84aJVzB9gV3GBrrejDKFrB4F
	 FGnOPcG3t8tl27Gz1cM303cJCcKODoe//ARTHELec1/+ljL81igcg1JXiqvuJcrNnc3s2
	 Tc08MXyLXHK3UT+Sve2iCQIriBrTCyRjXOm9du4SOnUyngATSnsOYk4cbcYPpZAm4tAF6
	 JmGJAqkTJXy9DtxhpOzAvBcjKLxV0fmRQGc/79D5RS0ZT6d3MuI11W/r8bdN+HG6By93G
	 TMTv4IC9hi/JOXzbN0QwBghCi2/REdVeZusHCS7UDWEe4VutN2Zsu5KPZ0p/OuCja0w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="tCq/4/KW";
	arc=none smtp.remote-ip=209.85.160.181
Received: from mail-qt1-f181.google.com (mail-qt1-f181.google.com [209.85.160.181])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 622FC606A322
	for <selinux@vger.kernel.org>; Wed, 16 Dec 2026 16:15:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 622FC606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=tCq/4/KW
Received: by mail-qt1-f181.google.com with SMTP id d75a77b69052e-55e717f7c9fso22939181cf.1
        for <selinux@vger.kernel.org>; Wed, 16 Dec 2026 08:15:36 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797437735; x=1798042535; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=nBdsc+uXPivW82Iet+7zaXy/VxqpdxPa1ptLS+sFzZU=;
        b=tCq/4/KWNbrsjYKjsYUN88oVShCIdM1W9sC4tTqyv35cWcwD9pJ05yIARUvoN9nlOV
         MLJyhpLYVMWEAtQenJxDmJCrK9JfmrwCtCvcFof1N/YhhuHiKjTV9/Afrnq/87W9oEWu
         waBBRBMkzazMyXRC5AQ+3O94HhV6DPn8oveE0dBRJhf8rgq9SgRzZMWekLwG6tXiQDIx
         2WAXcu6mAqlu/QZk5wlt8TISo+bQS5N/p1s8TVoob7PuvtT/VX5BT6Br02TIPsGO76eZ
         mX58TTHAZhQ2+S9wghGuX0kA7f5PAE662WNLRy9jv39ZNyk/aty4dt9SjRPQpB0OVQFr
         2lMQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797437735; x=1798042535;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=nBdsc+uXPivW82Iet+7zaXy/VxqpdxPa1ptLS+sFzZU=;
        b=vqocQ/zQSnnkcfSt+SDm+G7TpOCwvI9ZNgUxRzFUxFomM0Uy/XtYVomBan4Tkd8kw+
         FMbzLvoOxE2R19o2ypOBBwH8bWoGP8FgiZDwFeumTh+0mC6ysNe3DK0/8tA6FwsPORAl
         VRlhQ79pgHa+gaJBI1nxp0+hueIjayT99WrEJKB5aSCj54Q8pp8DqVIz1H39MBMwvwKc
         /cRXIOa+g62VXDdRj3HVOJ43NtgSUOCJgnPIsmkAAsiNsqakk1+rZWToveEEWLA46e4/
         EE2BY4QhYeTDwTV4BOk7v0MNLlpdvkWrfTkCh4H9KScdw0nwWPFyh5NoXp57q0oaN5Qp
         fQGA==
X-Gm-Message-State: AB4q+uFRZ0xlADPemMQttM17rvibMJLig6HZittY7ea0tBcZNVpJ3U4D
	0+qyc1LvfpZksK5Ll0cc425GnVmM2S4h/poFb3e17eUZxXY0Sb//A3VQMcDxbxDL
X-Gm-Gg: AZFdTZd4jBjaf+LvyWea4qwAMTGsnAWs7Dh/iSD1WI8EdKSx+ge3aO02nif16UpRZhA
	q69lRQjcNr5T10R3HZQqvAUtfTnAu+pHPHFvfRTan4QEmIB45P+iFpediQ6jN6I9hwYnok5YmFw
	mn+RKOgprSZ4j6EIJbtG+77DbbpNTh14oknSFrOCarZfLEXtJgz1rrTDBGAD+PeLEv8eT0i5+if
	84h0FWiL/cSvPogsnf+QNddPoYW08LIqipvP2TrkyHG6ImrQ3Qa9Ztn3sJcbpV0j+QmPsAoRVbr
	SP2ohaOmJHzUmsrKZkISbW7mWGAtasa7vFamJzCMmceBEz//3x0ZsWIl+6/Jjv9MteRtZV/72+U
	9idTyQyCYkN5Rxj6qMFzoEvdpZEbE1zdt6P2BNnXLYbHFITWbyb+AGfe7rSsipTLQQRUVolgWM7
	Y1swneKN09n3mP9b+LTHjy7UZAqe2PioZPSNWFeFNFXhHeACqcBVdpcI+/S43D2FQpOCDdQyS6/
	gvzGiTzWfCU7yiwDqke1Px6tlFVcH55x5QJftsp5y8I2wp8W+uKRK7ESO0bVKwndxnr4CaYo7lp
	9S5dIahZsb3NorFqTL8zICiZbnAe/csnkUNwK9oqo7M5MJE/v1baMi8NOYucTPGspMkEncRKune
	THJuDrD5XZtLjDbbH3c9BJuRnExbTgzUZhuEuCK+UdAmc5RBXn/t/azsnGshbr5UenbsBHd3aFw
	D0UucXDrg4A5ARaFBGRYynqA+A8Ik+aitQjG7JGYIXXmvMbH6jDmEPlCWJRHJiwmdFXN9W
X-Received: by 2002:a05:622a:164e:b0:560:2217:32d0 with SMTP id d75a77b69052e-5603ff5e558mr41943371cf.28.1797437735198;
        Wed, 16 Dec 2026 08:15:35 -0800 (PST)
Received: from fedora (ec2-52-70-167-183.compute-1.amazonaws.com. [52.70.167.183])
        by smtp.gmail.com with ESMTPSA id 6a1803df08f44-924358474acsm21417566d6.35.2026.12.16.08.15.34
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
Subject: [PATCH v4 12/34] libsemanage: do not restore seusers of removed modules from .linked files
Date: Wed, 16 Dec 2026 11:14:47 -0500
Message-ID: <20261216161510.920406-12-stephen.smalley.work@gmail.com>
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

A rebuild of the policy saves the seusers and users_extra records of the
modules in seusers.linked and users_extra.linked. A commit that does not
need a rebuild, e.g. after a change of a boolean or of a local login,
copies these files over seusers and users_extra and merges the local
records into them.

When the modules have no such records, the rebuild only clears seusers
and users_extra and leaves the .linked files as they are. After the last
module with a selinuxuser statement has been removed or disabled, its
login mappings are gone, but the next commit without a rebuild brings
them back, and the logins get the SELinux user again that was meant to be
revoked. The same goes for userprefix statements. This happens with and
without ro-store-root.

Write empty .linked files in this case. A store that has an old file
already is corrected by its next rebuild, e.g. with "semodule -B".

Both files are required for a commit without a rebuild. They now exist
even if no module has had such records, so that stores without them no
longer rebuild the policy on every commit.

Add a regression test that removes and disables such a module, with and
without a read-only store root, and then commits a change of a local
login, both before and after a forced rebuild.

Fixes: 8702a865e08b ("libsemanage: Save linked policy, skip re-link when possible")
Reference: ANT-2026-7GKXK6TB
Signed-off-by: Stephen Smalley <stephen.smalley.work@gmail.com>
---
 libsemanage/src/direct_api.c                  |  20 ++
 libsemanage/tests/.gitignore                  |   1 +
 libsemanage/tests/Makefile                    |   6 +
 .../tests/regression/test_stale_linked.c      | 295 ++++++++++++++++++
 4 files changed, 322 insertions(+)
 create mode 100644 libsemanage/tests/regression/test_stale_linked.c

diff --git a/libsemanage/src/direct_api.c b/libsemanage/src/direct_api.c
index 18ff7d0afa9c..90e384e0e18c 100644
--- a/libsemanage/src/direct_api.c
+++ b/libsemanage/src/direct_api.c
@@ -531,6 +531,18 @@ static int write_file(semanage_handle_t *sh, const char *filename,
 	return 0;
 }
 
+/*
+ * Empty the baseline that a commit without re-linking starts from, when the
+ * modules have no entries for it. An old one would bring back its entries.
+ */
+static int clear_linked_file(semanage_handle_t *sh,
+			     enum semanage_sandbox_defs file)
+{
+	const char *path = semanage_path(SEMANAGE_TMP, file);
+
+	return path ? write_file(sh, path, "", 0) : -1;
+}
+
 static int semanage_direct_update_user_extra(semanage_handle_t *sh,
 					     cil_db_t *cildb)
 {
@@ -578,6 +590,10 @@ static int semanage_direct_update_user_extra(semanage_handle_t *sh,
 		pusers_extra->dtable->drop_cache(pusers_extra->dbase);
 
 	} else {
+		retval = clear_linked_file(sh, SEMANAGE_USERS_EXTRA_LINKED);
+		if (retval < 0)
+			goto cleanup;
+
 		retval = pusers_extra->dtable->clear(sh, pusers_extra->dbase);
 	}
 
@@ -632,6 +648,10 @@ static int semanage_direct_update_seuser(semanage_handle_t *sh, cil_db_t *cildb)
 
 		pseusers->dtable->drop_cache(pseusers->dbase);
 	} else {
+		retval = clear_linked_file(sh, SEMANAGE_SEUSERS_LINKED);
+		if (retval < 0)
+			goto cleanup;
+
 		retval = pseusers->dtable->clear(sh, pseusers->dbase);
 	}
 
diff --git a/libsemanage/tests/.gitignore b/libsemanage/tests/.gitignore
index 5b0a0a86102d..08c54b9cb306 100644
--- a/libsemanage/tests/.gitignore
+++ b/libsemanage/tests/.gitignore
@@ -6,3 +6,4 @@ test-ro-store-policydb
 /test-ro-store-self
 test-read-lock-release
 /test-ro-store-clear
+/test-stale-linked
diff --git a/libsemanage/tests/Makefile b/libsemanage/tests/Makefile
index 58808ec5df7a..8ca5b1d0468d 100644
--- a/libsemanage/tests/Makefile
+++ b/libsemanage/tests/Makefile
@@ -26,6 +26,7 @@ clean distclean:
 	rm -f test-ro-store-self
 	rm -f test-read-lock-release
 	rm -f test-ro-store-clear
+	rm -f test-stale-linked
 
 test: all test-genhomedircon-parent test-ro-store-policydb test-read-lock-release test-ro-store-clear
 	./$(EXECUTABLE)
@@ -35,6 +36,7 @@ test: all test-genhomedircon-parent test-ro-store-policydb test-read-lock-releas
 	./test-ro-store-self
 	./test-read-lock-release
 	./test-ro-store-clear
+	./test-stale-linked
 
 test-config-empty: regression/test_config_empty.c ../src/libsemanage.a
 	$(CC) $(CFLAGS) $(LDFLAGS) -o $@ $^ -Wl,--wrap=strdup $(LDLIBS)
@@ -56,6 +58,10 @@ test-ro-store-policydb: regression/test_ro_store_policydb.c ../src/libsemanage.a
 test-ro-store-clear: regression/test_ro_store_clear.c ../src/libsemanage.a
 	$(CC) $(CFLAGS) $(LDFLAGS) -o $@ $^ $(LDLIBS)
 
+test: test-stale-linked
+test-stale-linked: regression/test_stale_linked.c ../src/libsemanage.a
+	$(CC) $(CFLAGS) $(LDFLAGS) -o $@ $^ $(LDLIBS)
+
 # Requires SWIG, Python development headers and the built shared library.
 PYTHON ?= python3
 .PHONY: test-python-module-buffer
diff --git a/libsemanage/tests/regression/test_stale_linked.c b/libsemanage/tests/regression/test_stale_linked.c
new file mode 100644
index 000000000000..209374a2c7df
--- /dev/null
+++ b/libsemanage/tests/regression/test_stale_linked.c
@@ -0,0 +1,295 @@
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
+/*
+ * A commit that does not rebuild the policy starts from the seusers and
+ * users_extra records that the last rebuild saved in the .linked files. Check
+ * that it does not bring back records of a module that is gone.
+ */
+
+static const char conf[] = "module-store = direct\n"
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
+static char root[64];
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
+static void map_login(semanage_handle_t *sh, const char *name,
+		      const char *sename)
+{
+	semanage_seuser_key_t *key;
+	semanage_seuser_t *seuser;
+
+	assert(semanage_seuser_key_create(sh, name, &key) >= 0);
+	assert(semanage_seuser_create(sh, &seuser) >= 0);
+	assert(semanage_seuser_set_name(sh, seuser, name) >= 0);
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
+static void check_records(int enabled)
+{
+	semanage_handle_t *sh = connect_store();
+
+	assert(login_exists(sh, "alice") == enabled);
+	assert(login_exists(sh, "__default__"));
+	assert(user_has_prefix(sh, "sysadm_u", "sysadm") == enabled);
+	disconnect_store(sh);
+}
+
+static void set_enabled(semanage_handle_t *sh, const char *name, int enabled)
+{
+	semanage_module_key_t *key;
+
+	assert(semanage_module_key_create(sh, &key) == 0);
+	assert(semanage_module_key_set_name(sh, key, name) == 0);
+	assert(semanage_module_set_enabled(sh, key, enabled) == 0);
+	semanage_module_key_destroy(sh, key);
+	free(key);
+}
+
+static void run_case(int layered, int disable)
+{
+	static const char template[] = "/tmp/semanage-stale-linked-XXXXXX";
+	semanage_handle_t *sh;
+	char name[] = "logins";
+	char path[256];
+	FILE *fp;
+
+	memcpy(root, template, sizeof(template));
+	assert(mkdtemp(root));
+	make_dir("/etc");
+	make_dir("/etc/selinux");
+	make_dir("/ro");
+	snprintf(path, sizeof(path), "%s/etc/selinux/semanage.conf", root);
+	fp = fopen(path, "w");
+	assert(fp);
+	if (layered)
+		assert(fputs("ro-store-root = /ro\n", fp) >= 0);
+	assert(fputs(conf, fp) >= 0);
+	assert(fclose(fp) == 0);
+	assert(semanage_set_root(root) == 0);
+
+	/* The module is the only source of seusers and users_extra records. */
+	sh = begin();
+	install(sh, "base", base);
+	install(sh, name, logins);
+	commit(sh);
+	sh = begin();
+	map_login(sh, "__default__", "user_u");
+	commit(sh);
+	check_records(1);
+
+	sh = begin();
+	if (disable)
+		set_enabled(sh, name, 0);
+	else
+		assert(semanage_module_remove(sh, name) >= 0);
+	commit(sh);
+	check_records(0);
+
+	/* A change of local records only does not rebuild the policy. */
+	sh = begin();
+	map_login(sh, "bob", "user_u");
+	commit(sh);
+	check_records(0);
+
+	/* Nor is there anything left after a rebuild. */
+	sh = begin();
+	semanage_set_rebuild(sh, 1);
+	commit(sh);
+	check_records(0);
+
+	sh = begin();
+	map_login(sh, "carol", "user_u");
+	commit(sh);
+	check_records(0);
+
+	/* The records come back with the module, and stay. */
+	sh = begin();
+	if (disable)
+		set_enabled(sh, name, 1);
+	else
+		install(sh, name, logins);
+	commit(sh);
+	check_records(1);
+
+	sh = begin();
+	map_login(sh, "dave", "user_u");
+	commit(sh);
+	check_records(1);
+
+	assert(nftw(root, remove_entry, 16, FTW_DEPTH | FTW_PHYS) == 0);
+}
+
+int main(void)
+{
+	unsigned int cases = 0;
+
+	/* With and without a read-only store root; remove or disable. */
+	for (int layered = 0; layered < 2; layered++) {
+		for (int disable = 0; disable < 2; disable++) {
+			run_case(layered, disable);
+			cases++;
+		}
+	}
+	printf("Stale linked files: %u cases passed.\n", cases);
+	return 0;
+}
-- 
2.56.1

