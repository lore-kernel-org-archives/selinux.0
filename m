Authentication-Results: smtp.subspace.kernel.org; arc=fail smtp.remote-ip=209.85.128.170
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=fail;
	t=1796433968;
	b=T/j4s/7Pkl6kwAr+Ws3KTYzarOhQ/SSeixMfApBdWTivo5RMyiFvv5+Vj+R/7Nmg7Ome
	 joQj8jA4Z+FK+Pf8iehokiiZmuKxgbEaH6Ym7wwDEzFSPNUctdFJMa0Xbp9kYZDw0QksP
	 +Jc2xOB2avHw5udRiqzx6Z7TOl5j6bh4ligedBk7RVz1WTYHbD6iAKVOWZ4OjAkS68bBg
	 mmXPM4AVOi0lmjEaJjRL2d7qbU778jnz3HUPrwQpFbvyJp6BFt/gkxUPRzcGdP/buHb3k
	 8CnH70pdcXPWZviuaivK43mxT85p4aruvGTpJBCQV4XzdvwDVDqcGw5hwlUecSY0b/A==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796433968;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=FW/1IGd1Ar3sEAvltTiwrZgPWHsHT5v1D6t1byleBYk=;
	b=yti1KXATIaQCRAdamJUc0wbl2/Hx/i5jqVjOUzn2KyX9MGX0XR+NKoctuhr5encrZfAe
	 kwgJYHQ/UOupaUIGse1CmPl23BMPKhe+qP+0uyKOW0XhFDYL8W066uKqwBdkVIkn43S+v
	 MydblmJXhiRMsahNoU96IJbkxjH2BnytpGW4FUnaio0cNVNZVXvAXzkBhQaTi/pgsmj1q
	 KMiYUJBGu1GcpVTR4oLpSJYWQ7Ht631hvoibcVO6FVIWlA6yH+icOuGP3JyXXyd5qX1lz
	 D6M/8ShD6clGWLIQiwgvHO4DlxkzaPpCRJd1zu0fVXZ4rXJqh+m7fQ8HYp0QgA4OmxQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=lv998TSE;
	arc=fail smtp.remote-ip=209.85.128.170
Received: from mail-yw1-f170.google.com (mail-yw1-f170.google.com [209.85.128.170])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7661C606A32D
	for <selinux@vger.kernel.org>; Sat,  5 Dec 2026 01:26:08 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7661C606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=lv998TSE
