Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.172
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796163479;
	b=kDdzmai98ZgaZAUgjBaGQi+A2Db3USHm3DXiyEEJ6ZQjTg/DNzsMo6wxUydbBdY1e3tt
	 oAJkLD/eLUVXkZxMjCrcud4d5hW1mgvUwCnA7f2WSrHyEBarZCi44reG76N7N7Dn9rDku
	 ESY1pVByc0sHI0zlLYT18r2499e76Rfa/sp2ybqujpIpdRYvIvWReXiqvXLSCnt7SSqDg
	 K1ud66+yxdCiouayqkKZpDzQ73bF3Upok8desfv6HpzQ0lddsb/fUUn/qqsChbJOpc9Nt
	 hRKW+1H6i2wfaZqdiI8ftHBGGUu4pdAYifeXuIrcnjslYhpMvgzSfYHGan7MZczgigA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796163479;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:MIME-Version:References:
	 In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type:Content-Transfer-Encoding;
	bh=yRiyfFtsmdBqUM5HEfOZbSXrGdfx5XpTVa9En4NiiNo=;
	b=bIslonQhtVwdMhf4Q3I8TS8WX8jL7tNZLYK8DlByc6p//GHFMViZrKKtVwvd5y6EU4e3
	 +j1X8xK14hRQlHSS7FCncGTrDS8Ruo+TU9YrDTSgVrJ51JZvrqLSQDoqvnYRKTGHfxs9D
	 HJXiCbf9YAV1Tu8GmgQGllBOZFOG7LEYldPXNmKyPp5ikuh00MpXi6xdfSrhBtMe2NsKk
	 ZL7XDCPsVlVgS9BCFEkIZmIA43mS/XdYvEWAQRh1rp8DqPAobcO2LBs0r4OKYLfQVWdKC
	 /pgy+FfCvpCM7Uc8gIyLOjPP8svsfPsxUKJmNlW2LMbd6IQ7MxJmoPQbhND0qNgJCmw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=none header.from=amacapital.net;
	spf=pass smtp.mailfrom=amacapital.net;
	dkim=pass header.d=amacapital-net.20260707.gappssmtp.com header.i=@amacapital-net.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=K9BFnPDK;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.172
