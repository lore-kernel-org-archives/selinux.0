Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.160.176
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797275862;
	b=VhMTdaIFHdc/U0X+zmPK86Rjdu/okobYBzzA7cWL5ey3H7IvqEkiCgyQdq85Xl5GpMov
	 kbTgWrA1TLWoYasN+EqOYCxp+fiz+rjdgEvJ64Fma2z4xY36zNzgBKi4xKumlUKZBVvFI
	 664RhS0Hkh3ww2dQE40TxpMucJEz0ar4vOXqmz85VgmlL4kvIJD+JvrRj3njyW4xUykMx
	 2z6DqyTNz45rP7o3LTVgcg2UUeQASfwiYzeMvxApaqzKuAsPK8R4QDUVDnY+N7ykvyF4G
	 ys4/A1exFZbNKhOv8IXaKL2/mq6X17XvOB0zMt6/aH3/5n0e+EWOkxt2TDh2XbrScaw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797275862;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=W552o8EQpaBmYg67ZuwUH7iGFtINCK9vnD6x+kijq8A=;
	b=ikOzRlYYE83SK68nqdWXp77WSccJwo+3afSx/kwxFgs18qFPqLKJIWja2Fn6XNwSFyUY
	 76AfuS8F/XIwdBr1xC7HeduEnPQO/1kqchj8ImfmQFig5dNItS3YxrqNdzdy1vRQ7fnMw
	 6QJ8BNSIA3BUURM1FvxfqUuRWau9k0mEkaWjhbf7bBHmY/Qc0uwvvn7pqI/2VAvjMbyeH
	 oXgEMA48iTIHdZQh6A3HnOUbu61+qUnMmB8WOa6updG1RWmX4Dmydb8ckAjpJ9JlSKPTc
	 ZzBR8TlTmSHae2Ud21nr+/PCSXvQ05pWabwEsInm0Rq8JAbpqWpIFY/r18qjLMfwG2g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="G+/ufS0b";
	arc=none smtp.remote-ip=209.85.160.176
Received: from mail-qt1-f176.google.com (mail-qt1-f176.google.com [209.85.160.176])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 94A75606A322
	for <selinux@vger.kernel.org>; Mon, 14 Dec 2026 19:17:41 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 94A75606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=G+/ufS0b
Received: by mail-qt1-f176.google.com with SMTP id d75a77b69052e-5602618c06aso12058061cf.0
        for <selinux@vger.kernel.org>; Mon, 14 Dec 2026 11:17:41 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797275860; x=1797880660; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=W552o8EQpaBmYg67ZuwUH7iGFtINCK9vnD6x+kijq8A=;
        b=G+/ufS0bg65Pr/19nU3UpNtusGzTYlrv4YAytxpdngQjIuS/6zLwPJgb3mxUXoqvmq
         dPz9YYccNgWOR/tvruCoa9T9OYPxrqqOJSbCRGgjtNNqEQVFqRX26Ovsp/yRAh8X160Q
         +NRvdzceEzysBb5bZWNRY3O8jrG0vJp/9fSPob5usiecqP7t/mWKAZp2/NVbZqEmTjeL
         qh99/kHEGFr0LTleI20xQBWAlMdY8iqGxYk047wgFSpssW1N7T9tuOS41CMvU9qfvcFc
         O9nb4B1zg4/y33xrpnFEXjm8X8IYHy58YSWixvd93XacU52/QcOWS3WDPwj5MHm5YQhJ
         A+rQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797275860; x=1797880660;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=W552o8EQpaBmYg67ZuwUH7iGFtINCK9vnD6x+kijq8A=;
        b=ghMjfKNaGre4YD6cnfMnVr3g7TB+/8oIVoWiX2IsAIvzIcdGd02bxl0M1gm3MJ5jfs
         ezNh9mHZMt/Y4K6uIi7H9RGyMy7W0h6yg58x0Q/vQwXit3TiksRqYrHvJ+qQiOSgMoRQ
         5hrVM9C2oBJWUIIjbxpvaV9/4Vt6pwx1p9Js5pSrJ+7y2wWuKv9iQSUlKlFEReznbDeX
         kI81WmiDC9DRrZyHZ+WPzbwadK/WpftdGSqToMf4VOv+DaYmtPjGO2LOWlkpwLIAh0R7
         FGteNiIqHqOLwYqglIVhpVY5rJB+iUusNDyuVZbWbsJnhsJBagdFu8srZWsMgth3rCIc
         AUMg==
