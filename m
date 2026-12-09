Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.160.178
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796830160;
	b=GHmBNXLgu5gqHtbuyku2W83oMBeTI9XjOkOM2AZ0ohOy82i/Wa0Zic0H44jrYxpn5ahF
	 dkB5w5KTw4lRP/yfKmqK5PpQNdGfyRlYSKfdQSTV9XyKCSbItYx1pJc4Tmx1HX3gkvlrq
	 kJ2sVqVtjElJwcRAGW9mkvMmUUxUjO6OVgMDcH8rZw92UdbAeX88hYnp5qudF6+gV1hVb
	 NmdJlHk0lSQMDCkV7TqwVd4Xkx1hcgLngT0qAXstQzQXe3vR+9u1LchE0DXy6hAgNpwgt
	 vKUbPQAttoNqBilllf+cg3JSUWXDzOhWsPKJp+1oQaOJA2TVmdSxJ8qKHAhCj9foJbw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796830160;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=v4FyqBR57UPI0JV6HOjus49zlX+YfhtmyU2kuQ75yYQ=;
	b=glrk0zKa6fhd1ZzxA8rf58shvjAThwYozypEL8I3HptltFHvnkGVmKfyylaP6ilnO6M2
	 tQhb3rWBJz8MZfX+KsatqZBAeJ5tfA6iFwtDgGIPR86ntkwLn7KJT4anIH6CDpSrINtsj
	 tdBjkNBZgjfI4qLvJMpS57I5PSxWgK1Y1orizTNR4H8rXw0SghFLO7UNNJIGdtbG9p6qA
	 y9Ldu26/Q2BT9vZ1Ug4RsSRXFJ5WqiX1UvN1j4fY+qDtpp2ly5zu2piDF0O3T/Tsdjsfx
	 mOa4o5dpCcSDWHP4fxJ7WagCcYUi69VXUWscQKguISMi9BPr52Cn2925LnL+4j1LtGQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=LorP9xJI;
	arc=none smtp.remote-ip=209.85.160.178
Received: from mail-qt1-f178.google.com (mail-qt1-f178.google.com [209.85.160.178])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 77EB3606A680
	for <selinux@vger.kernel.org>; Wed,  9 Dec 2026 15:29:20 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 77EB3606A680
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=LorP9xJI
Received: by mail-qt1-f178.google.com with SMTP id d75a77b69052e-53639b8903bso10620941cf.0
        for <selinux@vger.kernel.org>; Wed, 09 Dec 2026 07:29:20 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796830159; x=1797434959; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=v4FyqBR57UPI0JV6HOjus49zlX+YfhtmyU2kuQ75yYQ=;
        b=LorP9xJI8MCDVpJ2AbGGsaHB/6q7BohsBTEi7/fWh3Zk4Sr/qXAGqvYhdDHpnaunxE
         ucuobpUNWJK2TkYmoRntE8AAOeiu20c0YSlEmWCxqbPEYl73tWp3NERLk1P4iqxwR/vZ
         Zi+uPTTBJ11SbkXXkwvpAVp/9Oljeg2wBsiKjpyJGfaEVcersQrM/RC27SvnhdU8JU8q
         bxuyBX0UYAAFqZRDX4YDskqrBVOHS99FRdIs1b/VAgjE/FtiyRU9e5Ad6Bw+MEm6z8a3
         tRo+gFQUXivM1jzFJx3mGeFVafegQ9iznp50r0wDKINmf9ygKqFVQMDH3FMAlXc9AiwL
         8NKw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796830159; x=1797434959;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=v4FyqBR57UPI0JV6HOjus49zlX+YfhtmyU2kuQ75yYQ=;
        b=InECEMhuzjJmcP++JRSftWQFJ2HxnB1YYEOewVOqnZPHcGL3P5rXxD2lZWg80SJeNO
         xcqNr/OTpaNvCg/TSPaGtuGy+/upSbuuKW9Wo65r9Z0N5K47Dr5jJhiQKmCMyv2W4F6K
         tuQsLdkIeKmPGEAANDymx1XH12MF8FVmkpiWX2g4vwYfjjbFkdzSIgNRE/0YzcWcP646
         GMRr/Qnn6+fljI2Uy4rXUYCToPd58iE0ZmUEf+fytSqwdneM7rOm+dIuJu/V9iyDJQgx
         k2IXow9XKgRJkz9hGvpiuPl0CS7p+PZ/6+0TiXAqkgm54kU3MvqeNP4bzItX87CWn49e
         tqNg==
