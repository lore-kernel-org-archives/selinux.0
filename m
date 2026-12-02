Authentication-Results: smtp.subspace.kernel.org; arc=fail smtp.remote-ip=209.85.216.44
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=fail;
	t=1796170158;
	b=GV/NhajZbSrsBmXWzSsdFhxL5tRbMMRero9m4Yt/PuRB76hRmAt7REBS8A4SPjieXiDm
	 IDZ8VbzLttxYBTzCoDEciOXPiaxhCVf1ZcVLd7yl32+y0vaaenbEYHwyDXyWinKxUBwIJ
	 VZbvjLVjCD4XlUBfTS/nGQzXsScvEgx+qZdPKvirfxT0y3XzUYybjlrlPK0Ss3d+YWPyE
	 np7QKxGsmONhOZ6/b/lIdY/MJV7438QJsgFT+s9771aS4zURJWVqmftchJD4FqbJY48fz
	 NDX0btZ5c958CAL+0JrqJX+gRXdUI+YYdoy2UyrWfWddWCDHM68flW5fTgXHXHe0NHg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796170158;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=tYlmG2KVRLZA32xZtGQKeGgYxS5YCGPaEhVANvV+u6o=;
	b=Y1keNag99fZpVg4cRSk0mXCSCNBU4967Xl0nN76P3Pn8c+LReyZc4tlKtklilT8qOzEY
	 8kKfl6l7Vl2egCG57jpiXHsbwI1JEL0OTwPeLh6p+zboCV0z6mOB6XgzQj96J8HtuihTL
	 dXvphUvQkJX4m4MyXb6pGWgfUxLRj/BzmuD8tjqzNvNL3J1G32c7cybg1uOl8Gm5bBdYh
	 FYlTGJZHIxjg0MIZS8x4t712GLPXXTDb+ConnEMXwLNKNUaBapPnzg8yP6aaqgIPcSZxV
	 C+bgpCvdlNlW7MV/bNjtHU/jQYsuj2Qgq9wozghILLXxX9Z7+HEl26n6/17TBZVwKLA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=paul-moore.com;
	spf=pass smtp.mailfrom=paul-moore.com;
	dkim=pass header.d=paul-moore.com header.i=@paul-moore.com header.a=rsa-sha256 header.s=google header.b=APMG7U5t;
	arc=fail smtp.remote-ip=209.85.216.44
