Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.160.174
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797276849;
	b=zNAHwqK0TpqYVCUicswE7/jwNHjHngL7pbgk1Bd1JfQtDo8jTy7L1LrUGDRT8JSLhEk2
	 Xb4I1Ksbvo5vFx+VpqRc3HG+ZWWdczIFqBljA8OIXtsZGb+wHfTQZW0cODoaHKw/krY1O
	 T//bp4yTQmBwQ5RWqhzmCiJtiWeT+KvI7dKrJlFo2w+BcmlGVu0clOGYh7K/SLS4IVQhO
	 AZpAgaDpDutcegzdutiAOEDdbYArpQdTlaSIqRyoqK7BdgfMQ8QNPCrNPTv+WcLKT6PvY
	 F0eCMqy/+ozY0FcdKZamnPrqEhwCESlWXQHI9AfpN4/QZxEe1+L3MyyIdtxmvFprGWg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797276849;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=vlyjq1fRmLcVQJWGVCedgrwFLY5cGSbIJGIxY5Wu6L4=;
	b=4WY7xUR3g9oiKcRRIJlvs8k3WIRrIpqfU3AKTeTqxySst3m41WCU48MaYLa+vXuihFpJ
	 cPwJJ137ESfBw/NzWzIQffvGhW45TCTry2FzfaXFiK9po7SEymBkqg1txqI8FWKSwBWD8
	 5Cxs02SRf6Q0wH+BnOGY2XjMkS2z9JCzwJtIW89FO8i90GIzzfH8viz3p2PZWLCyob8zH
	 iCvyL4XUlOAGRPGLj7qNYNA6cXSdPUKa7dyGeYMGC99cEzhDUaT4xA4SZsn2IilHE8qDj
	 9Vgwb9qcb4uiOyBQSohON8FrwUbBKjPxGNKBxIgHEX0gs6M2uN/jBIDVnynZPJnaQ/Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=WRMpraEU;
	arc=none smtp.remote-ip=209.85.160.174
Received: from mail-qt1-f174.google.com (mail-qt1-f174.google.com [209.85.160.174])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BAC99606A32E
	for <selinux@vger.kernel.org>; Mon, 14 Dec 2026 19:34:08 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BAC99606A32E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=WRMpraEU
Received: by mail-qt1-f174.google.com with SMTP id d75a77b69052e-55eba406428so20283471cf.0
        for <selinux@vger.kernel.org>; Mon, 14 Dec 2026 11:34:08 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797276848; x=1797881648; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=vlyjq1fRmLcVQJWGVCedgrwFLY5cGSbIJGIxY5Wu6L4=;
        b=WRMpraEUx5zBYb1wGqin/BnCJ5bZ/D8ZYhU8sM17Hb4f1p8AKrkXcTPjilrG6MOA5j
         w7Usn8/joJ76lxzuhlh7JdjgMnRGxuTpG04Kt1zECDXLclXfvcC0XJbYq4c6pjRcCzlr
         BPd2L/t8DNycxxyX6pSdAVmYlROPp62hyFVkTZF5vCVsTwgI5tnHkN9l7C25Ty2sx8hF
         wsISGTZq3WsrPpGHhU5uYWx0WLqi+Bv23Rp8XOzlMc168Y9C1TmS+XFXpwffxfDUKbbP
         PanDWfdpNonev7QL5i08EMwUISIPNzyzs6jRVfxi8/8jYjxYSaAKkHwoSTYtJdiPO1Ft
         Ud8g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797276848; x=1797881648;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=vlyjq1fRmLcVQJWGVCedgrwFLY5cGSbIJGIxY5Wu6L4=;
        b=uviqR0D10HUwPexXvYNyvM636SSKJREUt8baeMGjhQDH6vkY6+3sN7OV8/Uj9U9C/w
         Nk4Ufn/pPnj6CPdyDzSfNirnvspyccLane6qepfru02kcAmmY0vvOtzMmdHmpHv+EEpc
         ayxdanTKTOEQ0xiu7ZmZzk+Yh44FQ5RNu3kCykKXNHMdDslvYb3jng2CbKxoWmV7H/lB
         jL+KMMD+VsUAzBy5hZi41Y9AsCnGgj1cRMWkKesXcVOngzWR74B3ORkg3V/8g77aezoc
         UlLC8/moYaEZpTCqUiJE5t1KHcYavvp1CSKzjnqFK4alW4wyr/TGWFYHF+AFMf8F88h6
         +isA==
X-Gm-Message-State: APuU4Z8G0rvWOJPfhIbPMEMi4YlL1ADRO54z8ubV5NUIB1zAjDTO00va
	kDh5yfYHiUmZ8bdRODMde9EKvYXo53S/99hM+t3xB6LifPRZfF82lECL+irIRKx9
