Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.160.180
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798492161;
	b=3MwSVxaAvxIjdG2icxGgpAz1Ospab6hj3onmgd36w8oDkJzudTi/Vu9jC4M80hUwnnxt
	 jfbeylOiaSzfoEoIjCYeAVEamGifNjJBh11Yptf2oGaFn7puaoFi4blvzlBKmvQ2C0jPc
	 8DcGC7DLiZlUdRmTJ4qvpFgcUzjBLd7U4Ql121PneZ/W84jBxavXpp6zi/t9UPJRQl/57
	 iJf49nb2dNjzAB1JyJpFfzVnMQjUA+uuY/LgfjOfmwpfFl8Qz5GsDffE+qSLEXVdXwouT
	 0/T0jWZuQ5HnVJMJULIG9mzo8X7WTf/VPDB1Pa+qGwUU+BdWzFu1V4HBgP6C3vmnl2g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798492161;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=rnNESOGGRcDyg8fLR554sMdpD/DAR81yiOiNfWwT8y0=;
	b=bqCDCRqdkV+MYTt9IiUJgv7xeL4fsefTeU0zeE0XhfjwWAj0cltEcsc2gQ/xzPC2h0aw
	 PjZBCDwPpSbhhNI4JzCy9NXnKH5u7JWbEnV0HsUF4zr0G4UzDaKApjnHqbyO9MnJyGMwr
	 rn421HF11lw5Y7VuPYKRmAU0BSRlvLKYYYpBxHLIasm2dIO6C4Sh5LspdutNkw0ejffLQ
	 Dw6H5KocIjetmzsG79UF7XQXLM23idkHAVH6hQIUC3Qymqn3UCg6fIIOTIOkGIdvLh1D8
	 pNEHqPWfmnkRfBJlqN5VL06dltI0ZT3V/N7Lbf7il0BsJYXtFvvR1tn8ycq/WhMnOSg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=OY+9fBiZ;
	arc=none smtp.remote-ip=209.85.160.180
Received: from mail-qt1-f180.google.com (mail-qt1-f180.google.com [209.85.160.180])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8C4FD606A68F
	for <selinux@vger.kernel.org>; Mon, 28 Dec 2026 21:09:20 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8C4FD606A68F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=OY+9fBiZ
Received: by mail-qt1-f180.google.com with SMTP id d75a77b69052e-5602618c178so67124731cf.1
        for <selinux@vger.kernel.org>; Mon, 28 Dec 2026 13:09:20 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798492159; x=1799096959; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=rnNESOGGRcDyg8fLR554sMdpD/DAR81yiOiNfWwT8y0=;
        b=OY+9fBiZTeGT54RUFSAYQPHGXO6Cn1wYLFFpoN7awlk6Xl/aEXjZH+bxJlvlbgttdv
         WvF6wNgQ5CWkanaITv4vmKRwXowVJ4ZgxLEo3+tmRzNUJNKvm+jjUvEjLOdTIMBJhKdG
         SjtzZaJALKe/MZB6h9fRZnVfG2bHBV8qR4citRPJXJe0j9kRL3Cs4yejWGqMxwSmCKAE
         V7/sh8EHl8MVf6pX9vJPThZj1R1mBF/M4mV3f6HaLP7uFxJ8jVXHG0WWvQO27b3Upw7+
         cSISATp4juVqZMCSVBCwDsKqyR9M4TsqJLb+Jv16QKjliNPdoHc2n6j8xuHsamIa0rQ0
         JV2g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798492159; x=1799096959;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=rnNESOGGRcDyg8fLR554sMdpD/DAR81yiOiNfWwT8y0=;
        b=jp91xsoM35LxOvxibUWYjSLHS9pQTQIeZQ/F7lHztj+JTTgg54+NB/Zc5odHmL+jrB
         ae1w6bdfxSC8vtIA9uTYesAzzNhWQzcWr7II/mUeHxupbDjCrQixw8w6bbCdhiwmOHlb
         Waf+CBmciq1PIjD7puU1BFWETGnK9Qi/68fpzlmoL92/cEc3wrTq4m3w5I1RSUXj82pN
         jeq3F71qG9TQbtZ1K9ASMzJ7Vj45FqX/Z0y570eX8v/rSq87MIoY9qu9T8xYQmXJxbqM
         VkXq4HXOAlRTV171xApTrRaoQqrHqRV+P5K68NL7V1Ccbu+3GNiloj+qCa07gyuYC9Xn
         z7ng==
