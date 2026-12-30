Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.160.179
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798645797;
	b=Qj0c0sxlu6QNoqCDx5ZYnh4LnTw78ImO1Mh57ctPjYA70ED0myda3YksOf5Di+7Cbf7o
	 +YI0lNnQ2yhGEqkg27Yp0tx+/y583odmVeyi/wI1oP4BKJ3KVwtCYdzNZFjqZJvMN2fIY
	 FHg6O5SJTYDLm3u4jrpP3+PtmCEjB71EKohXNFF3qF+85AEuaIGbhb/r3DKpnVu0Ni8rk
	 HIdiDnwsKR2UYlstazHcAq55uXFAlKvPM/Lrt1xj4OngEF3xmQPeeTP/U7bu1nCtLlMI0
	 bhUDBEXfrL6e4LHWcSZEbYZwjTxb5Hl2Kyeo54fMTwGv5saOSFfWwBjx+VYKEwj7d4Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798645797;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=MYBV+yyOohRLqX3tc61ljgi0WWsqnT+4EigS+uy/n/E=;
	b=sxjegwtxUxrhAc/HP1UnAKdhow6BiIrXjjPI3UiINAZPH7Mo6Vtz4YAtrEVx6wq8twyS
	 Uwiq2BTJMp2Ju9Ucxf8Jij3He6h3xM8DFtpi4ic1mIwhpOatfZTHrHwXsVQVg4Pkx13Ci
	 ycju2Y986jBhWDpfAbp7WNAas9kYO/3E3K5JDL5Nceks/F8NPGGXm1Z9osH6DkmsgdXAd
	 LmoYqdb+mEUbG8QNxlGUyUEv2xRK2zNlMAiBqiGgyuWyrA75Kf2h1MpxhdKtlZbi5FM7A
	 RJJexxvE5LNBJAbDh4g7xPuYVJVn0NsFMRTRUcrSMQBK/01RAqf5+/ljea+MF1gmkvg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=aga3uwoc;
	arc=none smtp.remote-ip=209.85.160.179
Received: from mail-qt1-f179.google.com (mail-qt1-f179.google.com [209.85.160.179])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D1791606A31F
	for <selinux@vger.kernel.org>; Wed, 30 Dec 2026 15:49:56 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D1791606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=aga3uwoc
Received: by mail-qt1-f179.google.com with SMTP id d75a77b69052e-5608e3fb9f5so90531431cf.1
        for <selinux@vger.kernel.org>; Wed, 30 Dec 2026 07:49:56 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798645796; x=1799250596; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=MYBV+yyOohRLqX3tc61ljgi0WWsqnT+4EigS+uy/n/E=;
        b=aga3uwociCisInJpq0C0ndBE8AEet2N9VY9HQKtj/T+FKyJBK/yaycrQvnNRHt0nmw
         vtYlZNEgAcJP2qTFn47xy8W+gMYK0StPhDLOArzbeGEj02/+uV04aQ2iyLgeJPb8CuxQ
         OLORHC2Y3tL6eS1wbfJBHh2W1XUqXIG64Yf8XokV08wSvyWKQ0aA8/2ddQ0zaVymXlFz
         HxeSoUVCgxkDWC5ed3H7+MKaZ70OhuijeQUyxAfs05P8VA4vmSf48FDBRzS9xunmxO2d
         GbVPIMFfD8kvYirI6wC3J2c5v88kqzRcAyQ1s6IOTTDFHUlXi1L4H8ALs1mwqkPROrdl
         tiCw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798645796; x=1799250596;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=MYBV+yyOohRLqX3tc61ljgi0WWsqnT+4EigS+uy/n/E=;
        b=MFWLBIEEI33R8yO/8QEWOw2xEvQh5/fDJzeUNO6Hlu9ie/Ddw2/cup4qaW9k/o3p+D
         QDKAy7ViFUtqNigG67HymzAsVcx+R+W5gsxLVPAjMuRWp025r6tmF8mQ9dHC1bC4zwdC
         +NFHhmwGWbrBBJaonwWhhOIOMPoYuNJ00Ew3007p0ZHQayD3SuAcc9LulXlNdrg3pTt8
         o3165fgdAkTBZ9lUawDxAWOfbiAMTYhDFwFw4uVXunv3PLXRPWn6syVQfFRyevdTf3k9
         LQbiXeZYTPZuOEK0LmCeYhNW5cKHJgKAQRWkVNK07VDePEn6C5Go3U3eTXj62tqxQtOs
         L9rg==
