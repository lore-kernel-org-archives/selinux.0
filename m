Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.222.170
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796762040;
	b=tmmcFDlsAmP1auJEoYRXUZdKCaeQR+B9bhMDNBNE7dGczBigOaGM59I8lVVMsPCnXrYK
	 KBCCxOudDzyTbZ7uG/Lm0QurAXPkD/By2bkGkvAv7wNfimOP5taaBySHsYzVqE7MI+eo3
	 7cJ+NTs6SsMO9nNMf8GAbB2nl9hYm4+SZgWtFJDgiCzFkfN0wktxpentj3HqS0IONP7kR
	 ilLNEZZWeYQ1Hoegiqf7nKIb1R3Y4wf24T4491ynnl/ske7MxZkmYPyOGGtIiLf171XM7
	 ZgthWCY9QG8MyPzTowUIJbwgZ6S1yVpL7DTIghQ/AEklFEAarGASUee6Cldc9Ms8D+A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796762040;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=vk7YdwqO7AB/i5tHQXGOu2H0ff+DYhnErLSqTDGfgYk=;
	b=Jaaxyh3GJkwvP8aKRFnm2x5CdQRFfkRYlApmOG6vnEotgoX94aynDDc07x95BIRo15Mk
	 9j4YyKLMtu2+Cwbwrk4bsifOFxZ0JB/Qhr/opHCNyVoAU2Op27jwXMPOyghv6fdbD7oEs
	 PKUECPWN7ftyZ5R1KSRa3Uu6ZSrXXVmfnwu8cNDibpog/3fNjPnS2gzorr8+brlpY/DQ5
	 t95SwgYbn31PqgXIq77cq/jBwAUxyCgPtfL66dg8wluiSxUC54q+0ffObAWNGycb/RXhv
	 03459vuY+UYsOyqTOw3VbUFAGFmdFqQgvOFFYyZmTKFEtXUS6Ypc5AbEBP38oVeSuAA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=kqldiPim;
	arc=none smtp.remote-ip=209.85.222.170
Received: from mail-qk1-f170.google.com (mail-qk1-f170.google.com [209.85.222.170])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BBEA2606A32D
	for <selinux@vger.kernel.org>; Tue,  8 Dec 2026 20:33:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BBEA2606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=kqldiPim
Received: by mail-qk1-f170.google.com with SMTP id af79cd13be357-9496317b730so29724285a.1
        for <selinux@vger.kernel.org>; Tue, 08 Dec 2026 12:33:59 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796762039; x=1797366839; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=vk7YdwqO7AB/i5tHQXGOu2H0ff+DYhnErLSqTDGfgYk=;
        b=kqldiPimA65NH3KXrblW/011Xj8ZgWT1mTYqc8QI4BNi26P4T7ShqnUEjP5Gq8BXxw
         x5fsc/gbLDBsKdptsTWoG/HEC5YoQZ2oXXNWtmihBpwFkltG0dBs1J1RHU/yc9OX+9lZ
         yCi4oJjDZG2G20gI/iyBDSq7RcroMLQMnflzppM4xvji5rleQwQJ4rZUZrM2gdTWujfB
         86NN67vt/GAAcdL93byeW1/WDYwowXNOV5kwGlvrs8wg9hJPrTYZWoaTdtGn0uJmtvKw
         bDUPIWEBKarwISbiele/403a1Qpnsuu/6oFC8etdg8CC8nVvJ3xLCVHPXn22swncYywz
         PszA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796762039; x=1797366839;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=vk7YdwqO7AB/i5tHQXGOu2H0ff+DYhnErLSqTDGfgYk=;
        b=BP+HtcH8wkynt3Ts17TVXVpVZuaSqBy9/ZucTSSAAHf81tQ4qk85kxAIi9JgGjvpTj
         hg1wm+opBQ5ZWxIMUTgd8q8mNSwWmuB7rhKSyFxtwGj0bbo7zPFnoQsGEZlggQv27Yrw
         bXMtH1n5l8Sz8MVw2NtZ6JQE+0zK2jrgvPs+dws5FwI2D4M7oaLLit0zMhv3mBxrko1o
         oVIwVzsoMJhxqFSGlN0uQdFqUDpKlctkllTEBS07leJAw2lOYqayofUU2iluXHUpvGKX
         QniO+E+mEx+gg5UsHNI5m/fARKGMIoKO6oU1A2Lu5svOSuh/h/Zdx2jPruQpxc4hXXOI
         aicg==
X-Gm-Message-State: APuU4Z+HNn7QDG/YYlOyCtx0oEB7WA4qv3K6/K1UPUy7H5Yk+2nqrZgU
	Ci9UD+xdvzZV13e2JPB3Z65HxL5KcXyHmAgiGh8jputeB/GHp1OkOdObpsPAaM04
