Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.160.179
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798656426;
	b=i9ZTzF4LV8pJgp4t8EhHHPFRwoRTPtK8AQ6kT8pKcJmmTXsgqgG93GIKCAnwy2FFP2al
	 UqGhGNHNJDQgkRoyz5hGTNP3lBYHc5yFdDRnibi1w6Rj2jX0tjJ16GFzb67tCfkjr4EZe
	 XyFP8Uun3LWsb2x7vcktvwSt78PQ+pd7GLevoYM4iJEGojpvZ+ucVWiSagNkssaPKc4Mv
	 t0ZORGajJMRPlvKhOzdAjGFFIZ++4yfac1Xef0C4a+I9QspOHV8UMknRxafutTylp0rBQ
	 L5VnbXtZq9JXBfCx+Txe1T7fHAoB+fJboha6LoA6Ff/iyGQbrkzrEXh2cWlaWiMFgdQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798656426;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=m61Nwd1wZYO/7e8pkeiqWAA9X42s4PxPjcxebZQoUX8=;
	b=BjoLiwnrYQ5nlZuMGXR82B3ybBGSZBHbh2VR9Vw/6TtyR3zuHoRnWMSN5N4nCXWlPCeo
	 /pnyjFAiPVPBAVtDbYCWDJDkUs1DgVC49TwQg7saXWxhWUVttKh1J69HyinMlqk0A8DQn
	 MB/nixZvE2wqY5kOQcAOUnCQuuxd16cWTuvVWotkrKpWiB2H4ERR1Lp2FzxYGUUehZiCm
	 Onw/xADSeYPuUyygxPvOq/ybHQrL39ncktGqAqV/ZOEA3jdHHW2NTXxYoNIL2uppJZPrx
	 hZntAmHDeDFXnRF0sKrTCDBlBjjofSdFRMrVVGqXSMWfn25J2fzESZv9WvsQVk70Yog==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=R6hTj2fN;
	arc=none smtp.remote-ip=209.85.160.179
Received: from mail-qt1-f179.google.com (mail-qt1-f179.google.com [209.85.160.179])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 31033606A68A
	for <selinux@vger.kernel.org>; Wed, 30 Dec 2026 18:47:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 31033606A68A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=R6hTj2fN
Received: by mail-qt1-f179.google.com with SMTP id d75a77b69052e-55f5dd35dd8so74240551cf.2
        for <selinux@vger.kernel.org>; Wed, 30 Dec 2026 10:47:05 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798656425; x=1799261225; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=m61Nwd1wZYO/7e8pkeiqWAA9X42s4PxPjcxebZQoUX8=;
        b=R6hTj2fN4O2mjI2SXYvoP9fjsfOg90y7x0amDLwmj6109BRZX6QrdBH9M12rK7lwWP
         qbDtKEJphBtTdeSSMbyiNir7/QCG6a/7Aup4pkTNktfj/Y8XynnCmhc3fjwwXSCe+4Bm
         YG0SUu55VB8IXZd5Ad5ON+eLPWl8BWuwNDhZPLkMKyQ+X2unhahEQaWq8MsPS9XS1EC1
         utB34ix+fwhC8DeSTGW9a29RtUYW7Mu+MqQCXkOzuxnRzzUNdToSUgBWDX6Oa9W9AONz
         J5UeUzeczon65DSqS7fKCM4NAXiEYEtULeArjvD2Ii549lOA6/hxfxvS2l8F64Co+JRG
         g5eQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798656425; x=1799261225;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=m61Nwd1wZYO/7e8pkeiqWAA9X42s4PxPjcxebZQoUX8=;
        b=Uu6YXoHNRIG9OflFNAqzxvmp2Od29CFlUtdMANhjWSS8WEm9SWYn4NLFSwf61aSK5m
         6g5D41wMKEXm0mYBiqCV3OmQacthym6jAOA4rtbZo7GrCB47/MIGCDaSywVcct6ewz+O
         5/Ri46ZXzvJeTScLV+MXCa/n8571r2lU1KWsQ84kozAVg2Hk0UarWiqkQLceMUFjPHX7
         cA3FdfVdKu1vNIa0/t6CuzZXsFcsrUNKe0fKjae0QKNgnqUMtKade2PeakM67EkovBvu
         b2BClC9u9e8fHS7tbMNIHFuz8hQ3BKiYmyi2fBzDLP34ZfSSDNjkhWyEgtRvx3Tzsv3V
         w+WQ==
