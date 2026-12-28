Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.222.179
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798492067;
	b=KCQ5o3XU7K0H2KnnhC1O4PLZqeJP1f1eZ5TLG1ln5rlOe7Qqv/bdL7h7agVoGsOY4Hm4
	 7bpPDaix1gpeBreqsR2pWWcDr0dUoI1QKiYfXaSAEn/F+6NABVjVVE4+nBOs2QRF0mMfq
	 +sOyPp/cnGZv69NcYjOuoTujLRpGDG9jwS7sidZobmcpArwe9EEfD+V8kjVl0JUhic2al
	 Itb90ZHD4jr6V6+MCOdzfJHyMk7ADIgTtwx4pIW6cBrERqIPQxMUz6wBhmjoIeqkynBBY
	 sHSLlici+ryLc87KrLv2sBOlZOgyjJKeB+LPclkSfpd2oPwo+TPoil6lDFaALKSxGHA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798492067;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=bRX/5QkuUlAQX1Q3/s/Sdw/NR/FKEsDlKdUBHjM9Oxk=;
	b=I3C9xLk2B/eMjQAMS40sJ3ASh4MgQuFT2fvVPmpPmoRqKgaXD29D2ha3K5SX1qZCwznt
	 wXwno4M7fmcmueK75s0n4BU1eObcJsXNAl5AzB4F8lnsazaCwPbhEOzclJHrLnK21dtoV
	 MwLgLrldZ4DTLVaZHL8xuFWrQ0bcLh9m6VdD6ozLEhChtmaVng+m8V5karY65WylwcpD4
	 mvz8XsmAfBMy1lbqUIdHUxVui5vRDPv1D3IUsvOBrfcHx+SN8kjkjmWIjJvy6Jxx+E19i
	 ipmRdbRn/sWq3U12Q2jWX3yfrwIsQyl1YHRd8CaEUoAZ/PW7GqhWKXlllJ7q75h9/bw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=qKQpal+6;
	arc=none smtp.remote-ip=209.85.222.179
Received: from mail-qk1-f179.google.com (mail-qk1-f179.google.com [209.85.222.179])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D7B42606A68B
	for <selinux@vger.kernel.org>; Mon, 28 Dec 2026 21:07:46 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D7B42606A68B
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=qKQpal+6
Received: by mail-qk1-f179.google.com with SMTP id af79cd13be357-94caa6bc4d1so767040285a.1
        for <selinux@vger.kernel.org>; Mon, 28 Dec 2026 13:07:46 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798492066; x=1799096866; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=bRX/5QkuUlAQX1Q3/s/Sdw/NR/FKEsDlKdUBHjM9Oxk=;
        b=qKQpal+67u3RyJSw9f3/rq0VuU29Q6/cTtuk4xLpxfsfgjpCvO5AEyNBhP+Q0TMiSJ
         uAQr1BdwEdQAxsHu8sDOWXrIKQp+itqual9rZK582YN8wrgf6kuulWYhpIAMVhHBAiNN
         Zvmf7jdj7H2RXKNSUp16ZvrnOClHj1HXl3Q1Rf4Kp9tLQcff+quGrQ6ZpqBBZbS2auIg
         xrCp7qTX+p3p82XDypkWDYXighXwPsV54Jz61JTxjUQQzkQ4M2Ca/Ri8nYh7L1PrwRJJ
         hX7uxechljFlvfRBSAqcCWi9/Fg0PHi578GpxRxwHTaIUs7CM7FcMq3x81G+WBvJmitI
         qVRA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798492066; x=1799096866;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=bRX/5QkuUlAQX1Q3/s/Sdw/NR/FKEsDlKdUBHjM9Oxk=;
        b=uRKDwo5rULzszrOAOWD7Bve0NRrRq6VehyziY4MWniuGQswlDL/o+5QdOIqu8ZQ27d
         uF/v2jKQgrt7xHLZlAeQxB7PTvsfeYiga+23KzyvgCvbxmWKXDRULCmBcJLZiqWquUpC
         NfSPDpiLmPtEvd5HCL3R+uxUlQR4N2CbEPIEraKyLvr4hr98r5yiQE+rW/QdLFHfR9m+
         ZL01tGwQfLaoBF6GfWOFFEAeto9AnFMG0MVdMTwIihNC7QBuMGZqNiKDosYar83cxyr8
         MX8q9JhLV1pQJq4h8O5tQyFhcvqjir1dNt0pdZdRxaOrbSXS9xmxxAmeQaXuET/3tzHc
         +evA==
