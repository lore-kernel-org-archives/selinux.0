Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.219.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797437750;
	b=RSwLfqMl/Obd72RXUuQWjTCgfInrfe86lXwgU0XN41X0rEHZrsi/ZSEae8Kx0FJKQdjW
	 M7YNNecbG9uSyOuvIUFX8bsuo+913U2+qz4LRB4PPC51MnbjpXzmvbwf34QA4RH36DRI5
	 OialU/k/m92XVZswytfaqRUbDujRNsVg01HDKqzwkuYQfSjMu6S9NmbrXxpwzw4Bu26S0
	 5sF5BEwN7WOwDqqUb//ZJj4/IH3shuhjivcZkKmITVSNO882omdqvBpMPUm5jPrcvR9HI
	 ojAjffl73DJvsbNFLqJdsBeYm2DpHqtumPhmfyjpKCPBgi0XWKNiboCpnEyWVJKSNIg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797437750;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=05ND3CdMPYrUZBv8RWvsYWzZ17FRVr2NSxmxgOde8jk=;
	b=rOe/r5v/mJAPWENMVBNDy8/SEwEKJE1J7/OqP5gbqxa1APSo+ufa2wSaQVnfr5hL5uAs
	 hclgfmlARyuOdzN9tesv8apNu/3UnZRKp+tkHpQAhrveHOHYM2pCh5O4Q5375zqzUNHWZ
	 iU+22GMXDSFbhu28W+fx+fFOZxs8CMvEMZF7F+7R9tCXZDJ86Z5CsmmhLjx4NsHpPEMv1
	 bQKjyhYlsOEDT7RFWCQ2dAqaqvw9CwnTsnjjNxrZ4IaP35LCRIgBdVcy9YhzOGZ5WVtjS
	 sLIO6E6MNjW1zy6+10pDwHW4QpyYe7Cl3Xm9Hd5sqRPYAeo4WSk9zsCqR15D46iSpxQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=00xYl8He;
	arc=none smtp.remote-ip=209.85.219.50
