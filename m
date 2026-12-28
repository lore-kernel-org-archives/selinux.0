Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.222.179
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798492160;
	b=qstws4cXazV/lopyS3Q3EL9RmVok2/utFaFdxslTf60cSBovzpV/C7qFyBP/WDJLXjyD
	 Ja7jti2SJLS26RGKPh6IbZwxK//M7cZGm/ZCgVNV50dcrAOwiIFd+9RQt7gp595IRhb+i
	 uAMz6YG+Ei4/BNPg1d6fjx//88O9L7YtYkQRLclMZHGkvH6y6NAobZbxn5Efivp6+XWYU
	 yMUlqNyY5bv12sFiZbwZvJV8UOUnQM65UwVnLpSd4nbQf+Nm/1+IB0h/Ktc0qU+G9sAJ+
	 VF+6sKvHQjmapKJJGh6txzXg2vwM5D6x1HHNHT9vFHRD8K1ZDDn/LXh8vo8Nsjaga0Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798492160;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=GfV9iCmhXIaeGg/+9wrxR4ROUzyR29xhOCzN2diMNHs=;
	b=ArgakGOHV1ELZi+JdB+qyOD2UNIrWuzoOa7A+QE+sLz5pNby4ZBstnzMC34pdX/SO0uq
	 xCiAf0hNceHcNgHsG7+waW08PX1W25rHVIkNUn5pg1TPSt1eUVDFFMkOU2oJPo+v6c2G+
	 Y441nSixI3AfliJP02s1ATg1Uv47QyFrTMuMHudjpOeNqKtgSMczCwyEzogXOlNn4FOSd
	 gBKiTtpSG/uFKiP9GsUj+/ljYVoX1V9IZ4Kd6RAq2o+Jsa0aphsTB4c/hAMMOun7Jj0Yo
	 Q0gmqM2PlTHkf6eKhxYzJRrezuD7JMV/rcchTgLcm+8cCDQjkINFFi5YgXciwLgvGew==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=pODslS6s;
	arc=none smtp.remote-ip=209.85.222.179
Received: from mail-qk1-f179.google.com (mail-qk1-f179.google.com [209.85.222.179])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DE5C5606A695
	for <selinux@vger.kernel.org>; Mon, 28 Dec 2026 21:09:19 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DE5C5606A695
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=pODslS6s
Received: by mail-qk1-f179.google.com with SMTP id af79cd13be357-94caa6bc4d1so767154785a.1
        for <selinux@vger.kernel.org>; Mon, 28 Dec 2026 13:09:19 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798492159; x=1799096959; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=GfV9iCmhXIaeGg/+9wrxR4ROUzyR29xhOCzN2diMNHs=;
        b=pODslS6s1ebfw+bmk3Od1rzOpR95I0eha/znZL+oKjVm64+ZVQqh6R0L92Zt3eSaT3
         SH2GYT5pAZrNQatGHY3pF4KNRXoaKyGWUcmOxYTx5Hw7KS8V78//8HNxVFUM4Hkjgkp7
         fj1nEXr63V9FO1VhPAqm10njd0jZlLxCGyciRj8YNuXXefqKod6b17GH7LCB7GLadSzf
         ekZNL0X39PuxMQ2JuO+jShMgr3hDNChLXhxjLlr/KB43i4PF7s7uHgysrsmZcNHLmDqN
         sxLsc+6H1acZALwlVKvBNRaF5g5DmcP5DgSALEsLI2eGZTllpGSscO0VmYnYSrUlYggc
         EV2Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798492159; x=1799096959;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=GfV9iCmhXIaeGg/+9wrxR4ROUzyR29xhOCzN2diMNHs=;
        b=oVTrQgreoQv0UF5P+dlJKcpWMbGG9nK5O6DXubfh9JP1ze0axuGBtrFpOWtfgoXlLA
         KXD4W1fZCm8zWPPXfse/VRL2xUySYJ2X9UGNZIIs5TbRBOrAUHcaWsg+wn5tugdy/CA8
         uipuDN0guO8gCN2tw/9IYoCVNv3Uykg2eI5kEhy9Ifk2pvDB5mlTweLPGpaNxU/8+Woj
         025OpNTS/I8VeWd2vitRkEW8pSIP2pjObzEzi9IQGmanhEhqaLOJouMciRREZuxPG0r2
         N4LZBjSVUdALXmqWGL4Vs9/LDVvv7P1096wAJDG34tGLRIJs00my4V1Qhn107FnaOQrw
         BF+A==
