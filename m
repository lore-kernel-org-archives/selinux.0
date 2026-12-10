Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.219.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796920787;
	b=vTl4RzdTvPfhMvGZ768sn4MEhFs6B93QEryFMu/Sxn4GufO6GaybObJNAYn4DgwucLhi
	 w8VDSYWE7kS03ehMbcPXHJwKGnBoWZX8/Zqt5CEf5oJwVSOCeQBw3QRXg6p3dnDkzK4bl
	 10SrUCZ014V7PF1MA2QzWZz9kDHjxOM2mwfNiT9AlGs6ZwoBRLpYBVZHwU/5q8BXubkM+
	 tbWBo2RMCZ/XyzulRUW5wbbmmWuCb/kTBSYdFVhyT/xNU1DRSML3cVrQU6d4VxvbWERNS
	 KD+H50/Aui4y7/lHH1wTdY0YOVANkuatUTvEb3aJ0AXaEFFfzCpmf4yHBXefQ6wEhlQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796920787;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=oST2IxSZiZhkpicvYJKTmIMrQcwhen+YkJMtx39JIuM=;
	b=3b1s7rW/F4hIPQDZuw2OAvrBmpQHp0qIt0wZCV5pE1YNGr3ylLdrMRfW+PLsdMrh5XTL
	 OWC1iNmdlyr2GHmuKL0IShgC6B4gESe2jzP8SiQRLmOS0ye146wjuUI8EIWr4fFcn+mPY
	 FOtybzScLFXy1tkEbAYbdkjP0vJPdHmHdZfXHfVHBsh69NkV1JZHHXc+Hqi2WJCyMCvpV
	 PSTUl6zqTuXk77Deu55DIzizpsl2YtnrOXa9wT+Xue+uAqsUM7OQMoKZoQR/EgElw4WhF
	 fq4CIIp9Y8PtDu7IEDqLJs23TatKHQ6Zsjs5ZtO7U1acBtQykqGwKBZtg81FezFfsxw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ilBgGIAM;
	arc=none smtp.remote-ip=209.85.219.51
