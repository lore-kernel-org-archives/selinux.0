Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.219.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796933180;
	b=RxBUThkPOOLUk8uUUUU4wQfKveQpluLeNO0oBQyYK83ZADFVkl4prAU0n6lD2ukAayyz
	 5F6YWVgVjjHHrwBXxI7cACxxPaxqKA4kLc0VTa/E7vePhTwh0xLFISjrIS3yowr5nwd1g
	 PrFK2mLZBEZcsBIz/jvey/hbnHTatDR2xHZqMlb2j/vtNjTFb9VaK/vrY1WPSg8ei9nva
	 1pm6TTTcssBqremPED0D1VCH7vP1q6hhYjmIns/huoGsY/nbTmUsAHykh9pS/tos2n7Ol
	 FzpsCY250okHpG18/sYgqc5/bbd7vgwzEUhmSTMsCEJ3MV9gvgw99EVHSdj9fwgAiBw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796933180;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=838gUAYHrCGjw2+/+rvCB5cky0Q/ZgA0/XT13/523L4=;
	b=HP716CbAFCGUn1jrZ8Ia2UketQ1pTLxXaojURbF5OMSkDLWTneJzUrp0UcJWoWEvIG7o
	 hBZ8KWd1dflbI/8jZwDbxA+w4W2TD1XEPaAvwXUmLgpIcl81LUQhH4OyRv4c5YPBbDsF5
	 X4QeKTHYGW7Q1IWLRizeJAOXXsIUnO/XXHwbI6Ke7Z5qn/5BjO+vhwfLv8JxwoM+UWBIc
	 +6jUVkZgknnNcZvhwzQ+0yjAwkRFMtwURYiHU/lTP0N4LX1jxJozwUesig4zDHhVktuL4
	 J3ktLpNjKThp4Fq3+RaNUHv92od83MZ2bzS4iA70LaG+zvw7QFWiMevoEpUntrxZpdQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=xPam3TW+;
	arc=none smtp.remote-ip=209.85.219.41
