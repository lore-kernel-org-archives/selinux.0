Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.214.182
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798648040;
	b=H4ZnLOw1NTO8ukosMTdIOFF25DNz/hX5XZUIYO5hMfEsdYcaDM7YVnzS+X9bFh9G089Q
	 zusVA0qX3o9jQ4UOAfGQeQdUJR2J9Am+0Bc1tYwpoOqrIqQf+6e69cO6/vmt77esTGoQq
	 /hHpUhoHU7W4idyxnyxS2pJzyAFA19FMNZpwYjRIzmanE0Z2z/rbKr0r6CPXkAb2fZEj6
	 ay1bBB/w68i9V27vbLKvjsytPMhjg9V4LkXH7fjPLSKOFqSsC3CWVYNk2YvgqcYTHewrD
	 0vVJMj7vJ11wDqa46mKHumFVqcCWXCGO3xopkb9H3kJho8Ng2DOUB8irQl7qPK8F+jA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798648040;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=K74/Pntmduho8JZH4WUW2QlZYEnj3Nn+GWuBiuySo1o=;
	b=piD8LKN0ZPOsZyssovKsMuK8Z/VWjhZKNdGdfdAINmOcvVRyVVxr9vm3znEAZk7LRNWY
	 n8rlbo0S/Q8r0peRGo8KXNRaKXRAgP6i9yYRVF8HXAtTKHEG3MPQ0Qmynrag3I2e+ptt5
	 D7MFrUW4ggQu1UEZ1XMNoIogdagCjp3xf/W2bL/Loh+CkvJzyExohHkWOehm/BboL7wmq
	 QMQfEHtYazu3pgDlno7+xZC/BEtBC0Rr/MTNOeazaFyMixeB8twKfJcM/44VGYYxM2lwq
	 x9Zx7QagZdiVjLxYd6UV3F7KOIz0ElopkufgB6ERgGkYwU7ha18HZyrycEMpKmPmrqA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=paul-moore.com;
	spf=pass smtp.mailfrom=paul-moore.com;
	dkim=pass header.d=paul-moore.com header.i=@paul-moore.com header.a=rsa-sha256 header.s=google header.b=Wckm9a+7;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.214.182
