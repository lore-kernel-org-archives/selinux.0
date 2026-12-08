Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.222.175
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796757995;
	b=0ChBzuUMvLfB/QmzNWMKF9ilnQv+tJtIYP9mxAF4c7GlUuXNZHIVgu43Yd7QkWSdUxtJ
	 8/ZD8YmfqJUePUBj9oSivyFN4CIaLJSBeL+2hoUNVL0AEj/Qt+jvBdboe15G86Pc+11hF
	 4LZlN7AzJ0fh2vgApbKewKxwWh6VmJhiPDczsYUMyMGoNMif5ERRJFGZHGuAmGb4mk/25
	 lVZwzQLu8QRVS1RmmjiRjSeR6n+JMD4cwj23ZVUKo6c+V7nYPLiZIZxxzTVq/DEx3vJ1x
	 3cMgRA2N76jVsv6FsQwTPlSawDiV26QWqxzQ5rTVtjhAeIV7mHq/9iIRJ8rmNowRWIg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796757995;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=sfgxwpCsULHdBg/ny23kVJOhXGa32qqOQ5vsdlWT+xE=;
	b=MHueTSMZbV7nzCX/zaVbrCjAmDSq4zpbpT7wrVw8RSH/G4gWcGVb5vRp/0tV75RSiwkm
	 e4CbvcsixclwtMJJHi/gd9RBR1ZgdoDcIIqKMQwJmiFx9pUBIu/zengG0JhOtGT8PFRLE
	 pQj1HM9zmshYFdbXSHqZIYBBjSwvgDtUy8BpWbBPRxKAr7gsZpul0hc3bBra6jNufBiOM
	 /udrRAY09mC2GgJ2PHThy33hqq4j+vfaRnVJXUncW83f2KAKnPhDzkhpYW6HCvMqJV42a
	 nmmgLntBMQmR3NulnFFLD7EO5dXUwl3/2OmcnefEqSCJa7WFxQkOeR+3k+S7dcy+4rA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="BbP/nIo4";
	arc=none smtp.remote-ip=209.85.222.175
Received: from mail-qk1-f175.google.com (mail-qk1-f175.google.com [209.85.222.175])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 83310606A336
	for <selinux@vger.kernel.org>; Tue,  8 Dec 2026 19:26:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 83310606A336
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=BbP/nIo4
Received: by mail-qk1-f175.google.com with SMTP id af79cd13be357-94a7cf5badbso21184685a.1
        for <selinux@vger.kernel.org>; Tue, 08 Dec 2026 11:26:35 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796757994; x=1797362794; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=sfgxwpCsULHdBg/ny23kVJOhXGa32qqOQ5vsdlWT+xE=;
        b=BbP/nIo4Dl1F9NCw5GxtH3rCzGm2gPXI4BHS07QNwVvcqlZtT0604Oy79pVEMHpHGe
         d/YRKks3HHYSfOl9CZvrx+3GMYXJDmyR3/zLzi6TlZcf6eeT2T4CCwIVhkXSDAJK6odw
         tNPpTOaN/E5IfY85/flck8qOiJu+Krp6+MkU8xY+J5QUS0U3bSEvIDlYez3v3NIoomTQ
         tb6J7WB8/xiAp0M13K6uh5v1FMfl6xmTqldHcuZ/n2saeH90kPDlifAhH1EHV/V47drn
         ICZr0wMwJmSkGJ97wCBSi2oTzkkN8750HLj/uRVWO96jyIgSVyAbLHnX+f4ysmBc1kLm
         A+Uw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796757994; x=1797362794;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=sfgxwpCsULHdBg/ny23kVJOhXGa32qqOQ5vsdlWT+xE=;
        b=fmj21+BG0t9ZbzxIsgzcxqs99zObhgbDfNCc+KsoPjZCHYv5qirPhfpZRv+Fj1Oc00
         FvNvxlcxUD9b7eck+0UXC5KJMK89wWKwEmDyPFEsCl+3F+HHwoewvsb1eZJIn45AfADl
         flceCv6osx9dC2Eb3qbp6YZ+X8paQUWbEy/ms6viIhrHbpxloBuQQ8gG12/grSfXXyO0
         lNrXJy80FPNPusbD9rUn7wuMTO+oPHd6v2fuU2d0OntbLXjQRjwGsT23HLOGw75HjJB3
         GOl9ZRnPohGe4Ly7pnsgDD6yYs0ms3d177M98mMzfoWU+5BxUEFIwarX+iwZFmskm5xD
         2cDw==
X-Gm-Message-State: APuU4Z91i3vLs5AWl3Dq5ePZrOOggNb04d1AapHr+EDLzYEg3qnffW/L
	Yg8wqqCUfaUzUOYaEa4t8z8p45N0RDpTgNN3HWcL2GWyFxQmHnu0rmgRyB/VZrJK