X-Gm-Message-State: AB4q+uHf9nWE+qEbhncus+PPufD+Caem1DJ/ELs+rmFU2KbkkZTA/DOD
	zcxiCeDn0Y30wSm7F0Yl+R7PNsrZjiKba3QayKDT1EJOwz7174/f5TN/xebG1F8w
X-Gm-Gg: AZFdTZfPwN/P8NfWPCRRoRfJRwzLB/883d9fIX9FoHetPhx+amlKQUCklqaxHWTT/fA
	GBtnSPB682spX19djYMialli/cmC/kWhSQRg30MLQdRIReIsLQ9Db9p1IsqEXrJrMtsaCLuVzCx
	YK75AwvVqnn8OQqzh+u9h54JNfkjqkjoWtN/3sVw5YyMELn5lyg/uTvjE7VlNtGS5tlh78s5OwR
	WDBvCbPIc4hm8Q/sY3uFi5dwaTGPjtF18rMiQ1oZa/lYTc2xjn73U0ZxEpbn2wPib5ns3eWwMtJ
	eYK0We4w8N8E3itXHmkACYnRORM+Od4un/seM/sNqD1azjokVuCChc2wVevweyU+eOuexPZXVEf
	qEOQNUhJkhn4x+SPXjJSv7j1DvYlafMww96zMJgZb3kzWywbKbzGYkh908UWR9oy8/8vLN0H92o
	GeEgtpYBY9eommIx0Is+7Y64okr2gJGBT9+exCEk+0yUPVTd0tcW1UdP/hWVWCAqjsu8KXQhW+e
	W0+mT+ZePk79e6UJH/oShPM7SUgHUVzeJ9nIYTJ2fMdVR03BKFzSxdvMTSfPQ8NH7liCyttqj5i
	4VndTvxnXbSXfX1HkAqb8xiy/AZ5YFlJMhQVhUfmOztsLhl/rqQ+DQAFO60v/sSjub+uwpP5XLz
	bjT/v/axf1LtIeBwfv2zlkzzREaZ9UpNXR4xX49FciPACI486mFko3/Bkl+l7DOnfVvUkRyQpk2
	kG+rd1hzqBqtfa4DjYLowWk0U2loqCrgsvtaZmnc8n0Gc79eI5PuTtExhSE9ALMntZtunI
X-Received: by 2002:a05:620a:46aa:b0:93f:1e3c:4a31 with SMTP id af79cd13be357-9562b5555c2mr4032056185a.61.1798492159454;
        Mon, 28 Dec 2026 13:09:19 -0800 (PST)
Received: from fedora (ec2-52-70-167-183.compute-1.amazonaws.com. [52.70.167.183])
        by smtp.gmail.com with ESMTPSA id af79cd13be357-951df9f7de6sm2206175685a.26.2026.12.28.13.09.19
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 28 Dec 2026 13:09:19 -0800 (PST)
From: Stephen Smalley <stephen.smalley.work@gmail.com>
To: selinux@vger.kernel.org
Cc: plautrba@redhat.com,
	omosnacek@gmail.com,
	jason@perfinion.com,
	jwcart2@gmail.com,
	cathy.hu@suse.com,
	Stephen Smalley <stephen.smalley.work@gmail.com>
Subject: [PATCH 218/423] libsemanage: change the mapping of a login that the policy maps twice
Date: Mon, 28 Dec 2026 16:02:49 -0500
Message-ID: <20261228210648.3758819-218-stephen.smalley.work@gmail.com>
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

If the policy maps a login more than once, by selinuxuser statements
in two CIL modules or two in one,

    semanage login -m -s user_u alice

succeeds and semanage login -l shows user_u, but alice still logs in
with the user of one of the modules: seusers then has

    alice:sysadm_u
    alice:user_u

and getseuserbyname() takes the first line.  semanage_seuser_query()
gives the record that is not used as well.

