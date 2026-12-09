Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.222.177
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796826393;
	b=nsFiDltft6H1gmwtfkEao33ibdSd/1w9OvlPx76EtTHvqtnP8EelMdw9PfU+QX7lXjgX
	 1TUSgLP39QrG4YPSN6F+5iAR1tAKesv4M/jD+6wg2J+GB59bvJ9S7+cVVwVBdh/2NesA8
	 fitGHEJJjtT6qOKOfkmeIbTIkGTZB/zjtLfzWgU0iWD11BIArBqHZlJk9SmQrj4HSIL3M
	 kjwT5OXSqJ3omwRSmis6aBL8PfO8FabNYPHdxwplVpp8UvyZqlpmOibDNSorOa4Ewi5Im
	 Hj43olA1H7MyHybkXqQJULd4djr9a93SS/QbOIT0hFGYQKBdSDBXGRqiy2nXvTjvQRw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796826393;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=v4FyqBR57UPI0JV6HOjus49zlX+YfhtmyU2kuQ75yYQ=;
	b=m5pqpR0D5iRkfHCPpDO5Sn636Ov5spoz8cMxEK7G0j6W8pWal1WlW50WCxDScwjs31hB
	 1SJYdqtUGoRrZYKlaY7vq1P/uXxGH0jqNPuzFolSiQTVTIeyzlStBPZJFnmWhNhlVEj3N
	 mpTpkfpoFbk9r+bM0yyv8P4rGKDfNHpaSfrSOKOpW2KbPgSDMtwdipiEq3H3BeaHDOBE9
	 GNDCCbZeaYyXcEFk/S4qWdATgC08Ij41C5e5UaPK2PUwOVl4rrnDuFZvzmy7MMPQPUnox
	 kOVayKu6odkHsemVLfcvaIyU2Wv74KdXY+czqdRAVsLEl/ZC6obeWPUgfE6lLuK1TZQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=y55wm4Ml;
	arc=none smtp.remote-ip=209.85.222.177
Received: from mail-qk1-f177.google.com (mail-qk1-f177.google.com [209.85.222.177])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 01163606A32F
	for <selinux@vger.kernel.org>; Wed,  9 Dec 2026 14:26:32 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 01163606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=y55wm4Ml
Received: by mail-qk1-f177.google.com with SMTP id af79cd13be357-9495d543b91so68731985a.0
        for <selinux@vger.kernel.org>; Wed, 09 Dec 2026 06:26:32 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796826392; x=1797431192; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=v4FyqBR57UPI0JV6HOjus49zlX+YfhtmyU2kuQ75yYQ=;
        b=y55wm4Mlm+plM+oAZlpUCKWVHfZfo+SYA/yOplfW4hvFip0m2zgXFgxMoS9Mf62NBC
         O8/OhqOisTYN6xOUhsUIPOw6e/S4zDcx92KQyZEIE8LS9di+1iqt9eCH3eKkUY2LLQTY
         Izdg+ZqN3gSJxkPmzfVrO/CiUda04YQtzgR4n/3xYcpbTcTV62UyC1TBZM2ELgDEX+TI
         XMbAm/hYx9vscE4dQIl7yeApM+LZ913iGpJjACZohvzPjIHsc2zPAXHAQuQAhRLmV8RP
         75Qq/pK9fFeFoVeck/F/rcPr94K6NcwTHVz1Hxw0hP+i05VC6zi+b3Hrmh6xuZ7EqPG5
         ksyg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796826392; x=1797431192;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=v4FyqBR57UPI0JV6HOjus49zlX+YfhtmyU2kuQ75yYQ=;
        b=Dv57kEeVEk59QK4Ix6RrtNmoSScLmTrLAtIk/2EDgtd9UAduv0sphWxfwJRK0W2mJp
         7+9VvsdL0Y5CxApYfRGYdVL8I2vUlX7A3uYFkzH1PaGVeRfC/Kh4QmFLYO+e3ZHKwJuj
         jI+x+76Mph0n1muEbYIaVTPUd3kXBLdc/HENFwN3HzST6gtu3o3ywoMcz46eOEUN4hJy
         ZX2vurZzOlAN927bwtRTymmEv6q8uUX2j/WuWd1aILaWQYJeG4/exRNvmnFfqI5FuAMb
         xEwaJxIoG/r1cgRanEOlG6a+G8Yof7WBJpjlGami9AgzhbYnxIUfbIs5uQ3xdK0EUrm2
         8Ylg==