X-Gm-Message-State: AB4q+uGSgCHSI3V8K1kRDx7gX9ewwzdGkcj2Ux7lsbz/hGa3MQT9uWiO
	xX4GRUuMB5irkxO/4G0C8CZYHoPAKaHXJaVN7hu8/BRn7minKciV++feop73TsA4
X-Gm-Gg: AZFdTZdmTTsDNRg8eq1wmrutSXu4B7n9C8G6lcSNdvBwN5MEVR64Wp52AijoyKYlNhY
	scg2c/F6xGaBgBYgS/q0RIe/KITVwXz0KFHLMzII6OamnCaewdrLdzJi/oIf4WBZ32Wcwc6BwNk
	t6DlL/OG9hPUvSPT/oBama9629K+57XJvIIoZZx0X6Wn6e7q7GYvB801LG89lvxycI5XsQtB2Ym
	+MMHRmqFr/r/8+swhxwzX7vvCU/Ndh8idMYhpyaHexexorCNecCgnSOOUmDXjRwKr30bzmH+qaB
	NgRpyYghH0k1osBp8LygNURckggLmMpqWINNWC/+FsBTucxz/i87mzQmiL3pTlosJ4B6Ah9OwDx
	H0BClFCjWdtuau9qq1b/Dbh9X5upeg78SVg0tgd7syfSU2JiggHtwgt1X923+Rm7w4DJi803tKQ
	z4sjQAPGvXA072XkRWEzzvgK91NNRLzwxw5nASL/DLa6LVfangbhzxMohLW44K1SdyJhhYME+Ij
	NpS4yKwYXaYsv0FGgaHNDQzDSjF2A+D1SxRzP/VtdsHRh3BY/uqFyFrnmsKjRAHCCIxD4cW0ORM
	YP3i4+e8ytGUWoVjr0Tg1zr/xp+Jk9M2iGkdMh6ItYRKGrPqRfDIcUXjr4He9WmtipSBShBq1me
	KgpXfJJ63l8TuBtl5a/YJvB188SZErDdkkbjazumx0m3LXD+zUH4OcRz/l7GjK+L7gW7oRxknEm
	9b8mms3HEPPwH1JOIccs39+uZ5c1PDemtt5jPs7bKpC3dx2jMoHDTR8hovKk5NLysQ03FE
X-Received: by 2002:a05:620a:3720:b0:95f:2249:9e7d with SMTP id af79cd13be357-95f22499f12mr1601944585a.24.1798492065470;
        Mon, 28 Dec 2026 13:07:45 -0800 (PST)
Received: from fedora (ec2-52-70-167-183.compute-1.amazonaws.com. [52.70.167.183])
        by smtp.gmail.com with ESMTPSA id af79cd13be357-951df9f7de6sm2206175685a.26.2026.12.28.13.07.44
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 28 Dec 2026 13:07:45 -0800 (PST)
From: Stephen Smalley <stephen.smalley.work@gmail.com>
To: selinux@vger.kernel.org
Cc: plautrba@redhat.com,
	omosnacek@gmail.com,
	jason@perfinion.com,
	jwcart2@gmail.com,
	cathy.hu@suse.com,
	Stephen Smalley <stephen.smalley.work@gmail.com>
Subject: [PATCH 060/423] libselinux: let a <<none>> entry count in the digest of a directory
Date: Mon, 28 Dec 2026 16:00:11 -0500
Message-ID: <20261228210648.3758819-60-stephen.smalley.work@gmail.com>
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

