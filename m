Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.160.173
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797365422;
	b=d+G9B7dnSQJOcTkfQJYNnh2Kqc1wYb/v/FeIGAxUxYTfyeMqLOAJTUxjR+3nPgQpfdgr
	 fUrBV6B21P6dv0Pbgk2KubQpZ/AjTQUOnpLb91eTZDDXitCgDRX37UnG88HX6rkD2OA4O
	 RWAWLz67RrKHOLqJg/6oNQA4ED/Iohz2hN2tzSP5FkJHsvdZ3FqXPt2copygz+4bmtsaN
	 PtAsAie+BCGSeHqOtUfE6xIt13zphLAHmzRPa1yft0uSIY0i8z4TOfP2CcFXYCurbdE6E
	 IubYkKfMcFdb17NGdu/bGdx9WsyRJ7hYaUkxGU7NoUX3leAN6ZQJA38BtFYf/LLdWeA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797365422;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=+H6wiR7Il6T+EQT7Lm3/RNgOFj0iSzgFSB6eMB7fXkc=;
	b=U4MDRmpoz9ZV0qs27wFM3u5ZoHsEvXV43JV3+EXP5huA0gaSZ1ZVy5B2TqI/7R+5urOu
	 Ir1FdzbpeWh1XYUW6dqIWId1F08k73XxPVa0YHhmGwSL9pY+TcyCI2lyyerrdb+Yb5CCm
	 BvqM8M89ZkGu/E+mpar9MHWmzIgODMipiQg8lbUvzaQfBTz/MbRT30sladstacLZJjEJV
	 sNd8VWB3iCMmzJctnrBU8EgXz60Bo8zvIJ+ycISR6MN7sIWZjIxyV8/rZMYdsO9wgIRh/
	 SDthjhOaOKLKw2wkD5LylopOH+Y2D4lLIZwKClJGkI2FqUb4UmgttIJdOuVaBsYtyyg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=diEjAYmw;
	arc=none smtp.remote-ip=209.85.160.173
Received: from mail-qt1-f173.google.com (mail-qt1-f173.google.com [209.85.160.173])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 87548606A31F
	for <selinux@vger.kernel.org>; Tue, 15 Dec 2026 20:10:21 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 87548606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=diEjAYmw
Received: by mail-qt1-f173.google.com with SMTP id d75a77b69052e-55fd7f75ff2so12586101cf.2
        for <selinux@vger.kernel.org>; Tue, 15 Dec 2026 12:10:21 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797365420; x=1797970220; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=+H6wiR7Il6T+EQT7Lm3/RNgOFj0iSzgFSB6eMB7fXkc=;
        b=diEjAYmwCZngMmJWKwwzs3ewqwW7m9VnDp8/14OVF+RPoVBKTyRZrD7KGhYmdh4A73
         qnjrSyTsPIol6JryDTDUtN3C+GnAAledse8Hks5tORlkq54CFll7Hxzaq/aWDr1J5nND
         Jf4PqOKCalRgkxvfqyeAYEelfeFOt8NbLDrqFDSTaMRBAsd3TLtOoQ9qgPcIk3Bsd1Gk
         KhHpjEpRHpNijOm/ytysPWH3sFLWcd0gHnttk87SYEd01qwjg7G4T4I70ZRAxEyVCiRP
         2qyQ9A8bA5sDjEY1fNXIcUSY26CbNLQtQP3EOaU10mzvk2kGVkGv7CbfKq9iFtWKpIlw
         sXzw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797365420; x=1797970220;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=+H6wiR7Il6T+EQT7Lm3/RNgOFj0iSzgFSB6eMB7fXkc=;
        b=par47ojUtWfvDlmSqsaA03C4HznUS7gFY+UpkA98dOg1TraOxI0GGC5MEAXFy5wmRO
         eUnsCf/IhmOzgkUUb+rdWj/fKkPaWkkXQRTQ6R5PQgcVnbxrMY7BMHaHs8Ge87S/98hO
         AtjYRoc2UusNmQzoeEkxDcEHNoU1p2TJVKGuxeFZ2FpHMrcI/Bnzl33qLOiY+UrB9kea
         RAUT7jhTBbUDTfEbJ21QReIxEpPCnz/fx1KB12Y2ab6XFJ15GAbFHDNatqg2TZvGHfTn
         bzXPPKJNT3oP/FwpaOXTsWAkpw0925PGqKCIIwHTnRtqhiqk1Bc2dMXONqZpx0+2PsH+
         J+EA==
