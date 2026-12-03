Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.216.45
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796264591;
	b=13ns0E831gaAz4kvFjmEv+RUkglXa871bZYIQy4kZtPDQ7ateyvM/G5bC5OxIMWPjpeS
	 g5Jbb1h20uLlygukIH+FI0SVIOTSq8ealteWSM0BsWiwD/DWAs3kOnITE9NxerCUbG0S0
	 vyAOhurAL5ZfqxEin+nCYZJKB2m9TGb5ZV+E5rHF75mK2uXRoJbKjfybYSeg1cHx+NoBG
	 exbAJP80r/7N8KCJDPLifdCZhUIQmRNinoIqX1762dAjyeQP1BZ8TH2PW1BT/O8YahXJk
	 7nxcpbgY3r7g3SE8WHXCK4Pc9f/C1JdR8i0TS9VbCPCapc7U4bIP9LJ0mPDyBSK0xkg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796264591;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=zaNNDxXsxGcas7ARN9KCibQuTRQbkCxCnqgXJ6J0YRk=;
	b=D2c9GmE7p8ECCsRSQa2Nbw5L/xBE40hgMAZRMA2R6Z6TuYAAOkn64ivbd96RUHhN5Duz
	 7se0LPnO+pRY3raRUG8uAWdiTFehdw3yBz8NMEbgLSeKP9TF/VmDWVmFPOyX4D+muFfQo
	 1OLCdGn8CevPDLZ7xMQeA5wfiqNjGxnStWObv5/iA1UGfl61Gvpqm0yoPad+Y0kPXW6nD
	 vjF+Ab3lxVOPXrHvgVf9ccj7eoLo/te1/S1QHvBp4W9O5Bk9a2AU7FZ5gFYjJcieuVs52
	 xmex2MUcqkmtQwyPfGe6x1J9jh4oeSk7QSysJ+4OSOfBQ0yO8HO/ijgYCI6lQyxiXfg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=paul-moore.com;
	spf=pass smtp.mailfrom=paul-moore.com;
	dkim=pass header.d=paul-moore.com header.i=@paul-moore.com header.a=rsa-sha256 header.s=google header.b=ba13v+kE;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.216.45
