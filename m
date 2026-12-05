Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.174
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796433710;
	b=wo0S7V5QGgkItlfDxtAwp928S8WW2bjzuq9Jom5VEnmePLfmZtjN1vSmzGtEfAzZdCxm
	 396EkIAbK4h7W2cyR0l/0P3VuKcjtFj12TDWshgQAO8JjQHzZEKOBSR4G7MVQFR11v9Pa
	 Edsp1KqBamMi9bqyeWM8NU1FWElzXSfySn9PBrZPSmxzUvt34k/CV+rexaM2abPVznIO7
	 25fW3oJz/l5eKVjqy665agVqDKK6ByccXbh2r7a7t2BC+yxyUbIFhAgpvXLpxvUXDB8B5
	 ifbsCBQsbanYUlcLZ8Or1HjDqneX7RvYEfOLsJgTVg3lUFNt1o30SCZMbhJNLgdKcVw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796433710;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Content-Type:Date:Message-Id:To:Cc:Subject:From:In-Reply-To:
	 References:Content-Transfer-Encoding:MIME-Version;
	bh=0ZxeObXWiWPQkakIcZY3X4IMhYiao2jPjyfqLJFQhCY=;
	b=VIiYUVLanOWroS7P2+50SJe9u0/GFIoC5+7g6lGNuKB1qYpDsc9CzP+NVtk12IepRkVQ
	 W/o6QmJ92q9yICnDgUzRUrHZVeIbk3spL07KOJ9lEwRh++Gx5RGQj4yvBAM+dWYmsJJjU
	 h69gR/SJq+zMXbbE90bRT5Zsqmy7nuTEaBWliGghKZLHvk83h9RsAwXzGA7QRUI59Ibc4
	 uqUITYGJfhrExYc0cl93nDAejQ/8WwioYHHX9yH5OXzgzLiVRyRsb8LC+xeYIX8YcFRk0
	 JhjJudMWOo6Hlf+dIFYvZ5HIeF8viUCwa+VUZx9aGu4vdrEsWn9H36MYvbhg7pkaguw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=CLdbrdhb;
	arc=none smtp.remote-ip=209.85.210.174
Received: from mail-pf1-f174.google.com (mail-pf1-f174.google.com [209.85.210.174])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DF175606A322
	for <selinux@vger.kernel.org>; Sat,  5 Dec 2026 01:21:49 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DF175606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=CLdbrdhb
Received: by mail-pf1-f174.google.com with SMTP id d2e1a72fcca58-89d6bd67045so902947b3a.0
        for <selinux@vger.kernel.org>; Fri, 04 Dec 2026 17:21:49 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796433709; x=1797038509; darn=vger.kernel.org;
        h=mime-version:content-transfer-encoding:references:in-reply-to:from
         :subject:cc:to:message-id:date:content-type:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=0ZxeObXWiWPQkakIcZY3X4IMhYiao2jPjyfqLJFQhCY=;
        b=CLdbrdhbnKBRsAyP1OuNQqmisYuG83Z+WDT/tRErAVG8d2Mm/phC22OUyToXqb9dk1
         QYMIFIhHIBQUZSZFS1gANrCFGjBeJdxeNCuQGsPRhV/0f+rhOHnNYtkRwMxpnUEq56bv
         sfL0hWRnCYrRPOeWIb+JjPuFSHZhLUFiBq4BpkFd+XfnEaRjE+/XL5oVtlpUwgAa97kl
         YleE0+TQrp8yiW0ewGwLqllrjnHfOfoo5sE/eLA3ezdPtPOWucyAoLm+XYgNrh3NA4Js
         IVV7RoPZYQwI7LFAc4jST2WPPNAz6K8w5e4T8/UpIevg5GT6+5FdCIjWz7aHV/U/N7Dt
         kblg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796433709; x=1797038509;
        h=mime-version:content-transfer-encoding:references:in-reply-to:from
         :subject:cc:to:message-id:date:content-type:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=0ZxeObXWiWPQkakIcZY3X4IMhYiao2jPjyfqLJFQhCY=;
        b=PYfyLB9fFz/kMUnv2YTO3RAwsSARWLhrui69v73P8Woxhhr5ezthFA+HJm5PQ9f6v0
         Rxghm4Mpeiw8s18rPc4+ea/qIt2zas3sYDHeV2JOTjO8EJAu3s8wl+ggfvi2u+pOzXKp
         3stZkjUz3gewhyDgx2tQjt/M0wms+sqSMA5CFPOUJCwKAaS0HKVyupfAFQum/cKTYScV
         x+XEwwzxT7r2gKjHYUr4UMIVzH+NcRImbo6wYXwqaXgSrFJwODemYnr6uL5HJEdqzSvk
         p+oUN/xo9I8omUpzAf4hDJDm5f6OmGS6GX+fsvfyVAkHsnF2Y3guSn6YKAfM3SERS9Lw
         mXag==
X-Forwarded-Encrypted: i=1; AL+hErEUF3xKTCoWuLK5Fh/1b4Sle2YHRHZbqhlZKYVDOd5gp3i3ulc0PICmkWe1nKaaCVyGIC07RGeC@vger.kernel.org
X-Gm-Message-State: APuU4Z8o8jxEA/fMWMMSMwH1ky+KrCJjvOz5YCejvw8s6LpJlibsqc6f
	WGtp4StmMGz/n874nqrEnJ96dL+kHtDVkLgfXkqEInT+RR9C9Xyd1EhF