X-Gm-Message-State: AB4q+uGem3u6zhBqY2WyYtdJn21VwJhTDOghNI8CuCXDIaEzysqAfgFI
	nokcmBrobR8OhsEM7Qg30QHmvMJya8VwSaQP+cU8vGxiib3b1qxjhoqN678d9oJv
X-Gm-Gg: AZFdTZdaVvnbujZmAPF0+Jl02KLsaNkCE6gtCQtC2Zqn/gDzHYa685NMqysofgZRjrO
	4givPVqVbhNDojqiE9qwQ70n4IprNRZ1h3XlFEkqJC5h5RPRQ1I104IC4CP8Qix0y2jQLad0uBF
	Xqycp7ag7NtPVmH0v8AkUUO41A8oqILu1FARQ7U47xRDqxpOhFCL6dDR01JYA3qDLFWAuEjzrcg
	FUYG4TeRbHAtZR7uyYy2h89cSZ7b5EPrZKsoSEtZBckAdylZl4YOOE3qM8R871/tVgNa5KPFH0t
	SIYfdJL/KLZGqfmkxfnvZTOC8TsLWzoegwyzWuSVqxjOzurwscE+pRVBg0Ej/SUFRkdfBD3FgEp
	UcHtVGyYalspD/HAnKHS+bHST4AKnyEEyv5bPbKbeyHj9Or8n3wKmLQYmkg0lYCA3fo44SKkLcN
	thvVklZIlAW+jF2nGxIdVdv0ZmAeOPCCQEl4U7vJmK9gSpDplk0HJCxZWTVia1/4U7PxVsVMgo/
	L4a7M4UeWP7KLNqzT+3fJ7z4UNdSDDKpqJ0jEtvqplctbpZkhw+GhTmoRZh819EkewRaKEafiF+
	xeOCb3klmN3VzII7Bd/cOdeGEtvV416wRkxCcJmvA4U/CE75K8gOgJADaiRK6a0z8NbpFoumN1r
	GK0fSyoG07RZt6MgFZ3ufFf/srKO6+J1TgKiVj57WSQ1bMezXixID+S5A/gYx+MnivaEYwxlk/r
	fwuFRZybdTet1b+TotahFlZCczRZMecREPdbyvnWkQrPlpGZtF7uNemXKxsDV8V4qsPBKW
X-Received: by 2002:a05:620a:5390:20b0:956:3819:eda3 with SMTP id af79cd13be357-9563819ee0bmr3249801485a.7.1798656424963;
        Wed, 30 Dec 2026 10:47:04 -0800 (PST)
Received: from fedora (ec2-52-70-167-183.compute-1.amazonaws.com. [52.70.167.183])
        by smtp.gmail.com with ESMTPSA id af79cd13be357-951df522e35sm2620719085a.24.2026.12.30.10.47.04
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 30 Dec 2026 10:47:04 -0800 (PST)
From: Stephen Smalley <stephen.smalley.work@gmail.com>
To: selinux@vger.kernel.org
Cc: plautrba@redhat.com,
	omosnacek@gmail.com,
	jason@perfinion.com,
	jwcart2@gmail.com,
	cathy.hu@suse.com,
	Inanna Malick <inanna@recursion.wtf>
Subject: [PATCH v2 1/2] mcstrans: cache only canonical translated levels from client requests
Date: Wed, 30 Dec 2026 13:46:29 -0500
Message-ID: <20261230184629.4049328-2-stephen.smalley.work@gmail.com>
X-Mailer: git-send-email 2.56.1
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

