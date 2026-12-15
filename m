Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.160.169
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797365421;
	b=qvkaQmE8NhLtH8zvV/52lUJtDVsL1wQOWdgpEjeYBj+2y1DO+b5Gv/yF4Q12TbfLVlQ6
	 5FNwaBoZE8AXxHZVulwNf6+sdJjL48b1PaxGZZCWFT4pcI1puJsoLdzlSLV0XxjTsfLfy
	 QPOE8/CleLS234Prl/phlHTxf4JobA9M+vhfk1Hd6hhXUlBEnsNHZ69NtMVekBR23/9fs
	 BnE0v13fBGZhKtdbgjQSNgmW7gvEX8ErLsdOSsFNclRRgXgejlQeFNCxgXUBErqz644F0
	 //LCZejEkK/tc6vsknjsq6LyZ+1+zlsr/3c8hSN2pefqoOW71sF2/Dt8CwfKuwIopBQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797365421;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=5zrPdSTdNpCdw51m/XkE1oEdw/m0B5HKa1qSj2MVJvo=;
	b=CXPrFV0Bsu7ISAH3IeppkHYsBngeT8Dj4VviEdboFiDvPiae0rB5YMSd8ic5qPtmxByh
	 SQnXapGK9+eDSjsQYsPrSS9JDZtHbRRg7Q45a5vN7EerlFAN8KvMP9APNDH29u+Ch21SA
	 4pEXLZR9jYhIWxn4SdcMK9ib/BEm2VI1z4nEt4koLqCOcFAyszOSP2JmVpD2KHRpcgFLd
	 3jBltynp6yjFSarNBi+Djw458+FdlYsj6LwClgejKE9ddnxEZKyp7P61oPeuINV55C6pQ
	 oIoXfzoKZzIfwhqKS4CGSI0Raag+qpwZxLbsgGh6pc21re/SgY/AsnhtcxcCAk6haLQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=yh61U7po;
	arc=none smtp.remote-ip=209.85.160.169
Received: from mail-qt1-f169.google.com (mail-qt1-f169.google.com [209.85.160.169])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B367B606A31F
	for <selinux@vger.kernel.org>; Tue, 15 Dec 2026 20:10:20 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B367B606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=yh61U7po
Received: by mail-qt1-f169.google.com with SMTP id d75a77b69052e-5361e313e63so10853331cf.3
        for <selinux@vger.kernel.org>; Tue, 15 Dec 2026 12:10:20 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797365420; x=1797970220; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=5zrPdSTdNpCdw51m/XkE1oEdw/m0B5HKa1qSj2MVJvo=;
        b=yh61U7po5M9VRM100RK7WwnrfDPMKbdNBh5BVSrwgA8oJc7BL8XwT6QATirMlrhyao
         Z5npf6muou9gPFDpBH144yOhUixPkjCkIHMaAP0AwC7b1tVdjDMUQ8XB7t9RMU8ytOBw
         sujfTflyeLV4ikd56UI8sllx2Bw2ZrL5D3ms3/Lfed/DzKun2KJ90Og2HukpwSWQrpGi
         2GkN+qeG83t/IX+VSoWcgLlSaN5mlAPBBQlAIJJg0BeHPqU9jP987od6MOCtYNjvSKWd
         waLDrdc/hatoWudvQYlOQ7U6J6gJ5FtGtfoTRkLYJdzGsjGu9le7FM6uvbztB5qgSDCo
         T61g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797365420; x=1797970220;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=5zrPdSTdNpCdw51m/XkE1oEdw/m0B5HKa1qSj2MVJvo=;
        b=HFjjkXeK7VPpNV3GlS4uO1wtqUPvqi4WiTBTUwvThrftuVNvo7v6903Qp3XIR3j7Km
         ZxroWR0x7/NqgoYJpVNkjUoj6mENmWuI1hz3nzmgMa7J9BvAZR1lEUf7TFAuhZSKS0tm
         oURQXzPkcGc1BjzkLbe9i+u9BoxdP/BbBxT/+uAhNXkbvog9B0GuXn9d4ckJeS+eLfjK
         wqlGw4mJ8oigwg6bniUsbOfvVZkij/I1ec3+0sTzSEVytiz8He8JKLS1zpVyDUC3IBx9
         HTbJC2XUJeQOSFib8wiy8AyjcFap/p+TEV19hxsxGVcKH7mIe84b8oOEpa4UM4DTa24r
         0B+Q==