Received: from mail-qv1-f41.google.com (mail-qv1-f41.google.com [209.85.219.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 85DF7606A336
	for <selinux@vger.kernel.org>; Thu, 10 Dec 2026 20:06:11 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 85DF7606A336
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=xPam3TW+
Received: by mail-qv1-f41.google.com with SMTP id 6a1803df08f44-9213fddb596so2439016d6.2
        for <selinux@vger.kernel.org>; Thu, 10 Dec 2026 12:06:11 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796933170; x=1797537970; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=838gUAYHrCGjw2+/+rvCB5cky0Q/ZgA0/XT13/523L4=;
        b=xPam3TW+icJfFQ24HkHkAAIHR9vU33Mtbg1wDhef44h+Z2whNhCShTDGgeHqcmCMej
         3pEpkwJ8EmPL3txpx/5vHFEwN+qJF4gT9M7RZcKNnpdtyETnaRphkq69fAREIel/jQXV
         UkfBXFIq7YkoYJG989pHuE0sBGT8WkH+DbznbPix7s2b0APuDLb9ym+8ciNsCHYwCjBt
         XJI55BraUy2GaYNGE+67JRCd6pPBcvK189xOdgkPSH3yRG107CWcozWZ0Uk26M8UqXnk
         NpmXs99hIFaQCC3YIt65QMDhmv65Kkv5gMnod9eYhDMtLztYb+L2er/poryGaq+YVvQu
         +Rcg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796933170; x=1797537970;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=838gUAYHrCGjw2+/+rvCB5cky0Q/ZgA0/XT13/523L4=;
        b=RJfho2YGun8ehPWK6/pSQJ4H0GZPl8Gst0vPgg4iOwscFJlZ15gzU58C+fDSKIEZRq
         1M4QTKbmbpeZ8Mz4/sFxPj+WEUiNPvM+DI+4T5HeJQZ79XxN2Mw0syIQGE8oTcRWA465
         3obm6UilSNBgPsiSzVLJtp/oogeL8MdYtyTEp78YZqZtOrqKJd0NzdUc1ys5gc6tP2Oe
         0oiXgb+tXMkjhHUOmEvxTYgR4PdgTiNSepwnXEUJRETtdv+xEIU8CYyx/70rudA2EAvU
         g0xkYoL4FNvNzyinZ5yCokre2m1N0sZZhc7p6gDu0+tu8GEfQ0r4wiEm4ZivKTADOpSs
         wmCQ==
X-Gm-Message-State: AB4q+uFV2bNZioyWX6HF02yx73uzgzVBsNqT7kzr3DNmv5cuIev5jRKP
	UHFMM2i7QQO4BBr4o/F4rEdYuxi30doJDts5q2ezaBRpEtW9VrISTAInjyZkgS6T
X-Gm-Gg: AZFdTZfc8ebEcVaLZYM5eoBrV/mxJPqKdis32yyWrukbwPJl5+mTemiZk89n2WflyZG
	xIIBiy6xODJUGjDFpDEM1n801CIM1eJ7mcHmyJ718ga2dyuLReXGDV65iyFxh6+p5rYa9M27rD6
	uMv9qKYCn7T2tY/GXsMmpwZdN4/RJ6NUSlI7Sp6U40mhvkM5xpmtLbnl30g+EBZkVkxxeUSZjTp
	zPMwCklIBPjPAfFCJrQL2irYKZl9pULsF+o1BWjigFaUltujYP+T8mOxFiX0FIAuxQkgYKoOFkl
	yGm4HijeP2yonE1svjDTWa+ZVfZ0UVopCrmOUe4dX3qUUPlgnAEKxxLPYIlkM2wNNBIKlEveET3
	E312P6Hw5hU1A7eH9JviquzFzG8LbYx8yXX8+E+wgsFeXWT8ttKXhcDUj7jXxG+VuzhmsdqRClR
	WTRVuViXt91+IyTsjC3bYDYUH5KhJxUT1fGhIbILcjDHPJpLkzRjah5xKQmKPO/UUlakLSSrTrt
	zSSd+VfgBywEkoEFZ8SBVLOpK6rsORJJmXCCsj472m7eEwvNbae4sBGnAb8c9uY/gn9P+Rvorj0
	rMb48xs2Ar4X6/CpaMzIuZHqub0mj66C4EOK+BlB/r7D24NXUa+p3aQzqnQ0dTzJUDDGR16jogm
	dQr/2ZtaE7If6JiIqYDTsR4Y4ybYoUn8pjnSjp6avnq1BQ8U38ak3cBT0P3nDXdvWmucdJTPleo
	AqL/zKI1/f/TKGXxT5Up/cOcLM1rNqKaQ3LmGJbCXp/1pF1w==
X-Received: by 2002:a05:6214:3002:b0:923:ceb3:9bf5 with SMTP id 6a1803df08f44-923e571c6f9mr2882546d6.21.1796933170257;
        Thu, 10 Dec 2026 12:06:10 -0800 (PST)
Received: from fedora (ec2-52-70-167-183.compute-1.amazonaws.com. [52.70.167.183])
        by smtp.gmail.com with ESMTPSA id 6a1803df08f44-923e3ea923esm2968646d6.16.2026.12.10.12.06.09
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
Subject: [PATCH 2/2] newrole.1: document terminal sharing and TIOCSTI input queuing
Date: Thu, 10 Dec 2026 15:05:54 -0500
Message-ID: <20261210200554.27967-2-stephen.smalley.work@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261210200554.27967-1-stephen.smalley.work@gmail.com>
References: <20261210200554.27967-1-stephen.smalley.work@gmail.com>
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
Signed-off-by: Stephen Smalley <stephen.smalley.work@gmail.com>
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

