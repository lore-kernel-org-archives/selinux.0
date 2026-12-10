Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.160.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796920780;
	b=Ud23yHGDRJkHx9yQOigBvp/nkiEA7d0i4J9rbfUQV7rdNWOKDcD1odHF+RhiL7JfIInt
	 tUurtKrHjAOmoB3IXyvSVnVjf7ASyzalTlFK38mXzFl2R2jqA6eY2MNkDEXQupCY+SkQY
	 UYqlTDi1Om6XqdKI2TC1agEE9hZvdOhcGi6KGDSULcmROk1ruNZf+NA/h4mXw88LKgiRl
	 Ny5mDeq3v4FSaiPV2XuaFextzqeHxw+zEYNmrFKPtIp4sz3k+64kNohmM7sOkOKmCtpIW
	 J7/OBLP06G1/1eOfIWb2TPQA67vzzky1L4NQkZ0gZCtBvfiY/P/4wuE7S8y21oEQfRQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796920780;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=xb+kjYsRMicHuhrVFJ/jQ5+CaGInNS6R0cLjogqK2Gs=;
	b=OYozsdbJZWnWLopR8H6w01xJxUWGWCPbJdym0UsJF7G+2x/QvTJcRCIBAd1BF9dQ8OOC
	 avb2S67fgSYjbTJ6CXEWI/ack/1t7rhsxBq/9o8xQBF7vSLwhvZg0CCiI9gck4XyoPjBr
	 v7g4wKdbJ0cSXAfdVIHzr7+hKqKf4lZaW4FiCdOhMxDBPwtjYv2viTqOo8VlWER8OyNNZ
	 0id9CGX2rPW4SuSHGyCfyJMh+8YKPyIIuiI8rb6bcuWB/nQfhSneTmeP6tGE3NVmtMBcd
	 3d1uNaYuIMBrHPbTbBhr0l4HCOtQ1DMC/05QwNLyJPQUhSOP3XWQLy3VUSkQUjL25Rg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ArJdcJxO;
	arc=none smtp.remote-ip=209.85.160.172
Received: from mail-qt1-f172.google.com (mail-qt1-f172.google.com [209.85.160.172])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1BF60606A31A
	for <selinux@vger.kernel.org>; Thu, 10 Dec 2026 16:39:39 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1BF60606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ArJdcJxO
Received: by mail-qt1-f172.google.com with SMTP id d75a77b69052e-55e31e33b00so22772251cf.1
        for <selinux@vger.kernel.org>; Thu, 10 Dec 2026 08:39:39 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796920779; x=1797525579; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=xb+kjYsRMicHuhrVFJ/jQ5+CaGInNS6R0cLjogqK2Gs=;
        b=ArJdcJxOq/jcN6DIj+8HF1/ZYrCpss0za39re/V4m8hWXIwzhLTx64hbYHEe7LCS5l
         uGWbmL/tFKXzTuDrTY+w0l5poixC/4edidyUEyoV6qpqgMIwLC+bxhbm9kdgA7nIz6i5
         PbT3tcWf8P/cKuMZyj+2Ver4ATbofWQha8Jx6vZSYQzM7P25O7Et4benFM7cAwE3Uz0N
         dkWJSmcqjezmLq7yFcICh/xaCFHY7M0qAd2qVAZ6Ly8upq1h0qqCIJ1o9fhQ7E054eUK
         eArLnY7oUVkRyfBvVqV3yRorHJ0ANei5Ac6tQP57byYejQqYacZBwJ/Ub2fGwCm8XziM
         typg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796920779; x=1797525579;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=xb+kjYsRMicHuhrVFJ/jQ5+CaGInNS6R0cLjogqK2Gs=;
        b=F+po18H04foC+1I6zHHIqTcFeMIysKPbvFqo7h0C3BpJKgj94ZeLqzUvVXtGbFImDU
         hMXMRI4k1dEcIAr9k76hNfj60DjcxEfdfF3xMCE31VfAFe7+ySqEsOAAbSJxtP7L8J9b
         e1OmQrGryAagH36rF8/c0F/N02XC3tHKsiOvsh+Vx7Rk4ga+PJgCgWD+QOcHnR3UbcJk
         2QRazXmvh7XdSG9+8ZwuhvbtDzzAdWsxU6EB443WpB8WRJ7M1G5235G10ZWQDhAYvTFo
         CjWLx+cwPFGR2ENqSIOaJHRcDSuB5n/r/8obBsqWm1n28vYBfS+0BhQOWce3Jau6UC39
         v+dg==
X-Gm-Message-State: APuU4Z/zKiksqTABj81w3cEwv72U1084TfYS5ZyOWZN1aqYSqmixZ48Z
	TrGtuH5mz3b+8hpAVWVyTgkwOA/lMttQYNmdvSUAcrh8Nf2ulCG8kwutXln7Xt/t
