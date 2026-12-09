Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.47
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796829436;
	b=nfQtietL3suNxv8jCoEuCZGIHmaDmJfcxyvVcA4Ly8MfH3kC8mhCJ2EF4WcbkFOiwgfp
	 Yszy2N69/BBgiF9PCldRSfabAVPANzaYUiF3S5ZgjA59PztuFgyJ70HpTmHpGv0Hs681s
	 Q9CwQk/6LmTS5BkMW6QgA0Fx3PSrFG3QKSVpOuW7LgvijrbqgISsm97jAZkCyvu9AM0XH
	 /ouKHujbi5/gwG392ui7vWOpzI8B8S4bb53Dr3y1OQBDxKKEJOT8DOiWzxD41f8yLYuV0
	 me5rEV36aTrJ7myCtTJuKPtZ6X7GJB6r7O9kHr9/4vjm6JZB3BmLkV8XsDRExvldF5g==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796829436;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=OvGYa+fyHBKh/jMaI5GTAu6qJT5epjNSffcyKMB3Ghw=;
	b=h9uhDsLGBE0r8yo4bqUx+kJGWcxbZmaS7RIzpR+NrLjcCYt9MtGLf5EoBhWvkh66e6oM
	 cA9CHOoCaPNPyvtotT1Ve0/As9VzNPEXcWeZL4rFmsfc8vfelr72Q4jseu9lQPDy+qbRi
	 hbG/VDBQLhZ8bJhZu9tKAA2YN/Pjb/hL8ER1IuBB+nI2L9abGtez8hIVxh2j3jDwxhYwh
	 xskMWF/7D7auelk+FyMGD55wmRZJT7d4nj+k/CXnvPf4zuOi1Qg6n6QkTzmwNY8vCt0xL
	 3JgYIY4DbSbz23igkyoHVKZEbb7xLP0x6pLJXgaOMo0RYU8lQm0xCv9OlnXAP1Jsdvw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=xafRKQdt;
	arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.47