X-Gm-Message-State: AB4q+uH1KoGxOrUNPAAn17KOz9Lsl0TID0UbpEQRljTLFuo+nBzxEbpd
	s7dB4u+BJpboTNrugkzlQ7wPWc9ikGEZw9HdFOV5XyJjfZ3J3WwSKLzaIV1bMiw5
X-Gm-Gg: AZFdTZfJFB1nLxU2fW1MCN+lQ+fqnOu0qFYAXPq4knD/9bXAtFDH0mMzDEq+Q9A8zB5
	ISfK4IGZqtfSKp6nZz3DZ7CqeL2r5IGGxZAPoibLucAEfK45CE4wZy/27eCmfcRLRwD/BsAUQah
	So8AAXHO/EiWNVHQc1cruxeb2hmlQDiY84nZ5kNDq0yCnxVienp/HB/ryHtpYwNXITY8VX2UmkF
	DUnE+/Gq310G65goPeYiJNQhzbfFNeStK//MCNHKVb47cAGjyKkloCRMtmv05gF9BbHNzT5xNLT
	4o9pcDI/2Ooyrga1PM8caGqTXyUf6/lfNebeTjnBMRhzxKz2xW0nzLQSi7+nfpfFqYbcptRhf/w
	9Oyh+wICnVExSF9HhPiVaMSKGYrvaMLv7d/sCC4iGYtrYFUzA8Fqav4olktg7ASYdidCV1aMFCM
	6s/Qy4M7k6CYxD7w3t4LuRo80q+9vxPX4X9dhMpBQLN2ZVuk0OgpPgut86k7Tt1kiM9Ccy9J01e
	uNptB8HSnrT8ZMDiDB+P5T1r0bnQyWsJlCQ8KQNrELKZICgJEB7/vTIaxw7zEby7TJg3oxU6kYn
	zeq2wFOBsCX5NnoyuNSR5M43MKIqtPw8Rk+r6OCVpJeGagUSEFqKfaWIX4Z2qHwbOINVUNhikPe
	do1UtQ4y+hxpJ7H0fyaKhSgJ0vVu+79JzjavzvUYcbjNFlHLQY4K+lCQ/LqtBj2hIJ+vUCXpTmC
	n3FjXXE6uveqhFInYEZLuFhoroBzZiMvJarzMWKo1df8ZuwRqYdyQeXcaGlP3R3dvpf4lx
X-Received: by 2002:a05:620a:2986:b0:949:6b50:417e with SMTP id af79cd13be357-9562b5548f1mr4138713585a.27.1798492158838;
        Mon, 28 Dec 2026 13:09:18 -0800 (PST)
Received: from fedora (ec2-52-70-167-183.compute-1.amazonaws.com. [52.70.167.183])
        by smtp.gmail.com with ESMTPSA id af79cd13be357-951df9f7de6sm2206175685a.26.2026.12.28.13.09.18
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 28 Dec 2026 13:09:18 -0800 (PST)
From: Stephen Smalley <stephen.smalley.work@gmail.com>
To: selinux@vger.kernel.org
Cc: plautrba@redhat.com,
	omosnacek@gmail.com,
	jason@perfinion.com,
	jwcart2@gmail.com,
	cathy.hu@suse.com,
	Stephen Smalley <stephen.smalley.work@gmail.com>
Subject: [PATCH 217/423] libsemanage: write only the booleans that were set to the kernel
Date: Mon, 28 Dec 2026 16:02:48 -0500
Message-ID: <20261228210648.3758819-217-stephen.smalley.work@gmail.com>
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

A commit that sets the active value of one boolean, as setsebool -P
and semanage boolean do, can undo a change that another program made
to another boolean in the meantime: with

    setsebool -P first on        (in one terminal)
    setsebool second off         (in another, before the first commits)

"second" may be on again afterwards.  Both commands succeed and
nothing is reported.

semanage_bool_set_active() reads the active values of all booleans
into the cache of the active database, and dbase_activedb_flush()
hands the whole cache to the commit, which writes every boolean whose
value in the cache differs from the one in the kernel.  The values of
the booleans that were not set are those from the time of the read.

