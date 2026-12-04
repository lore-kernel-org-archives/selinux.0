Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796402063;
	b=ybq1kM65c+Jp2wq/KEnYVXxLc2nPXWeBNA3+qCLC7pMKP6o5JzzDUr6KKF9/A+TUtp+3
	 rJuzHNu8UvBsXWIrv9BT6itIzj8ztCoQY6duflkv0+UDZwySZvcVHrZbaqsNhXJTx6Gk8
	 lHmKOLqyZTei4JHVMC3wfEnlEGA9LNwsrzgD6fxFe+VJuKRvn+RoEXh2hGwL1Pr9JLKii
	 99NHMqkSaWlhpBc6tjcDfn8h9OVDvjOliXHav1yl5bw/PJDyOjKpVYDoQIIxUbEhfu1BA
	 myHbKam15Ps8HDbNcF/qYvDcOUvuJ7u53lxJQ41WFaxt30zrHhr7G0zaGtviQXCpO7g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796402063;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=rxSK7AbZQ8dDJEzDAtUez3QcLaqDq/mUaU05FUoPb60=;
	b=Wk9bfP5rTEHEGHt7NUSyWZrTIts9HPkJyuwAfrdDho6CtZdE3yY9+CmmhFgcrMKJNW5c
	 RmRdGaT2DKldz56maX9suUUcT/D+/4ygIHQTZ3XA35NHzdTUoGdy8Z2Q0Fl1yJda4EhiH
	 zYhWrx7OZsdPHeRh2JZzLS9cusKkHjUNn9hSeClTs5zRIy2oe49SbAiXtw9XjSqcqNy1a
	 6tnDrMXULUunRjZG4V8sJMVMwMgC94+c63nupO5hwvPGvTGNtEyDT14JWh/S9LoqUjala
	 c9jVRe7eTADqMnJNEsxQZWau8yy2Gz5Uu3GfdmUNFXKaIAFmCvzKKhPWwD+YQ7Ohe1Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=eU1jGhlQ;
	arc=none smtp.remote-ip=209.85.221.53
