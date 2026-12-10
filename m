Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.219.43
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796920797;
	b=zIWJ3QxmpWqlEjrPMwDlxNGGjOtZxEWmIT4aZxEg4pc13R3yJFYqv8KWvs5MJyq4jvC8
	 hAceDntK5hI4Gqnjcq1yA/kZwU2+vkI+V1vImgPI0OlrTw6w+kpyehyZEsNvt68RI8rnH
	 wMB93V9BKdYnQw2HLvGvh3SaMEvrjkUI68MAZ7UMDyCJDU/EbPWnVKqn08so892Kr9wc+
	 HgNxXQ0ZUa4c4cKNdoS5VW3azFGw9dZ3d/XflbVV8tn+t/RZXNU4PZ1B+jana+qSoaLJh
	 WBZ6lZe+14ACgH+p9UQUMJwFatJ1s1awnKi1BkMpQ3W5H6nBtajMxESilane8YzYq2g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796920797;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=BGuRqctP0JglwBJ9Jt8gLc2fcgI2wU3y160gIR0PT1Q=;
	b=QKH0B2+1Xw2yxD4lbkPJ1hXY5FCXgGGKSxI5oxm5w1LAPhsQ1s6RuS5gB4ewrN5QJayF
	 FYzaHu23bgtueZ5df9/uxfmK0hDVwn87/Kizj4kntSaz1qb43RwRVgPtyIkLTgKF5sRvM
	 QR6YOTpUhTsTI7erzuUbQnTO5f/yny4OInADXJuGXmg8WlREjmfdGBaSNntp2u2P55HdD
	 u2b7zxL/K2fdy+GksvAnRLenn4oEU+FKgJ8/YI/dgvNO5wCJt9mR14JbhzR8h1mf0EZMQ
	 0qaYzwKPOkMykf+UsRlklq0R2geGpO1RkBGnkFaX4cca9muFVRAx3nuImnKkJ6HfvtQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=eRffaUsV;
	arc=none smtp.remote-ip=209.85.219.43
