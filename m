Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.222.176
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798492051;
	b=juN5HeIHkhYqaTKjSQdqVKS9ewI6uc8DdcOGlz6Y9tlWQxCZYGLxG5Uce6+dvQcj4t4s
	 LNJ/kU05VxgsxDk3/Qpzx5kNyc+Zyv3cx7d/zA/IFm+PgisEmWN/prqBNq+9cxnLwbS4g
	 qcmIydcuFXmbvaIuyWlDFSdyGhld8UJYoK4IzfgNArep3X/Y/qJnNNn3aqBb/U4wx7OgV
	 JqktTt6ZuRq9VAWNFhJg3TvBokiPTSMoMyg31SeEqAT06EaWakz6SiCXSXCMDDqCc6PV7
	 wWGOsLhf9Q9zan0SBz+ypWjXKyqmxrvqGdTDXOBTEo7UYjZIyNyE9sCkX5BQ5z2dabA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798492051;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Type:Content-Transfer-Encoding;
	bh=ygslUEFI6EGp/MauCyC2sWDuKmRWeKYtjwl/It4dymo=;
	b=aNKzDRL7xoea6Whq0d6jB5XNzr5s4P7SZwPeH48hGJvMqtFFTrFrGXmRTSGkLazu4vRK
	 dZdAKrB9QRheYJPUZiEFT5dpJtDDxw3gfqFv2xVcBuRbm6M5jSPuBRpF5GIviLxsRE4H2
	 e8ALwEmmiZZkFVTJ6Iycp7EiUT36qOc9SZsuPd0Y5ecT7PPoc2FFsYlVj/gEip99Jea8E
	 gZ0vte4sg+3jho4XZ34YNuG4Q7375W8mEpvZ5SRIlzNViPWN+JvdIpcTr0Qq58EKhgF/z
	 QgSbQJhzd6LEb6DfT0DkyDIpNig/Z0Zz2Y+989RfmU2Zv5uU7DOR+QwklZemxA2hGBA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=iZApSDFX;
	arc=none smtp.remote-ip=209.85.222.176
Received: from mail-qk1-f176.google.com (mail-qk1-f176.google.com [209.85.222.176])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 016FA606A684
	for <selinux@vger.kernel.org>; Mon, 28 Dec 2026 21:07:30 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 016FA606A684
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=iZApSDFX
Received: by mail-qk1-f176.google.com with SMTP id af79cd13be357-94c9138f7edso725083985a.1
        for <selinux@vger.kernel.org>; Mon, 28 Dec 2026 13:07:30 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798492050; x=1799096850; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=ygslUEFI6EGp/MauCyC2sWDuKmRWeKYtjwl/It4dymo=;
        b=iZApSDFXQ9x90JfJg/T6dUdBHGt0BozbqJdkS7hJyHHX4H18eWTjHBbg6twCAoGlCe
         C5clB++9oDJIdl9M2ng3n6bSLv8bCfk1gfU8UN6hrEl5BFgtNuy/O011cVZxU1s001Mu
         Z9Y8HRZnuwxRRg4+nlVtzp+o3ilYeUexaVKY4Ilw15mGVQy1GjDga0AQ/Q27dwtM+uyK
         7R7GoRgl+kCKJ25HCe+HH4h/Jh5xqyB3C9UG9RVEhBrP/xPTIwHonb66Hck/Ka6C2HNn
         rc0VdkgoPbjTiFptcxUmb8DrE5B3BUKTVIiciejppRykNLK8XLYslY4YT6bM2+xYmWPH
         GGDA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798492050; x=1799096850;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=ygslUEFI6EGp/MauCyC2sWDuKmRWeKYtjwl/It4dymo=;
        b=cAOaFTUawzp7CjmZ0GhDSYkg8o1O8QyekSZXaxLhUoGiQnJiajTryZQOi3mxM0PMmb
         AJAmdyx21VjORu/zprYD2ifiObkqGW7UUl8eP11KatJiqZ8BxP1L2CAjNsRDwqHCz7of
         jLqDF6yMi9o6SVW2iASpVTFZjoSjrXoFKuDVElblgiJU34tdbmuhn/scyAFePN9vDrG4
         PbGssGTpwQxbkNzEwpI8eFG7gnnKE+IvGIRPpERcrU12vYGBiVUflqrJCT9LopP9a8KX
         V5REtFrp3Qye3DoPnntIu1qZmFscrFSnwVr/0Dzd3qEO/mTmOncpQHPEy8sm078MGocV
         kf9Q==
X-Gm-Message-State: AB4q+uGRFZeXSKc7VFiIv2PXdMl1UdATemLT9A4Lk0OemhfuLrtXZBZR
	TwWZklKmMW6foWX7pKzc3E1qJvB5zDXho44i540b5axE2zBqCumMwhq90/uMK9wZ
