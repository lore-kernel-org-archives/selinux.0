Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.219.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797437734;
	b=vyA1zhJyG5hra1GXa06UVYZIpL6b/UTJf7+Z0AD9N6Bb9p/AkMkSP6c/4dWPMAIvmbAw
	 1t4CsooSApsjt62ly9lIZd1DWcSWgwmrDLST2JfQSkTBd93zJSaB1rhdEOCe+ePtId4RD
	 L+NKq901usSdeMKRLRAEfnrBSmiAOqBvt/E4sWgyl1N31Op89dsEpTacOERswUhN2POhb
	 BCakiPVcUl4mXwvXYnJHwf6TAPQX6ipWAipPDDYWruwzVot1G/LYoCOOA9TnwTgBVWXWn
	 3zhT3ebaKGsX7lP1c9NQvq+AzaK+my4QOjvCCBsoYXw4SklZFeKPOsVAdLViZsTDPOQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797437734;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=iIUuLMAIwJcoMT18c/NZ/tWl4htCZIOfFueOMsy0zSc=;
	b=GQCXIslOrw+gO7LHtyYu11IirX+YH3NiCgZ7+Uosmp6yYc8waRHCFo4A3fe+keJ/mtOA
	 le3VVYrF8Pmf3bt64x+TgRZYjjGLqcT3aBVmpNcFe8nlBW9bSJKdyB0fuTxPkFldpBAJw
	 eght0JWumWrp+hA4aDPwDvP27LI+Ipwhb2a3aHZGKcMmA2R544f3A1ZC/rqYa9Sb3OSqj
	 sYMiXCSfjNASq2x8XarYImFHwQOFkCzqJi5Rf8p6dnVO2bvlo7weEQ+8e2OqIykq6GSvg
	 h5/bQbOGVIA5qOVi2FOJYUsNsZOIWbHW6JC8tJc/kTzHhKRvvTSDbA/BDUC90Yr6F4A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=V+Bhh2R0;
	arc=none smtp.remote-ip=209.85.219.52