"restorecon -D" and "setfiles -D" skip a directory tree whose stored
digest (security.sehash) matches the file context entries that apply
to it.  A change to a <<none>> entry is not noticed.  With

    /data(/.*)?      system_u:object_r:data_t:s0
    /data/cache/.*   <<none>>

"setfiles -D" stores a digest on /data.  When the second line is then
removed, the next run says

    Skipping restorecon on directory(/data)

and the files in /data/cache keep their labels, although a lookup now
gives them data_t.  A run without -D, or with -I, relabels them.

The digest is made from the list of all entries that partially match
the directory.  lookup_check_node() leaves the <<none>> entries out of
a partial match and all_node_specs() leaves them out always.  That is
what selabel_partial_match() wants, which asks whether anything below
gets a label.  For the digest it is wrong: a <<none>> entry takes the
place of a less specific entry, so it changes the result of lookups
like any other entry.

Return the <<none>> entries when all entries are asked for, which
only the digest and the two selabel_file fuzzers do.  The digest
includes them.  When nothing but <<none>> entries match, there is
still no digest, as before.  The checks of the fuzzers on the list are
adapted.

A directory whose stored digest was made without a <<none>> entry that
applies to it is relabeled once.

Directories of one or two path components were skipped in this way
since 92306daf5219 ("libselinux: rework selabel_file(5) database"),
where the digest missed all entries of child nodes; deeper ones since
the commit below, which added those entries without the <<none>>
ones.

Reference: ANT-2026-MWXRR1GT
Fixes: 33930961bad4 ("libselinux: correctly find partial matches")
Signed-off-by: Stephen Smalley <stephen.smalley.work@gmail.com>
---
 .../fuzz/selabel_file_compiled-fuzzer.c       |   3 +-
 libselinux/fuzz/selabel_file_text-fuzzer.c    |   7 +-
 libselinux/src/label_file.c                   |  33 +-
 libselinux/tests/.gitignore                   |   1 +
 libselinux/tests/Makefile                     |   6 +
 libselinux/tests/test_digest_none.c           | 289 ++++++++++++++++++
 6 files changed, 328 insertions(+), 11 deletions(-)
 create mode 100644 libselinux/tests/test_digest_none.c

diff --git a/libselinux/fuzz/selabel_file_compiled-fuzzer.c b/libselinux/fuzz/selabel_file_compiled-fuzzer.c
index ea9c10c6f931..b807b0b40772 100644
--- a/libselinux/fuzz/selabel_file_compiled-fuzzer.c
+++ b/libselinux/fuzz/selabel_file_compiled-fuzzer.c
@@ -275,7 +275,8 @@ int LLVMFuzzerTestOneInput(const uint8_t *data, size_t size)
 		assert(res->regex_str[0] != '\0');
 		assert(res->lr->ctx_raw);
 		assert(res->lr->ctx_raw[0] != '\0');
-		assert(strcmp(res->lr->ctx_raw, "<<none>>") != 0);
+		/* <<none>> is only returned for find_all */
+		assert(find_all || strcmp(res->lr->ctx_raw, "<<none>>") != 0);
 		assert(!res->lr->ctx_trans);
 		assert(res->lr->validated);
 		assert(res->prefix_len <= strlen(res->regex_str));
diff --git a/libselinux/fuzz/selabel_file_text-fuzzer.c b/libselinux/fuzz/selabel_file_text-fuzzer.c
index 3c86b37e914f..7285db7b585e 100644
--- a/libselinux/fuzz/selabel_file_text-fuzzer.c
+++ b/libselinux/fuzz/selabel_file_text-fuzzer.c
@@ -236,9 +236,12 @@ int LLVMFuzzerTestOneInput(const uint8_t *data, size_t size)
 		assert(res->regex_str[0] != '\0');
 		assert(res->lr->ctx_raw);
 		assert(res->lr->ctx_raw[0] != '\0');
