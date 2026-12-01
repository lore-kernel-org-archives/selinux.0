Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796164727;
	b=0P0c1Md2+P8DCnYqwV3LeBYdYVKhTF6PA+PNqnM3C1BDhQCFFny4kLx0kZIJdXN3IpRE
	 6kIwKiavqqOw9tRHfKptSGMG0nu2aj2KMDkkaOwXpaiTikfNkzzpUaD5ntSyqpG+M6ifa
	 Lut1Va88SrsyMXCDOvK2Bwb+tatB5SDRGi+c1Ag/qYVBS8nXNS2mk4YPnbcQBEumrXRuO
	 hNTlGXmtiv9dfMGNVRWHvUcHXLwu0ScriTo8NeUMEYc70B8PmBVpJbIUDPk0KEGPro8b4
	 329024qPPIr1H2y+jBh5s4fEcglbFUiZ9JMC43RPRTPV8VbwGKTrvAc8oD3KvwViqSw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796164727;
	h=Received:DKIM-Signature:Received:X-Gm-Message-State:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:
	 X-Gmail-Original-Message-ID:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type:Content-Transfer-Encoding;
	bh=XmvmCn29jZ6ZlufnTzFCjEK0kWph4oINBxdLdl0eijs=;
	b=ORygIfzdBF3NSwtLxsrowTjpGjQUX2vhL2GQT6qYjFUYLdkKO66SUiLl9GfdYW+JIqi2
	 1Nu+N3owJDVj60l0vDnzu+hf7qjEDx8NY0oB6Kr9xXhkU6Pj/Lg653aGhYXJqG0b4SpKU
	 7QY36hOlgD+7aYIGGfcq1t9GaxV/AP7Hcc2IYhirjY2SSvyu1F98bmL5a5ifUQK0ODG/2
	 QAgK3fR7qvDJybiKb7yuLVIHl0LLs1UBu7ytOsf9mU7ZPDoVw969zYqf8xLgZt2y7ZCan
	 +SqOnwCQ6hzqxvsfk/ZtIgIS+hmEf3l8ZPuV2p7fGy2IQCwvPhGViQng1b+keudPWcQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=gYgv6crv;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9A120606A330
	for <selinux@vger.kernel.org>; Tue,  1 Dec 2026 22:38:47 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=gYgv6crv
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 756E31F000C1
	for <selinux@vger.kernel.org>; Tue,  1 Dec 2026 22:38:47 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796164727;
	bh=XmvmCn29jZ6ZlufnTzFCjEK0kWph4oINBxdLdl0eijs=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc;
	b=gYgv6crvY8K2zNzbnRk6e9g11Bk45vdRG0Q5UtvVfe9XO8PCpIAR+GdGytRwc/k7a
	 BpeFnZYa7Cn1MZVuQ5UO9T93nW7EcOPiDG7k9FQnwCN1KD+tmZb/Uz/ljwFmcHluq5
	 SFDAL6ABR7Q91MuLbm/gyodWfKRJj6px4dMPSdyrJpRC7MkfW3snY/yOomW1m+85Sl
	 XGPSjeJ8B7ULatltypff9ky3zUDgb8bOs4rdKBNCUNlO81X7zik7FrtSwcxIKAh1cI
	 2e095vbUFKBvQJbnV0p99RS0O0qhpaQF3E+Y/G5c8zVbm3IlcgjB0qgITqz6Rj4xZb
	 5P+a6K3UxFNHA==
Received: by mail-lf1-f50.google.com with SMTP id 2adb3069b0e04-5c0a520df2eso11935704e87.0
        for <selinux@vger.kernel.org>; Tue, 01 Dec 2026 14:38:47 -0800 (PST)
X-Gm-Message-State: APuU4Z9XIuNR0f07toKFhgJ0NoR/Z0IUj3cXRFRDlBXrFblFmRM1Mu0X
	xeeYxvZUMWDVZ1LoeSxwLLEriw8nlIMwLe2Qzcs8ar+PEdsDXL4Mq7mb71joYcn539O+oE7Cz8n
	lMaE+BtFY2HQi6lSvJPiy9UuxDBgQBRopgmMfoFfa
