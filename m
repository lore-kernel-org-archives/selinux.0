Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.160.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798645842;
	b=z7BNPs0mkQ6XYdMZMLsLXniMJjgeCJLmfVzCzyAUIR2Gk80bFKCZhhY8Mn1sy2m7Ko9y
	 yatFf/Xv6JeIcFa4efo7BL87Llx4nXWIadjpRRiRprrNmVW5LPB9JKSGpLWYj9YfrP7X3
	 gpQiVzSpEZ2OMjQ6W3op5lro8XTSpUq1HvTMEN4xcjiiis1JZ2rY5JpX+pX1xE+eZaLy/
	 3VCGUuaHHNJBGXm9YBkScLxBY3WavTxxHoGtZcL5OusxIpjkauNotbFdkmlQvBLnr6CWD
	 w8flX4xBYvArJKRZNWB8fBBve7Xm58BrDB92BCQQR97DYw6azLHRztESLb7A62/Ae8w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798645842;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=zQC3SKyVCV3AqOuRWAJtp3P0h7FhjszNjlUf0CtgX3c=;
	b=2GnjmkJGraUjEAqfcUEjG00TuBYZ80nmPHJNTMQrRBLbRe4IiUPU8supLqFMylpxjFn6
	 F8HBZZOxrWM2cnP0+hWQ09EHJBpFWXg0371qHudo14v5ppAjCmebYQTf2C2f/QQwvYcRz
	 QosDoywc+x4DvyjV+HqnCu4yvI6cSAap3UoE9RPjvYUO8VGapo7CrHDKMY3SEEUkSMOY9
	 llc/2mleaI/upms+DgL1gdMj1xEu5iQKFqwCMlyPPYMpvmJZiHqe91SS2PHNiBcbBEv8O
	 UYcSgFLoJf1Qej8unOyARSXwMsC2DHgz6gHAvUagjyvvlZ+E67Y02YI0a+Dy/ikgJPw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=wgvrnq2G;
	arc=none smtp.remote-ip=209.85.160.172
Received: from mail-qt1-f172.google.com (mail-qt1-f172.google.com [209.85.160.172])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 35587606A31F
	for <selinux@vger.kernel.org>; Wed, 30 Dec 2026 15:50:41 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 35587606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=wgvrnq2G
Received: by mail-qt1-f172.google.com with SMTP id d75a77b69052e-56081eabcefso62499911cf.0
        for <selinux@vger.kernel.org>; Wed, 30 Dec 2026 07:50:41 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798645841; x=1799250641; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=zQC3SKyVCV3AqOuRWAJtp3P0h7FhjszNjlUf0CtgX3c=;
        b=wgvrnq2GYL6f52nROBfkzVES0Ydv2vzo74QGojAt+XBHvcmJ57XS94z8QRdwBtmBqB
         6zMSyY8cvAuWts6q0cMv7cj7Z/EAXcseEV0AJeVV0kAYvLFz5MG0de6cnvRH0Gh0xUDD
         L8sgI+ibyx20CDjE91ZzYcrRuWzmeCFyleAMplJCGvSb/zgFYZF9vl95jYzezfMiTN1j
         Gu8NkAejiV1Qa/JHg+F2rqrTqccSuftf+rJMpis4o3iGrg/OwwohPrxbhhmMej0Xs1mr
         WiYo0wsZPdXOZ4Dse8K589VLRjmxIld/bYNhjKvEsCwS7TcgOW69nclQ1SsjcucI3eXG
         eB0A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798645841; x=1799250641;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=zQC3SKyVCV3AqOuRWAJtp3P0h7FhjszNjlUf0CtgX3c=;
        b=orb1nPQrXlD0DJi3/0tkCCKxbdT+PlA9rW3JNXdRnEnSQbav3yUiOvCvSNZkPMOq/Y
         IBPQBiHERZj4IQnNarhoxr2qRNJFx1qbe8RJ/PCI5at5Lj57isb8loQtwjOSNq3z0elK
         X1OixAkJHSe/7/iHVVzXKr8TLgRx/hT5jZW4BQFSF1jC7QpV82cXWukenKdbkBYTH/ET
         uXZgw06CiuqAzDlDSeVNF5oJ6gt3SYDIj1D5mBLVbytVM5VCYRMCyAOMB6skEksNJyCK
         mfwVnY6TFHobMtHPz1lBdQEpJyV2VXtCmseOoIWNf7TPKYAvk7cJdNLZiEY6gaSJmh9S
         CUXQ==