X-Gm-Message-State: AB4q+uGoOm58wtEyH4QwsbQPZYHYvvDZXn4r6IeNm6r2e981ehzDHhFm
	5RA3FqIMTLHX4HkW0X9CzZuNo8fW4OMt5ODFU/U6gklsV348ITSDEYW+Pl25Pygu
X-Gm-Gg: AZFdTZem50i2NhVMn25FxVREoF1nce+CtcST54f+APKCcaAZPv2dkSLfo461Mb0js26
	TRUfV9VJ0N3dcjZwbkyzocROPJnlxQ4VQQUIRzt+gy7mUcQ/oK6vwsmGNZFzldYzbBJIcDhgqta
	xxxNvtHqwylwK3GQNx/G1Z9fw8fh3bQisJT+0LGs7+UBV194neq/NsUK43N9Dbe2OAqvZ3kwsfP
	sqyxHpzaVblLIw/dk5cOeIXtRcUBhSdMrVfiOn60PLmwY7GBj54/dXqqtyfey4vn2HrdscUfIvO
	ISs0+uAKvGqQWbnWcBUpcQ5U2GDouz+ocDgtxltDXcrtK64O6MuxmYBO0Dbm7Cgkp5hYfnVbaSr
	BQlFjcELApnkjXStrAJf/fyc1AIEfHrSvSemGoRyBQ5Hs8TDvyf2kulQsxSDFLVLd/PUG0lf1H3
	ik6TSVp6kgez3smHIQcLpHDLneCq3pB7w+G53ieg+S0O9QM8rVFV53UEfnhAC+Pqv3Pyc6Ma/Fv
	tsceIjDIjFZNMS2hAIyWy5iFZwj7XiIlLe7Nmx49BkkmEb3jM2+YR/a6Q1BzylP0WjOstu83Vi1
	ZYT1LOP8VOnq3ZxkSiQddMI95097GesawpaA9/FntRPiSJsbq3zY1bC5nUvMBEvL5pQAHR9FhiO
	1VYB9wY/DzVzmTtHEJ8YXdRXTa3cnGeNOYnufNP3lnHGPJMtdhHM1Ro2iECIDgaRCpB8Lua//gl
	UfUTOz1tRyPr9PAS76BbaXRTA8CvpNZ+XT389xftMUV5XAQbZGZzXMQ0k3JW1X0U3Cl7of
X-Received: by 2002:a05:620a:1713:b0:94c:8fef:6d5b with SMTP id af79cd13be357-94d48a87f22mr48756685a.36.1797365419624;
        Tue, 15 Dec 2026 12:10:19 -0800 (PST)
Received: from fedora (ec2-52-70-167-183.compute-1.amazonaws.com. [52.70.167.183])
        by smtp.gmail.com with ESMTPSA id af79cd13be357-94d3f26c51csm23112685a.36.2026.12.15.12.10.19
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 12:10:19 -0800 (PST)
From: Stephen Smalley <stephen.smalley.work@gmail.com>
To: selinux@vger.kernel.org
Cc: plautrba@redhat.com,
	omosnacek@gmail.com,
	jason@perfinion.com,
	jwcart2@gmail.com,
	cathy.hu@suse.com,
	Stephen Smalley <stephen.smalley.work@gmail.com>
Subject: [PATCH v3 40/42] libselinux: let a later entry override a matching <<none>> regex
Date: Tue, 15 Dec 2026 15:09:35 -0500
Message-ID: <20261215200938.397364-40-stephen.smalley.work@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261215200938.397364-1-stephen.smalley.work@gmail.com>
References: <20261215200938.397364-1-stephen.smalley.work@gmail.com>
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

The last matching file-context entry wins, and lookup_check_node()
keeps that rule across the spec tree: it walks from the deepest node up
to the root, keeps a regex match from a child node, and lets a later
(inputno, lineno) entry of a parent node replace it. A matching
<<none>> regex entry instead fails the lookup with ENOENT at once, so
the parent nodes are never searched. With

    /mnt/[^/]*/.*   <<none>>                              (file_contexts)
    /mnt(/.*)?      system_u:object_r:samba_share_t:s0    (file_contexts.local)

