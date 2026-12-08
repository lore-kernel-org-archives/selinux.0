Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.222.181
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796758076;
	b=oW3tfJiK8gI3NCQPP1ZT4toUiFW35ir8+0lDv2kP7RO2RAhd48dyXGNjtkzv9HDzVQRU
	 zt916hoHfwrrvgQ4aMSAjm9f3gjitjYUZ7pBwBjldZYzIkaYEopVAgZOjpj4B6ITy/jn5
	 2KpWALDVEIi3EoJ0IZwL7VCZPHTUMVMVNudSBHbsaLiTrYAiTdkLRTcyrZaRtuVgxmzNe
	 HPZo4ikLEpKGg4sYMjn1eKMZymxizaANyQQGOizKkGgWA0Lk4HgYo96xKXBLCONeF3s1S
	 1ADUNHlOJF4enB4t1iOIKrr8++lEGZhgPwLsSQv5DQ4+KG6v6Kt45GUz1XTJWryv6YA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796758076;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=vi61sciJnPAr91cxRyhZuaNtKWkWjebBefIMaO1y/TE=;
	b=oe94sH5OP1CRitwG9TMSIuDPkmB3uC/Z/iIk2fGAHvTjtOGo93lY8Xj972Ru72zqQuSd
	 HuHa+omufFhQWqoTA3YgG4xalOoDkMB+WOA8EXD9cgI1uksnnfTPaH8xZGk0P3xWkJJ4a
	 +v2G6t07W61XpqDtFuqMCM1B9RM2D/AJ7dSI8A48e07wLEbedjd2SWJgrdKCWvPy8OOy+
	 YKPxZAS0bGgITmvSgu4n9EG0FFTW0az5Hn0Fuz94AJ6Yd9jS09j/g5fLF2xykoWPxQgES
	 gQlCLvTmCQGE703xnujtPO79HZEA9W0p0qG5spImYVA67YetZ7hOEbfp3tCatVbU5lA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="jsutaL/p";
	arc=none smtp.remote-ip=209.85.222.181
Received: from mail-qk1-f181.google.com (mail-qk1-f181.google.com [209.85.222.181])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 01470606A330
	for <selinux@vger.kernel.org>; Tue,  8 Dec 2026 19:27:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 01470606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=jsutaL/p
Received: by mail-qk1-f181.google.com with SMTP id af79cd13be357-94999a08973so19727085a.0
        for <selinux@vger.kernel.org>; Tue, 08 Dec 2026 11:27:55 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796758075; x=1797362875; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=vi61sciJnPAr91cxRyhZuaNtKWkWjebBefIMaO1y/TE=;
        b=jsutaL/pPSb0gZ2VmZFWjIhUJb/SJb3PMcpnv6Ykho3X+ysL0jdOJ7JmzKKjk4eIbx
         MXKbGAcIKGjZDuv21HwepE/EbEc2aHXqmDvILAzB5UFwoWzuzlKa8JVSGanVOqteXlcQ
         CiPLFguP1LhJQSdQpCniBLHlSfF6kulG3WqbYQr2Wv2G6dqmIU8O3ffKaX/nCsDsVAqF
         Pi72TrFyHOrwqP2ZRA56P8aj3UyQ0HrXlQJ1jx+565SQP5gT/JJ7ae/WTn577yqH0I02
         a9lvhT/VA7tS+H+hITOebQQxVl+iDSyENBHewOH8NSsiLKv+6uMf1BhP26YPAPHGJOcY
         XjZA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796758075; x=1797362875;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=vi61sciJnPAr91cxRyhZuaNtKWkWjebBefIMaO1y/TE=;
        b=fwsiqKAcdMbARjwe1N+N2OS9Q9XU0nmLZlokFhl9Q6Oa9Foax8oX3ToRPZZQdDTcZz
         pc75bbmYrEF1mB83q2A/Vh5NL90uINwgDAgtmbofRkPs9rBlBl5rQhm04WsbFg3zh8ij
         Qj5I76mao/9536/JUSfz+vmBYZjHsayVMe2sw3jZgsVLwc/jscNNwKYlpC3zBdnGEdgJ
         rwx8D+qdyViRYPWxvkN2yaygbCpAXcgEyZppghC1n9kuF4o/ZeL/OLzSXE0hefV/fmhB
         u2/S849llFJt8BPp8sajG3xGVEZBrEWEV2C+lYvbxVEPSKI42isPlJaR2uFxzauxiQYK
         T5hw==