X-Gm-Gg: AZFdTZdKCPESo+tSew1lFbvjQDU9SlIZJiwNcYqJJG3M/RFwzEdmu42451bH/eN6jDo
	Hc9ApT9dEoZWyjtkADtowB9EtbYAyycNpOGCX1clniTZmEmRzyroJODuWDHiZMGlTWF3WbVM/jc
	Lg1XHWyjGMjEV6rmNMeMMrtV6kieYqiOiipB3SUUmZVzjaMKINOUhByjoWo8+61ueD8L8Q56Kb2
	8AGJr0X4hYq+lCsNTAqaj5YS3EMYpXZdIWV/KRO7gnk9eNP0uHnkPYneTcfL4X4S4T8cULQLqLh
	SOLkVlznxEYVMnFklTqbrsWxjLn79x8Q8WhJvpK4R/mNjIPR6NMfn/JKFPUrsS5fDydHXwNNgPK
	NvdUALMkltJVj1rmKO7uJabrgsWGCyNnwzJbsBvhtnruPKgNBFnhUE0+yDwoVPL7+J0Wgz+DbeB
	4SdmuWtH4T18GQA+5dn5DtNgIWQkiwab2Bk+2fi7w7s2AfMdSZKKsFYgpH/+3+BdAShoB+WAEWN
	1GnSlERpPnZqpMMcjI8skcage7QVaoZ9zWE4sNitfGCB8ZvsSWOtNcYJaoeZ9hZOAvtE8yMVBVt
	jdJ1ZS73ZHQjZPRZnsl58HKXaUR9bd7Fz004Y3N0DZNWZpVPPW3R3iQlkQsyW4xqHA70A7r16S6
	PuDJkreWPn2YbkqB83bGMOTeaYns7KPjl+y+NKFWL0sH5aZBQbOzaPmuycSKNzoSl0XazxuOzYC
	OFrGPReQ5rHvnH3dnmpF9ZSox3Kgah8BnskBJB9WWZbSkYfA==
X-Received: by 2002:a05:620a:f15:b0:947:af55:40d8 with SMTP id af79cd13be357-94ac2d22b56mr99911185a.9.1796757994418;
        Tue, 08 Dec 2026 11:26:34 -0800 (PST)
Received: from fedora (ec2-52-70-167-183.compute-1.amazonaws.com. [52.70.167.183])
        by smtp.gmail.com with ESMTPSA id af79cd13be357-94a7f4f627esm1249035785a.33.2026.12.08.11.26.33
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 08 Dec 2026 11:26:34 -0800 (PST)
From: Stephen Smalley <stephen.smalley.work@gmail.com>
To: selinux@vger.kernel.org
Cc: plautrba@redhat.com,
	omosnacek@gmail.com,
	jason@perfinion.com,
	jwcart2@gmail.com,
	cahu@suse.de,
	joe@nall.com,
	Stephen Smalley <stephen.smalley.work@gmail.com>
Subject: [PATCH 2/3] mcstrans: cache only canonical raw levels from client requests
Date: Tue,  8 Dec 2026 14:26:15 -0500
Message-ID: <20261208192616.31055-2-stephen.smalley.work@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261208192616.31055-1-stephen.smalley.work@gmail.com>
References: <20261208192616.31055-1-stephen.smalley.work@gmail.com>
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

Cache request-derived raw levels only in their canonical spelling.

Reference: ANT-2026-MZWYGQZ1
Signed-off-by: Stephen Smalley <stephen.smalley.work@gmail.com>
---
 mcstrans/src/mcstrans.c | 34 +++++++++++++++++++++++++++++-----
 1 file changed, 29 insertions(+), 5 deletions(-)

diff --git a/mcstrans/src/mcstrans.c b/mcstrans/src/mcstrans.c
index 54d7383b..8497cb52 100644
--- a/mcstrans/src/mcstrans.c
+++ b/mcstrans/src/mcstrans.c
@@ -1878,6 +1878,29 @@ err:
 	return NULL;
 }
 
+/*
+ * Cache a translation computed for a raw level taken from a client request.
+ * add_cache() also makes raw the answer for trans in trans_to_raw, and
+ * parse_raw() accepts many spellings of one level (leading zeros, signs,
+ * numbers that wrap, unsorted or overlapping categories), so only the
+ * canonical spelling, the one compute_raw_from_trans() returns, is cached.
+ */
+static int add_cache_from_raw(domain_t *domain, char *raw, char *trans)
+{
+	int rc = 0;
+	mls_level_t *l = parse_raw(raw, false);
+	char *canonical = l ? mls_level_to_string(l) : NULL;
+
+	if (canonical && !strcmp(canonical, raw))
+		rc = add_cache(domain, raw, trans);
+	free(canonical);
+	if (l) {
+		mls_level_destroy(l);
+		free(l);
+	}
+	return rc;
+}
+
 int trans_context(const char *incon, char **rcon)
 {
 	char *trans = NULL;
@@ -1910,7 +1933,8 @@ int trans_context(const char *incon, char **rcon)
 		} else {
 			trans = compute_trans_from_raw(range, domain);
 			if (trans) {
-				if (add_cache(domain, range, trans) < 0) {
+				if (add_cache_from_raw(domain, range, trans) <
+				    0) {
 					free(trans);
 					free(range);
 					return -1;
@@ -1925,8 +1949,8 @@ int trans_context(const char *incon, char **rcon)
 			if (!ltrans) {
 				ltrans = compute_trans_from_raw(lrange, domain);
 				if (ltrans) {
-					if (add_cache(domain, lrange, ltrans) <
-					    0) {
+					if (add_cache_from_raw(domain, lrange,
+							       ltrans) < 0) {
 						free(ltrans);
 						free(range);
 						return -1;
@@ -1947,8 +1971,8 @@ int trans_context(const char *incon, char **rcon)
 			if (!utrans) {
 				utrans = compute_trans_from_raw(urange, domain);
 				if (utrans) {
-					if (add_cache(domain, urange, utrans) <
-					    0) {
+					if (add_cache_from_raw(domain, urange,
+							       utrans) < 0) {
 						free(utrans);
 						free(ltrans);
 						free(range);
-- 
2.56.1