X-Gm-Message-State: APuU4Z/1oz6sUgRDOHZf7mIj+KTnzrlKly3ZX+UQ25g22Fo+lp5s1s9e
	76Bl9lmzDVS5Ql0FaXHoElUANJgHOUIWnvs0JjitTNtFhIDgYUxnShk3tHQyZHFz
X-Gm-Gg: AZFdTZeg54HZupSGEIZNVFRaLlcYKMQdvZ1WNrgDSBgdJ8kOGbZRfkXGxSTaka35jfM
	iRQGxSpZct5Q3wNYVNfMtxF1ezdwfr4gr80WizGA+GHRRtSCBTNRr1EAk5igtpO1EUn+tC97HSO
	H4ZH3sAzHwg5yrH1Ndj2H+6QPBNFoYdFoyGHI/hpGvLMvGAAlAdMj9EY+AakxDvMYuZEaMr8zz5
	DSJnGNjPR24nT+FMlzJKCqK73aBhxjLK041Kr4exa4XLSJJ2iYJ7pol+lBpqqs11JsgoQZzoyNZ
	O2zyMVwvUgSEDtdlXoiyqc35p10jmSzJkm5h9Iq1WfrnQGYm8Y6vcZhZTvIznvRGpEDSVQ9Ii4g
	PQVGc35KzgId5bUqcKrwV/pgKeruIlc00zUDEp50agZOFkYRE9BALrqxd9wcitHGgltEKH+69ts
	vt+Z8wijtRxyihntzeMGVPhVy6oZvUrLw7Zh0l9ASwtmOBL8ARtTc0SEjH4gyW0c/ZCrhOIaNrO
	NZC60fO7sX/jcTPUXIXrz0vyL5SraJjfjqwtneBUKKfM4DtsrN4RcdzvwAzuSXoczeuFqdXnMvd
	L8VfGWCyu3pwdGS2HJ4z6dylVN8T3v/56GPDVXwu1tv1wMaXpPtL/ILk9IGuvhKWwlxojg0euf2
	WNk83D7084OL6XriG0e70mXWN9X6Qsg5Bvv3sFOxSOgx5u3D7ZB2Jw0vkV7uhTriFC7ligzylew
	u2JQ4X9WvTorPKMTqV79/smps2RaIo6pl26cmbE2KdHU07pLey2PjvOS0mbJw9vl1Hf3um
X-Received: by 2002:ac8:5d91:0:b0:535:157b:ea22 with SMTP id d75a77b69052e-5602fdc92a4mr524051cf.40.1797275860465;
        Mon, 14 Dec 2026 11:17:40 -0800 (PST)
Received: from fedora (ec2-52-70-167-183.compute-1.amazonaws.com. [52.70.167.183])
        by smtp.gmail.com with ESMTPSA id d75a77b69052e-55f2fd49a91sm47384401cf.13.2026.12.14.11.17.40
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 11:17:40 -0800 (PST)
From: Stephen Smalley <stephen.smalley.work@gmail.com>
To: selinux@vger.kernel.org
Cc: Stephen Smalley <stephen.smalley.work@gmail.com>
Subject: [RFC PATCH 03/33] libselinux: recompile precompiled regexes that use the old anchoring
Date: Mon, 14 Dec 2026 14:16:31 -0500
Message-ID: <20261214191702.217800-3-stephen.smalley.work@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261214191702.217800-1-stephen.smalley.work@gmail.com>
References: <20261214191702.217800-1-stephen.smalley.work@gmail.com>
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

Commit c42116d304b6 ("libselinux: fix incorrect regexp anchoring")
moved the anchoring of file context regexes out of the pattern string
("^regex$") and into the compile options (PCRE2_EXTRA_MATCH_LINE and
PCRE2_DOLLAR_ENDONLY for PCRE2, PCRE_DOLLAR_ENDONLY for PCRE1). But
regex_load_mmap() still installs the serialized code from a
file_contexts.bin as is. Neither the file format version nor the PCRE
version and architecture strings changed. So with a .bin compiled by
libselinux 3.8 through 3.11, "$" still matches before a trailing
newline and a top-level "|" still splits the anchors. For example, the
entry "/home/[^/]+/\.ssh(/.*)?" labels "/home/alice/.ssh\n" ssh_home_t
until the .bin is regenerated.