X-Gm-Message-State: APuU4Z+Fqio0ryss1xGSWphd3WfJZdbIY7zx5xt3c/Y9+yrrjRrN7WzP
	ImhayRsT7/nIoiyIMoXGDOZXtK16+skSgHD3fxHLnXmvzW/SIsEH5UWyfLm/ZfiH
X-Gm-Gg: AZFdTZeRh1D2h18aA962DWgZX2YUK8pJw8o7mCgcW2cWGKpf0Twlot3MhAQdlZ1Oy05
	kXuXe2kDSZ6of2vULivp3EFCXMNQ9XyLJXy0PrJXgYvM8pywMWYzxHhk7nZHsC3D6FMCsKGBisf
	Pu8TFXAHhQC9HoSxIT2J8qlD0CAynmYoxBWWzOF4J84pJGsyec4sTrknlLvlRgebYhWKr4nocRl
	FhVNx+GRL8RRJyzD/2/c+Rm65rL8johdWNjWfnEdsmuZFmouOuke/b36EFVLxVpRwlklyswYSr+
	wwAFi2dXqEiSZVtuHStMjg5+FUq10n770odrR5NbqsyzXXw9G2bGINBran8iFvL0hL9hDAcsUkg
	/AStDMn7MH2HWPbqvpgBvME3i1vbKeAo1b3jPBfes313t6T5Kd3Rw1hxHplnrfFPOF0RyXmvIb9
	S8NK+M3F5g37mWtQ+A0p9YvpzUmQx65EQcdIyluWyI2rxmJL1Bzx90ISxs1o86HHieERRqxInfy
	0ORMAjQwWFnLsCmxhdWclN5bqO92OuUhG0yA0nUtunk0E5IpQvGcy1sBrEEY9xEnfJUoJHG5bGj
	P9oSqrpkHD4h5ehkOhlqxhUy8ZQc0BvEk7KF3ldU97etr86Sk5unEmhVEtDdywQwHdcfqdhZH9R
	9R+yWvKAJ/2S6nYqwHiEGc1dg3TSRrUqlLh1JaLZSuGTXr4RN7LQHTTnHBJM+4Mt1A5CuSWIblS
	IyWY5JoJ9dR2wSlruLwFs0m7ympXoB6WDGJu+n8xwTzFg6IvvZzRxCwRwCjssG1RYllvI=
X-Received: by 2002:a05:622a:1ba3:b0:531:2eb:be76 with SMTP id d75a77b69052e-55e67b4281amr90197651cf.22.1796830159171;
        Wed, 09 Dec 2026 07:29:19 -0800 (PST)
Received: from fedora (ec2-52-70-167-183.compute-1.amazonaws.com. [52.70.167.183])
        by smtp.gmail.com with ESMTPSA id d75a77b69052e-55e7c45bee0sm23557121cf.15.2026.12.09.07.29.18
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 07:29:18 -0800 (PST)
From: Stephen Smalley <stephen.smalley.work@gmail.com>
To: selinux@vger.kernel.org
Cc: plautrba@redhat.com,
	omosnacek@gmail.com,
	jason@perfinion.com,
	jwcart2@gmail.com,
	cahu@suse.de,
	Stephen Smalley <stephen.smalley.work@gmail.com>,
	Joe Nall <joe@nall.com>
Subject: [PATCH v2 08/11] mcstrans: end a category range at the last set category in mls_level_to_string() and mls_compute_string_len() instead of at the next visited ebitmap bit
Date: Wed,  9 Dec 2026 10:28:46 -0500
Message-ID: <20261209152850.17653-8-stephen.smalley.work@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261209152850.17653-1-stephen.smalley.work@gmail.com>
References: <20261209152850.17653-1-stephen.smalley.work@gmail.com>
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

Reference: ANT-2026-BYRPWS4I
Signed-off-by: Stephen Smalley <stephen.smalley.work@gmail.com>
cc: Joe Nall <joe@nall.com>
---
 mcstrans/src/mls_level.c | 84 ++++++++++++++++++++--------------------
 1 file changed, 43 insertions(+), 41 deletions(-)

