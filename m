Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.222.169
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796826392;
	b=mVigK9RWj5kHtc1s7YEt7jZvuntcC7+U5swe2MFZMqmn4S12H7Y+9UUYihtZKaMabSty
	 XUg0adqZe8E50xnBCSlFhybWh4GyvaxwNXfoK0b3h9qE5zzWDiWhZ1Ngj9Q3xspJy7Fma
	 ezr5it3HLX3PGLHHdUNxS9ZdL5C56z4cPAqezYhqULOppA606SqeLQGEex1gIoIf4pn16
	 Z2fa1E59kaWps1lYcporqktm8orU69/Yr8wWNDBgTB1WnwnJXUGtcyJudkHVzdVdTBLTK
	 6sgdhfWGds91vQ9DBvUxafW3Labi6YZzRXWTXAhXubBYDkyz1eBGa1AsTwenVBYzX9A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796826392;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=C/JKbOP8ITxTRSoJdFPrCJZ4uATbUQCsalqtLX51RWo=;
	b=XqVvR255gKzRLRv5XKTTXnlUmejpVQgis+tUCg8/FubS1HN5hs1a1EleLXxsWUl3Gu/g
	 zr1ZyqII/qKQF0emOJjryMff3z2gGlrVsXppQBqatKridHDXLnib21fAf8Q9nm0XFwJzQ
	 g5UDmLK9RTO1dq+Bcb6uXt5P75c8hC19LtcPIMR7CT0AKqna0Yn8xwadRR0R9djSkhVjc
	 eo62FObMxDhfeESYVJSpnaLP3gJtMItjv2FSgnWNAJqd4dM8ovi+Twhi2U/SfhmppUEuX
	 jubHIlZWIDrjQV4TRndxO9N5ybw2dAuFYprxHMhMci7UYEFDK+om2SDHulWiFIzKO5A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="SrYZbA/H";
	arc=none smtp.remote-ip=209.85.222.169
Received: from mail-qk1-f169.google.com (mail-qk1-f169.google.com [209.85.222.169])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 718E4606A31D
	for <selinux@vger.kernel.org>; Wed,  9 Dec 2026 14:26:32 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 718E4606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=SrYZbA/H
Received: by mail-qk1-f169.google.com with SMTP id af79cd13be357-94958650b09so93959785a.1
        for <selinux@vger.kernel.org>; Wed, 09 Dec 2026 06:26:32 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796826391; x=1797431191; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=C/JKbOP8ITxTRSoJdFPrCJZ4uATbUQCsalqtLX51RWo=;
        b=SrYZbA/HPh5WpjR6jGBph33JE+KLxBcziilcZpvi/mqmJDf9C3vxtUi/bHQeO8jX/S
         aQXCyGdCMQfzQMLmv1NULz68Igs4RgStqVSDxqV97RaLU4TcM5CFT0h5aBt2yFK8Vsw2
         U7Thj0eb5P9qijPazqef3berVoqPXCO5Yr19WyaVDAL/CVoqk+MfT2CxqBn+K8KQxxI/
         kiWjHJdN4Qpu8hBAHz5ixpuMyHra5vEwlwmFOxoDcsMcf7bDfDW63oywOLU1Qjjk+7X4
         u+9eeYGONlymnRfo9RZSpnPVNRwUVFJhghIcSlAASV/7i61/h+Ues4+yYStge2KHZXgg
         4LWA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796826391; x=1797431191;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=C/JKbOP8ITxTRSoJdFPrCJZ4uATbUQCsalqtLX51RWo=;
        b=NGgEM2tg5oAln3zqDfYdUZH342yOFFyJlHfQnwbs1OOJ3KiOJ0DDZpJGZKU2Q8CihU
         FtK61qOzmS4Bo5VSfAU0JqsI4o+oddm56mwGyYzh3LFDXAOXekDxyhEELj6W5UWHdr2Q
         FNqVqFLjIt8blBnytdhQA76hEDZv20PLU6UCzgd1m1Tn6elUSTWXI/4QfO0IxAlcqEn7
         IO9pCELiDKMPqSgSzyOdTPv7CBqehOmg3a1XDVCfloKu6S0gUfNowmPOKZ2bzpE743wm
         PK857CFPE79T8VfGlhlsVLEcpG1mqOuepfR9q1aWXLLh8T2pvKETUY0Q2JGvtuEKfmxA
         Wb1Q==
X-Gm-Message-State: APuU4Z800gt+POyegKYZjhzQ5ZVX7jZdy0Q+7F22bxYuKvk6sL9LkkFL
	bE4+D14mAES9YyljWYISrZGcpEhItrnN9a9nez1SNL5JlKcg8ACoc0LQ61D+VPRc