X-Gm-Gg: AZFdTZe8oURT3kA998rQ4Mxy+miSgE1Rs6wsElc66MwGAefqtUk6q/mUotSKD12/txL
	uaoM5LzU4gZI8Uf1GRMhMGRIv9nlsGFi10ZEWYk2EFlosQUmcit95xTMDiEHbEHGFxCj5ysPs6t
	hXUITDIwjKnKjhNJ6rQ3sjhBx7sXrd6ziiWM5KB9prVVercmhK9NvTN2wzbS5N2mjdnErtYYg/N
	2P/P1WRXAEU6nC4qViv5jEYT6Q37hYBmupBjhhtMC+/hNxcFJLVtTilR19I7BlwMpso7Ywj9WkP
	kUlcEXn2VIZCau4nnmKaPJPta9ihae9r8Wo6PMPuyCw664+4iDRzhdoT1amdalbCub6zg4Q06/+
	vkKF4bucPVg6ldAEeE7UK05On0xS0TQ55bKPVt97PHDnRbh4xkjt67SsMRC4xTLCbLS3x3n3bXX
	n3sUeUNtvAOfUVPpnjz+ngbZspdXMd7e0QkEGNLMZDtyKlGl0QszsvGOZvOB7h8E8BWvzGohPRN
	roXKi5zvcUrGPgLNo4hOAyLUYBHqazW+BVDeDlHw07HAvOkhgGAbTbBWW776FQHmiFqdBioQ2zv
	FMTL1MtY9BSHNJi+DmUsYHiKnlFnPb4EQxsKfCAE8jWQCGM2Yp5UNdnrQ9OBn8B9OqCH3rdlgJw
	BL4dbjHSkaf/zjl99XgFl0ARw5uKU14kbcGg7B0R8aDhOcM2tnVIS5UiFLqw2zCMdVv8SzLbHEe
	YECsHxY1poAk/eB4z9uWnxwBIw8y1FtVhnvzwEuoOXT8w8xKaPRemdD6BDrt5g41QG1uxn
X-Received: by 2002:a05:620a:4694:b0:95d:462a:5d1c with SMTP id af79cd13be357-95d462a609emr2140671585a.83.1798492049992;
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
Subject: [PATCH 034/423] mcstrans: tests: misread words with punctuation are not displayed
Date: Mon, 28 Dec 2026 15:59:45 -0500
Message-ID: <20261228210648.3758819-34-stephen.smalley.work@gmail.com>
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
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

With the words FVEY and FVEY+ in one group, mcstransd reads the text
"Secret FVEY+" as the level of FVEY, and it reads a word that has no
ASCII letter or digit, as in "Secret ДСП", as no word at all.  Since
commit 932a0a575e65 ("mcstrans: cache computed translations only in
the requested direction") a program that read such a label and wrote
it back, as chcon -t does, changed the level of the file.

That mcstransd no longer displays a label that it reads as another
level covers these words too: their levels are displayed raw.  Add
them to the test of that.

Not changed: how text is read.  "Secret FVEY+", when it is typed, still
stands for the level of FVEY.

Reference: ANT-2026-K3FC5I1X
Signed-off-by: Stephen Smalley <stephen.smalley.work@gmail.com>
---
 mcstrans/tests/test_read_back.c | 14 ++++++++++++++
 1 file changed, 14 insertions(+)

diff --git a/mcstrans/tests/test_read_back.c b/mcstrans/tests/test_read_back.c
index 7182202d5a61..fd2b3346ec06 100644
--- a/mcstrans/tests/test_read_back.c
+++ b/mcstrans/tests/test_read_back.c
@@ -102,6 +102,20 @@ int main(void)
 	translated("s5:c3", "SECRET A B");
 	untranslated("s5:c1,c2");
 
+	/*
+	 * A word that ends in punctuation beside the same word without it,
+	 * and a word without ASCII letters: the text is read as another level.
+	 */
+	load("Base=Levels\ns5=Secret\n"
+	     "ModifierGroup=Words\nc1=FVEY\nc2=FVEY+\nc3=NOFORN\nc4=\u0414\u0421\u041f\n");
+	translated("s5:c1", "Secret FVEY");
+	translated("s5:c3", "Secret NOFORN");
+	untranslated("s5:c2");
+	untranslated("s5:c4");
+	untranslated("s0-s5:c2");
+	check(untrans_context, "Secret FVEY+", "s5:c1");
+	check(untrans_context, "Secret \u0414\u0421\u041f", "s5");
+
 	/* One label for two levels, and a range split at another dash. */
 	load("s1=A\ns2=A\ns3=A-B\ns4=B-C\ns6=C\n");
 	translated("s1", "A");
-- 
2.56.1

