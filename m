Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.222.175
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798492076;
	b=U/gWr6o0UZ5VbP2uoco0fZ42qLV5BSLH4+KRE/Aogrwin+v/jxarjU0bbDr2e8NKFSi6
	 5fPGz8FBvboZtjqKWcgx44/OQyQKAFh+Ge7IuwF46pQ5LRPRq4GpJFuxkqbVhDuCoCnom
	 exOQQQjxne+Z3Wjq2WRBquT3oz8nJaOjMOStzCuUq/sRTkTruaAyD0fN0PCQ0EZtEucO0
	 wZhT5itCmu3gdiefHnOHVHqNzWr0DP8MG6m31R9P1PSbaXzdpEyNnZ5K0J39Pz/MZ8PL+
	 tftE8rFKnvXn4O0Dksx/pNIAHjE8do6rQ+ZjTKtfibPqZ2mz8ZDkCs3YtXBlVVcylxg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798492076;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=62mcNPDSOSDETdk/OWF4Y+VyZJF6ON4dryXevHNFSgw=;
	b=Ek0VDQ3FBplCuRnJ3/BPKLU3f8LAGyFQVjSNI1emJDohWcr71l8DBUwU6w3uPxpX/qRJ
	 HHjS0siXJjzYfXrtppqOxSBKaozygDhF4L8Eco89TjG8SNAFu92HTrVWmB5ROKARwNw8H
	 VpNHurOofaJu1wPDPIr1j2MTLId3Hb4Ii4BlkJ3NOAvIXng76wVWlaPNZsi6vq55ADfJz
	 s8hskBzmWV7q5OaagnZUAT6TKtdBiotFGzJD4bHxtiLvEFmYbKMxWpJOnEjUJxun0lxr/
	 AFYzSf5Zmqaf9M3nHzCv/PjdIJMSj0k8WsjrGveDmRv81EtjMSjmhmEVPcOjm66bU/Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=iXehZ1yb;
	arc=none smtp.remote-ip=209.85.222.175
Received: from mail-qk1-f175.google.com (mail-qk1-f175.google.com [209.85.222.175])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DE8D1606A69B
	for <selinux@vger.kernel.org>; Mon, 28 Dec 2026 21:07:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DE8D1606A69B
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=iXehZ1yb
Received: by mail-qk1-f175.google.com with SMTP id af79cd13be357-94f7bb4890dso930382085a.1
        for <selinux@vger.kernel.org>; Mon, 28 Dec 2026 13:07:55 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798492075; x=1799096875; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=62mcNPDSOSDETdk/OWF4Y+VyZJF6ON4dryXevHNFSgw=;
        b=iXehZ1yb0cUh/p9xroeRCM+Duh6mXSuFE3OmJxjfUqZgblDVPHIockX7WPtVKqJxBR
         dYeqI96f6saht+Pu4z22wpYZjnqVVC/duPjhtanMWDyEL4YnHgNeCSzeV84fOqhUfdeR
         5/a5G6AVC46TTf7MZigWcI3NqbVNBr6ThzGwCLwoCaOkFZRAjZS6HKqiqZnd9AGhuObg
         toilCITMt2XZQww3RBVBrQUhZieXjW2EdWfV3CSLTMPoDwCbjtJbP1Bmjy+NWdj9tTUR
         xuINjvwI6V80c8ES/AFmU0SWjR5FSKns/6MChF3996yKc/PXAjZdqoqhVsk/HcuGDWre
         fRrQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798492075; x=1799096875;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=62mcNPDSOSDETdk/OWF4Y+VyZJF6ON4dryXevHNFSgw=;
        b=E2HY/nlWXSMoqqJRIhpE/gDR8k8jyJPb69phQl6WD94y68OKLpYWJkCI1IlpcuhMPI
         4vJBsTxOAO4Fns08flGNO9KKECnOlp4g0cciCN7WJLG66qGIri048cgHeCxZUPWl0JJC
         /Pyrl7W5/t12ZLXFPNhgBQ9/c8sq0oWCpeh05VfT98/NrdfZMQqCKoU6zqqWIjmzWMg1
         TvxlNUcfnaUhaIy6SxUDcpGF/BLGW2GwJCMz6i6EzzcU2N03SYDn0ZzkSCQgVGNPy/dY
         DIzQs2kouMLFZ6uuafZKnte5mAhs3R0Qg7AXK1iVShCrV/sCjS+pZqgbmI+t3W3RaKSQ
         i+jA==
X-Gm-Message-State: AB4q+uFwYMfisgl8jCa7++6/WKOQm+oVIaedlP9p1/WlZryfdz57kGh5
	WRGRvk4KkpxmWOZLTF0L6LduLitoFmhWx5hXT7w/nrCIxNTn8kGIFQIhm5K/Oaoj