X-Gm-Message-State: APuU4Z9/eTw/Thyg2bss26GmN7Hr9j/kT+IaGbPMFxX6tHkjWS8Q4ahH
	ve1XzJe4e6LBbhmwEdewLFyat+A8eDeGbQfWCL00aryGHArI0xOsVbphhnqY9LlM
X-Gm-Gg: AZFdTZd/+UDBVb6SqU9VuS2Cw4MFW9EmbsFgg1uPPKzO31gQWQLyN2Q4oVGmaLv8qnw
	60fYcCPs0bEmYKjnvrzNcNj1lfgS3FjZUIIZY2lE2Fo/3A0iaKDnfuYxVYF9WubC4Q+2KU7gEcQ
	T8JNvUHxRlUkW+v32okhtziJcimKM17sMCMjDC4Q7KpCi0cSkL/ZF3lpS1XrC+UhXt6yfrVVOJ6
	Bj1eF1z+oeAW68LvFO5oep2JxAbUeLccQNOSrgGJaCCqUIntl0NoETXLa+RORmU/dwY+CteZj+L
	LKpnmo8agOTe/7tvMFMKW8y1zmX8gQY01AkTWdpr8gDal8jGJgX0PXVERgmjAZLArF3d0pNlu42
	pBmLUzYuSRDEfF+vAJvC+yd7iwJCo6iH+ZSJIjb9XKcLX6dIoo/VwETaNHIxjdfUXQ1tysHBceG
	ceeN39ODjaN6zzmpKCmaPvm+M1J9vZS+mmGRFN+hdduDn5Q9sdoM3HigxMH0rWQNA9HQM+VbImd
	dGP25KZI1g9t6lclwINHBPvplZCt4MFexTfLfSGN7WL1fXo6K6Q32WiWy5RytSw3Z13wk7dZeYk
	84ONiMeZCyF2/eGyUrrgHFgJbe3/jtw3ia4BbzuIXhyorPxjJcr51FCElZs/5XNp8MTcDRPQgoy
	JXoJWGT85SDnNuoQA1xQ4c/lzk85p9WyfTCg0eAnXaYg6CP37Ktv9GhVvIXgcri736XXwUXmNmc
	s3aaNtF9ngS8xK5xkRTV8CSRN8uLo+LGqIFRwxAxIxPiAq0A==
X-Received: by 2002:a05:620a:29d4:b0:949:4e06:bdfc with SMTP id af79cd13be357-94ac2e49f31mr106248085a.21.1796758074976;
        Tue, 08 Dec 2026 11:27:54 -0800 (PST)
Received: from fedora (ec2-52-70-167-183.compute-1.amazonaws.com. [52.70.167.183])
        by smtp.gmail.com with ESMTPSA id af79cd13be357-94ac442bb74sm150685a.23.2026.12.08.11.27.54
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 08 Dec 2026 11:27:54 -0800 (PST)
From: Stephen Smalley <stephen.smalley.work@gmail.com>
To: selinux@vger.kernel.org
Cc: plautrba@redhat.com,
	omosnacek@gmail.com,
	jason@perfinion.com,
	jwcart2@gmail.com,
	cahu@suse.de,
	Stephen Smalley <stephen.smalley.work@gmail.com>
Subject: [PATCH 1/2] sepolgen: test BADTCLASS where a second BADSCON test stood
Date: Tue,  8 Dec 2026 14:27:39 -0500
Message-ID: <20261208192740.31121-1-stephen.smalley.work@gmail.com>
X-Mailer: git-send-email 2.56.1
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

Reject unknown object classes when analyzing audit records.

Reference: ANT-2026-HY4J7JPS
Signed-off-by: Stephen Smalley <stephen.smalley.work@gmail.com>
---
 python/sepolgen/src/sepolgen/audit.py | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/python/sepolgen/src/sepolgen/audit.py b/python/sepolgen/src/sepolgen/audit.py
index 4adb851f..6e205b36 100644
--- a/python/sepolgen/src/sepolgen/audit.py
+++ b/python/sepolgen/src/sepolgen/audit.py
@@ -265,7 +265,7 @@ class AVCMessage(AuditMessage):
                 raise ValueError("Invalid Target Context %s\n" % tcontext)
             if self.type == audit2why.BADSCON:
                 raise ValueError("Invalid Source Context %s\n" % scontext)
-            if self.type == audit2why.BADSCON:
+            if self.type == audit2why.BADTCLASS:
                 raise ValueError("Invalid Type Class %s\n" % self.tclass)
             if self.type == audit2why.BADPERM:
                 raise ValueError("Invalid permission %s\n" % " ".join(self.accesses))
-- 
2.56.1

