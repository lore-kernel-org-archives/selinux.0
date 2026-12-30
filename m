Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.222.169
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798656533;
	b=xe9ChAfSvkDq87wnalX6KGODNM1XL8qy8I+tU547MyWnAD3TMCzHLUQ5bzSgPIyWxlXF
	 tf/DcprtFNSoZQGezld3LP//ZCl5W/khc3uyIz2OJUKMJgIpt6u6BB/yJauvZoT4ZeJy8
	 GAEoQ1p47ozbjlQ3I3ISWkhsygxwgWiPeedxFowv2Oj6gRd3c2GCAuiauqRsW8j5rKDz6
	 BNopQY6Nz0/Mzpta0x6S3NrNjujPivsozYd4FOpyXwUCLaS9gEUX58jy9ijsgvBFg37ma
	 MAQ4AbxXECAWsbm3Y+AnE462AqFlzXM6Q/2LDM+0YfI0KMXVC69lkRcWEq+2NsP7FQg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798656533;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=NOXqP0EwHqkSqvDRCS5qcD1osV+e5j8F92WHnaEvLz8=;
	b=EzwYKtkVWbX3Lhmb+B/G+p/mAR8haB0Rn+rHbSdWtbsIOsaLytdgF7/+KX3/gk1dnZqL
	 +jZoFYYPGvBAf9LATYVj1rQrmZpenk3+FNGqnFz38PkimRoeOTon9fV/YtziBTtY+mMok
	 cAeFssZg0HNWXWROsuElz8PE12C9XlsI/TH7nSFEo5WgRhfQ14z6Dgdu1nnKu3lDGI2zi
	 Yr8hQ61v4zyDEnvRA5RuWuhMksr3h1Gr9AZqSLuKDX2BxkaDwrtCYQawJc6kgARiCQMEz
	 Uw0DZB6Yp+PR17nubUu/Li7uIiFikodWXwtE3agrr035SnEhBx1SDZJliVn8tQ0S5+A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=qAK6bo+2;
	arc=none smtp.remote-ip=209.85.222.169
Received: from mail-qk1-f169.google.com (mail-qk1-f169.google.com [209.85.222.169])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3C135606A31F
	for <selinux@vger.kernel.org>; Wed, 30 Dec 2026 18:48:53 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3C135606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=qAK6bo+2
Received: by mail-qk1-f169.google.com with SMTP id af79cd13be357-9545d18b1bdso820233285a.0
        for <selinux@vger.kernel.org>; Wed, 30 Dec 2026 10:48:53 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798656532; x=1799261332; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=NOXqP0EwHqkSqvDRCS5qcD1osV+e5j8F92WHnaEvLz8=;
        b=qAK6bo+2fpudMmSSpaagRX0jZmd3OrYRpTzamXLeLeaB3fwLqAzovzWot5eildFkOh
         Cak0lXR2JiU5kpI8V4t/dVYFy0QqrrWsbGh+IEek4mM4HueobOKxY6ZKjutdbvzRtdkN
         xFlvKrAvU1JdqZqEIsepLkziRniBsoIRxX+GwolgsERhiUvouxu1S256PWRDmyH+AwyN
         43Eq24OTVoqKdpvghIztm73s4b/l2tWBIQSUA9tp1S+NR2RdryQ92du+909my+vY3e2h
         NwAtmLuwWCkNcFY2b3s6uOHi8xirbODfN0bFoGwh7tK9LNeTBROE/Osss7PnWxOct2PH
         Jiug==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798656532; x=1799261332;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=NOXqP0EwHqkSqvDRCS5qcD1osV+e5j8F92WHnaEvLz8=;
        b=czFgR0vbJHkxYV400IlcgTkvHrS0uwvPl9hQOQ7FPhkD0c2lVfMNojIGxK4T+721fl
         K0nankNT4B/7Fz+V0S5hyBH2q4RQvSz5379kE04unz71TwL/11SjCkyPP0LOLo3C0hCx
         /7eO17EH9kkB+OlBAzID1nrH7Du3YoO5rzjmxXyLMK8B6wD/m8IUGPrykO6lgS0LoqOW
         qUMHwl3H4StVEyeINEb1evJNZUI3CAw9XNVXW9mlGkOczU3emssx3XXmdiCT2mark0ec
         LxNxTlx3FqRmuGowc8p5hjBOXQ+yxugdVZ/Zkf+gbAqlGHokQeDnGNWV8w+4DhnzW6ZN
         vlfQ==