X-Gm-Gg: AZFdTZcVGzlssZv7xvdtYkSK6Dup2oSWTh//S3H0qsP9vtlc4YwDWe9blvA+V9GKd/f
	U9x1qrKfGChgF0JmSzds0WfOPWbteydQOdn2zQxOkZXUW/Q4Hqw50KjHb8P4UwfkC/ZzZvHJ4RL
	GmaTv+GLzkP03gbaELjJptoqNYmFyCPwBrIBktHNUhulnKK7L1S6ZXkBUXRLmEPkhxgXl/Cy0IS
	etOGbdxZ2MoNNvD898OHPU4KYzQBEkUInnFrbYyMFiRPP3FZn//M77avSwNont7yjBU6KCimmaI
	6LRmGovXvPbziERjAcdC7oAOHlm3TGCPMTZixrIIEn0Vk2xjvgkPO6+uJq5XKR3fhdSzoM5JOjo
	6cJsONPqVSYHuPGADpn5sRmSw9Hmi5MiBzywtZ5fAdehM/vPguC7gWe7aw3GiiVAg5ove32GqAK
	rvfsBBueC8CipRW+WmAaLo44ivP3xqkoHZI0K5P3DEWiL/FYSm597bF8N6UD4S1G3Dx27mbjfv0
	Hk35ibikON/5D6AMwP6H6o7cQx3NLsBOHEd/kG7SfolX5L2b9O9xHCusxrXqsQuenj0RE8E6fd6
	rxfafyJDsTpAlP+BjRS5iJ2/ziabDA5Hf2b6EJ+j2l4ExG4j8mwivpd1loDkwI4L7H9bteUjPzR
	R3oCVlfo5ubgbDAChvoISyOUUe44JalbHR1DwUFLo3Esg2G5DrCdY6RrUO/PXfXqKzzsSiO3U1u
	FowEzGOPfIq17fqTuCARvbYwVo4K6UrcaTbcVzgvXVHi9V41+ZLCGFXQLT7wuEgTc8oPxj
X-Received: by 2002:a05:620a:4109:b0:94c:919f:7867 with SMTP id af79cd13be357-95627c1ecbdmr3754634585a.1.1798492075031;
        Mon, 28 Dec 2026 13:07:55 -0800 (PST)
Received: from fedora (ec2-52-70-167-183.compute-1.amazonaws.com. [52.70.167.183])
        by smtp.gmail.com with ESMTPSA id af79cd13be357-951df9f7de6sm2206175685a.26.2026.12.28.13.07.54
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 28 Dec 2026 13:07:54 -0800 (PST)
From: Stephen Smalley <stephen.smalley.work@gmail.com>
To: selinux@vger.kernel.org
Cc: plautrba@redhat.com,
	omosnacek@gmail.com,
	jason@perfinion.com,
	jwcart2@gmail.com,
	cathy.hu@suse.com,
	Stephen Smalley <stephen.smalley.work@gmail.com>
Subject: [PATCH 077/423] libsemanage: genhomedircon: ignore names and homes that libselinux does not load
Date: Mon, 28 Dec 2026 16:00:28 -0500
Message-ID: <20261228210648.3758819-77-stephen.smalley.work@gmail.com>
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

genhomedircon ignores a login name or a home directory with white space
or control characters, and writes any other to file_contexts.homedirs.
libselinux refuses to load a file context file that has an entry which
is not valid UTF-8, and does not compile an expression of 4096 bytes or
more. One account with a home directory like /srv/caf\xe9/user (ISO
8859-1), or with one that is long enough once each of its dots has a
backslash in front of it, therefore makes the validation of the file
fail, and with it every commit: semodule, semanage and setsebool -P do
not work until the account is found and changed. Whoever maintains the
account in a directory service chooses its home directory.

Ignore such names and home directories as well, with the warning that
is there for the other ones. A name or a home directory may take up
half of the length that libselinux accepts, after escaping; the rest is
for the template that it is put into.

Reference: ANT-2026-37AU8RJQ
Signed-off-by: Stephen Smalley <stephen.smalley.work@gmail.com>
---
 libsemanage/src/genhomedircon.c               | 56 +++++++++++++++++--
 .../regression/test_genhomedircon_user_home.c | 32 +++++++++++
 2 files changed, 84 insertions(+), 4 deletions(-)

diff --git a/libsemanage/src/genhomedircon.c b/libsemanage/src/genhomedircon.c
index 54c8fa492e68..25d4aafdf9dc 100644
--- a/libsemanage/src/genhomedircon.c
+++ b/libsemanage/src/genhomedircon.c
@@ -357,18 +357,66 @@ out:
 	return rc;
 }
 