Read the compile options of the loaded code. If the DOLLAR_ENDONLY
option is missing, discard the code and leave regex_compiled false.
The regex is then compiled from its string on first use, the same path
already taken on a PCRE2 version mismatch. Current .bin files are not
affected, and the file format is unchanged; bumping the format version
instead would make new files unreadable by older libselinux. A stale
.bin stays loadable but loses the speed-up of precompiled regexes until
it is regenerated.

The PCRE1 change was only reviewed by reading it; it has not been
built or run against PCRE1.

Add test_precompiled_regex_anchoring.c. It writes a version 6 .bin with
regexes serialized both the old and the current way and checks lookups
through selabel_lookup_raw(); it fails without this fix.

Fixes: c42116d304b6 ("libselinux: fix incorrect regexp anchoring")
Reference: ANT-2026-01OTXRZO
Signed-off-by: Stephen Smalley <stephen.smalley.work@gmail.com>
---
 libselinux/src/regex.c                        |  46 +++-
 libselinux/tests/.gitignore                   |   1 +
 libselinux/tests/Makefile                     |   7 +-
 .../tests/test_precompiled_regex_anchoring.c  | 212 ++++++++++++++++++
 4 files changed, 260 insertions(+), 6 deletions(-)
 create mode 100644 libselinux/tests/test_precompiled_regex_anchoring.c

