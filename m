Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.219.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797437749;
	b=tKXvZXmFPvs0vb1Rp8p8GOdGh8THwkPMI4jaDfuuiMWeYRJarpz8OqVTLpvavLvbqxk5
	 ndqcvAxQuiSV0rhi2o7hnJ/H1a9Nhcyes1eHSRSa+ykeYcDLm5HcYiyeIx9iNd4rYFs+j
	 1nxgVYufCJ3aZe4dVy7iVN5Tpp6ZPGrpFaWu4/PltldP6RUYUODlyxLldMbszalrLXlWD
	 bI1IZV1PJi0yvgHlrSgoUPj96iMjgG5aq+BXCy3Z5EtZJXzHRq7wTNFQU3XekIkhBrrWu
	 vfhLqkSRIdX1jmipx5FAvlvQq7MeXG/FTXmXLSu9xX8e3Rsu6Q8szbSTlkLAXAYdzFA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797437749;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=Ncwyy6aV/in9jZqKhzmYsLQjtGakwWk5Nsg7DInwQEA=;
	b=nrsdPX5fJcMhzIuTTYnm2AXpSnftnCVNGb++EeHGKYiixRuZJNsTZuJMSRzGT8qth35e
	 FntPPjPm9gtB2gRQdv7JgYR4Q0mYClNI8F+EiXObxnTuEpM4c2JFlKhVPQMPKObnyuD4G
	 ntW01fXf6/RMOPf+IevQ1OUB/CYtKGuVf2vgLK5fr6qa5iOdOJ2OTQ7pKmZjvxBtdSzoo
	 BQtekuJcuNOxE4D32AdSxTmidlvYY8uapaQli9zaKZJezvIcv0GhMwdnrRFv4iVCQtAaU
	 NxdWf/4XwwmrStcTvUn7aSE4dvzGBzAQd2ykG59XSWg5/JSusyaTqO9hD5Nq4u/pM7w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ECL+vtgg;
	arc=none smtp.remote-ip=209.85.219.46