the first entry is stored in the "mnt" node and the second in the root
node, and selabel_lookup() of /mnt/share/report.txt fails with ENOENT
instead of returning samba_share_t. restorecon and setfiles then leave
the file alone. 3.7 and earlier return samba_share_t.

For a single lookup, keep a <<none>> regex match as the match so far
like any other, and fail with ENOENT only if it is still the last
matching entry after the walk. Partial lookups, the lookups that
collect all matches, and literal entries are unchanged.

Add test_none_precedence to "make -C libselinux test". It checks text
and compiled file contexts, entries in one file and in .local, three
nested nodes, and selabel_lookup() as well as
selabel_lookup_best_match().

Reference: ANT-2026-Y6FX2W9V
Fixes: 92306daf5219 ("libselinux: rework selabel_file(5) database")
Signed-off-by: Stephen Smalley <stephen.smalley.work@gmail.com>
---
 libselinux/src/label_file.c             |  17 ++-
 libselinux/tests/.gitignore             |   1 +
 libselinux/tests/Makefile               |   7 +-
 libselinux/tests/test_none_precedence.c | 142 ++++++++++++++++++++++++
 4 files changed, 164 insertions(+), 3 deletions(-)
 create mode 100644 libselinux/tests/test_none_precedence.c

diff --git a/libselinux/src/label_file.c b/libselinux/src/label_file.c
index ab4926891f37..066e04c3b244 100644
--- a/libselinux/src/label_file.c
+++ b/libselinux/src/label_file.c
@@ -2395,7 +2395,13 @@ static struct lookup_result *lookup_check_node(struct spec_node *node,
 					if (partial)
 						continue;
 
-					goto fail;
+					/*
+					 * A single lookup keeps it as the
+					 * match so far: a later entry in a
+					 * parent node still overrides it.
+					 */
+					if (find_all)
+						goto fail;
 				}
 
 				if (child_regex_match) {
@@ -2444,8 +2450,15 @@ parent_node:
 		continue;
 	}
 
-	if (child_regex_match)
+	if (child_regex_match) {
+		/* <<none>> is the last matching entry */
+		if (strcmp(child_regex_match->lr->ctx_raw, "<<none>>") == 0) {
+			errno = ENOENT;
+			goto fail;
+		}
+
 		return child_regex_match;
+	}
 
 	if (!result)
 		errno = ENOENT;
diff --git a/libselinux/tests/.gitignore b/libselinux/tests/.gitignore
index 459d9564f2bc..043ba9ad2476 100644
--- a/libselinux/tests/.gitignore
+++ b/libselinux/tests/.gitignore
@@ -30,3 +30,4 @@ test-restorecon-digest
 /test-restorecon-customizable
 /test-customizable-load
 /test-seuser-group-lookup
+/test-none-precedence
diff --git a/libselinux/tests/Makefile b/libselinux/tests/Makefile
index 52b91c4df14d..3428e3e6b9bd 100644
--- a/libselinux/tests/Makefile
+++ b/libselinux/tests/Makefile
@@ -26,7 +26,7 @@ test: test-context-level
 test-context-level: test_context_level.c ../src/libselinux.a
 	$(CC) $(CPPFLAGS) $(CFLAGS) $(LDFLAGS) -o $@ $^ -Wl,--wrap=getcon,--wrap=security_check_context,--wrap=context_new,--wrap=context_range_set,--wrap=context_to_str $(PCRE_LDLIBS) -ldl -pthread
 
-test: test-restorecon-digest test-restorecon-errors test-restorecon-errno test-restorecon-exclude test-restorecon-xdev test-label-init-oom test-label-merge test-substitution-hash test-substitution-restorecon test-readable-fallback test-digest-inputs test-load-policy-version test-auxiliary-duplicates test-android-specfiles test-regex-tls test-policy-root-boundary test-match-limit test-avc-lock-failure test-descendant-oom test-regex-context-lifetime test-avc-stale-locks test-check-access-unknown test-regex-context-exit test-precompiled-regex-anchoring test-class-lookup-failure test-restorecon-customizable test-seuser-group-lookup
+test: test-restorecon-digest test-restorecon-errors test-restorecon-errno test-restorecon-exclude test-restorecon-xdev test-label-init-oom test-label-merge test-substitution-hash test-substitution-restorecon test-readable-fallback test-digest-inputs test-load-policy-version test-auxiliary-duplicates test-android-specfiles test-regex-tls test-policy-root-boundary test-match-limit test-avc-lock-failure test-descendant-oom test-regex-context-lifetime test-avc-stale-locks test-check-access-unknown test-regex-context-exit test-precompiled-regex-anchoring test-class-lookup-failure test-restorecon-customizable test-seuser-group-lookup test-none-precedence
 	./test-restorecon-digest
 	./test-restorecon-errors
 	./test-restorecon-errno