X-Gm-Message-State: AB4q+uF8px/1qyzpXgAroDANVJeyNUV3JZCKnd7+vq1GZ56SM6kll8nr
	vwpJE4t2fpwJNhoFpADHZzozDwl2iGmoqMsix2udQft/yvy74OH23DD0xJ6uv6uT
X-Gm-Gg: AZFdTZeU+ExrnfA+FeAXPjpdynRoZ8KlvnzYqafQ7RAJS072/yRe+Fb/pN9mXfPUqh/
	dsqxMNyvUFPqYJn8ZTR9rZrGfLzlD6C/41MQKc5Q1w5Xq2IV0tQ/N2eEyDgOldp23fNgkQNw8sC
	ltySBTpq+4doHvq9iO5CEaBsalt5gLhSo10WG45pma0b1QMHzjmqex4PErH+ioE4E3DI8Ps7r4l
	fE8ydYol+cD48wSzjWnaCHuqgm3tQiJuujK6qiX+K3PXgi0fgszMKpF+ybl7rrcHAG1OFULLwhO
	z6BRRqwCQOclRXDzKZk091mL+6EhIyUpgz8bCEprd1+lA/6vQePreb0HTaXyaTzAXHO7sSkTwoj
	z3tH97KIkPRUEM4GxWozmguD7lcMhLUykUdDIu/dHJIQorpSRJhRRp6VztX+gYlRPDVltEID3aw
	aumWtSB20QfhZ08BXmf8IZ8ylNl5aVYBP8jLICA8x6aQLyyIqs2Hw8tLCJ4E4mU39URq/ici6OR
	GiU8MH3GF5FGygmiZ5s35q/0H7PgGSSBUPJWZICec+29NqK2uNGDvGuGvm1aRL1mQiDN6HPC35K
	eC2L86TTzTIJInph3FXVj96dkjDI9oG/6Dzt4CsSHaJgvCCHgi5hRyWqfNrM/U1FqR6W/EFOe46
	4GoW2dCQmuTEb8kSxyJivCC5qBQzx/2aW9rM0sXPndWsrEbVyMT+fqYBJbw0auPB+ZgUft8pJoi
	B4oPCU59RQxaH3sasJgXI6mgJIhqv40lwx+0bGRcAObnlwyEzxGjVUmYk4Ya/vRsqS1ceEXB9Xp
	5DhlHTmIjb1cgp7tw==
X-Received: by 2002:a05:622a:8729:b0:55d:36ca:3d59 with SMTP id d75a77b69052e-5608f45fc31mr429159351cf.12.1798645840829;
        Wed, 30 Dec 2026 07:50:40 -0800 (PST)
Received: from fedora (ec2-52-70-167-183.compute-1.amazonaws.com. [52.70.167.183])
        by smtp.gmail.com with ESMTPSA id d75a77b69052e-5607c73cae7sm249360681cf.20.2026.12.30.07.50.40
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 30 Dec 2026 07:50:40 -0800 (PST)
From: Stephen Smalley <stephen.smalley.work@gmail.com>
To: selinux@vger.kernel.org
Cc: plautrba@redhat.com,
	omosnacek@gmail.com,
	jason@perfinion.com,
	jwcart2@gmail.com,
	cathy.hu@suse.com,
	Stephen Smalley <stephen.smalley.work@gmail.com>,
	Inanna Malick <inanna@recursion.wtf>
