Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.219.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796933171;
	b=2V3wZgWJqDfcrxdEMBOmWea9+llDXeWmrz1ErBR4+I4MU3Vg2Q5assSDhoF8YyFTs0Tu
	 kRRu+xakXEMInyYqSyiokPsqFCsVkG0VncOBn/tqeP9NnkdcYZxBTZSnJwQN9GUYOOuLk
	 65I1q4H/Ma3JUzA8Xkf48oQ4kUW0fjm30g39bPWpao2xvXmiac40pW7y901IFc7fmTRc4
	 bRRBopemWEVFUMfIAwUBNXuc7Z0eycaHnDKyB9hIvFaJGDrLPP8Uzt9k2dlDohObkB3AK
	 NVfMx8SG3c6rPbV6JVYeD2KeOoklGYCykfs+F9GHe4dM+jE53wvmQNHaDFBe3+2yI7g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796933171;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=AmfZceMUx/CXspT4oDC8tXZqtfulelvRA6ijeOqoo0c=;
	b=ObNZI6NwShO7Aov8UsLwUfPNU5aFMnEzsUG34is+vBG7ihLYOoRpa58tYmcPDOkQSKm0
	 gHU/HbVd3R36aMMytAf+qzKtC0XzaxUcXQBbuudV5i7+5/Lan+fYUMRPkQwoDVT1GPIUs
	 EtRDOv3uV+Ne7Q8IOEi53zXpUAKr7YKsYOHNMvYlpW3/DDsfItXzuOMlfc85CSCos6ZOG
	 Wggdl5VxsA44RsOeJbmrMOflg1fbuB1EpQNHtfrnqyUfMxziHOtS4HusQ7eqH1aYgweV2
	 Z8cGmeVsXlOOOJl4HBaD6Otsl3nZK8PRW+FwmFMp8ZH9rUC/KhmLaPQHXfmtKFQLA7g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=CljiMyZi;
	arc=none smtp.remote-ip=209.85.219.44