Received: from mail-qv1-f50.google.com (mail-qv1-f50.google.com [209.85.219.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C72E9606A331
	for <selinux@vger.kernel.org>; Wed, 16 Dec 2026 16:15:49 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C72E9606A331
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=00xYl8He
Received: by mail-qv1-f50.google.com with SMTP id 6a1803df08f44-923b32790c6so18908196d6.3
        for <selinux@vger.kernel.org>; Wed, 16 Dec 2026 08:15:49 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797437749; x=1798042549; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=05ND3CdMPYrUZBv8RWvsYWzZ17FRVr2NSxmxgOde8jk=;
        b=00xYl8HeEAVsbc2HOaldQzSeu9+cNScVgHeKvqw9BBScXBy3/MJnJNmcQl7xbXm1sR
         YaC+gPOHK62LGmcR27rwDvG1LVJk2b/PLv7y4L/7TqNiQ8H4ZhV6cCO7LjfQfT+zOhi2
         63CoWjuKoFybTR6Nzdp784CqqFKxqBtTHK1n3xNC7njO50mjwd2UE0Rd+axGfu3ZKdMi
         PffLqacbmJ4TMNMnrI/sEaQmbjDNx8J5OGxMFQ9+8TYgIUrdG48Y38tM5FrU43UFYbs7
         BbEDW00u0k2cWzW/4XHyz2LGWX18fY5isQWHSD7Ar/wPdZpoKIc+enT6emZ1qSkL4UHk
         gZsA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797437749; x=1798042549;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=05ND3CdMPYrUZBv8RWvsYWzZ17FRVr2NSxmxgOde8jk=;
        b=JvzKMWveRaeYW74SIVS7cV0tBpaPvvE31o+LoL3L6QdzBsddRbBKIe7W3OfCe7Lpjx
         5O8DmUDBTpcJk5lT7bqiwsKRDGVfLMnUdIswijTfV14zMv4mCjkRoLW5BivbrZcbpd9o
         Y2yMUPDSDTTg2f4AYP4wXtFuizue1tgBFOx6H0VcQ5zSpaXqGUEd3CRS78Jf56nm5CgX
         cs5rhoEqz1cRDHOU2FYvdclJU5ipzHGXxjeiTlB424uNjYv1HpzdYHU2RqSpZ/hTvMR1
         O+/cfJtWOFD1DSOEesiYP2hBF8uiXXO+fRfWYGjEBL9Zzdh62W9yC92kPyKrgpx6ECmU
         1MGg==
X-Gm-Message-State: AB4q+uEy9Emu5zMXKqmUVExBdKQ+S+XEd/Og3+d4EW2nALpRbwhnSKD9
	c1xnbTasDqkU3FPyoqTtEWWdhj3+c+TC5U5YfOjr/DOMY2xmLoLcp+8brEP6lzmc
X-Gm-Gg: AZFdTZfqp0wXnkdX8CzfAPHJ4Lxs5FAOy0JUK61sjHZZjumCnH/OLbSJNQRg8tfJiiD
	kF/y8pDYLKljSoZCNpDl6zIrc2h3qyopGb6Oy2xTMPMrica7GduIEpX2yjGYjmvpHphp7kivjv0
	8GBQr1VfDmNLEqg636Vfof3QBHScIzmOTcq5Ul8lnCLZ3PzyA2LF0V3XsclEHRcsMHNXONe3cj/
	CI35nVwv7uCxHeZGvbRjVf0d8oCglAunSRxX58/wOx0CRPxBeEQ5LN1n8erH7QccbVkLkso0SW9
	5C1SpiLUeAY/9mtg2S+zCYonGZ1VGCL4K/CFytDsR0HBGPzJ9M4aXU/oSWFGMu+VpVnkIJ3EhQV
	C9ouD9YejeyBT0OGr2rtVaSFVUpGh7TdgqONVRYnBGPs7FWUPPTc2EeC2osFC61eLBxGEaokdEb
	npFvUeubsfG4jG0m0Vl2RHtW6haBCCw1Z+qtXvfMt3y5HWny9l54boVUQvQhV/RpHZQDuhAnWDC
	bxy7ozPgSU3u9ahBamCnGuPZYWOqPGjuBSve50YgR9s9dpLc6VdMZZuV4TxlS4/KqZyFqNYdnfg
	w8v2R/boU8ynl4WwySVvQcTdFTctm8HhO9j+rQWxNO29lzpoIKGBktvZ8nkeNTpBOeGUX6KnMBm
	Vr6pgu7YtX0ghFjZ1pKESa4lpkeajS+3ubI/+kzC4FvvOJm+bIf1BiPTvf3UjdgjvCrjMpjaWiM
	GCmnqOKiUx9XrH7jDTI1wWKOnCXYxL+3ktLC5UU+nN3JnheoIRIAOKohqDWfxaLPItap0V
X-Received: by 2002:a05:6214:4890:b0:923:e159:801f with SMTP id 6a1803df08f44-92435852f17mr55113346d6.9.1797437748521;
        Wed, 16 Dec 2026 08:15:48 -0800 (PST)
Received: from fedora (ec2-52-70-167-183.compute-1.amazonaws.com. [52.70.167.183])
        by smtp.gmail.com with ESMTPSA id 6a1803df08f44-924358474acsm21417566d6.35.2026.12.16.08.15.48
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 08:15:48 -0800 (PST)
From: Stephen Smalley <stephen.smalley.work@gmail.com>
To: selinux@vger.kernel.org
Cc: plautrba@redhat.com,
	omosnacek@gmail.com,
	jason@perfinion.com,
	jwcart2@gmail.com,
	cathy.hu@suse.com,
	Stephen Smalley <stephen.smalley.work@gmail.com>
Subject: [PATCH v4 34/34] libselinux: file a regex entry only below components all matches start with
Date: Wed, 16 Dec 2026 11:15:09 -0500
Message-ID: <20261216161510.920406-34-stephen.smalley.work@gmail.com>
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
index e214f7214882..d76bb30a901c 100644
--- a/libselinux/tests/.gitignore
+++ b/libselinux/tests/.gitignore
@@ -29,3 +29,4 @@ test-restorecon-digest
 /test-restorecon-customizable
 /test-customizable-load
 /test-none-precedence
+/test-regex-stems
diff --git a/libselinux/tests/Makefile b/libselinux/tests/Makefile
index 0d15b19a13a3..5a0ca10a0674 100644
--- a/libselinux/tests/Makefile
+++ b/libselinux/tests/Makefile
@@ -26,7 +26,7 @@ test: test-context-level
 test-context-level: test_context_level.c ../src/libselinux.a
 	$(CC) $(CPPFLAGS) $(CFLAGS) $(LDFLAGS) -o $@ $^ -Wl,--wrap=getcon,--wrap=security_check_context,--wrap=context_new,--wrap=context_range_set,--wrap=context_to_str $(PCRE_LDLIBS) -ldl -pthread
 
-test: test-restorecon-digest test-restorecon-errors test-restorecon-errno test-restorecon-exclude test-restorecon-xdev test-label-init-oom test-label-merge test-substitution-hash test-substitution-restorecon test-readable-fallback test-digest-inputs test-load-policy-version test-auxiliary-duplicates test-android-specfiles test-regex-tls test-policy-root-boundary test-match-limit test-avc-lock-failure test-descendant-oom test-regex-context-lifetime test-avc-stale-locks test-check-access-unknown test-regex-context-exit test-precompiled-regex-anchoring test-class-lookup-failure test-restorecon-customizable test-none-precedence
+test: test-restorecon-digest test-restorecon-errors test-restorecon-errno test-restorecon-exclude test-restorecon-xdev test-label-init-oom test-label-merge test-substitution-hash test-substitution-restorecon test-readable-fallback test-digest-inputs test-load-policy-version test-auxiliary-duplicates test-android-specfiles test-regex-tls test-policy-root-boundary test-match-limit test-avc-lock-failure test-descendant-oom test-regex-context-lifetime test-avc-stale-locks test-check-access-unknown test-regex-context-exit test-precompiled-regex-anchoring test-class-lookup-failure test-restorecon-customizable test-none-precedence test-regex-stems
 	./test-restorecon-digest
 	./test-restorecon-errors
 	./test-restorecon-errno
@@ -58,6 +58,7 @@ test: test-restorecon-digest test-restorecon-errors test-restorecon-errno test-r
 	./test-restorecon-customizable
 	./test-customizable-load
 	./test-none-precedence ../utils/sefcontext_compile
+	./test-regex-stems ../utils/sefcontext_compile
 
 clean:
 	rm -f test-context-level
@@ -80,6 +81,7 @@ clean:
 	rm -f test-restorecon-customizable
 	rm -f test-customizable-load
 	rm -f test-none-precedence
+	rm -f test-regex-stems
 
 test-restorecon-exclude: test_restorecon_exclude.c ../src/libselinux.a
 	$(CC) $(CPPFLAGS) $(CFLAGS) $(LDFLAGS) -o $@ $^ $(addprefix -Wl$(COMMA)--wrap=,$(EXCLUDE_WRAPS)) $(PCRE_LDLIBS) -ldl -pthread
@@ -162,3 +164,6 @@ test-customizable-load: test_customizable_load.c ../src/libselinux.a
 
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