X-Gm-Gg: AZFdTZdKYJ6cF7w8rO+r5vQZGPDAIy4T2B/3d4oRBPrvki//TMFHF/zmikFDZeETxq/
	xApe9oc+hlxsfoBkvvDbaAlxLjjKSmxjstv5Xc+BMNfFBMG4va58/7GG3/l95ehODOc5n0wvBw0
	Tv5WNExAr6XfO8+4Lp6nBAubUWigYO8qlNTGq8Da8nkcep/D3Gy5qRnt2PfQ5vagy6PpGv/zxb+
	hue9Ag8seXXomhIipk7BsWnsHJV3JIwMJa5Kvb5JAXmcFI52eGx4YBLxB/Ggy0kkIllrW+h6gTr
	AU64uzEpn21PNzbFYNH775uB33c7hvoGnjkrPl/IvOZPaCCt8WDj9hAfK2bPaYtrG670qqO1Ots
	b2M4xOCZk13x/AEwK5ZXgORYkFYqN5EbasKuEkIp2dpw3IOeSnumUlVyBwdsJzutCLB9g/KMsM+
	7OTlWuQkXRxQqYfP8VjbLvzG3nOU36U7uPDEFODaCTJaSj/JAINYVt/GSSQjkG4wd73pDeupup7
	i74hbPL1UmpmepgEQUxqFa/gkztCq2ecHodWNkZE1rekSt26nng9jmLymY8Idod1FxWitrtCMoP
	F9mZS0NQyxrpUDb9IPB+BzRQhrtZhSBYjQx764oJf0/TG6sE76ENPXBzX6F3C42QcYyE9a0te8+
	wQoel7EzC5nqYDlSHBX5AXAq7dyaKzBmH8aKcatSGf2wypwb0HCOLCuYW++wW9aemFx6TCsJNfq
	lotc7g0e44DL0OmIdqtsKdirwXHWbwatthz8DR+ZI/69Addw==
X-Received: by 2002:a05:620a:6c88:b0:949:a7d0:9fbd with SMTP id af79cd13be357-94ac2d4d08cmr143857385a.41.1796762038490;
        Tue, 08 Dec 2026 12:33:58 -0800 (PST)
Received: from fedora (ec2-52-70-167-183.compute-1.amazonaws.com. [52.70.167.183])
        by smtp.gmail.com with ESMTPSA id af79cd13be357-94ac4466312sm11185185a.36.2026.12.08.12.33.57
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 08 Dec 2026 12:33:58 -0800 (PST)
From: Stephen Smalley <stephen.smalley.work@gmail.com>
To: selinux@vger.kernel.org
Cc: paul@paul-moore.com,
	omosnacek@gmail.com,
	Stephen Smalley <stephen.smalley.work@gmail.com>
Subject: [PATCH v2] selinux: do not include the creator sid as part of the superblock context comparison
Date: Tue,  8 Dec 2026 15:33:08 -0500
Message-ID: <20261208203307.32374-2-stephen.smalley.work@gmail.com>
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

commit 5473a722f782 ("selinux: add support for BPF token access control")
introduced a superblock creator_sid field for use in BPF token access
controls based on the mounter of bpffs. This change added a comparison
of the creator_sid to selinux_cmp_sb_context() when comparing the
security options for two superblocks. However, this breaks mount(2)
with EBUSY when mounters in differing security contexts mount the same
superblock, as is the case for NFS submounts and exercised in the
selinux-testsuite. Remove this comparison; the superblocks need not be
identical in creator_sid, only in their security options.

Fixes: 5473a722f782 ("selinux: add support for BPF token access control")
Signed-off-by: Stephen Smalley <stephen.smalley.work@gmail.com>
---
v2 drops the RFC and fixes the description to avoid a spurious
checkpatch.pl warning.

 security/selinux/hooks.c | 2 --
 1 file changed, 2 deletions(-)

diff --git a/security/selinux/hooks.c b/security/selinux/hooks.c
index 7b1a0d9f8257..dd381cd7ab22 100644
--- a/security/selinux/hooks.c
+++ b/security/selinux/hooks.c
@@ -923,8 +923,6 @@ static int selinux_cmp_sb_context(const struct super_block *oldsb,
 		if (oldroot->sid != newroot->sid)
 			goto mismatch;
 	}
-	if (old->creator_sid != new->creator_sid)
-		goto mismatch;
 	return 0;
 mismatch:
 	pr_warn("SELinux: mount invalid.  Same superblock, "
-- 
2.56.1

