Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.177
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798254892;
	b=d2s5tLv16Z03JDP2UQ0zj5cLMu1yN2sYbx0ZQPAr6IDI9hoRNxGzzaS+4LJDigglPo4l
	 zZwqXEqIhHrcZYE6oqZXjvTPhtKHfDd/i1ZHYpURkv+aq6kRuYf6wlJdq0GUbC5qJo+44
	 dQiG60Nl0N+GNySTHeNyyZ2kXHI+5rMLEosIi34q9BivaPM/gbQtQTGtZGNRM5neAUkqf
	 +pdehQeVposHaWRIAAMID9p1KVy76rkDJk+KK5GB33ro8iiAgkQbIa2x37o5yEMbLVuOK
	 zRzmuIuVNwrmsLL9SxmZHkWl3MrkmhxFIZeovo3JBjocVWu2yNHJxae+XejgbqmBPsw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798254892;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=NUVriGP++Y4AZm44SPepjcombGHwz1t2eeiWdpebgwo=;
	b=5TmM+Zo+JB2vKCrfmO20ZURp4gkumJ6P8VIXAtQKLbaJgxEdpXPMgoEMXFa6A6U8PZrP
	 tgDMFXdu1ru1wSWJTrj7mmmIXBJgk1YZx3cKDJifLimQfQdBdCt3hQKX5Z27Nu+iD2CXI
	 KYIPZNZKZix2Wm6DNqXe8NLO5WtNdWykRQBzqmZ3FfcHdIIP7mO0uMND845iibF9T55Bi
	 Q2hRwLUloYwVdKe9oMJAfkW1UudspkIwy0gx3LrqphofsA+ww1nccSI1HUe9HQJlgDPAL
	 simNuiJ43DZxF8MX5ffUE3rWIy6h6WVjWFAjo3rwjJ5qIKN6ldkaTQoxZB4aO3wT0Ig==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=uNHlLD6q;
	arc=none smtp.remote-ip=209.85.214.177
Received: from mail-pl1-f177.google.com (mail-pl1-f177.google.com [209.85.214.177])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3885A606A32A
	for <selinux@vger.kernel.org>; Sat, 26 Dec 2026 03:14:52 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3885A606A32A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=uNHlLD6q
Received: by mail-pl1-f177.google.com with SMTP id d9443c01a7336-2f7607efdb3so34538035ad.3
        for <selinux@vger.kernel.org>; Fri, 25 Dec 2026 19:14:52 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798254891; x=1798859691; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=NUVriGP++Y4AZm44SPepjcombGHwz1t2eeiWdpebgwo=;
        b=uNHlLD6qMJyNo+u5VCajsybNKZI9BuPypB2ybuq0Cwf7tdlJGWFrIki85P/fu7NSm6
         SodBNM4XP31VHJZSK/MrB+Lxhd7rloJ7iwMwEisQiItXq+AYpQ2DKJuW2+sJN96urMXw
         bBF+5hxcQq3ZZwTQhBmIcIWGgqIITBOZwcuFWriX6OiYREFjBWv6gIVA8XsfTX33l1GZ
         V3jXxp+4zyKiGVTZOOsteuBeNKTJW5Ae6mEhqm6lfsCQmkB/PrYBKT9LnL2lTWa3yzaw
         9iquR8dnSIk+hKsBE/aoNEdTMVPdjMnfNJ2ZMXPka6UWh4bCvrY1dbGy4RFdkNErJKo/
         z5Mw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798254891; x=1798859691;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=NUVriGP++Y4AZm44SPepjcombGHwz1t2eeiWdpebgwo=;
        b=WY9xka/omo1p6wKJofOwpLFkEFYlfB5Rj9iH/m6+Yg26IvcG5Ze4deQWtRiedOvmP5
         BOATq+somk0xqF76Mj9byO3F2vMCNU6HwCrdac5B8FCXeb07nvVZT7vhAPCBprWdZrE1
         WQK502EBn2Ee9TPUSSn7WWChywbgP320vPJ8KZxpwk4Qgq95lCasTzXKAb1Y5GAd7qyK
         iRYV6jjqAEO6ibUpjOHWJg8sbpR8sBugBQJ9nE8xAwHMXr0iq8O1RGdx6jTpcv1KohYS
         vW0syPKWjn8QLWkZaGgttWieAMwBmO1lZp7ctpMIhfZeerlvxdy/bQtoFREsT56fdqVC
         ndPQ==
X-Forwarded-Encrypted: i=1; AL+hErFUDnh/gN90c3S8lCZshf3ZVYHh/yCLOIg2OAFYOTQgrMe2xronFDQaV/Un2GV++CoIn4/+svEr@vger.kernel.org
X-Gm-Message-State: AB4q+uH9HgI4eb3LEZDS8ISlQk71vaewKT11tbxL5riWng57PVVkLdow
	BQvOyrfh8LI2ib8AZ4yR2ACDmK56Y7bTcCWhI3d3Jfu5YRLS632XDif6