X-Gm-Message-State: APuU4Z/eTuxRRtxc0BrLmNJ/cfPucNZYYJ9+hCb8ePkG0XqIikiCVE1a
	5MzpiH5JlVAoCq8QiRo7yqfDwQBeMUgwVdYlUqe+Wfu4fZcvmceE8I6kOyouG9Zn
X-Gm-Gg: AZFdTZf4oWl3HSH5OCiovNm7RnwqcMFfXt08Dla0TJaFXFnpBlN+CkhUhFOcAGbv718
	8NkhzRN/SEV6h96YJ/0X+gPzqOz+755nnH0+tYrEtGSyRi7ZsXA0bah2MbufI3ZJT5RdWfHicMG
	KLQp7Vds/smSIn+e9AIVAHSRrI3Sr21h2/kJLXDn6na4b9r0L5vsX0tjvGp0ymueaw6m+HYiKwQ
	iBZS3I5eyIUcr8tsSQeM5TqVJZcwL3R4ugKrvXTvJI7ISm83cQ/eFBGsA+YEvLeKXJEl37lLDWp
	WqDnBYHoHEfFGzJv2QED3F9LCdBNpMcOBjMKCjyUAsqinNqGT1fBh7/+9omhIMB7/Nga6y7cvr3
	aTgpVSNdB2oJVIhVXSHTcdoSAK1yA5A/XNAIULd6wASVXitNjHCdQKMLbot6qc7I8ORopV1T9LO
	mPYa1LChL71TNQ4p3E8YEW4yAqeZ9MELr5B4x4DH4FvIwt4+AhFkt58rKgeY+nAjVioYSI8x94J
	L5H0DufJ7GTUJLCAUZS3jC++7gbDbV3VGuKYXudE2NeArDO3SqcpVsHNYNl+d5B/OLdt3hNLHgR
	yIofrU2llu6J15d+E6lKEvQHVb7TaLsoTFvbE0dK1toIUwUFyQCDoOpuYnwt8ycXhHwmZIuenJc
	98d1ZSUZlsJlqw+pJEdgncpSOJ3KccJj9efM6RooZf5wzXuExgrCiDyF4ikZj28CnlmEIx/LoCs
	azqniVsOUQrBGNJTCpmgL6e6clLqcOYUUG8J/iAuM5+HMNrg==
X-Received: by 2002:a05:620a:290e:b0:94a:5241:1e with SMTP id af79cd13be357-94ac2e64283mr484071285a.1.1796826391716;
        Wed, 09 Dec 2026 06:26:31 -0800 (PST)
Received: from fedora (ec2-52-70-167-183.compute-1.amazonaws.com. [52.70.167.183])
        by smtp.gmail.com with ESMTPSA id af79cd13be357-94ac44289eesm189947085a.20.2026.12.09.06.26.31
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 06:26:31 -0800 (PST)
From: Stephen Smalley <stephen.smalley.work@gmail.com>
To: selinux@vger.kernel.org
Cc: plautrba@redhat.com,
	omosnacek@gmail.com,
	jason@perfinion.com,
	jwcart2@gmail.com,
	cahu@suse.de,
	Stephen Smalley <stephen.smalley.work@gmail.com>,
	Joe Nall <joe@nall.com>
Subject: [PATCH 10/13] mcstrans: end a category range at the last set category in mls_level_to_string() and mls_compute_string_len() instead of at the next visited ebitmap bit
Date: Wed,  9 Dec 2026 09:26:08 -0500
Message-ID: <20261209142611.127630-10-stephen.smalley.work@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261209142611.127630-1-stephen.smalley.work@gmail.com>
References: <20261209142611.127630-1-stephen.smalley.work@gmail.com>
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