Received: from mail-qv1-f44.google.com (mail-qv1-f44.google.com [209.85.219.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A4386606A336
	for <selinux@vger.kernel.org>; Thu, 10 Dec 2026 20:06:10 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A4386606A336
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=CljiMyZi
Received: by mail-qv1-f44.google.com with SMTP id 6a1803df08f44-923d573f6cbso1578846d6.3
        for <selinux@vger.kernel.org>; Thu, 10 Dec 2026 12:06:10 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796933170; x=1797537970; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=AmfZceMUx/CXspT4oDC8tXZqtfulelvRA6ijeOqoo0c=;
        b=CljiMyZicXCKm2YjhV2oDvfL5VEeOPsAw90qXbJx/M4CmiO+8MjlKmWAbBwUwx7Op0
         OY/Zh7DCgC0BdDOIckqRmtFdqsB1ks9eL0Onz/767G8l7YAWzizalTfuIfza0Su6fkWd
         Vl2Vj//Z8q+0/OHz8KK5i1y/KgQujibsqiApTMqRV9fJ4S2Pdux357G40OiWrKSErCWE
         1e4FrPavtVYsAPlnX/9fxD7yvSWYMqJ0OtQQk6wsxUZwlbBqyuO04uFiDlY0XdUd5p8t
         iMNxYmqtRYvb56Iw8Z1rS6xnt7dSL3bdxDlUd+BJHmwZpjFgnPyJDJ5P7R85HH1fqMKd
         mkDA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796933170; x=1797537970;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=AmfZceMUx/CXspT4oDC8tXZqtfulelvRA6ijeOqoo0c=;
        b=F4xKaMm/i90EaX8zh1AaFvuui1NU4812XT2xFDtd+Q60iuCF5jEbCSmOXEsogEe4ho
         uonwgLXwVyoaqtzVsgiqplpbbL5huYmStvu2SK4DS/t3VENRsCM5vmmquYWN/U/ZL6kz
         9p3TiHZyBGV+w1izuXU0zOKsC3qT2L1GsZ5Gqk9eBBUo/EbX7qJSVeOT64VSQ35sRgrk
         42aLtgWobFB2O2RMX+5g20sCLBMI2B1WCZyPVfAVx9gA3itz14jlpNh31XtlLBSRQ0bo
         Lql1CQv63+l7P0zWqeGZp2sQ5WiFqHQ+rHLREjNTFYzVAixNJ0IRsJfLOtUEpmeot/zI
         CW1Q==
X-Gm-Message-State: AB4q+uEDllzVzqLYJhprfLmmZzooM8YBBYMisJXaXmGos0sFm5MmoKDh
	0MfemVQFKjd+NH6jluNL7Fb0UMnTmIFZ1vgV+pro/gFebCDvQ2e3qnJHRc5so/GZ
X-Gm-Gg: AZFdTZfy5tKRV5gBTi3PiZQmdNhK/4iSOtCNI4HpyrggP2LARMFhM0ReQmh/y2qbYag
	5LcLjVF+/ZLtfxcABhqcJADrEmMDADufrbYT9UnCeDnxmz725Qdw5KM+ebOOsMxZVNilXIMD4+6
	wVEJkulGzes2mcCvtKZ4Hk9yrdNLXdy9fX8yRsLuinznAUX4GHWEkN/EL+9k8r80GJAnkyluF9p
	5uiEhxDI8CZjCIqn7/Vvt6ljvDaAOvExNt/VuY+q8Jl2WnHWLdrLGqXZAJ6nx112OO5JH82jefo
	Clh+xLofxnK8G4pDf0fAz9ooxg5pMOfUylwTrpXXd/omSs5GtYWELVwdwNWjbIW5Hqrt5+oIMRe
	RT0EGRbgNrSYjo51oZC72Y6IRREz2SYrOCsVN2UsvW24/so3zq4cihTkDEjN8NlIl3ONbYyIwBN
	1qxpb20rgveIhMNuzHqWyXaDnkeHRcmL2gcisykYDhsGUZUrD9cYSFakxGn36TC2sdmqkmnNL1a
	SxgTn4Q/UYsG3SMuh4Yes7Wx9fIhyZwkydijLRL/E2ZiGwpTGW24phHUPAY6NmlxMoBQp+NhxgH
	SlxeoHJS4IXHh8H2j8j5W3SHDn7qks5ZPsZ0p/OeGmrc4z/alnG06kRlXVihytzefpD5CxtWGVk
	Uk/18EroHZrZ9FlQb3zFqVQ8p0/AGKiQtBIiDjH7UU8ypwHT4HwobRdI7wZAH5/4g4p3PntwKsn
	WreJVbVGEn8RMOPcBXa7b89aNcwIHtx6fmyDNhvSX+rMXyaw==
X-Received: by 2002:a05:6214:76f:b0:923:d1d3:225b with SMTP id 6a1803df08f44-923e492cfecmr3481026d6.5.1796933169695;
        Thu, 10 Dec 2026 12:06:09 -0800 (PST)
Received: from fedora (ec2-52-70-167-183.compute-1.amazonaws.com. [52.70.167.183])
        by smtp.gmail.com with ESMTPSA id 6a1803df08f44-923e3ea923esm2968646d6.16.2026.12.10.12.06.08
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 12:06:09 -0800 (PST)
From: Stephen Smalley <stephen.smalley.work@gmail.com>
To: selinux@vger.kernel.org
Cc: plautrba@redhat.com,
	omosnacek@gmail.com,
	jason@perfinion.com,
	jwcart2@gmail.com,
	cathy.hu@suse.com,
	Stephen Smalley <stephen.smalley.work@gmail.com>
Subject: [PATCH 1/2] newrole: omit the rejected context from the failure audit
Date: Thu, 10 Dec 2026 15:05:53 -0500
Message-ID: <20261210200554.27967-1-stephen.smalley.work@gmail.com>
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

When context validation fails, leave the new context unspecified in
the audit record. Keep reporting the attempted context to the caller.

Reference: ANT-2026-A1B7D9OO
Signed-off-by: Stephen Smalley <stephen.smalley.work@gmail.com>
---
 policycoreutils/newrole/newrole.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/policycoreutils/newrole/newrole.c b/policycoreutils/newrole/newrole.c
index b0c7e6bf5f96..5e0aa57fcfc5 100644
--- a/policycoreutils/newrole/newrole.c
+++ b/policycoreutils/newrole/newrole.c
@@ -1043,7 +1043,7 @@ static int parse_command_line_arguments(int argc, char **argv, char *ttyn,
 
 	if (security_check_context(new_con) < 0) {
 		/* As above, audit before writing to the caller's stderr. */
-		send_audit_message(0, old_context, new_con, ttyn);
+		send_audit_message(0, old_context, NULL, ttyn);
 		fprintf(stderr, _("%s is not a valid context\n"), new_con);
 		goto err_free;
 	}
-- 
2.56.1