Received: by mail-yw1-f170.google.com with SMTP id 00721157ae682-8b4d26094beso13284767b3.1
        for <selinux@vger.kernel.org>; Fri, 04 Dec 2026 17:26:08 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796433967; cv=none;
        d=google.com; s=arc-20260327;
        b=Z4hc42pd4kSJZU+G6nKW+EPfYp4dUTTFKHATk04oajtcFaaUhDKnYW7KgOiGiStAHU
         3a4HWa8a4K8ccwp2lSgDZh+O8uj1MuQ+MCI1c+c4ZTZR/G5CBaapIAsasrvjLmPHPu7c
         34+kk1DRfNl+IYK5y9lDagqpPggEXyCZgz+OUNVFjxINKiuPQCEZYRe1njaVUS5VPFGp
         QlJX4lPaoS+o/mjdnNHvFfiiDCt5/BRXTsXK1XTs+4A/VJQQqWc3/nyj92ijd52YsxRJ
         ENQ4kS/anJytIcUzSuvDDcz3fx8pVb1g61joB4a0KQcmJqg1/9g5zcUc168ElmwIgAFt
         FwJQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=FW/1IGd1Ar3sEAvltTiwrZgPWHsHT5v1D6t1byleBYk=;
        fh=9yRpR18PPgN3B2AiKa2rlJu/5N9l8B9HRdz36OtJ9Gs=;
        b=JUm2joZRRkvs6aWCS6qHPYfFI/jTTlM/EPWOIIXqVHPAHIyveuzsFP08wvo9R9oy4E
         I/Gl8BXSgHX0sohVvQDYJEnjS7BaylPsDBkSkChXfQ/98UTvsTwNeKE5G9hkpPY6ODyv
         DX4UcARyqE+7LI6Z973nkQ8lcRAfKx5VyQ9qlUzgUEW6MAJ4NSYOUemfY02paGYa8pbP
         RU0qFJxc9OGDEZaG1JWQWjen+GQzT83AiRUwc8are/QRX/opFM5tI0fICoI73K1hCwAS
         V4wK7ZJv2YFhXGp+YyTMk0DBJ7sfmhuyUvZrTj+LlzSzbapO+vj2SZC3B4iZJm//ES4e
         vXiQ==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796433967; x=1797038767; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=FW/1IGd1Ar3sEAvltTiwrZgPWHsHT5v1D6t1byleBYk=;
        b=lv998TSEuwwG1cTAHlQcJHHziJctdJG9l5YkYTyQgypMfjS3wUqmS+ZVlFYJ6TUgr/
         IMV5DkX3iBA8J1PLLXP49hf7SYKIUDKfP8MJ8BuuE5p9AJRUnsAD9YwTP3mrB7Q2W80W
         /mO8ynGD2AABDen9aEuBOxY7TTe61kHiT9FrssVkSyzq+gXpkEibVD5JYrrC91eHITp1
         qc7PVAwOArdF7FvjIN2EXKKqDuFT612uAN1eY2P4TmmzmlKuAi94QecykJMnLjpKSgzw
         O/bgz3fFTYbqtlpHAop9VjMXqr4RrUoiYo9xysExsVRd44gCvY+7XKR4wQgytt6G4r+v
         Ds2Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796433967; x=1797038767;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=FW/1IGd1Ar3sEAvltTiwrZgPWHsHT5v1D6t1byleBYk=;
        b=Z3GxurtNjo8JI+YoCSyU1JzZ2XzfHVgTMj19U0iJZioeGrH1Cl5vCAY3kfqOnTrLEn
         3v8LiEYbam/K9UXTXooLFKF9ri6o9fuiWiixuW2+x5JkH/KFb9lf04duwIpK0i6lA/uW
         es7OR3gzi4WoK1DiI34zA/hXVULlNxCXctwYGK/JA7Y35IvYezURcs4CVLuVq/UFcmg1
         hJd76fhjdATX7UkMhZhOGWn9lAiXbb7ioaTQzc5WKeSeQKttAHJeY51YQUH7p7R71U0a
         A2WzGKDybnqnALYvc29KW50E/GJzCeJR08kgmfiAxaN+tFHz4aluVbunphTnrE3l3WEo
         GldQ==
X-Forwarded-Encrypted: i=1; AL+hErFlIAc4q/dhOeA8VRsME+ZokGSdjgKwazKyOuHzlS8ucU2QpaPVvPvYF3g0Q+kEKcm32h1FROuv@vger.kernel.org
X-Gm-Message-State: AB4q+uF0vxLgeuuMYMHDWDpRaSoutZBZgc5rzETDChM1/B79LhJSVS1V
	U9esGaS86Vq4vSnEaxqd9HkwjqOutwdhkzWPBTUY4q0dBVg8u+YZUYsCTX2hDw0AFzJCfZKBcbt
	4ebYgORe8ND7ebUZVmHa4KkcEGZXFzd8=
X-Gm-Gg: AZFdTZcnMHwvTLMXHrIpzfR/qE42Vwj2r+VLUbZBah7sPRHa02vSVy/fzwuChN9H9eG
	U5IYpUNqdSZ8h0SswNYXTIwWiP0LhUuKdyJqIUT/LKBCPc7ikdWzQb0W+11Fk871Pqp6pQBOEse
	zkx64RxLf+315MiQCJiI9sW+MjI8A/lgGHlBjKEfAK4hGECWCMmUPTZQY8gv3+/Ty53ensB5te+
	ISTEoZXG7+chsIMJJ7OhUlxsHidXbhpcmYG8qqAozLybuZm+/F4KdoIZ5nAYpJQHq6ZsBbspPy7
	pXXh7js8agbvU/8gCq3YUNYNSnSozWeDZyLjfuM75UAesrGUy6pS/jEV54wDKVSW+n9V+13whKj
	8W5e4DFm48P5Wn8coF+5BqYlz/ME4+JN50tfxLs2knLJpqWraj+ZpVDEJ8YSQ1AhMAHRFw3ITFX
	nYqtHpdMaRrxtNwmXL
