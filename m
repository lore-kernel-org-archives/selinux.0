Authentication-Results: smtp.subspace.kernel.org; arc=fail smtp.remote-ip=209.85.167.54
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=fail;
	t=1797705979;
	b=BAS4j/BDsZavAOK/fPVI95tOgB+ElAFgUEGbkfmk6s7C5FZUu9FqLHjV4aPP05kv3v3S
	 5/LxGQfigLnLBkhLAQxe6Nj4nlS787BIzueKs0aylLSd9GGVrjw6sWNx+hl9SS7iZ/S9d
	 M8ZA2cPXaOhjrWkB+K9llttVtQ/II8aWmJvUOxw2MspmR+fChq4DiZ9/eExbxt8ZBTSUw
	 GGcxrd1PVrsWeDwt54ivqKC+k3IS/5yM1ryMEZE9CgD3GrT19gZgDBFcqCOAxoPDwftPk
	 wxfHyK8QoFs2Fn4n6eE/if+Hz6Xn0KyFUQykA9lF0rkMKYwpI6fnDhDMjyZKlHQFjnw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797705979;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=JLZrvK/+A5zUpi3G0VvLJGH4phHpJDP2tNLQnWf79bM=;
	b=wu/4SYGoHYaFTwVUPI1ejjZu9bnbcaQ5AXoWGiX8A6tvxdXimiO/8pVT2LxC3eHAjunP
	 hPQFH3z2//QW51rATsf1SKV6htAvmBjxXNUQrXrLOzx6yUqdA7nsuitMJAZyUHsosDJKR
	 INp9q5vmdRJHdrzSE8nN0YJb5oHwnMe7zN2jW0SzdG/JYoShifSg21kYMsOZzLF0u5JKb
	 UFnXWz4l6KjtG05qm2bqOItSbq8WaRXFjZ3wAxihJwR5UPHwJqo47i/Av8ZmyNlSQTLc0
	 /WliqAwNsv5tG0buWuL/G8JYGfCA0FSrfmjV2jTzQZeoeDN4vgSyMcX6N5saWvheHgg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=none header.from=amacapital.net;
	spf=pass smtp.mailfrom=amacapital.net;
	dkim=pass header.d=amacapital-net.20260707.gappssmtp.com header.i=@amacapital-net.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b="Cix/k1zg";
	arc=fail smtp.remote-ip=209.85.167.54
