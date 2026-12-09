Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.160.177
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796830160;
	b=K4iuhCiM6WZ4X77ra4SRR0l/cwVqt/tmcFmmGUiFI6vDrpHlWdUbbJ3t6+ieTMqH7TGI
	 2Z9gBIpXMHSZClDOXOPjRduLgxK2TqGsPg3+RYSiR0vV1kSGWDmegzlGdkfGzN8Bhfe/J
	 nkodE9A9zQ4Iu67XGotIy3HPDlXXUJoHH5SdXwcCT8zfPZnJAv1a1i6LY9zEbPi+tE8YU
	 kq/zFICWmKVsUJz0m2zgPppG7XF7Tcxw723CDNYVtMtxilY8B5JXTR7opFzDjXUti+tK5
	 UyUL75Jx1j1gTvkWVs90I4CIgwH7hg6RrOgTUAwfdxuBoS+D8cqkeTHHtVcD9ruKhIA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796830160;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=C/JKbOP8ITxTRSoJdFPrCJZ4uATbUQCsalqtLX51RWo=;
	b=jETZMwns/TD9rrs5Nue2ktAjgyrhspDWd30cFmbSrC4UgMVLx8nXKqb6XtcTLgi3zglt
	 OUMLaMMh6s9T4imFKPX4GT+Op830LbKgS2RPAraBKugPx4CLFn/ObbThEUQcGP50TsmBJ
	 31qur+9k+scYIkojzn6gpLEzOFkBMWjitMM1K8fW9L2CEodrR1X1BOTUqauDV1M7rGMD1
	 6sPtQ2rW1sZhnMQ2TAZzZcOKYlJ+yx/LAaajZQPEdFIF6quxadTGf8J4rISzHM0L2NQ3U
	 /mXzGjmdHFpFISUwDDobs+zIKPIVeBQ0tgGGY5Tgfi66JEaixmyoltOrMtxErXDLsMw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=aaYlgbKj;
	arc=none smtp.remote-ip=209.85.160.177
Received: from mail-qt1-f177.google.com (mail-qt1-f177.google.com [209.85.160.177])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9ED20606A685
	for <selinux@vger.kernel.org>; Wed,  9 Dec 2026 15:29:19 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9ED20606A685
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=aaYlgbKj
Received: by mail-qt1-f177.google.com with SMTP id d75a77b69052e-55d30c054dfso10913251cf.0
        for <selinux@vger.kernel.org>; Wed, 09 Dec 2026 07:29:19 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796830158; x=1797434958; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=C/JKbOP8ITxTRSoJdFPrCJZ4uATbUQCsalqtLX51RWo=;
        b=aaYlgbKj/HG9+w36Plp46fba1AwyJBvT4kIfOAXrn22fK+QtrEWENKLEWbDkc1sC/5
         USyJzKTMt9LxqglfG3FleAtArkFHizsuxrA+pfqwaH+UWoBSULpDA9uvANzq3R7Y9vv0
         HpLU6EJvvtLf/jX2/K8y7goD+lDgRUVNDeYDi8WHml01yDrfm8DzFjRFl7KS0GwSh8O0
         NepNdDh9rS1Fwa3A19GQf+MOuzTWVNg7TtbkxnmwqT6sAeLjfDAiZSyfHEBlcr+I+DJh
         Al2b/OpzqXew98nBFcMzESTW24czJH7eaXIkhH1YovwrTjwZxDOIdO6XEFfyCJpXByip
         yrJg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796830158; x=1797434958;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=C/JKbOP8ITxTRSoJdFPrCJZ4uATbUQCsalqtLX51RWo=;
        b=aESfNc8UpN1jNGGpLA+KnpehphvsKpjzQVO+VyYu9uQXNvvZ9MXJE3RqVF5QAYL/8z
         oqQbXA1HppxQ2uFh8yJbwZe90b5Och9mf+O16Z7WDiSQ0h8UifgICEexguU9Hr5exKpN
         Mt1a4iVIT6492SBcF9+Jp9QOl1J7TuhfQXDfg0PsD2Ux94fimO5xPxYN14sYtlhZBkxn
         XPWKSi0eXEsXQ6utg5Q/kympVMVXBEbFvVqLFB8OBvSBmjIo54je5e9drDp10Xxp0xw+
         5XN9DTduDel/ZNz3B884sYxmsDqmX7PpLPNyUj2RPfGllmWHkxdJoWSNjX+vCNmcr4L8
         tuxA==
X-Gm-Message-State: APuU4Z986u5I2Eoa4SP4v5lPqyiVC/DAxeoJalLkUUIWhoogkHHFROm0
	tQyUm87Dpmnz/BXtweq07DIKKaNZKeBr4/h9AeY1/dabovDXLnRO23NYrT9WnR7+
X-Gm-Gg: AZFdTZcUhysucdP8d2jovfjUCuKN05nzcVf4XQdKbGFv5EUWKF4CqbjErxyHSQkdpmy
	EjI4zln7SLh8p7roh3kBWENlMo11hdRiGl0wsAsnuD25lB8yVGLCgys1VfA3z+eNs4W/mgSkWIC
	yyN7+ZP2Vg5A3S4i3XrMj8dGQfKhhD1bRJ7xwFxoOo7VcO2a6DteFsM1NpgMsPndfdFBw9y0Poz
	jR0lOYd9NwZ+719aWaTvmyjG4m/jIScqqj7ZYd60wlKAuqCF1HsQ3oZo7OqgiSwPNzp0zopwxIe
	zBj9slUSE4Ruy8dSFKKOqYa+074CqhYF4yRRIyykqnujWkdPO7TGnXVQWU5GdTcq+wNMmRA97WY
	L6jnsbA/LIw4a4FAOXTrQgYHslhjOnqPE6AsR//WW9obEb/4bWSIwR9xgEQNCcYn33TkvTae7iC
	2nkrVFoQn48crIliv7UDDg2BB1kBdaW6dswIt9nKlP5zLz69aCda/h0eNZY45ZYjPd//vemo0M+
	i/LSyWiNTmtrRXS5ppY0xFl6HKn5kEnebafUkUfJ12hC7VGyIEBqEOb0XUV5twi9kXK4RJgcsGC
	REJ/npA1TxT0UDvNxn/kgIMRbeAuqcOsniFawCIZHW8OUmRTXgmJXRoJ0BMLNwTq8Mjmz48Rrwn
	0NtYStKO121WSkq1WwqixjPdQ9ObwenHtcn/Wl6gjufpOQ2CF6aY1dEaYoqP3kwS/AtdIFRltuH
	qNIa+KHuYaMfyju6wAlg10mzQNKNW9egEF4d76TCzbt6z5va8=
X-Received: by 2002:ac8:6105:0:b0:536:6516:2d8b with SMTP id d75a77b69052e-55e7da91929mr41248191cf.68.1796830158391;
        Wed, 09 Dec 2026 07:29:18 -0800 (PST)
Received: from fedora (ec2-52-70-167-183.compute-1.amazonaws.com. [52.70.167.183])
        by smtp.gmail.com with ESMTPSA id d75a77b69052e-55e7c45bee0sm23557121cf.15.2026.12.09.07.29.17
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
Subject: [PATCH v2 07/11] mcstrans: accept a modifier word in compute_raw_from_trans() only at a word boundary and fail instead of dropping text it cannot split
Date: Wed,  9 Dec 2026 10:28:45 -0500
Message-ID: <20261209152850.17653-7-stephen.smalley.work@gmail.com>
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

