Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.222.173
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798492051;
	b=e03xnrIY7ftn1lH3G9CjbbhnVf6rwFx1rxEcGa5ablG43iq+N7pUgMyo3JHk4K3fjmQz
	 z2/6WQeK56B5UqPscEQ11qkCMZ6SjDVCduK53m4MSZ8hkRtoMjqgh7rfY4pA5uWj0G/2+
	 sYxjWFg4YqOLTsL0Wh6qgsVI+zjoBJrWOb3+EuETfyEWCIdeWcFHF25k85RiGsAG1nfvd
	 ETDcHI5jCmqBk+lcz8qi9LQH3QnUzrN1uePUrDIaAjfWGdvgoA+4BWLqIuR0kTXFoA66o
	 elTLFzyUVq3LRXCNyaXhGc+M/I4aEzzognPOuRSjNpF7XmpuV/GtXgLf6aFBd9wQU/g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798492051;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=pMG1dV13bd+ku1T1wc4doPA0uNGcD0G6d5n16NOX8ig=;
	b=bdG0zkLqLn4yV0ShVt0YnIMkf+2DzjQ/E0VHVyCboQHyDRQIiVVUp1wEZqycMaIVtbqq
	 6iPG58eIksCRa5O9buGdX6YvGBCLLBSleuuhxPuwnlJy4CzDiQKs810E5ikHETsQ1O8bc
	 ViZSiSWosyb8v3ojY/ezGPddsbcoeQbHeh+cP5NWVw6TqHaqI//VvWxRvUdDzApKtaoL9
	 yBGUORS2nCqTWBKgbc1AYTRPLBnWSdA3NH78Fps2fxH5XEb/aiVo42axmhqRGr6XcTl7Q
	 P6jI6cGpj3wFgVcR9fDroYVqwAMfbgdbIoiYj5Lfdvs9QD74YRyKI7fubvhcaB78Hqw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Z8Lou9yu;
	arc=none smtp.remote-ip=209.85.222.173
Received: from mail-qk1-f173.google.com (mail-qk1-f173.google.com [209.85.222.173])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A92CC606A68C
	for <selinux@vger.kernel.org>; Mon, 28 Dec 2026 21:07:30 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A92CC606A68C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Z8Lou9yu
Received: by mail-qk1-f173.google.com with SMTP id af79cd13be357-9543c361cb3so691754785a.3
        for <selinux@vger.kernel.org>; Mon, 28 Dec 2026 13:07:30 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798492049; x=1799096849; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=pMG1dV13bd+ku1T1wc4doPA0uNGcD0G6d5n16NOX8ig=;
        b=Z8Lou9yu6ZSLGE8GUonlGDJkrzG3aO7f8cCa+TOpMDcV/POkOwqI24b171xdSmJ8z5
         OZV0+lcD4KDdn1ayK3vEL+FrfCBw6VXPT6i/EibBj4GOQ8cglYR2c1l4fhuqSmhSrdPf
         a0Il0KdStEVMEpNLfUcBqjEVTflr1zYJIlVUIoLeVMAFSa3cj92HCBSFYdT0bzIz2GY+
         I7pwFor7LnrMABpVrJQ91rl4uAKfvWEvkc87qlYuQ77fib7cal0U/fO4WenRDlOqtIoc
         xLN677iVnYO4pY4JcF6vuszAexukeUswATlQBALkbHxTJ2zy4nyGbVwx2KPDIvoTecid
         K9yA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798492049; x=1799096849;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=pMG1dV13bd+ku1T1wc4doPA0uNGcD0G6d5n16NOX8ig=;
        b=HN/NfNVtrclePY9VSOP5+kQo+RiL8rwMUJDMRMb2ea1Zj9U/oRMcOdsMNZO3LUjwzw
         jgOlrqBOZnL1Ls1HCSfoMGHJvq/vkdjPp5XTCOyeGfHW2b32ALDCZG2r32eTcWVKBIh3
         4o7rktmFHIQGtH/2VwvgOpLf6aMnEj2d3+c0Wl1jz+tG799THPWOW+esyAbbsEQN/kAw
         jvW5IhaowSzoqRzTelJmBrpYdljKaWG+hf6tWJr4ylvuvMv0PelyMZWClq/G1W59jBRe
         rvKK1Bgs1Xqq1I25gF/kT1ESxL/yRBtt2XoTivuFSwAvl0wLBb/mVAvBEe/e3xPXc2qv
         EaTQ==