Received: from mail-lj1-f172.google.com (mail-lj1-f172.google.com [209.85.208.172])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 98493606A329
	for <selinux@vger.kernel.org>; Tue,  1 Dec 2026 22:17:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 98493606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=amacapital.net
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=amacapital.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=amacapital-net.20260707.gappssmtp.com header.i=@amacapital-net.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=K9BFnPDK
Received: by mail-lj1-f172.google.com with SMTP id 38308e7fff4ca-3ae81ae52ffso95467761fa.2
        for <selinux@vger.kernel.org>; Tue, 01 Dec 2026 14:17:58 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796163477; cv=none;
        d=google.com; s=arc-20260327;
        b=XmYaEQxmeAmXHWfxle4JfzRcLzw7ZBW2cbqWiarYta6lAF8dB3XlkroalshFKDS3Wv
         bs97MlHCqJzRcuSGY1D2NWuuVHWkN/p05/oIuRScyASjpqjwE65sFXCVyEOfM90nLIpI
         GGI5viOhlVstfa1T0T/FUafckLd9Xm+1bnpM2Dieh5eCTzXpl2mhXeTZM11/qrRn1P5f
         xnrYDp6jXeT4+JROiY4DYGCgkOJJIcvvvovFwQT9ID3JsutxXUAcNlmm8UE4OEje5bni
         ZIbfjnNxLFQ/uu5V7RwVQ9ZwlijsCVKbT/P1qEVjSmB1LsRnrehRYnu4HGs93X2SC46e
         Lv0g==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=yRiyfFtsmdBqUM5HEfOZbSXrGdfx5XpTVa9En4NiiNo=;
        fh=IWGOflGEaoElufEftDUypLpgwacTbwbhCSv9ATI0UyQ=;
        b=G/M/DG8a0oLE+J/D2CFIxhmy+M11h64Thq8NFsyNT000vqzMeeTPjblXGx1zQTsgMY
         kqUMQgZG7jzhFxarxr+5zjaxkYBeK0P6MYSPwNwqwnm6Sx8W+3sQh7Fm/udo8pBc9aFH
         MlqychibRB0uZ2qW+nSRb1XULtyFXg6618skc+5TogvAXKZV5OWhQtTxpmOQ2jMc/uOm
         I/iAGFSd4xpukRFTHFQ1M71q5hbpVmgNr9HYrJM9OR1aKO+f/ft+pK7USaJZ4Zt1aM1v
         K+6grBWhY3ieX5nuImfoJz3/VuSjbfkIVfm6cM5WVb6x7N3ejcEEQs7Gaseg1HFj0+M1
         0Bng==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=amacapital-net.20260707.gappssmtp.com; s=20260707; t=1796163477; x=1796768277; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=yRiyfFtsmdBqUM5HEfOZbSXrGdfx5XpTVa9En4NiiNo=;
        b=K9BFnPDKGjZK0Y6i8iZXxMvtRBcumVRnYNPOkmZKNsYgXssNteIQPNXksdjUzSFTkp
         QGMkyCALqUyRbOLTFImHFSFytZzRl7cX+VLV609lfbN8HNB1p83Wu6V5o1gU1B0e38GJ
         3r1tuH8K7W6bkPOLhGFeabYI9wm+fRq/wCnq/cyRZ9Sad+rRUjYgOFTwr84PlK4VdKAs
         X+CH1B+khviEE6EfkDfkj2MGWzhMg0n6SnzDIIGYdRX9Jk5vaI6kHYXknkPrQwNYTd68
         6/N7AR5wXol0wjb9gTpOu74XB40pPfXxtn0fTl8Cd+p2i3nYcBaJfcVD3GdmejXN8a/e
         kRTw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796163477; x=1796768277;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=yRiyfFtsmdBqUM5HEfOZbSXrGdfx5XpTVa9En4NiiNo=;
        b=ilkX5QcELlsR1Ob857NaN0s56rqX5pSRiFsRLHoXtdwwkaF9T8PVj+phROzsZRmJSl
         AhwfaAooerANlkDQb7I/Zx94y3o0DygcfzGqyZI+kJvqYqjAe+69XxPr/9VaQnC4na7O
         XuIAMBW545r7HAs2WT2RQAslpQvd5sOHiJC0wZhB+Jfwwg81uAq4qWcFeiv6OZdbZ5Gj
         Zr/1Vgq1pZ8NooXZpEZixPC8FSTkUwDMI1EfmpQqI+esc1TlbzVpB7P1SSrqKk2EBBLI
         H8QIihb7zrmKpJ29MCFiAQD5kye9BpolT5aWqfL5QbC80mw6bNnA+liGVww6+xlCYvxX
         uKaA==
X-Gm-Message-State: APuU4Z8AowHVlVPQ9ZsOe2yfZ8JmosX9gwmsuJrbZ4iBDcGSbdxvXS6k
	yhczBG4aFd2n90RKPWqwAArCzhDmlt3iBQkMcEgZCtIsCNLGbFvvhy3XLsL4bM+Eyd8tdDkl4uH
	QCHpa4cP2p3fnNpRBYFgM8/sHb4myCKv2SAtn958w
X-Gm-Gg: AZFdTZeEp8ZivG6BFfcWxPL/OOW5dESBI8dGt2EIiDjGocsqgGE2ASnS2c/pb7xqWC9
	flrW1bydscQQvwDvfkU/pqLRhPTDldYerbbTEgTRLbUe7WCS+NsnUxIVk17i1T9DrzXIkAeVwrm
	FaPQ7JeLoZIZRe3AM398990FAOI1G7cpZ3NI2qFZ+9Vd6R9/cB5DbQ7/SeCNht/QtuUNiha5bkE
	rglhaNJDVT3qTwEJ6Q2p8Zg/w4Y1RQDG+wo9p28JPTbwQRV/i5IDPvD/WSmcCA54DJUoz90Eien
	rE6jN6qgywwXgl79y4KUPEpgHljxdFa8eSHQ5XwuomDUpZTfcgeKLtkN/Pb7I/FTwlP4XYfsgbA
	eXRXG1HCf0dsdN5r6Iz7DuM4nw09qTyZh0Q==
X-Received: by 2002:a05:6512:3f18:b0:5c1:56a1:9549 with SMTP id
 2adb3069b0e04-5c1bc7fe767mr11593576e87.11.1796163476409; Tue, 01 Dec 2026
 14:17:56 -0800 (PST)