Subject: [PATCH 2/2] mcstrans: cache the label that trans_context() reads back
Date: Wed, 30 Dec 2026 10:49:36 -0500
Message-ID: <20261230154935.3997431-3-stephen.smalley.work@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261230154935.3997431-1-stephen.smalley.work@gmail.com>
References: <20261230154935.3997431-1-stephen.smalley.work@gmail.com>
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

trans_context() reads back every label that it makes, and does not
display one that untrans_context() reads as another level than the one
that it was made for, since commit b79ddcb3be57 ("mcstrans: do not
display a label that is read as another level").

Since "mcstrans: cache only canonical translated levels from client
requests" a translated level is cached only if it is the translation
of the raw level that it is read as.  A label that is read as another
level is not that, so it is never cached: its level is taken back
with compute_raw_from_trans() and translated with
compute_trans_from_raw() every time it is displayed, alone or as an
end of a range.  Before, it was displayed from the cache from the
second time on.

The text that is read back there is not the spelling of a client.
trans_context() makes it from the raw level, and there is one such
text for a level however the client spells the raw level, so it
cannot fill the cache with variants of one level.  Cache it as it
was cached before.  The text of a client's request to
untrans_context() is treated as that commit has it.

The test loads a configuration in which two modifier groups share a
word, so that the label of one level is read as another level, and
counts how often a level is formatted: none when that level is
displayed again, alone and as either end of a range, while a
client's spelling of the same label is still not cached.

Signed-off-by: Stephen Smalley <stephen.smalley.work@gmail.com>
cc: Inanna Malick <inanna@recursion.wtf>
---
 mcstrans/src/mcstrans.c                     | 51 +++++++++++++++------
 mcstrans/tests/test_trans_cache_canonical.c | 51 +++++++++++++++++++++
 2 files changed, 87 insertions(+), 15 deletions(-)

diff --git a/mcstrans/src/mcstrans.c b/mcstrans/src/mcstrans.c
index 8e39492b5b1a..45eb977d5e0b 100644
--- a/mcstrans/src/mcstrans.c
+++ b/mcstrans/src/mcstrans.c
@@ -2004,6 +2004,8 @@ static int add_cache_from_raw(domain_t *domain, char *raw, char *trans)
 /*
  * Cache a raw level computed for a translated level taken from a client
  * request. Keep noncanonical variants from consuming additional cache entries.
+ * Text that trans_context() has made itself is not such a variant, see
+ * level_in_domain().
  */
 static int add_cache_from_trans(domain_t *domain, const char *raw,
 				const char *trans)
@@ -2056,6 +2058,8 @@ static int same_level(const char *raw1, const char *raw2)
 	return same;
 }
 
+static int untrans(const char *incon, char **rcon, bool own);
+
 /*
  * A label is chosen by level but read by text, and one text may stand for
  * more than one level, e.g. when two modifier groups share a word.  Tell
@@ -2068,7 +2072,9 @@ static bool reads_as_other_range(const char *con, char *range)
 	char *rawcon = NULL, *raw = NULL, *dashp, *rawdashp;
 	bool other;
 
-	if (untrans_context(con, &rawcon) == 0 && rawcon)
+	/* con is made here, from a raw level: there is one such text for a
+	 * level, however the client spells the raw level */
+	if (untrans(con, &rawcon, true) == 0 && rawcon)
 		raw = extract_range(rawcon);
 	free(rawcon);
 	/* not known: do not display the label */
@@ -2094,8 +2100,14 @@ static bool reads_as_other_range(const char *con, char *range)
  * Translate a level with one domain, by its table or else by its rules:
  * to a raw level if to_raw, else from one.  Returns -1 on an error, and 0
  * with *out NULL when the domain has no translation.
+ *
+ * own says that the text to take back is one that trans_context() has made
+ * and now reads back, not the text of a client.  It is cached as it is,
+ * also where it is read as another level than the one it was made for and
+ * so is not the translation of the level that it is read as: that label is
+ * read back whenever its level is displayed.
  */