@@ -60,6 +60,7 @@ test: test-restorecon-digest test-restorecon-errors test-restorecon-errno test-r
 	./test-restorecon-customizable
 	./test-customizable-load
 	./test-seuser-group-lookup
+	./test-none-precedence ../utils/sefcontext_compile
 
 clean:
 	rm -f test-context-level
@@ -83,6 +84,7 @@ clean:
 	rm -f test-restorecon-customizable
 	rm -f test-customizable-load
 	rm -f test-seuser-group-lookup
+	rm -f test-none-precedence
 
 test-restorecon-exclude: test_restorecon_exclude.c ../src/libselinux.a
 	$(CC) $(CPPFLAGS) $(CFLAGS) $(LDFLAGS) -o $@ $^ $(addprefix -Wl$(COMMA)--wrap=,$(EXCLUDE_WRAPS)) $(PCRE_LDLIBS) -ldl -pthread
@@ -169,3 +171,6 @@ test-customizable-load: test_customizable_load.c ../src/libselinux.a
 
 test-seuser-group-lookup: test_seuser_group_lookup.c ../src/libselinux.a
 	$(CC) $(CPPFLAGS) $(CFLAGS) $(LDFLAGS) -o $@ $^ -Wl,--wrap=is_selinux_mls_enabled,--wrap=getpwnam_r,--wrap=getgrnam_r,--wrap=getgrouplist,--wrap=malloc,--wrap=calloc $(PCRE_LDLIBS) -ldl -pthread