X-Mailing-List: selinux@vger.kernel.org
List-Id: <selinux.vger.kernel.org>
List-Post: <mailto:selinux@vger.kernel.org>
List-Help: <mailto:selinux+help@vger.kernel.org>
List-Subscribe: <mailto:selinux+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:selinux+unsubscribe@vger.kernel.org>
List-Owner: <mailto:selinux+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <CALCETrVHsA8uW3sPiR2x6oucq-be9eqB_QZSvK3=s8qUF2MiLg@mail.gmail.com>
 <20261201-raufen-belieben-seegurke-8f2da01d79b0@brauner>
In-Reply-To: <20261201-raufen-belieben-seegurke-8f2da01d79b0@brauner>
From: Andy Lutomirski <luto@amacapital.net>
Date: Tue, 1 Dec 2026 14:17:43 -0800
X-Gm-Features: Aa3M54rwqWNHHomGED6PL9OOiKf3mzRzZcduQj7JRPZu_gNsgdysdvmxFfv5SCg
Message-ID: <CALCETrUM=gdZBmVkx0T0Vf+hLmqkgPDbUTnLW17dEaiK5DhMdA@mail.gmail.com>
Subject: Re: CLONE_CLEAR_NNP (Re: [PATCH v2 1/4] userns: introduce capability
 bounding set for user namespaces)
To: Christian Brauner <brauner@kernel.org>
Cc: selinux@vger.kernel.org, apparmor@lists.ubuntu.com, 
	Andy Lutomirski <luto@kernel.org>, "Hallgrimur H. Gunnarsson" <halg@google.com>, Serge Hallyn <sergeh@kernel.org>, 
	Paul Moore <paul@paul-moore.com>, James Morris <jmorris@namei.org>, 
	David Howells <dhowells@redhat.com>, Jarkko Sakkinen <jarkko@kernel.org>, Kees Cook <kees@kernel.org>, 
	Jonathan Corbet <corbet@lwn.net>, Shuah Khan <skhan@linuxfoundation.org>, 
	Randy Dunlap <rdunlap@infradead.org>, =?UTF-8?B?TWlja2HDq2wgU2FsYcO8bg==?= <mic@digikod.net>, 
	Jonathan Calmels <jcalmels@3xx0.net>, Jann Horn <jannh@google.com>, 
	=?UTF-8?Q?G=C3=BCnther_Noack?= <gnoack@google.com>, 
	Singh KP <kpsingh@kernel.org>, Casey Schaufler <casey@schaufler-ca.com>, 
	Linux FS Devel <linux-fsdevel@vger.kernel.org>, 
	LSM List <linux-security-module@vger.kernel.org>, 
	Linux API <linux-api@vger.kernel.org>, containers@lists.linux.dev, 
	keyrings@vger.kernel.org, 
	"open list:DOCUMENTATION" <linux-doc@vger.kernel.org>, 
	"open list:KERNEL SELFTEST FRAMEWORK" <linux-kselftest@vger.kernel.org>, LKML <linux-kernel@vger.kernel.org>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Tue, Dec 1, 2026 at 3:52=E2=80=AFAM Christian Brauner <brauner@kernel.or=
g> wrote:
>
> On Mon, Nov 30, 2026 at 11:31:23AM -0800, Andy Lutomirski wrote:
> > We add a new LSM hook clear_nnp.  The logic that one may only use it
> > when unsharing userns goes outside LSM (because there is nothing in
> > the hook that indicates that userns is being unshared, so it can't go
> > in commoncap).  Apparmor implements it by only allowing unconfined
> > tasks to do it (and apparmor devs are welcome to change this policy if
> > it becomes useful).  selinux adds an actual new policy
> > PROCESS2__CLEAR_NNP.
>
> Sounds decent. It's fine to add the hooks later.
> Send that soon if you can. That doesn't need to hold up the other stuff.

It's sitting here, with apparmor and selinux hooks and a test case
(AI-written) that passes:

https://github.com/amluto/linux/tree/clone_nnp

(The code is drafted partially by AI and substantially cleaned up by me.)

I'll send it out later today or tomorrow, but you're welcome to
comment even before I manage to send it.