Received: from mail-lf1-f54.google.com (mail-lf1-f54.google.com [209.85.167.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A9821606A338
	for <selinux@vger.kernel.org>; Sat, 19 Dec 2026 18:46:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A9821606A338
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=amacapital.net
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=amacapital.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=amacapital-net.20260707.gappssmtp.com header.i=@amacapital-net.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=Cix/k1zg
Received: by mail-lf1-f54.google.com with SMTP id 2adb3069b0e04-5c39fd557d5so2097082e87.0
        for <selinux@vger.kernel.org>; Sat, 19 Dec 2026 10:46:18 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797705977; cv=none;
        d=google.com; s=arc-20260327;
        b=Hk6s2uaLosO42imFlU2uHHqMpCoIW/TJJ8kzU6ryf4JFbMPRJ+NneMEGSHChdsHVjv
         tafduTCzDRedRDU0xIaMyQ+of8is0yNRlsWJ9y9PrAKRqWjbEjUVrmGhC1gJn9a7UmKV
         LhKxtrB3WxU2+1I4+uLFtDukDQLy5P4N0NOrfSjRDf9oyvFTGLJaqYgEGeX0iQwizwjm
         UKT/2TgN5uNCnp4FtoeK5mI2nS7Vm9DzKoPn9lpqtANR/Td6+866PdYiVv+gNrIGjVOf
         YJeQt6DgEWZaPJDxn9sRFB+UZfX1y7Ltw+Z4oYEKY7bMM0B4QZfB/2uDRhWVCLBz67m9
         5LsA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=JLZrvK/+A5zUpi3G0VvLJGH4phHpJDP2tNLQnWf79bM=;
        fh=fvuF7RBRXen0BO3kOE4Xf37Rbx4eX6dlwtHqdRo2hqg=;
        b=pftVmh35PQRVoRYMnFi4Uar8WFayz9STaRjfsdAQF/g7cjyfg2TQjHDfRZgWmL9r1+
         zZA8FFRfA4t1NQJPeinpc2Yk2Jki1MteSeeTITRfsDmny3lwaXMKFeCXhrOVBGu9s5d5
         rG1+l4AlKu0vO4WoaejvlspVJAezmKB+Xtj5zAHHiA0dO63WpXOQyqvxNmqH7Jj2i+gb
         SxcZaXZpQ/x3vqlTUZDdeHIs/8g688MMm44Fy8cmK+Xha+4g2x4dyn3LNtPdV+vUrGRw
         6KMOXaawn/AfCCW7v5HnEZcVprKNzg0/VMrd3pcAHTdE7rTSkpksr7C4FeOAqNuMee1O
         Mwfg==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=amacapital-net.20260707.gappssmtp.com; s=20260707; t=1797705977; x=1798310777; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=JLZrvK/+A5zUpi3G0VvLJGH4phHpJDP2tNLQnWf79bM=;
        b=Cix/k1zgZspKgYJ3FdkKh8RiXm0PyaOXou0EGXvFkD6qwjPjcE6vS56EHMp0izWrk5
         vLgyPdqP0xuUXBKgE+a4XcvDPZ1Tov+Qi2C1jfffi74u3KxlQ7nsgHEI9oKNTMz8NZGZ
         6wJSrBGu0Cx2qDBq4KuW5Kqs3yePrtUq3s+rqgYhe0VG8kCxPXaNwGLx1ZEX4J+RdhU9
         oQgQPm3M6PvMBGwj0Eifu1YbAASypR9fpn8JMkwuApUyLys9Dt6/HlQZIVSjatzxT6pw
         nEShI4jZtwi+9PPmOcEc2UWY6FJ7TNMNsB2m+/fipWCxiHUmeoPgoPUKl1Cb9YBAYKJR
         lmKg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797705977; x=1798310777;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=JLZrvK/+A5zUpi3G0VvLJGH4phHpJDP2tNLQnWf79bM=;
        b=mlYsHteE+HD+KE0aNl/Go0pskko2Hqk5G3A0+yKILm+AxHAo4PyKs0QtPGxL8NXOrv
         WFkRQEHj9sEuUJHDg2hQTPtBUgR2Xp8umaCQqzhqJYKuxjOoWOmYg7mZ2KnMhNLhiJj1
         6mrsJUMBMhUb4UsscTfXlzOx4RHa98tSbCt2A5/pEfU/mkh/Z42InFWiauZu7Gr8zq4W
         EVorc8EF9BfEg7cQEp9To/VYYB8aUINwHuCnliecs7OvVrij6kylM3mIArz4ADFQPT5B
         poi6fVn3DV86q5lqnnCyGP6kpEZytih1bruVS9qHJ+XTxUw8Fk1oXDrFqgXU0/5ATO9t
         X0NA==
X-Forwarded-Encrypted: i=1; AL+hErGbsibKPL87JbWI1vcyuJiugwLyPBA5DU0sU8Uki3yC5Z2EJbaZrBQFSHkh1alIKBMT+fjZfLqP@vger.kernel.org
X-Gm-Message-State: AB4q+uFzN3CPTT+lmKPCkJ0uiztlJvbV9s6riJ5qMac1wKCkFZyu2y0G
	jusqo5GBg5yozF3gectR7HXAmkSYsZtlNP4uI6FL5F5qpFHCYvxBNSSGRUNncz9Dci4W/RwFANc
	Wk/wlaES8VaZXIoYtSHnyx8QN/FrIwMszEWYjSvO4HxrGvBOIOA2BRQ==
X-Gm-Gg: AZFdTZcCuAPYQH3zbx1hzo1XOQM5oImL78G6tNYXZKmLThkMwz5i1xmX3nwMHdOPHR9
	KINJNUw49il2nWsRNqYFb1dXIFmSEP8GqnOO5zxRLkaZBoD7nLUVbxSkzc7hebsRSQ6Jic1kK92
	gcX63X71ubTJFPBS8Oy4nH7bpzWK+UFW87pxx5McNFbcFbgG1GcZ2SK5IORLCIh2OHR0y3Sr1Fn
	rgsCv4cta+Jx7ooZMtI1cK2xs118RQEKzBhZQi4zyuzoaHcih0MDCmVYFrskN4SI582tN3s4jBl
	XJDXKgRjagrwCMXHBbqtgsjQaOwM0XgHMcfjHDBzZ7hYBIZuKYUfaOipn8Fl7nvyjIUwoOX9SdG
	zcFFphPF967mzMZv2rtYddqufINyvPHcHpzdFc00sexaMsSjhAymXJmc=
X-Received: by 2002:a05:6512:3a87:b0:5c5:5c16:db84 with SMTP id
 2adb3069b0e04-5c580a0cb2cmr470525e87.10.1797705976594; Sat, 19 Dec 2026
 10:46:16 -0800 (PST)
X-Mailing-List: selinux@vger.kernel.org
List-Id: <selinux.vger.kernel.org>
List-Post: <mailto:selinux@vger.kernel.org>
List-Help: <mailto:selinux+help@vger.kernel.org>
List-Subscribe: <mailto:selinux+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:selinux+unsubscribe@vger.kernel.org>
List-Owner: <mailto:selinux+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261210-winkt-yuppie-angezapft-4e63c719dbba@brauner>
 <8FC90E7A-1B1E-41AA-BE43-F4FCA330A65C@amacapital.net> <20261218-kernig-ringt-alzheimer-d481a59dfc60@brauner>
 <D9B2E81F-03FD-4661-88B0-DBDF7971C52D@kernel.org> <CALCETrVfvf6-jBAvGT=you0ccD+0kbpdWS1N4XT+Nm5tneinfw@mail.gmail.com>
 <1797613639.94342a57146408d7@kernel.org> <CALCETrUbmDupjCDdCOAXYoOShnkygZu0zpWM0zfQa5+F8OVi9g@mail.gmail.com>
 <1797617882.e1a12170592c97ac@kernel.org>
In-Reply-To: <1797617882.e1a12170592c97ac@kernel.org>
From: Andy Lutomirski <luto@amacapital.net>
Date: Sat, 19 Dec 2026 10:46:05 -0800
X-Gm-Features: Aa3M54oiUfucSXUsPVqN6_WFiFppeSDe_F8zDqjCV5sePv-v2tSkSyHVu-V7w3c
Message-ID: <CALCETrUK3=i1cpdDyUFYNoP4te=uqGnWbjEVrGT3hn6P09tpOQ@mail.gmail.com>
Subject: Re: CLONE_CLEAR_NNP (Re: [PATCH v2 1/4] userns: introduce capability
 bounding set for user namespaces)
To: Kees Cook <kees@kernel.org>
Cc: Christian Brauner <brauner@kernel.org>, Andy Lutomirski <luto@kernel.org>, selinux@vger.kernel.org, 
	apparmor@lists.ubuntu.com, "Hallgrimur H. Gunnarsson" <halg@google.com>, 
	Serge Hallyn <sergeh@kernel.org>, Paul Moore <paul@paul-moore.com>, 
	James Morris <jmorris@namei.org>, David Howells <dhowells@redhat.com>, 
	Jarkko Sakkinen <jarkko@kernel.org>, Jonathan Corbet <corbet@lwn.net>, 
	Shuah Khan <skhan@linuxfoundation.org>, Randy Dunlap <rdunlap@infradead.org>, 
	=?UTF-8?B?TWlja2HDq2wgU2FsYcO8bg==?= <mic@digikod.net>, 
	Jonathan Calmels <jcalmels@3xx0.net>, Jann Horn <jannh@google.com>, 
	=?UTF-8?Q?G=C3=BCnther_Noack?= <gnoack@google.com>, 
	Singh KP <kpsingh@kernel.org>, Casey Schaufler <casey@schaufler-ca.com>, 
	Linux FS Devel <linux-fsdevel@vger.kernel.org>, 
	LSM List <linux-security-module@vger.kernel.org>, 
	Linux API <linux-api@vger.kernel.org>, containers@lists.linux.dev, 
	keyrings@vger.kernel.org, 
	"open list:DOCUMENTATION" <linux-doc@vger.kernel.org>, linux-kselftest@vger.kernel.org, 
	LKML <linux-kernel@vger.kernel.org>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Fri, Dec 18, 2026 at 10:58=E2=80=AFAM Kees Cook <kees@kernel.org> wrote:
>
> I think you're right about the hooks. NNP needs them because an LSM polic=
y
> may rely on it, but nobody can rely on a new flag that's documented to
> go away with the next user namespace.
>
> I'd want two things from it:
>
> - A name and a prctl() of its own, so that nobody takes it for NNP by
>   mistake. PR_GET_NO_NEW_PRIVS and "NoNewPrivs:" in /proc/$pid/status
>   would keep reporting only NNP.
> - It doesn't count where we ask for NNP today, as in seccomp, Landlock,
>   and io_uring.

I think this latter one may almost completely defeat the purpose.

I thought about all this yesterday and overnight, and here's a sort of
philosophical answer in the form of a counterfactual scenario:

Suppose we we back in time (or had enormous staffing or, um, enormous
LLM resources) and we designed a spiritually Linux-like system from
scratch.  And we wanted to get the security model right, remembering
all the lessons from the last few decades.  I bet we would settle on
something where exec (or spawn) just starts a process and does nothing
that that a process couldn't do itself.  The evolution of a task's
permissions would be strictly downwards except to the extent that
another service actually hands it a capability.

IOW the result would look like L4 or Fuscia or even Windows :)

And any task would be able to ptrace its children or seccomp them or
run them with full syscall interception freely with no interaction
with the system's security policy at all.  (Okay, if we went back in
time, the debugging API would not even slightly resemble ptrace.)