X-Gm-Gg: AZFdTZea4mdQT7AqBlL6vW4SNaV2TPWHhWkinoPvWssP7K90id9EFirKdx/e9q4tByE
	ayAlcERTydipLYK1eY8u6H3ha0MehReOo5w1KvX1+kwCWP7SrYWu9MKBmA7/Z4wdA/hR0zWDix+
	N5YVMYOheelCGMdoZttF2rx7gcX0HvyquCr7WDUyPf9+IrLGfJ0NgEaXFG8g6ziT+bSHqQiCaNd
	Kn8dfy5vdLKL2QxkJthCOdv3HPrIMz2CytiFbT7qAI3+aNJs+0dWeH0pIrrLdW2bM3nqF5mRC36
	wYHtFXR//dgrfR4g2wa9MkOVabSLs+3I5Mkc/YLZZlwC0R4pzO/Rjqi1JmPF6NfWb5brXOm2E8w
	p09bJwc7ztc3NGU/i5s6QfJuipnqDN4qjZpjmhfP7uDXhqTn3gL17rEVAayKqYdpz0b8RwkvBOy
	8nKGNksSGZncojGgQMQ4I5p8Fc4UApeCu/Lht9VVe8xlLEOfrA/wRlzfMsElqtxpwh/RBmE3arH
	NBHpsIa2rhqJaNuiW0aUEbgG3myHHjcGLqp5FS9DEGXCayU6H9V6lhhGfBsxHqgXk4M1EfVpOHb
	o5e3Fgg4gjSaYUNl/3c9g6Qr36hB47aTLDH0BrBk6k+7HAR4ixVbLWGqskRRJ9/UIfiXpw6rmec
	uF6w2rSctybydcdRkBMxBwSNVhVH6yHXx1xywL32ZprHa74gOHcv0t9+r+hj9WNKXLRd2A8AvYd
	fXGY9G3sRW+VIzMWqCT30Uu15Flm8Y5zG5uCYR8tCyvqaX
X-Received: by 2002:ac8:5e52:0:b0:55e:2a9b:1f2e with SMTP id d75a77b69052e-55e990eed5amr3179871cf.17.1796920778420;
        Thu, 10 Dec 2026 08:39:38 -0800 (PST)
Received: from fedora (ec2-52-70-167-183.compute-1.amazonaws.com. [52.70.167.183])
        by smtp.gmail.com with ESMTPSA id 6a1803df08f44-923c318a79dsm45013926d6.39.2026.12.10.08.39.38
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 08:39:38 -0800 (PST)
From: Stephen Smalley <stephen.smalley.work@gmail.com>
To: selinux@vger.kernel.org
Cc: Stephen Smalley <stephen.smalley.work@gmail.com>
Subject: [RFC PATCH 03/35] restorecond: read whole inotify events in the user instance
Date: Thu, 10 Dec 2026 11:38:47 -0500
Message-ID: <20261210163920.26034-3-stephen.smalley.work@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261210163920.26034-1-stephen.smalley.work@gmail.com>
References: <20261210163920.26034-1-stephen.smalley.work@gmail.com>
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

Reference: ANT-2026-46QWN4RT
---
 restorecond/user.c | 22 +++++++++++++++-------
 1 file changed, 15 insertions(+), 7 deletions(-)

diff --git a/restorecond/user.c b/restorecond/user.c
index 5be9e2d7fbf5..b84f1c504827 100644
--- a/restorecond/user.c
+++ b/restorecond/user.c
@@ -109,15 +109,23 @@ static gboolean io_channel_callback(GIOChannel *source, GIOCondition condition,
 				    gpointer data __attribute__((__unused__)))
 {
 	char buffer[BUF_LEN + 1];
-	gsize bytes_read;
-	unsigned int i = 0;
+	ssize_t bytes_read;
+	ssize_t i = 0;
 
 	if (condition & G_IO_IN) {
-		/* Data is available. */
-		g_io_channel_read_chars(source, buffer, sizeof(buffer),
-					&bytes_read, NULL);
-
-		if (!bytes_read) {
+		/*
+		 * Data is available. Read it from the inotify descriptor
+		 * itself, as watch() does: read(2) only returns whole events,
+		 * whereas the buffered channel hands out exactly the number
+		 * of bytes asked for and so cuts an event in two as soon as
+		 * more than that is pending.
+		 */
+		bytes_read = read(g_io_channel_unix_get_fd(source), buffer,
+				  sizeof(buffer));
+		if (bytes_read < 0 && (errno == EAGAIN || errno == EINTR))
+			return TRUE;
+
+		if (bytes_read <= 0) {
 			/* Session/Terminal Ended */
 			exit(0);
 		}
-- 
2.56.1

