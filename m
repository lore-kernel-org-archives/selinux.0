Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.222.181
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796217984;
	b=m5FWoJA6c7PJmAif190nWDMi9KiJcG5cs4tP3M/bnSflSkJNjL1iMNZ5yrmQ7fcm8OBP
	 ex3AU/v+n35CuTRBw7wI2ltmk9Kze8XxtzieTACaGYNyruEMzAZQSR9K2nKRA/YVowv1l
	 tSUjMCHXaZwIXegQ7k7MeudI78xlpea8F/+JPfCmtiHwUnI3xNAH1NcyIvc1JWM+au3Il
	 foZBOPFAT5G1fNCiptKtPSqt8nhkAbtzUbDrb5QPRDXGWM5uya+oNRkvEoGeE02v7vD5r
	 7S9TSoqgk1PBcumXX1gytNuCeQvuQV9ZTush+HM0qypnZQRzp18JCQwfpZyUEHGzufA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796217984;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=bJ45mKrcbEH2rei8tYVzAB+NzwOzwFqxlevROjetTwo=;
	b=Gk5CoxgVAkUrpA21jERfAnj/k3MR+5F3z7grAUPnjBxL9k0gUMqFOxWN3cjtEmnzOezL
	 HZaaBBqzbGzInfGOHCHOE4iN1CZCNiegaaaPLbeiVg/0geUetnm4VwEggeZBkFV/eKQ10
	 af5H6NoyyKPMarI1JF5h/Tn83WZvFcPFXrYAxaybHzi7Mbb8DxxQG4QspYri3mVu8Vyeg
	 inb/9bT+5KdOzQAIi11gETgepACkq5m71F6LQn79t1mCjmToS3KOvZbJ+1UNRfAze9waW
	 DrfR8wU+0tWEVY6qghWa5LoGZdeCVvp1oRNkRqzvSljnTFmRd88KJDV0PoJ8T3UXwDw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ssS9G1fy;
	arc=none smtp.remote-ip=209.85.222.181
Received: from mail-qk1-f181.google.com (mail-qk1-f181.google.com [209.85.222.181])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8F859606A322
	for <selinux@vger.kernel.org>; Wed,  2 Dec 2026 13:26:24 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8F859606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ssS9G1fy
Received: by mail-qk1-f181.google.com with SMTP id af79cd13be357-945e6d9ceeaso1107527785a.0
        for <selinux@vger.kernel.org>; Wed, 02 Dec 2026 05:26:24 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796217983; x=1796822783; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=bJ45mKrcbEH2rei8tYVzAB+NzwOzwFqxlevROjetTwo=;
        b=ssS9G1fyRShAsF6VXxqQNTZXJTh4k2iG6SBUz5ce9YfvPYaFDIt4+UmMAUY91DVbMo
         Dnq7hTQwAl4be6Ihq6eCcU7gWpxHS0MrIG89bpJI/SZSg2go9Ae54C+KXDJaf+l591ZK
         JsatebbJ2dAjx0/UPwYu5Zy2BVD/VmdmV/+MLXxvirIJ0Yzeb+LyVWKUTUDfyhru+I6N
         dzcXbkQnFRS6Sy3dsLpnfX3ZfTx+xSef1dz8ifs0V9KEJrVLSrFrEVCvfmiatFTha338
         BDRDv/+bemCSnAFU1FlaREc8Bmk4Ckr9aVeY24E3efW8hhCVr0ucID5FqQSc2q/nF/H1
         teNQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796217983; x=1796822783;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=bJ45mKrcbEH2rei8tYVzAB+NzwOzwFqxlevROjetTwo=;
        b=UN+2wCt35hnvaGJ/lr/3jMS0J6ufOiwsivoVuCE7ZC807Cnxrm5I0WbXnE50XaKK7L
         bETk9ZlgW6vfG2dDJcWlPrdX3ZcuIGt9bNjJ3eFFDP7ALzY1AjDQy2W7X6FPCwP40757
         KzdBiuZTVN6ON1ehHb+l1j/N6UuC1/911oFYwSNTss7fGrV7HbvEAW3eaqrgyG8U4//n
         1VwntkeaAVMJ1uPdX+sXpM5Y0gyYMkgtgyvd4Po8MqJ8sVeZWY3HCTJSnC69ObUTC5KW
         dBMYj3oupYkxHTegNz1EeWk5QGX/u4lj/nANjHwWFEZ8rSewx2x065UHATt5RhNJ4zZp
         43fg==
X-Gm-Message-State: APuU4Z8x0tcZr+DTN9lSiytAW2MTFi8eL44mGb156ONdeXXp2IvfD8JR
	58wmcIbjbIUdQPiNwRwA0FIlGtXcFL5+IfFrQpKtUnmoWtI9JTzw/l1ctc5AgVQv