Mark the entries of the cache that are added or set, and write only
those.  The marks are cleared after the commit, so a later commit on
the same handle does not write them again.

Reference: ANT-2026-KKNUJSQN
Signed-off-by: Stephen Smalley <stephen.smalley.work@gmail.com>
---
 libsemanage/src/database_activedb.c           |  26 ++--
 libsemanage/src/database_llist.c              |   5 +
 libsemanage/src/database_llist.h              |   2 +
 libsemanage/tests/.gitignore                  |   1 +
 libsemanage/tests/Makefile                    |   6 +
 .../tests/regression/test_activedb_flush.c    | 132 ++++++++++++++++++
 6 files changed, 163 insertions(+), 9 deletions(-)
 create mode 100644 libsemanage/tests/regression/test_activedb_flush.c

diff --git a/libsemanage/src/database_activedb.c b/libsemanage/src/database_activedb.c
index 57ce4d85edf5..46ff4a3a414a 100644
--- a/libsemanage/src/database_activedb.c
+++ b/libsemanage/src/database_activedb.c
@@ -74,34 +74,42 @@ err:
 static int dbase_activedb_flush(semanage_handle_t *handle,
 				dbase_activedb_t *dbase)
 {
-	const record_table_t *rtable = dbase_llist_get_rtable(&dbase->llist);
 	const record_activedb_table_t *ratable = dbase->ratable;
 
+	cache_entry_t *ptr;
 	record_t **records = NULL;
 	unsigned int rcount = 0;
-	unsigned int i;
 
 	/* Not cached, or not modified - flush is not necessary */
 	if (!dbase_llist_is_modified(&dbase->llist))
 		return STATUS_SUCCESS;
 
-	/* Fetch list */
-	if (dbase_llist_list(handle, &dbase->llist, &records, &rcount) < 0)
-		goto err;
+	/* Fetch the records changed through this handle. The rest of the
+	 * cache is a snapshot of the active state, which others may have
+	 * changed since (e.g. setsebool) - do not write it back */
+	if (dbase->llist.cache_sz > 0) {
+		records = calloc(dbase->llist.cache_sz, sizeof(record_t *));
+		if (records == NULL) {
+			ERR(handle, "out of memory");
+			goto err;
+		}
+	}
+	for (ptr = dbase->llist.cache_tail; ptr != NULL; ptr = ptr->prev) {
+		if (ptr->modified)
+			records[rcount++] = ptr->data;
+	}
 
 	/* Commit */
 	if (ratable->commit_list(handle, records, rcount) < 0)
 		goto err;
 
-	for (i = 0; i < rcount; i++)
-		rtable->free(records[i]);
+	for (ptr = dbase->llist.cache; ptr != NULL; ptr = ptr->next)
+		ptr->modified = 0;
 	free(records);
 	dbase_llist_set_modified(&dbase->llist, 0);
 	return STATUS_SUCCESS;
 
 err:
-	for (i = 0; i < rcount; i++)
-		rtable->free(records[i]);
 	free(records);
 	ERR(handle, "could not flush active database");
 	return STATUS_ERR;
diff --git a/libsemanage/src/database_llist.c b/libsemanage/src/database_llist.c
index 209e8ec10895..67f3ead95984 100644
--- a/libsemanage/src/database_llist.c
+++ b/libsemanage/src/database_llist.c
@@ -46,6 +46,7 @@ int dbase_llist_cache_prepend(semanage_handle_t *handle, dbase_llist_t *dbase,
 
 	entry->prev = NULL;
 	entry->next = dbase->cache;
+	entry->modified = 0;
 
 	/* Link */
 	if (dbase->cache != NULL)
@@ -145,6 +146,7 @@ int dbase_llist_add(semanage_handle_t *handle, dbase_llist_t *dbase,
 	if (dbase_llist_cache_prepend(handle, dbase, data) < 0)
 		goto err;
 
+	dbase->cache->modified = 1;
 	dbase->modified = 1;
 	return STATUS_SUCCESS;
 
@@ -171,6 +173,7 @@ int dbase_llist_set(semanage_handle_t *handle, dbase_llist_t *dbase,
 			goto err;
 		dbase->rtable->free(entry->data);
 		entry->data = replacement;
+		entry->modified = 1;
 	}
 
 	dbase->modified = 1;
@@ -194,11 +197,13 @@ int dbase_llist_modify(semanage_handle_t *handle, dbase_llist_t *dbase,
 	if (status == STATUS_NODATA) {
 		if (dbase_llist_cache_prepend(handle, dbase, data) < 0)
 			goto err;
+		dbase->cache->modified = 1;
 	} else {
 		if (dbase->rtable->clone(handle, data, &replacement) < 0)
 			goto err;
 		dbase->rtable->free(entry->data);
 		entry->data = replacement;
+		entry->modified = 1;
 	}
 
 	dbase->modified = 1;
diff --git a/libsemanage/src/database_llist.h b/libsemanage/src/database_llist.h
index 4c8b2a2f4660..2123edb50ca2 100644
--- a/libsemanage/src/database_llist.h
+++ b/libsemanage/src/database_llist.h
@@ -11,6 +11,8 @@ typedef struct cache_entry {
 	record_t *data;
 	struct cache_entry *prev;
 	struct cache_entry *next;
+	/* Record was added or changed since the cache was filled */
+	int modified;
 } cache_entry_t;
 
 /* LLIST dbase */
diff --git a/libsemanage/tests/.gitignore b/libsemanage/tests/.gitignore
index 6ad5b2a58824..03c5fc77be89 100644
--- a/libsemanage/tests/.gitignore
+++ b/libsemanage/tests/.gitignore
@@ -20,6 +20,7 @@ test-genhomedircon-default-root
 /test-verify-linked
 /test-ro-store-commit-num
 /test-check-ext-changes
+/test-activedb-flush
 /test-port-legacy-range
 /test-setfiles-link
 /test-refresh-cil-checksum
diff --git a/libsemanage/tests/Makefile b/libsemanage/tests/Makefile
index 80aa052570fd..d8a0ec037647 100644
--- a/libsemanage/tests/Makefile
+++ b/libsemanage/tests/Makefile
@@ -42,6 +42,7 @@ clean distclean:
 	rm -f test-hll-filter
 	rm -f test-ro-store-commit-num
 	rm -f test-check-ext-changes
+	rm -f test-activedb-flush
 	rm -f test-setfiles-link
 	rm -f test-refresh-cil-checksum
 	rm -f test-genhomedircon-group
@@ -74,6 +75,7 @@ test: all test-genhomedircon-parent test-ro-store-policydb test-read-lock-releas
 	./test-verify-linked
 	./test-ro-store-commit-num
 	./test-check-ext-changes
+	./test-activedb-flush
 	./test-port-legacy-range
 	./test-setfiles-link
 	./test-refresh-cil-checksum
@@ -117,6 +119,10 @@ test-verify-linked: regression/test_verify_linked.c ../src/libsemanage.a
 test-check-ext-changes: regression/test_check_ext_changes.c ../src/libsemanage.a
 	$(CC) $(CPPFLAGS) $(CFLAGS) $(LDFLAGS) -o $@ $^ $(LDLIBS)
 
+test: test-activedb-flush
+test-activedb-flush: regression/test_activedb_flush.c ../src/libsemanage.a
+	$(CC) $(CPPFLAGS) $(CFLAGS) $(LDFLAGS) -o $@ $^ $(LDLIBS)
+
 test-ro-store-policydb: regression/test_ro_store_policydb.c ../src/libsemanage.a
 	$(CC) $(CPPFLAGS) $(CFLAGS) $(LDFLAGS) -o $@ $^ $(LDLIBS)
 
diff --git a/libsemanage/tests/regression/test_activedb_flush.c b/libsemanage/tests/regression/test_activedb_flush.c
new file mode 100644
index 000000000000..172fe963c558
--- /dev/null
+++ b/libsemanage/tests/regression/test_activedb_flush.c
@@ -0,0 +1,132 @@
+/* SPDX-License-Identifier: CC0-1.0 */
+#undef NDEBUG
+#include <assert.h>
+#include <stdio.h>
+#include <stdlib.h>
+#include <string.h>
+#include <sepol/boolean_record.h>
+
+typedef sepol_bool_t semanage_bool_t;
+typedef sepol_bool_key_t semanage_bool_key_t;
+#define _SEMANAGE_BOOL_DEFINED_
+
+typedef semanage_bool_t record_t;
+typedef semanage_bool_key_t record_key_t;
+#define DBASE_RECORD_DEFINED
+
+struct dbase_activedb;
+typedef struct dbase_activedb dbase_t;
+#define DBASE_DEFINED
+
+#include "boolean_internal.h"
+#include "database_activedb.h"
+#include "debug.h"
+#include "handle.h"
+#include "policy.h"
+
+/* The active booleans, standing in for the kernel */
+static struct {
+	const char *name;
+	int value;
+} kernel[] = { { "first", 0 }, { "second", 1 } };
+#define KERNEL_COUNT (sizeof(kernel) / sizeof(kernel[0]))
+static unsigned writes;
+
+static int *active_value(const char *name)
+{
+	for (size_t i = 0; i < KERNEL_COUNT; i++) {
+		if (!strcmp(kernel[i].name, name))
+			return &kernel[i].value;
+	}
+	return NULL;
+}
+
+static semanage_bool_t *create(semanage_handle_t *sh, const char *name,
+			       int value)
+{
+	semanage_bool_t *boolean = NULL;
+	assert(sepol_bool_create(sh->sepolh, &boolean) == 0);
+	assert(sepol_bool_set_name(sh->sepolh, boolean, name) == 0);
+	sepol_bool_set_value(boolean, value);
+	return boolean;
+}
+
+static int read_list(semanage_handle_t *sh, semanage_bool_t ***booleans,
+		     unsigned int *count)
+{
+	semanage_bool_t **list = calloc(KERNEL_COUNT, sizeof(*list));
+	assert(list);
+	for (size_t i = 0; i < KERNEL_COUNT; i++)
+		list[i] = create(sh, kernel[i].name, kernel[i].value);
+	*booleans = list;
+	*count = KERNEL_COUNT;
+	return STATUS_SUCCESS;
+}
+
+static int commit_list(semanage_handle_t *sh, semanage_bool_t **booleans,
+		       unsigned int count)
+{
+	(void)sh;
+	for (unsigned int i = 0; i < count; i++) {
+		int *value = active_value(sepol_bool_get_name(booleans[i]));
+		assert(value);
+		*value = sepol_bool_get_value(booleans[i]);
+		writes++;
+	}
+	return STATUS_SUCCESS;
+}
+
+static int get_serial(semanage_handle_t *sh)
+{
+	(void)sh;
+	return 1;
+}
+
+static void set_active(semanage_handle_t *sh, const char *name, int value)
+{
+	semanage_bool_t *boolean = create(sh, name, value);
+	semanage_bool_key_t *key = NULL;
+	assert(semanage_bool_key_create(sh, name, &key) == 0);
+	assert(semanage_bool_set_active(sh, key, boolean) == 0);
+	semanage_bool_key_free(key);
+	semanage_bool_free(boolean);
+}
+
+int main(void)
+{
+	const record_activedb_table_t ratable = { .read_list = read_list,
+						  .commit_list = commit_list };
+	const struct semanage_policy_table funcs = { .get_serial = get_serial };
+	semanage_handle_t sh = { .is_in_transaction = 1, .funcs = &funcs };
+	dbase_config_t *active = semanage_bool_dbase_active(&sh);
+	assert(dbase_activedb_init(&sh, &SEMANAGE_BOOL_RTABLE, &ratable,
+				   &active->dbase) == 0);
+	active->dtable = &SEMANAGE_ACTIVEDB_DTABLE;
+
+	/* One boolean is set through the handle; before the commit somebody
+	 * else (e.g. setsebool) changes the other one, which must stay. */
+	set_active(&sh, "first", 1);
+	*active_value("second") = 0;
+	assert(active->dtable->flush(&sh, active->dbase) == 0);
+	assert(*active_value("first") == 1);
+	assert(*active_value("second") == 0);
+	assert(writes == 1);
+
+	/* A later commit on the same handle does not repeat the first. */
+	*active_value("first") = 0;
+	set_active(&sh, "second", 1);
+	assert(active->dtable->flush(&sh, active->dbase) == 0);
+	assert(*active_value("first") == 0);
+	assert(*active_value("second") == 1);
+	assert(writes == 2);
+
+	/* Nothing was set: nothing is written. */
+	*active_value("second") = 0;
+	assert(active->dtable->flush(&sh, active->dbase) == 0);
+	assert(*active_value("second") == 0);
+	assert(writes == 2);
+
+	dbase_activedb_release(active->dbase);
+	printf("Active database flush: 3 commits passed.\n");
+	return 0;
+}
-- 
2.56.1