-static int level_in_domain(domain_t *domain, char *level, bool to_raw,
+static int level_in_domain(domain_t *domain, char *level, bool to_raw, bool own,
 			   char **out)
 {
 	int rc = 0;
@@ -2112,7 +2124,9 @@ static int level_in_domain(domain_t *domain, char *level, bool to_raw,
 		 * not be cached as a single level.
 		 */
 		if (*out && !strchr(level, '-'))
-			rc = add_cache_from_trans(domain, *out, level);
+			rc = own ? add_cache(domain, *out, level,
+					     TRANS_TO_RAW) :
+				   add_cache_from_trans(domain, *out, level);
 	} else {
 		*out = compute_trans_from_raw(level, domain);
 		if (*out)
@@ -2126,13 +2140,13 @@ static int level_in_domain(domain_t *domain, char *level, bool to_raw,
 }
 
 /* Translate a level with the first domain that can. */
-static int level_in_domains(char *level, bool to_raw, char **out)
+static int level_in_domains(char *level, bool to_raw, bool own, char **out)
 {
 	domain_t *domain;
 
 	*out = NULL;
 	for (domain = domains; domain && !*out; domain = domain->next)
-		if (level_in_domain(domain, level, to_raw, out) < 0)
+		if (level_in_domain(domain, level, to_raw, own, out) < 0)
 			return -1;
 	return 0;
 }
@@ -2143,7 +2157,7 @@ static int level_in_domains(char *level, bool to_raw, char **out)
  * If there is none, each level is translated by the first domain that
  * can, and a level that no domain can translate is left as it is.
  */
-static int range_in_domains(char *range, bool to_raw, char **out)
+static int range_in_domains(char *range, bool to_raw, bool own, char **out)
 {
 	char *dashp = strchr(range, '-');
 	char *low = NULL, *high = NULL;
@@ -2158,9 +2172,10 @@ static int range_in_domains(char *range, bool to_raw, char **out)
 			return 0;
 
 		*dashp = '\0';
-		rc = level_in_domain(domain, range, to_raw, &low);
+		rc = level_in_domain(domain, range, to_raw, own, &low);
 		if (rc == 0 && low)
-			rc = level_in_domain(domain, dashp + 1, to_raw, &high);
+			rc = level_in_domain(domain, dashp + 1, to_raw, own,
+					     &high);
 		*dashp = '-';
 		if (rc < 0 || (low && high))
 			break;
@@ -2170,9 +2185,9 @@ static int range_in_domains(char *range, bool to_raw, char **out)
 
 	if (rc == 0 && !domain) {
 		*dashp = '\0';
-		rc = level_in_domains(range, to_raw, &low);
+		rc = level_in_domains(range, to_raw, own, &low);
 		if (rc == 0)
-			rc = level_in_domains(dashp + 1, to_raw, &high);
+			rc = level_in_domains(dashp + 1, to_raw, own, &high);
 		if (rc == 0 && !low)
 			low = strdup(range);
 		if (rc == 0 && !high)
@@ -2218,9 +2233,9 @@ int trans_context(const char *incon, char **rcon)
 		int rc;
 
 		if (strchr(range, '-'))
-			rc = range_in_domains(range, false, &trans);
+			rc = range_in_domains(range, false, false, &trans);
 		else
-			rc = level_in_domains(range, false, &trans);
+			rc = level_in_domains(range, false, false, &trans);
 		if (rc < 0) {
 			free(range);
 			return -1;
@@ -2257,7 +2272,8 @@ int trans_context(const char *incon, char **rcon)
 	return 0;
 }
 
-int untrans_context(const char *incon, char **rcon)
+/* Take a translated context back to a raw one.  own: see level_in_domain(). */
+static int untrans(const char *incon, char **rcon, bool own)
 {
 	char *raw = NULL;
 	*rcon = NULL;
@@ -2277,9 +2293,9 @@ int untrans_context(const char *incon, char **rcon)
 		int rc;
 
 		if (strchr(range, '-'))
-			rc = range_in_domains(range, true, &raw);
+			rc = range_in_domains(range, true, own, &raw);
 		else
-			rc = level_in_domains(range, true, &raw);
+			rc = level_in_domains(range, true, own, &raw);
 		if (rc < 0) {
 			free(range);
 			return -1;
@@ -2312,6 +2328,11 @@ int untrans_context(const char *incon, char **rcon)
 	return 0;
 }
 
+int untrans_context(const char *incon, char **rcon)
+{
+	return untrans(incon, rcon, false);
+}
+
 void finish_context_translations(void)
 {
 	parser_domain = NULL;
diff --git a/mcstrans/tests/test_trans_cache_canonical.c b/mcstrans/tests/test_trans_cache_canonical.c
index e88ce0dd61e3..b875a379f0d7 100644
--- a/mcstrans/tests/test_trans_cache_canonical.c
+++ b/mcstrans/tests/test_trans_cache_canonical.c
@@ -63,6 +63,33 @@ static void write_setrans(void)
 	assert(fclose(fp) == 0);
 }
 
+/*
+ * Two modifier groups share the word TK, and a blank may stand between the
+ * words of the first one: the label of s5:c21,c202,c203 is read back as
+ * s5:c203, whose own label is another one.
+ */
+static void write_shared_word_setrans(void)
+{
+	FILE *fp = fopen(trans_path, "w");
+
+	assert(fp);
+	fprintf(fp, "s0=LOW\n"
+		    "s9=HIGH\n"
+		    "Base=Levels\n"
+		    "s5:c200.c203=SECRET\n"
+		    "ModifierGroup=Release\n"
+		    "Whitespace=- ,/\n"
+		    "Join=/\n"
+		    "Prefix=REL\n"
+		    "Default=c200.c203\n"
+		    "~c200,~c201=AUS\n"
+		    "~c200,~c202=TK\n"
+		    "ModifierGroup=Codewords\n"
+		    "c21=TK\n"
+		    "c22=HCS\n");
+	assert(fclose(fp) == 0);
+}
+
 static void expect_untrans(const char *in, const char *expected,
 			   int expect_cache_hit)
 {
@@ -177,6 +204,30 @@ int main(void)
 	expect_untrans("u:r:t:TOP SECRET REL TO BB", "u:r:t:s3:c0,c10,c12.c20",
 		       1);
 
+	/*
+	 * trans_context() reads back every label that it makes, and does not
+	 * display one that is read as another level.  Such a label is not
+	 * the canonical translation of the level that it is read as, but it
+	 * is no spelling of a client either: there is one for a level.  It
+	 * is cached, so that the level is displayed from the cache from then
+	 * on, alone and as an end of a range.
+	 */
+	finish_context_translations();
+	write_shared_word_setrans();
+	assert(init_translations() == 0);
+	expect_trans("u:r:t:s5:c203", "u:r:t:SECRET REL AUS/TK", 0);
+	expect_trans("u:r:t:s5:c203", "u:r:t:SECRET REL AUS/TK", 1);
+	expect_trans("u:r:t:s5:c21,c202,c203", "u:r:t:s5:c21,c202,c203", 0);
+	expect_trans("u:r:t:s5:c21,c202,c203", "u:r:t:s5:c21,c202,c203", 1);
+	expect_trans("u:r:t:s0-s5:c21,c202,c203", "u:r:t:s0-s5:c21,c202,c203",
+		     1);
+	expect_trans("u:r:t:s5:c21,c202,c203-s9", "u:r:t:s5:c21,c202,c203-s9",
+		     1);
+
+	/* The spelling of a client for the same text is still not cached. */
+	expect_untrans("u:r:t:secret rel aus tk", "u:r:t:s5:c203", 0);
+	expect_untrans("u:r:t:secret rel aus tk", "u:r:t:s5:c203", 0);
+
 	finish_context_translations();
 	assert(unlink(trans_path) == 0);
 	printf("PASS canonical trans_to_raw caching cases\n");
-- 
2.56.1