X-Gm-Message-State: AB4q+uF0QiAFJKF8ZW5a2yks17r4Go0LS4qez18ETwHoey2ZrSHx/yUQ
	E3wQpPeJgrKwyu17U0FFLu0Hgpjsj/kuIjZjBxotzxpfN6yXtO3Lqs8msM8RKgOi
X-Gm-Gg: AZFdTZdzCk9ZA1mbV/CmP2gGhy+FNLLiIUIlkp4/FDN7cqOvJAnID3Xra5N2JtQU9US
	EHuVmZIc/TnBeulx6HEKhX6g3llLCyNahMMQKPIaYQ0cS+ps8j3a8MI6G1KbJd7Q7Tjm9my/v+G
	30e7ZrGwmB69nBc+4zi0WpujScs5HtHO357XYAk4g8c1Mh41FoS8p0ezWCZWT8e2vwsxKYZkxWY
	rWbpSCykiloU39F3mf41JLgfKS239+Qlf/PFvC8EGolrMwenqOKu5bfTollQocsAcsJ9iO8+WgH
	SVi5VGyxV8lugBTDAG+m4ink0z8NOZgqaFa2J99R+/BFzYQtWhkjeeZTLyVg+J9lWaxR5R0Y3EZ
	TDUSs7K5iuNPHZL4BcLjAu8UZH506N8Fdc1cVEujdOwzZQJ0fEffOJOCRGC9f7OmuFNV0dnJiuG
	fvr+FbLi6Mxs7mojXaZT++0pROcEoYW5QXHYjtD7Aok/QtIoWxxjxqs86LZow3sppxFS6ZLdpjE
	dHUzhbzvBoYHm/3tC51fx6SqeH5XBXe9z7DkN/vt+8skq2Hrd50r0Gk8InHCne3l4Dbn1KXWofL
	yb5snc14Hxn7V8ca388h4+3YlM36s/epndmdAO05hCCs9LRxb7vd4Gaw5dZ40eYk/S7jOselbZF
	46NebY4HVIUlmXn8i2CFh1DG0+9Q/8Uqulvj4OC9YN8xJvCG21HxcRsD7kDFb39dpSgB+KGdtq1
	5DD3NhdBUQL6oW8Sy3+ZfWlCuR7oI02XkMEulAzTtKj4/B91pSquY3sO2L4g/h+9qGrE1m
X-Received: by 2002:a05:620a:2a0c:b0:94a:5471:55a2 with SMTP id af79cd13be357-9562d560da2mr3978115185a.79.1798492049523;
        Mon, 28 Dec 2026 13:07:29 -0800 (PST)
Received: from fedora (ec2-52-70-167-183.compute-1.amazonaws.com. [52.70.167.183])
        by smtp.gmail.com with ESMTPSA id af79cd13be357-951df9f7de6sm2206175685a.26.2026.12.28.13.07.29
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 28 Dec 2026 13:07:29 -0800 (PST)
From: Stephen Smalley <stephen.smalley.work@gmail.com>
To: selinux@vger.kernel.org
Cc: plautrba@redhat.com,
	omosnacek@gmail.com,
	jason@perfinion.com,
	jwcart2@gmail.com,
	cathy.hu@suse.com,
	Stephen Smalley <stephen.smalley.work@gmail.com>
Subject: [PATCH 033/423] mcstrans: do not display a label that is read as another level
Date: Mon, 28 Dec 2026 15:59:44 -0500
Message-ID: <20261228210648.3758819-33-stephen.smalley.work@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261228210648.3758819-1-stephen.smalley.work@gmail.com>
References: <20261228210648.3758819-1-stephen.smalley.work@gmail.com>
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

mcstransd can display a level as text that it reads as a different
level.  Take the nato example and add a group with a word that is also
a country of its "Releasable To" group:

    ModifierGroup=Codewords
    c21=TK

A level with that codeword which is releasable to AUS,
s5:c0,c2,c11,c21,c201.c214,c216.c511, is displayed as

    SECRET REL AUS TK