Received: from mail-yx1-f47.google.com (mail-yx1-f47.google.com [74.125.224.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5F17A606A32D
	for <selinux@vger.kernel.org>; Wed,  9 Dec 2026 15:17:15 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5F17A606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=xafRKQdt
Received: by mail-yx1-f47.google.com with SMTP id 956f58d0204a3-67dc7eb1442so1028318d50.0
        for <selinux@vger.kernel.org>; Wed, 09 Dec 2026 07:17:15 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796829434; cv=none;
        d=google.com; s=arc-20260327;
        b=iQRCuaxf8NHtNf4ajCvSlrzyhEvnPLWTqDMmEr0nB3XGEzh95cYWr0rA24gm880jPL
         L/oKdb6PJDLZQ6OReZoZbAxSFZqEVcYVuu9hJ7806mPh1Qz1ma38yQfCPvGudssm/Ajc
         eCfl6DjzzsZdKE1B2HewThiXy9NNsy6YyGs6I93UuH5LFnfHBa5BpCJFPWQYvMbUmLGw
         NlP/4U+i3tg6FNWLc8JCmPIN+kMN8Ksi10y8CZvAu8yJNQFFffaF24XOx1Ocu0+f4gaW
         gtEFMooJcJg6PZnr9ZJVtFp4jsLTlk1nc1r8AJKtjcKo08r7+kpmzxGqdP+A14Cqov/U
         kOdg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=OvGYa+fyHBKh/jMaI5GTAu6qJT5epjNSffcyKMB3Ghw=;
        fh=mpPQkRAkSrW6fwtOvKTdUbO2K+ihnhgThMqNJYoRpXs=;
        b=HTzQYUI4yf9zBzmy+N2NADDFXaUQuseIgjdobuOhZcYY0DlcRR8M+UAYTtyF5voPVz
         j2tUiglgw7Uy9ym+eLSU3Ahc8xE6v/gjKZRtbiO4Fsr3RMXRcl+UyYn/dd78n/IZ17yi
         fZ2QdO7g576wLQcJfmbu3TH6pP56VsX+eXu5kx006eE2lkKGTj+2a1XXZpTeKJGRrPup
         IITWHw3KNBIhvVVwl/ZigkY3rl+OgTVqaIU0TpFWeBco86RLtbknMrKIv9EClq6FP0Il
         LtmNpUa9NSGnm5EON6jpQETxY1W8AVqm/TUta9DoG9M+8bWgoWv+QXiYL4jpQsP2VL3S
         d1tg==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796829434; x=1797434234; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=OvGYa+fyHBKh/jMaI5GTAu6qJT5epjNSffcyKMB3Ghw=;
        b=xafRKQdt6ByUVne9MD5jOeyQvFerLFSqyQrrHrRIMiwDwiTOD9vkxDhWlnJxlBBc3z
         vNvCV5BfFOKqSaHyrsPR0RohiL3JiPXNOMcfx/TY9ltgkUa054RouGVDB7h6UuRFSL5B
         q8WV7Uj6D+bmyXEwIMZLjtr782IvGEbXRLesxDBINJ3vMf/tXxkptg38bt8Qi7lQsVhN
         E+++vPEycU0wfXXyHEk0laNgkmYnMT+1GpolWZZNO8R3cOaiaIzWluj0bL/6u/M6nkGB
         DraSoG3nvQwuOOPT/AfibDHuz8RAv5+CyrQlhvUtWCtF+AhDyDxV8o50Vw5Gk/cD+DK5
         2gCQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796829434; x=1797434234;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=OvGYa+fyHBKh/jMaI5GTAu6qJT5epjNSffcyKMB3Ghw=;
        b=eCQreUjFCjfPULI1Sd0S25vmkip3XOqLRrqttLKyCfr42j5Oz8JmiPOf09uL0jdo0+
         1WjC1RpxCis9f08TKuUdmy8JUJFLDLZ9sp4LwAiM1uru41dI9ULvCCNKYw1yYMZos7dD
         Nu/wF5uoAig40lXz8PJao61F4308elprrF8LA6fHalLA8bxhWgszTmj0OJ6oCQ1TAJ86
         T309C9uF3PKnKGRyIzkaTBWhijKtpy4pEJIKaHFQTJvgiu9gQP5Fo7ZCDGEJRuEbukR6
         AIQBByzCYZ3V6MAl6M31yiAuwRxA9x/pFOr+5Hq1Gth888cBRw2NG9vgY2MyKuHXAhAP
         wzMA==
X-Forwarded-Encrypted: i=1; AL+hErHZQ+0AqGIZogHT820PvMbkhOl8gRrj9pDJlq7SdCO80YdwG4JRMkmo4I3slvqCam8hEuG8Q9DB@vger.kernel.org
X-Gm-Message-State: APuU4Z+TP2MW78K04hEH602M8idqtDS6LsrGXCcaBLPApby1kaisd6an
	4HcF4xrI1qYNfivn9ip7yUBVPQ99BtDTIHm8aYFSM8d58F/6hCW3+tjCT8o922L9LA2E+B4epjz
	cp/QzcTQCmeWndebD3cWuQspm103yEhY=
X-Gm-Gg: AZFdTZcz17OeHuZPvjKUJaQSdwXMj1EvRlMfj+U/7NXVfGTJE4u+MQK3bWNMPcGQWw5
	1xpU2+uZDldJxlVymGKx/AWGFKRwOMCMVvDuiPmraqz6ZidafuGpeZKcxyKK8FbbXyTiMUy5SQO
	RAsNIEto3s/yUt5Avh+3+QdGNDbqCiqfMB6zFCp+c4/Q4RJBeyq1VpQ0eph0vn65L3TwVFsuYy5
	H/r09dYONwIC1N8DmUT9Q1HGbhFyu7pI5C8zXQHKalVaBxkE0JFP3cYNJN8sK8LhS+pMUKISmz/
	+O2mRvc42ATfIXxWDV1lA7QautBL6B+bjuq1M/Ty/Gmf6DDSEF1KZOGdXORWwhP0SMS3xlhLOpX
	pkb1HnSacxKPA+dDkLYYda0v9WZWN977L1TocIRKIFwld6nHGkxKprxDz4HnnMcHTpU07wN0EgF
	vZXZ2Pn23Se13cWYe8ybTkR0MYuoXUX5uhrNAAiYUe0lZzkcX3VSriB1lSYD0=
X-Received: by 2002:a05:690e:801:20b0:67d:c29e:944e with SMTP id
 956f58d0204a3-6802db22bd2mr840482d50.48.1796829434198; Wed, 09 Dec 2026
 07:17:14 -0800 (PST)
X-Mailing-List: selinux@vger.kernel.org
List-Id: <selinux.vger.kernel.org>
List-Post: <mailto:selinux@vger.kernel.org>
List-Help: <mailto:selinux+help@vger.kernel.org>
List-Subscribe: <mailto:selinux+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:selinux+unsubscribe@vger.kernel.org>
List-Owner: <mailto:selinux+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261209-selinux-isec-igrab-v2-1-8758b9dfd660@jamessawyer.co.uk>
In-Reply-To: <20261209-selinux-isec-igrab-v2-1-8758b9dfd660@jamessawyer.co.uk>
From: Stephen Smalley <stephen.smalley.work@gmail.com>
Date: Wed, 9 Dec 2026 10:17:03 -0500
X-Gm-Features: Aa3M54qSYz9OjYzBw1b-W4KgKBh-UHVLC2bjl9t3ci1Z7RpbXm9QAVvcqc5SvAo
Message-ID: <CAEjxPJ7p+ia_n7HeooHD8R70Dy+k+CKfmh1mBuNzLdzTzaPkNQ@mail.gmail.com>
Subject: Re: [PATCH v2] selinux: take the inode reference before unlisting it
 in sb_finish_set_opts()
To: james@jamessawyer.co.uk
Cc: Paul Moore <paul@paul-moore.com>, Ondrej Mosnacek <omosnacek@gmail.com>, 
	Al Viro <viro@zeniv.linux.org.uk>, Christian Brauner <brauner@kernel.org>, selinux@vger.kernel.org, 
	linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Wed, Dec 9, 2026 at 9:28=E2=80=AFAM James Sawyer via B4 Relay
<devnull+james.jamessawyer.co.uk@kernel.org> wrote:
>
> From: James Sawyer <james@jamessawyer.co.uk>
>
> sb_finish_set_opts() walks the superblock's list of inodes whose labellin=
g
> was deferred. For each one it removes the isec from the list, drops
> isec_lock and only then calls igrab() on the inode, which it holds no
> reference to.
>
> inode_free_security() only takes isec_lock when the isec is still on the
> list. Once the loop has unlisted it, a concurrent eviction skips the lock
> and the inode can be freed before igrab() runs, so igrab() reads freed
> memory.
>
> Call igrab() before list_del_init(), while isec_lock is held and the isec
> is still listed. An eviction that has reached inode_free_security() then
> waits for isec_lock, so the inode stays allocated, and igrab() returns
> NULL for an inode that is already being freed. The lock order this adds,
> isec_lock then inode->i_lock, matches the existing callers: the
> security_d_instantiate() path takes isec_lock before the dcache takes
> i_lock, and nothing takes isec_lock under i_lock.
>
> Unlist the isec with list_del_init_careful(). inode_free_security()
> checks the list with list_empty_careful() without the lock, and the
> release pairs with it, so an eviction cannot see the isec as unlisted
> before igrab() has finished with the inode.
>
> btrfs had the same pattern in btrfs_destroy_delalloc_inodes(), which
> syzbot reported as a slab-use-after-free in igrab().
>
> Reproduced on 7.4-rc6 (arm64, QEMU, KASAN + PROVE_LOCKING) with a
> diagnostic-only msleep() after the spin_unlock() and a tmpfs file
> unlinked inside that window during the first policy load:
>
>   BUG: KASAN: slab-use-after-free in igrab+0x24/0x250
>   Write of size 4 at addr ... by task cat
>    igrab
>    sb_finish_set_opts
>    selinux_set_mnt_opts
>    delayed_superblock_init
>    iterate_supers
>    selinux_complete_init
>    selinux_policy_commit
>    sel_write_load
>   Freed by task 0:
>    kmem_cache_free
>    shmem_free_in_core_inode
>    i_callback
>    rcu_core
>
> With this change and the same delay, 40 of 40 in-window unlinks gave
> no KASAN report and no lockdep splat. Without the injected delay the
> window is a few instructions wide, and it is only open while a policy
> is first loaded or a superblock is first initialised.
>
> This issue was found and the fix written with AI assistance.
>
> Fixes: 1da177e4c3f4 ("Linux-2.6.12-rc2")
> Signed-off-by: James Sawyer <james@jamessawyer.co.uk>

Would appreciate a vfs maintainer confirming that this is correct but
it looks right to me.

Acked-by: Stephen Smalley <stephen.smalley.work@gmail.com>

> ---
> Notes for reviewers (not for the commit):
> - Reachability: the window only exists while a superblock's deferred
>   inode list is walked, which is the first policy load or the first
>   initialisation of a superblock. Both need privilege, so I am treating
>   this as an ordinary bug fix, not a security report.
> - The reproducer needs a diagnostic msleep() after the spin_unlock() to
>   hit the window on demand; without it I have not seen it trigger. The
>   diagnostic patch and the initramfs script are available on request.
> - The new nesting is isec_lock -> inode->i_lock. I found no path that
>   takes isec_lock under i_lock (every security_d_instantiate() caller in
>   fs/dcache.c runs before the dcache takes i_lock), and the patched run
>   under PROVE_LOCKING was clean.
> - Found and fixed with AI assistance, per
>   Documentation/process/coding-assistants.rst.
> ---
> Changes in v2:
> - Add the missing Signed-off-by (Stephen Smalley, Sashiko).
> - Unlist with list_del_init_careful() so the release pairs with the
>   lockless list_empty_careful() in inode_free_security() (Sashiko).
> - Fixes: 1da177e4c3f4. c9180a57a9ab only moved code that already
>   dropped isec_lock before igrab() (Stephen Smalley).
> - Cc Al Viro and Christian Brauner, as Stephen did on v1.
> - Retested with the v2 code: 40 of 40 in-window unlinks, no KASAN, no
>   lockdep splat; the original order still reports the igrab() UAF.
> - Link to v1: https://patch.msgid.link/20261209-selinux-isec-igrab-v1-1-0=
5173c1bbc4e@jamessawyer.co.uk
> ---
>  security/selinux/hooks.c | 14 +++++++++++---
>  1 file changed, 11 insertions(+), 3 deletions(-)
>
> diff --git a/security/selinux/hooks.c b/security/selinux/hooks.c
> index 5f6a81868341..48b27fad02d1 100644
> --- a/security/selinux/hooks.c
> +++ b/security/selinux/hooks.c
> @@ -601,10 +601,18 @@ static int sb_finish_set_opts(struct super_block *s=
b)
>                 struct inode_security_struct *isec =3D
>                                 list_first_entry(&sbsec->isec_head,
>                                            struct inode_security_struct, =
list);
> -               struct inode *inode =3D isec->inode;
> -               list_del_init(&isec->list);
> +               struct inode *inode;
> +
> +               /*
> +                * Take the reference while isec is still listed: once it=
 is
> +                * off the list, inode_free_security() no longer waits fo=
r
> +                * isec_lock and the inode can be freed under us. The rel=
ease
> +                * in list_del_init_careful() pairs with list_empty_caref=
ul()
> +                * there, so igrab() is done before the isec looks unlist=
ed.
> +                */
> +               inode =3D igrab(isec->inode);
> +               list_del_init_careful(&isec->list);
>                 spin_unlock(&sbsec->isec_lock);
> -               inode =3D igrab(inode);
>                 if (inode) {
>                         if (!IS_PRIVATE(inode))
>                                 inode_doinit_with_dentry(inode, NULL);
>
> ---
> base-commit: b83b037f934ea2bca81cc159e11e6814bb435ac7
> change-id: 20261209-selinux-isec-igrab-39227db91816
>
> Best regards,
> --
> James Sawyer <james@jamessawyer.co.uk>
>
>