+/* The characters that fc_regex_escape() puts a backslash before. */
+static const char fc_regex_meta[] = "\\^$.[]|()*+?{}";
+
+/*
+ * libselinux does not compile an expression of 4096 bytes or more. Half of
+ * that is for the name or the home directory, the rest for the template
+ * that it is put into.
+ */
+#define FC_SAFE_MAX 2048
+
+#define UTF8_TAIL(x) ((x) >= 0x80 && (x) <= 0xBF)
+
+/*
+ * Return the length of the UTF-8 character (RFC 3629) at s, or 0 if there
+ * is none.
+ */
+static size_t utf8_char_len(const unsigned char *s)
+{
+	if (s[0] < 0x80)
+		return s[0] != '\0';
+	if (s[0] < 0xC2 || !UTF8_TAIL(s[1]))
+		return 0;
+	if (s[0] <= 0xDF)
+		return 2;
+	if (!UTF8_TAIL(s[2]) || (s[0] == 0xE0 && s[1] < 0xA0) ||
+	    (s[0] == 0xED && s[1] > 0x9F))
+		return 0;
+	if (s[0] <= 0xEF)
+		return 3;
+	if (!UTF8_TAIL(s[3]) || s[0] > 0xF4 || (s[0] == 0xF0 && s[1] < 0x90) ||
+	    (s[0] == 0xF4 && s[1] > 0x8F))
+		return 0;
+	return 4;
+}
+
+/*
+ * Return whether str can be part of an entry of a file context file: white
+ * space or a control character would end the entry or the line, and
+ * libselinux refuses to load a file with an entry that is not UTF-8 or
+ * that is too long, which makes the commit fail.
+ */
 static bool is_fc_safe(const char *str)
 {
-	for (const unsigned char *p = (const unsigned char *)str; *p; p++) {
+	const unsigned char *p = (const unsigned char *)str;
+	size_t escaped = 0, len;
+
+	while (*p) {
 		if (isspace(*p) || iscntrl(*p))
 			return false;
+		len = utf8_char_len(p);
+		if (!len)
+			return false;
+		escaped += len + (strchr(fc_regex_meta, *p) != NULL);
+		p += len;
 	}
-	return true;
+	return escaped < FC_SAFE_MAX;
 }
 
 static char *fc_regex_escape(const char *s)
 {
-	static const char meta[] = "\\^$.[]|()*+?{}";
 	size_t len = strlen(s);
 	char *out = malloc(2 * len + 1);
 	char *p = out;
@@ -376,7 +424,7 @@ static char *fc_regex_escape(const char *s)
 	if (!out)
 		return NULL;
 	for (; *s; s++) {
-		if (strchr(meta, (unsigned char)*s))
+		if (strchr(fc_regex_meta, (unsigned char)*s))
 			*p++ = '\\';
 		*p++ = *s;
 	}
diff --git a/libsemanage/tests/regression/test_genhomedircon_user_home.c b/libsemanage/tests/regression/test_genhomedircon_user_home.c
index fd1587473212..e0f1bcc777a9 100644
--- a/libsemanage/tests/regression/test_genhomedircon_user_home.c
+++ b/libsemanage/tests/regression/test_genhomedircon_user_home.c
@@ -134,6 +134,17 @@ int main(void)
 		  "/root", NULL },
 		/* the substituted home is not an absolute path */
 		{ "/srv/alice", "", "/srv/alice relative\n", "", NULL },
+		/* UTF-8, and what libselinux does not load as such */
+		{ "/home/caf\xc3\xa9/alice", "", "", "",
+		  "/home/caf\xc3\xa9/alice" },
+		{ "/home/\xe2\x82\xac/\xf0\x9f\x8f\xa0", "", "", "",
+		  "/home/\xe2\x82\xac/\xf0\x9f\x8f\xa0" },
+		{ "/home/caf\xe9/alice", "", "", "", NULL },
+		{ "/home/alice\xc3", "", "", "", NULL },
+		{ "/home/\xc0\xaf/alice", "", "", "", NULL },
+		{ "/home/\xed\xa0\x80/alice", "", "", "", NULL },
+		{ "/home/\xf4\x90\x80\x80/alice", "", "", "", NULL },
+		{ "/home/\xe2\x82/alice", "", "", "", NULL },
 	};
 	const struct {
 		const char *home, *dist, *roots, *labeled;
@@ -236,6 +247,27 @@ int main(void)
 		cases += check(&sh, user, rooted[i].home, "", rooted[i].dist,
 			       "", rooted[i].roots, rooted[i].labeled);
 
+	/*
+	 * A home directory whose expression is too long for libselinux
+	 * once its dots are escaped, and the longest one that is not.
+	 */
+	{
+		static char longhome[1100], escaped[2200];
+		const char *start = "/home/";
+		size_t dots = 1020;
+
+		strcpy(longhome, start);
+		memset(longhome + strlen(start), '.', dots + 1);
+		cases += check(&sh, user, longhome, "", "", "", "", NULL);
+
+		longhome[strlen(start) + dots] = '\0';
+		strcpy(escaped, start);
+		for (size_t i = 0; i < dots; i++)
+			strcat(escaped, "\\.");
+		assert(strlen(escaped) == 2046);
+		cases += check(&sh, user, longhome, "", "", "", "", escaped);
+	}
+
 	semanage_user_free(user);
 	sepol_handle_destroy(sh.sepolh);
 	printf("genhomedircon user home: %u cases passed\n", cases);
-- 
2.56.1