X-Received: by 2002:a05:690c:6086:b0:8b3:416:b198 with SMTP id
 00721157ae682-8b660658599mr19459247b3.21.1796433967636; Fri, 04 Dec 2026
 17:26:07 -0800 (PST)
X-Mailing-List: selinux@vger.kernel.org
List-Id: <selinux.vger.kernel.org>
List-Post: <mailto:selinux@vger.kernel.org>
List-Help: <mailto:selinux+help@vger.kernel.org>
List-Subscribe: <mailto:selinux+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:selinux+unsubscribe@vger.kernel.org>
List-Owner: <mailto:selinux+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <CAHC9VhSDYwekbzzZB3LwQG=hVVX0-wfFg0i2n2Y_MuyAtv7OWA@mail.gmail.com>
 <20261204163412.988198-1-luca.boccassi@gmail.com> <axNi4aU78yaigWx-@google.com>
 <DNCELO8NT5RN.PNBJWTFAIKO@gmail.com>
In-Reply-To: <DNCELO8NT5RN.PNBJWTFAIKO@gmail.com>
From: Luca Boccassi <luca.boccassi@gmail.com>
Date: Sat, 5 Dec 2026 01:25:54 +0000
X-Gm-Features: Aa3M54qpfyh294_2agCYt9tuOIUdNLImbZJ_fJqVGrRgEl312EzlWxLdb5GXmAU
Message-ID: <CAMw=ZnRrHzeB+woxvjV0ZkzbpGiZfxUh5GJ11wjhb7uKExBcTg@mail.gmail.com>
Subject: Re: [PATCH v2 bpf-next 0/4] af_unix: Allow BPF LSM to filter
 SCM_RIGHTS at sendmsg()
To: Alexei Starovoitov <alexei.starovoitov@gmail.com>
Cc: Kuniyuki Iwashima <kuniyu@google.com>, paul@paul-moore.com, andrii@kernel.org, 
	bpf@vger.kernel.org, casey@schaufler-ca.com, daniel@iogearbox.net, 
	eddyz87@gmail.com, gnoack@google.com, haoluo@google.com, jmorris@namei.org, 
	john.fastabend@gmail.com, jolsa@kernel.org, kpsingh@kernel.org, 
	kuni1840@gmail.com, linux-security-module@vger.kernel.org, 
	martin.lau@linux.dev, memxor@gmail.com, mic@digikod.net, 
	netdev@vger.kernel.org, omosnace@redhat.com, sdf@fomichev.me, 
	selinux@vger.kernel.org, serge@hallyn.com, song@kernel.org, 
	stephen.smalley.work@gmail.com, yonghong.song@linux.dev, brauner@kernel.org
Content-Type: text/plain; charset="UTF-8"

On Sat, 5 Dec 2026 at 01:21, Alexei Starovoitov
<alexei.starovoitov@gmail.com> wrote:
>
> On Fri, Dec 04, 2026 at 05:07 PM Kuniyuki Iwashima <kuniyu@google.com> wrote:
> > What has been changed then ?  Any context ?
>
> bpf lsm can do a part of this filtering already:
>
>   hook                 runs in  socket types      limit
>   -------------------  -------  ----------------  ------------------------
>   socket_sock_rcv_skb  sendmsg  dgram, seqpacket  silent drop of the skb
>   file_receive         recvmsg  all               final fput() in receiver
>
> unix_dgram_sendmsg() calls sk_filter() after unix_scm_to_skb().
> So socket_sock_rcv_skb sees the receiver and UNIXCB(skb).fp.
> unix_stream_sendmsg() has no such hook.

Right, we need it in unix_stream_sendmsg()