Received: from mail-pl1-f182.google.com (mail-pl1-f182.google.com [209.85.214.182])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 50F8D606A684
	for <selinux@vger.kernel.org>; Wed, 30 Dec 2026 16:27:20 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 50F8D606A684
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=paul-moore.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=paul-moore.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=paul-moore.com header.i=@paul-moore.com header.a=rsa-sha256 header.s=google header.b=Wckm9a+7
Received: by mail-pl1-f182.google.com with SMTP id d9443c01a7336-2f743644693so41408795ad.3
        for <selinux@vger.kernel.org>; Wed, 30 Dec 2026 08:27:20 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798648040; cv=none;
        d=google.com; s=arc-20260327;
        b=G2mEx6DCvnWl7nlnwCcvNW8N6TG37/7Hnlr/jmphsqpcFMh+iBf0Jtn6dr+hFLohs0
         1jRbwVKdOxfo8Xj0ap6oDTlG32UT9iiBe3eRGjHSS2A4h0AoOK4U1XtXgvlvjPUqDSB1
         x5IajH9MM5gXEU/DCs9/GjOWGwRhCUGbJ1YuP2T1wKCosrzA4n5N/GS0OgihELqGy60+
         rGAW6RpxrB8S7M3wJN4WgU5ewMVs+oe6IhKf5gTZJJDOvdpuk+xiDj4Qzi8WVeP1sOZO
         t1wcXCpLGbR1GSXoH/kd+5nY32egSMVbmLW8ec4QrvCTzoWB5nOvgv69xjbgTXu8UaGs
         Pfvg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=K74/Pntmduho8JZH4WUW2QlZYEnj3Nn+GWuBiuySo1o=;
        fh=3qbdpCKrkaxRB8BFjfylNULIAfMMzaIsKyXw+5WLjPc=;
        b=dpqqfieeb+nXBJhic7xc5As4mJJfMUjxe6PJWTrbGEDM2BBW1f6YBMWwnRYLY7QB7n
         X1WxMMkvIx9CXK6wUxkDVSCTHAEnCY4S8m5y0OpMSQOTY5rH3hEuf4n02pOtVo90gk+/
         /hB330BvB66ICwzpy7bc7b4IajEcFXRzUFMbZWNwyNzhrmoSPwQ4datxIbdvGTI9eAeC
         MA3MNewhk8u5OdpOQITlcfedi0omkI+YKdWJHLAKf1ChMgAeDEx8lKJlSrLknnyfdlRD
         GNixCDFf70PCSLIgSvdrJZLDV8cwQVukEVRN8gp9QX4WXxVj+RaHUiONO8Ti7GGSIoY0
         Q8wQ==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=paul-moore.com; s=google; t=1798648040; x=1799252840; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=K74/Pntmduho8JZH4WUW2QlZYEnj3Nn+GWuBiuySo1o=;
        b=Wckm9a+7OyTfHmPk24Ty7dTRZ80lHTlG2N+M5xI67AOGeU1F4goW/ubupdz0l01FwJ
         E/m1mLunbKm113F9mw70iG6oHXWPwpy8ze6yg5jpPCaeEepDDypJIcY7SS/NpLeF9PWr
         ScNKrTDUepePWu5KiXYW/JSxlscW6CfsxdmFKy2zdeeH67y4x2lPUQMZ5X7e8PnJ/bej
         4E6GQjPf9qD8HXnoA5n9uLKohi1sH9Gc/zjtqr6q/2sV32/ionO4SeDbafHHQxkJ1b2z
         dWZlO+yMkx7AHGLS2GA2DxGJRMJgl5mC8M7PUX8EEavx7c549Pc4nio0IU7lE6YY9V8Z
         kc0Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798648040; x=1799252840;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=K74/Pntmduho8JZH4WUW2QlZYEnj3Nn+GWuBiuySo1o=;
        b=Nwz9dCvxDmUL21AswN3rXOTyG7iU1otxYw+VkiUiNAjmlX8OCDss3eDb9chtbFHA0e
         lvpRtXwqNQISJWm6RxQkybbiQ3ja5MrHoJJ0km5DInBmWyiduscpJrsfMEzKkrvv3LzK
         m81PFkjEWLl80PFSHsrSdL1srznCiqd+9oUR8fmmHCtGD7W/IxAgWmAO6RY+xafWmapb
         EtoQUHnFOYQSoVYqDLpVCMRm1Yo6/q8kbseinJ4mbMmmqnzysShYVApsSilEnhK9kOhZ
         azvhlxjZLBH8N6refkxTNXGKW8HOsCdO7Z8bHnQLwoTmS9cCK3G/YvJyUsyT66X+ITVM
         YX6w==
X-Forwarded-Encrypted: i=1; AL+hErHWtf1AtceFGf6vK6I4GHVo2A8YPY/pEiCYjUIqjKbwQY9y/nt7nLG02i6tEe4u5fyzg3sBGSHh@vger.kernel.org
X-Gm-Message-State: AB4q+uFysuLKdB/4VhYLua7h2K0/KoIIXAz5FJFPGJIgI6/3RRmSrgDm
	BqSGjWNWOWtTxLitqNpOw6w9Lj+Es+qoA/FaUm2PjGUFcSfwC+krCmTgRABxq1sh91SCMOAzK9D
	a5V8ShqYWm+r4gdmr1gTsF4WpyR+VeQ/7nlnxfqSn