diff --git a/mcstrans/src/mls_level.c b/mcstrans/src/mls_level.c
index 7235fdb5..df82926c 100644
--- a/mcstrans/src/mls_level.c
+++ b/mcstrans/src/mls_level.c
@@ -83,7 +83,7 @@ unsigned int mls_compute_string_len(mls_level_t *l)
 {
 	unsigned int len = 0;
 	char temp[16];
-	unsigned int i, level = 0;
+	unsigned int i, last = 0, level = 0;
 	ebitmap_node_t *cnode;
 
 	if (!l)
@@ -91,35 +91,37 @@ unsigned int mls_compute_string_len(mls_level_t *l)
 
 	len += snprintf(temp, sizeof(temp), "s%d", l->sens);
 
-	ebitmap_for_each_bit(&l->cat, cnode, i) {
-		if (ebitmap_node_get_bit(cnode, i)) {
-			if (level) {
-				level++;
-				continue;
-			}
-
-			len++; /* : or ,` */
-
-			len += snprintf(temp, sizeof(temp), "c%d", i);
+	/*
+	 * Only the nodes present in the ebitmap are visited, so a level
+	 * ends when the next set bit does not directly follow the last one.
+	 */
+	ebitmap_for_each_positive_bit(&l->cat, cnode, i) {
+		if (level && i == last + 1) {
 			level++;
-		} else {
-			if (level > 1)
-				len += snprintf(temp, sizeof(temp), ".c%d",
-						i - 1);
-			level = 0;
+			last = i;
+			continue;
 		}
+
+		if (level > 1)
+			len += snprintf(temp, sizeof(temp), ".c%d", last);
+
+		len++; /* : or ,` */
+
+		len += snprintf(temp, sizeof(temp), "c%d", i);
+		level = 1;
+		last = i;
 	}
 
 	/* Handle case where last category is the end of level */
 	if (level > 1)
-		len += snprintf(temp, sizeof(temp), ".c%d", i - 1);
+		len += snprintf(temp, sizeof(temp), ".c%d", last);
 	return len;
 }
 
 char *mls_level_to_string(mls_level_t *l)
 {
 	unsigned int wrote_sep, len = mls_compute_string_len(l);
-	unsigned int i, level = 0;
+	unsigned int i, last = 0, level = 0;
 	ebitmap_node_t *cnode;
 	wrote_sep = 0;
 
@@ -134,31 +136,31 @@ char *mls_level_to_string(mls_level_t *l)
 	p += sprintf(p, "s%d", l->sens);
 
 	/* categories */
-	ebitmap_for_each_bit(&l->cat, cnode, i) {
-		if (ebitmap_node_get_bit(cnode, i)) {
-			if (level) {
-				level++;
-				continue;
-			}
+	ebitmap_for_each_positive_bit(&l->cat, cnode, i) {
+		if (level && i == last + 1) {
+			level++;
+			last = i;
+			continue;
+		}
 
-			if (!wrote_sep) {
-				*p++ = ':';
-				wrote_sep = 1;
-			} else
+		/* The previous level ended before this category */
+		if (level > 1) {
+			if (level > 2)
+				*p++ = '.';
+			else
 				*p++ = ',';
-			p += sprintf(p, "c%d", i);
-			level++;
-		} else {
-			if (level > 1) {
-				if (level > 2)
-					*p++ = '.';
-				else
-					*p++ = ',';
-
-				p += sprintf(p, "c%d", i - 1);
-			}
-			level = 0;
+
+			p += sprintf(p, "c%d", last);
 		}
+
+		if (!wrote_sep) {
+			*p++ = ':';
+			wrote_sep = 1;
+		} else
+			*p++ = ',';
+		p += sprintf(p, "c%d", i);
+		level = 1;
+		last = i;
 	}
 	/* Handle case where last category is the end of level */
 	if (level > 1) {
@@ -167,7 +169,7 @@ char *mls_level_to_string(mls_level_t *l)
 		else
 			*p++ = ',';
 
-		p += sprintf(p, "c%d", i - 1);
+		p += sprintf(p, "c%d", last);
 	}
 
 	*(result + len) = '\0';
-- 
2.56.1