X-Gm-Message-State: AB4q+uHM/VOxvTPF3cAAhiAddxsNrpzMMEjscqGSuPyHSfyf0fHTWoCs
	jgYUim/4qLxXjGvH5ewpNN9RUDrLJE60fzZXuBSZ+ZD14QXDOXfJBAtRSA+gVIyh
X-Gm-Gg: AZFdTZdFR000JwoaQ4XEtcWnKYkBSz0aZy9EPfiYJYWfJmUiNcFQUv8r6Rpp3p0Z3S4
	HJJNUd0P7aRcE2KM4hX8iUbrM+QF/porvrKUb17Zke8HtOtRkPYM7aDl66G6O5uhnhbLgp1MrNw
	lqYWvVjyjBhRrxDaEh7+rX/XrCXKSjTcIZ4oClzRrxQAv58rTUvbufaG6EkoIUSnSwENILdV69q
	7Gi8HQtqvYsQdbiC5E5q9l0KyJMPVn12yu7f+lSzixAn+0kcOGhU4nV7OQyH0pq9nx/YdT4hPtm
	Y5wcC6qzQlQwSKxoA1MC5hvBiKk9yo42qnCdSAdgWVO9b1eoc8acMZEhwFClAAwn+LWoSO28ouz
	eEkWBqqsznxTUllDkMZq/zb124EuwUdUp2l0VWsqdXXLGm/22Ncu4KF4C6egrVuuy3zXTGWRUjz
	Pgd8G7oQmHSxZQHilGZzlwREcIpScXF5ofGKyESwuPEY7cqS+s1SZRm8xBsFR2uWdFMOG2FLalt
	TruDCNxNRpmUWk0wHbaHC8WlMVz30AidtX0ooMsKj854EjdZdEsI/jIiQt74N0aLd8T8mrbiNuW
	nQkR+STWDtCK/OtXa+t9A5xWntn1gPTkw7U2KJcRM+DsXlymkmCNxWh7NzL/VfO1B/JHrlM/t+U
	PI7ZpzJHHxKTJjIxtg1EHNOo2CFOB4fR/cAW+vRXkaiMSiqGV7oMXlyVRquux1KfPO2GVt9328H
	+jqXOIGGLmyglqieQ+843U7qLWle4IORLkZ/HH4dtyBwnvNCHH7Q94VEAVcCk10IQJRwaB
X-Received: by 2002:a05:620a:7114:b0:957:249d:5ea7 with SMTP id af79cd13be357-957249d5fefmr4646769185a.42.1798656531836;
        Wed, 30 Dec 2026 10:48:51 -0800 (PST)
Received: from fedora (ec2-52-70-167-183.compute-1.amazonaws.com. [52.70.167.183])
        by smtp.gmail.com with ESMTPSA id af79cd13be357-951df522e35sm2620719085a.24.2026.12.30.10.48.51
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 30 Dec 2026 10:48:51 -0800 (PST)
From: Stephen Smalley <stephen.smalley.work@gmail.com>
To: selinux@vger.kernel.org
Cc: plautrba@redhat.com,
	omosnacek@gmail.com,
	jason@perfinion.com,
	jwcart2@gmail.com,
	cathy.hu@suse.com,
	Stephen Smalley <stephen.smalley.work@gmail.com>
Subject: [PATCH v2 2/2] mcstrans: cache the label that trans_context() reads back
Date: Wed, 30 Dec 2026 13:46:31 -0500
Message-ID: <20261230184629.4049328-4-stephen.smalley.work@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261230184629.4049328-2-stephen.smalley.work@gmail.com>
References: <20261230184629.4049328-2-stephen.smalley.work@gmail.com>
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

One part of a label can be the client's all the same: an end of a
range that no domain can translate is displayed as it was written.
If it is a spelling of a translated level, as in "s0-secret rel to
aa", it is read back as that level, and it must not be cached as the
text that was made here, or the client fills the cache with the
variants of one level after all.  So the ends of a range are told
apart: an end that a domain has translated is cached as before, an
end that is copied from the request is read with the check of that
commit.  Where both ends give one text, it is a translation if either
end is one.