X-Gm-Gg: AZFdTZcjoAft0Ivr69P279esk+luUYskjfPW/zOsYMNYemvHBvRJEr489JZ9J2ZpMdg
	tTLEptKaShM3lEVvFrxjp6mgr2q1D6Axj2q8jUoeR8jCruLd30nCbMRuMMxvkp/0nDwd4GftI3n
	nFplGuNua5yXqWLExC7t0pIedLt7GbKg9ZW5OzBsN4H94sac4xodGC0FP0Nt0ft5a9+WYQAenaB
	8BgsrveEpLeeKAfTDGd0JIbui20yu0io76JadneQtoAgN8fApF5ucJjMEQuStjZFJLxzHwHBQmy
	Uwe1lf2iyhtcpu5W5gLHom+n/xRCOcYovYrjOf8Die/2cZ34EFX5AnREFc68DfNhxT3DcBzQdV2
	pjcAXZZ1HLHSrt16NUKsLrh4FoKGNSkW4dZXPN8b8iIC81Bigxwid1DT10F6H13Ngh5DWfpDxnS
	e4m5WNWcm9/0802nbVbmFe6sZ57O1nlR9H1ZA7w/xThijWeqLctg==
X-Received: by 2002:a17:90b:5606:b0:3bc:1581:1bb5 with SMTP id
 98e67ed59e1d1-3bc15811df6mr15802720a91.65.1798648039383; Wed, 30 Dec 2026
 08:27:19 -0800 (PST)
X-Mailing-List: selinux@vger.kernel.org
List-Id: <selinux.vger.kernel.org>
List-Post: <mailto:selinux@vger.kernel.org>
List-Help: <mailto:selinux+help@vger.kernel.org>
List-Subscribe: <mailto:selinux+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:selinux+unsubscribe@vger.kernel.org>
List-Owner: <mailto:selinux+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261230130025.11225-1-danishkhateeb03@gmail.com>
In-Reply-To: <20261230130025.11225-1-danishkhateeb03@gmail.com>
From: Paul Moore <paul@paul-moore.com>
Date: Wed, 30 Dec 2026 11:27:06 -0500
X-Gm-Features: Aa3M54rzIp6knKYFRN3y5fIydQ_hh8005yCnkUNj0QzduPqTVJbu-L_UGqxA5-8
Message-ID: <CAHC9VhRq0Q3xXzY0ov+d4tZf=PBkR25rGPNJMF=DzraPWec0Ow@mail.gmail.com>
Subject: Re: [PATCH v2 1/2] selinux: don't check setfcap when creating a
 nested user namespace
To: Danish Khateeb <danishkhateeb03@gmail.com>
Cc: Stephen Smalley <stephen.smalley.work@gmail.com>, 
	John Johansen <john.johansen@canonical.com>, Georgia Garcia <georgia.garcia@canonical.com>, 
	=?UTF-8?B?T25kcmVqIE1vc27DocSNZWs=?= <omosnacek@gmail.com>, 
	=?UTF-8?B?TWlja2HDq2wgU2FsYcO8bg==?= <mic@digikod.net>, 
	Christian Brauner <brauner@kernel.org>, Serge Hallyn <serge@hallyn.com>, 
	Bradley Morgan <bradley.morgan@linux.dev>, "Dr. David Alan Gilbert" <linux@treblig.org>, 
	Adam Williamson <adamwill@fedoraproject.org>, selinux@vger.kernel.org, 
	apparmor@lists.ubuntu.com, linux-security-module@vger.kernel.org, 
	regressions@lists.linux.dev, linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Wed, Dec 30, 2026 at 8:00=E2=80=AFAM Danish Khateeb