X-Gm-Message-State: AB4q+uExkxiKPFeorwlmvcCtcw64SOQ455HNLqgQfxjgUxkk1Eluj3a8
	M9vingfxyS23z5TkjLTdJ0qaTA7kE0r7QpA3/Axr95y5cePQqjAN40U0jY8+ApiE
X-Gm-Gg: AZFdTZe9iq6tqq6LTFREckwbdN8oqF6f2jSR5VjOmlSI5YMKSJI6KyQe+SJkAZilRCR
	2/IsmGPBjNeV3kp2wxIy0M6nXhx1s5qHbjBF+fo+Suvjw1A05lXXCk7cSHwAE4g0Qbm+WwTpPG8
	S9QjxlM3my/wi+6rqG3MzxQEOHZ2T8+ZHBx3LgMjg+gdORHhsPRq8IO3gnjmSwP22nxk0+7HfbD
	lXlViuetTRPxI+FSPZjji4R4AZ4qS7FeVQChxoecDPUohmg/faSEwMnvlH8Haw5jbTrUWn89K/u
	/Muz2AmtztCDjjtcEVBtpHzmQPJUXPUeYv/RNYwxYyLS/8EYOcg53inl/tpr9FiGHJ0LepGo62C
	4kthV2bqrL+6vAPWWK0fjkueh0T9HmEwiv8p1tRqR37UswRxOI6aMvXUMmsxTTVktGGxlDkMdSP
	cls5/95e16BbVoocy1CJIvFnffK4LEFj3AU29S67hSMGwh2CE45jTrxApzsm8M6zTm5CzwNDGWe
	X9vXB8+QmlKtHKsar9XW+CoIZGRg9Wly6TV05UE6o31/TQ4ig0krYr/1Uk1G8FPVcU2NqMdXTFK
	L5f+UbTki4qCxRY7RDMda1AC+mYKppUZs3suXrFslYP3922vyphK4wy+wJo4rhGXqzUyilL4uLo
	1o38FFBRldP1FMFLparYRAVgRktbhCg6miPPjmwrBpLw6JhFxAZIkshCgbeOS6pBUaPXtDH9R4l
	fOORWS9aN3SXGqRm0L2/Zz9KsNuECeZu1mv5EeTLldPsvyNhFXUyCSsi5SiitbCFOaMpa4
X-Received: by 2002:a05:620a:a992:10b0:949:7c8c:54d1 with SMTP id af79cd13be357-94d47252f46mr38051085a.52.1797365420354;
        Tue, 15 Dec 2026 12:10:20 -0800 (PST)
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
Subject: [PATCH v3 41/42] libselinux: file a regex entry only below components all matches start with
Date: Tue, 15 Dec 2026 15:09:36 -0500
Message-ID: <20261215200938.397364-41-stephen.smalley.work@gmail.com>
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

insert_spec() files a regex entry in the spec node named by its leading
literal path components, and a lookup only tries the entries of the
node named by the key's leading directories and of its parents. An
entry whose leading components are not needed for a match is therefore
skipped for some paths it matches, and the lookup falls back to a more
generic entry or fails with ENOENT. This happens with an optional
separator,

    /srv/www/?.*        filed under "srv/www", misses /srv/wwwdata

with an alternation outside of any group,

    /srv/a/x|/opt/b/.*  filed under "srv/a", misses /opt/b/f

and with a leading group,

    (/system/vendor|/vendor)/firmware(/.*)?

Since placement is stored in file_contexts.bin, compiled files are
affected as well.

