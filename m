Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.219.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796920800;
	b=m6HFHinkpVRlaNfqeokA7TLcgxJRMLWz6jNc++g4bLDGaw6HLHWuIDI2RxPabnu5TZ8o
	 Y8vyR8SNtnc0NWxsl6xNtweh5JxqLN2CHdvm+yCJxr6hBWPAkcnsIM02YacenC5yj877b
	 DT5AV91VD90nHpCazAsn9GIUD12lzTdhRoZElVQLzbUPBKl6INgpkr0BRCv2G+Oxw4qnr
	 Yubjad/S+B6v6jwVK66SqpNEGe+H/AXIPDELIrpmuBmOpaqSQV8muJAM/gahfAti1jKG7
	 80meayAPlgBdhDXsWWnFYG8CtNSsrFRaLPXmOXjSoP/csIEPPL7LDHlze2Se4zqGYwA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796920800;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=/mmiSD6B1yLuE3uh7yPG7GBSbFEFVaGVs3zdXPpIzvM=;
	b=n2HI57speO64e3b/QkKX8+jtIDdBExR0lLdBBdqe0BISLyAWK9iAdASzU12r2KTAx5/I
	 rWLidliummwvhGI3MM0R3yDhLVbEZt7m/phGCSElYAQyCWR+cwlp6lM2sousr7ykFm0Xe
	 WnhgfAklmP0H8ru45LIHh/dVWUyOTD28xJLGlgR35XS0yc6Azxy1u943/3iJqxakmMBNp
	 07T/TnmLsqIopLs6yJ4+2GizhfZLM1QPVYJ32fNhpZoGS9MNVrbRV1W0suAk0Fa0gsQ9e
	 aVyU8/Wep6o535c4v1T1Wf6Y3FkS4ptgRBh78mqc+2Eg5fQCW77C605FcNUb56Z8lvA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=rk4AQ5DD;
	arc=none smtp.remote-ip=209.85.219.41
