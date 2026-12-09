Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.54
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796825042;
	b=g2HhKmwfBt0+vMQSTxQ3ZKj/Qu/s9YpYXki6NDndTdfaQdHZBZDxzsJwD2NLdHG/D+P8
	 U3b/pbkNQI7uiAUamdMIchPrTdmM0gWixHCl2xjHMyRvrlXu7DwmEZK+/As/HlwBqnQ2D
	 0ALR1Tv7zWYKnUZsQ669hhp/xKKyKnOpkj3KLSthae291IyGD4/ccXH3C3Yfa/6Q1Ascd
	 CKdd3jCHAPgZ1y2xMTJcSsn6NSVUFisPRv41LUKqVyvtoM1eJEeBUWsyySNpTPcKot1GE
	 t85p4g0+UDd48uwgzknyWJl5/q5B+tJ/MPabSVhs+NODM/ck45jw2EH53kzNLHzP6Gg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796825042;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=fwYfzNhoU1iB38o3dADwHxOdKCvYrecUUlQfKCmkJzI=;
	b=WiBkEYxMONFdlKhCoeFsNXbEFPUQoRrjvSLpwjleDK3QhcSXKZKIrJfcWMbM5tHt8CB8
	 TMXX3IdhVGZaNrGDyRVw3pgjNhGWehtej7/3RZ8yzVx268b7oBZtOTBfazltr5HnKLAgl
	 b9ByLwknY6JLWr+dTux3E02YycucyVnER17mQrQvs41S73/PxFt4EgYL13RDYquPJNePj
	 rkeqZvqwyAoVeJy+20gYGVrzY73Nsl+K25ZcTJXyL1w/+SclGod4OOQ+YsFU0+g8jbsXJ
	 6WdXlf3BeLI7IxjVVThqzc3AL5dESHKL+L1TY62bHYBscx1foJep6Uw6Xo8G3xRKt+w==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=SsPV4GI2;
	arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.54