-		assert(strcmp(res->lr->ctx_raw, "<<none>>") != 0);
+		if (strcmp(res->lr->ctx_raw, "<<none>>") == 0)
+			/* only returned for find_all, and never validated */
+			assert(find_all);
+		else
+			assert(res->lr->validated);
 		assert(!res->lr->ctx_trans);
-		assert(res->lr->validated);
 		assert(res->prefix_len <= strlen(res->regex_str));
 	}
 
diff --git a/libselinux/src/label_file.c b/libselinux/src/label_file.c
index a7d227da516d..d5708532fd6d 100644
--- a/libselinux/src/label_file.c
+++ b/libselinux/src/label_file.c
@@ -2193,7 +2193,8 @@ FUZZ_EXTERN void free_lookup_result(struct lookup_result *result)
  * all_node_specs() - Return all definitions in the given node and all transitive children.
  * @node:      The top level node to return all definitions for.
  * @file_kind: The kind of the file to look up (translated from file type into LABEL_FILE_KIND_*).
- * @find_all:  Whether return all file context definitions or just any.
+ * @find_all:  Whether return all file context definitions, including <<none>> ones, or just any
+ *             that assigns a context.
  * @buf:       A pre-allocated buffer for a potential result to avoid allocating it on the heap or
  *             NULL. Mutual exclusive with @find_all.
  *
@@ -2219,7 +2220,7 @@ static struct lookup_result *all_node_specs(struct spec_node *node,
 		    lspec->file_kind != file_kind)
 			continue;
 