X-Gm-Message-State: AB4q+uHWAuKATti/jKavjYOj6zF9Av/WAvTuLiTM+8Ad9F6KUFsCkYli
	JGJ43g84c0B6QhIqS8IMdLcQ6D1w6cY1IFCPlEhYs/cqZMmmY8Dz+xUki8mv6FZw
X-Gm-Gg: AZFdTZc//d6JNQeO79sVKJbYcT3C9ySOqHkr5/x6J0srazKoetKckgA9LEo82Awl0DV
	LJ+E1Vg4h+/ovK5n/iT+Dbxp8cPr7T4n3fMc0rkagKUNCQ9EUBkGAFF5eu++nhw6ucfm33RJYOF
	Yo9+xzRt5gL8vDkd2nv9idVOLVxj5o6ByhetEUd+6rkbq2xsN8J8NU+wmQD9HCPCxXe1J1o55Mo
	vXK+p0pRQz25nOaPrrdXUiiOn3FAD/bNmLtX8npAbAx0NjUdPNDLGUuBemNE423FEiXAyqLgNOM
	Z71GiUUq5awuj07acg3m83J9DFizV34tg9fMAjlPtbW+VGnrQzhHyL/DUwHNc2YtIXuQUuKaBes
	Sk/23GbTxXxcBqRF3MC/YxLfFK+nTkM1uLbAMIuaGNryiNbyPEZDbWTCxeTCa++t2tBMNafhpRw
	uomhb3N/zaZOsRMUSivosltorAqhL+z402EO7Hfq5PoHqNiG2Ax9NcMLuszRCASZNhtIQXAnog9
	xNHEtcXlkGjhaLaBrT64IaS7HOWHgaQTea/W4PW/zxqEbSaRyRf0mE4ZkG6rle4limBQfZu3nYe
	O5l3WhgB1TxTpf602leBp4iYV2D0Gnc56yZm2XBj+Kw+x9NR09mL9S6NMKZZ4gGp8zcbQ98lXm8
	28Xvs7GQPWWhx3YgqBqJdq7J0TKZMr8+GbYgoIN68WR4++CZ43DpOLeqF42IUjdC9YBnUzO2cD/
	CUyJQU9tfucXm+dNuIRC+qyHcduIBbCaqmcbw62+IRIAr1fEbYZXvSSaMdHx3DRXNfSh+/
X-Received: by 2002:a05:622a:2b43:b0:560:82dd:5346 with SMTP id d75a77b69052e-5608f45b69amr457950931cf.35.1798645795251;
        Wed, 30 Dec 2026 07:49:55 -0800 (PST)
Received: from fedora (ec2-52-70-167-183.compute-1.amazonaws.com. [52.70.167.183])
        by smtp.gmail.com with ESMTPSA id d75a77b69052e-5607c73cae7sm249360681cf.20.2026.12.30.07.49.54
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 30 Dec 2026 07:49:54 -0800 (PST)
From: Stephen Smalley <stephen.smalley.work@gmail.com>
To: selinux@vger.kernel.org
Cc: plautrba@redhat.com,
	omosnacek@gmail.com,
	jason@perfinion.com,
	jwcart2@gmail.com,
	cathy.hu@suse.com,
	Inanna Malick <inanna@recursion.wtf>
Subject: [PATCH 1/2] mcstrans: cache only canonical translated levels from client requests
Date: Wed, 30 Dec 2026 10:49:34 -0500
Message-ID: <20261230154935.3997431-1-stephen.smalley.work@gmail.com>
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

