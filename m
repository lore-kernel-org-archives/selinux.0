Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.160.176
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797276840;
	b=QJX2qsiYkdAjrDQYIP9wQqShQ2m07hg33/iQMDQWSfW6H+k6AqEriDe3ll07asyrNPb6
	 Bd8q1m7h6KqVyhFWZusnVLTeMEnQqTkejUwy2pd5mcG4XgcP9X+UafaPy/WrXNTQXmHoC
	 CVbIVT9vIb4b4eH7UwGSVzE7Oe4bG41ihZjwzzx6h4MLpqENDSmvanOdty2re0z8jetQw
	 l/QKMLo8x3ZZx1ZxDHNVDwbA+gdjdi1pXgaaWwjpVWbMprV9IlzMpuul84vgAMnzWpwak
	 121W7cgCFUVHtNq1ReU3E0OeI1Q0Uw35jlpBVfH3EM20Yce3BTv44jQIVvMCRSuE5Ig==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797276840;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=qqAywzHsphGOubO1MqAXZRdLy82YnKEEjnFizaDfqtw=;
	b=qRE6Zd14e9moDvETUjW9jVB6/MroJ9S3azmCUoxU/5YhpvJrV1uqasyN+KsYILiRcfxd
	 JkkJhuxA7bVvcflHJCkSTFxxz7Wy9igkhWTuZVQGCr6kF043XgprKGAQDIiUZYmtHgnsb
	 3E1a3+dwDsXWPC6RS22CZS1cRKLJiJ4AUcTTD3Vh71Rgz2oTDoYqcYadPecXrzOH38ozA
	 Pat8IiGkzK2x/kkqvFfeoPNh4GFee1RsYrpF8WKXYCLQk3jfAOzSaTBYgHhYQegkZ7Zwn
	 l+qrZ7Bu5x6/tz7iSg0JXbNu5X36e8LDHVu1LpUzXQYaPmikTkn4ZmhClqJx2WaP/CQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=b5m+pQwN;
	arc=none smtp.remote-ip=209.85.160.176
Received: from mail-qt1-f176.google.com (mail-qt1-f176.google.com [209.85.160.176])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9D1B1606A31D
	for <selinux@vger.kernel.org>; Mon, 14 Dec 2026 19:33:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9D1B1606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=b5m+pQwN
Received: by mail-qt1-f176.google.com with SMTP id d75a77b69052e-560203069c7so15531311cf.1
        for <selinux@vger.kernel.org>; Mon, 14 Dec 2026 11:33:59 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797276839; x=1797881639; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=qqAywzHsphGOubO1MqAXZRdLy82YnKEEjnFizaDfqtw=;
        b=b5m+pQwN+wbLI2+4MA5ek9LtY2MD5qDV47Pe7XoYAenO0aoKNmlXbgUGhxVYzXMLfC
         3KNWYKON8KpvCaYeu9DuHMhcgY/bIQd4SiSrNiw8Pn/ZJYY1PhrwZq6o4bJ2UWiCQXEs
         2cEvkRQDsFuhF/D32AnY7fbPUZtnxFCy3K9t1OvKPgSArIzPizZ0Qs0rJ6jJl4T/Mue1
         jw7RAI7KLhy2OE9SOflp/tep+ihcyvjtCAxTyE1/1TA4yBAqrM6r6lX2RM5swiywX70B
         JCZjm3fN+UyLg9eMh1Devr/1Bl8O8kYbNMjVVzMR7KWs9LuaK6RkBwsdxzxNp1hkHVSj
         19tQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797276839; x=1797881639;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=qqAywzHsphGOubO1MqAXZRdLy82YnKEEjnFizaDfqtw=;
        b=CrRzkDVdoIzXGfahWLmq+wzvOX3nlLbOmn5jqM4p5NGA5ooqEpmok5ULYqG+zdHOEK
         Hz37PolHVLvzQODOEeqsJ8c2vOPDLoMtiPVRnWqN2rjXK7Fl2lB7fVBYjNimb9P48VR8
         EEMUWWLQzY5I8DgEVk00lvRYD2CmuJcLEz0sCh/jTvJBz9eEUnYsg0OUVap9yUulqt1P
         iqpWQXNhoLIdZaM8rxvhGcCNrxl2vkP9XbPQE/W/9PW+az1iALL61L2Y1RPx999QWHsv
         wS8cZ5wdM3nsQuRzt03E+C1P9R7WJVwLGwbCbJjv3PMFSQ72Kl65SsLfjduR5v2fCvk7
         JXkw==