X-Received: by 2002:a05:6512:1382:b0:5c3:2517:e864 with SMTP id
 2adb3069b0e04-5c32517e8acmr6861984e87.53.1796164725412; Tue, 01 Dec 2026
 14:38:45 -0800 (PST)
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
 <20261201-raufen-belieben-seegurke-8f2da01d79b0@brauner> <CALCETrUM=gdZBmVkx0T0Vf+hLmqkgPDbUTnLW17dEaiK5DhMdA@mail.gmail.com>
In-Reply-To: <CALCETrUM=gdZBmVkx0T0Vf+hLmqkgPDbUTnLW17dEaiK5DhMdA@mail.gmail.com>
From: Andy Lutomirski <luto@kernel.org>
Date: Tue, 1 Dec 2026 14:38:33 -0800
X-Gmail-Original-Message-ID: <CALCETrWV++G_o_NaThrMM7e4AQ4cduBC3bRuiCHpm3MgReW1Wg@mail.gmail.com>
X-Gm-Features: Aa3M54rh0EyDI5rRcLo3Do1DkoveEXMNPnvQK9Tvg03bT0M2-IkVqmUpjvfHD9w
Message-ID: <CALCETrWV++G_o_NaThrMM7e4AQ4cduBC3bRuiCHpm3MgReW1Wg@mail.gmail.com>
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

On Tue, Dec 1, 2026 at 2:17=E2=80=AFPM Andy Lutomirski <luto@amacapital.net=
> wrote:
>
> On Tue, Dec 1, 2026 at 3:52=E2=80=AFAM Christian Brauner <brauner@kernel.=
org> wrote:
> >
> > On Mon, Nov 30, 2026 at 11:31:23AM -0800, Andy Lutomirski wrote:
> > > We add a new LSM hook clear_nnp.  The logic that one may only use it
> > > when unsharing userns goes outside LSM (because there is nothing in
> > > the hook that indicates that userns is being unshared, so it can't go
> > > in commoncap).  Apparmor implements it by only allowing unconfined
> > > tasks to do it (and apparmor devs are welcome to change this policy i=
f
> > > it becomes useful).  selinux adds an actual new policy
> > > PROCESS2__CLEAR_NNP.
> >
> > Sounds decent. It's fine to add the hooks later.
> > Send that soon if you can. That doesn't need to hold up the other stuff=
.
>
> It's sitting here, with apparmor and selinux hooks and a test case
> (AI-written) that passes:
>
> https://github.com/amluto/linux/tree/clone_nnp
>
> (The code is drafted partially by AI and substantially cleaned up by me.)
>
> I'll send it out later today or tomorrow, but you're welcome to
> comment even before I manage to send it.

Reviewing my own code, there's an interesting interaction with
autokill and pidns killing.

Today, a non-nnp task can create a userns and pidns, then execute a
setuid program inside them (as pid !=3D 1), then kill pid1, thus
SIGKILLing the setuid problem.

And we have this:

        if (clone_flags & CLONE_PIDFD_AUTOKILL) {
                if (!(clone_flags & CLONE_PIDFD))
                        return ERR_PTR(-EINVAL);
                if (!(clone_flags & CLONE_AUTOREAP))
                        return ERR_PTR(-EINVAL);
                if (clone_flags & CLONE_THREAD)
                        return ERR_PTR(-EINVAL);
                /*
                 * Without CLONE_NNP the child could escalate privileges
                 * after being spawned, so require CAP_SYS_ADMIN.
                 * With CLONE_NNP the child can't gain new privileges,
                 * so allow unprivileged usage.
                 */
                if (!(clone_flags & CLONE_NNP) &&
                    !ns_capable(current_user_ns(), CAP_SYS_ADMIN))
                        return ERR_PTR(-EPERM);
        }

My patch allows CLONE_CLEAR_NNP in both clone3 and unshare, which
means it allows the check at the end to be bypassed: one can
clone3(..., CLONE_NNP | CLONE_PIDFD_AUTOKILL) and then
unshare(CLONE_NEWUSER | CLONE_CLEAR_NNP).  And then one can (in the
new namespace) elevate privileges and send SIGKILL the elevated task.

I'm thinking that this isn't a problem (except with LSMs, and I have
that covered).  So I actually suggest relaxing the rule so that
CLONE_PIDFD_AUTOKILL | CLONE_NEWUSER | CLONE_CLEAR_NNP is also
allowed, mostly for consistency.  (I'm less comfortable with it
without the CLONE_CLEAR_NNP part because that would bypass LSMs, at
least the way I've structured it.)

What do you think?