Decide placement where it is made. Do not descend at all if the regex
has an alternation outside of any group, or a construct that could hide
one from that check: \Q...\E, \cX, a group other than (?:...), (*...),
a nested '[' or ']' as the first member of a class. Stop descending at
a component that does not start with '/', and before a component whose
ending slash is followed by '?', '*' or '{'. An entry that stays in
the root node is always found; it only loses the lookup shortcut.
Precedence is unchanged because lookup_check_node() orders regex matches
by input and line number across nodes.

With the Fedora targeted file_contexts, no entry changes node, the
labels of 406549 paths are unchanged and lookups are as fast as before.
file_contexts.bin files compiled before this change keep the old
placement until they are regenerated.

Add test_regex_stems to "make -C libselinux test", with 98 text and
compiled lookups.

Reference: ANT-2026-GW11N65U
Fixes: 92306daf5219 ("libselinux: rework selabel_file(5) database")
Signed-off-by: Stephen Smalley <stephen.smalley.work@gmail.com>
---
 libselinux/src/label_file.h         |  60 ++++++++++-
 libselinux/tests/.gitignore         |   1 +
 libselinux/tests/Makefile           |   7 +-
 libselinux/tests/test_regex_stems.c | 157 ++++++++++++++++++++++++++++
 4 files changed, 223 insertions(+), 2 deletions(-)
 create mode 100644 libselinux/tests/test_regex_stems.c