X-Gm-Gg: AZFdTZc5E1rm0qfLHkmWe214IOQ3eVavvQfDOVSBR/u2Vt+dZ43zQDNw+Ro7/4VSCWS
	fsp4QL5uD6gBxQyoZTIF0XUsslMoSFRC0Big40458uKNzR+KSp/CX/hDtRfz1QK4+NMH5Gw3h3f
	LW/XV6DoDYc2mM7Ys1qQagPypHsXJG5qJZ/PjCwP9AgvPPxfGolSoiMUPDQNrm+tKOOqFHU4WwG
	Pqg4ZJ0qJsWkpeEo9Y4IsoBztB/TF62N/cHXaE6GeBreosMrgxRARLCvG2cOhZm1RkpyEfcE4vp
	XUZjs9DTlAnuCdV3XbOw8Y0BGc5Pkg8i5Qklsn4d+tDlrVqxs53oiVLyR9vH/kKP0sH9HapiY8f
	Px3wfI9yL1isS2sljX0Qqj8XqSw6UL1a5zABGxWAsXr8sgugpF7tYCZVriQTAqw2uilf5eOo3Rh
	ur7TGCJ93QOXEGjpV8hXCob1LMDQiR0QKp8PynSAnUaa+Crvq57gZ/UeL6xwugncALh/yy5E07l
	daiBvhavBMFh2E5tDJnqxl2ymsuDojdd91/Lc148eJNoeyKOm2tD1XD73BnEBFo/WK54mswSS6h
	AxeWkoThvqTEMtPhVv5qVQvUNKfmjJNOby9VuBoK+T7PMg4cTutNUkU6y3iev0hVSeVMYU35hrT
	f7bGkxfPfzjD+Sa9IlzNQsJE9oV4dkhUrz7r1
X-Received: by 2002:a05:6a00:178d:b0:89b:6041:2348 with SMTP id d2e1a72fcca58-8de2c66ce18mr2483103b3a.7.1796433708943;
        Fri, 04 Dec 2026 17:21:48 -0800 (PST)
Received: from localhost ([153.61.198.255])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8de122e9b4bsm2514762b3a.16.2026.12.04.17.21.48
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Fri, 04 Dec 2026 17:21:48 -0800 (PST)
Content-Type: text/plain; charset=UTF-8
Date: Sat, 05 Dec 2026 01:21:47 +0000
Message-Id: <DNCELO8NT5RN.PNBJWTFAIKO@gmail.com>
To: "Kuniyuki Iwashima" <kuniyu@google.com>, <luca.boccassi@gmail.com>
Cc: <paul@paul-moore.com>, <andrii@kernel.org>, <bpf@vger.kernel.org>,
 <casey@schaufler-ca.com>, <daniel@iogearbox.net>, <eddyz87@gmail.com>,
 <gnoack@google.com>, <haoluo@google.com>, <jmorris@namei.org>,
 <john.fastabend@gmail.com>, <jolsa@kernel.org>, <kpsingh@kernel.org>,
 <kuni1840@gmail.com>, <linux-security-module@vger.kernel.org>,
 <martin.lau@linux.dev>, <memxor@gmail.com>, <mic@digikod.net>,
 <netdev@vger.kernel.org>, <omosnace@redhat.com>, <sdf@fomichev.me>,
 <selinux@vger.kernel.org>, <serge@hallyn.com>, <song@kernel.org>,
 <stephen.smalley.work@gmail.com>, <yonghong.song@linux.dev>,
 <brauner@kernel.org>
Subject: Re: [PATCH v2 bpf-next 0/4] af_unix: Allow BPF LSM to filter
 SCM_RIGHTS at sendmsg()
From: "Alexei Starovoitov" <alexei.starovoitov@gmail.com>
In-Reply-To: <axNi4aU78yaigWx-@google.com>
References: <CAHC9VhSDYwekbzzZB3LwQG=hVVX0-wfFg0i2n2Y_MuyAtv7OWA@mail.gmail.com> <20261204163412.988198-1-luca.boccassi@gmail.com> <axNi4aU78yaigWx-@google.com>
Content-Transfer-Encoding: 8bit
X-Mailing-List: selinux@vger.kernel.org
List-Id: <selinux.vger.kernel.org>
List-Post: <mailto:selinux@vger.kernel.org>
List-Help: <mailto:selinux+help@vger.kernel.org>
List-Subscribe: <mailto:selinux+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:selinux+unsubscribe@vger.kernel.org>
List-Owner: <mailto:selinux+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0

On Fri, Dec 04, 2026 at 05:07 PM Kuniyuki Iwashima <kuniyu@google.com> wrote:
> What has been changed then ?  Any context ?

bpf lsm can do a part of this filtering already:

  hook                 runs in  socket types      limit
  -------------------  -------  ----------------  ------------------------
  socket_sock_rcv_skb  sendmsg  dgram, seqpacket  silent drop of the skb
  file_receive         recvmsg  all               final fput() in receiver

unix_dgram_sendmsg() calls sk_filter() after unix_scm_to_skb().
So socket_sock_rcv_skb sees the receiver and UNIXCB(skb).fp.
unix_stream_sendmsg() has no such hook.