X-Gm-Gg: AZFdTZc8zIMZIdgKGrIX8ij28OoxwCZjjQtQldN3RR3zupK4vXANoYzyNxaoY9ClFcQ
	XlWGx/4XZWd9JdLV+UYeqMwFfgcydChcv3OAoif0C+SBhMCTg7tQgekERkws+f4RjsUScmFTj0M
	qRCvsQ9GZ5jg8s0DgrhFR+fqpcaoLg41tUeNLt4qDSco883pFR38oDjO4KM9MAEZSSKOU7FnGAb
	mu4QyN2V5+IHCzWSB+4t2U4kt4kPYzC5BZwkD6PVOTnMSMQ19Ej7wsH8fNrqoyYWp8XQuiCOjew
	N2rXt1BsF/Fzql7Pe2Qd7aaOn/ocCgAbolEu0CDQSumoI8smLki+51GvEfDevbFx3S8iVEgXPSQ
	HhrMfp6hynIQiS9zd0BaM7ZZO9QY4SRikUa/5KckhW0yIxSpZd97eUoM0zi4dPCqxzuPeTvN4oM
	LN9PDkBK7Xib5BDZ/V9K/DK9F2Vw0Oppbxz2MG3AocXG0MIjzq16Yj4utvwYJCLqPNMRC6XLlrl
	WUbwSyj2g0MoFjIl8OjLOeIASaid+yD94GzoIpAgm67bVHhcCx1aSEIRtYuGk0jE0JlMhtf6MCF
	ED6j63H12RbSleq2HOpVGTOsDUy9VqE5g8sPKLF+VdlUBCuzfa0L+FcHgYZhvRHLatsOcfzqMRm
	dQRSb0lYUykTmYFMfMiuG2Y561pyi4SeJWbPxTpfIeqm+T+gTIwRwdEd5Rsi3Nfy4kiat5iRwDo
	uN78JAPoCIuvOLMSx1vzCl4nkIW52UDxo86T0QzqouHaAlfg==
X-Received: by 2002:a05:620a:319e:b0:94a:552a:bccf with SMTP id af79cd13be357-94a552ac86cmr1149283885a.78.1796217983481;
        Wed, 02 Dec 2026 05:26:23 -0800 (PST)
Received: from fedora (ec2-52-70-167-183.compute-1.amazonaws.com. [52.70.167.183])
        by smtp.gmail.com with ESMTPSA id af79cd13be357-94a0175c67fsm2073026985a.31.2026.12.02.05.26.23
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 02 Dec 2026 05:26:23 -0800 (PST)
From: Stephen Smalley <stephen.smalley.work@gmail.com>
To: selinux@vger.kernel.org
Cc: plautrba@redhat.com,
	omosnacek@gmail.com,
	jason@perfinion.com,
	jwcart2@gmail.com,
	cahu@suse.de,
	jsegitz@suse.de,
	tweek@google.com,
	Stephen Smalley <stephen.smalley.work@gmail.com>
Subject: [PATCH 18/19] python/semanage: do not support import/export within an import
Date: Wed,  2 Dec 2026 08:25:47 -0500
Message-ID: <20261202132549.117317-18-stephen.smalley.work@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261202132549.117317-1-stephen.smalley.work@gmail.com>
References: <20261202132549.117317-1-stephen.smalley.work@gmail.com>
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

Drop import and export from the supported subcommands for import.

Reference: ANT-2026-B1FWTCW2
Signed-off-by: Stephen Smalley <stephen.smalley.work@gmail.com>
---
 python/semanage/semanage | 12 ++++++++----
 1 file changed, 8 insertions(+), 4 deletions(-)

diff --git a/python/semanage/semanage b/python/semanage/semanage
index 57e5c346..2188ec5a 100644
--- a/python/semanage/semanage
+++ b/python/semanage/semanage
@@ -869,7 +869,7 @@ def handleImport(args):
 def importHelper(commands):
     for l in commands:
         try:
-            commandParser = createCommandParser()
+            commandParser = createCommandParser(importing=True)
             args = commandParser.parse_args(mkargv(l))
             args.func(args)
         except ValueError as e:
@@ -890,7 +890,7 @@ def setupImportParser(subparsers):
     importParser.set_defaults(func=handleImport)
 
 
-def createCommandParser():
+def createCommandParser(importing=False):
     commandParser = seParser(prog='semanage',
                              formatter_class=argparse.ArgumentDefaultsHelpFormatter,
                              description=_(
@@ -900,8 +900,12 @@ def createCommandParser():
     #To add a new subcommand define the parser for it in a function above and call it here.
     subparsers = commandParser.add_subparsers(dest='subcommand')
     subparsers.required = True
-    setupImportParser(subparsers)
-    setupExportParser(subparsers)
+    # The lines of an import are customization records only: a nested import
+    # cannot start a second transaction, and a nested export would redirect
+    # stdout to the file named by -f and exit before the import is committed.
+    if not importing:
+        setupImportParser(subparsers)
+        setupExportParser(subparsers)
     setupLoginParser(subparsers)
     setupUserParser(subparsers)
     setupPortParser(subparsers)
-- 
2.56.1