Received: from mail-pj1-f44.google.com (mail-pj1-f44.google.com [209.85.216.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 82488606A322
	for <selinux@vger.kernel.org>; Wed,  2 Dec 2026 00:09:17 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 82488606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=paul-moore.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=paul-moore.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=paul-moore.com header.i=@paul-moore.com header.a=rsa-sha256 header.s=google header.b=APMG7U5t
Received: by mail-pj1-f44.google.com with SMTP id 98e67ed59e1d1-3b520f1604fso2684724a91.2
        for <selinux@vger.kernel.org>; Tue, 01 Dec 2026 16:09:17 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796170157; cv=none;
        d=google.com; s=arc-20260327;
        b=pJ66eHhIx5G4ibw5ksDUe6pprNMI1yTYy7AX2QmPdwz1iHeFsLPVS3DEAkcSc8jS/z
         0cD9Z5y/GFxnw7oENjhj4B4ylM9fTVH2Sx4ob3rjYDqHGeazKmegUylePFuy2pf0ZxEo
         1WRDFxAJ77yALJ5m9BSZqak00rgdEQRtn5KcK2xgQpRkwqB9jvtu+reGtHadbW7M9QAF
         798P0Oj8L9dZolippIXmUW1vJhJbjHl3tZPfnoctg9opl46fgxp7kRLh0slKG3Q4Utjd
         ELrYep2o8jnOUGPdp66Hf5WHn1O00sHRhlTEOD4k+iFmaZSl3KLhm6bcQPMZJFIDrL6D
         75gQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=tYlmG2KVRLZA32xZtGQKeGgYxS5YCGPaEhVANvV+u6o=;
        fh=Wn3NY2eSTb0uSRjuPYp3GtL303xr5mwgsUi2Y007ukU=;
        b=H+KnEiJ+5azQGdrOLJ5ZvyPIHp73EuZFyD+b0lmJ+qjuLzM2qw6tgL0QDwwDH9hfCk
         /pB7b3+5ith1V4cUYUkJBKDhUXH00MVa8KF5T+UHWIi9vs8eSoRWXcvVjh/Hu+rWC18N
         XoV4gk/n6bMWlzkY/ED6PNNDWqMPodcJs8Hzlct7jrMOuSrklI3trh7ki+SzHdg0XTHK
         RcCa8PJ9fRTIlsMstIdYz94jY0UxqvPt3YJDHr8/QTH+kNZ5QkLA2b2mp3RjSI40HVxQ
         PcU1Ekm6l1/kVOMCYvXkKQA7So2V10J4w+phRmBdsO1LzG/OP7lv6fE7+6RWE46o6XVt
         K9yg==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=paul-moore.com; s=google; t=1796170157; x=1796774957; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=tYlmG2KVRLZA32xZtGQKeGgYxS5YCGPaEhVANvV+u6o=;
        b=APMG7U5ttnU1ETjmeXf5nQpYW4dhpbwXi1hqYuiR/Su1c7RqVr4cjxGUiTjvJJWSQ8
         UxlsDuHB3CwwWf0clAgHqnyx1gFgEfwCEFdbXxaieehuU9kRva+mWg9baVMLyvnr4x4q
         rCul4Z35jc9SScWtVHdAzRUjpqe4AoJDFhLet/4hNrWqYQqNQKGLXjd/gmhEpbEzJgyP
         mzCV+tofcgrlqnqIxXdTFmMVPec3mhlyqhvWBKH357CGDCp4jI0qOD90yokLVScD32Km
         WZLgOJRnP6KjBoFeVptZRm6PidfJoi8AKZFMBRKwXnpyN4MMFkurkoewYZcgZX66dEcU
         WEUw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796170157; x=1796774957;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=tYlmG2KVRLZA32xZtGQKeGgYxS5YCGPaEhVANvV+u6o=;
        b=HEDBfRCfGplyq4bNcd1ZMrkj3EU6E0LCdSz8u0t1IKXV0ERyJdCkECeBkgphtWo4QV
         dlXPgwqDyJPzhqiyY85WqefbBfpayXAo3VAIcKBpAEXcq+8aQJwhIei9kNegD6bOJ5Rb
         j4kB0PJ4DzB2qkpgF6jvdr34Dkjuw9NHnuhYiyzLUw17ysuHfO67F9mZFFc+NhbUbda1
         ZLvMg+khaahqHyJEAgUVtB69/tZOq+NEeN5k2gLSi3hCJJLR7ODUa05Rs+S7e2wUX5+z
         fQ14bRfAIm8kYFmJuLBjJfc3QPbzLqcSbCKNI+OkRwoq8Mv2IgcIs1BUT3WA3t2NXVh3
         2DNA==
X-Forwarded-Encrypted: i=1; AL+hErFup4DEOzVwU1d8TWVrmh0KHehb6LSy7jhXzF/Bv7mivCE/FXM1g0bueqUpcRBV0ygg6r2J63X+@vger.kernel.org
X-Gm-Message-State: APuU4Z/0A0WmT3T11HG22QS+TKYfsnFQi6/g+5LGhnP+oRKDz6kPWaF0
	qmvppHSLKFHDfPveHpoQVFgK/dqLFZ6RxorD4al5SkP60yPMYiF+4OGvsXMpxvNlMWOdYX/76Se
	EtHmvJYjmYIo1cMXB2NnTIDXaDuQ7yLt3R5lSDbew
X-Gm-Gg: AZFdTZfo6pYN9sTLI0zpYXSBvUldXFrh7rsexnJNZAmOhf6dGAlBwGrhvHWzLAzv6ki
	tTBDvk57SHx+DUk8LTFauMWpZEao7AzVT7KnB8LyrB0iQbnEWqiOl7ZsZHxe/MLDntXXncceXMx
	CRTgT9fNLfHSlnqaSqw10d0iRFBRHKVUtrekbFLfXUxxXzpy0hK2B1T3A6+oujICcIeqo7RiH11
	N4eGfjSiD+NlO3M0GOvYDQ2taUC1hgKaDWWwmcAHKJ19W2OVcQz5jpXC0LKDeABIDSqMg7It7q+
	S6RwM46zL2mzPJ98qwxBFA3Sls6GyZTS00zopSz+fPFEDpzAawlO7Zc3REljeXmW+H9R/hHQ4+Q
	U1gVUd4NFYydFOoKkPLReVHD5BHsHvdm9cMS0aYr3ujoT1TMMZ+MPlnoygN9u11d2D9SgwOAiaw
	boedTFwo82tyGopw==
X-Received: by 2002:a17:90b:4b85:b0:3b0:96b4:ceb7 with SMTP id
 98e67ed59e1d1-3b41c7c2384mr39523306a91.8.1796170156684; Tue, 01 Dec 2026
 16:09:16 -0800 (PST)
X-Mailing-List: selinux@vger.kernel.org
List-Id: <selinux.vger.kernel.org>
List-Post: <mailto:selinux@vger.kernel.org>
List-Help: <mailto:selinux+help@vger.kernel.org>
List-Subscribe: <mailto:selinux+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:selinux+unsubscribe@vger.kernel.org>
List-Owner: <mailto:selinux+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261124-work-exec-update_lock-v1-11-e489035395b8@kernel.org> <cd715ed46deb14d0a7becc6defb029b6862024758c2392d1cd203e806446fdca@mail.kernel.org>
In-Reply-To: <cd715ed46deb14d0a7becc6defb029b6862024758c2392d1cd203e806446fdca@mail.kernel.org>
From: Paul Moore <paul@paul-moore.com>
Date: Tue, 1 Dec 2026 19:09:05 -0500
X-Gm-Features: Aa3M54qyPay8QCCB4uzKqa9VeProNDBx1Y_Jb57-rotGOC3Czujre5K1kYLbi_A
Message-ID: <CAHC9VhRzqXoZfVV63Feag1h6qG+m69+HHXV_8DKbXP29OP+mkw@mail.gmail.com>
Subject: Re: [PATCH RFC 11/19] selinux: revalidate inherited files before
 taking exec_update_lock
To: brauner@kernel.org
Cc: bot+bpf-ci@kernel.org, jannh@google.com, torvalds@linux-foundation.org, 
	linux-fsdevel@vger.kernel.org, acme@kernel.org, 
	linux-perf-users@vger.kernel.org, bpf@vger.kernel.org, 
	selinux@vger.kernel.org, kees@kernel.org, linux-mm@kvack.org, 
	linux-security-module@vger.kernel.org, apparmor@lists.ubuntu.com, 
	david@kernel.org, stable@vger.kernel.org, ast@kernel.org, andrii@kernel.org, 
	daniel@iogearbox.net, martin.lau@kernel.org, eddyz87@gmail.com, 
	yonghong.song@linux.dev, mason@kernel.org, ihor.solodrai@linux.dev
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Tue, Nov 24, 2026 at 6:49=E2=80=AFPM <bot+bpf-ci@kernel.org> wrote:
>
> > selinux: revalidate inherited files before taking exec_update_lock
>
> TL;DR: Moving flush_unauthorized_files() earlier changes the comm logged =
in
> SELinux AVC denials to the pre-exec name instead of the new program's; as=
ks
> whether that is intended and, if so, to note it in the commit message.
>
> > diff --git a/security/selinux/hooks.c b/security/selinux/hooks.c
> > --- a/security/selinux/hooks.c
> > +++ b/security/selinux/hooks.c
>
> [ ... ]
>
> > +/*
> > + * Close files for which the new task SID is not authorized. Called be=
fore
> > + * exec_update_lock is taken as closing files may block in the filesys=
tem.
> > + */
> > +static void selinux_bprm_revalidate_files(const struct linux_binprm *b=
prm)
> > +{
> > +     const struct cred_security_struct *new_crsec =3D selinux_cred(bpr=
m->cred);
> > +
> > +     if (new_crsec->sid =3D=3D new_crsec->osid)
> > +             return;
> > +
> > +     flush_unauthorized_files(bprm->cred, current->files);
> > +}
>
> Moving this call changes what the resulting AVC denial records contain.
> Denials from flush_unauthorized_files() go through match_file() ->
> file_has_perm() -> avc_has_perm() and are formatted by
> dump_common_audit_data(), which logs the program name from current->comm:
>
>     audit_log_format(ab, " pid=3D%d comm=3D", task_tgid_nr(current));
>     audit_log_untrustedstring(ab, get_task_comm(comm, current));
>
> Previously this ran from selinux_bprm_committing_creds() in
> begin_new_exec(), after __set_task_comm(me, kbasename(bprm->filename), tr=
ue),
> so the record carried the new program's comm together with the new
> scontext.
>
> The new hook is called right after close_cloexec_files(), well before
> __set_task_comm(), so a denial for a revoked fd or controlling tty now
> reports the pre-exec comm (for a fork+exec, the parent's name such as "sh=
")
> while scontext is already the new domain.

While the "comm=3D" field in the audit record isn't a perfect tool, in
practice it proves to be rather useful and changing this behavior will
likely confuse users and admins.  We really need to make sure that
current->comm is set to the new value prior to calling into the new
LSM hook.

--=20
paul-moore.com
