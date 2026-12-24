Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.160.175
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798145102;
	b=KZwF0oOjSefAyeoB8+PQjlD3yA9wIHG7vRZLJPWSQHuAu2/DgsrY3gwyGgnnVnMoS9RP
	 wyG8AmdvsEFn4A1+y1J4ndxsV1wnT/HX6ZlvX7JNBfDMbEwdIeGs0o2ngpwwkDPB398hc
	 CQebxSJPOF+QF4hCYQE5qrMxaHYPpjTae9+WNl5VHB0Gc3bgOWkbby/5mK5iL3mxCD2VC
	 +To9HCBlr3fTz3WJSog53O+1FKUuyj9c8+69YnqnEuLDdAK1cUT7sf1w0GuNpFKzvde6M
	 lyY8zUv/Fq8fT4+0AoOyQHRSEyNFuDJe0VYYM1PgA8OgneghRbujSxKcMFZ63HoYs4Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798145102;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Content-Type:Content-Transfer-Encoding:From:Mime-Version:Subject:Date:
	 Message-Id:References:Cc:In-Reply-To:To:X-Mailer;
	bh=TPNhQ+NpBpZ0G7e8DPDof5kWfGRYFaK4BijLD915rv0=;
	b=HbU2KdaVMotDr0f8GvJkG/Y4nqnAuHCNWVk8KmEwGurseX4eOcjksi/d4HGVZw26vntT
	 WQSIOoismU04jlBN7X1ld9Lua39SgBvTcIAGOmK7nviQRdmgKw/2fndpc/R4sGdHult12
	 G6k5Is/F9ERV2nR4F4bk7hIxbNlJ6JMHYCaLFIZGIdaJkUqzlLExH1jI8eTQx0wAGNthi
	 RoTfp+6MqJjruavXSQV/5dkCgtVOG19rmdhhOKdcxBTtnyZNumFALxaakvH9BRg/60cUp
	 qrznspRazOSXxI77+Ndl9gl6KJyVwnP0N9VJMrlw4+rKmbz76R8yD2EStuAF+HZndLQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=amacapital.net;
	spf=pass smtp.mailfrom=amacapital.net;
	dkim=pass header.d=amacapital-net.20260707.gappssmtp.com header.i=@amacapital-net.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=J4zj7YqA;
	arc=none smtp.remote-ip=209.85.160.175
Received: from mail-qt1-f175.google.com (mail-qt1-f175.google.com [209.85.160.175])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BB948606A31F
	for <selinux@vger.kernel.org>; Thu, 24 Dec 2026 20:45:01 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BB948606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=amacapital.net
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=amacapital.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=amacapital-net.20260707.gappssmtp.com header.i=@amacapital-net.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=J4zj7YqA
Received: by mail-qt1-f175.google.com with SMTP id d75a77b69052e-56075a8ef5cso30276941cf.2
        for <selinux@vger.kernel.org>; Thu, 24 Dec 2026 12:45:01 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=amacapital-net.20260707.gappssmtp.com; s=20260707; t=1798145101; x=1798749901; darn=vger.kernel.org;
        h=to:in-reply-to:cc:references:message-id:date:subject:mime-version
         :from:content-transfer-encoding:content-type:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=TPNhQ+NpBpZ0G7e8DPDof5kWfGRYFaK4BijLD915rv0=;
        b=J4zj7YqAXhreD9ICUduwE402ViV2eM9QZl7SS3GrUISk2GAqtMSv10GNaV1zAf8y0K
         Hoe/gNQsZiOMVBI5lIxd2MhCmiG+lEa34mzpMKM/5YEWuIxiEwgfY+gEddvNcOkJejde
         L0aPbW6m7KLzPNGrWhDDOHfjyToCdC3k867+TXbOyWmIu1hvxP/6WzEacO8C4m9MlWoB
         lih+T2y1fNwZ5xCZ0hQkYhIZJXn7rbganCkg+wMavQ0SqGqTRmlSTrnGzuHDcl4tCiMi
         CF24fuu/5h0sAULzvMRreGEv81aXUHPtlIvhhPBDcbPONKxv3nasgIk9UzKyDmEdN5Bi
         GJrA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798145101; x=1798749901;
        h=to:in-reply-to:cc:references:message-id:date:subject:mime-version
         :from:content-transfer-encoding:content-type:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=TPNhQ+NpBpZ0G7e8DPDof5kWfGRYFaK4BijLD915rv0=;
        b=uZR6J378m8lvqyc1h0V0N6jKHPi6UZ943Ke924bRHzHhkV+gMpRy897FSOOZjxUkyD
         T6QOODX2KfkfATZOknNn9lx3jB28e1C2JJgOZZoNNSpoLqEDeRU7V0YiEvDMYRnISt7M
         rYpQ/afWuoqrnahgLQZ1GNSJTaJCxzF0IR6FolmV1FGDdqOh+nDieph/h4/4aAZeZDtN
         fIWu7rBYJaUIFRLYeY5zZ/oTQ7ygUgSMaxY5tI4bQFu+qYc/qZzn+qwgrQVlh1885mjd
         R8bDen8i6G2FHFGdZApE79TCxvdVbZXuXjKROfFFGLG7FCflDgsPlOMAT3zAgcISxhIO
         Cy/g==