X-Gm-Gg: AZFdTZdIGPY+iqfpneVUMcBY6WlEZBWmAfX2NAJiHL3U7dt5LuduZwIcBi0jPcW+ScI
	wZcp1mSphbUMNRbXP0Mrz4TnIfjNQbZpAiQqjXo8QQt45woDcJGKwtghgXjNlUFlwv4Fn6Dxaty
	iMdMk69CSODyZRQ86+6ROGxFG7xEOpwQwyw1Wznu28LJC5dvF4u70auGqGf31s0iOgajijp2D4R
	KIsAX0nviA2bKMXXh9crLxOHFLnS7DyLyrQrl68OtEf4NNGBZQVPtuH9SmNy9s8RjQRyV+kktm7
	JN/Q/brfr9fNFQu9/EhZYt9oWXkDTHY/HNuJt9XqsR85p2L+1SOW3rrRNL5pZdDA0HJYmd5Slf2
	JE5X8MxEe69LUdPDZxMOdNz0sWGMhZxqyGvMxBjXSbtJXnUwZRvsJgZCoWcsrcsGFqWtSuXzISd
	uo/7G5itQNfbT+n2zS4xkLPVmGlcKsu3SGqjl2Jtp5kWScoMPujmQrd7MfsiDPMT5NzQVL6+OKJ
	GlNxQ0dBR/nzfBlWln2FuVtmWslGeS19iZSlqMq2IKPheWLJ+hcmcaqMp4/02iMnU/VUw8QPzZO
	bqHUKzSo3ng1c0zf6bQiwdCBj9PpfumApWvbCHw7VT77/e+E2PEMw+PSNRTCvRhVYHxcbWKmgyo
	XUVWnlRgCqmcGLeyzmVV8oM6+mYIpLwTznYN1lnoqU3iAgYAEfd12cvDWaNByUFlsNmW5z9rCUH
	tATrVBf2x5g3b8zVpDGwUr0xF4gONlctjR7PWtJYOKXmBY6A==
X-Received: by 2002:a05:620a:440c:b0:949:7792:1106 with SMTP id af79cd13be357-94ac2ea78a4mr459172785a.1.1796826391099;
        Wed, 09 Dec 2026 06:26:31 -0800 (PST)
Received: from fedora (ec2-52-70-167-183.compute-1.amazonaws.com. [52.70.167.183])
        by smtp.gmail.com with ESMTPSA id af79cd13be357-94ac44289eesm189947085a.20.2026.12.09.06.26.30
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 06:26:30 -0800 (PST)
From: Stephen Smalley <stephen.smalley.work@gmail.com>
To: selinux@vger.kernel.org
Cc: plautrba@redhat.com,
	omosnacek@gmail.com,
	jason@perfinion.com,
	jwcart2@gmail.com,
	cahu@suse.de,
	Stephen Smalley <stephen.smalley.work@gmail.com>,
	Joe Nall <joe@nall.com>
Subject: [PATCH 09/13] mcstrans: accept a modifier word in compute_raw_from_trans() only at a word boundary and fail instead of dropping text it cannot split
Date: Wed,  9 Dec 2026 09:26:07 -0500
Message-ID: <20261209142611.127630-9-stephen.smalley.work@gmail.com>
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

Reference: ANT-2026-0R3C8BVF
Signed-off-by: Stephen Smalley <stephen.smalley.work@gmail.com>
cc: Joe Nall <joe@nall.com>
---
 mcstrans/src/mcstrans.c | 17 +++++++++++++++--
 1 file changed, 15 insertions(+), 2 deletions(-)

diff --git a/mcstrans/src/mcstrans.c b/mcstrans/src/mcstrans.c
index 6f4f97c7..891780f2 100644
--- a/mcstrans/src/mcstrans.c
+++ b/mcstrans/src/mcstrans.c
@@ -1363,6 +1363,14 @@ static char *compute_raw_from_trans(const char *level, domain_t *domain)
 		goto err;
 	}
 
+	/*
+	 * word_regexp matches every word as \bWORD\b.  Split the text it matched
+	 * the same way: a word ends at the end of the match or at a \b, which is
+	 * between a word character (\w) and any other one, so that "ATLAS B" is
+	 * not taken from "ATLAS BRAVO".
+	 */
+#define IS_WORD(c) (isalnum((unsigned char)(c)) || (c) == '_')
+
 	int complete = 0;
 	int change = 1;
 	while (change && !complete) {
@@ -1479,7 +1487,11 @@ static char *compute_raw_from_trans(const char *level, domain_t *domain)
 								    !strncasecmp(
 									    w->text,
 									    p,
-									    strlen(w->text))) {
+									    strlen(w->text)) &&
+								    (plen == wlen ||
+								     IS_WORD(p[wlen -
+									       1]) !=
+									     IS_WORD(p[wlen]))) {
 									if (ebitmap_andnot(
 										    &set,
 										    &w->cat,
@@ -1538,7 +1550,7 @@ static char *compute_raw_from_trans(const char *level, domain_t *domain)
 							if (i == g->sword_len) {
 								syslog(LOG_ERR,
 								       "conversion error");
-								break;
+								goto err;
 							}
 							p = triml(
 								p,
@@ -1573,6 +1585,7 @@ no_word_match:
 			}
 		}
 	}
+#undef IS_WORD
 	free(work);
 	if (violates_constraints(mraw)) {
 		complete = 0;
-- 
2.56.1