Received: from mail-qv1-f51.google.com (mail-qv1-f51.google.com [209.85.219.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F13F7606A329
	for <selinux@vger.kernel.org>; Thu, 10 Dec 2026 16:39:46 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F13F7606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ilBgGIAM
Received: by mail-qv1-f51.google.com with SMTP id 6a1803df08f44-921e822b7f1so29787496d6.3
        for <selinux@vger.kernel.org>; Thu, 10 Dec 2026 08:39:46 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796920786; x=1797525586; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=oST2IxSZiZhkpicvYJKTmIMrQcwhen+YkJMtx39JIuM=;
        b=ilBgGIAMm1aW/j6S0UrQ0t3jolfGOSoo3dQHpxsjNc18jDi7a4+UWCUPmYmHbZoiE5
         Kay6A4d35WzSgtGTOZRlC2zuGWOEikbHw+w3R+3L76sMkwySv+J89JWcn/3mSROAZ4BA
         Alx/kuzxxog0AlupCUwqEzEv+Fxqvxo673kwsDy7Fq/IzeoWqJqrxzX1x2e5WO9hG3Tv
         mqeGBrwSdgEtPGv98UeoOTtVg6yxo702C71mxtP6nMhaWGDjrjBvdcmorXh3+Isxj0TR
         kf5DT+/E8xN9+RrEWTu2ID1hF0FpA7FlJQlrkIsfWPQn2EvJFDXZJN6wfxwkPtEZol0u
         pj5g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796920786; x=1797525586;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=oST2IxSZiZhkpicvYJKTmIMrQcwhen+YkJMtx39JIuM=;
        b=DNt+YSIzA+hW2l9jrFpy7NFcWAS5gqp49vsRGr95DFLmyiDJKySZnojzqQC6ezH8Ta
         a9LdCR05Cdh+zepcykBLYdD8MwUGqtoH0frmvvIFup265iN0yDbqFLfzIpvJMAhB44Nq
         IJqE96tHR5wj8111iYc4Cs/9QtlpMVb2FdfJxqrAA6rL13K+0mBNrXifCZjfgeNpGjt7
         2WcplNeK3g6QXOiT4Zy9w2J6yJwsNmcZhc/Hv4MVFYYq1TvXt5jMyL0IDflnHK6TNjsH
         kBz1f4Gox1lJ/6GRkAVoGYYriSW3HMoDdTyyENkYPgGSSBag9gdUB7EP6H0ap+z/FF96
         eJGQ==
X-Gm-Message-State: AB4q+uFa/emCW3HZQFKfy8lOf2IwOwto/QbDl6zBnOqBdwvgahuxIBY5
	NKMii0xyi3zAkdJqM6WVVOmO6YngdLJ5MWn4EyvZk3cdOGTdJXIZv1kn7BHsJjIW
X-Gm-Gg: AZFdTZdvaP0lrISs8bJ515nhq1ZCmaL1/LGo2PrKoq2EbGoMLM1mxxaSg0Tu6AkE3PE
	NLMGk7SDEc3t9yqnMWBORGFJiGgLDfGv+bsJgQc8eY8h8I733nDBZBjYdXCD0FvPK+Ge8FVWAE6
	V0LUy+Dav9iRmqwoqot4YGGQiZ3sGVUTz0phakRheFRe12HwWRLe8gvoIjshYot3qpQWRHYPIlq
	NTGbDVv3eUSZQzqy0cst9vhI8DqQxMGsmQ1UFHRa39Bb+kbbgSM30bFDHCTCsCbz/+y6BqkOnXj
	KlxceQz50Vx8SWJN00dfCuZ24TKUmS+hr+auGa+uLiW+wGpPvZr28ny2oP6EjuE2eU872xHb6qC
	xf0sOthIwJBQnmH08RG9i+lW0SsGf7K3g1LY++N/2EIAuGg1mxJ+GdTGAbStsS3f5okqQvi05as
	Y59zWqOQNsppHCy6Dk4Ml4Sq1z8qI02xhAaowia0DV3kClpYqWvm1gDImW9l+/mDqqV5JzMOcCx
	mPnmRvszQcJqLznedbU9BJjIOnrsHDSt9RYvzkLPpkgHSx4jqMnoVPcktQnmpVPp8y8e7Sn8GZm
	AKRGhFsGpO5MRQrqNJLOgVGcNNuyLDByklc5ftxgD5Rjvw9gDGwfufPNBD9YiUf7lGqUmChcl/Q
	tBS0+7I/COnr2/X0nwARFcTB9ZAn1ACk8lEaU5h4OOZDTnkC+FdZK1YYqhyEYS5XtML7FCh5M+L
	jdjkicYbGfsGBHL0XKHXt3U7trNL8Bghgt8Ga0r6tQpugc
X-Received: by 2002:ad4:576d:0:b0:921:d646:9829 with SMTP id 6a1803df08f44-923c35e53ccmr104824866d6.8.1796920785308;
        Thu, 10 Dec 2026 08:39:45 -0800 (PST)
Received: from fedora (ec2-52-70-167-183.compute-1.amazonaws.com. [52.70.167.183])
        by smtp.gmail.com with ESMTPSA id 6a1803df08f44-923c318a79dsm45013926d6.39.2026.12.10.08.39.44
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 08:39:45 -0800 (PST)
From: Stephen Smalley <stephen.smalley.work@gmail.com>
To: selinux@vger.kernel.org
Cc: Stephen Smalley <stephen.smalley.work@gmail.com>
Subject: [RFC PATCH 17/35] libsemanage: read policy records from a read-only store
Date: Thu, 10 Dec 2026 11:39:01 -0500
Message-ID: <20261210163920.26034-17-stephen.smalley.work@gmail.com>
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

Reference: ANT-2026-GSKKJRAO
---
 libsemanage/src/database_policydb.c           |   9 ++
 libsemanage/tests/.gitignore                  |   1 +
 libsemanage/tests/Makefile                    |   8 +-
 .../tests/regression/test_ro_store_policydb.c | 116 ++++++++++++++++++
 4 files changed, 132 insertions(+), 2 deletions(-)
 create mode 100644 libsemanage/tests/regression/test_ro_store_policydb.c

diff --git a/libsemanage/src/database_policydb.c b/libsemanage/src/database_policydb.c
index f65b475ca7c1..df9fee7dcb76 100644
--- a/libsemanage/src/database_policydb.c
+++ b/libsemanage/src/database_policydb.c
@@ -14,6 +14,7 @@ typedef struct dbase_policydb dbase_t;
 #include <stdio.h>
 #include <stdio_ext.h>
 #include <errno.h>
+#include <unistd.h>
 
 #include <sepol/policydb.h>
 
@@ -99,6 +100,14 @@ static int dbase_policydb_cache(semanage_handle_t *handle,
 
 	fname = dbase->path[handle->is_in_transaction];
 
+	/* Until the first local commit neither the writable store nor a
+	 * sandbox copied from it has a kernel policy; the policy in force
+	 * is then the one of a ro-store-root. */
+	if (semanage_ro_root_count() > 0 && access(fname, F_OK) != 0 &&
+	    errno == ENOENT)
+		fname = semanage_path_read(SEMANAGE_ACTIVE,
+					   SEMANAGE_STORE_KERNEL);
+
 	if (sepol_policydb_create(&policydb) < 0) {
 		ERR(handle, "could not create policydb object");
 		goto err;
diff --git a/libsemanage/tests/.gitignore b/libsemanage/tests/.gitignore
index ba101a56bc83..7e9560e539dc 100644
--- a/libsemanage/tests/.gitignore
+++ b/libsemanage/tests/.gitignore
@@ -2,3 +2,4 @@ libsemanage-tests
 *.policy
 test-genhomedircon-parent
 /test-config-empty
+test-ro-store-policydb
diff --git a/libsemanage/tests/Makefile b/libsemanage/tests/Makefile
index 72b86cc7c5de..3588c5b29346 100644
--- a/libsemanage/tests/Makefile
+++ b/libsemanage/tests/Makefile
@@ -22,12 +22,13 @@ $(EXECUTABLE): $(OBJECTS) ../src/libsemanage.a
 
 clean distclean:
 	rm -rf $(OBJECTS) $(POLICIES) $(EXECUTABLE) test-config-empty
-	rm -f test-genhomedircon-parent
+	rm -f test-genhomedircon-parent test-ro-store-policydb
 
-test: all test-genhomedircon-parent
+test: all test-genhomedircon-parent test-ro-store-policydb
 	./$(EXECUTABLE)
 	./test-config-empty
 	./test-genhomedircon-parent
+	./test-ro-store-policydb
 
 test-config-empty: regression/test_config_empty.c ../src/libsemanage.a
 	$(CC) $(CFLAGS) $(LDFLAGS) -o $@ $^ -Wl,--wrap=strdup $(LDLIBS)
@@ -37,6 +38,9 @@ COMMA := ,
 test-genhomedircon-parent: regression/test_genhomedircon_parent.c ../src/genhomedircon.c ../src/path_subs.c ../src/libsemanage.a
 	$(CC) $(CPPFLAGS) $(CFLAGS) -D_GNU_SOURCE -ffunction-sections -fdata-sections $(LDFLAGS) -Wl,--gc-sections -o $@ $< ../src/path_subs.c ../src/libsemanage.a $(addprefix -Wl$(COMMA)--wrap=,$(PARENT_WRAPS)) $(LDLIBS)
 
+test-ro-store-policydb: regression/test_ro_store_policydb.c ../src/libsemanage.a
+	$(CC) $(CPPFLAGS) $(CFLAGS) $(LDFLAGS) -o $@ $^ $(LDLIBS)
+
 # Requires SWIG, Python development headers and the built shared library.
 PYTHON ?= python3
 .PHONY: test-python-module-buffer
diff --git a/libsemanage/tests/regression/test_ro_store_policydb.c b/libsemanage/tests/regression/test_ro_store_policydb.c
new file mode 100644
index 000000000000..ff58f4521f41
--- /dev/null
+++ b/libsemanage/tests/regression/test_ro_store_policydb.c
@@ -0,0 +1,116 @@
+/* SPDX-License-Identifier: CC0-1.0 */
+#define _GNU_SOURCE
+#undef NDEBUG
+#include <assert.h>
+#include <errno.h>
+#include <ftw.h>
+#include <stdio.h>
+#include <stdlib.h>
+#include <sys/stat.h>
+#include <semanage/semanage.h>
+
+static char root[] = "/tmp/semanage-ro-store-XXXXXX";
+
+static void make_dir(const char *dir)
+{
+	char path[256];
+
+	snprintf(path, sizeof(path), "%s%s", root, dir);
+	assert(mkdir(path, 0700) == 0 || errno == EEXIST);
+}
+
+static void write_file(const char *file, const char *data, size_t len)
+{
+	char path[256];
+	FILE *fp;
+
+	snprintf(path, sizeof(path), "%s%s", root, file);
+	fp = fopen(path, "w");
+	assert(fp);
+	assert(fwrite(data, 1, len, fp) == len);
+	assert(fclose(fp) == 0);
+}
+
+static void install_policy(const char *policy, const char *file)
+{
+	static char data[65536];
+	FILE *fp = fopen(policy, "r");
+	size_t len;
+
+	assert(fp);
+	len = fread(data, 1, sizeof(data), fp);
+	assert(len > 0 && len < sizeof(data));
+	assert(fclose(fp) == 0);
+	write_file(file, data, len);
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
+/* Ask a new handle for a boolean and a port of the policy. */
+static void check(int in_transaction, int expect_bool, int expect_port)
+{
+	semanage_handle_t *sh = semanage_handle_create();
+	semanage_bool_key_t *bool_key;
+	semanage_port_key_t *port_key;
+	int bool_exists = -1, port_exists = -1;
+
+	assert(sh);
+	semanage_select_store(sh, "store", SEMANAGE_CON_DIRECT);
+	assert(semanage_connect(sh) >= 0);
+	if (in_transaction)
+		assert(semanage_begin_transaction(sh) >= 0);
+
+	assert(semanage_bool_key_create(sh, "first_bool", &bool_key) >= 0);
+	assert(semanage_port_key_create(sh, 80, 80, SEMANAGE_PROTO_TCP,
+					&port_key) >= 0);
+	assert(semanage_bool_exists(sh, bool_key, &bool_exists) >= 0);
+	assert(semanage_port_exists(sh, port_key, &port_exists) >= 0);
+	assert(bool_exists == expect_bool);
+	assert(port_exists == expect_port);
+
+	semanage_bool_key_free(bool_key);
+	semanage_port_key_free(port_key);
+	assert(semanage_disconnect(sh) >= 0);
+	semanage_handle_destroy(sh);
+}
+
+int main(void)
+{
+	const char conf[] = "store-root = /rw\nro-store-root = /ro\n";
+
+	assert(mkdtemp(root));
+	make_dir("/etc");
+	make_dir("/etc/selinux");
+	write_file("/etc/selinux/semanage.conf", conf, sizeof(conf) - 1);
+	assert(semanage_set_root(root) == 0);
+
+	/* Only the read-only store has a policy: it defines the records,
+	 * outside a transaction and in one that was begun on a writable
+	 * store without a policy. */
+	make_dir("/ro");
+	make_dir("/ro/store");
+	make_dir("/ro/store/active");
+	install_policy("test_bool.policy", "/ro/store/active/policy.kern");
+	check(0, 1, 0);
+	check(1, 1, 0);
+	check(0, 1, 0);
+
+	/* A policy in the writable store shadows the read-only one. */
+	make_dir("/rw");
+	make_dir("/rw/store");
+	make_dir("/rw/store/active");
+	install_policy("test_port.policy", "/rw/store/active/policy.kern");
+	check(0, 0, 1);
+	check(1, 0, 1);
+
+	assert(nftw(root, remove_entry, 16, FTW_DEPTH | FTW_PHYS) == 0);
+	printf("Read-only store policy records: 5 cases passed.\n");
+	return 0;
+}
-- 
2.56.1

