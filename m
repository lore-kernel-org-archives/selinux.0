Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.219.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798492058;
	b=KPW1p+CCVy9v6PKNN4mtRp8ePvSnvCxIwEogNlXzuOyJc2stBdO6WTrLX3/oqSmfxNCi
	 0REX8Jqa3wd6MVi7rDqx8pVI8Zz4B2ugWuTK7s9TAzt60b7Mc/N9ysifHcQrxZERHLBRr
	 lmBrt5Qhdz1nBJ/iJLD1aDsAF3CnvYxgnhYxX5IY9pmgBRMCq9sFIjvTXfPp2c8iE1XKI
	 680/TZ2Mx1LuWKVsDT0MI+5EyxEJp7+QMuiASpmKBOP2SGRf/sDmnDBNiVnXP/tMrYWeA
	 vQvSYOhPDIimVXb8G/s5OQgeZn7npAuzwUm4V6BDvQmmw4PhSFuhVsDkAkY3MEBe//g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798492058;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=qjIdNyF+D6fz6X0480acCdnH4fOVcLMKxZWESyKVuPs=;
	b=vX5jzuqY5OUqZBu8ZZi45aABPfDTkxR8upy3amKuYhpWMkZ2QESjYQiODEho/EZjWVsz
	 CLf6hCn/LtsAVRH6+y4LVNTe7BRQ9xc0ULqacjg/3lI6HvSxL2wXwDGm8jonFmWFEpoFA
	 7BAItlLNi/H1Ffmsvv+wudCK6THiTs8ITkTwNI3S2G1hdcDnLZVyy3yt3rJBS4Ahdd89A
	 7DeH/5iHg6ZMmwSD7vZYqpi/zfR+aLCuJN5Bu4d/bC5e3ZkDBEViBy9szHsdlbYY9Q+DL
	 xQFrhd0pvwU4/nD2iEO3b9+bfPBLj8cgk48skIYR53brnQXqOcD/f5pK3klzV6FNFYw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=003w5jPs;
	arc=none smtp.remote-ip=209.85.219.45