<danishkhateeb03@gmail.com> wrote:
>
> Since commit 2397c70f7645 ("userns: Let LSMs deny the CAP_SETFCAP
> snapshot for mapping uid 0"), creating a user namespace asks the LSMs for
> CAP_SETFCAP, and if they deny it, the namespace can't map uid 0.

Looking at this quickly I don't really like the special casing with
CAP_OPT_USERNS_CREATE in the SELinux code.  (Re)reading commit
2397c70f7645 and the motivation in the description, I think the best
option now is to revert 2397c70f7645 and find a different way to
handle this.

> Existing policies never had to allow that.  In Fedora, xdm_t can create
> user namespaces and has cap_userns { sys_admin }, but not setfcap, so
> bubblewrap fails there:
>
>   bwrap: setting up uid map: Operation not permitted
>
> "bwrap --dev" maps the user to uid 0 in one namespace, and then maps that
> uid 0 back to the user in a second one.  It has all capabilities in the
> first one, so this used to work.  GTK loads images in such a sandbox, so
> lightdm-gtk-greeter aborts and there is no login screen.  The check isn't
> audited, so nothing is logged either.
>
> Only skip it if the parent isn't the initial user namespace, so that root
> without setfcap still can't map uid 0.
>
> Fixes: 2397c70f7645 ("userns: Let LSMs deny the CAP_SETFCAP snapshot for =
mapping uid 0")
> Reported-by: "Dr. David Alan Gilbert" <linux@treblig.org>
> Closes: https://lore.kernel.org/all/ayr3aPtaYJyujvp4@gallifrey/
> Signed-off-by: Danish Khateeb <danishkhateeb03@gmail.com>
> ---
>
> Notes:
>     v2:
>     - Only skip the check if the parent isn't init_user_ns. With v1, root=
 in a
>       domain without setfcap could map uid 0 again, like before 2397c70f7=
645.
>       Found by Sashiko.
>     - I didn't add the Reviewed-by tags for v1, because the check has cha=
nged.
>
>     v1: https://lore.kernel.org/all/20261225024254.88465-1-danishkhateeb0=
3@gmail.com/
>
>     Serge: I kept CAP_OPT_USERNS_CREATE, because SELinux needs it to tell=
 this
>     check from a normal CAP_SETFCAP one. If you'd rather do it another wa=
y, I
>     can change it.
>
>     Reverting 2397c70f7645 would fix this too, but then a task that Landl=
ock
>     denies CAP_SETFCAP (new in 7.5) could still map uid 0. With this seri=
es
>     that is still refused.
>
>     2397c70f7645 is marked for stable. If it gets backported, it needs th=
is
>     series and 8db7265b44a2, which adds CAP_OPT_USERNS_CREATE.
>
>     Tested in a VM with Fedora 45 (selinux-policy 45.23-1, enforcing) and
>     a79543c10b20, with KASAN and lockdep:
>
>                                       before    v1      v2
>       lightdm login screen            missing   shown   shown
>       in xdm_t, as user lightdm:
>         bwrap --unshare-all --dev     EPERM     ok      ok
>         unshare -r unshare -r         EPERM     ok      ok
>       in xdm_t, as root:
>         unshare -r                    EPERM     ok      EPERM
>
>     The namespaces setfcap_test selftest passes, and the results of Landl=
ock's
>     cap_test are the same before and after.
>
>     An LLM was used to help with this patch.
>
>  security/selinux/hooks.c | 4 ++++
>  1 file changed, 4 insertions(+)
>
> diff --git a/security/selinux/hooks.c b/security/selinux/hooks.c
> index 54bec0ff7680..1b105d705fbc 100644
> --- a/security/selinux/hooks.c
> +++ b/security/selinux/hooks.c
> @@ -2261,6 +2261,10 @@ static int selinux_capset(struct cred *new, const =
struct cred *old,
>  static int selinux_capable(const struct cred *cred, struct user_namespac=
e *ns,
>                            int cap, unsigned int opts)
>  {
> +       /* Policies that allow creating user namespaces may lack setfcap.=
 */
> +       if ((opts & CAP_OPT_USERNS_CREATE) && ns !=3D &init_user_ns)
> +               return 0;
> +
>         return cred_has_capability(cred, cap, opts, ns =3D=3D &init_user_=
ns);
>  }

--=20
paul-moore.com