and this text is read as s5:c0,c2,c11,c201.c214,c216.c411,c413.c511,
releasable to AUS and TK and without the codeword: the Whitespace of
"Releasable To" holds the blank that separates the groups, so that
group takes both words.  A program that reads the label of a file and
writes it back with another type, as chcon -t does, asks for the level
of the text and is given the second one.  The same happens inside one
group when two words together spell a third (c1=A, c2=B, c3=A B), when
two levels are configured with one label, and when the labels of a
range can also be split at another dash.

trans_context() chooses a label from the level, untrans_context() works
out a level from the text, and nothing makes the two agree.  Until
commit 932a0a575e65 ("mcstrans: cache computed translations only in the
requested direction") a label that had been displayed was then read
from the cache as the level that it was displayed for; the other level
came back only when the text was converted before that level was
displayed.  Since that commit it comes back every time.

Have trans_context() hand the context that it is about to return to
untrans_context(), and return the raw range instead if the low or the
high level comes back as another level.  The levels are compared by
value, so that s0-s0, which is displayed with one label, and a level
that is spelled in another way keep their label.  The first display of
a level now also parses its label; later requests are answered from the
caches as before.

In the example the level is now displayed raw, on its own and as part
of a range, and the level that the text stands for keeps its label
"SECRET REL AUS/TK".  The labels of the example configurations do not
change.

Not changed: how text is read.  "SECRET REL AUS TK", typed or copied
from the output of an earlier mcstransd, still stands for the level
without the codeword, and such a configuration is loaded without a
warning.  A label that is not read as a level at all, such as words
joined by a character that is missing from the Whitespace of their
group, is displayed as before; untrans_context() returns such text as
it is.

Reference: ANT-2026-G5FG2MB8
Fixes: 932a0a575e65 ("mcstrans: cache computed translations only in the requested direction")
Signed-off-by: Stephen Smalley <stephen.smalley.work@gmail.com>
---
 mcstrans/src/mcstrans.c         |  65 ++++++++++++++++
 mcstrans/tests/.gitignore       |   1 +
 mcstrans/tests/Makefile         |   8 +-
 mcstrans/tests/test_read_back.c | 133 ++++++++++++++++++++++++++++++++
 4 files changed, 205 insertions(+), 2 deletions(-)
 create mode 100644 mcstrans/tests/test_read_back.c

diff --git a/mcstrans/src/mcstrans.c b/mcstrans/src/mcstrans.c
index 723aadca6339..7bce039598a1 100644
--- a/mcstrans/src/mcstrans.c
+++ b/mcstrans/src/mcstrans.c
@@ -1905,6 +1905,67 @@ static int add_cache_from_raw(domain_t *domain, char *raw, char *trans)
 	return rc;
 }
 