Received: from mail-yx1-f54.google.com (mail-yx1-f54.google.com [74.125.224.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 74DBE606A31D
	for <selinux@vger.kernel.org>; Wed,  9 Dec 2026 14:04:02 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 74DBE606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=SsPV4GI2
Received: by mail-yx1-f54.google.com with SMTP id 956f58d0204a3-67db6d4054eso915208d50.1
        for <selinux@vger.kernel.org>; Wed, 09 Dec 2026 06:04:02 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796825041; cv=none;
        d=google.com; s=arc-20260327;
        b=oU5gKllZx36jk05yX3g3Ezynm2Zz0ohNgI6C2RB4IcQlpw/DTtm22AlW+YAtOXCgE5
         cv0syL24Dwak8wgZzh/b1PJowpi1b+tdeIla5wioPl+tVd9yQjRBuSRET9VY/LRaIHT3
         RHGiVa47bkQWfPzINdM9WSakLXv9VrWeF1O1I7oleg6fD646887kL01Ii1ATWsH4NL1v
         vW0Wh5aIGRS0fD0Cj9XDMmRyO1AIIWtm99rL/RXjAKhRwy0MuwORa4RNbO+ugwWlHKsM
         3Jh5IFLcID5iarjrF918XSKpoVaOy4GUkhK0eB7ewmQtBnY+lm9hCR7aQBAFz7iy7W5v
         CYcQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=fwYfzNhoU1iB38o3dADwHxOdKCvYrecUUlQfKCmkJzI=;
        fh=krxca63MdChbeZV+fPWBXhuU2WoSamrPK22qDCPnDnE=;
        b=d110Tmx+hlcOiVolPP7DuIiUBHeT7PFuf7t0dNwaU5oN8vo8N9lhMLy+NpR4z7p7D/
         kLm7nr0Xd871l3PmGbWk4cb53bNFw4aucxGNP2ta5IWaDWGRLqXlvIXnLyEZwE1Yxit0
         CdCHqtN1ii57G/lWjlH95NVJysww5jWP/9+qIfxOYDiy5nW6VOPFhDbayLgC8c0aqH7w
         rVZwE3VORtmz5B01166heXI5n7qkAvU/5zzWIAKpE3l/WruKkJgQaPZC8wEl1ereFzjG
         PxU7UJssLZ7jyyDQOX0HUHna4dSzqWdhSUZdlPV0MH6td6ky+1eaqqclYad5WTm7fzVT
         13hQ==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796825041; x=1797429841; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=fwYfzNhoU1iB38o3dADwHxOdKCvYrecUUlQfKCmkJzI=;
        b=SsPV4GI2uqjhBwEZSIpqx4VeSPsHGLfrP1S1fsg90Pii04FfS7pnZtYE0bXm9zUD6X
         7Z59vxsjWlgxVUP7bbw5js7CdY2+wVesAEMIONQiZQ3mnnsW4b59Kcog2jrc5H+jLMJY
         njQJj/kH6jVgqVBPurvwkzhrZ+7Hs9+ImNOcRC4MqzGzAYOEuWgcFC/clZUoP2hkPFyD
         hM+7/JKjhJ500h6tTujpHOETQatS8pEWislcOfrzZwHLeUCu2SCZ8uTk1cRnvsGQkgAn
         efNkeikhtExN92tJJsiYEIw8k1cKk9Um91DNPWjfuZ89q83SXwxr5ILOOCo45hBuSIKm
         2XEQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796825041; x=1797429841;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=fwYfzNhoU1iB38o3dADwHxOdKCvYrecUUlQfKCmkJzI=;
        b=edUHj6pHMKLBsVIKb9Whvbwcsh4rk7HWwRILzjN7z1/uY5mk9iycfCkyPvAPKyisrC
         7pCRzKiSI2wgfi+qTFofO25aYYOwHXq6N45l4wAivrYRrKVYshZEbSHswVP98g2ekR0Y
         uGWYt3CWMpyeJ48bzpAxS45XNjCqG/EQ2AlyvOVH9w4i+u9tUD1/uAOYKvQ0v+aN9RRM
         K7XKytA2fbXw8FBaPK/y6fxsSpR9fD/9XMHt5N7TqCfQlqF0D3wxmFiIX7/mx5Wt/4XY
         GRHNIGf1CIJyoYg4EeYBvtYvk56eD+dqr4sjdtY4LCSNC084XdzF5eIaIxThC/ajsi5c
         4GXA==
X-Forwarded-Encrypted: i=1; AL+hErHgiMD1+QdaqeoWJVy9jGgYPCC+mxOAVqOrsVTd3xxdb1ue4/Y03/c6Zbm6PImsNdtYdiQdYq4s@vger.kernel.org
X-Gm-Message-State: APuU4Z9SnXwXsfkG+GvdLfbx3PU4sjVHB5z5Z7qR8GnQvJ+3onFRi2fc
	jSq3Wqkg5F8eAaMYxrHeoUkS6TLqmyAS+nXsP20wEjEROwIfOCNy25+/Ln7KKGmmk38VJtZmcnP
	q4FaVbeDpgLboOaSyfILlGMGcIYPAPx0=
X-Gm-Gg: AZFdTZcEMtFU7DLjk00CiXiRHUk8ihVlf9KxVre6YrT3ry9ZP5t7J6nrDWnOtUA37er
	27aHC5/dvHFGthGoYozWkyDaF0ZZyR1c2UF7JtluyyX9PHLjnY74ScxV7c+q1LyvH9FU0Mim+JH
	LtPdf6YGvHnS+dkBihX8MIFbAR/6bRbg0JvbIo6BF2LeWspEyKLssy8WfkKfMm5ov3Ngf+d5OP8
	IBO6PqXYYVCZLus3Vdima9aw28fRSE3bYpFlneUiM6y08/UPI8WxTV5yJNcP5jiqrsZmxfjgeiL
	guSu1oSDtZ+fIKoclh3RYfgNpSQCqHxLmgjH1OlmRNl6AmBQYR9pqSRotnzq8vP+XEX88sqr3tm
	1+qzT1St+Kb7mC+ejobS00XNvmlLC4tFQFWQ6rv//GIYNyGapa7Bnuu/RYnwUsZAKKE5ajocOfq
	e4jrTXn9NmPHEYi2+QP+dgRscVdHD2DHcFkvytmCoou9uYmyCGULY54gB6EA==
X-Received: by 2002:a05:690e:4504:10b0:67b:e862:e228 with SMTP id
 956f58d0204a3-6802db47b44mr738034d50.86.1796825041061; Wed, 09 Dec 2026
 06:04:01 -0800 (PST)
X-Mailing-List: selinux@vger.kernel.org
List-Id: <selinux.vger.kernel.org>
List-Post: <mailto:selinux@vger.kernel.org>
List-Help: <mailto:selinux+help@vger.kernel.org>
List-Subscribe: <mailto:selinux+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:selinux+unsubscribe@vger.kernel.org>
List-Owner: <mailto:selinux+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261209-selinux-isec-igrab-v1-1-05173c1bbc4e@jamessawyer.co.uk>
In-Reply-To: <20261209-selinux-isec-igrab-v1-1-05173c1bbc4e@jamessawyer.co.uk>
From: Stephen Smalley <stephen.smalley.work@gmail.com>
Date: Wed, 9 Dec 2026 09:03:49 -0500
X-Gm-Features: Aa3M54rq3LNuh1lfhxOGthMI69Bz_lBlhJw1DyikWWCxBnqViNKYVVI02-9Xgog
Message-ID: <CAEjxPJ5MDgYLxtzz3FF-4F2vfubCvXot218Xc9hP=a1J3Cs+EA@mail.gmail.com>
Subject: Re: [PATCH] selinux: take the inode reference before unlisting it in sb_finish_set_opts()
To: james@jamessawyer.co.uk
Cc: Paul Moore <paul@paul-moore.com>, Ondrej Mosnacek <omosnacek@gmail.com>, selinux@vger.kernel.org, 
	linux-kernel@vger.kernel.org, Al Viro <viro@zeniv.linux.org.uk>, 
	Christian Brauner <brauner@kernel.org>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Wed, Dec 9, 2026 at 6:37=E2=80=AFAM James Sawyer via B4 Relay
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
> Fixes: c9180a57a9ab ("Security: add get, set, and cloning of superblock s=
ecurity information")

I might be wrong, but the above-cited commit just moved the
already-buggy code which seemingly dates back to the initial git
import.
Missing Signed-off-by: line, which is required for patches to be merged.
See sashiko feedback in
https://lore.kernel.org/selinux/sashiko-outbox-258632@kernel.org/ .
I added vfs maintainers to the cc because I thought the original logic
here was given to me verbatim by viro but possibly I broke it and/or
someone else did later.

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
>  security/selinux/hooks.c | 10 ++++++++--
>  1 file changed, 8 insertions(+), 2 deletions(-)
>
> diff --git a/security/selinux/hooks.c b/security/selinux/hooks.c
> index 5f6a81868341..3aed44c76e33 100644
> --- a/security/selinux/hooks.c
> +++ b/security/selinux/hooks.c
> @@ -601,10 +601,16 @@ static int sb_finish_set_opts(struct super_block *s=
b)
>                 struct inode_security_struct *isec =3D
>                                 list_first_entry(&sbsec->isec_head,
>                                            struct inode_security_struct, =
list);
> -               struct inode *inode =3D isec->inode;
> +               struct inode *inode;
> +
> +               /*
> +                * Take the reference while isec is still listed: once it=
 is
> +                * off the list, inode_free_security() no longer waits fo=
r
> +                * isec_lock and the inode can be freed under us.
> +                */
> +               inode =3D igrab(isec->inode);
>                 list_del_init(&isec->list);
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