And the system would have /dev/kvm or something like it, and it could
run a whole little bubble that runs actual Linux, because we brought
all of Linux and Github etc through our time machine, and doing this
is useful.  And, inside the bubble, no_new_privs starts out as zero
(because that's how Linux works), and ptrace has all of its warts,
etc.

And it would be really useful to run non-VM containers, even
containers that work *exactly* like today's Linux, because, again,
there are terabytes of useful software that want this.  And the outer
system is enlightened and even formally proven correctly implemented,
so completely unprivileged outer tasks can run a little bubble inside.
(Unless their parent turned this off via seccomp or whatever.)

And here we have a choice to make.  In the outer system, we would have
a fully strict rule that there is no such thing as privilege elevation
on exec.  (It wouldn't be controllable -- this hypothetical outer
system would simply not *have* file caps or setuid bits or even LSM
labels that are consulted on exec for any purpose than asking for
permission to read/exec the file in the first place.)  But: to the
extent that the outer kernel views the inner tasks as tasks at all,
and to the extent that the outer kernel implements exec for the inner
tasks, what does the kernel do when an inner task calls exec on a
setuid root program?

I think the correct answer is that the outer kernel should honor that
setuid root within the scope of the little bubble it's in.  And that's
what my patches try to do.  Modulo the obnoxious LSM interaction,
since we don't actually live in greenfield paradise.

--Andy