The records of a file are kept in a list in reverse order.
dbase_llist_cache_locate() searches it from the head and so finds the
last record of the file with the key, and dbase_llist_modify() replaces
that one only.

Search the list from its tail, so that the record that is found is
the first of the file, and replace every record with the key in
dbase_llist_modify(), because what reads the file does not agree on
which of them counts: semanage login -l shows the last.  This holds
for all the databases that are kept in such a list; a key that is
there once is handled as before.

Reference: ANT-2026-N1MF4IRH
Fixes: ddaa6e6ecac1 ("libsemanage: use libcil for compiling modules")
Signed-off-by: Stephen Smalley <stephen.smalley.work@gmail.com>
---
 libsemanage/src/database_llist.c              |  22 +-
 libsemanage/tests/.gitignore                  |   1 +
 libsemanage/tests/Makefile                    |   6 +
 .../tests/regression/test_seuser_duplicate.c  | 189 ++++++++++++++++++
 4 files changed, 212 insertions(+), 6 deletions(-)
 create mode 100644 libsemanage/tests/regression/test_seuser_duplicate.c

diff --git a/libsemanage/src/database_llist.c b/libsemanage/src/database_llist.c
index 67f3ead95984..8413ad1f2bb1 100644
--- a/libsemanage/src/database_llist.c
+++ b/libsemanage/src/database_llist.c
@@ -107,7 +107,10 @@ static int dbase_llist_cache_locate(semanage_handle_t *handle,
 	if (dbase->dtable->cache(handle, dbase) < 0)
 		goto err;
 
-	for (ptr = dbase->cache; ptr != NULL; ptr = ptr->next) {
+	/* Records are prepended, so the cache is in reverse order. Search it
+	 * from the tail: if the backing file has several records with the
+	 * same key, its readers (e.g. getseuserbyname()) use the first one. */
+	for (ptr = dbase->cache_tail; ptr != NULL; ptr = ptr->prev) {
 		if (!dbase->rtable->compare(ptr->data, key)) {
 			*entry = ptr;
 			return STATUS_SUCCESS;
@@ -199,11 +202,18 @@ int dbase_llist_modify(semanage_handle_t *handle, dbase_llist_t *dbase,
 			goto err;
 		dbase->cache->modified = 1;
 	} else {
-		if (dbase->rtable->clone(handle, data, &replacement) < 0)
-			goto err;
-		dbase->rtable->free(entry->data);
-		entry->data = replacement;
-		entry->modified = 1;
+		/* Replace every record with this key, so that readers of the
+		 * backing file see the new value whichever of them they use */
+		for (; entry != NULL; entry = entry->prev) {
+			if (dbase->rtable->compare(entry->data, key))
+				continue;
+			if (dbase->rtable->clone(handle, data, &replacement) <
+			    0)
+				goto err;
+			dbase->rtable->free(entry->data);
+			entry->data = replacement;
+			entry->modified = 1;
+		}
 	}
 
 	dbase->modified = 1;
diff --git a/libsemanage/tests/.gitignore b/libsemanage/tests/.gitignore
index 03c5fc77be89..9906aedf6abf 100644
--- a/libsemanage/tests/.gitignore
+++ b/libsemanage/tests/.gitignore
@@ -25,6 +25,7 @@ test-genhomedircon-default-root
 /test-setfiles-link
 /test-refresh-cil-checksum
 /test-genhomedircon-group
+/test-seuser-duplicate
 /test-install-file-ext
 /test-genhomedircon-null-user
 /test-genhomedircon-member-name
diff --git a/libsemanage/tests/Makefile b/libsemanage/tests/Makefile
index d8a0ec037647..dae0590c83f9 100644
--- a/libsemanage/tests/Makefile
+++ b/libsemanage/tests/Makefile
@@ -46,6 +46,7 @@ clean distclean:
 	rm -f test-setfiles-link
 	rm -f test-refresh-cil-checksum
 	rm -f test-genhomedircon-group
+	rm -f test-seuser-duplicate
 	rm -f test-install-file-ext
 	rm -f test-genhomedircon-null-user
 	rm -f test-genhomedircon-member-name
@@ -80,6 +81,7 @@ test: all test-genhomedircon-parent test-ro-store-policydb test-read-lock-releas
 	./test-setfiles-link
 	./test-refresh-cil-checksum
 	./test-genhomedircon-group
+	./test-seuser-duplicate
 	./test-install-file-ext
 	./test-genhomedircon-null-user
 	./test-genhomedircon-member-name
@@ -180,6 +182,10 @@ test: test-setfiles-link
 test-setfiles-link: regression/test_setfiles_link.c ../src/libsemanage.a
 	$(CC) $(CPPFLAGS) $(CFLAGS) $(LDFLAGS) -o $@ $^ $(LDLIBS)
 
+test: test-seuser-duplicate
+test-seuser-duplicate: regression/test_seuser_duplicate.c ../src/libsemanage.a
+	$(CC) $(CPPFLAGS) $(CFLAGS) $(LDFLAGS) -o $@ $^ -Wl,--wrap=audit_open $(LDLIBS)
+
 test: test-install-file-ext
 test-install-file-ext: regression/test_install_file_ext.c ../src/libsemanage.a
 	$(CC) $(CPPFLAGS) $(CFLAGS) $(LDFLAGS) -o $@ $^ $(LDLIBS)
diff --git a/libsemanage/tests/regression/test_seuser_duplicate.c b/libsemanage/tests/regression/test_seuser_duplicate.c
new file mode 100644
index 000000000000..754887285f00
--- /dev/null
+++ b/libsemanage/tests/regression/test_seuser_duplicate.c
@@ -0,0 +1,189 @@
+/* SPDX-License-Identifier: CC0-1.0 */
+#ifndef _GNU_SOURCE
+#define _GNU_SOURCE
+#endif
+#undef NDEBUG
+#include <assert.h>
+#include <errno.h>
+#include <ftw.h>
+#include <stdbool.h>
+#include <stdio.h>
+#include <stdlib.h>
+#include <string.h>
+#include <sys/stat.h>
+#include <unistd.h>
+#include <semanage/semanage.h>
+
+/* The base module maps the login alice to staff_u. */
+static char base_cil[] =
+	"(handleunknown deny) (mls false) "
+	"(sid kernel) (sidorder (kernel)) "
+	"(sensitivity s0) (sensitivityorder (s0)) "
+	"(role test_r) (type test_t) (roletype test_r test_t) "
+	"(user user_u) (userrole user_u test_r) "
+	"(userlevel user_u (s0)) (userrange user_u ((s0) (s0))) "
+	"(user staff_u) (userrole staff_u test_r) "
+	"(userlevel staff_u (s0)) (userrange staff_u ((s0) (s0))) "
+	"(user sysadm_u) (userrole sysadm_u test_r) "
+	"(userlevel sysadm_u (s0)) (userrange sysadm_u ((s0) (s0))) "
+	"(sidcontext kernel (user_u test_r test_t ((s0) (s0)))) "
+	"(class file (read write)) (classorder (file)) "
+	"(allow test_t self (file (read))) "
+	"(selinuxuserdefault user_u ((s0) (s0))) "
+	"(selinuxuser alice staff_u ((s0) (s0))) ";
+
+/* A second module maps the same login to sysadm_u. */
+static char site_cil[] = "(selinuxuser alice sysadm_u ((s0) (s0)))";
+
+static const char conf[] = "disable-genhomedircon = true\n"
+			   "relabel_store = false\n"
+			   "[sefcontext_compile]\n"
+			   "path = /bin/true\n"
+			   "args = $@\n"
+			   "[end]\n";
+
+static char root[] = "/tmp/semanage-seuser-XXXXXX";
+
+/* Keep semanage_seuser_modify_local() from sending audit records. */
+int __wrap_audit_open(void);
+
+int __wrap_audit_open(void)
+{
+	errno = EAFNOSUPPORT;
+	return -1;
+}
+
+static void quiet(void *varg, semanage_handle_t *handle, const char *fmt, ...)
+{
+	(void)varg;
+	(void)handle;
+	(void)fmt;
+}
+
+static void make_dir(const char *name)
+{
+	char path[256];
+
+	snprintf(path, sizeof(path), "%s%s", root, name);
+	assert(mkdir(path, 0700) == 0);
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
+static semanage_handle_t *connect_store(void)
+{
+	semanage_handle_t *sh = semanage_handle_create();
+
+	assert(sh);
+	semanage_msg_set_callback(sh, quiet, NULL);
+	semanage_set_create_store(sh, 1);
+	semanage_set_reload(sh, 0);
+	semanage_set_check_contexts(sh, 0);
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
+/* Whether semanage_seuser_query() reports sename for alice. */
+static bool queried(semanage_handle_t *sh, const char *sename)
+{
+	semanage_seuser_key_t *key;
+	semanage_seuser_t *seuser;
+	bool match;
+
+	assert(semanage_seuser_key_create(sh, "alice", &key) >= 0);
+	assert(semanage_seuser_query(sh, key, &seuser) >= 0);
+	match = !strcmp(semanage_seuser_get_sename(seuser), sename);
+	semanage_seuser_free(seuser);
+	semanage_seuser_key_free(key);
+	return match;
+}
+
+/* How many lines of the installed seusers file map alice to sename. */
+static unsigned installed(const char *sename)
+{
+	char path[256], line[256], expected[256];
+	unsigned count = 0;
+	FILE *fp;
+
+	snprintf(path, sizeof(path), "%s/etc/selinux/store/seusers", root);
+	snprintf(expected, sizeof(expected), "alice:%s\n", sename);
+	fp = fopen(path, "r");
+	assert(fp);
+	while (fgets(line, sizeof(line), fp))
+		count += !strcmp(line, expected);
+	assert(fclose(fp) == 0);
+	return count;
+}
+
+int main(void)
+{
+	char path[256];
+	semanage_seuser_key_t *key;
+	semanage_seuser_t *seuser;
+	semanage_handle_t *sh;
+	FILE *fp;
+
+	assert(mkdtemp(root));
+	make_dir("/etc");
+	make_dir("/etc/selinux");
+	make_dir("/var");
+	make_dir("/var/lib");
+	make_dir("/var/lib/selinux");
+	snprintf(path, sizeof(path), "%s/etc/selinux/semanage.conf", root);
+	fp = fopen(path, "w");
+	assert(fp);
+	assert(fputs(conf, fp) >= 0);
+	assert(fclose(fp) == 0);
+	assert(semanage_set_root(root) == 0);
+
+	/* Both modules contribute a line for alice. */
+	sh = connect_store();
+	assert(semanage_begin_transaction(sh) >= 0);
+	assert(semanage_module_install(sh, base_cil, strlen(base_cil), "base",
+				       "cil") >= 0);
+	assert(semanage_module_install(sh, site_cil, strlen(site_cil), "site",
+				       "cil") >= 0);
+	assert(semanage_commit(sh) >= 0);
+	disconnect_store(sh);
+	assert(installed("sysadm_u") == 1 && installed("staff_u") == 1);
+
+	/* A query reports the first one, which is what logins use. */
+	sh = connect_store();
+	assert(queried(sh, "sysadm_u"));
+
+	/* A local change replaces both. */
+	assert(semanage_begin_transaction(sh) >= 0);
+	assert(semanage_seuser_key_create(sh, "alice", &key) >= 0);
+	assert(semanage_seuser_create(sh, &seuser) >= 0);
+	assert(semanage_seuser_set_name(sh, seuser, "alice") >= 0);
+	assert(semanage_seuser_set_sename(sh, seuser, "user_u") >= 0);
+	assert(semanage_seuser_modify_local(sh, key, seuser) >= 0);
+	semanage_seuser_free(seuser);
+	semanage_seuser_key_free(key);
+	assert(semanage_commit(sh) >= 0);
+	disconnect_store(sh);
+	assert(installed("user_u") == 2);
+	assert(installed("sysadm_u") == 0 && installed("staff_u") == 0);
+
+	sh = connect_store();
+	assert(queried(sh, "user_u"));
+	disconnect_store(sh);
+
+	assert(nftw(root, remove_entry, 16, FTW_DEPTH | FTW_PHYS) == 0);
+	printf("Duplicate login mappings: local change replaces both.\n");
+	return 0;
+}
-- 
2.56.1