X-Forwarded-Encrypted: i=1; AL+hErE6/Vz/FYvK6Lm/0LA720Vlc2EuqmmhULP8Rg3FPU35jot+hehJ8IvxgCti4TcnhnKNQV+x+bUb@vger.kernel.org
X-Gm-Message-State: AB4q+uEjfDAV8KDOxChE7UoUyyVhgRXV7MRuKoSdUe6IfAdBdTCu69W6
	EiA1DWriDvIIe1forlKofZdW7IMvC05T8Zvlu8necTcE1LtiTROVR3zZCP+GFJzVPZR4PE5wLLs
	/63t/kw==
X-Gm-Gg: AZFdTZfIsOS7JMnP60XV/WICgB0CEuliBRj6fZRQG4JImwGBRLU0V7K7i6Sg/xLCIjn
	Lq75vKclXlr1mhljjvdMiua3SVb7uip++6awUOCKYF6rBOtbIsDt3EB0TdLqSH7CdMCmuQvbYFC
	0a86btp00AWgxuWqWTKCnWfLTG+QFDjmc8IRiUgbszDgytEtHuI3UMNq83yP8FNTo+GiJ9q0Y6V
	Dp4BcavQYEhjfrUu44cNeNZOD2V/Ot/mP2gSWx5YWmJQOioc2pq+bthNZXwMWOLEHpvduPJXlJG
	fDaQSWgRC1j1ZwOxEXlXR9Z38hc+ifcN/QAsY6/nQjkBLyHEGxxpimZi6pwkQ0LmwV2kSn9hIEC
	m2w53Ebj1ixu4Tw9updnUGfAW0Q7k5zrzuIffx+6h6ppeHFWHznISJ4QHogtnyw/lPZGbWHDpp5
	0HC2Sum0SwZe3NvQECAZbr+B8fjznskijclAB5T9Z8SovFOYbQyDbiBRERJRePQqtarUrjW6X2o
	xOIrdAGorE/goCGiZrDUj2BR4eZAH9f6xSQvwQfgY2P6628OZWZ5SbQVEnOilPYOpTLN9sPL34S
	UzL0a646yOvRdH07r+5hYhax0r1Lg1rNZKETynyGij8rQ3ik/2k7szdcLe219d8ksqremCeJxXV
	DezbX
X-Received: by 2002:a05:622a:454:b0:55f:b356:3c6e with SMTP id d75a77b69052e-5608f4c3f75mr162572371cf.36.1798145100574;
        Thu, 24 Dec 2026 12:45:00 -0800 (PST)