Received: from mail-qv1-f45.google.com (mail-qv1-f45.google.com [209.85.219.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 985C6606A68B
	for <selinux@vger.kernel.org>; Mon, 28 Dec 2026 21:07:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 985C6606A68B
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=003w5jPs
Received: by mail-qv1-f45.google.com with SMTP id 6a1803df08f44-924840cd8acso44333406d6.3
        for <selinux@vger.kernel.org>; Mon, 28 Dec 2026 13:07:37 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798492056; x=1799096856; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=qjIdNyF+D6fz6X0480acCdnH4fOVcLMKxZWESyKVuPs=;
        b=003w5jPsDVchN+C0sKcu2qGI1Qz3HizX3YeLyQ5mAVzSgF4AhU2byUJH8GcuP8A9tC
         4Z7o5FFVq0FlTFw66xmGS7vHBLizYwSoXYaGcoTggDqSCoRFs40Z4vjQlGEZu8Ms2/sZ
         14gvTfFdY8M9sOUQ9f+MjYbkyNC8OpJ2azNPnfT6phGEOO3Z5B3kN12eNAFt9J0aCvqH
         whcnh2i06Tg/7POY+qz4PN4yk/2ZklWUFxJbFZw/fKSlu8KzGq9cD+HOzsIIm69PTFsf
         iew8bmqhHfBSephs+1+S89B+lZMh7UqEOxS5te7UdBur7wndJhTniwcRZvlAEZHPesub
         XKdg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798492056; x=1799096856;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=qjIdNyF+D6fz6X0480acCdnH4fOVcLMKxZWESyKVuPs=;
        b=NvIR+BAD1C9VwattM+nVzrEir9lWFLN6aTxgoR7xxKFZv7QhqMSPWK5HXf4rhOjnjF
         iE/JF61qsOi+cnDOPOWKddDJwdQLQDeeiVNsIVdoPNzfzETf/r0ayKllqpDk0lDOHRqC
         Hknf7TAGA3M8zLKp3/9qsCxUWK5nCR0KJ4ff5b8E7UsH8YBfxKAa5UTxdO7SfBv+Y7WD
         gPckSuqwxUL0oJfOE0LliG0j8TUePVWzHL1+Q69y4kFLDDD3nqZBvliIVM8SUXJwEWVm
         XAIuZK2pFbxCwD1GUIS65C4SgjHt95/blKW9b/AmlNeGOCLfjKiVU/p9wtjEWHRd2tjx
         WtwA==
X-Gm-Message-State: AB4q+uECujTr/3Wyl95t+ryihkBcLsYjysejx7x5NZPbpcE4Rvj6Cj1t
	vOeJ4w1uOvJ9hypQp2bkrzrp6Eei3P6KkG/AnPINBnuUVPNcgsmt8A91U8O2rORq
X-Gm-Gg: AZFdTZf+lEiPee1aFHrQc8y05F/6dIsUZjudXnqKVdVTTEMtZi/WKj29RRmDAKr3HfC
	IQi6n7IsewZarCMAje1C7y81WkiBvehZZ4qk1BRSbPGHXjog6wW05efn2o/j+iUjoPi19Uwgmd7
	2aj6+BuA/QDy9KKGToCuagdS3xbmEi4kk+pvRhUuIOUjV7bHoZ7xXYBHpGuSDGpFNezYA+muE6K
	78U6qyY0Yil4NG1zwfkgw5Xg+VOpa76YgWYOL2qti0F2aYJCyLvTiDK/oxS31MUct1EiNk+wkhS
	5dr8Ox3M/q2X/QaDZKcJ4n59cIJZkLPUfaMtWc96xBcphpSK3oMWJRitGJMMPuwHkzgEvN67eWf
	JW4jE7ONgW5daosZMWGwzC4LqYkZZu8Vyet50T35sPhnU8Z+dtmtwwEJ4s7SjYvd2zDRXw6sHkF
	GIVifkJuFo+z6S/q3TtjoPp4gzq6Ll0dLgJ76nN5N0xnJ9vH0tGiTVRxxu6jB38BrxTfs94LLqn
	L/3xO707LigcVt8eIv49INDRegyFFDYFSRX44SfPkdaqb4/DgJtQvTbXbFrwzikjL7c1VLYfEN9
	nMVsyDR7S6kicm+WjZRnZOCh4DqyzSyNV5HIoqibKFJNPeb6yAGLAN8kdQpm7ZK1JWgINYvsvON
	YrOMdly/Rg2fy9Z9WsYhS9zsXQNeBCIh5F0Kew81XHhtOG30aCtlRjWPXo6ZIBx8fPTgtgtEytK
	kNf0oQRSMKJ3gYWSukqDJiFEGZc7PvTpVN7RkxXH1gg7MzhoXmibDayEhDeQc8uQ+Tk/kt
X-Received: by 2002:a05:620a:410b:b0:95c:5f1f:88b2 with SMTP id af79cd13be357-95c5f1f8988mr2047965085a.27.1798492056418;
        Mon, 28 Dec 2026 13:07:36 -0800 (PST)
Received: from fedora (ec2-52-70-167-183.compute-1.amazonaws.com. [52.70.167.183])
        by smtp.gmail.com with ESMTPSA id af79cd13be357-951df9f7de6sm2206175685a.26.2026.12.28.13.07.35
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 28 Dec 2026 13:07:36 -0800 (PST)
From: Stephen Smalley <stephen.smalley.work@gmail.com>
To: selinux@vger.kernel.org
Cc: plautrba@redhat.com,
	omosnacek@gmail.com,
	jason@perfinion.com,
	jwcart2@gmail.com,
	cathy.hu@suse.com,
	Stephen Smalley <stephen.smalley.work@gmail.com>
Subject: [PATCH 045/423] libsemanage, semanage: keep a store with a port 0 record usable
Date: Mon, 28 Dec 2026 15:59:56 -0500
Message-ID: <20261228210648.3758819-45-stephen.smalley.work@gmail.com>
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

Releases up to 3.11 let "semanage port -a" store port 0, as with
"semanage port -a -t reserved_port_t -p tcp 0-1023", which left

    portcon tcp 0 - 1023 system_u:object_r:reserved_port_t:s0

in ports.local.  From 3.12 on, every commit on such a store fails:

    libsemanage.port_parse: port range 0 - 1023 is invalid (...)

so that no module, boolean or other local change can be made, and
semanage cannot delete the record either.  The way out is to edit
ports.local by hand.

The range is checked when ports.local is read and again by libsepol
when the local records are merged into the policy, and semanage does
not take port 0 for a key.

That no new record for port 0 is taken is right.  A record that is in
the store already must not stop the store from being used:

- port_parse() reads a record whose range begins at port 0, so that it
  can be listed and deleted.  Other ranges that are not valid, as
  65537 or 999 - 1, are refused as before.
- When the local records are merged, a record for port 0 alone is left
  out of the policy, and of a range from port 0 the ports from 1 on go
  into it.  A warning names the record each time.
- semanage_port_modify_local() refuses a range that is not within 1
  to 65535, so that the API takes no new record of this kind.
- "semanage port -d" and "-D" take the range of a stored record from
  port 0, and -d looks at the local records before the policy, where
  such a record is not found as it is.

Not changed: libsepol refuses a kernel policy that holds port 0, so on
a store whose policy was built with such a record by an older release,
what reads that policy, as "semanage port -l", fails until the first
commit, for example "semodule -B", has written a new one.

Reference: ANT-2026-ZN99A9SU
Fixes: ec600bef863b ("libsepol: validate port range in port_from_record()")
Fixes: 0fe0831c7c2f ("libsemanage: reject out-of-range ports when parsing the store")
Signed-off-by: Stephen Smalley <stephen.smalley.work@gmail.com>
---
 libsemanage/src/policy_components.c           |  41 +++
 libsemanage/src/ports_file.c                  |   7 +-
 libsemanage/src/ports_local.c                 |  10 +
 libsemanage/tests/.gitignore                  |   1 +
 libsemanage/tests/Makefile                    |   6 +
 .../tests/regression/test_port_legacy_range.c | 265 ++++++++++++++++++
 python/semanage/Makefile                      |   1 +
 python/semanage/seobject.py                   |  23 +-
 python/semanage/test-port-zero.py             | 177 ++++++++++++
 9 files changed, 520 insertions(+), 11 deletions(-)
 create mode 100644 libsemanage/tests/regression/test_port_legacy_range.c
 create mode 100755 python/semanage/test-port-zero.py

diff --git a/libsemanage/src/policy_components.c b/libsemanage/src/policy_components.c
index cd4b500afacd..a1b4c3f569ce 100644
--- a/libsemanage/src/policy_components.c
+++ b/libsemanage/src/policy_components.c
@@ -5,6 +5,7 @@
 #include "handle.h"
 #include "database.h"
 #include "modules.h"
+#include "port_internal.h"
 #include "debug.h"
 
 /* Powers of two only */
@@ -55,6 +56,43 @@ err:
 	return STATUS_ERR;
 }
 
+/*
+ * Releases up to 3.11 stored a local record for port 0 or for a range from
+ * port 0, and a store may still hold one.  Port 0 cannot be in the policy:
+ * leave it out, so that the record does not fail every commit before it is
+ * deleted.
+ */
+static void clear_port_zero(semanage_handle_t *handle, record_t **records,
+			    unsigned int nrecords)
+{
+	unsigned int i;
+
+	for (i = 0; i < nrecords; i++) {
+		semanage_port_t *port = (semanage_port_t *)records[i];
+		const char *proto;
+		int high;
+
+		if (!port || semanage_port_get_low(port) != 0)
+			continue;
+
+		high = semanage_port_get_high(port);
+		proto = semanage_port_get_proto_str(
+			semanage_port_get_proto(port));
+		if (high == 0) {
+			WARN(handle,
+			     "the local record for %s port 0 is not valid and is left out of the policy",
+			     proto);
+			semanage_port_free(port);
+			records[i] = NULL;
+		} else {
+			WARN(handle,
+			     "the local record for %s ports 0 - %d is not valid: only ports 1 - %d go into the policy",
+			     proto, high, high);
+			semanage_port_set_range(port, 1, high);
+		}
+	}
+}
+
 static int load_records(semanage_handle_t *handle, dbase_config_t *dst,
 			record_t **records, unsigned int nrecords, int mode)
 {
@@ -177,6 +215,9 @@ int semanage_base_merge_components(semanage_handle_t *handle)
 			goto dbase_exit;
 		}
 
+		if (src == semanage_port_dbase_local(handle))
+			clear_port_zero(handle, records, nrecords);
+
 		/* Load records */
 		if (load_records(handle, dst, records, nrecords, mode) < 0) {
 			rc = STATUS_ERR;
diff --git a/libsemanage/src/ports_file.c b/libsemanage/src/ports_file.c
index 1a1adeee753b..223e8c95dbc4 100644
--- a/libsemanage/src/ports_file.c
+++ b/libsemanage/src/ports_file.c
@@ -119,7 +119,12 @@ static int port_parse(semanage_handle_t *handle, parse_info_t *info,
 		high = low;
 	}
 
-	if (low < 1 || low > high || high > 0xffff) {
+	/*
+	 * Releases up to 3.11 stored a record for port 0 or for a range
+	 * from port 0.  Read it, so that it can be listed and deleted; it
+	 * is kept out of the policy when the local records are merged.
+	 */
+	if (low < 0 || low > high || high > 0xffff) {
 		ERR(handle, "port range %d - %d is invalid (%s: %u):\n%s", low,
 		    high, info->filename, info->lineno, info->orig_line);
 		goto err;
diff --git a/libsemanage/src/ports_local.c b/libsemanage/src/ports_local.c
index b5c94709cca0..f658fbde2642 100644
--- a/libsemanage/src/ports_local.c
+++ b/libsemanage/src/ports_local.c
@@ -6,6 +6,7 @@ typedef struct semanage_port_key record_key_t;
 typedef struct semanage_port record_t;
 #define DBASE_RECORD_DEFINED
 
+#include <errno.h>
 #include <stdlib.h>
 #include "port_internal.h"
 #include "debug.h"
@@ -17,6 +18,15 @@ int semanage_port_modify_local(semanage_handle_t *handle,
 			       const semanage_port_t *data)
 {
 	dbase_config_t *dconfig = semanage_port_dbase_local(handle);
+	int low = semanage_port_get_low(data);
+	int high = semanage_port_get_high(data);
+
+	if (low < 1 || low > high || high > 0xffff) {
+		errno = EINVAL;
+		ERR(handle, "port range %d - %d is invalid", low, high);
+		return STATUS_ERR;
+	}
+
 	return dbase_modify(handle, dconfig, key, data);
 }
 
diff --git a/libsemanage/tests/.gitignore b/libsemanage/tests/.gitignore
index 7b543b01cdc6..bc92d6a98066 100644
--- a/libsemanage/tests/.gitignore
+++ b/libsemanage/tests/.gitignore
@@ -14,4 +14,5 @@ test-read-lock-release
 test-genhomedircon-user-home
 test-genhomedircon-default-root
 /test-pending-user
+/test-port-legacy-range
 test-genhomedircon-conflict
diff --git a/libsemanage/tests/Makefile b/libsemanage/tests/Makefile
index 02f795772e24..bef12b9fe30a 100644
--- a/libsemanage/tests/Makefile
+++ b/libsemanage/tests/Makefile
@@ -34,6 +34,7 @@ clean distclean:
 	rm -f test-ro-store-unreadable
 	rm -f test-ro-store-cil-cache
 	rm -f test-ro-store-records
+	rm -f test-port-legacy-range
 	rm -f test-pending-user
 
 test: all test-genhomedircon-parent test-ro-store-policydb test-read-lock-release test-install-stale-disabled test-ro-store-clear test-genhomedircon-user-home test-genhomedircon-default-root test-pending-user test-genhomedircon-conflict
@@ -53,6 +54,7 @@ test: all test-genhomedircon-parent test-ro-store-policydb test-read-lock-releas
 	./test-ro-store-unreadable
 	./test-ro-store-cil-cache
 	./test-ro-store-records
+	./test-port-legacy-range
 
 test-config-empty: regression/test_config_empty.c ../src/libsemanage.a
 	$(CC) $(CFLAGS) $(LDFLAGS) -o $@ $^ -Wl,--wrap=strdup $(LDLIBS)
@@ -111,3 +113,7 @@ PYTHON ?= python3
 .PHONY: test-python-module-buffer
 test-python-module-buffer:
 	$(PYTHON) regression/test_module_buffer.py
+
+test: test-port-legacy-range
+test-port-legacy-range: regression/test_port_legacy_range.c ../src/libsemanage.a
+	$(CC) $(CPPFLAGS) $(CFLAGS) $(LDFLAGS) -o $@ $^ $(LDLIBS)
diff --git a/libsemanage/tests/regression/test_port_legacy_range.c b/libsemanage/tests/regression/test_port_legacy_range.c
new file mode 100644
index 000000000000..e523c158a599
--- /dev/null
+++ b/libsemanage/tests/regression/test_port_legacy_range.c
@@ -0,0 +1,265 @@
+/* SPDX-License-Identifier: CC0-1.0 */
+#define _GNU_SOURCE
+#undef NDEBUG
+#include <assert.h>
+#include <ftw.h>
+#include <netinet/in.h>
+#include <stdio.h>
+#include <stdlib.h>
+#include <sys/stat.h>
+#include <semanage/semanage.h>
+#include <sepol/policydb.h>
+#include <sepol/policydb/policydb.h>
+
+#define CON "system_u:object_r:first_port_t:s0"
+#define TCP SEMANAGE_PROTO_TCP
+#define UDP SEMANAGE_PROTO_UDP
+
+/* test_port.cil has this many portcon statements */
+#define MODULE_PORTS 3
+
+static char root[] = "/tmp/semanage-port-range-XXXXXX";
+
+static FILE *open_file(const char *file, const char *mode)
+{
+	char path[256];
+	FILE *fp;
+
+	snprintf(path, sizeof(path), "%s%s", root, file);
+	fp = fopen(path, mode);
+	assert(fp);
+	return fp;
+}
+
+static void write_file(const char *file, const char *text)
+{
+	FILE *fp = open_file(file, "w");
+
+	assert(fputs(text, fp) >= 0);
+	assert(fclose(fp) == 0);
+}
+
+static void make_dir(const char *dir)
+{
+	char path[256];
+
+	snprintf(path, sizeof(path), "%s%s", root, dir);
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
+static semanage_handle_t *begin(void)
+{
+	semanage_handle_t *sh = semanage_handle_create();
+
+	assert(sh);
+	semanage_msg_set_callback(sh, NULL, NULL);
+	semanage_select_store(sh, "store", SEMANAGE_CON_DIRECT);
+	semanage_set_create_store(sh, 1);
+	semanage_set_reload(sh, 0);
+	semanage_set_check_contexts(sh, 0);
+	assert(semanage_connect(sh) >= 0);
+	assert(semanage_begin_transaction(sh) >= 0);
+	return sh;
+}
+
+static void end(semanage_handle_t *sh)
+{
+	assert(semanage_disconnect(sh) >= 0);
+	semanage_handle_destroy(sh);
+}
+
+/* Put @ports into the store as its ports.local and rebuild the policy. */
+static int rebuild(const char *ports)
+{
+	semanage_handle_t *sh;
+	int rc;
+
+	write_file("/rw/store/active/ports.local", ports);
+	sh = begin();
+	semanage_set_rebuild(sh, 1);
+	rc = semanage_commit(sh);
+	end(sh);
+	return rc;
+}
+
+static void check_count(unsigned int expect_local, unsigned int expect_merged)
+{
+	semanage_handle_t *sh = begin();
+	unsigned int local, policy;
+
+	assert(semanage_port_count_local(sh, &local) >= 0);
+	assert(semanage_port_count(sh, &policy) >= 0);
+	assert(local == expect_local);
+	assert(policy == MODULE_PORTS + expect_merged);
+	end(sh);
+}
+
+static void check_port(int low, int high, int proto, int expect_local,
+		       int expect_policy)
+{
+	semanage_handle_t *sh = begin();
+	semanage_port_key_t *key;
+	int local, policy;
+
+	assert(semanage_port_key_create(sh, low, high, proto, &key) >= 0);
+	assert(semanage_port_exists_local(sh, key, &local) >= 0);
+	assert(semanage_port_exists(sh, key, &policy) >= 0);
+	assert(local == expect_local);
+	assert(policy == expect_policy);
+	semanage_port_key_free(key);
+	end(sh);
+}
+
+static int add_local(int low, int high, int proto)
+{
+	semanage_handle_t *sh = begin();
+	semanage_context_t *con;
+	semanage_port_key_t *key;
+	semanage_port_t *port;
+	int rc;
+
+	assert(semanage_context_from_string(sh, CON, &con) >= 0);
+	assert(semanage_port_create(sh, &port) >= 0);
+	semanage_port_set_proto(port, proto);
+	semanage_port_set_range(port, low, high);
+	assert(semanage_port_set_con(sh, port, con) >= 0);
+	assert(semanage_port_key_extract(sh, port, &key) >= 0);
+	rc = semanage_port_modify_local(sh, key, port);
+	assert(semanage_commit(sh) >= 0);
+	semanage_port_key_free(key);
+	semanage_port_free(port);
+	semanage_context_free(con);
+	end(sh);
+	return rc;
+}
+
+static void del_local(int low, int high, int proto)
+{
+	semanage_handle_t *sh = begin();
+	semanage_port_key_t *key;
+
+	assert(semanage_port_key_create(sh, low, high, proto, &key) >= 0);
+	assert(semanage_port_del_local(sh, key) >= 0);
+	assert(semanage_commit(sh) >= 0);
+	semanage_port_key_free(key);
+	end(sh);
+}
+
+/* Make the TCP range that begins at port 1 begin at port 0 in the store's
+ * kernel policy. */
+static void write_port_zero_policy(void)
+{
+	sepol_policy_file_t *pf;
+	sepol_policydb_t *policy;
+	ocontext_t *c;
+	FILE *fp;
+
+	assert(sepol_policydb_create(&policy) == 0);
+	assert(sepol_policy_file_create(&pf) == 0);
+
+	fp = open_file("/rw/store/active/policy.kern", "r");
+	sepol_policy_file_set_fp(pf, fp);
+	assert(sepol_policydb_read(policy, pf) == 0);
+	assert(fclose(fp) == 0);
+
+	for (c = policy->p.ocontexts[OCON_PORT]; c; c = c->next) {
+		if (c->u.port.protocol == IPPROTO_TCP &&
+		    c->u.port.low_port == 1)
+			c->u.port.low_port = 0;
+	}
+
+	fp = open_file("/rw/store/active/policy.kern", "w");
+	sepol_policy_file_set_fp(pf, fp);
+	assert(sepol_policydb_write(policy, pf) == 0);
+	assert(fclose(fp) == 0);
+
+	sepol_policy_file_free(pf);
+	sepol_policydb_free(policy);
+}
+
+int main(void)
+{
+	semanage_handle_t *sh;
+
+	assert(mkdtemp(root));
+	make_dir("/etc");
+	make_dir("/etc/selinux");
+	write_file("/etc/selinux/semanage.conf",
+		   "store-root = /rw\n"
+		   "disable-genhomedircon = true\n"
+		   "[sefcontext_compile]\n"
+		   "path = /bin/true\n"
+		   "args = $@\n"
+		   "[end]\n");
+	assert(semanage_set_root(root) == 0);
+
+	sh = begin();
+	assert(semanage_module_install_file(sh, "test_port.cil") >= 0);
+	assert(semanage_commit(sh) >= 0);
+	end(sh);
+
+	/*
+	 * A record for port 0 that a release up to 3.11 wrote is left in the
+	 * store as it is.  Of a range from port 0 the other ports go into
+	 * the policy, of port 0 alone nothing.
+	 */
+	assert(rebuild("portcon udp 0 " CON "\n"
+		       "portcon tcp 0 - 999 " CON "\n"
+		       "portcon tcp 8080 " CON "\n") >= 0);
+	check_count(3, 2);
+	check_port(0, 999, TCP, 1, 0);
+	check_port(1, 999, TCP, 0, 1);
+	check_port(8080, 8080, TCP, 1, 1);
+	check_port(0, 0, UDP, 1, 0);
+
+	/* Writing the file anew keeps them, and each can be deleted. */
+	assert(add_local(9090, 9090, TCP) >= 0);
+	check_count(4, 3);
+	del_local(0, 0, UDP);
+	check_count(3, 3);
+	del_local(0, 999, TCP);
+	check_count(2, 2);
+	check_port(1, 999, TCP, 0, 0);
+
+	/* A kernel policy with port 0 in it is replaced by a rebuild. */
+	assert(rebuild("portcon tcp 0 - 999 " CON "\n") >= 0);
+	write_port_zero_policy();
+	assert(rebuild("portcon tcp 0 - 999 " CON "\n") >= 0);
+	check_port(0, 999, TCP, 1, 0);
+	check_port(1, 999, TCP, 0, 1);
+	del_local(0, 999, TCP);
+	check_count(0, 0);
+
+	/* Other records that are not valid are refused as before. */
+	assert(rebuild("portcon tcp 999 - 1 " CON "\n") < 0);
+	assert(rebuild("portcon tcp 1 - 65536 " CON "\n") < 0);
+	assert(rebuild("portcon tcp 65537 " CON "\n") < 0);
+	assert(rebuild("portcon udp 65600 - 100 " CON "\n") < 0);
+	assert(rebuild("portcon dccp 0 - 65536 " CON "\n") < 0);
+	assert(rebuild("portcon tcp -1 - 10 " CON "\n") < 0);
+	assert(rebuild("portcon tcp 0 <<none>>\n") < 0);
+
+	/* And no range that is not valid can be added, port 0 included. */
+	assert(rebuild("") >= 0);
+	assert(add_local(0, 0, TCP) < 0);
+	assert(add_local(0, 999, TCP) < 0);
+	assert(add_local(999, 1, TCP) < 0);
+	assert(add_local(65537, 65538, TCP) < 0);
+	assert(add_local(-1, 65535, TCP) < 0);
+	check_count(0, 0);
+	assert(add_local(1, 65535, TCP) >= 0);
+	check_count(1, 1);
+
+	assert(nftw(root, remove_entry, 16, FTW_DEPTH | FTW_PHYS) == 0);
+	puts("Port 0 records of earlier releases passed.");
+	return 0;
+}
diff --git a/python/semanage/Makefile b/python/semanage/Makefile
index c12789d2a9c7..ed751700b731 100644
--- a/python/semanage/Makefile
+++ b/python/semanage/Makefile
@@ -34,6 +34,7 @@ install: all
 test:
 	@$(PYTHON) test-permissive-store.py
 	@$(PYTHON) test-login-import.py
+	@$(PYTHON) test-port-zero.py
 	@$(PYTHON) test-semanage.py -a
 clean:
 	rm -rf __pycache__
diff --git a/python/semanage/seobject.py b/python/semanage/seobject.py
index e0240d239404..b8e6dc141f4b 100644
--- a/python/semanage/seobject.py
+++ b/python/semanage/seobject.py
@@ -1041,7 +1041,7 @@ class portRecords(semanageRecords):
         except RuntimeError:
             pass
 
-    def __genkey(self, port, proto):
+    def __genkey(self, port, proto, stored=False):
         protocols = {"tcp": SEMANAGE_PROTO_TCP,
                      "udp": SEMANAGE_PROTO_UDP,
                      "sctp": SEMANAGE_PROTO_SCTP,
@@ -1065,7 +1065,9 @@ class portRecords(semanageRecords):
             low = int(ports[0])
             high = int(ports[1])
 
-        if low < 1 or low > high or high > 65535:
+        # Releases up to 3.11 stored a record for port 0 or for a range from
+        # port 0: such a local record can still be deleted.
+        if low < (0 if stored else 1) or low > high or high > 65535:
             raise ValueError(_("Invalid Port"))
 
         (rc, k) = semanage_port_key_create(self.sh, low, high, proto_d)
@@ -1211,7 +1213,7 @@ class portRecords(semanageRecords):
             high = semanage_port_get_high(port)
             port_str = "%s-%s" % (low, high)
 
-            (k, proto_d, low, high) = self.__genkey(port_str, proto_str)
+            (k, proto_d, low, high) = self.__genkey(port_str, proto_str, stored=True)
             if rc < 0:
                 raise ValueError(_("Could not create a key for %s") % port_str)
 
@@ -1228,17 +1230,18 @@ class portRecords(semanageRecords):
         self.commit()
 
     def __delete(self, port, proto):
-        (k, proto_d, low, high) = self.__genkey(port, proto)
-        (rc, exists) = semanage_port_exists(self.sh, k)
-        if rc < 0:
-            raise ValueError(_("Could not check if port {proto}/{port} is defined").format(proto=proto, port=port))
-        if not exists:
-            raise ValueError(_("Port {proto}/{port} is not defined").format(proto=proto, port=port))
-
+        (k, proto_d, low, high) = self.__genkey(port, proto, stored=True)
+        # A local record for a range from port 0 is not in the policy as it
+        # is, so look at the local records first.
         (rc, exists) = semanage_port_exists_local(self.sh, k)
         if rc < 0:
             raise ValueError(_("Could not check if port {proto}/{port} is defined").format(proto=proto, port=port))
         if not exists:
+            (rc, exists) = semanage_port_exists(self.sh, k)
+            if rc < 0:
+                raise ValueError(_("Could not check if port {proto}/{port} is defined").format(proto=proto, port=port))
+            if not exists:
+                raise ValueError(_("Port {proto}/{port} is not defined").format(proto=proto, port=port))
             raise ValueError(_("Port {proto}/{port} is defined in policy, cannot be deleted").format(proto=proto, port=port))
 
         rc = semanage_port_del_local(self.sh, k)
diff --git a/python/semanage/test-port-zero.py b/python/semanage/test-port-zero.py
new file mode 100755
index 000000000000..53d5c962b240
--- /dev/null
+++ b/python/semanage/test-port-zero.py
@@ -0,0 +1,177 @@
+#!/usr/bin/python3
+#
+# Releases up to 3.11 stored a local port record for port 0 or for a range
+# from port 0. Check, on a private policy store that holds such records,
+# that semanage can still delete them, and that it takes no new one. This
+# needs neither root nor an SELinux enabled system, only the semanage
+# bindings.
+
+import os
+import shutil
+import sys
+import tempfile
+import types
+import unittest
+
+import semanage
+
+# seobject imports sepolicy (which requires setools) at module level, but
+# the port operations exercised here never use it. Provide an
+# empty placeholder when setools is not available, e.g. in CI.
+try:
+    import sepolicy  # noqa: F401
+except ImportError:
+    sys.modules["sepolicy"] = types.ModuleType("sepolicy")
+
+try:
+    import setools  # noqa: F401
+except ImportError:
+    setools = types.ModuleType("setools")
+    setools.policyrep = types.ModuleType("setools.policyrep")
+    setools.policyrep.SELinuxPolicy = type("SELinuxPolicy", (), {})
+    setools.typequery = types.ModuleType("setools.typequery")
+    setools.typequery.TypeQuery = type("TypeQuery", (), {})
+    sys.modules["setools"] = setools
+    sys.modules["setools.policyrep"] = setools.policyrep
+    sys.modules["setools.typequery"] = setools.typequery
+
+import seobject
+
+BASE_CIL = b"""
+(typeattribute cil_gen_require)
+(roleattribute cil_gen_require)
+(handleunknown allow)
+(mls true)
+(sid security)
+(sidorder (security))
+(sensitivity s0)
+(sensitivityorder (s0))
+(user system_u)
+(userrole system_u object_r)
+(userlevel system_u (s0))
+(userrange system_u ((s0) (s0)))
+(role object_r)
+(roletype object_r test_t)
+(type test_t)
+(sidcontext security (system_u object_r test_t ((s0) (s0))))
+(class test_class (test_perm))
+(classorder (test_class))
+(allow test_t self (test_class (test_perm)))
+(portcon tcp 80 (system_u object_r test_t ((s0) (s0))))
+"""
+
+STORE = "store"
+
+PORTS_LOCAL = """\
+portcon tcp 0 - 999 system_u:object_r:test_t:s0
+portcon udp 0 system_u:object_r:test_t:s0
+portcon tcp 8080 system_u:object_r:test_t:s0
+"""
+
+
+class PortZeroTests(unittest.TestCase):
+
+    @classmethod
+    def setUpClass(cls):
+        # libsemanage works out the paths of the store once in a process,
+        # so all tests have to use the same root.
+        cls.root = tempfile.mkdtemp(prefix="semanage-port-test-")
+        semanage.semanage_set_root(cls.root)
+
+    @classmethod
+    def tearDownClass(cls):
+        semanage.semanage_set_root("/")
+        shutil.rmtree(cls.root)
+
+    def setUp(self):
+        # a new store for each test
+        for name in os.listdir(self.root):
+            shutil.rmtree(os.path.join(self.root, name))
+        os.makedirs(os.path.join(self.root, "etc", "selinux"))
+        with open(os.path.join(self.root, "etc", "selinux", "semanage.conf"), "w") as f:
+            f.write("disable-genhomedircon = true\n")
+            f.write("[sefcontext_compile]\n")
+            f.write("path = /bin/true\n")
+            f.write("args = $@\n")
+            f.write("[end]\n")
+        active = os.path.join(self.root, STORE, "active")
+        base = os.path.join(active, "modules", "100", "base")
+        os.makedirs(base)
+        with open(os.path.join(base, "cil"), "wb") as f:
+            f.write(BASE_CIL)
+        with open(os.path.join(base, "lang_ext"), "w") as f:
+            f.write("cil")
+        with open(os.path.join(active, "ports.local"), "w") as f:
+            f.write(PORTS_LOCAL)
+
+        self.sh = semanage.semanage_handle_create()
+        self.assertIsNotNone(self.sh)
+        semanage.semanage_set_create_store(self.sh, 1)
+        semanage.semanage_set_reload(self.sh, 0)
+        semanage.semanage_set_check_contexts(self.sh, 0)
+        semanage.semanage_set_store_root(self.sh, "")
+        semanage.semanage_select_store(self.sh, STORE, semanage.SEMANAGE_CON_DIRECT)
+        self.assertGreaterEqual(semanage.semanage_connect(self.sh), 0)
+
+        # the store as the first commit of this release leaves it
+        self.assertGreaterEqual(semanage.semanage_begin_transaction(self.sh), 0)
+        semanage.semanage_set_rebuild(self.sh, 1)
+        self.assertGreaterEqual(semanage.semanage_commit(self.sh), 0)
+
+        # Bypass portRecords.__init__(), which consults the policy
+        # configuration of the running system.
+        self.records = object.__new__(seobject.portRecords)
+        self.records.sh = self.sh
+        self.records.noreload = True
+        self.records.mylog = seobject.nulllogger()
+
+    def tearDown(self):
+        semanage.semanage_disconnect(self.sh)
+        semanage.semanage_handle_destroy(self.sh)
+
+    def local_ports(self):
+        rc, ports = semanage.semanage_port_list_local(self.sh)
+        self.assertGreaterEqual(rc, 0)
+        return sorted((semanage.semanage_port_get_proto_str(semanage.semanage_port_get_proto(p)),
+                       semanage.semanage_port_get_low(p), semanage.semanage_port_get_high(p))
+                      for p in ports)
+
+    def test_delete(self):
+        self.assertEqual(self.local_ports(), [("tcp", 0, 999), ("tcp", 8080, 8080), ("udp", 0, 0)])
+        self.records.delete("0-999", "tcp")
+        self.assertEqual(self.local_ports(), [("tcp", 8080, 8080), ("udp", 0, 0)])
+        self.records.delete("0", "udp")
+        self.assertEqual(self.local_ports(), [("tcp", 8080, 8080)])
+        self.records.delete("8080", "tcp")
+        self.assertEqual(self.local_ports(), [])
+
+    def test_deleteall(self):
+        self.records.deleteall()
+        self.assertEqual(self.local_ports(), [])
+
+    def test_delete_other(self):
+        # The answers for a port that has no local record are as before.
+        with self.assertRaises(ValueError) as cm:
+            self.records.delete("80", "tcp")
+        self.assertIn("is defined in policy, cannot be deleted", str(cm.exception))
+        with self.assertRaises(ValueError) as cm:
+            self.records.delete("81", "tcp")
+        self.assertIn("is not defined", str(cm.exception))
+        with self.assertRaises(ValueError) as cm:
+            self.records.delete("0-80", "tcp")
+        self.assertIn("is not defined", str(cm.exception))
+
+    def test_no_new_record(self):
+        genkey = self.records._portRecords__genkey
+        for port in ("0", "0-999", "999-1", "65536", "1-65536"):
+            with self.assertRaises(ValueError, msg=port) as cm:
+                genkey(port, "tcp")
+            self.assertEqual(str(cm.exception), "Invalid Port")
+        for port in ("999-1", "65536", "0-65536"):
+            with self.assertRaises(ValueError, msg=port):
+                self.records.delete(port, "tcp")
+        self.assertEqual(len(self.local_ports()), 3)
+
+
+if __name__ == "__main__":
+    unittest.main()
-- 
2.56.1