X-Gm-Message-State: APuU4Z9opXKvgiLydRPBLrmhtY2+EBLK7KxHeuvicl6Q6NSMQ/RPjEKc
	kAs8ZF1HH9rGh53e9H9yUNOlG6YEyiMNOsD96mI4NFC5TQ31ZwLv8/SLjSDepwNi
X-Gm-Gg: AZFdTZcRTc/vn4riKd07DW47kHNyKuEopEFIoJ+l+xZvJN/gFgSy9G7UV6m8s3a73Fh
	siPlcbcRKXiQkyt6o+CNcw5FBpQHOmsMSJgDbvyKaAMToCvnq6SaPhwJi3Rv33d4Fd23WccaG2b
	c2RmuLnIIezHV5/Vp87MMRMN1to1J5EEDpGEgzahfYSh+YzlzIxYkU3Rx4KC8BDE3QSQKDwoe3a
	kVOW9NYPvyN+JlttYTTMfa5Aj8iIfwh3fGjtnwcT/HW9h2LAeIBALi/bjhBjyH9f9q93670Pj/R
	LNOPcvig03V1h3YIlAJjdU76pPX4uQeCCmUPjexv809m/XQuRYm5g5Sizo98xf+MSCPMtHdG4Gr
	18pF6x96fKPo0fDqhAFYn/Z6iWAUtPXmx75URrF83Y+8bY3kTB4TAa4nkbdmDUvBIeCm3ytlQrY
	5BNnXmGUc/bE226wQTpo5Ef2Z/vzk2OaM9AVgyQwT6A7OASutfOxVAnnVHhKfi1Ot8Z8KJOPjbo
	TcUbENTK+QvWAYfGqk5i8SBsZS94Tk+LZZaF43JiPfsLkNI0Xq3fGauwDz7xmqbAz84KI3FX292
	veDuTjJeNpqinC0mP7PkloTX68qH3ISkxhSNF7x570GYKY41Lv8G+5HMPqr0o8L3kC5vZU7ipDZ
	WCPEDZPc18nvkkk8/1xhKH6mPVbYq8+/0Zrvt3OU66YpVxKztPCZ6WZXTSJjIHu9K94VbjZTEsR
	wIBpF4+I/SMTpAoOK7wwqRTqnljzv85KPlhm2s1zxMKxT6WY3BzhBuGXsNBNPxsxKRuHpvrLRhL
	F8HxvdygJJGjK2PMw==
X-Received: by 2002:ac8:5a4e:0:b0:560:21d5:72b8 with SMTP id d75a77b69052e-56021d57c20mr79392081cf.3.1797276838439;
        Mon, 14 Dec 2026 11:33:58 -0800 (PST)
Received: from fedora (ec2-52-70-167-183.compute-1.amazonaws.com. [52.70.167.183])
        by smtp.gmail.com with ESMTPSA id d75a77b69052e-55f2a4e198esm47996151cf.3.2026.12.14.11.33.58
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 11:33:58 -0800 (PST)
From: Stephen Smalley <stephen.smalley.work@gmail.com>
To: selinux@vger.kernel.org
Cc: Stephen Smalley <stephen.smalley.work@gmail.com>
Subject: [RFC PATCH v2 15/33] libselinux: preload customizable_types for restorecon, retry failed loads
Date: Mon, 14 Dec 2026 14:32:34 -0500
Message-ID: <20261214193253.234257-15-stephen.smalley.work@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261214193253.234257-1-stephen.smalley.work@gmail.com>
References: <20261214193253.234257-1-stephen.smalley.work@gmail.com>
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