Received: from mail-qv1-f52.google.com (mail-qv1-f52.google.com [209.85.219.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 08AC4606A324
	for <selinux@vger.kernel.org>; Wed, 16 Dec 2026 16:15:33 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 08AC4606A324
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=V+Bhh2R0
Received: by mail-qv1-f52.google.com with SMTP id 6a1803df08f44-92106d5371dso2038126d6.1
        for <selinux@vger.kernel.org>; Wed, 16 Dec 2026 08:15:33 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797437733; x=1798042533; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=iIUuLMAIwJcoMT18c/NZ/tWl4htCZIOfFueOMsy0zSc=;
        b=V+Bhh2R0iW+ErDWpqe/26qR6MApIVk90+Dkk8dXmvFh7uv9si+fsWzx+Ul5aC++kvM
         spih6CcciwiUQd58yXb3qs13QJgTNsWqiqdC1xYM/QejMFhgtRxFdFOszTky72yGAkM4
         jqpWTJXd56KF8+4grPNLzm3Oac1lNnLD4IBRsaPmqt24f4BsB9ONlMVl50VMtiDBn6W7
         omTVsSgZzjWYxfBULqv1epcNc9L5Ukkd1IZ9L5hdTUxFWkK3tIgBNlFYAA+ZP3EAfBj4
         VhHxH/h2kWU7jvD6atYXUYIl7x+rYVHNa6Oc+lkPkmX68qj8XXs6UD0jyHwsxdbfTyNP
         TlYw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797437733; x=1798042533;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=iIUuLMAIwJcoMT18c/NZ/tWl4htCZIOfFueOMsy0zSc=;
        b=DLjv9BHuPXSiNbollxcTpkKvdMA5ScqTb4nvPmlA2gjmeR9wuunKtt5JTwCPgRXmU9
         REb0PiTS/7zE0T/XQG9rUZFNosuIvm5itAYcXDiTc7NlyPqVBFYWqJmw2TffZ5lr9RaO
         u+fvMEfzQMwakpWUmnwR8WfEOkLkBc2IUEkKVvIOGwBxXneX0rMSPVa6SLiYjKrrMWhy
         xRU8QJoahMB0Lb8tnC5RYQuSkoJ+0K4enAXN+y6m3gwFRQsm0fnS3GA2RSaq+TZza6Ys
         6s1FoT1iusXgQsJEdaKFiR0Avq7J5nDJg6mZBspWghlHBHOk2V6FIiQ04sDSJkoqKnp1
         RVkw==
X-Gm-Message-State: AB4q+uHfpuF/mV6piXwLqtGj/7apKf7eLYP5XU8SiL6BB1ezvV2Fx8ER
	veKKU+8f3mEeQuOyr0K1WRouFS2yLXHlE6G7jwhCNohwi53fHQslgO25udP87bDc
X-Gm-Gg: AZFdTZf4YwRb9B5uDGgsOVbPFNYjug7ub1jV3oO7vx1fhlhASHg1LGBgSFzVo1ZrVhu
	QJIWkcVlvsLF17h8MPirfDu1PBDovU8Knry/52gC/sHZP66jtpZb9/ayhaSigZtjl9i5PcYSafb
	uCXpSaJo8qMCzCGAVOJKGWNFPaIR9QB6gIyh03R0CljQtaqCy11ZYiYgkfCdCqza/7n8CleTCu1
	DBaXxZYCvsGne+hA2oWN1dMzW+72qh2J1AgAJ2p3TUzcFZPGgGIEHv6ZJFZTT7CgDp3TbjcgxNC
	sRg3Gd4gOIVcvAnsJGhSGaq6YG/O8Jj4+SZXaelduV2mJt7NR2IjnznQTm6Fx2t/JqmAoZPVZ69
	rNirrgrQDC/+DhHxh1U5nvW9KvK9MwnHpyFJxaT5jCapULIUDX2ICiIhFRcREn/kcgaCPPl/N6g
	fNAkC193s4hJIHiM+yH+DioNVV3heG8HX6JW64YZhh4L6Xu2CyHgiv6EQ1z9EoFFcf9wowXk+X/
	d6OKjqg4ln1Kostio2NMMUWP/CLTtGNJ5jp4LG3hdwZ3sfPy6oemH1USoGi6uZKxEKK3RIRHiji
	yCmBcc4aZyoWKy2KK/316j4OROBidbi1C1nqDKKGt0fLQyIuQP4cfI7343F2PEPvWRMwLVz50XB
	SH/bX56U3pRKcDSEYTyMRlqO+1CrtAUgOqQ7EltMUq4gRCIXTNzxxvL8NcmLqzitLEjEM/qv4mF
	YF/cp7v2a4nXlfGiGhqahnbXrSxoWqK3vL89e6SOsMQWhEqM00Su3TRDSNZ+gRR2H2On8O
X-Received: by 2002:a05:6214:3f84:b0:921:8254:7a84 with SMTP id 6a1803df08f44-9244720f572mr8866676d6.23.1797437732712;
        Wed, 16 Dec 2026 08:15:32 -0800 (PST)
Received: from fedora (ec2-52-70-167-183.compute-1.amazonaws.com. [52.70.167.183])
        by smtp.gmail.com with ESMTPSA id 6a1803df08f44-924358474acsm21417566d6.35.2026.12.16.08.15.32
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 08:15:32 -0800 (PST)
From: Stephen Smalley <stephen.smalley.work@gmail.com>
To: selinux@vger.kernel.org
Cc: plautrba@redhat.com,
	omosnacek@gmail.com,
	jason@perfinion.com,
	jwcart2@gmail.com,
	cathy.hu@suse.com,
	Stephen Smalley <stephen.smalley.work@gmail.com>
Subject: [PATCH v4 08/34] libselinux: recompile precompiled regexes that use the old anchoring
Date: Wed, 16 Dec 2026 11:14:43 -0500
Message-ID: <20261216161510.920406-8-stephen.smalley.work@gmail.com>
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
index e294bb85782e..0e57e5c83acb 100644
--- a/libselinux/tests/.gitignore
+++ b/libselinux/tests/.gitignore
@@ -20,6 +20,7 @@ test-restorecon-digest
 /test-descendant-oom
 /test-regex-context-lifetime
 /test-regex-context-exit
+/test-precompiled-regex-anchoring
 /test-context-level
 /test-label-fallback
 /test-avc-stale-locks
diff --git a/libselinux/tests/Makefile b/libselinux/tests/Makefile
index 7aff89fc5c0b..8256ee23b7b2 100644
--- a/libselinux/tests/Makefile
+++ b/libselinux/tests/Makefile
@@ -26,7 +26,7 @@ test: test-context-level
 test-context-level: test_context_level.c ../src/libselinux.a
 	$(CC) $(CPPFLAGS) $(CFLAGS) $(LDFLAGS) -o $@ $^ -Wl,--wrap=getcon,--wrap=security_check_context,--wrap=context_new,--wrap=context_range_set,--wrap=context_to_str $(PCRE_LDLIBS) -ldl -pthread
 
-test: test-restorecon-digest test-restorecon-errors test-restorecon-errno test-restorecon-exclude test-restorecon-xdev test-label-init-oom test-label-merge test-substitution-hash test-substitution-restorecon test-readable-fallback test-digest-inputs test-load-policy-version test-auxiliary-duplicates test-android-specfiles test-regex-tls test-policy-root-boundary test-match-limit test-avc-lock-failure test-descendant-oom test-regex-context-lifetime test-avc-stale-locks test-check-access-unknown test-regex-context-exit
+test: test-restorecon-digest test-restorecon-errors test-restorecon-errno test-restorecon-exclude test-restorecon-xdev test-label-init-oom test-label-merge test-substitution-hash test-substitution-restorecon test-readable-fallback test-digest-inputs test-load-policy-version test-auxiliary-duplicates test-android-specfiles test-regex-tls test-policy-root-boundary test-match-limit test-avc-lock-failure test-descendant-oom test-regex-context-lifetime test-avc-stale-locks test-check-access-unknown test-regex-context-exit test-precompiled-regex-anchoring
 	./test-restorecon-digest
 	./test-restorecon-errors
 	./test-restorecon-errno
@@ -50,6 +50,7 @@ test: test-restorecon-digest test-restorecon-errors test-restorecon-errno test-r
 	./test-descendant-oom
 	./test-regex-context-lifetime ../src/libselinux.so.1
 	./test-regex-context-exit
+	./test-precompiled-regex-anchoring
 	./test-context-level
 	./test-avc-stale-locks
 	./test-check-access-unknown
@@ -70,6 +71,7 @@ clean:
 	rm -f test-avc-stale-locks
 	rm -f test-check-access-unknown
 	rm -f test-regex-context-exit
+	rm -f test-precompiled-regex-anchoring
 
 test-restorecon-exclude: test_restorecon_exclude.c ../src/libselinux.a
 	$(CC) $(CPPFLAGS) $(CFLAGS) $(LDFLAGS) -o $@ $^ $(addprefix -Wl$(COMMA)--wrap=,$(EXCLUDE_WRAPS)) $(PCRE_LDLIBS) -ldl -pthread
@@ -136,3 +138,6 @@ test-regex-context-lifetime: test_regex_context_lifetime.c
 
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