Received: from mail-pj1-f45.google.com (mail-pj1-f45.google.com [209.85.216.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 36151606A322
	for <selinux@vger.kernel.org>; Thu,  3 Dec 2026 02:23:09 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 36151606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=paul-moore.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=paul-moore.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=paul-moore.com header.i=@paul-moore.com header.a=rsa-sha256 header.s=google header.b=ba13v+kE
Received: by mail-pj1-f45.google.com with SMTP id 98e67ed59e1d1-3b3a42a4bcdso5647191a91.0
        for <selinux@vger.kernel.org>; Wed, 02 Dec 2026 18:23:09 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796264589; cv=none;
        d=google.com; s=arc-20260327;
        b=PNg8o5Uv2evBv5eDXEYZrXeiUR2lFY5ozQ1BSMOwLHpqrlC/k0bkhLZhGqGj+f2NK9
         9803xg+ikrJgykRty57seSTtcmOeUeSwXhEK+koZL+yi+AQ6cILH0APEdmuTtExEHXCE
         pogxYSrDf81uBVsWs84J70F9EXv8jJeQ1znbmA5hQEqQbJdCOfseNfoLwB6A24RPuh5O
         FY8qJj6fhxSw12d0IjaE4yWmmL/3Cw9NeBWWl9th5L2FkoiHDlP/GVLL38TIcGfAsD/T
         HDTynOHD6WJOBQj1GvfCL40EQFtiyjLC9RoBD7MOQnaXzbJA2PHtLzDe1pzILC2g2Mrk
         zEGg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=zaNNDxXsxGcas7ARN9KCibQuTRQbkCxCnqgXJ6J0YRk=;
        fh=RJ77wv1jcGp96fwmhHbjCT5OfExolPzLJZN7SAxvKU8=;
        b=K83aFWavkBvlbexoNm/2vMRWAqtYV8ActV3fv6TrS4LRNRzQiaBNm8OU+3MCbeQEef
         J4ljXzuFe+9o3sEiE23w0r9Ox8uS1JLzJnmoGHi9aaZJ/ct+XYSxyIbCz8b7Y+XyxuxX
         RUCjzwmsPR8JGvsoQiIcyL7AzafwNQTg5VEbhVYTpoVGb6QLMpgD8wY1Ir+7IsiTAowB
         zbGzFIIP/4prMUEzfCZF0vmR8YqQ7eIPcK0OVRiduLeHa7zRJO6WJtgQe8CXxvY94cwX
         0Z4PrOjymnnE+9iUfRCpbSdhnjsGOlDpURJlzOpERVVx7ppuhX1XT9ANvVxm6GvlXn2C
         fWSQ==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=paul-moore.com; s=google; t=1796264589; x=1796869389; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=zaNNDxXsxGcas7ARN9KCibQuTRQbkCxCnqgXJ6J0YRk=;
        b=ba13v+kE64/u04Ar7bzlR1WEFtMLo06rLFM5GdubQdzb9/HVTVOTtwSUjxGm5OskFS
         AJLUeCCdbQYuJQgUnpDrmDx3x8PTd04+8ON+LU49DMuL/L99TX3iq8c1BPGZAstJmb1L
         vT0x5GxTQOu5Ig2owiI0lj8l5yhxNF9sd0lrQ5CiAeDyFZY5zu/zuLOkwA8tiAROUL5b
         ZRgH+JeA7y8R9GuPAmnvZIxLsibkpTq7DyXrWiHaL0YJ6HBNNCvP+YdumWM47UCTzBq5
         aWjOd+VubAOJFSe8CYjSrxOD6vMFqw45r8Zp9RJUuodt/9s/Bf26r1B80wWDobPL0mlg
         N4vA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796264589; x=1796869389;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=zaNNDxXsxGcas7ARN9KCibQuTRQbkCxCnqgXJ6J0YRk=;
        b=jg6298z1z05X4MoQcwULsfzMkpi6QWgCWnUyHHq8OaVXUccXY27ABcWM/MOB+ei8KO
         /Fu/AUgmxuQkCRcf/ZyoCVG8r/sWvYz3UxjtABpGWd1DEmYOv5mSVL/5PxrqKZkXUusv
         M4a9EKT2kvLwz2acs7J01O9HqIdXFn7lBC8bUX0d0k1Mi401w4UayWX6rygqeFi3PCoo
         RPsMj5Wdd35q0/I2GQBx3EZ6cnGi6ZnxebBbS/JpSpK7G9UdYaTxX8trlLHcD+Swlqm5
         uEzgygteN3RdHjqUIgcpcZseHX3Xd8zcCffCGHX3+kKiEfCyiRht5QSpG2aOa+Dh82nD
         zFXg==
X-Forwarded-Encrypted: i=1; AL+hErF26gyXZQ4WiN9iKdcX19T5UpUE3IR6VswzIiqDJzBU7bin+830SXPs6efQtuNImOAQ7aW/3Wab@vger.kernel.org
X-Gm-Message-State: APuU4Z+SEvHknbg8z2vUxKfTFJvpBLAfJc+Ojh6/v2UuXdtJ8WAWivSg
	TE9lRg28R2tAIE3WTjrxHIO0X3rvOg74nUFUJNBkjdS4z6YIFcTb9b3cxL8tYS1y7yHcCJQkVj+
	fVAP3hOBnUlWPQOvjd0UcTgq/WAHK8ztDLBldPrIV
X-Gm-Gg: AZFdTZeV2tYdnwvehsLjyEwAaVE+fFVnfgadFDeO6GZX22GkNisq3HoQ0rmeCj1kt7S
	AJ0g+RWgJeF5v2E3AdSyZt37hH24nlepDlvCVg5SwBC1zmal7LDNLNybJuN1Zz/loKuZt17bJSm
	FhxE7jaIc352+LTRPJtWqCsyllwssNYn9lEC7sq7ze9RHFWyx5kLTh3zH+TzXOLroX8DbOsI9i/
	tWzAQ5gpoSCet1CiMjyRvizvNoDi/KgSgQapXv8ClQtBmJOWxQrQeDxh2A6lDxkUoDuQhZjSXtb
	5JQqQZsCzIbOPeNPhjykPeSVEJBB0iEkeO9RVKjB2pcWPHp4N43Yc2mFm4NYEKAIJQYP6D80u29
	7hZ6JqRDdDjyYhnhiRxCoKedPA1RemksVHD2UH26OI5tq5c6NTkri3g7zfRPioBuh/VJySg==
X-Received: by 2002:a17:90b:578b:b0:3b5:a3:4433 with SMTP id
 98e67ed59e1d1-3b500a3463bmr27000421a91.34.1796264589301; Wed, 02 Dec 2026
 18:23:09 -0800 (PST)
X-Mailing-List: selinux@vger.kernel.org
List-Id: <selinux.vger.kernel.org>
List-Post: <mailto:selinux@vger.kernel.org>
List-Help: <mailto:selinux+help@vger.kernel.org>
List-Subscribe: <mailto:selinux+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:selinux+unsubscribe@vger.kernel.org>
List-Owner: <mailto:selinux+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20260907-selinux-pokemem-v3-0-0bafbaeafe50@google.com>
In-Reply-To: <20260907-selinux-pokemem-v3-0-0bafbaeafe50@google.com>
From: Paul Moore <paul@paul-moore.com>
Date: Wed, 2 Dec 2026 21:22:57 -0500
X-Gm-Features: Aa3M54r7IY8HxspoSwcxwV9DbKR7nom8AL02p45wk7bOUpe1xivT_Vnvb9JjAXI
Message-ID: <CAHC9VhQ=YAVmtidQXU9PE5nx85txy3ERQHMZjUGC4Ug6pjEH1A@mail.gmail.com>
Subject: Re: [PATCH v3 0/3] proc,security,selinux: let SELinux block
 FOLL_FORCE for /proc/self/mem
To: Jann Horn <jannh@google.com>
Cc: James Morris <jmorris@namei.org>, "Serge E. Hallyn" <serge@hallyn.com>, 
	Stephen Smalley <stephen.smalley.work@gmail.com>, Jeff Xu <jeffxu@google.com>, 
	=?UTF-8?Q?Thi=C3=A9baud_Weksteen?= <tweek@google.com>, 
	Alexander Viro <viro@zeniv.linux.org.uk>, Christian Brauner <brauner@kernel.org>, Jan Kara <jack@suse.cz>, 
	linux-fsdevel@vger.kernel.org, linux-security-module@vger.kernel.org, 
	Ondrej Mosnacek <omosnace@redhat.com>, selinux@vger.kernel.org, 
	Andrew Morton <akpm@linux-foundation.org>, "Liam R. Howlett" <liam@infradead.org>, 
	Lorenzo Stoakes <ljs@kernel.org>, Vlastimil Babka <vbabka@kernel.org>, Pedro Falcato <pfalcato@suse.de>, 
	David Hildenbrand <david@kernel.org>, linux-mm@kvack.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Mon, Sep 7, 2026 at 5:00=E2=80=AFPM Jann Horn <jannh@google.com> wrote:
>
> The goal of this series is to let SELinux prevent the use of FOLL_FORCE
> when a process writes into /proc/self/mem and the system is configured
> with PROC_MEM_FORCE_ALWAYS (which used to be the default behavior, and
> is still used by current Android devices).
>
> Android has SELinux policy that attempts to ensure that only trusted
> code can be mapped as executable in several system processes, but this
> protection can currently be bypassed by writing into /proc/self/mem.
>
> I wrote this series after discussion with Android security folks about
> the state of proc_mem_foll_force() restrictions on Android.
>
> I'm sending this to:
>
>  - maintainers for LSM hooks
>  - maintainers for SELinux
>  - maintainers for VFS (because I think they generally own procfs?)
>  - some MM folks just as FYI since this touches GUP usage
>  - the Android folks I talked to about this
>
> I think this should probably go through either the VFS tree or the
> LSM tree.
>
> The motivation for this series is that Project Zero managed to write a
> remote exploit for Google Pixel partly because of /proc/self/mem, see
> <https://projectzero.google/2026/01/pixel-0-click-part-1.html#whats-the-p=
lan-seth-and-jann>.
>
> Signed-off-by: Jann Horn <jannh@google.com>
> ---
> Changes in v3:
> - pass opened_by_owner as boolean flag (Christian, Paul)
> - call security hook independent of kernel config
> - documentation changes (mainly to adjust for changes above or suggested =
by Paul)
> - add acks
> - Link to v2: https://patch.msgid.link/20260825-selinux-pokemem-v2-0-b46b=
c64916d8@google.com
>
> Changes in v2:
> - change SELinux hook to only check PROCESS__PTRACE (Stephen Smalley)
> - rename ->introspection to ->opened_by_owner (David Hildenbrand)
> - rename introspect_mem_foll_force hook to mem_foll_force_opened_by_owner
> - improve comments
> - add ack/review trailers
> - Link to v1: https://patch.msgid.link/20260818-selinux-pokemem-v1-0-90cd=
2357ee05@google.com
>
> ---
> Jann Horn (3):
>       proc: refactor /proc/$pid/mem to use struct as private_data
>       proc: query LSMs for introspective mem access (if PROC_MEM_FORCE_AL=
WAYS)
>       selinux: require PROCESS__PTRACE for FOLL_FORCE introspection
>
>  fs/proc/base.c                | 43 +++++++++++++++++++++++++++++++++++++=
+-----
>  include/linux/lsm_hook_defs.h |  1 +
>  include/linux/security.h      |  7 +++++++
>  security/security.c           | 25 +++++++++++++++++++++++++
>  security/selinux/hooks.c      | 31 +++++++++++++++++++++++++++++++
>  5 files changed, 102 insertions(+), 5 deletions(-)

While working through a patchwork queue I ran into this patchset
again, which caused me to double check Linus' tree and linux-next for
the patches.  Somewhat surprisingly, I didn't see them.  I'm guessing
this was a misunderstanding as last I saw Christian had merged them
into a topic branch for v7.4, I argued that was premature as I hadn't
ACK'd the LSM bits (Stephen had ACK'd the SELinux bits), and there was
no real resolution in the thread.  Since I didn't hear otherwise from
Christian, I assumed he was still planning to send the patch for v7.4,
but apparently that wasn't the case.

Regardless, not wanting to lose these patches I pulled the first two
patches from Christian's topic branch (the procfs refactor and the LSM
hook addition) complete with his sign-off, forward ported them to
v7.4-rc1, merged the SELinux patch on top of those into a new topic
branch for v7.5, and did some basic smoke tests tonight (everything
looked okay to me).  The three patches are in the
lsm/topic-7.5-03-lsm_foll_force branch and unless I hear an objection
from someone, I'll plan to send these up to Linus during the next
merge window.

https://git.kernel.org/pub/scm/linux/kernel/git/pcmoore/lsm.git/log/?h=3Dto=
pic-7.5-03-lsm_foll_force

--=20
paul-moore.com