The test loads a configuration in which two modifier groups share a
word, so that the label of one level is read as another level, and
counts how often a level is formatted: none when that level is
displayed again, alone and as either end of a range, while a
client's spelling of the same label is still not cached.  It also
has a client's spelling as the low end, the high end and both ends of
a range to display, and more of them than the cache holds: none is
cached, and the label of the other end is.

Signed-off-by: Stephen Smalley <stephen.smalley.work@gmail.com>
c: Inanna Malick <inanna@recursion.wtf>
---
v2 fixes a bug I introduced that would re-open the cache-exhaustion
bug again; v2 ensures that we apply the canonical check for the
whole range if either endpoint was copied from the request.
 mcstrans/src/mcstrans.c                     |  93 +++++++++++++----
 mcstrans/tests/test_trans_cache_canonical.c | 110 ++++++++++++++++++++
 2 files changed, 183 insertions(+), 20 deletions(-)

diff --git a/mcstrans/src/mcstrans.c b/mcstrans/src/mcstrans.c
index 8e39492b5b1a..ebd64adf1f70 100644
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
@@ -2056,19 +2058,31 @@ static int same_level(const char *raw1, const char *raw2)
 	return same;
 }
 
+/* The ends of a range whose text trans_context() has made itself */
+#define OWN_LOW 1U
+#define OWN_HIGH 2U
+#define OWN_BOTH (OWN_LOW | OWN_HIGH)
+
+static int untrans(const char *incon, char **rcon, unsigned int own);
+
 /*
  * A label is chosen by level but read by text, and one text may stand for
  * more than one level, e.g. when two modifier groups share a word.  Tell
  * whether untrans_context() reads the translated context as another low or
  * high level than those of range.  Text that it does not read as a raw
- * level at all is not another level.
+ * level at all is not another level.  own: the ends of the range in con
+ * that were made here, see range_in_domains().
  */