Received: from mail-qv1-f41.google.com (mail-qv1-f41.google.com [209.85.219.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1492D606A31D
	for <selinux@vger.kernel.org>; Thu, 10 Dec 2026 16:39:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1492D606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=rk4AQ5DD
Received: by mail-qv1-f41.google.com with SMTP id 6a1803df08f44-9217fbf97fbso22436896d6.2
        for <selinux@vger.kernel.org>; Thu, 10 Dec 2026 08:39:59 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796920799; x=1797525599; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=/mmiSD6B1yLuE3uh7yPG7GBSbFEFVaGVs3zdXPpIzvM=;
        b=rk4AQ5DDKNd6WklMUt6CcHu2ymq4Uv1VNNSnV3kw2An7IB0bJ0x9SG9lG4pDb2S1cg
         OsjhO6bX9FmxhGwAdIS4t8VMQPkYpM6OByXJ9npcaMt73R7P/Q8iEJ0KWdQCYAbjExOs
         U9EzhVy/AEeMglkhhzdJK1/iglom6OvSAIybwV7a+egJ6QTwZiUVOxlS84fOAO3wfI9s
         N5YGQoPoQzmUamqYO/e65id7SBI19i2F9Qe7jK5sxcjr9gCiRPWr2JzgJeg7r2aCu1D/
         ERLMUwWjd88wVdniFxawa0UAw1RXzLWZeLRpQfAIzSWWPM+qDKy6F4ZOr6Zarlj2meYo
         10kQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796920799; x=1797525599;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=/mmiSD6B1yLuE3uh7yPG7GBSbFEFVaGVs3zdXPpIzvM=;
        b=vI/vDbjb+CEpiMeVPZpmxSn/TrwU2d+V9r1v/rR2qopnmEe0XixVlHQIz8ZscLRZPO
         tRVoOfUU0Uur4wWfzwdG9mA9rk0TND9D8MQ1Ub2sVIoN2TsZTnbOwHZJyPHRKf9jtjNv
         7KmPbBmapMvYfgS8hJ5CI+5sGx719+hZhu9CCtZdyodisJt/YMAwDZezVqjBnId/sXV/
         EYYfWOI4/oUn2tP6bmPLLcjccDGj5xvhD8cp4ISZniL7cDRM9FMiHnCMqLw56MhuyknO
         wOOeNMRT03c/7U3j8QTOI2us6AcamrS2WzOO1npSA4JH32azMQiOBDpWhomJvNMNZeAb
         IQdw==
X-Gm-Message-State: AB4q+uHVKSUn25eNDU2FeiI5MhNwvTtBowtGfGDXj9vZuCuJGWsbRnCq
	exNMz/xZ0hVfluZEgTdOexjLGcy7+BdoZ6vchlTK/XL+t1xY+jkdFbk2ifror/XF
X-Gm-Gg: AZFdTZdPmG8kXmFwdute+mtkL/raroqsA5gMDlrEow25lBJSD+/yUneMrqdmGv2kzx+
	IebOnN6H/YDPhsNpYhEfCqvB0WFJRHXa33GlxhRj9J1RgykP+D4wfoI8iQgZmFdVWEjzo8TZ2RS
	h6Az805hENSVg9iCuu3+2lBuqTiprlKyIehNZXDefS28OTJZcb8LySi+Er04RZNEoq7prEilxLR
	Mq0EFzRPrToa+eWApirGJCaTph/ACNS/sXbWwjz63NL/0Fze7rDTXqimIPNwg/uVbpd8SCf6o7m
	egB/0IGJMVaBhrGVYPM16viCTI3mGyxJfaSq9z3Dv1lA4yO4lAN3HUyYmP+0/DiL0d03kNwLCqo
	TU2fXGPvpwEma57A+NJh3SLSHv6VQSKv3UGaWw7fwKGTlkNtARv/ZGHjsnJ7YJ8e5NtzVxNECRm
	KShiv7yYTaTew49aeoGgSZYKItnRk5ghk0yKPgvazju4mInU7za0Pp+5lmP+UrmzEXQxwTQMZnJ
	WSWKVThfFrKrtcDOgb5WkEXw6JVrYLrCPYb631slSskZGesyLK4/0ExIAK4JESY3yYOTtRRJjGQ
	E4TZG+8Q9w/IU0e38NY3lGr3HECqsK8ih6ZQrVYOi0WvMCTgmaab6orrJ2F9eOfFql5tNa/F/eN
	YbOa9QXgs2AbzEVRzScNQWQAqxpNrmL6E1BastXPIvWh8iG5vjqdnLqE9S4D/6Wog9UuwD00GEn
	lPE+6mqDnioDXtYzNs87lVBYcDS2CugKSA9qstEDgnz5Ef
X-Received: by 2002:a05:6214:19cd:b0:91c:50af:f6ad with SMTP id 6a1803df08f44-923c36debd5mr101885116d6.50.1796920793306;
        Thu, 10 Dec 2026 08:39:53 -0800 (PST)
Received: from fedora (ec2-52-70-167-183.compute-1.amazonaws.com. [52.70.167.183])
        by smtp.gmail.com with ESMTPSA id 6a1803df08f44-923c318a79dsm45013926d6.39.2026.12.10.08.39.52
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 08:39:53 -0800 (PST)
From: Stephen Smalley <stephen.smalley.work@gmail.com>
To: selinux@vger.kernel.org
Cc: Stephen Smalley <stephen.smalley.work@gmail.com>
Subject: [RFC PATCH 33/35] newrole.1: document terminal sharing and TIOCSTI input queuing
Date: Thu, 10 Dec 2026 11:39:17 -0500
Message-ID: <20261210163920.26034-33-stephen.smalley.work@gmail.com>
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

Document that the new shell shares the controlling terminal. Describe
how to isolate terminal input and when the kernel restricts TIOCSTI.

Reference: ANT-2026-YAF9ETR6
---
 policycoreutils/newrole/newrole.1 | 18 ++++++++++++++++++
 1 file changed, 18 insertions(+)

diff --git a/policycoreutils/newrole/newrole.1 b/policycoreutils/newrole/newrole.1
index 66f0763b2251..b1e94c93eacb 100644
--- a/policycoreutils/newrole/newrole.1
+++ b/policycoreutils/newrole/newrole.1
@@ -77,7 +77,25 @@ The
 or 
 .B --version
 shows the current version of newrole
+.SH CAVEATS
+If the caller has a controlling terminal, the new shell or command
+shares it.
+On systems that permit the
+.B TIOCSTI
+ioctl, a program in the new context can leave input on that terminal
+for the caller's shell to read in its original context after
+.B newrole
+exits.
 .PP
+When running untrusted programs in the new context, use a dedicated
+terminal that no shell in the original context will read afterward,
+or configure SELinux policy to deny
+.B TIOCSTI
+to the new domain.
+Since Linux 6.2, setting
+.I dev.tty.legacy_tiocsti
+to 0 blocks this ioctl for processes without
+.BR CAP_SYS_ADMIN .
 .SH EXAMPLE
 .br
 Changing role:
-- 
2.56.1