+
+test-none-precedence: test_none_precedence.c ../src/libselinux.a
+	$(CC) $(CPPFLAGS) $(CFLAGS) $(LDFLAGS) -o $@ $^ $(PCRE_LDLIBS) -ldl -pthread
diff --git a/libselinux/tests/test_none_precedence.c b/libselinux/tests/test_none_precedence.c
new file mode 100644
index 000000000000..d076d2ff9010
--- /dev/null
+++ b/libselinux/tests/test_none_precedence.c
@@ -0,0 +1,142 @@
+#define _GNU_SOURCE
+#include <assert.h>
+#include <errno.h>
+#include <selinux/label.h>
+#include <selinux/selinux.h>
+#include <stdio.h>
+#include <stdlib.h>
+#include <string.h>
+#include <sys/stat.h>
+#include <sys/wait.h>
+#include <unistd.h>
+
+#define KEY "/mnt/share/report"
+
+#define NONE "<<none>>"
+#define DEFAULT "system_u:object_r:default_t:s0"
+#define REMOVABLE "system_u:object_r:removable_t:s0"
+#define PUBLIC "system_u:object_r:public_content_t:s0"
+#define SHARE "system_u:object_r:samba_share_t:s0"
+
+/* Regex entries matching KEY in the nodes "mnt/share", "mnt" and the root. */
+#define DEEP(ctx) "/mnt/share/.* " ctx "\n"
+#define MID(ctx) "/mnt/[^/]*/.* " ctx "\n"
+#define ROOT(ctx) "/mnt(/.*)? " ctx "\n"
+#define ANY(ctx) "/.* " ctx "\n"
+#define LITERAL(ctx) KEY " " ctx "\n"
+
+static const char *compiler;
+static char paths[2][256];
+static unsigned cases;
+
+static void put(unsigned index, const char *text, unsigned binary)
+{
+	FILE *fp = fopen(paths[index], "we");
+	assert(fp && fputs(text, fp) >= 0 && fclose(fp) == 0);
+	if (binary) {
+		pid_t pid = fork();
+		assert(pid >= 0);
+		if (!pid) {
+			execl(compiler, compiler, paths[index], NULL);
+			_exit(127);
+		}
+		int status;
+		assert(waitpid(pid, &status, 0) == pid);
+		assert(WIFEXITED(status) && WEXITSTATUS(status) == 0);
+		/* Force compiled-only loading rather than mtime-based selection. */
+		assert(unlink(paths[index]) == 0);
+	}
+}
+
+static void clear(void)
+{
+	for (unsigned i = 0; i < 2; i++) {
+		char bin[sizeof(paths) + sizeof(".bin")];
+		snprintf(bin, sizeof(bin), "%s.bin", paths[i]);
+		assert(unlink(paths[i]) == 0 || errno == ENOENT);
+		assert(unlink(bin) == 0 || errno == ENOENT);
+	}
+}
+
+/* The last matching entry decides; @expected is NULL if that is <<none>>. */
+static void check(const char *base, const char *local, const char *expected)
+{
+	const char *aliases[] = { "/no/such/alias", NULL };
+
+	for (unsigned binary = 0; binary < 2; binary++) {
+		struct selinux_opt opts[] = { { SELABEL_OPT_PATH, paths[0] } };
+		struct selabel_handle *h;
+
+		clear();
+		put(0, base, binary);
+		if (local)
+			put(1, local, binary);
+		h = selabel_open(SELABEL_CTX_FILE, opts, 1);
+		assert(h);
+
+		for (unsigned best = 0; best < 2; best++) {
+			char *context = NULL;
+			int rc;
+
+			errno = 0;
+			if (best)
+				rc = selabel_lookup_best_match_raw(
+					h, &context, KEY, aliases, S_IFREG);
+			else
+				rc = selabel_lookup_raw(h, &context, KEY,
+							S_IFREG);
+			if (expected) {
+				assert(rc == 0);
+				assert(strcmp(context, expected) == 0);
+				freecon(context);
+			} else {
+				assert(rc < 0 && errno == ENOENT);
+				assert(!context);
+			}
+			cases++;
+		}
+
+		selabel_close(h);
+	}
+}
+
+int main(int argc, char **argv)
+{
+	assert(argc == 2);
+	compiler = argv[1];
+	char dir[] = "/tmp/selinux-none-precedence-XXXXXX";
+	assert(mkdtemp(dir));
+	snprintf(paths[0], sizeof(paths[0]), "%s/contexts", dir);
+	snprintf(paths[1], sizeof(paths[1]), "%s/contexts.local", dir);
+
+	/* A later entry in a parent node overrides an earlier <<none>>. */
+	check(ANY(DEFAULT) MID(NONE), ROOT(SHARE), SHARE);
+	check(MID(NONE) ROOT(SHARE), NULL, SHARE);
+	check(DEEP(NONE) MID(REMOVABLE), NULL, REMOVABLE);
+	check(DEEP(PUBLIC) MID(NONE), ROOT(SHARE), SHARE);
+	check(DEEP(NONE) MID(NONE) ROOT(SHARE), NULL, SHARE);
+
+	/* An earlier entry in a parent node does not. */
+	check(ROOT(SHARE) MID(NONE), NULL, NULL);
+	check(ROOT(SHARE), MID(NONE), NULL);
+	check(MID(REMOVABLE) DEEP(NONE), NULL, NULL);
+	check(ROOT(SHARE) DEEP(PUBLIC), MID(NONE), NULL);
+	check(ROOT(NONE) MID(NONE), NULL, NULL);
+
+	/* A later <<none>> in a parent node overrides earlier entries. */
+	check(MID(REMOVABLE) ROOT(NONE), NULL, NULL);
+	check(DEEP(PUBLIC) MID(NONE) ROOT(NONE), NULL, NULL);
+
+	/* An overridden <<none>> does not hide the entries following it. */
+	check(ROOT(SHARE) MID(NONE) DEEP(PUBLIC), NULL, PUBLIC);
+	check(MID(NONE) ROOT(SHARE), DEEP(PUBLIC), PUBLIC);
+
+	/* A literal entry still takes precedence over all regex entries. */
+	check(LITERAL(NONE), ROOT(SHARE), NULL);
+	check(MID(NONE) LITERAL(PUBLIC), ROOT(SHARE), PUBLIC);
+
+	clear();
+	assert(rmdir(dir) == 0);
+	printf("none-precedence: %u cases passed\n", cases);
+	return 0;
+}
-- 
2.56.1