From: Inanna Malick <inanna@recursion.wtf>

Commits 357afe0f82d5 ("mcstrans: cache only canonical raw levels from
client requests") and 932a0a575e65 ("mcstrans: cache computed
translations only in the requested direction") restricted
trans_context() to caching only canonical raw spellings so noncanonical
variants cannot consume cache entries.

In level_in_domain(), the to_raw path still passes client-supplied
translated strings directly to add_cache(..., TRANS_TO_RAW) for single
levels and for both halves of a range. Because compute_raw_from_trans()
matches base classifications and modifier words case-insensitively,
trims configured whitespace, drops stray separators, and ignores
remaining non-alphanumeric bytes, an unprivileged local client over the
world-accessible /var/run/setrans/.setrans-unix socket can supply up to
CACHE_MAX_ENTRIES (65536) distinct noncanonical spellings of a single
level (up to MAX_DATA_BUF = 4096 bytes each). This pins roughly 245 MiB
of un-evicted heap memory per domain in mcstransd and saturates the
shared domain->cache_entries limit, disabling caching for both
raw_to_trans and trans_to_raw lookups for all clients in that domain.

Mirror add_cache_from_raw() with add_cache_from_trans(), caching a
computed translated level in trans_to_raw only when it matches the
canonical translation for the computed raw level.

Signed-off-by: Inanna Malick <inanna@recursion.wtf>
---
patch 1/2 is unchanged from v1; only patch 2/2 changes.

 mcstrans/src/mcstrans.c                     |  30 +++-
 mcstrans/tests/.gitignore                   |   1 +
 mcstrans/tests/Makefile                     |   7 +
 mcstrans/tests/test_trans_cache_canonical.c | 184 ++++++++++++++++++++
 4 files changed, 221 insertions(+), 1 deletion(-)
 create mode 100644 mcstrans/tests/test_trans_cache_canonical.c

diff --git a/mcstrans/src/mcstrans.c b/mcstrans/src/mcstrans.c
index 6626504cb2b3..8e39492b5b1a 100644
--- a/mcstrans/src/mcstrans.c
+++ b/mcstrans/src/mcstrans.c
@@ -2001,6 +2001,34 @@ static int add_cache_from_raw(domain_t *domain, char *raw, char *trans)
 	return rc;
 }
 
+/*
+ * Cache a raw level computed for a translated level taken from a client
+ * request. Keep noncanonical variants from consuming additional cache entries.
+ */
+static int add_cache_from_trans(domain_t *domain, const char *raw,
+				const char *trans)
+{
+	int rc = 0;
+	const char *cached;
+	char *canonical;
+
+	if (domain->cache_entries >= CACHE_MAX_ENTRIES)
+		return 0;
+
+	cached = find_in_table(domain->raw_to_trans, raw);
+	if (cached) {
+		if (!strcmp(cached, trans))
+			rc = add_cache(domain, raw, trans, TRANS_TO_RAW);
+		return rc;
+	}
+
+	canonical = compute_trans_from_raw(raw, domain);
+	if (canonical && !strcmp(canonical, trans))
+		rc = add_cache(domain, raw, trans, TRANS_TO_RAW);
+	free(canonical);
+	return rc;
+}
+
 /*
  * Compare two raw levels by value.  Return 1 if they are the same level,
  * 0 if they are different levels and -1 if either is not a raw level.
@@ -2084,7 +2112,7 @@ static int level_in_domain(domain_t *domain, char *level, bool to_raw,
 		 * not be cached as a single level.
 		 */
 		if (*out && !strchr(level, '-'))