X-Gm-Gg: AZFdTZcAtRiwvNtJJ+9C+ClMYiYQHo/UZwwaZTjvMXgmfMkI0CruVxLi+HFSlT5HdDy
	L9PML9SAcPq9cTf6FKb6H15Var0zTlytDI+0PArClaTGpU9TmyzU2smB2Ro92cscJ9Hg8aaq/c+
	l/nJCoNZCQvlxLGFDJP0aKuvLeY12BHUR0FI7CQp0DhjNK3Q3XYesS6DT7OOFiLDeAG8WWWqd9b
	nBdUoNXE1XwMBC3l24wV2w2N+fcfxWsUFQSPP8sZodA3DxHFWL15JqJJWqinoLGJI3NWRLa6NxI
	OqytGVrdoHBzmKPf443Jxs9I4L04R4eU0J5OUX4GChgZbRlJ6c97acb+LhoWRzf/i5Kg7G0QlzG
	w1Tqd4oYRQXbxYC2+5xW46yd74BZbdcZTDMl6Ymm72Kq04sGNdH2BIx7zDOwRoenJK/p6L1VMpj
	eG1OzWKoy4GNs47N+3jzHtaBXUAWOnoKmaWiKzzdwWLIIRX8b02FyNeFwfAhE4+1oELLBUQhzqs
	g6aHprms1kwLy5C396sD0u2xn8u2pgrFlNuowFNew2BWGEF58SOfrtca9s+aj2Lf4aYu04W8CsM
	UYGbEnPL7RSGaA1ffp41jWH5htQQiANa2hpry0msBBFfRH74QRzdSBtDaVnL/VfM48286PIcr1v
	Y+hWVIWEyu/+D
X-Received: by 2002:a17:903:46c8:b0:2f5:3f6f:128 with SMTP id d9443c01a7336-2f7722fcdcfmr99442755ad.13.1798254891447;
        Fri, 25 Dec 2026 19:14:51 -0800 (PST)
Received: from archlinux ([2402:e280:3d52:6ed:433e:591b:123:597e])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f793fa385esm62993875ad.71.2026.12.25.19.14.43
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 25 Dec 2026 19:14:50 -0800 (PST)
From: Danish Khateeb <danishkhateeb03@gmail.com>
To: "Serge E. Hallyn" <serge@hallyn.com>
Cc: Paul Moore <paul@paul-moore.com>,
	Stephen Smalley <stephen.smalley.work@gmail.com>,
	John Johansen <john.johansen@canonical.com>,
	Georgia Garcia <georgia.garcia@canonical.com>,
	=?UTF-8?q?Ondrej=20Mosn=C3=A1=C4=8Dek?= <omosnacek@gmail.com>,
	=?UTF-8?q?Micka=C3=ABl=20Sala=C3=BCn?= <mic@digikod.net>,
	Christian Brauner <brauner@kernel.org>,
	Bradley Morgan <bradley.morgan@linux.dev>,
	"Dr. David Alan Gilbert" <linux@treblig.org>,
	Adam Williamson <adamwill@fedoraproject.org>,
	selinux@vger.kernel.org,
	apparmor@lists.ubuntu.com,
	linux-security-module@vger.kernel.org,
	regressions@lists.linux.dev,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH 1/2] selinux: don't check setfcap when creating a user namespace
Date: Sat, 26 Dec 2026 08:44:40 +0530
Message-ID: <20261226031440.23761-1-danishkhateeb03@gmail.com>
X-Mailer: git-send-email 2.98.0
In-Reply-To: <ay6fx9dg6zbMnvzT@hallyn.com>
References: <20261225024254.88465-1-danishkhateeb03@gmail.com> <ay6fx9dg6zbMnvzT@hallyn.com>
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

On Fri, 25 Dec 2026 10:54:31 -0600, Serge E. Hallyn wrote:
> > > Can skipping cred_has_capability() when ns == &init_user_ns let a confined
> > > root process bypass an SELinux capability setfcap denial?
[...]
> Yeah see this is weird.  The CAP_OPT_USERNS_CREATE is in the wrong place,
> isn't it?  It is not actually gating the namespace creation.  It's only being used
> to check parent_could_setfcap.  That check should NOT have CAP_OPT_USERNS_CREATE.

The bot is right, so v2 will only skip the check if the parent isn't
init_user_ns. The Fedora login screen still works with that.

But SELinux needs the flag to tell this check from a normal CAP_SETFCAP
one. Would you do it differently?

Danish