selinux_restorecon(3) leaves a file with a customizable type alone only
if is_context_customizable() returns 1. That function reads
customizable_types once per process, under pthread_once, when it is
first called, which is at the first label mismatch of the walk, and
keeps a failed read for the rest of the process. Since commit
67bc978bfaf9 ("libselinux: restorecon: revisit pinning files to avoid
TOCTOU issues"), the walk holds a descriptor per directory level, so
the owner of a directory in the tree can nest it deep enough for that
read to fail with EMFILE. The rest of the run, which may continue into
other users' trees, then resets customizable types such as
container_file_t to their file_contexts type, silently and with exit
status 0.

Read the list before the walk starts, while few descriptors are open,
and stop latching failures: only ENOENT, for a missing or empty file,
means that no type is customizable and is kept; after any other error
the next call reads the file again. is_context_customizable() now sets
errno on failure, as is_context_customizable(3) now documents.

Unlike commit d7165a88cc81, reverted in commit 857c3e114990, a list
that cannot be read does not stop restorecon. If the read before the
walk fails with an error other than ENOENT, log a warning and go on: a
file with a customizable type is then relabeled as before, unless a
later check succeeds in reading the list.

Note for maintainers: a list that keeps failing for a reason other than
ENOENT, e.g. EACCES for a caller whose domain may not read it, is read
again by every is_context_customizable() call, that is, for every file
whose label differs, at the cost of one failed open each. This was
preferred to remembering such a failure, which a transient error (the
EMFILE above) cannot be told apart from.

Add test-restorecon-customizable, which runs the walk with the read
failing never, during the walk, only before the walk, and always, and
checks which reads are retried.

Reference: ANT-2026-NYZBT40P
Fixes: 67bc978bfaf9 ("libselinux: restorecon: revisit pinning files to avoid TOCTOU issues")
Signed-off-by: Stephen Smalley <stephen.smalley.work@gmail.com>
---
 libselinux/man/man3/is_context_customizable.3 |  10 +-
 libselinux/src/is_customizable_type.c         |  56 +++-
 libselinux/src/selinux_internal.h             |   1 +
 libselinux/src/selinux_restorecon.c           |  14 +
 libselinux/tests/.gitignore                   |   1 +
 libselinux/tests/Makefile                     |   7 +-
 .../tests/test_restorecon_customizable.c      | 306 ++++++++++++++++++
 7 files changed, 384 insertions(+), 11 deletions(-)
 create mode 100644 libselinux/tests/test_restorecon_customizable.c

diff --git a/libselinux/man/man3/is_context_customizable.3 b/libselinux/man/man3/is_context_customizable.3
index 3c04f377ca2c..dff6c339d6d5 100644
--- a/libselinux/man/man3/is_context_customizable.3
+++ b/libselinux/man/man3/is_context_customizable.3
@@ -15,7 +15,15 @@ administrators set on files, usually to allow certain domains to share the file
 .
 .SH "RETURN VALUE"
 Returns 1 if security context is customizable or 0 if it is not.
-Returns \-1 on error.
+Returns \-1 on error and sets
+.I errno
+appropriately;
+.B ENOENT
+means that the file is missing or empty, so that no type is customizable.
+The file is read once per process.
+If reading it fails for another reason, such as
+.BR EMFILE ,
+it is read again on the next call.
 .
 .SH "FILE"
 .TP
diff --git a/libselinux/src/is_customizable_type.c b/libselinux/src/is_customizable_type.c
index b39539bdee85..71148a711215 100644
--- a/libselinux/src/is_customizable_type.c
+++ b/libselinux/src/is_customizable_type.c
@@ -6,36 +6,46 @@
 #include <ctype.h>
 #include <pwd.h>
 #include <limits.h>
+#include <stdbool.h>
 #include "selinux_internal.h"
 #include "context_internal.h"
 
 static char **customizable_list = NULL;
-static pthread_once_t customizable_once = PTHREAD_ONCE_INIT;
+/* errno of the last failed load, and whether it is final */
+static int customizable_errno;
+static bool customizable_final;
+static pthread_mutex_t customizable_lock = PTHREAD_MUTEX_INITIALIZER;
 
-static void customizable_init(void)
+/* Read the list of customizable types.  Returns 0 or -1 with errno set,
+ * to ENOENT if no types are defined (no file, or an empty one). */
+static int customizable_init(void)
 {
 	FILE *fp;
 	char *buf;
 	unsigned int ctr = 0, i;
 	char **list = NULL;
+	int saved;
 
 	fp = selinux_policy_fopen(selinux_customizable_types_path(), "re");
 	if (!fp)
-		return;
+		return -1;
 
 	buf = malloc(selinux_page_size);
 	if (!buf) {
 		fclose(fp);
-		return;
+		errno = ENOMEM;
+		return -1;
 	}
 	while (fgets_unlocked(buf, selinux_page_size, fp) && ctr < UINT_MAX) {
 		ctr++;
 	}
 
 	if (fseek(fp, 0L, SEEK_SET) == -1) {
+		saved = errno;
 		free(buf);
 		fclose(fp);
-		return;
+		errno = saved;
+		return -1;
 	}
 
 	if (ctr) {
@@ -61,9 +71,37 @@ static void customizable_init(void)
 	}
 	fclose(fp);
 	free(buf);
-	if (!list)
-		return;
+	if (!list) {
+		errno = ctr ? ENOMEM : ENOENT;
+		return -1;
+	}
 	customizable_list = list;
+	return 0;
+}
+
+/* Load the list of customizable types unless it is loaded or known not
+ * to exist.  A load that fails for another reason, such as EMFILE or
+ * ENOMEM, is retried on the next call.  Returns 0 or -1 with errno set,
+ * to ENOENT if no types are defined. */
+int selinux_customizable_types_load(void)
+{
+	int rc = 0, saved = 0;
+
+	__pthread_mutex_lock(&customizable_lock);
+	if (!customizable_list && !customizable_final &&
+	    customizable_init() < 0) {
+		customizable_errno = errno;
+		customizable_final = errno == ENOENT;
+	}
+	if (!customizable_list) {
+		rc = -1;
+		saved = customizable_errno;
+	}
+	__pthread_mutex_unlock(&customizable_lock);
+
+	if (rc < 0)
+		errno = saved;
+	return rc;
 }
 
 int is_context_customizable(const char *scontext)
@@ -72,8 +110,7 @@ int is_context_customizable(const char *scontext)
 	const char *type;
 	context_t c;
 
-	__selinux_once(customizable_once, customizable_init);
-	if (!customizable_list)
+	if (selinux_customizable_types_load() < 0)
 		return -1;
 
 	c = context_new(scontext);
@@ -83,6 +120,7 @@ int is_context_customizable(const char *scontext)
 	type = context_type_get(c);
 	if (!type) {
 		context_free(c);
+		errno = EINVAL;
 		return -1;
 	}
 
diff --git a/libselinux/src/selinux_internal.h b/libselinux/src/selinux_internal.h
index 717a578dd0a7..da7c801385b0 100644
--- a/libselinux/src/selinux_internal.h
+++ b/libselinux/src/selinux_internal.h
@@ -7,6 +7,7 @@
 #include <stdio.h>
 
 extern int require_seusers;
+extern int selinux_customizable_types_load(void);
 extern size_t selinux_page_size;
 
 /* Look up a class and one of its permissions in a single class cache entry. */
diff --git a/libselinux/src/selinux_restorecon.c b/libselinux/src/selinux_restorecon.c
index b0745e3772f5..4afcbe3bd02b 100644
--- a/libselinux/src/selinux_restorecon.c
+++ b/libselinux/src/selinux_restorecon.c
@@ -1646,6 +1646,20 @@ static int selinux_restorecon_common(const char *pathname_orig,
 	if (!fc_sehandle)
 		return -1;
 
+	/*
+	 * Load the customizable types before the tree walk: the walk keeps
+	 * a descriptor open per directory level, so the owner of a deep
+	 * tree could otherwise make the load fail.  If the list cannot be
+	 * read now, warn and go on: a file with a customizable type is then
+	 * relabeled unless a later check, which retries the load, succeeds.
+	 */
+	if (!state.flags.set_specctx && selinux_customizable_types_load() < 0 &&
+	    errno != ENOENT)
+		selinux_log(
+			SELINUX_WARNING,
+			"Could not read %s: %m; customizable types may be reset\n",
+			selinux_customizable_types_path());
+
 	/*
 	 * If selabel_no_digest = true then no digest has been requested by
 	 * an external selabel_open(3) call.
diff --git a/libselinux/tests/.gitignore b/libselinux/tests/.gitignore
index 8051847e5598..ba1cce650832 100644
--- a/libselinux/tests/.gitignore
+++ b/libselinux/tests/.gitignore
@@ -24,3 +24,4 @@ test-restorecon-digest
 /test-context-level
 /test-avc-stale-locks
 /test-class-lookup-failure
+/test-restorecon-customizable
diff --git a/libselinux/tests/Makefile b/libselinux/tests/Makefile
index 2b121087b9ca..d385274927cc 100644
--- a/libselinux/tests/Makefile
+++ b/libselinux/tests/Makefile
@@ -26,7 +26,7 @@ test: test-context-level
 test-context-level: test_context_level.c ../src/libselinux.a
 	$(CC) $(CPPFLAGS) $(CFLAGS) $(LDFLAGS) -o $@ $^ -Wl,--wrap=getcon,--wrap=security_check_context,--wrap=context_new,--wrap=context_range_set,--wrap=context_to_str $(PCRE_LDLIBS) -ldl -pthread
 
-test: test-restorecon-digest test-restorecon-errors test-restorecon-errno test-restorecon-exclude test-restorecon-xdev test-label-init-oom test-label-merge test-substitution-hash test-substitution-restorecon test-readable-fallback test-digest-inputs test-load-policy-version test-auxiliary-duplicates test-android-specfiles test-regex-tls test-policy-root-boundary test-match-limit test-avc-lock-failure test-descendant-oom test-regex-context-lifetime test-avc-stale-locks test-regex-context-exit test-precompiled-regex-anchoring test-class-lookup-failure
+test: test-restorecon-digest test-restorecon-errors test-restorecon-errno test-restorecon-exclude test-restorecon-xdev test-label-init-oom test-label-merge test-substitution-hash test-substitution-restorecon test-readable-fallback test-digest-inputs test-load-policy-version test-auxiliary-duplicates test-android-specfiles test-regex-tls test-policy-root-boundary test-match-limit test-avc-lock-failure test-descendant-oom test-regex-context-lifetime test-avc-stale-locks test-regex-context-exit test-precompiled-regex-anchoring test-class-lookup-failure test-restorecon-customizable
 	./test-restorecon-digest
 	./test-restorecon-errors
 	./test-restorecon-errno
@@ -54,6 +54,7 @@ test: test-restorecon-digest test-restorecon-errors test-restorecon-errno test-r
 	./test-context-level
 	./test-avc-stale-locks
 	./test-class-lookup-failure
+	./test-restorecon-customizable
 
 clean:
 	rm -f test-context-level
@@ -71,6 +72,7 @@ clean:
 	rm -f test-regex-context-exit
 	rm -f test-precompiled-regex-anchoring
 	rm -f test-class-lookup-failure
+	rm -f test-restorecon-customizable
 
 test-restorecon-exclude: test_restorecon_exclude.c ../src/libselinux.a
 	$(CC) $(CPPFLAGS) $(CFLAGS) $(LDFLAGS) -o $@ $^ $(addprefix -Wl$(COMMA)--wrap=,$(EXCLUDE_WRAPS)) $(PCRE_LDLIBS) -ldl -pthread
@@ -136,3 +138,6 @@ test-precompiled-regex-anchoring: test_precompiled_regex_anchoring.c ../src/libs
 
 test-class-lookup-failure: test_class_lookup_failure.c ../src/libselinux.a
 	$(CC) $(CPPFLAGS) $(CFLAGS) $(LDFLAGS) -o $@ $^ -Wl,--wrap=is_selinux_enabled,--wrap=security_getenforce,--wrap=selinux_status_open,--wrap=selinux_status_close,--wrap=selinux_status_updated,--wrap=getprevcon_raw,--wrap=security_compute_av_flags_raw $(PCRE_LDLIBS) -ldl -pthread
+
+test-restorecon-customizable: test_restorecon_customizable.c ../src/libselinux.a
+	$(CC) $(CPPFLAGS) $(CFLAGS) $(LDFLAGS) -o $@ $^ -Wl,--wrap=getfilecon_raw,--wrap=lgetfilecon_raw,--wrap=setfilecon_raw,--wrap=lsetfilecon_raw,--wrap=fopen,--wrap=fopen64 $(PCRE_LDLIBS) -ldl -pthread
diff --git a/libselinux/tests/test_restorecon_customizable.c b/libselinux/tests/test_restorecon_customizable.c
new file mode 100644
index 000000000000..28b9762c8e0f
--- /dev/null
+++ b/libselinux/tests/test_restorecon_customizable.c
@@ -0,0 +1,306 @@
+/* SPDX-License-Identifier: CC0-1.0 */
+#define _GNU_SOURCE
+#undef NDEBUG
+#include <assert.h>
+#include <errno.h>
+#include <stdarg.h>
+#include <stdbool.h>
+#include <stdio.h>
+#include <stdlib.h>
+#include <string.h>
+#include <sys/stat.h>
+#include <sys/wait.h>
+#include <unistd.h>
+#include <selinux/label.h>
+#include <selinux/restorecon.h>
+#include <selinux/selinux.h>
+
+/* What file_contexts specifies, and that type with the level of the file. */
+#define DEFAULT_CONTEXT "system_u:object_r:default_t:s0"
+#define RESET_CONTEXT "system_u:object_r:default_t:s0:c1,c2"
+#define CUSTOM_CONTEXT "system_u:object_r:custom_t:s0:c1,c2"
+#define OTHER_CONTEXT "system_u:object_r:other_t:s0:c1,c2"
+
+/* When the open of the customizable_types file fails with EMFILE. */
+enum open_fault {
+	NEVER,
+	/* Once the tree walk has read a label: descriptors ran out. */
+	IN_WALK,
+	/* Only the first open, before the walk: a transient failure. */
+	FIRST,
+	ALWAYS
+};
+
+static enum open_fault open_fault;
+static const char *file_context;
+static bool walking;
+static unsigned int attempts, opens, failed_opens, warnings;
+static char last_context[128];
+
+int __wrap_getfilecon_raw(const char *path, char **context);
+int __wrap_lgetfilecon_raw(const char *path, char **context);
+int __wrap_setfilecon_raw(const char *path, const char *context);
+int __wrap_lsetfilecon_raw(const char *path, const char *context);
+FILE *__real_fopen(const char *path, const char *mode);
+FILE *__wrap_fopen(const char *path, const char *mode);
+FILE *__real_fopen64(const char *path, const char *mode);
+FILE *__wrap_fopen64(const char *path, const char *mode);
+
+/* The directory is labeled as specified, the file as the case asks. */
+int __wrap_getfilecon_raw(const char *path, char **context)
+{
+	struct stat sb;
+
+	assert(stat(path, &sb) == 0);
+	*context = strdup(S_ISREG(sb.st_mode) ? file_context : DEFAULT_CONTEXT);
+	assert(*context);
+	__atomic_store_n(&walking, true, __ATOMIC_RELAXED);
+	return strlen(*context) + 1;
+}
+
+int __wrap_lgetfilecon_raw(const char *path, char **context)
+{
+	return __wrap_getfilecon_raw(path, context);
+}
+
+int __wrap_setfilecon_raw(const char *path, const char *context)
+{
+	struct stat sb;
+
+	assert(stat(path, &sb) == 0);
+	assert(S_ISREG(sb.st_mode));
+	assert(strlen(context) < sizeof(last_context));
+	strcpy(last_context, context);
+	__atomic_add_fetch(&attempts, 1, __ATOMIC_RELAXED);
+	return 0;
+}
+
+int __wrap_lsetfilecon_raw(const char *path, const char *context)
+{
+	return __wrap_setfilecon_raw(path, context);
+}
+
+static bool fail_open(const char *path, const char *mode)
+{
+	const char *name = strrchr(path, '/');
+
+	/* Only the library's loads, not this test writing the file. */
+	if (!name || strcmp(name, "/customizable_types") != 0 || mode[0] != 'r')
+		return false;
+	if (__atomic_add_fetch(&opens, 1, __ATOMIC_RELAXED) > 1 &&
+	    open_fault == FIRST)
+		return false;
+	if (open_fault == NEVER ||
+	    (open_fault == IN_WALK &&
+	     !__atomic_load_n(&walking, __ATOMIC_RELAXED)))
+		return false;
+	__atomic_add_fetch(&failed_opens, 1, __ATOMIC_RELAXED);
+	errno = EMFILE;
+	return true;
+}
+
+FILE *__wrap_fopen(const char *path, const char *mode)
+{
+	return fail_open(path, mode) ? NULL : __real_fopen(path, mode);
+}
+
+FILE *__wrap_fopen64(const char *path, const char *mode)
+{
+	return fail_open(path, mode) ? NULL : __real_fopen64(path, mode);
+}
+
+static int __attribute__((format(printf, 2, 3)))
+log_callback(int type, const char *fmt, ...)
+{
+	char msg[512];
+	va_list ap;
+
+	va_start(ap, fmt);
+	vsnprintf(msg, sizeof(msg), fmt, ap);
+	va_end(ap);
+	if (type == SELINUX_WARNING && strstr(msg, "customizable_types") &&
+	    strstr(msg, strerror(EMFILE)))
+		__atomic_add_fetch(&warnings, 1, __ATOMIC_RELAXED);
+	return 0;
+}
+
+static const struct test_case {
+	/* Content of customizable_types, NULL for no such file. */
+	const char *types;
+	enum open_fault open_fault;
+	const char *file_context;
+	/* NULL if the file must keep its context. */
+	const char *relabeled_to;
+	/* Whether the load before the walk fails, with a warning. */
+	bool warning;
+} cases[] = {
+	/* A listed type is kept, any other type is reset. */
+	{ "shared_t\ncustom_t\n", NEVER, CUSTOM_CONTEXT, NULL, false },
+	{ "shared_t\ncustom_t\n", NEVER, OTHER_CONTEXT, RESET_CONTEXT, false },
+	/* Without customizable types every type is reset. */
+	{ NULL, NEVER, CUSTOM_CONTEXT, RESET_CONTEXT, false },
+	{ "", NEVER, CUSTOM_CONTEXT, RESET_CONTEXT, false },
+	/* The list is read before the walk can use up the descriptors. */
+	{ "custom_t\n", IN_WALK, CUSTOM_CONTEXT, NULL, false },
+	{ "custom_t\n", IN_WALK, OTHER_CONTEXT, RESET_CONTEXT, false },
+	/* A failed load is retried when a file needs the list. */
+	{ "custom_t\n", FIRST, CUSTOM_CONTEXT, NULL, true },
+	{ "custom_t\n", FIRST, OTHER_CONTEXT, RESET_CONTEXT, true },
+	/* A list that cannot be read does not stop the relabel. */
+	{ "custom_t\n", ALWAYS, CUSTOM_CONTEXT, RESET_CONTEXT, true },
+	{ "custom_t\n", ALWAYS, OTHER_CONTEXT, RESET_CONTEXT, true },
+};
+
+static void run_case(size_t threads, const struct test_case *test)
+{
+	char top[] = "/tmp/restorecon-customizable-XXXXXX";
+	char tree[256], file[256], fc[256], policy[256], contexts[256];
+	char types[256];
+	unsigned int flags = SELINUX_RESTORECON_RECURSE |
+			     SELINUX_RESTORECON_IGNORE_MOUNTS |
+			     SELINUX_RESTORECON_SKIP_DIGEST;
+	FILE *fp;
+	int rc;
+
+	alarm(15);
+	assert(mkdtemp(top));
+	assert(snprintf(tree, sizeof(tree), "%s/tree", top) > 0);
+	assert(snprintf(file, sizeof(file), "%s/child", tree) > 0);
+	assert(snprintf(fc, sizeof(fc), "%s/file_contexts", top) > 0);
+	assert(snprintf(policy, sizeof(policy), "%s/policy", top) > 0);
+	assert(snprintf(contexts, sizeof(contexts), "%s/contexts", policy) > 0);
+	assert(snprintf(types, sizeof(types), "%s/customizable_types",
+			contexts) > 0);
+	assert(mkdir(tree, 0700) == 0 && mkdir(policy, 0700) == 0 &&
+	       mkdir(contexts, 0700) == 0);
+	fp = fopen(file, "w");
+	assert(fp && fclose(fp) == 0);
+	fp = fopen(fc, "w");
+	assert(fp);
+	assert(fprintf(fp, "%s(/.*)? %s\n", tree, DEFAULT_CONTEXT) > 0);
+	assert(fclose(fp) == 0);
+	if (test->types) {
+		fp = fopen(types, "w");
+		assert(fp && fputs(test->types, fp) >= 0 && fclose(fp) == 0);
+	}
+	assert(selinux_set_policy_root(policy) == 0);
+	assert(!strcmp(selinux_customizable_types_path(), types));
+
+	struct selinux_opt option = { SELABEL_OPT_PATH, fc };
+	struct selabel_handle *handle =
+		selabel_open(SELABEL_CTX_FILE, &option, 1);
+	assert(handle);
+	selinux_restorecon_set_sehandle(handle);
+
+	open_fault = test->open_fault;
+	file_context = test->file_context;
+	selinux_set_callback(SELINUX_CB_LOG,
+			     (union selinux_callback){ .func_log =
+							       log_callback });
+	if (threads == 1)
+		rc = selinux_restorecon(tree, flags);
+	else
+		rc = selinux_restorecon_parallel(tree, flags, threads);
+	assert(rc == 0);
+	assert(warnings == (test->warning ? 1 : 0));
+	if (test->open_fault == FIRST)
+		assert(failed_opens == 1 && opens == 2);
+	if (test->open_fault == ALWAYS)
+		assert(failed_opens == opens && opens >= 2);
+	if (test->relabeled_to) {
+		assert(attempts == 1);
+		assert(!strcmp(last_context, test->relabeled_to));
+	} else {
+		assert(attempts == 0);
+	}
+
+	open_fault = NEVER;
+	if (test->types)
+		assert(unlink(types) == 0);
+	assert(unlink(file) == 0 && unlink(fc) == 0);
+	assert(rmdir(tree) == 0 && rmdir(contexts) == 0);
+	assert(rmdir(policy) == 0 && rmdir(top) == 0);
+	selinux_restorecon_set_sehandle(NULL);
+}
+
+/* Only a list that does not exist is not looked for again. */
+static void check_retry(const char *types, int expected_errno)
+{
+	char policy[] = "/tmp/customizable-retry-XXXXXX";
+	char contexts[256], path[256];
+	FILE *fp;
+
+	assert(mkdtemp(policy));
+	assert(snprintf(contexts, sizeof(contexts), "%s/contexts", policy) > 0);
+	assert(snprintf(path, sizeof(path), "%s/customizable_types", contexts) >
+	       0);
+	assert(mkdir(contexts, 0700) == 0);
+	if (types) {
+		fp = fopen(path, "w");
+		assert(fp && fputs(types, fp) >= 0 && fclose(fp) == 0);
+	}
+	assert(selinux_set_policy_root(policy) == 0);
+	open_fault = expected_errno == EMFILE ? ALWAYS : NEVER;
+	for (int i = 0; i < 3; i++) {
+		errno = 0;
+		assert(is_context_customizable(CUSTOM_CONTEXT) == -1);
+		assert(errno == expected_errno);
+	}
+	assert(opens == (expected_errno == EMFILE ? 3 : 1));
+	/* Once it can be read, the list is used. */
+	if (expected_errno == EMFILE) {
+		open_fault = NEVER;
+		assert(is_context_customizable(CUSTOM_CONTEXT) == 1);
+		assert(is_context_customizable(OTHER_CONTEXT) == 0);
+		assert(opens == 4);
+	}
+	if (types)
+		assert(unlink(path) == 0);
+	assert(rmdir(contexts) == 0 && rmdir(policy) == 0);
+}
+
+int main(void)
+{
+	const size_t threads[] = { 1, 2 };
+	unsigned int passed = 0;
+
+	/* The list is read once per process: one process per case. */
+	for (size_t i = 0; i < sizeof(threads) / sizeof(threads[0]); i++) {
+		for (size_t j = 0; j < sizeof(cases) / sizeof(cases[0]); j++) {
+			pid_t pid = fork();
+			int status;
+
+			assert(pid >= 0);
+			if (!pid) {
+				run_case(threads[i], &cases[j]);
+				_exit(0);
+			}
+			assert(waitpid(pid, &status, 0) == pid);
+			assert(WIFEXITED(status) && WEXITSTATUS(status) == 0);
+			passed++;
+		}
+	}
+	/* No file, an empty file, and one that cannot be opened. */
+	const struct {
+		const char *types;
+		int expected_errno;
+	} retries[] = { { NULL, ENOENT },
+			{ "", ENOENT },
+			{ "custom_t\n", EMFILE } };
+	for (size_t i = 0; i < sizeof(retries) / sizeof(retries[0]); i++) {
+		pid_t pid = fork();
+		int status;
+
+		assert(pid >= 0);
+		if (!pid) {
+			check_retry(retries[i].types,
+				    retries[i].expected_errno);
+			_exit(0);
+		}
+		assert(waitpid(pid, &status, 0) == pid);
+		assert(WIFEXITED(status) && WEXITSTATUS(status) == 0);
+		passed++;
+	}
+	printf("Restorecon customizable types: %u cases passed.\n", passed);
+	return 0;
+}
-- 
2.56.1