-			rc = add_cache(domain, *out, level, TRANS_TO_RAW);
+			rc = add_cache_from_trans(domain, *out, level);
 	} else {
 		*out = compute_trans_from_raw(level, domain);
 		if (*out)
diff --git a/mcstrans/tests/.gitignore b/mcstrans/tests/.gitignore
index af4f0c2cd5f5..1154b40b9cbe 100644
--- a/mcstrans/tests/.gitignore
+++ b/mcstrans/tests/.gitignore
@@ -11,3 +11,4 @@
 /test-whitespace
 /test-domains-range
 /test-stray-separators
+/test-trans-cache-canonical
diff --git a/mcstrans/tests/Makefile b/mcstrans/tests/Makefile
index 4a0ab2252cd3..d4157cba8030 100644
--- a/mcstrans/tests/Makefile
+++ b/mcstrans/tests/Makefile
@@ -27,6 +27,7 @@ test: test-color-range-error test-include test-read-back test-client-table test-
 	LD_LIBRARY_PATH="$(CURDIR)/../../libselinux/src$${LD_LIBRARY_PATH:+:$$LD_LIBRARY_PATH}" ./test-whitespace
 	LD_LIBRARY_PATH="$(CURDIR)/../../libselinux/src$${LD_LIBRARY_PATH:+:$$LD_LIBRARY_PATH}" ./test-domains-range
 	LD_LIBRARY_PATH="$(CURDIR)/../../libselinux/src$${LD_LIBRARY_PATH:+:$$LD_LIBRARY_PATH}" ./test-stray-separators
+	LD_LIBRARY_PATH="$(CURDIR)/../../libselinux/src$${LD_LIBRARY_PATH:+:$$LD_LIBRARY_PATH}" ./test-trans-cache-canonical
 
 test-color-range-error: test_color_range_error.c ../src/mcscolor.c
 	$(CC) $(CPPFLAGS) $(CFLAGS) -D_GNU_SOURCE $(LDFLAGS) -o $@ $^ $(addprefix -Wl$(COMMA)--wrap=,$(COLOR_WRAPS)) -lselinux
@@ -63,6 +64,11 @@ test: test-domains-range
 test-domains-range: test_domains_range.c ../src/mcstrans.c ../src/mls_level.c $(LIBSEPOLA)
 	$(CC) $(CPPFLAGS) $(CFLAGS) -D_GNU_SOURCE $(PCRE_CFLAGS) $(LDFLAGS) -o $@ $^ $(addprefix -Wl$(COMMA)--wrap=,$(S0_MODIFIERS_WRAPS)) -lselinux $(PCRE_LDLIBS) $(LDLIBS_LIBSEPOLA)
 
+TRANS_CACHE_WRAPS = is_selinux_mls_enabled selinux_translations_path mls_level_to_string
+test: test-trans-cache-canonical
+test-trans-cache-canonical: test_trans_cache_canonical.c ../src/mcstrans.c ../src/mls_level.c $(LIBSEPOLA)
+	$(CC) $(CPPFLAGS) $(CFLAGS) -D_GNU_SOURCE $(PCRE_CFLAGS) $(LDFLAGS) -o $@ $^ $(addprefix -Wl$(COMMA)--wrap=,$(TRANS_CACHE_WRAPS)) -lselinux $(PCRE_LDLIBS) $(LDLIBS_LIBSEPOLA)
+
 S0_MODIFIERS_WRAPS = is_selinux_mls_enabled selinux_translations_path
 test: test-s0-modifiers
 test-s0-modifiers: test_s0_modifiers.c ../src/mcstrans.c ../src/mls_level.c $(LIBSEPOLA)
@@ -90,3 +96,4 @@ clean:
 	rm -f test-whitespace
 	rm -f test-domains-range
 	rm -f test-stray-separators
+	rm -f test-trans-cache-canonical
diff --git a/mcstrans/tests/test_trans_cache_canonical.c b/mcstrans/tests/test_trans_cache_canonical.c
new file mode 100644
index 000000000000..e88ce0dd61e3
--- /dev/null
+++ b/mcstrans/tests/test_trans_cache_canonical.c
@@ -0,0 +1,184 @@
+#include <assert.h>
+#include <stdio.h>
+#include <stdlib.h>
+#include <string.h>
+#include <unistd.h>
+#include <selinux/selinux.h>
+
+#include "mcstrans.h"
+#include "mls_level.h"
+
+/* Must exceed CACHE_MAX_ENTRIES (65536) in mcstrans.c */
+#define EXHAUST_VARIANTS 65600
+
+int __wrap_is_selinux_mls_enabled(void);
+const char *__wrap_selinux_translations_path(void);
+char *__real_mls_level_to_string(mls_level_t *l);
+char *__wrap_mls_level_to_string(mls_level_t *l);
+
+static char trans_path[] = "/tmp/mcstrans-setrans-XXXXXX";
+static unsigned int level_formats;
+
+int __wrap_is_selinux_mls_enabled(void)
+{
+	return 1;
+}
+
+const char *__wrap_selinux_translations_path(void)
+{
+	return trans_path;
+}
+
+char *__wrap_mls_level_to_string(mls_level_t *l)
+{
+	level_formats++;
+	return __real_mls_level_to_string(l);
+}
+
+static void write_setrans(void)
+{
+	int fd = mkstemp(trans_path);
+	FILE *fp;
+
+	assert(fd >= 0);
+	fp = fdopen(fd, "w");
+	assert(fp);
+	fprintf(fp, "Domain=DEFAULT\n"
+		    "s0=SystemLow\n"
+		    "s1=UNCLASSIFIED\n"
+		    "s1=UNCLAS\n"
+		    "s15:c0.c1023=SystemHigh\n"
+		    "Base=Sensitivity Levels\n"
+		    "s2:c0,c10.c20=SECRET\n"
+		    "s3:c0,c10.c20=TOP SECRET\n"
+		    "s4:c0,c10.c20=TOP-SECRET\n"
+		    "ModifierGroup=Releasable To\n"
+		    "Whitespace=- ,/\n"
+		    "Join=/\n"
+		    "Prefix=REL TO\n"
+		    "Default=c10.c20\n"
+		    "~c10=AA\n"
+		    "~c11=BB\n"
+		    "~c12=CC\n");
+	assert(fclose(fp) == 0);
+}
+
+static void expect_untrans(const char *in, const char *expected,
+			   int expect_cache_hit)
+{
+	char *out = NULL;
+	unsigned int before = level_formats;
+
+	assert(untrans_context(in, &out) == 0);
+	assert(out != NULL);
+	if (strcmp(out, expected)) {
+		fprintf(stderr, "MISMATCH untrans in=[%s] out=[%s] exp=[%s]\n",
+			in, out, expected);
+		abort();
+	}
+	if (expect_cache_hit)
+		assert(level_formats == before);
+	else
+		assert(level_formats > before);
+	free(out);
+}
+
+static void expect_trans(const char *in, const char *expected,
+			 int expect_cache_hit)
+{
+	char *out = NULL;
+	unsigned int before = level_formats;
+
+	assert(trans_context(in, &out) == 0);
+	assert(out != NULL);
+	if (strcmp(out, expected)) {
+		fprintf(stderr, "MISMATCH trans in=[%s] out=[%s] exp=[%s]\n",
+			in, out, expected);
+		abort();
+	}
+	if (expect_cache_hit)
+		assert(level_formats == before);
+	else
+		assert(level_formats > before);
+	free(out);
+}
+
+int main(void)
+{
+	char buf[256];
+	unsigned int i;
+
+	write_setrans();
+	assert(init_translations() == 0);
+
+	/* Configured aliases remain directly cached in trans_to_raw. */
+	expect_untrans("u:r:t:UNCLAS", "u:r:t:s1", 1);
+
+	/* Canonical computed single level is cached on first lookup. */
+	expect_untrans("u:r:t:SECRET REL TO AA", "u:r:t:s2:c0,c11.c20", 0);
+	expect_untrans("u:r:t:SECRET REL TO AA", "u:r:t:s2:c0,c11.c20", 1);
+
+	/* Noncanonical variants still translate, but must not be cached. */
+	expect_untrans("u:r:t:secret rel to aa", "u:r:t:s2:c0,c11.c20", 0);
+	expect_untrans("u:r:t:secret rel to aa", "u:r:t:s2:c0,c11.c20", 0);
+	expect_untrans("u:r:t:SECRET   REL TO   AA", "u:r:t:s2:c0,c11.c20", 0);
+	expect_untrans("u:r:t:SECRET   REL TO   AA", "u:r:t:s2:c0,c11.c20", 0);
+	expect_untrans("u:r:t:SECRET REL TO AA !!!", "u:r:t:s2:c0,c11.c20", 0);
+	expect_untrans("u:r:t:SECRET REL TO AA !!!", "u:r:t:s2:c0,c11.c20", 0);
+
+	/* Noncanonical lower and upper range halves must not be cached. */
+	expect_untrans("u:r:t:secret rel to bb-SystemHigh",
+		       "u:r:t:s2:c0,c10,c12.c20-s15:c0.c1023", 0);
+	expect_untrans("u:r:t:secret rel to bb", "u:r:t:s2:c0,c10,c12.c20", 0);
+	expect_untrans("u:r:t:SystemLow-secret rel to cc",
+		       "u:r:t:s0-s2:c0,c10,c11,c13.c20", 0);
+	expect_untrans("u:r:t:secret rel to cc", "u:r:t:s2:c0,c10,c11,c13.c20",
+		       0);
+
+	/*
+	 * Upper half containing '-' must remain uncached even when canonical
+	 * (preserves ANT-2026-SC4ZWN2V / 015cfcb0).
+	 */
+	expect_untrans("u:r:t:SystemLow-TOP-SECRET REL TO AA",
+		       "u:r:t:s0-s4:c0,c11.c20", 0);
+	expect_untrans("u:r:t:TOP-SECRET REL TO AA", "u:r:t:TOP-s2:c0,c11.c20",
+		       1);
+
+	/*
+	 * Flooding untrans_context() with > CACHE_MAX_ENTRIES noncanonical
+	 * variants of one level must not exhaust domain->cache_entries or
+	 * disable caching for subsequent canonical trans_context() lookups.
+	 */
+	for (i = 0; i < EXHAUST_VARIANTS; i++) {
+		char suffix[17];
+		unsigned int x = i;
+		unsigned int j;
+		char *out = NULL;
+
+		for (j = 0; j < 16; j++) {
+			suffix[j] = (x & 1U) ? '!' : '@';
+			x >>= 1;
+		}
+		suffix[16] = '\0';
+		snprintf(buf, sizeof(buf), "u:r:t:SECRET REL TO AA %s", suffix);
+		assert(untrans_context(buf, &out) == 0);
+		assert(out != NULL);
+		assert(!strcmp(out, "u:r:t:s2:c0,c11.c20"));
+		free(out);
+	}
+
+	/* Subsequent canonical raw level must still enter raw_to_trans cache. */
+	expect_trans("u:r:t:s3:c0,c11.c20", "u:r:t:TOP SECRET REL TO AA", 0);
+	expect_trans("u:r:t:s3:c0,c11.c20", "u:r:t:TOP SECRET REL TO AA", 1);
+
+	/* Subsequent canonical translated level must still enter trans_to_raw. */
+	expect_untrans("u:r:t:TOP SECRET REL TO BB", "u:r:t:s3:c0,c10,c12.c20",
+		       0);
+	expect_untrans("u:r:t:TOP SECRET REL TO BB", "u:r:t:s3:c0,c10,c12.c20",
+		       1);
+
+	finish_context_translations();
+	assert(unlink(trans_path) == 0);
+	printf("PASS canonical trans_to_raw caching cases\n");
+	return 0;
+}
-- 
2.56.1