Received: from mail-wr1-f53.google.com (mail-wr1-f53.google.com [209.85.221.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 487A2606A322
	for <selinux@vger.kernel.org>; Fri,  4 Dec 2026 16:34:23 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 487A2606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=eU1jGhlQ
Received: by mail-wr1-f53.google.com with SMTP id ffacd0b85a97d-48dee593f18so1177881f8f.3
        for <selinux@vger.kernel.org>; Fri, 04 Dec 2026 08:34:23 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796402062; x=1797006862; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=rxSK7AbZQ8dDJEzDAtUez3QcLaqDq/mUaU05FUoPb60=;
        b=eU1jGhlQLD1j80+AH5iJeneVsyPdu2oHEOPItv3tFTZ5TWK6dMtgvpSbHQbAldLI4y
         gsvvMqI5G353YuJfQisEV24i3ug/1f3la6ONBWsadYS3Tg4oynikTEywfMauhNuaQOhI
         2yq9j4SgaMEd/b2vNO3wtFI3faWinOcIrjCTsqNp4h6pnICqzNoRyakQJCGJmiVpFTCK
         xVhe+ldM7SKrbxWRXuDfAxmknRQ6lxsBUw71sPLQilhd7L1fGkX3oMORzZZjG3hlcVSD
         mbanAr0bbpvAPjJbI0xGnr7R0+vpneYut/EbD8+Y2dVDLo2NdK761uREZk8xzI9wieu1
         Hd2Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796402062; x=1797006862;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=rxSK7AbZQ8dDJEzDAtUez3QcLaqDq/mUaU05FUoPb60=;
        b=vrktQq9e4d33MmTL/87fD1ACeIIcpfvtR0AZkq6DpRls0TPe9Waht33ds6F6yeo72p
         U43Gc5AO2MBMd6CEXUVspqE/T2dlWM27VcfWL+LkFApALY1RhAkUP7w2jvgLFNKllAiW
         ZUxNpsWn+18GT3fhsJEPhL03CkBijR8FT+z8Hzo4qO6Gx9kQrTINLjM73Lf/PXQpKt0w
         fN5OMun1lt/qnPrIdWybtUfnr5D5Ts3VOgup7TABa/W2NTiwN9GtT5MMMh9k4AduHK5Q
         qsesVXqchVzgaVf8+fXaImoQfZMgBHteSO+MG+lyXOtEN3WQp2W2eFF+cBt4TYcew3Dj
         d5Ag==
X-Forwarded-Encrypted: i=1; AL+hErEgw2HX1BghjfbOKhofC5hPZch9u2iD2Gse6IDAwGxUTUxgQcKYoGQRVCXcnc2bnt0KCI6kTyav@vger.kernel.org
X-Gm-Message-State: AB4q+uEDCsUNt1KL99dcgZd5zBGxXcj6aw6DJ2LcNJAf5L0VJovG0O5I
	W3GHkCdQIHPeAklFgDBOuxoHD7Ma3b7RKaLFfbAFv3fHq0PEkrzy+Y8n
X-Gm-Gg: AZFdTZctjbueqvqgFVyUnOrPgzRQc0P02Hw/flYwUPksxp7Jh7bUdkOeoqzduBEOMVm
	aBrYjwzT0V1UrDG9hxdfG/LX6GzaX4Hh/89paIFd4VU1aqReYpVSKk2SALISciKWNghvAq8A9eH
	EKVBucM4V4HTy6yOh2cdw/GJKf4a0hTTfj37OKjOoc//rJU+mDbQm8vjBlfN1w/FE7MDeZhw0Z2
	pdCuNSXjyfzUPQZ82twcBc6MwzAh7JeRBB6SqJWzrVGaATmeT/ApvjO7AAURkVzO/0MKFRzCIHE
	OBjquAaqa3lbADOdLj9cisMmhv8fSHZG4IJyYfG2P/+eHJFcNPHVxUte6AAYEEnEno7Xf4M8uVQ
	GgsG+Li/rjPALzq/8pPp0XizoeMdi5gPuN0KOCnl6qXz/POm1ttUScLBD5+oHDI9hWiVqJxxE8M
	KZKUhvMrvlwHw2HqbMJNcGPlUO3OcLt9vch27/JFX4mAM0AShqSuN1ipsEXUTUZA4rrb2jeSWQU
	l4Deyb3S9GgOby2n50t19ILrFjgAN1wbtClz20FuNwJw7JJQh1UCvZ2Z/Gc4MSiUXhvxr50QnrI
	WWZZ2pQPkn52Pg+b7iAk8Z5ggLhZxgU+iag=
X-Received: by 2002:a05:6000:4311:b0:4d0:6f3e:382b with SMTP id ffacd0b85a97d-4d1dd3aed96mr4848430f8f.0.1796402061444;
        Fri, 04 Dec 2026 08:34:21 -0800 (PST)
Received: from localhost ([2a01:4b00:d036:ae00:3cac:bfe6:82fe:6d6b])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4d1738cfb80sm6312570f8f.36.2026.12.04.08.34.20
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 04 Dec 2026 08:34:20 -0800 (PST)
From: luca.boccassi@gmail.com
To: paul@paul-moore.com
Cc: andrii@kernel.org,
	ast@kernel.org,
	bpf@vger.kernel.org,
	casey@schaufler-ca.com,
	daniel@iogearbox.net,
	eddyz87@gmail.com,
	gnoack@google.com,
	haoluo@google.com,
	jmorris@namei.org,
	john.fastabend@gmail.com,
	jolsa@kernel.org,
	kpsingh@kernel.org,
	kuni1840@gmail.com,
	kuniyu@google.com,
	linux-security-module@vger.kernel.org,
	martin.lau@linux.dev,
	memxor@gmail.com,
	mic@digikod.net,
	netdev@vger.kernel.org,
	omosnace@redhat.com,
	sdf@fomichev.me,
	selinux@vger.kernel.org,
	serge@hallyn.com,
	song@kernel.org,
	stephen.smalley.work@gmail.com,
	yonghong.song@linux.dev,
	brauner@kernel.org
Subject: Re: [PATCH v2 bpf-next 0/4] af_unix: Allow BPF LSM to filter SCM_RIGHTS at sendmsg()
Date: Fri,  4 Dec 2026 16:34:05 +0000
Message-ID: <20261204163412.988198-1-luca.boccassi@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <CAHC9VhSDYwekbzzZB3LwQG=hVVX0-wfFg0i2n2Y_MuyAtv7OWA@mail.gmail.com>
References: <CAHC9VhSDYwekbzzZB3LwQG=hVVX0-wfFg0i2n2Y_MuyAtv7OWA@mail.gmail.com>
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

Hi Kuniyuki,

Is there any update on this series? It turns out it's something we really, really need in systemd as well...

Thanks