Received: from smtpclient.apple ([172.58.166.196])
        by smtp.gmail.com with ESMTPSA id 6a1803df08f44-9265863599fsm32439746d6.38.2026.12.24.12.44.58
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 24 Dec 2026 12:44:58 -0800 (PST)
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
From: Andy Lutomirski <luto@amacapital.net>
X-Mailing-List: selinux@vger.kernel.org
List-Id: <selinux.vger.kernel.org>
List-Post: <mailto:selinux@vger.kernel.org>
List-Help: <mailto:selinux+help@vger.kernel.org>
List-Subscribe: <mailto:selinux+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:selinux+unsubscribe@vger.kernel.org>
List-Owner: <mailto:selinux+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0 (1.0)
Subject: Re: CLONE_CLEAR_NNP (Re: [PATCH v2 1/4] userns: introduce capability bounding set for user namespaces)
Date: Thu, 24 Dec 2026 14:44:36 -0600
Message-Id: <65693068-2855-426E-A753-792475DBB970@amacapital.net>
References: <ay0pS3yYavthp5cS@hallyn.com>
Cc: Kees Cook <kees@kernel.org>, Christian Brauner <brauner@kernel.org>,
 Andy Lutomirski <luto@kernel.org>, selinux@vger.kernel.org,
 apparmor@lists.ubuntu.com, "Hallgrimur H. Gunnarsson" <halg@google.com>,
 Serge Hallyn <sergeh@kernel.org>, Paul Moore <paul@paul-moore.com>,
 James Morris <jmorris@namei.org>, David Howells <dhowells@redhat.com>,
 Jarkko Sakkinen <jarkko@kernel.org>, Jonathan Corbet <corbet@lwn.net>,
 Shuah Khan <skhan@linuxfoundation.org>,
 Randy Dunlap <rdunlap@infradead.org>,
 =?utf-8?Q?Micka=C3=ABl_Sala=C3=BCn?= <mic@digikod.net>,
 Jonathan Calmels <jcalmels@3xx0.net>, Jann Horn <jannh@google.com>,
 =?utf-8?Q?G=C3=BCnther_Noack?= <gnoack@google.com>,
 Singh KP <kpsingh@kernel.org>, Casey Schaufler <casey@schaufler-ca.com>,
 Linux FS Devel <linux-fsdevel@vger.kernel.org>,
 LSM List <linux-security-module@vger.kernel.org>,
 Linux API <linux-api@vger.kernel.org>, containers@lists.linux.dev,
 keyrings@vger.kernel.org,
 "open list:DOCUMENTATION" <linux-doc@vger.kernel.org>,
 linux-kselftest@vger.kernel.org, LKML <linux-kernel@vger.kernel.org>
In-Reply-To: <ay0pS3yYavthp5cS@hallyn.com>
To: "Serge E. Hallyn" <serge@hallyn.com>
X-Mailer: iPhone Mail (24B156)


--Andy

> On Dec 24, 2026, at 8:16=E2=80=AFAM, Serge E. Hallyn <serge@hallyn.com> wr=
ote:
>=20
> =EF=BB=BFOn Mon, Dec 21, 2026 at 09:23:22AM -0800, Andy Lutomirski wrote:
>>> On Sun, Dec 20, 2026 at 6:07=E2=80=AFPM Serge E. Hallyn <serge@hallyn.co=
m> wrote:
>>>=20
>>> On Sat, Dec 19, 2026 at 10:46:05AM -0800, Andy Lutomirski wrote:
>>>> On Fri, Dec 18, 2026 at 10:58=E2=80=AFAM Kees Cook <kees@kernel.org> wr=
ote:
>>>>>=20
>>>>> I think you're right about the hooks. NNP needs them because an LSM po=
licy
>>>>> may rely on it, but nobody can rely on a new flag that's documented to=