-static bool reads_as_other_range(const char *con, char *range)
+static bool reads_as_other_range(const char *con, char *range, unsigned int own)
 {
 	char *rawcon = NULL, *raw = NULL, *dashp, *rawdashp;
 	bool other;
 
-	if (untrans_context(con, &rawcon) == 0 && rawcon)
+	/* An end of con that is made here, from a raw level, is no spelling
+	 * of the client: there is one such text for a level, however the
+	 * client spells the raw level.  An end that no domain could
+	 * translate is the text of the client, and is read like one. */
+	if (untrans(con, &rawcon, own) == 0 && rawcon)
 		raw = extract_range(rawcon);
 	free(rawcon);
 	/* not known: do not display the label */
@@ -2094,8 +2108,14 @@ static bool reads_as_other_range(const char *con, char *range)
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
@@ -2112,7 +2132,9 @@ static int level_in_domain(domain_t *domain, char *level, bool to_raw,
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
@@ -2126,13 +2148,13 @@ static int level_in_domain(domain_t *domain, char *level, bool to_raw,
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
@@ -2142,15 +2164,24 @@ static int level_in_domains(char *level, bool to_raw, char **out)
  * range as a whole, or that can translate both of its levels, does it.
  * If there is none, each level is translated by the first domain that
  * can, and a level that no domain can translate is left as it is.
+ *
+ * own: the ends of a range to take back that trans_context() has made, see
+ * level_in_domain().  made, if not NULL, is set to the ends of *out that
+ * are a translation: an end that is left as it is, is the text of the
+ * caller's range.
  */
-static int range_in_domains(char *range, bool to_raw, char **out)
+static int range_in_domains(char *range, bool to_raw, unsigned int own,
+			    char **out, unsigned int *made)
 {
 	char *dashp = strchr(range, '-');
 	char *low = NULL, *high = NULL;
+	unsigned int translated = OWN_BOTH;
 	domain_t *domain;
 	int rc = 0;
 
 	*out = NULL;
+	if (made)
+		*made = OWN_BOTH;
 	for (domain = domains; domain; domain = domain->next) {
 		*out = find_in_hashtable(range, to_raw ? domain->trans_to_raw :
 							 domain->raw_to_trans);
@@ -2158,9 +2189,11 @@ static int range_in_domains(char *range, bool to_raw, char **out)
 			return 0;
 
 		*dashp = '\0';
-		rc = level_in_domain(domain, range, to_raw, &low);
+		rc = level_in_domain(domain, range, to_raw, own & OWN_LOW,
+				     &low);
 		if (rc == 0 && low)
-			rc = level_in_domain(domain, dashp + 1, to_raw, &high);
+			rc = level_in_domain(domain, dashp + 1, to_raw,
+					     own & OWN_HIGH, &high);
 		*dashp = '-';
 		if (rc < 0 || (low && high))
 			break;
@@ -2170,13 +2203,18 @@ static int range_in_domains(char *range, bool to_raw, char **out)
 
 	if (rc == 0 && !domain) {
 		*dashp = '\0';
-		rc = level_in_domains(range, to_raw, &low);
+		rc = level_in_domains(range, to_raw, own & OWN_LOW, &low);
 		if (rc == 0)
-			rc = level_in_domains(dashp + 1, to_raw, &high);
-		if (rc == 0 && !low)
+			rc = level_in_domains(dashp + 1, to_raw, own & OWN_HIGH,
+					      &high);
+		if (rc == 0 && !low) {
 			low = strdup(range);
-		if (rc == 0 && !high)
+			translated &= ~OWN_LOW;
+		}
+		if (rc == 0 && !high) {
 			high = strdup(dashp + 1);
+			translated &= ~OWN_HIGH;
+		}
 		*dashp = '-';
 		if (rc == 0 && (!low || !high)) {
 			log_error("strdup failed %s", strerror(errno));
@@ -2186,6 +2224,10 @@ static int range_in_domains(char *range, bool to_raw, char **out)
 
 	if (rc == 0) {
 		if (strcmp(low, high) == 0) {
+			/* one text for both ends: a translation if either
+			 * end is one */
+			if (translated)
+				translated = OWN_BOTH;
 			*out = low;
 			low = NULL;
 		} else if (asprintf(out, "%s-%s", low, high) < 0) {
@@ -2194,6 +2236,8 @@ static int range_in_domains(char *range, bool to_raw, char **out)
 			rc = -1;
 		}
 	}
+	if (made)
+		*made = translated;
 	free(low);
 	free(high);
 	return rc;
@@ -2202,6 +2246,7 @@ static int range_in_domains(char *range, bool to_raw, char **out)
 int trans_context(const char *incon, char **rcon)
 {
 	char *trans = NULL;
+	unsigned int made = OWN_BOTH;
 	*rcon = NULL;
 
 #ifdef DEBUG
@@ -2218,9 +2263,9 @@ int trans_context(const char *incon, char **rcon)
 		int rc;
 
 		if (strchr(range, '-'))
-			rc = range_in_domains(range, false, &trans);
+			rc = range_in_domains(range, false, 0, &trans, &made);
 		else
-			rc = level_in_domains(range, false, &trans);
+			rc = level_in_domains(range, false, false, &trans);
 		if (rc < 0) {
 			free(range);
 			return -1;
@@ -2230,7 +2275,7 @@ int trans_context(const char *incon, char **rcon)
 	if (trans) {
 		*rcon = new_context_str(incon, trans);
 		free(trans);
-		if (*rcon && reads_as_other_range(*rcon, range)) {
+		if (*rcon && reads_as_other_range(*rcon, range, made)) {
 			free(*rcon);
 			*rcon = new_context_str(incon, range);
 		}
@@ -2257,7 +2302,9 @@ int trans_context(const char *incon, char **rcon)
 	return 0;
 }
 
-int untrans_context(const char *incon, char **rcon)
+/* Take a translated context back to a raw one.  own: the ends of its range
+ * that trans_context() has made, see level_in_domain(). */
+static int untrans(const char *incon, char **rcon, unsigned int own)
 {
 	char *raw = NULL;
 	*rcon = NULL;
@@ -2277,9 +2324,10 @@ int untrans_context(const char *incon, char **rcon)
 		int rc;
 
 		if (strchr(range, '-'))
-			rc = range_in_domains(range, true, &raw);
+			rc = range_in_domains(range, true, own, &raw, NULL);
 		else
-			rc = level_in_domains(range, true, &raw);
+			rc = level_in_domains(range, true, own == OWN_BOTH,
+					      &raw);
 		if (rc < 0) {
 			free(range);
 			return -1;
@@ -2312,6 +2360,11 @@ int untrans_context(const char *incon, char **rcon)
 	return 0;
 }
 
+int untrans_context(const char *incon, char **rcon)
+{
+	return untrans(incon, rcon, 0);
+}
+
 void finish_context_translations(void)
 {
 	parser_domain = NULL;
diff --git a/mcstrans/tests/test_trans_cache_canonical.c b/mcstrans/tests/test_trans_cache_canonical.c
index e88ce0dd61e3..310e61c933bd 100644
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
@@ -167,6 +194,47 @@ int main(void)
 		free(out);
 	}
 
+	/*
+	 * An end of a range that no domain can translate is displayed as the
+	 * client has written it.  When the label is read back, that end is
+	 * the text of the client and not one that trans_context() has made:
+	 * a spelling of a translated level there must not be cached either,
+	 * as the low end, as the high end or as both.
+	 */
+	expect_trans("u:r:t:s0-secret rel to aa",
+		     "u:r:t:SystemLow-secret rel to aa", 0);
+	expect_trans("u:r:t:s0-secret rel to aa",
+		     "u:r:t:SystemLow-secret rel to aa", 0);
+	expect_trans("u:r:t:secret rel to bb-s15:c0.c1023",
+		     "u:r:t:secret rel to bb-SystemHigh", 0);
+	expect_trans("u:r:t:secret rel to bb-s15:c0.c1023",
+		     "u:r:t:secret rel to bb-SystemHigh", 0);
+	expect_trans("u:r:t:secret rel to cc-secret rel to cc",
+		     "u:r:t:secret rel to cc", 0);
+	expect_trans("u:r:t:secret rel to cc-secret rel to cc",
+		     "u:r:t:secret rel to cc", 0);
+	expect_untrans("u:r:t:secret rel to aa", "u:r:t:s2:c0,c11.c20", 0);
+
+	/* Nor can such ends exhaust the cache. */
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
+		snprintf(buf, sizeof(buf), "u:r:t:s0-SECRET REL TO AA %s",
+			 suffix);
+		assert(trans_context(buf, &out) == 0);
+		assert(out != NULL);
+		assert(!strncmp(out, "u:r:t:SystemLow-SECRET REL TO AA ", 33));
+		free(out);
+	}
+
 	/* Subsequent canonical raw level must still enter raw_to_trans cache. */
 	expect_trans("u:r:t:s3:c0,c11.c20", "u:r:t:TOP SECRET REL TO AA", 0);
 	expect_trans("u:r:t:s3:c0,c11.c20", "u:r:t:TOP SECRET REL TO AA", 1);
@@ -177,6 +245,48 @@ int main(void)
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
+	/*
+	 * The label that is read back is cached as well when it is one end
+	 * of a range whose other end is the text of the client, and that
+	 * text is not.
+	 */
+	finish_context_translations();
+	assert(init_translations() == 0);
+	expect_trans("u:r:t:s5:c21,c202,c203-secret rel aus tk",
+		     "u:r:t:s5:c21,c202,c203-secret rel aus tk", 0);
+	expect_trans("u:r:t:s5:c21,c202,c203", "u:r:t:s5:c21,c202,c203", 1);
+	expect_untrans("u:r:t:secret rel aus tk", "u:r:t:s5:c203", 0);
+	finish_context_translations();
+	assert(init_translations() == 0);
+	expect_trans("u:r:t:secret rel aus tk-s5:c21,c202,c203",
+		     "u:r:t:secret rel aus tk-s5:c21,c202,c203", 0);
+	expect_trans("u:r:t:s5:c21,c202,c203", "u:r:t:s5:c21,c202,c203", 1);
+	expect_untrans("u:r:t:secret rel aus tk", "u:r:t:s5:c203", 0);
+
 	finish_context_translations();
 	assert(unlink(trans_path) == 0);
 	printf("PASS canonical trans_to_raw caching cases\n");
-- 
2.56.1