Received: from mail-qv1-f43.google.com (mail-qv1-f43.google.com [209.85.219.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DD9B4606A31D
	for <selinux@vger.kernel.org>; Thu, 10 Dec 2026 16:39:56 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DD9B4606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=eRffaUsV
Received: by mail-qv1-f43.google.com with SMTP id 6a1803df08f44-9213f004a14so223086d6.3
        for <selinux@vger.kernel.org>; Thu, 10 Dec 2026 08:39:56 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796920796; x=1797525596; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=BGuRqctP0JglwBJ9Jt8gLc2fcgI2wU3y160gIR0PT1Q=;
        b=eRffaUsVtEUHhRExGcJ5Dp1tdV8Ooy61aSNIXQ23GwGVjWXpP8nNQPvQGjjaT74i4B
         MjPj6uuQ93zPkOROsuvp7PZYXDdbpy8Xz44txa1LoqwJKwQ8z2EWI4w6dhdTnDViNxez
         PFPNb2gluZj2y1pSgKBX4NFGBcMYeu6VwP2nC0pp2BxruPZEKlNW9d1qETwYgYYwhkHc
         P+mTMmj2oVA2LsFq1UgeHNDXemnhILmE57zKT6ECqUfhkuGmJN13UlmZ4DbZ0LrzsEUu
         EHP0kZXH9KqtjUxrWeb7LammZSc38oa1hyvMWnb19pQ5b4mlCZ7rwGBm/dLYQurw9t7k
         V6Sg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796920796; x=1797525596;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=BGuRqctP0JglwBJ9Jt8gLc2fcgI2wU3y160gIR0PT1Q=;
        b=lM0Bw5VrBv+FZvKfndLYasgMBjIb0dvrY5dlI7yBX+cYxS/mNe1TGEUBDcVhQg12A3
         LFq7hiLwIQgNel+Yz0RXuwIi6Zp2g/h36KJtxd2WdpXHXnBomSK95gFvhV6KCI3jy3C4
         JDkGNC2LN62H1K/pFTmiBnuAoewFQNhfNjrkwuq1L1cXfPl6KyHtzpkh8zEhn6CLtaD5
         Pjbx8Mt6ZMZ9wYc1oqrH5u517h21BvQPgRjL/cbbkodgasAeJGWlTB4w7a73bMCGcQTn
         Jl6lWbmppTCa7uppNfU8T54YY6KEc+GWwqKgMzw+YCQ+SBHuEI1oA1U/VRFBoXrpCzUw
         4YBw==
X-Gm-Message-State: AB4q+uHFtuNElI0HUI2B+6i9D3Th1h6ikDqSaC+RO5dF6SxgqPGPDvDb
	YMyCEjutVKXIwLXh6pqQOxOxnkk2mezq2Oz6rhsbgzXFR9KAQ6Ev+1rr8stUSam7
X-Gm-Gg: AZFdTZdTYaQgt5rVPzXVgktodxqqQudMclRLCiYhP5HJ7VAGs7yv8qgm7XeLuhNSpqh
	vuhy5O6GPc7fpWpUEv+puWcgZzVHzGlni3vIAzW78ysuyGnEKCuyYv/D1rAXgd4MPdWx6dOx4pa
	xLz/nq05QxpVVMKyoKPTV0BktyKNJBcMQv2Vv+2a3gZTPGGVhQW84nlROt5WZz1iCZloWYAUV6T
	hpn+cl3JgceuvsGY5+TnnLjD2OTxvAk/Bz8hz7RlvcAyKoZQbChIX/LGDqCgHnruECRnzkaDqGN
	m/PEYt1n87gKl4KswgjZguTWSY8CEZVB1TxrSEHl1dqVYPpGb6EXRmWSMBXf5pIc2S5ZS5XBgoi
	pTcE6z7aTzIWap1TulAKDvpzK6qej6sb1BtWhvVf6AEkpL7CiUb+xoLwUQN8hPfCt/Ku8TpAGp2
	XH8za5hbMgG2BLlCVidutYCFpaKZfUezaSpTwPoq+ccDMOMbFUktfI1sREPWEmHwgpg1+s52R1i
	C0jqDDm/cfFPVwtpxe12CSlKE0CKd49OyeY2/JFniD2wJuo++b03oqOA0eJx71796xOpL86KQl/
	N8K4JDcigEUQbaX1/wsQtYpeOcNjeOt6neIAC7OEqrZPicnEZ3HBVNjDP8k1WwYtO7iuPVxlVGL
	Gzlygj09rbH6p3zzS/PJygF2u6WGT4EkOVotVv0rzdZdCsWnLrOREBeHm29EIFwrIpTjG6mVctB
	0baQ8j6c9H7J+g21ELJ2JmE2qCuL79u+OWFu1CrOCgB5Pl
X-Received: by 2002:a05:6214:1248:b0:921:3541:ed1a with SMTP id 6a1803df08f44-923c3702aa6mr100351936d6.32.1796920790409;
        Thu, 10 Dec 2026 08:39:50 -0800 (PST)
Received: from fedora (ec2-52-70-167-183.compute-1.amazonaws.com. [52.70.167.183])
        by smtp.gmail.com with ESMTPSA id 6a1803df08f44-923c318a79dsm45013926d6.39.2026.12.10.08.39.50
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 08:39:50 -0800 (PST)
From: Stephen Smalley <stephen.smalley.work@gmail.com>
To: selinux@vger.kernel.org
Cc: Stephen Smalley <stephen.smalley.work@gmail.com>
Subject: [RFC PATCH 27/35] libsemanage: skip a ro-store-root that is the writable store
Date: Thu, 10 Dec 2026 11:39:11 -0500
Message-ID: <20261210163920.26034-27-stephen.smalley.work@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261210163920.26034-1-stephen.smalley.work@gmail.com>
References: <20261210163920.26034-1-stephen.smalley.work@gmail.com>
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