X-Gm-Gg: AZFdTZe95h5x93et7Ld3iUM70j7/YvyQJqOssLiPGV89BOgFyz5ZNwEZ2MoJo02sOYU
	1SU3QFEQCM4ketydTgPMhdEiE7XmlWqMpVaqBdGGpMuxhXaTR43yvXzVpu+TDHjhZ/blf+sobDg
	o/KZoVUigy6q6SbeIdR9bRBKshgADqGErPhdm2O03MxMhHm/aXPS7ubRhJd+wM4YaW7BXrg6ifi
	vYvk8Ok713/dIQMlUeha86PQKxjD2Pk170Xn4zefIgv7R23+X6y39xQcRD//oQAPQ3jMzMybTaB
	T+fnY9sH6HUns1Ip/eWTj6vZuUxM/o0/VBVfp5Z30CeqZlE7izlGiv2q/LsDo+Vy1s+z3mvziLp
	ZFJE55GMaKUrvVF+EMHBJ51wdkrT+4vbdmIrwZ3o7FokJQgcgtzmTNz2pLrCjRi/Nm1i9VQo4+r
	cELVVtIR5pex+9cOeVP568rWU9qvFpdMq1zEiREl2ynLhOLzgO8KyKGa6a0u00J7ZpRHX6LVXLh
	9maugMSU+qU+CK4yZopNdvDKK8yo8BylEto4j+hh6IP0PiyGTt6QAkfbr5ZHhxi1+S+UmiMHG8w
	rr6G3pLysujK1AxQgexE+8nGeJj9EJg4KwWjdpXTrL1Cmf3E6LGtsmNU0or4tiDp/9lT/yCqREK
	05hXkhBsJF/YaslTQ8zwwFUI626xtijGTbvdIHymLmHzNtYbD7WQsiTR8zW+IwuDr4rNbZMZjk3
	WV+oLU3qyt1JL4oxfiGwUXFfITOkV2uyFM5rT74H9SnXY8D8TYiQ4rqQFvG/ei6V/82IuZ
X-Received: by 2002:a05:622a:1ba5:b0:55e:2e5e:48a with SMTP id d75a77b69052e-55eab4ce729mr150551371cf.1.1797276847593;
        Mon, 14 Dec 2026 11:34:07 -0800 (PST)
Received: from fedora (ec2-52-70-167-183.compute-1.amazonaws.com. [52.70.167.183])
        by smtp.gmail.com with ESMTPSA id d75a77b69052e-55f2a4e198esm47996151cf.3.2026.12.14.11.34.07
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 11:34:07 -0800 (PST)
From: Stephen Smalley <stephen.smalley.work@gmail.com>
To: selinux@vger.kernel.org
Cc: Stephen Smalley <stephen.smalley.work@gmail.com>
Subject: [RFC PATCH v2 32/33] libselinux: file a regex entry only below components all matches start with
Date: Mon, 14 Dec 2026 14:32:51 -0500
Message-ID: <20261214193253.234257-32-stephen.smalley.work@gmail.com>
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
index 3b56d2355c89..3a458cdf020a 100644
--- a/libselinux/tests/.gitignore
+++ b/libselinux/tests/.gitignore
@@ -27,3 +27,4 @@ test-restorecon-digest
 /test-restorecon-customizable
 /test-seuser-group-lookup
 /test-none-precedence
+/test-regex-stems
diff --git a/libselinux/tests/Makefile b/libselinux/tests/Makefile
index 1e62be68f5b3..cb0999cc4299 100644
--- a/libselinux/tests/Makefile
+++ b/libselinux/tests/Makefile
@@ -26,7 +26,7 @@ test: test-context-level
 test-context-level: test_context_level.c ../src/libselinux.a
 	$(CC) $(CPPFLAGS) $(CFLAGS) $(LDFLAGS) -o $@ $^ -Wl,--wrap=getcon,--wrap=security_check_context,--wrap=context_new,--wrap=context_range_set,--wrap=context_to_str $(PCRE_LDLIBS) -ldl -pthread
 
-test: test-restorecon-digest test-restorecon-errors test-restorecon-errno test-restorecon-exclude test-restorecon-xdev test-label-init-oom test-label-merge test-substitution-hash test-substitution-restorecon test-readable-fallback test-digest-inputs test-load-policy-version test-auxiliary-duplicates test-android-specfiles test-regex-tls test-policy-root-boundary test-match-limit test-avc-lock-failure test-descendant-oom test-regex-context-lifetime test-avc-stale-locks test-regex-context-exit test-precompiled-regex-anchoring test-class-lookup-failure test-restorecon-customizable test-seuser-group-lookup test-none-precedence
+test: test-restorecon-digest test-restorecon-errors test-restorecon-errno test-restorecon-exclude test-restorecon-xdev test-label-init-oom test-label-merge test-substitution-hash test-substitution-restorecon test-readable-fallback test-digest-inputs test-load-policy-version test-auxiliary-duplicates test-android-specfiles test-regex-tls test-policy-root-boundary test-match-limit test-avc-lock-failure test-descendant-oom test-regex-context-lifetime test-avc-stale-locks test-regex-context-exit test-precompiled-regex-anchoring test-class-lookup-failure test-restorecon-customizable test-seuser-group-lookup test-none-precedence test-regex-stems
 	./test-restorecon-digest
 	./test-restorecon-errors
 	./test-restorecon-errno
@@ -57,6 +57,7 @@ test: test-restorecon-digest test-restorecon-errors test-restorecon-errno test-r
 	./test-restorecon-customizable
 	./test-seuser-group-lookup
 	./test-none-precedence ../utils/sefcontext_compile
+	./test-regex-stems ../utils/sefcontext_compile
 
 clean:
 	rm -f test-context-level
@@ -77,6 +78,7 @@ clean:
 	rm -f test-restorecon-customizable
 	rm -f test-seuser-group-lookup
 	rm -f test-none-precedence
+	rm -f test-regex-stems
 
 test-restorecon-exclude: test_restorecon_exclude.c ../src/libselinux.a
 	$(CC) $(CPPFLAGS) $(CFLAGS) $(LDFLAGS) -o $@ $^ $(addprefix -Wl$(COMMA)--wrap=,$(EXCLUDE_WRAPS)) $(PCRE_LDLIBS) -ldl -pthread
@@ -151,3 +153,6 @@ test-seuser-group-lookup: test_seuser_group_lookup.c ../src/libselinux.a
 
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