+/*
+ * Compare two raw levels by value.  Return 1 if they are the same level,
+ * 0 if they are different levels and -1 if either is not a raw level.
+ */
+static int same_level(const char *raw1, const char *raw2)
+{
+	unsigned int saved_maxbit = maxbit;
+	mls_level_t *l1, *l2;
+	int same = -1;
+
+	if (!strcmp(raw1, raw2))
+		return 1;
+
+	/* a configured translation may use categories at or above maxbit */
+	l1 = parse_raw(raw1, true);
+	l2 = parse_raw(raw2, true);
+	maxbit = saved_maxbit;
+
+	if (l1 && l2)
+		same = mls_level_eq(l1, l2);
+	mls_level_destroy(l1);
+	mls_level_destroy(l2);
+	free(l1);
+	free(l2);
+	return same;
+}
+
+/*
+ * A label is chosen by level but read by text, and one text may stand for
+ * more than one level, e.g. when two modifier groups share a word.  Tell
+ * whether untrans_context() reads the translated context as another low or
+ * high level than those of range.  Text that it does not read as a raw
+ * level at all is not another level.
+ */
+static bool reads_as_other_range(const char *con, char *range)
+{
+	char *rawcon = NULL, *raw = NULL, *dashp, *rawdashp;
+	bool other;
+
+	if (untrans_context(con, &rawcon) == 0 && rawcon)
+		raw = extract_range(rawcon);
+	free(rawcon);
+	/* not known: do not display the label */
+	if (!raw)
+		return true;
+
+	dashp = strchr(range, '-');
+	if (dashp)
+		*dashp = 0;
+	rawdashp = strchr(raw, '-');
+	if (rawdashp)
+		*rawdashp = 0;
+	other = same_level(range, raw) == 0 ||
+		same_level(dashp ? dashp + 1 : range,
+			   rawdashp ? rawdashp + 1 : raw) == 0;
+	if (dashp)
+		*dashp = '-';
+	free(raw);
+	return other;
+}
+
 int trans_context(const char *incon, char **rcon)
 {
 	char *trans = NULL;
@@ -2030,6 +2091,10 @@ int trans_context(const char *incon, char **rcon)
 	if (trans) {
 		*rcon = new_context_str(incon, trans);
 		free(trans);
+		if (*rcon && reads_as_other_range(*rcon, range)) {
+			free(*rcon);
+			*rcon = new_context_str(incon, range);
+		}
 	} else {
 		*rcon = new_context_str(incon, range);
 	}
diff --git a/mcstrans/tests/.gitignore b/mcstrans/tests/.gitignore
index be64e4a972ff..378172d6752b 100644
--- a/mcstrans/tests/.gitignore
+++ b/mcstrans/tests/.gitignore
@@ -1 +1,2 @@
 /test-color-range-error
+/test-read-back
diff --git a/mcstrans/tests/Makefile b/mcstrans/tests/Makefile
index 31310ef64c6f..fe7f2c1297b2 100644
--- a/mcstrans/tests/Makefile
+++ b/mcstrans/tests/Makefile
@@ -6,11 +6,15 @@ COMMA := ,
 COLOR_WRAPS = getcon selinux_colors_path selinux_policy_open string_to_security_class string_to_av_perm security_compute_av_raw
 
 .PHONY: test clean
-test: test-color-range-error
+test: test-color-range-error test-read-back
 	LD_LIBRARY_PATH="$(CURDIR)/../../libselinux/src$${LD_LIBRARY_PATH:+:$$LD_LIBRARY_PATH}" ./test-color-range-error
+	LD_LIBRARY_PATH="$(CURDIR)/../../libselinux/src$${LD_LIBRARY_PATH:+:$$LD_LIBRARY_PATH}" ./test-read-back
 
 test-color-range-error: test_color_range_error.c ../src/mcscolor.c
 	$(CC) $(CPPFLAGS) $(CFLAGS) -D_GNU_SOURCE $(LDFLAGS) -o $@ $^ $(addprefix -Wl$(COMMA)--wrap=,$(COLOR_WRAPS)) -lselinux
 
+test-read-back: test_read_back.c ../src/mcstrans.c ../src/mls_level.c $(LIBSEPOLA)
+	$(CC) $(CPPFLAGS) $(CFLAGS) -D_GNU_SOURCE $(PCRE_CFLAGS) $(LDFLAGS) -o $@ $^ -Wl,--wrap=is_selinux_mls_enabled -lselinux $(PCRE_LDLIBS) $(LDLIBS_LIBSEPOLA)
+
 clean:
-	rm -f test-color-range-error
+	rm -f test-color-range-error test-read-back
diff --git a/mcstrans/tests/test_read_back.c b/mcstrans/tests/test_read_back.c
new file mode 100644
index 000000000000..7182202d5a61
--- /dev/null
+++ b/mcstrans/tests/test_read_back.c
@@ -0,0 +1,133 @@
+#include <assert.h>
+#include <stdio.h>
+#include <stdlib.h>
+#include <string.h>
+#include <unistd.h>
+#include <selinux/selinux.h>
+
+#include "mcstrans.h"
+
+#define CON "u:r:t:"
+
+int __wrap_is_selinux_mls_enabled(void);
+
+static char root[] = "/tmp/mcstrans-read-back-XXXXXX";
+static unsigned int cases;
+
+int __wrap_is_selinux_mls_enabled(void)
+{
+	return 1;
+}
+
+static void load(const char *conf)
+{
+	FILE *fp = fopen("setrans.conf", "w");
+
+	assert(fp);
+	assert(fputs(conf, fp) >= 0);
+	assert(fclose(fp) == 0);
+
+	finish_context_translations();
+	assert(init_translations() == 0);
+}
+
+static void check(int (*convert)(const char *, char **), const char *in,
+		  const char *expected)
+{
+	char *con, *out;
+
+	assert(asprintf(&con, CON "%s", in) > 0);
+	assert(convert(con, &out) == 0);
+	if (strcmp(out + strlen(CON), expected)) {
+		fprintf(stderr, "'%s' -> '%s', expected '" CON "%s'\n", con,
+			out, expected);
+		abort();
+	}
+	free(con);
+	freecon(out);
+}
+
+/* raw is displayed as trans, and trans is read as back */
+static void shown_as(const char *raw, const char *trans, const char *back)
+{
+	check(trans_context, raw, trans);
+	check(untrans_context, trans, back);
+	/* the same answer once both directions are cached */
+	check(trans_context, raw, trans);
+	cases++;
+}
+
+static void translated(const char *raw, const char *trans)
+{
+	shown_as(raw, trans, raw);
+}
+
+static void untranslated(const char *raw)
+{
+	shown_as(raw, raw, raw);
+}
+
+#define LEVELS "s0=LOW\ns9=HIGH\nBase=Levels\ns5:c200.c203=SECRET\n"
+#define RELEASE(whitespace)                                  \
+	"ModifierGroup=Release\nWhitespace=" whitespace "\n" \
+	"Join=/\nPrefix=REL\nDefault=c200.c203\n"            \
+	"~c200,~c201=AUS\n~c200,~c202=TK\n"
+#define CODEWORDS "ModifierGroup=Codewords\nc21=TK\nc22=HCS\n"
+
+int main(void)
+{
+	assert(mkdtemp(root));
+	assert(chdir(root) == 0);
+	assert(selinux_set_policy_root(root) == 0);
+
+	/* A word of a later group that the group before it reads as its own. */
+	load(LEVELS RELEASE("- ,/") CODEWORDS);
+	translated("s5:c22,c202,c203", "SECRET REL AUS HCS");
+	translated("s5:c21,c200.c203", "SECRET TK");
+	translated("s5:c203", "SECRET REL AUS/TK");
+	translated("s0-s5:c22,c202,c203", "LOW-SECRET REL AUS HCS");
+	untranslated("s5:c21,c202,c203");
+	untranslated("s0-s5:c21,c202,c203");
+	untranslated("s5:c21,c202,c203-s9");
+	/* The text itself is read as before. */
+	check(untrans_context, "SECRET REL AUS TK", "s5:c203");
+
+	/* The same words without the blank that lets them be mixed up. */
+	load(LEVELS RELEASE(",/") CODEWORDS);
+	translated("s5:c21,c202,c203", "SECRET REL AUS TK");
+
+	/* Words that together spell another word of their group. */
+	load("Base=Levels\ns5=SECRET\n"
+	     "ModifierGroup=Words\nc1=A\nc2=B\nc3=A B\n");
+	translated("s5:c3", "SECRET A B");
+	untranslated("s5:c1,c2");
+
+	/* One label for two levels, and a range split at another dash. */
+	load("s1=A\ns2=A\ns3=A-B\ns4=B-C\ns6=C\n");
+	translated("s1", "A");
+	untranslated("s2");
+	untranslated("s1-s2");
+	translated("s3", "A-B");
+	translated("s1-s4", "A-B-C");
+	untranslated("s3-s6");
+
+	/* The same level or range in another spelling is not another one. */
+	load("s0=LOW\ns0:c0.c1023=HIGH\ns0:c0,c1.c1023=HIGH\n"
+	     "Base=Levels\ns5=SECRET\n"
+	     "ModifierGroup=Words\nc1=A\nc2=B\nc3=C\n");
+	shown_as("s0-s0", "LOW", "s0");
+	shown_as("s0:c0,c1.c1023", "HIGH", "s0:c0.c1023");
+	shown_as("s5:c1,c2,c3", "SECRET A B C", "s5:c1.c3");
+
+	/* Text that is not read as any level is displayed as before. */
+	load("Base=Levels\ns5=SECRET\n"
+	     "ModifierGroup=Words\nPrefix=FOR\nJoin=,\nc1=A\nc2=B\n");
+	translated("s5:c1", "SECRET FOR A");
+	shown_as("s5:c1,c2", "SECRET FOR A,B", "SECRET FOR A,B");
+
+	finish_context_translations();
+	assert(unlink("setrans.conf") == 0);
+	assert(rmdir(root) == 0);
+	printf("PASS %u read-back cases\n", cases);
+	return 0;
+}
-- 
2.56.1