diff --git a/libselinux/src/regex.c b/libselinux/src/regex.c
index 8fbce202403a..1e54cb1cd3ee 100644
--- a/libselinux/src/regex.c
+++ b/libselinux/src/regex.c
@@ -163,7 +163,7 @@ int regex_load_mmap(struct mmap_area *mmap_area, struct regex_data **regex,
 		    int do_load_precompregex, bool jit, bool *regex_compiled)
 {
 	int rc;
-	uint32_t data_u32, entry_len;
+	uint32_t data_u32, entry_len, options;
 
 	*regex_compiled = false;
 	rc = next_entry(&data_u32, mmap_area, sizeof(uint32_t));
@@ -194,11 +194,29 @@ int regex_load_mmap(struct mmap_area *mmap_area, struct regex_data **regex,
 		if (rc != 1)
 			goto err;
 
-		if (jit)
-			(void)pcre2_jit_compile((*regex)->regex,
-						PCRE2_JIT_COMPLETE);
+		/*
+		 * regex_prepare_data() anchors through the compile options.
+		 * Code serialized by a libselinux that still anchored as
+		 * ^pattern$ lacks PCRE2_DOLLAR_ENDONLY and matches
+		 * differently, but is stored in the same file format. Do
+		 * not use it; the regex is then compiled from its string
+		 * on first use.
+		 */
+		rc = pcre2_pattern_info((*regex)->regex, PCRE2_INFO_ARGOPTIONS,
+					&options);
+		if (rc < 0)
+			goto err;
+
+		if (options & PCRE2_DOLLAR_ENDONLY) {
+			if (jit)
+				(void)pcre2_jit_compile((*regex)->regex,
+							PCRE2_JIT_COMPLETE);
 
-		*regex_compiled = true;
+			*regex_compiled = true;
+		} else {
+			regex_data_free(*regex);
+			*regex = NULL;
+		}
 	}
 
 	/* and skip the decoded bit */
@@ -491,6 +509,7 @@ int regex_load_mmap(struct mmap_area *mmap_area, struct regex_data **regex,
 	int rc;
 	uint32_t data_u32, entry_len;
 	size_t info_len;
+	unsigned long options;
 
 	rc = next_entry(&data_u32, mmap_area, sizeof(uint32_t));
 	if (rc < 0)
@@ -538,6 +557,23 @@ int regex_load_mmap(struct mmap_area *mmap_area, struct regex_data **regex,
 			goto err;
 	}
 
+	/*
+	 * regex_prepare_data() sets PCRE_DOLLAR_ENDONLY since it anchors as
+	 * \A(?:pattern)\z. Code written by a libselinux that still anchored
+	 * as ^pattern$ lacks it and matches differently, but is stored in
+	 * the same file format. Do not use it; the regex is then compiled
+	 * from its string on first use.
+	 */
+	rc = pcre_fullinfo((*regex)->regex, NULL, PCRE_INFO_OPTIONS, &options);
+	if (rc < 0)
+		goto err;
+
+	if (!(options & PCRE_DOLLAR_ENDONLY)) {
+		regex_data_free(*regex);
+		*regex = NULL;
+		return 0;
+	}
+
 	*regex_compiled = true;
 	return 0;
 
diff --git a/libselinux/tests/.gitignore b/libselinux/tests/.gitignore
index cb38cf4ee766..407f2d51674a 100644
--- a/libselinux/tests/.gitignore
+++ b/libselinux/tests/.gitignore
@@ -20,5 +20,6 @@ test-restorecon-digest
 /test-descendant-oom
 /test-regex-context-lifetime
 /test-regex-context-exit
+/test-precompiled-regex-anchoring
 /test-context-level
 /test-avc-stale-locks
diff --git a/libselinux/tests/Makefile b/libselinux/tests/Makefile
index 013d4abd175c..38f6ed7c7b40 100644
--- a/libselinux/tests/Makefile
+++ b/libselinux/tests/Makefile
@@ -26,7 +26,7 @@ test: test-context-level
 test-context-level: test_context_level.c ../src/libselinux.a
 	$(CC) $(CPPFLAGS) $(CFLAGS) $(LDFLAGS) -o $@ $^ -Wl,--wrap=getcon,--wrap=security_check_context,--wrap=context_new,--wrap=context_range_set,--wrap=context_to_str $(PCRE_LDLIBS) -ldl -pthread
 
-test: test-restorecon-digest test-restorecon-errors test-restorecon-errno test-restorecon-exclude test-restorecon-xdev test-label-init-oom test-label-merge test-substitution-hash test-substitution-restorecon test-readable-fallback test-digest-inputs test-load-policy-version test-auxiliary-duplicates test-android-specfiles test-regex-tls test-policy-root-boundary test-match-limit test-avc-lock-failure test-descendant-oom test-regex-context-lifetime test-avc-stale-locks test-regex-context-exit
+test: test-restorecon-digest test-restorecon-errors test-restorecon-errno test-restorecon-exclude test-restorecon-xdev test-label-init-oom test-label-merge test-substitution-hash test-substitution-restorecon test-readable-fallback test-digest-inputs test-load-policy-version test-auxiliary-duplicates test-android-specfiles test-regex-tls test-policy-root-boundary test-match-limit test-avc-lock-failure test-descendant-oom test-regex-context-lifetime test-avc-stale-locks test-regex-context-exit test-precompiled-regex-anchoring
 	./test-restorecon-digest
 	./test-restorecon-errors
 	./test-restorecon-errno
@@ -49,6 +49,7 @@ test: test-restorecon-digest test-restorecon-errors test-restorecon-errno test-r
 	./test-descendant-oom
 	./test-regex-context-lifetime ../src/libselinux.so.1
 	./test-regex-context-exit
+	./test-precompiled-regex-anchoring
 	./test-context-level
 	./test-avc-stale-locks
 
@@ -66,6 +67,7 @@ clean:
 	rm -f test-regex-context-lifetime
 	rm -f test-avc-stale-locks
 	rm -f test-regex-context-exit
+	rm -f test-precompiled-regex-anchoring
 
 test-restorecon-exclude: test_restorecon_exclude.c ../src/libselinux.a
 	$(CC) $(CPPFLAGS) $(CFLAGS) $(LDFLAGS) -o $@ $^ $(addprefix -Wl$(COMMA)--wrap=,$(EXCLUDE_WRAPS)) $(PCRE_LDLIBS) -ldl -pthread
@@ -125,3 +127,6 @@ test-regex-context-lifetime: test_regex_context_lifetime.c
 
 test-regex-context-exit: test_regex_context_exit.c ../src/libselinux.a
 	$(CC) $(CPPFLAGS) $(CFLAGS) $(LDFLAGS) -o $@ $^ -Wl,--wrap=pcre2_compile_8,--wrap=pcre2_match_8,--wrap=pcre2_compile_context_free_8,--wrap=pcre2_match_context_free_8 $(PCRE_LDLIBS) -ldl -pthread
+
+test-precompiled-regex-anchoring: test_precompiled_regex_anchoring.c ../src/libselinux.a
+	$(CC) $(CPPFLAGS) $(CFLAGS) -DUSE_PCRE2 -DPCRE2_CODE_UNIT_WIDTH=8 $(LDFLAGS) -o $@ $^ $(PCRE_LDLIBS) -ldl -pthread
diff --git a/libselinux/tests/test_precompiled_regex_anchoring.c b/libselinux/tests/test_precompiled_regex_anchoring.c
new file mode 100644
index 000000000000..0799fafd75f2
--- /dev/null
+++ b/libselinux/tests/test_precompiled_regex_anchoring.c
@@ -0,0 +1,212 @@
+/* SPDX-License-Identifier: CC0-1.0 */
+/*
+ * A compiled fcontext file stores each regex as its string plus serialized
+ * PCRE2 code. libselinux 3.8 to 3.11 compiled that code from "^regex$", which
+ * also matches a path with a trailing newline and lets a top-level | split
+ * the anchors. Such a file has the same format version as a current one, so
+ * check that its code is not used for matching, while code serialized by the
+ * current library still is.
+ */
+#define _GNU_SOURCE
+#undef NDEBUG
+#include <assert.h>
+#include <endian.h>
+#include <stdio.h>
+#include <stdlib.h>
+#include <string.h>
+#include <unistd.h>
+#include <selinux/label.h>
+#include <selinux/selinux.h>
+#include "label_file.h"
+#include "regex.h"
+
+static const struct {
+	const char *regex_str; /* regex as written in file_contexts */
+	const char *code; /* regex the serialized code is compiled from */
+	const char *type;
+} specs[] = {
+	{ "/.*", "/.*", "default_t" },
+	{ "/home/[^/]+/.+", "/home/[^/]+/.+", "user_home_t" },
+	{ "/home/[^/]+/\\.ssh(/.*)?", "/home/[^/]+/\\.ssh(/.*)?",
+	  "ssh_home_t" },
+	{ "/srv/.*", "/srv/.*", "var_t" },
+	{ "/srv/www[0-9]|/srv/http", "/srv/www[0-9]|/srv/http", "httpd_t" },
+	/* Code that differs from the string tells which of them is used. */
+	{ "/marker/string.*", "/marker/code.*", "marker_t" },
+};
+
+#define SPECS_NUM (sizeof(specs) / sizeof(specs[0]))
+
+static void put_u8(FILE *fp, uint8_t value)
+{
+	assert(fwrite(&value, sizeof(value), 1, fp) == 1);
+}
+
+static void put_u16(FILE *fp, uint16_t value)
+{
+	value = htobe16(value);
+	assert(fwrite(&value, sizeof(value), 1, fp) == 1);
+}
+
+static void put_u32(FILE *fp, uint32_t value)
+{
+	value = htobe32(value);
+	assert(fwrite(&value, sizeof(value), 1, fp) == 1);
+}
+
+static void put_u64(FILE *fp, uint64_t value)
+{
+	value = htobe64(value);
+	assert(fwrite(&value, sizeof(value), 1, fp) == 1);
+}
+
+static void put_bytes(FILE *fp, const void *bytes, size_t len)
+{
+	assert(fwrite(bytes, 1, len, fp) == len);
+}
+
+/* Serialize the regex the way libselinux 3.8 to 3.11 did. */
+static void put_stale_regex(FILE *fp, const char *pattern)
+{
+	char anchored[64];
+	pcre2_code *code;
+	PCRE2_UCHAR *bytes;
+	PCRE2_SIZE size, offset;
+	int error;
+
+	assert((size_t)snprintf(anchored, sizeof(anchored), "^%s$", pattern) <
+	       sizeof(anchored));
+	code = pcre2_compile((PCRE2_SPTR)anchored, PCRE2_ZERO_TERMINATED,
+			     PCRE2_DOTALL, &error, &offset, NULL);
+	assert(code);
+	assert(pcre2_serialize_encode((const pcre2_code **)&code, 1, &bytes,
+				      &size, NULL) == 1);
+	put_u32(fp, size);
+	put_bytes(fp, bytes, size);
+	pcre2_serialize_free(bytes);
+	pcre2_code_free(code);
+}
+
+/* Serialize the regex the way the library under test does. */
+static void put_current_regex(FILE *fp, const char *pattern)
+{
+	struct regex_error_data error;
+	struct regex_data *regex;
+
+	assert(regex_prepare_data(&regex, pattern, &error, false) == 0);
+	assert(regex_writef(regex, fp, 1) >= 0);
+	regex_data_free(regex);
+}
+
+/* The format is described in utils/sefcontext_compile.c. */
+static void write_bin(const char *path, bool stale)
+{
+	const char *version = regex_version(), *arch = regex_arch_string();
+	FILE *fp = fopen(path, "we");
+	char context[64];
+	size_t prefix_len;
+
+	assert(fp && version && arch);
+	put_u32(fp, SELINUX_MAGIC_COMPILED_FCONTEXT);
+	put_u32(fp, SELINUX_COMPILED_FCONTEXT_MAX_VERS);
+	put_u32(fp, strlen(version));
+	put_bytes(fp, version, strlen(version));
+	put_u32(fp, strlen(arch));
+	put_bytes(fp, arch, strlen(arch));
+	put_u64(fp, SPECS_NUM);
+
+	/* context table */
+	put_u32(fp, SPECS_NUM);
+	for (size_t i = 0; i < SPECS_NUM; i++) {
+		int len = snprintf(context, sizeof(context),
+				   "system_u:object_r:%s:s0", specs[i].type);
+		assert(len > 0 && (size_t)len < sizeof(context));
+		put_u16(fp, len);
+		put_bytes(fp, context, len);
+	}
+
+	/* root node: no stem, no literal specs, all regex specs, no children */
+	put_u16(fp, 1);
+	put_u8(fp, '\0');
+	put_u32(fp, 0);
+	put_u32(fp, SPECS_NUM);
+	for (size_t i = 0; i < SPECS_NUM; i++) {
+		const char *regex_str = specs[i].regex_str;
+
+		assert(regex_has_meta_chars(regex_str, &prefix_len));
+		put_u32(fp, i + 1); /* context table index */
+		put_u32(fp, i + 1); /* line number */
+		put_u16(fp, strlen(regex_str) + 1);
+		put_bytes(fp, regex_str, strlen(regex_str) + 1);
+		put_u16(fp, prefix_len);
+		put_u8(fp, LABEL_FILE_KIND_ALL);
+		if (stale)
+			put_stale_regex(fp, specs[i].code);
+		else
+			put_current_regex(fp, specs[i].code);
+	}
+	put_u32(fp, 0);
+	assert(fclose(fp) == 0);
+}
+
+static void lookup(struct selabel_handle *handle, const char *path,
+		   const char *type)
+{
+	char expected[64];
+	char *context = NULL;
+
+	assert(snprintf(expected, sizeof(expected), "system_u:object_r:%s:s0",
+			type) > 0);
+	assert(selabel_lookup_raw(handle, &context, path, 0) == 0);
+	if (strcmp(context, expected)) {
+		fprintf(stderr, "lookup of '%s': expected %s, got %s\n", path,
+			expected, context);
+		abort();
+	}
+	freecon(context);
+}
+
+int main(void)
+{
+	char dir[] = "/tmp/selinux-regex-anchoring-XXXXXX";
+	char path[64], bin[64];
+	struct selinux_opt opt = { SELABEL_OPT_PATH, path };
+	unsigned int cases = 0;
+
+	assert(mkdtemp(dir));
+	assert(snprintf(path, sizeof(path), "%s/file_contexts", dir) > 0);
+	assert(snprintf(bin, sizeof(bin), "%s.bin", path) > 0);
+
+	for (int stale = 0; stale < 2; stale++) {
+		struct selabel_handle *handle;
+
+		/* Only the compiled file exists, so that one gets loaded. */
+		write_bin(bin, stale);
+		handle = selabel_open(SELABEL_CTX_FILE, &opt, 1);
+		assert(handle);
+
+		lookup(handle, "/home/alice/.ssh", "ssh_home_t");
+		lookup(handle, "/home/alice/.ssh/id", "ssh_home_t");
+		lookup(handle, "/srv/www1", "httpd_t");
+		lookup(handle, "/srv/http", "httpd_t");
+
+		/* "^regex$" matches these as well, the regex does not. */
+		lookup(handle, "/home/alice/.ssh\n", "user_home_t");
+		lookup(handle, "/srv/www1.evil", "var_t");
+		lookup(handle, "/mnt/srv/http", "default_t");
+
+		/* Current code is used as is, stale code is compiled anew. */
+		lookup(handle, "/marker/code",
+		       stale ? "default_t" : "marker_t");
+		lookup(handle, "/marker/string",
+		       stale ? "marker_t" : "default_t");
+
+		selabel_close(handle);
+		assert(unlink(bin) == 0);
+		cases++;
+	}
+
+	assert(rmdir(dir) == 0);
+	printf("Precompiled regex anchoring: %u cases passed.\n", cases);
+	return 0;
+}
-- 
2.56.1