-		if (strcmp(lspec->lr.ctx_raw, "<<none>>") == 0)
+		if (!find_all && strcmp(lspec->lr.ctx_raw, "<<none>>") == 0)
 			continue;
 
 		if (likely(!find_all && buf)) {
@@ -2255,7 +2256,7 @@ static struct lookup_result *all_node_specs(struct spec_node *node,
 		    file_kind != rspec->file_kind)
 			continue;
 
-		if (strcmp(rspec->lr.ctx_raw, "<<none>>") == 0)
+		if (!find_all && strcmp(rspec->lr.ctx_raw, "<<none>>") == 0)
 			continue;
 
 		if (likely(!find_all && buf)) {
@@ -2322,7 +2323,8 @@ fail:
  * @key:       The absolute file path to look up.
  * @file_kind: The kind of the file to look up (translated from file type into LABEL_FILE_KIND_*).
  * @partial:   Whether to partially match the given file path or completely.
- * @find_all:  Whether to find all file context definitions or just the most specific.
+ * @find_all:  Whether to find all file context definitions, including <<none>> ones, or just
+ *             the most specific.
  * @jit:       Whether to enable JIT compilation of regexes.
  * @buf:       A pre-allocated buffer for a potential result to avoid allocating it on the heap or
  *             NULL. Mutual exclusive with @find_all.
@@ -2370,7 +2372,8 @@ static struct lookup_result *lookup_check_node(struct spec_node *node,
 #error "Please use a compiler that supports __atomic builtins"
 #endif
 
-						if (strcmp(lspec->lr.ctx_raw,
+						if (!find_all &&
+						    strcmp(lspec->lr.ctx_raw,
 							   "<<none>>") == 0) {
 							errno = ENOENT;
 							if (partial) {
@@ -2462,8 +2465,8 @@ static struct lookup_result *lookup_check_node(struct spec_node *node,
 #endif
 				}
 
-				if (strcmp(rspec->lr.ctx_raw, "<<none>>") ==
-				    0) {
+				if (!find_all && strcmp(rspec->lr.ctx_raw,
+							"<<none>>") == 0) {
 					errno = ENOENT;
 					if (partial)
 						continue;
@@ -2851,6 +2854,11 @@ static bool hash_all_partial_matches(struct selabel_handle *rec,
 		return false;
 	}
 
+	/*
+	 * <<none>> entries override less specific ones, so they are part of
+	 * the digest, but on their own they do not label anything.
+	 */
+	bool any_context = false;
 	Sha1Context context;
 	Sha1Initialise(&context);
 
@@ -2859,16 +2867,25 @@ static bool hash_all_partial_matches(struct selabel_handle *rec,
 		uint8_t file_kind = m->file_kind;
 		const char *ctx_raw = m->lr->ctx_raw;
 
+		if (strcmp(ctx_raw, "<<none>>") != 0)
+			any_context = true;
+
 		Sha1Update(&context, regex_str, strlen(regex_str) + 1);
 		Sha1Update(&context, &file_kind, sizeof(file_kind));
 		Sha1Update(&context, ctx_raw, strlen(ctx_raw) + 1);
 	}
 
+	free_lookup_result(matches);
+
+	if (!any_context) {
+		errno = ENOENT;
+		return false;
+	}
+
 	SHA1_HASH sha1_hash;
 	Sha1Finalise(&context, &sha1_hash);
 	memcpy(digest, sha1_hash.bytes, SHA1_HASH_SIZE);
 
-	free_lookup_result(matches);
 	return true;
 }
 
diff --git a/libselinux/tests/.gitignore b/libselinux/tests/.gitignore
index 4820fa144ab4..4cfd89f9247d 100644
--- a/libselinux/tests/.gitignore
+++ b/libselinux/tests/.gitignore
@@ -37,3 +37,4 @@ test-restorecon-digest
 /test-default-lookup-error
 /test-restorecon-openat2
 /test-mutex-init-missing
+/test-digest-none
diff --git a/libselinux/tests/Makefile b/libselinux/tests/Makefile
index 8df01086e5d4..89e8802e4e64 100644
--- a/libselinux/tests/Makefile
+++ b/libselinux/tests/Makefile
@@ -67,6 +67,7 @@ test: test-restorecon-digest test-restorecon-errors test-restorecon-errno test-r
 	./test-default-lookup-error ../utils/sefcontext_compile
 	./test-restorecon-openat2
 	./test-mutex-init-missing
+	./test-digest-none
 
 clean:
 	rm -f test-context-level
@@ -97,6 +98,7 @@ clean:
 	rm -f test-label-read-error
 	rm -f test-restorecon-openat2
 	rm -f test-mutex-init-missing
+	rm -f test-digest-none
 
 test-restorecon-exclude: test_restorecon_exclude.c ../src/libselinux.a
 	$(CC) $(CPPFLAGS) $(CFLAGS) $(LDFLAGS) -o $@ $^ $(addprefix -Wl$(COMMA)--wrap=,$(EXCLUDE_WRAPS)) $(PCRE_LDLIBS) -ldl -pthread
@@ -208,3 +210,7 @@ test-restorecon-openat2: test_restorecon_openat2.c ../src/libselinux.a
 
 test-mutex-init-missing: test_mutex_init_missing.c ../src/libselinux.a
 	$(CC) $(CPPFLAGS) $(CFLAGS) $(LDFLAGS) -o $@ $^ -Wl,--wrap=malloc,--wrap=pthread_mutex_init,--wrap=pthread_mutex_lock,--wrap=security_getenforce,--wrap=selinux_status_open,--wrap=selinux_status_close,--wrap=getfilecon_raw,--wrap=lgetfilecon_raw $(PCRE_LDLIBS) -ldl -pthread
+
+test: test-digest-none
+test-digest-none: test_digest_none.c ../src/libselinux.a
+	$(CC) $(CPPFLAGS) $(CFLAGS) $(LDFLAGS) -o $@ $^ -Wl,--wrap=getfilecon_raw,--wrap=setfilecon_raw,--wrap=getxattr,--wrap=fsetxattr,--wrap=fremovexattr,--wrap=fstatfs,--wrap=fstatfs64 $(PCRE_LDLIBS) -ldl -pthread
diff --git a/libselinux/tests/test_digest_none.c b/libselinux/tests/test_digest_none.c
new file mode 100644
index 000000000000..2f7282e158f1
--- /dev/null
+++ b/libselinux/tests/test_digest_none.c
@@ -0,0 +1,289 @@
+/* SPDX-License-Identifier: CC0-1.0 */
+#define _GNU_SOURCE
+#undef NDEBUG
+#include <assert.h>
+#include <errno.h>
+#include <fcntl.h>
+#include <stdarg.h>
+#include <stdint.h>
+#include <stdio.h>
+#include <stdlib.h>
+#include <string.h>
+#include <sys/stat.h>
+#include <sys/vfs.h>
+#include <unistd.h>
+#include <selinux/label.h>
+#include <selinux/restorecon.h>
+#include <selinux/selinux.h>
+
+#define BASE "/srv(/.*)? system_u:object_r:srv_t:s0\n"
+#define NONE "<<none>>"
+#define TMP "system_u:object_r:tmp_t:s0"
+
+static struct entry {
+	ino_t ino;
+	int present;
+	unsigned char hash[20];
+} entries[16];
+static unsigned nentries, attempts;
+static ino_t target;
+static char last_context[128];
+
+int __wrap_fstatfs(int fd, struct statfs *buf);
+int __wrap_fstatfs64(int fd, struct statfs64 *buf);
+int __wrap_getfilecon_raw(const char *path, char **context);
+int __wrap_setfilecon_raw(const char *path, const char *context);
+ssize_t __wrap_getxattr(const char *path, const char *name, void *value,
+			size_t size);
+int __wrap_fsetxattr(int fd, const char *name, const void *value, size_t size,
+		     int flags);
+int __wrap_fremovexattr(int fd, const char *name);
+
+/* Directory digests are not used on tmpfs, where the test tree may live. */
+int __real_fstatfs(int fd, struct statfs *buf);
+int __wrap_fstatfs(int fd, struct statfs *buf)
+{
+	int rc = __real_fstatfs(fd, buf);
+	if (!rc)
+		buf->f_type = 0xef53;
+	return rc;
+}
+int __real_fstatfs64(int fd, struct statfs64 *buf);
+int __wrap_fstatfs64(int fd, struct statfs64 *buf)
+{
+	int rc = __real_fstatfs64(fd, buf);
+	if (!rc)
+		buf->f_type = 0xef53;
+	return rc;
+}
+int __wrap_getfilecon_raw(const char *path, char **context)
+{
+	(void)path;
+	*context = NULL;
+	errno = ENODATA;
+	return -1;
+}
+int __wrap_setfilecon_raw(const char *path, const char *context)
+{
+	struct stat sb;
+	assert(stat(path, &sb) == 0);
+	if (sb.st_ino == target) {
+		attempts++;
+		assert(strlen(context) < sizeof(last_context));
+		strcpy(last_context, context);
+	}
+	return 0;
+}
+ssize_t __wrap_getxattr(const char *path, const char *name, void *value,
+			size_t size)
+{
+	struct stat sb;
+	assert(!strcmp(name, "security.sehash") && size >= 20);
+	assert(stat(path, &sb) == 0);
+	for (unsigned i = 0; i < nentries; i++) {
+		if (entries[i].ino == sb.st_ino && entries[i].present) {
+			memcpy(value, entries[i].hash, 20);
+			return 20;
+		}
+	}
+	errno = ENODATA;
+	return -1;
+}
+int __wrap_fremovexattr(int fd, const char *name)
+{
+	struct stat sb;
+	assert(!strcmp(name, "security.sehash"));
+	assert(fstat(fd, &sb) == 0);
+	for (unsigned i = 0; i < nentries; i++) {
+		if (entries[i].ino == sb.st_ino && entries[i].present) {
+			entries[i].present = 0;
+			return 0;
+		}
+	}
+	errno = ENODATA;
+	return -1;
+}
+int __wrap_fsetxattr(int fd, const char *name, const void *value, size_t size,
+		     int flags)
+{
+	struct stat sb;
+	unsigned i;
+	(void)flags;
+	assert(!strcmp(name, "security.sehash") && size == 20);
+	assert(fstat(fd, &sb) == 0);
+	for (i = 0; i < nentries && entries[i].ino != sb.st_ino; i++) {
+	}
+	if (i == nentries) {
+		assert(nentries < 16);
+		entries[nentries++].ino = sb.st_ino;
+	}
+	memcpy(entries[i].hash, value, 20);
+	entries[i].present = 1;
+	return 0;
+}
+
+static struct selabel_handle *open_rules(const char *fc, const char *fmt, ...)
+	__attribute__((format(printf, 2, 3)));
+
+static struct selabel_handle *open_rules(const char *fc, const char *fmt, ...)
+{
+	struct selinux_opt opts[] = { { SELABEL_OPT_PATH, fc },
+				      { SELABEL_OPT_BASEONLY, "1" },
+				      { SELABEL_OPT_DIGEST, "1" } };
+	va_list ap;
+	FILE *fp = fopen(fc, "we");
+	assert(fp);
+	va_start(ap, fmt);
+	assert(vfprintf(fp, fmt, ap) >= 0);
+	va_end(ap);
+	assert(fclose(fp) == 0);
+	struct selabel_handle *h = selabel_open(SELABEL_CTX_FILE, opts, 3);
+	assert(h);
+	return h;
+}
+
+/*
+ * Checks the lookup of the regular file @file, which must give a context with
+ * @type or fail with ENOENT if @type is NULL, and returns in @digest the one
+ * of @dir.
+ */
+static void probe(struct selabel_handle *h, const char *dir, const char *file,
+		  const char *type, uint8_t digest[20])
+{
+	char *context = NULL;
+
+	errno = 0;
+	if (type) {
+		assert(selabel_lookup_raw(h, &context, file, S_IFREG) == 0);
+		assert(strstr(context, type));
+		freecon(context);
+	} else {
+		assert(selabel_lookup_raw(h, &context, file, S_IFREG) < 0);
+		assert(errno == ENOENT && !context);
+	}
+	assert(selabel_partial_match(h, dir));
+	assert(selabel_hash_all_partial_matches(h, dir, digest));
+	selabel_close(h);
+}
+
+/*
+ * A <<none>> entry changes what lookups at and below a directory return, and
+ * so has to change the digest of that directory like any other entry.
+ */
+static unsigned check_hashes(const char *fc)
+{
+	static const struct {
+		const char *none; /* what the <<none>> entry is for */
+		const char *file; /* a file it applies to */
+		const char *dir; /* the directory to get the digest of */
+	} tests[] = {
+		/* literal and regex entries in nodes below the directory's */
+		{ "/srv/tmp/f", "/srv/tmp/f", "/srv" },
+		{ "/srv/tmp/f", "/srv/tmp/f", "/srv/tmp" },
+		{ "/srv/tmp/.*", "/srv/tmp/f", "/srv" },
+		{ "/srv/tmp/.*", "/srv/tmp/f", "/srv/t" },
+		/* the same in the directory's own node and in a parent node */
+		{ "/srv/tmp/a", "/srv/tmp/a", "/srv/tmp/a" },
+		{ "/srv/tmp/.*", "/srv/tmp/a/f", "/srv/tmp/a" },
+		{ "/srv/t[a-z]+/.*", "/srv/tmp/a/f", "/srv/tmp" },
+		{ "/srv/t[a-z]+/.*", "/srv/tmp/a/f", "/srv/tmp/a" },
+	};
+	unsigned cases = 0;
+
+	for (unsigned t = 0; t < sizeof(tests) / sizeof(tests[0]); t++) {
+		const char *none = tests[t].none, *file = tests[t].file;
+		const char *dir = tests[t].dir;
+		uint8_t plain[20], excluded[20], other[20], labeled[20],
+			typed[20], sentinel[20];
+		struct selabel_handle *h;
+
+		probe(open_rules(fc, BASE), dir, file, ":srv_t:", plain);
+		probe(open_rules(fc, BASE "%s " NONE "\n", none), dir, file,
+		      NULL, excluded);
+		probe(open_rules(fc, BASE "%s " NONE "\n/opt/.* " NONE "\n",
+				 none),
+		      dir, file, NULL, other);
+		probe(open_rules(fc, BASE "%s " TMP "\n", none), dir, file,
+		      ":tmp_t:", labeled);
+		probe(open_rules(fc, BASE "%s -b " NONE "\n", none), dir, file,
+		      ":srv_t:", typed);
+
+		/* adding, removing, replacing or narrowing the entry shows */
+		assert(memcmp(excluded, plain, 20) != 0);
+		assert(memcmp(excluded, labeled, 20) != 0);
+		assert(memcmp(excluded, typed, 20) != 0);
+		assert(memcmp(typed, plain, 20) != 0);
+		/* a <<none>> entry for another directory does not */
+		assert(memcmp(excluded, other, 20) == 0);
+
+		/* <<none>> entries alone label nothing: there is no digest */
+		h = open_rules(fc, "%s " NONE "\n/srv/t.* -b " NONE "\n", none);
+		memset(sentinel, 0xa5, 20);
+		memcpy(other, sentinel, 20);
+		errno = 0;
+		assert(!selabel_hash_all_partial_matches(h, dir, other));
+		assert(errno == ENOENT && !memcmp(other, sentinel, 20));
+		assert(!selabel_partial_match(h, dir));
+		selabel_close(h);
+		cases++;
+	}
+
+	return cases;
+}
+
+/*
+ * A directory that was relabeled while an entry below it was <<none>> must
+ * not be skipped because of its digest once that entry is gone.
+ */
+static void check_restorecon(const char *tmp, const char *fc)
+{
+	char root[128], cache[128], report[128];
+	unsigned flags = SELINUX_RESTORECON_RECURSE |
+			 SELINUX_RESTORECON_IGNORE_MOUNTS |
+			 SELINUX_RESTORECON_SET_SPECFILE_CTX;
+	struct selabel_handle *h;
+	struct stat sb;
+
+	snprintf(root, sizeof(root), "%s/data", tmp);
+	snprintf(cache, sizeof(cache), "%s/data/cache", tmp);
+	snprintf(report, sizeof(report), "%s/data/cache/report", tmp);
+	assert(mkdir(root, 0700) == 0 && mkdir(cache, 0700) == 0);
+	int fd = open(report, O_CREAT | O_EXCL | O_WRONLY, 0600);
+	assert(fd >= 0 && close(fd) == 0);
+	assert(stat(report, &sb) == 0);
+	target = sb.st_ino;
+
+	h = open_rules(fc,
+		       "%s/data(/.*)? system_u:object_r:data_t:s0\n"
+		       "%s/data/cache/.* " NONE "\n",
+		       tmp, tmp);
+	selinux_restorecon_set_sehandle(h);
+	assert(selinux_restorecon(root, flags) == 0);
+	assert(attempts == 0 && nentries == 2);
+	selinux_restorecon_set_sehandle(NULL);
+
+	h = open_rules(fc, "%s/data(/.*)? system_u:object_r:data_t:s0\n", tmp);
+	selinux_restorecon_set_sehandle(h);
+	assert(selinux_restorecon(root, flags) == 0);
+	assert(attempts == 1 && strstr(last_context, ":data_t:"));
+	/* unchanged entries still let the next run skip the tree */
+	assert(selinux_restorecon(root, flags) == 0);
+	assert(attempts == 1 && nentries == 2);
+	selinux_restorecon_set_sehandle(NULL);
+
+	assert(unlink(report) == 0 && rmdir(cache) == 0 && rmdir(root) == 0);
+}
+
+int main(void)
+{
+	char tmp[] = "/tmp/selinux-digest-none-XXXXXX", fc[64];
+	unsigned cases;
+
+	assert(mkdtemp(tmp));
+	snprintf(fc, sizeof(fc), "%s/file_contexts", tmp);
+	cases = check_hashes(fc);
+	check_restorecon(tmp, fc);
+	assert(unlink(fc) == 0 && rmdir(tmp) == 0);
+	printf("digest-none: %u scenarios passed\n", cases + 1);
+	return 0;
+}
-- 
2.56.1