>>>>> go away with the next user namespace.
>>>>>=20
>>>>> I'd want two things from it:
>>>>>=20
>>>>> - A name and a prctl() of its own, so that nobody takes it for NNP by
>>>>>  mistake. PR_GET_NO_NEW_PRIVS and "NoNewPrivs:" in /proc/$pid/status
>>>>>  would keep reporting only NNP.
>>>>> - It doesn't count where we ask for NNP today, as in seccomp, Landlock=
,
>>>>>  and io_uring.
>>>>=20
>>>> I think this latter one may almost completely defeat the purpose.
>>>>=20
>>>> I thought about all this yesterday and overnight, and here's a sort of
>>>> philosophical answer in the form of a counterfactual scenario:
>>>>=20
>>>> Suppose we we back in time (or had enormous staffing or, um, enormous
>>>> LLM resources) and we designed a spiritually Linux-like system from
>>>> scratch.  And we wanted to get the security model right, remembering
>>>> all the lessons from the last few decades.  I bet we would settle on
>>>> something where exec (or spawn) just starts a process and does nothing
>>>> that that a process couldn't do itself.  The evolution of a task's
>>>=20
>>> I haven't read this thread in enough detail, but felt I should point out=

>>> that this idea flies in the face of "type enforcement" in systems like
>>> selinux, a well thought out and studied system where the new execution
>>> domain very much is dependant on what is being executed.  Exec is in
>>> fact the main place where auto transitions happen.
>>>=20
>>> Can you be a bit more precise about what you do propose as the
>>> credential or privilege switching mechanism?  It sounds like you are
>>> suggesting that new privilege only comes in a VM or a container?  So
>>> once init launches something, it can never change privilege again?
>>=20
>> No, that's not what I'm trying to say.
>>=20
>> In my idealized model, processes/tasks would have a tree (just like in
>> most OSes including Linux).  But there would be two rules that Linux
>> does not have:
>>=20
>> 1. The ordinary spawn API never grants privilege: if task A directly
>> spawns task B, then task B cannot do anything that task A could not
>> have done.
>>=20
>> 2. The ordinary spawn API grants complete control over the child: if
>> task A directly spawns task B, then task A may fully control task B.
>>=20
>> and there would be a couple features that Linux makes somewhat
>> awkward.  First, there would be real capability passing.  Second, the
>> process tree would be less entangled with terminals and such -- it
>> should be completely non-awkward for task C to ask task I to spawn D
>> where D lives in C's terminal.  And third, I'm fine with having tasks
>> have types, labels, etc, and even a way to attest to their labels (but
>> labels need to have an appropriately transitive definition here: a
>> task should not be able to arbitrarily label its children).
>>=20
>> In this model, no_new_privs is basically implicit.
>>=20
>> But I think that TE works even better than it does in Linux.  It just
>> feels a little different.  Let's suppose that we want to use TE to
>> make some rules: let's make it so that /home/user/.ssh can only be
>> accessed by ssh, sshd and ssh-agent.  We can make up labels for sshd,
>> ssh and ssh-agent.  sshd gets its label from systemd.  But ssh is
>> tricky.
>>=20
>> In Linux, if I'm in bash and I do:
>>=20
>> $ ssh host
>>=20
>> then, with SELinux running, a transition rule gets evaluated
>> implicitly as part of the execve() call and, if no_new_privs is not
>> set, then ssh gets labeled ssh_t:user. [0]
>>=20
>> In my hypothetical system, that doesn't work at all.  If bash is
>> labeled user:user/bash, then at best ssh can get labeled
>> user:user/bash/ssh, and user:user/bash/ssh can only do things that
>> user:user/bash can do, which had better not include accessing
>> /home/user/.ssh.
>>=20
>> So instead bash doesn't directly spawn ssh.  Bash observes that the
>> user wants to run ssh and calls out to the user's service manager,
>> which is part of the user's TCB.  So bash says:
>>=20
>> "Hey user:user/tcb, I'm user:user/bash.  Please run ssh host in my
>> terminal.  Here's the capability to launch into my terminal."
>>=20
>> the service manager runs its AAA code and decides that this is okay.
>> It spawns ssh into the terminal with label user:user/tcb/ssh.  And the
>> MAC policy grants the appopriate access.
>>=20
>> sshd, in contrast, can probably get its label directly as
>> systemd/service:sshd or something.
>>=20
>> Notably, bash is free to set seccomp and io_uring task restrictions,
>> but those restrictions are not inherited by ssh, because ssh is not
>> actually bash's direct child.
>>=20
>>=20
>> Now we run a Linux container.  Per #2 above, it's completely fine for
>> a task (whatever unprivileged program decided to run the container) to
>> start the container tasks under completely different rules, so long as
>> the container itself can't do anything that the parent can't do.  If
>> that means that no_new_privs=3D0 inside the container, that's fine --
>> nothing in the container will ever gain a privilege that the parent
>> didn't have unless the container convinces an outside service to grant
>> a privilege.  (And the container can't even *talk to* outside services
>> without permission from the manager.)
>>=20
>>=20
>>=20
>> [0] I'm pretending that ssh_t:user is the label for this particular
>> user's ssh client.  I imagine that selinux can do this, possibly with
>> extreme awkwardness.  I try to never write selinux policies.
>>=20
>>>=20
>>> There's a strong push right now to use large centralized network
>>> services to hand out credentials and resources (like user namespace
>>> ranges) and ban setuid (or filecap) executables entirely.  I've also
>>> previously submitted p9auth patches, but centralized services have
>>> their downsides (for instance challenge in providing separation that
>>> TE provides) and completely lose their advantage when they become
>>> large, complicated, consolidated, and frequently updated.  So I'm
>>> curious what you're envisioning.
>>=20
>> Did the above answer the question?
>=20
> Yes, thank you.
>=20
> The "task A asks task C to start task D in A's terminal" is scary
> given that A may be able to greatly control D through the terminal,
> but I'm sure that's solvable.
>=20
>> (FWIW, I really really dislike selinux, primarily because it does not
>> work the way
>>=20
>>=20
>> In any case, I'm not actually advocating that Linux fully implement my
>> dream, although I think it would be nice.  But I am trying to argue
>> that no_new_privs=3D1 is a bit like my dream, and this sort of
>> interpretation of no_new_privs=3D1 is fully compatible with running a
>> container that has no_new_privs=3D0 inside.  And Linux could spell that
>> CLONE_CLEAR_NNP | CLONE_NEWUSER.
>=20
> I'm not a big NNP user, but I'd have two comments,
>=20
> 1. If you do CLONE_CLEAR_NNP | CLONE_NEWUSER, then you should not be
>   allowed to map uid 0 into the container, right?

Do we need a special rule here?  If you=E2=80=99re already uid 0 or CAP_SETU=
ID, you can map outer 0.  If you=E2=80=99re uid 1000, you can call it 0 insi=
de, but it=E2=80=99s still uid 1000 to the outside world.

If you have NNP set outside, you can=E2=80=99t run newuidmap directly, but y=
ou are welcome to ask another service to do it for you, and that service nee=
d to have its own policy.

> 2. If people use NNP with the expectation that it prevent exercising
>   less-trusted kernel code, then I guess this would not be ok unless
>   the new user namespace continues to have no capabilities.  If that's
>   not the case, then that's no problem.

I don=E2=80=99t think anything changes here. NNP has never prevented anyone f=
rom acquiring a capability inside a userns they create.  This isn=E2=80=99t e=
levation-on-exec; it=E2=80=99s just the built-in behavior of CLONE_NEWUSER a=
nd of ns_capable.  If you know of a juice kernel bug in iptables, you can ex=
ploit it from an unprivileged context using just clone or unshare and socket=
 without calling execve at all.

(We should really consider a way to tell the init-ns module loader user code=
 when a request originates from a cgroup and/or userns so that the loader ca=
n choose to deny it.)

There=E2=80=99s a whole extra thread with ideas like =E2=80=9Cepriv=E2=80=9D=
 and =E2=80=9Ccap_userns=E2=80=9D to improve this situation (in respect to A=
PI, not specifically modules), but I think it=E2=80=99s largely orthogonal.=