Received: from mail-qv1-f46.google.com (mail-qv1-f46.google.com [209.85.219.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1DFD7606A332
	for <selinux@vger.kernel.org>; Wed, 16 Dec 2026 16:15:49 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1DFD7606A332
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ECL+vtgg
Received: by mail-qv1-f46.google.com with SMTP id 6a1803df08f44-921d2f3d65dso19524606d6.2
        for <selinux@vger.kernel.org>; Wed, 16 Dec 2026 08:15:48 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797437748; x=1798042548; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Ncwyy6aV/in9jZqKhzmYsLQjtGakwWk5Nsg7DInwQEA=;
        b=ECL+vtggHn5Qo6Q42EqCcp+ANZbZ8FblUoXXWPsyrAzDHqgCwzXHtqZqtqY0FiZNI/
         YUFvtoXbdD1hQE4FmeBsNImPNLFZ20bRW/ScrWjaDNXkpjCZLbGxkbI8+apOht1iM3LC
         4qu+OhAwLrbjf4E+6Ix+GGdpjZLQXBumxwGQcGqgNOZjdcGyCC26EUsezAHH71dhCdbV
         u2NSJmIUzhhYJNEPNpMp1yqGCVNYRCQgjksO974M3KpypxxcUEhvi4EXr3lICoxF2z4D
         c4q79zufhDV9Kgxe8j+uX46MytlaDwNGEfxXB5Pc/b4N6Hs7iRUKi7lBUdYiW+0dZ25c
         2RUQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797437748; x=1798042548;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=Ncwyy6aV/in9jZqKhzmYsLQjtGakwWk5Nsg7DInwQEA=;
        b=wD+QtOb1yFs0Scc4zaE0IXj/irGE7yu9mAeOTuGXCIIHn/tj0s/kLsxZT+oSxXwxhX
         OzMbLvUwpP1Lwx1kCa/sZWf6+nX7ipwPlYEyPhIMpdBKpSCUK9SOI/K7oh56wQNZ9ylr
         wDj6hoKHSNOcjgn+mDasXgnoTRTZSiEhWk0k/uGNsYPvbW16BWqG73WsnovCvGxvEz/X
         XQdKpDiTejddyFXONpb+cIkRkecg8ILS2Dw5yA/4i3LztWcZDNIgnT1N5FSwEa+tAK3y
         7ZOxj6tEfX7YMh0PMFWWDqcbilqUzqPgC59wH8850OzGlsy7WmRsuUOV3iKcIFhgORXA
         9YAg==
X-Gm-Message-State: AB4q+uFErs+EW2/47TQCVs6rizIvU6nmM5b3v1RbJsG27ELwyzpSmVDh
	ry2HFLDI7w2mIj//SuuqFtPjR4aeOdLdi5JNHEoJTToBIQU62/SK9yUbStegCQYz
X-Gm-Gg: AZFdTZd+AtoqFPHVhXidfq/BofbrxoZBrWET0BoZp0wzi/JoejZe63rHEylLtCk/CZ6
	x4Ijh1oGWcWv2lkJLoc+oP4kDsIwdiLa3zXDhkjqkYCK5qeCkeXyN6TDVqnXsiBUzBm2BKBNM/m
	dTF9tQ11bHOXxsj7adH6rXlFfSGj30T7fBGpttwvBJxIQoWBgENZVd6sYc1tSyRf1DcXw3hVKK8
	mzxVjhUnrdOEMY7xYQVZFUcqvKuz9hpfZEfVsW3cbJ3QWU4iDjQG7+oelPdZojLMg9DpF88Gzyo
	NgQ8mOhbp+o3Nb3TaP5HSU8gASbm+XtcBQ5MKyJX894iiPDv9sdLpCI3G+cWwyn3d0SDYHA3zJ0
	qI7bbXlWJxeK8S2xBwhG4skEJdSm1WS/LTFutm1qxcayziC7xhFcz8Cn7t0w1rO7CeHKSSH+foO
	YaA+dVbGgN+Tko9xFib6i7YRWN8s+pceyFO0JjyM1aLf3oFEvHCZoWEdrSmD69LyZlgwuIXgvlJ
	OtHOnGzJZ8ViGPw1up9lkl5ilNkVuR2M9xLeITNufSsjRGaLKy5kfWntN4NbcBHlqLpwwoxk6kG
	ODDwzqVXtrJnZt9jPKB91WfTrU2wiXBj8WLpJrXgSDMrHpwltuSr0Byv9z/u4eRlYmxjCe9D59C
	Iqo8a6Tp0kUjGiTXivhFM6H/QVOUW9RPsz44wfgyVAJvQVryBt+OBM8dItL2ETme8LaKETcjiex
	3/puMe1domGPACwMfRq+bODYjjnpDojlaasXb7MAw6DKomZO3vTaxDrgsZtZOcRrurQOG0
X-Received: by 2002:a05:6214:19cf:b0:924:cac:e1b4 with SMTP id 6a1803df08f44-924366de7c2mr49918016d6.23.1797437747998;
        Wed, 16 Dec 2026 08:15:47 -0800 (PST)
Received: from fedora (ec2-52-70-167-183.compute-1.amazonaws.com. [52.70.167.183])
        by smtp.gmail.com with ESMTPSA id 6a1803df08f44-924358474acsm21417566d6.35.2026.12.16.08.15.47
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 08:15:47 -0800 (PST)
From: Stephen Smalley <stephen.smalley.work@gmail.com>
To: selinux@vger.kernel.org
Cc: plautrba@redhat.com,
	omosnacek@gmail.com,
	jason@perfinion.com,
	jwcart2@gmail.com,
	cathy.hu@suse.com,
	Stephen Smalley <stephen.smalley.work@gmail.com>
Subject: [PATCH v4 33/34] libselinux: let a later entry override a matching <<none>> regex
Date: Wed, 16 Dec 2026 11:15:08 -0500
Message-ID: <20261216161510.920406-33-stephen.smalley.work@gmail.com>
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
index 76c7cfc021cc..76b925191090 100644
--- a/libselinux/src/label_file.c
+++ b/libselinux/src/label_file.c
@@ -2328,7 +2328,13 @@ static struct lookup_result *lookup_check_node(struct spec_node *node,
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
@@ -2377,8 +2383,15 @@ parent_node:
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
index d50e9b444646..e214f7214882 100644
--- a/libselinux/tests/.gitignore
+++ b/libselinux/tests/.gitignore
@@ -28,3 +28,4 @@ test-restorecon-digest
 /test-class-lookup-failure
 /test-restorecon-customizable
 /test-customizable-load
+/test-none-precedence
diff --git a/libselinux/tests/Makefile b/libselinux/tests/Makefile
index 28c011429fb8..0d15b19a13a3 100644
--- a/libselinux/tests/Makefile
+++ b/libselinux/tests/Makefile
@@ -26,7 +26,7 @@ test: test-context-level
 test-context-level: test_context_level.c ../src/libselinux.a
 	$(CC) $(CPPFLAGS) $(CFLAGS) $(LDFLAGS) -o $@ $^ -Wl,--wrap=getcon,--wrap=security_check_context,--wrap=context_new,--wrap=context_range_set,--wrap=context_to_str $(PCRE_LDLIBS) -ldl -pthread
 
-test: test-restorecon-digest test-restorecon-errors test-restorecon-errno test-restorecon-exclude test-restorecon-xdev test-label-init-oom test-label-merge test-substitution-hash test-substitution-restorecon test-readable-fallback test-digest-inputs test-load-policy-version test-auxiliary-duplicates test-android-specfiles test-regex-tls test-policy-root-boundary test-match-limit test-avc-lock-failure test-descendant-oom test-regex-context-lifetime test-avc-stale-locks test-check-access-unknown test-regex-context-exit test-precompiled-regex-anchoring test-class-lookup-failure test-restorecon-customizable
+test: test-restorecon-digest test-restorecon-errors test-restorecon-errno test-restorecon-exclude test-restorecon-xdev test-label-init-oom test-label-merge test-substitution-hash test-substitution-restorecon test-readable-fallback test-digest-inputs test-load-policy-version test-auxiliary-duplicates test-android-specfiles test-regex-tls test-policy-root-boundary test-match-limit test-avc-lock-failure test-descendant-oom test-regex-context-lifetime test-avc-stale-locks test-check-access-unknown test-regex-context-exit test-precompiled-regex-anchoring test-class-lookup-failure test-restorecon-customizable test-none-precedence
 	./test-restorecon-digest
 	./test-restorecon-errors
 	./test-restorecon-errno
@@ -57,6 +57,7 @@ test: test-restorecon-digest test-restorecon-errors test-restorecon-errno test-r
 	./test-class-lookup-failure
 	./test-restorecon-customizable
 	./test-customizable-load
+	./test-none-precedence ../utils/sefcontext_compile
 
 clean:
 	rm -f test-context-level
@@ -78,6 +79,7 @@ clean:
 	rm -f test-class-lookup-failure
 	rm -f test-restorecon-customizable
 	rm -f test-customizable-load
+	rm -f test-none-precedence
 
 test-restorecon-exclude: test_restorecon_exclude.c ../src/libselinux.a
 	$(CC) $(CPPFLAGS) $(CFLAGS) $(LDFLAGS) -o $@ $^ $(addprefix -Wl$(COMMA)--wrap=,$(EXCLUDE_WRAPS)) $(PCRE_LDLIBS) -ldl -pthread
@@ -157,3 +159,6 @@ test-restorecon-customizable: test_restorecon_customizable.c ../src/libselinux.a
 test: test-customizable-load
 test-customizable-load: test_customizable_load.c ../src/libselinux.a
 	$(CC) $(CPPFLAGS) $(CFLAGS) $(LDFLAGS) -o $@ $^ -Wl,--wrap=fopen,--wrap=fopen64 $(PCRE_LDLIBS) -ldl -pthread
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