diff --git a/libselinux/src/label_file.h b/libselinux/src/label_file.h
index 785c22d3d2a9..d01fb8f3a7ab 100644
--- a/libselinux/src/label_file.h
+++ b/libselinux/src/label_file.h
@@ -537,17 +537,75 @@ static int insert_spec(const struct selabel_handle *rec,
 		const char *p = regex;
 		uint32_t id;
 		int depth = 0, rc;
+		unsigned int group_depth = 0;
+		bool in_class = false, descend = true;
+
+		/*
+		 * A lookup only tries the entries of the node named by the
+		 * leading directories of the key and those of its parents. An
+		 * entry may thus only be filed below path components that each
+		 * of its matches has to start with. There are none if the regex
+		 * has an alternation outside of any group, e.g. /a/b|/c/d, and
+		 * none are looked for if the regex uses a construct that could
+		 * hide an alternation or a quantifier from the checks here.
+		 */
+		for (const char *s = regex; *s != '\0' && descend; s++) {
+			switch (*s) {
+			case '\\':
+				/* \Q...\E quoting, \cX or final backslash */
+				if (s[1] == 'Q' || s[1] == 'E' || s[1] == 'c' ||
+				    s[1] == '\0')
+					descend = false;
+				else
+					s++;
+				break;
+			case '[':
+				/* POSIX class or ']' as first class member */
+				if (in_class || s[1] == ']' ||
+				    (s[1] == '^' && s[2] == ']'))
+					descend = false;
+				in_class = true;
+				break;
+			case ']':
+				in_class = false;
+				break;
+			case '(':
+				if (in_class)
+					break;
+				/* comment, callout, option setting or verb */
+				if (s[1] == '*' || (s[1] == '?' && s[2] != ':'))
+					descend = false;
+				group_depth++;
+				break;
+			case ')':
+				if (!in_class && group_depth > 0)
+					group_depth--;
+				break;
+			case '|':
+				if (!in_class && group_depth == 0)
+					descend = false;
+				break;
+			}
+		}
 
-		while (depth < SPEC_NODE_MAX_DEPTH) {
+		while (descend && depth < SPEC_NODE_MAX_DEPTH) {
 			const char *q;
 			size_t regex_stem_len, stem_len;
 			char *stem = NULL;
 			bool child_found;
 
+			/* A leading group or anchor is not a path component */
+			if (*p != '/')
+				break;
+
 			q = strchr(p + 1, '/');
 			if (!q)
 				break;
 
+			/* The slash ending the component might be optional */
+			if (q[1] == '?' || q[1] == '*' || q[1] == '{')
+				break;
+
 			regex_stem_len = q - p - 1;
 			/* Double slashes */
 			if (regex_stem_len == 0) {
diff --git a/libselinux/tests/.gitignore b/libselinux/tests/.gitignore
index 043ba9ad2476..15d985d39eef 100644
--- a/libselinux/tests/.gitignore
+++ b/libselinux/tests/.gitignore
@@ -31,3 +31,4 @@ test-restorecon-digest
 /test-customizable-load
 /test-seuser-group-lookup
 /test-none-precedence
+/test-regex-stems
diff --git a/libselinux/tests/Makefile b/libselinux/tests/Makefile
index 3428e3e6b9bd..fd3329ab6293 100644
--- a/libselinux/tests/Makefile
+++ b/libselinux/tests/Makefile
@@ -26,7 +26,7 @@ test: test-context-level
 test-context-level: test_context_level.c ../src/libselinux.a
 	$(CC) $(CPPFLAGS) $(CFLAGS) $(LDFLAGS) -o $@ $^ -Wl,--wrap=getcon,--wrap=security_check_context,--wrap=context_new,--wrap=context_range_set,--wrap=context_to_str $(PCRE_LDLIBS) -ldl -pthread
 
-test: test-restorecon-digest test-restorecon-errors test-restorecon-errno test-restorecon-exclude test-restorecon-xdev test-label-init-oom test-label-merge test-substitution-hash test-substitution-restorecon test-readable-fallback test-digest-inputs test-load-policy-version test-auxiliary-duplicates test-android-specfiles test-regex-tls test-policy-root-boundary test-match-limit test-avc-lock-failure test-descendant-oom test-regex-context-lifetime test-avc-stale-locks test-check-access-unknown test-regex-context-exit test-precompiled-regex-anchoring test-class-lookup-failure test-restorecon-customizable test-seuser-group-lookup test-none-precedence
+test: test-restorecon-digest test-restorecon-errors test-restorecon-errno test-restorecon-exclude test-restorecon-xdev test-label-init-oom test-label-merge test-substitution-hash test-substitution-restorecon test-readable-fallback test-digest-inputs test-load-policy-version test-auxiliary-duplicates test-android-specfiles test-regex-tls test-policy-root-boundary test-match-limit test-avc-lock-failure test-descendant-oom test-regex-context-lifetime test-avc-stale-locks test-check-access-unknown test-regex-context-exit test-precompiled-regex-anchoring test-class-lookup-failure test-restorecon-customizable test-seuser-group-lookup test-none-precedence test-regex-stems
 	./test-restorecon-digest
 	./test-restorecon-errors
 	./test-restorecon-errno
@@ -61,6 +61,7 @@ test: test-restorecon-digest test-restorecon-errors test-restorecon-errno test-r
 	./test-customizable-load
 	./test-seuser-group-lookup
 	./test-none-precedence ../utils/sefcontext_compile
+	./test-regex-stems ../utils/sefcontext_compile
 
 clean:
 	rm -f test-context-level
@@ -85,6 +86,7 @@ clean:
 	rm -f test-customizable-load
 	rm -f test-seuser-group-lookup
 	rm -f test-none-precedence
+	rm -f test-regex-stems
 
 test-restorecon-exclude: test_restorecon_exclude.c ../src/libselinux.a
 	$(CC) $(CPPFLAGS) $(CFLAGS) $(LDFLAGS) -o $@ $^ $(addprefix -Wl$(COMMA)--wrap=,$(EXCLUDE_WRAPS)) $(PCRE_LDLIBS) -ldl -pthread
@@ -174,3 +176,6 @@ test-seuser-group-lookup: test_seuser_group_lookup.c ../src/libselinux.a
 
 test-none-precedence: test_none_precedence.c ../src/libselinux.a
 	$(CC) $(CPPFLAGS) $(CFLAGS) $(LDFLAGS) -o $@ $^ $(PCRE_LDLIBS) -ldl -pthread
+
+test-regex-stems: test_regex_stems.c ../src/libselinux.a
+	$(CC) $(CPPFLAGS) $(CFLAGS) $(LDFLAGS) -o $@ $^ $(PCRE_LDLIBS) -ldl -pthread
diff --git a/libselinux/tests/test_regex_stems.c b/libselinux/tests/test_regex_stems.c
new file mode 100644
index 000000000000..3fe922ef4f6d
--- /dev/null
+++ b/libselinux/tests/test_regex_stems.c
@@ -0,0 +1,157 @@
+/* SPDX-License-Identifier: CC0-1.0 */
+#define _GNU_SOURCE
+#undef NDEBUG
+#include <assert.h>
+#include <selinux/label.h>
+#include <selinux/selinux.h>
+#include <stdbool.h>
+#include <stdio.h>
+#include <stdlib.h>
+#include <string.h>
+#include <sys/wait.h>
+#include <unistd.h>
+
+/*
+ * A regex entry must be found for every path it matches, whatever leading
+ * path components the regex happens to start with.
+ */
+static const struct {
+	const char *regex;
+	const char *path;
+	bool match;
+} tests[] = {
+	/* optional separator after the leading components */
+	{ "/srv/www/?.*", "/srv/www", true },
+	{ "/srv/www/?.*", "/srv/wwwroot", true },
+	{ "/srv/www/?.*", "/srv/www/index.html", true },
+	{ "/srv/www/?.*", "/srv/ww", false },
+	{ "/srv/www/*", "/srv/www", true },
+	{ "/srv/www/{0,1}data", "/srv/wwwdata", true },
+	{ "/srv/www/{0,1}data", "/srv/www/data", true },
+	{ "/srv/www/+.*", "/srv/www/index.html", true },
+	{ "/srv/www/+.*", "/srv/www", false },
+	{ "/srv/www/(?#comment)?.*", "/srv/www", true },
+	{ "/srv/www/\\E?.*", "/srv/www", true },
+	{ "/srv/www/\\Q\\E?.*", "/srv/wwwroot", true },
+	{ "/srv/www/\\?.*", "/srv/www/?x", true },
+	{ "/srv/www/\\?.*", "/srv/www", false },
+	/* alternation outside of any group */
+	{ "/srv/backup/daily|/opt/backup/daily", "/srv/backup/daily", true },
+	{ "/srv/backup/daily|/opt/backup/daily", "/opt/backup/daily", true },
+	{ "/srv/backup/daily|/opt/backup/daily", "/opt/backup", false },
+	{ "/srv/a/(x|y)/f|/opt/b/.*", "/srv/a/y/f", true },
+	{ "/srv/a/(x|y)/f|/opt/b/.*", "/opt/b/f", true },
+	{ "/srv/a/\\(|/opt/b/.*", "/srv/a/(", true },
+	{ "/srv/a/\\(|/opt/b/.*", "/opt/b/f", true },
+	{ "/srv/a/[(]|/opt/b/.*", "/srv/a/(", true },
+	{ "/srv/a/[(]|/opt/b/.*", "/opt/b/f", true },
+	{ "/srv/a/[](]|/opt/b/.*", "/srv/a/]", true },
+	{ "/srv/a/[](]|/opt/b/.*", "/opt/b/f", true },
+	{ "/srv/a/[^](]|/opt/b/.*", "/opt/b/f", true },
+	{ "/srv/a/[[:alpha:](]|/opt/b/.*", "/srv/a/(", true },
+	{ "/srv/a/[[:alpha:](]|/opt/b/.*", "/opt/b/f", true },
+	{ "/srv/a/\\Q(\\E|/opt/b/.*", "/srv/a/(", true },
+	{ "/srv/a/\\Q(\\E|/opt/b/.*", "/opt/b/f", true },
+	{ "/srv/a/\\c(|/opt/b/.*", "/opt/b/f", true },
+	{ "/srv/a/x(?#()|/opt/b/.*", "/srv/a/x", true },
+	{ "/srv/a/x(?#()|/opt/b/.*", "/opt/b/f", true },
+	{ "/srv/a/(?:x|y)|/opt/b/.*", "/srv/a/y", true },
+	{ "/srv/a/(?:x|y)|/opt/b/.*", "/opt/b/f", true },
+	/* alternation inside of a group, escaped or in a character class */
+	{ "/srv/a/(x|y)/.*", "/srv/a/y/f", true },
+	{ "/srv/a/(x|y)/.*", "/srv/a/z/f", false },
+	{ "/srv/a/(x|/y)/.*", "/srv/a//y/f", false },
+	{ "/srv/a/x\\|y/.*", "/srv/a/x|y/f", true },
+	{ "/srv/a/x\\|y/.*", "/y/f", false },
+	{ "/srv/a/[x|y]/.*", "/srv/a/|/f", true },
+	{ "/srv/a/[x|y]/.*", "/srv/a/z/f", false },
+	/* leading group or anchor */
+	{ "(/system/vendor|/vendor)/firmware(/.*)?", "/system/vendor/firmware",
+	  true },
+	{ "(/system/vendor|/vendor)/firmware(/.*)?",
+	  "/vendor/firmware/wifi.bin", true },
+	{ "(/system/vendor|/vendor)/firmware(/.*)?", "/system/firmware",
+	  false },
+	{ "(/srv)?/www/.*", "/srv/www/index.html", true },
+	{ "(/srv)?/www/.*", "/www/index.html", true },
+	{ "^/srv/www/.*", "/srv/www/index.html", true },
+	{ "^/srv/www/.*", "/srv/index.html", false },
+};
+
+static const char *compiler;
+static char spec_path[128], bin_path[128];
+
+static struct selabel_handle *open_spec(const char *regex, bool binary)
+{
+	struct selinux_opt opts[] = { { SELABEL_OPT_PATH, spec_path } };
+	struct selabel_handle *handle;
+	FILE *fp = fopen(spec_path, "we");
+
+	assert(fp);
+	assert(fprintf(fp,
+		       "/.* system_u:object_r:default_t:s0\n"
+		       "%s system_u:object_r:match_t:s0\n",
+		       regex) > 0);
+	assert(fclose(fp) == 0);
+
+	if (binary) {
+		int status;
+		pid_t pid = fork();
+
+		assert(pid >= 0);
+		if (!pid) {
+			execl(compiler, compiler, spec_path, NULL);
+			_exit(127);
+		}
+		assert(waitpid(pid, &status, 0) == pid);
+		assert(WIFEXITED(status) && WEXITSTATUS(status) == 0);
+		/* Force loading the compiled file */
+		assert(unlink(spec_path) == 0);
+	}
+
+	handle = selabel_open(SELABEL_CTX_FILE, opts, 1);
+	assert(handle);
+
+	assert(unlink(binary ? bin_path : spec_path) == 0);
+	return handle;
+}
+
+int main(int argc, char **argv)
+{
+	char dir[] = "/tmp/selinux-regex-stems-XXXXXX";
+	unsigned int failures = 0;
+
+	assert(argc == 2);
+	compiler = argv[1];
+	assert(mkdtemp(dir));
+	snprintf(spec_path, sizeof(spec_path), "%s/file_contexts", dir);
+	snprintf(bin_path, sizeof(bin_path), "%s/file_contexts.bin", dir);
+
+	for (unsigned int binary = 0; binary < 2; binary++) {
+		for (size_t i = 0; i < sizeof(tests) / sizeof(tests[0]); i++) {
+			const char *expected = tests[i].match ? ":match_t:" :
+								":default_t:";
+			struct selabel_handle *handle;
+			char *context = NULL;
+
+			handle = open_spec(tests[i].regex, binary);
+			assert(selabel_lookup_raw(handle, &context,
+						  tests[i].path, 0) == 0);
+			if (!strstr(context, expected)) {
+				fprintf(stderr,
+					"regex-stems: %s entry %s: %s labeled %s\n",
+					binary ? "compiled" : "text",
+					tests[i].regex, tests[i].path, context);
+				failures++;
+			}
+			freecon(context);
+			selabel_close(handle);
+		}
+	}
+
+	assert(rmdir(dir) == 0);
+	assert(failures == 0);
+	printf("regex-stems: %zu cases passed\n",
+	       2 * sizeof(tests) / sizeof(tests[0]));
+	return 0;
+}
-- 
2.56.1

