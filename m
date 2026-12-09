Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796817013;
	b=nDVpZx5xkwuKTb3DlLwA4a1V6e9v5yOsdSknoXAAanUZYIX6QmuE+1aOdX6Qc35eTgQ8
	 XNeBwHbZjFBRVWYfF4geWdO5BKzPnPJVpuWb/19jO+4Eeuebe04SPr7EaK6iu2qjQ1XKS
	 d3dyrb222emKvluJnZhreh8kHzCthua4n6sb2785He8+grAM1K9H2D2+/IZDXMbPSRJfk
	 wMHINDmMzbY7kMfab8BXHdgrNQDkbvDc/5YnOf0eNeblPkud1SxKLpVONjkzLmXL9ipRn
	 pHtvzewVoUWPiNlymKuvlbjfXBeptEGJ7wTys5KNcFvqGlNLsXM/MAYQqZo9f12HX+A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796817013;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=Bb0MTI7ocyfUG0oIgAm33ktU/RJeu4QjLxBuOsgoBuM=;
	b=a28ZYPTOCMikYXXrQRawMwwYgPsibrcibX4LZMXUmkvJJ/gZTDbFBL5/VRA2ExhzKB5M
	 V7vIImZyGFZxIRpw6t5MIbdZZsBh78YmB1lO4GMeEXplJCZ3eQSvMoPOqtrN8QJCgR/sD
	 //bLto7CKTXioQw2KQKihH+gyKWYq8NLTDFxsEsdDxefkiwO/Jq26gPX/Cvvk2cHEaVYK
	 byhrnEWS+sMrx5wegxIpK95AP2751gATmpn/nS7bhcDkWlGR3rwUJrTE08R7qYlcZdYbY
	 4yvcGRPKfHMvRUnzqdZteLkneXTTg61Ui5tmqAbmf/Ktvf9zavGYe0gI3LCGDs+x1PA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=B9vBpmwM;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E990B606A335
	for <selinux@vger.kernel.org>; Wed,  9 Dec 2026 11:50:12 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=B9vBpmwM
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 243A61F00A07
	for <selinux@vger.kernel.org>; Wed,  9 Dec 2026 11:50:12 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796817012;
	bh=Bb0MTI7ocyfUG0oIgAm33ktU/RJeu4QjLxBuOsgoBuM=;
	h=From:Subject:Reply-To:Cc:In-Reply-To:References:Date;
	b=B9vBpmwMEEiGklsr6qK3OMihgRoCaRyFENfLnK9XxYxoKDhMgnRoFdDOBSaRQdodE
	 2IDk74tFuP52bIqKI0lNqKR5pxwkMcJ6H0mUUVhAnvpjW2u3Yt8ArdzniZByPGD8u0
	 GOH2+DNrKDGtm4V0WcGcbzP0+nbQ0puKBvRHKSPNYMDjseix/zZK1ORKpiaguAXLpm
	 txDTrP6N8xIpCC1dnohlwGbPDUPJFnftMSm1dcSC/ez/bBnbc72K8XR9LmiBY2cFGB
	 9m76zFqzxNjdzp6g2F5/d6IxEGZSDmGrDJSyKAeQ2Jb0XQxAiyxYbdy4akKGLFh1tT
	 i01Abvp6wa4ew==
Message-ID: <sashiko-outbox-258632@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] selinux: take the inode reference before unlisting it
 in sb_finish_set_opts()
Reply-To: sashiko-reviews@lists.linux.dev
Cc: selinux@vger.kernel.org
In-Reply-To: <20261209-selinux-isec-igrab-v1-1-05173c1bbc4e@jamessawyer.co.uk>
References: <20261209-selinux-isec-igrab-v1-1-05173c1bbc4e@jamessawyer.co.uk>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Mailing-List: selinux@vger.kernel.org
List-Id: <selinux.vger.kernel.org>
List-Post: <mailto:selinux@vger.kernel.org>
List-Help: <mailto:selinux+help@vger.kernel.org>
List-Subscribe: <mailto:selinux+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:selinux+unsubscribe@vger.kernel.org>
List-Owner: <mailto:selinux+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Date: Wed, 09 Dec 2026 11:50:11 +0000

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [High] selinux: missing mandatory Signed-off-by trailer in commit
  message
- [Medium] selinux: sb_finish_set_opts() misses list_del_init_careful()
  release barrier
--

commit 4195e63dbc1091b0cd0ae6d184a7c329ef39b292
Author: James Sawyer <james@jamessawyer.co.uk>

> selinux: take the inode reference before unlisting it in sb_finish_set_op=
ts()
>
> sb_finish_set_opts() walks the superblock's list of inodes whose labelling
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

[Severity: High]
This commit message is missing a Signed-off-by: trailer, which is required
for merging into the Linux kernel.

> diff --git a/security/selinux/hooks.c b/security/selinux/hooks.c
> index 5f6a81868341c..3aed44c76e334 100644
> --- a/security/selinux/hooks.c
> +++ b/security/selinux/hooks.c
> @@ -601,10 +601,16 @@ static int sb_finish_set_opts(struct super_block *s=
b)
>  		struct inode_security_struct *isec =3D
>  				list_first_entry(&sbsec->isec_head,
>  					   struct inode_security_struct, list);
> -		struct inode *inode =3D isec->inode;
> +		struct inode *inode;
> +
> +		/*
> +		 * Take the reference while isec is still listed: once it is
> +		 * off the list, inode_free_security() no longer waits for
> +		 * isec_lock and the inode can be freed under us.
> +		 */
> +		inode =3D igrab(isec->inode);
>  		list_del_init(&isec->list);
>  		spin_unlock(&sbsec->isec_lock);
> -		inode =3D igrab(inode);

[Severity: Medium]
Should this use list_del_init_careful(&isec->list) instead of
list_del_init()?

inode_free_security() checks list_empty_careful(&isec->list) locklessly
before taking sbsec->isec_lock, while plain list_del_init() emits unordered
WRITE_ONCE() stores without a release barrier.

When igrab() hits the concurrent eviction path (i_count =3D=3D 0),
spin_unlock(&inode->i_lock) only provides one-way release semantics and does
not stop the subsequent stores in list_del_init() from reordering before it
on weakly ordered architectures such as arm64:

CPU0                                   CPU1
sb_finish_set_opts()                   evict() -> destroy_inode()
  spin_lock(&sbsec->isec_lock)           __destroy_inode()
  igrab(isec->inode)                       inode_free_security()
    spin_lock(&inode->i_lock)
    [list_del_init() stores reordered]
                                             list_empty_careful() =3D=3D tr=
ue
                                             /* skips sbsec->isec_lock */
                                           free_inode_nonrcu(inode)
                                             kmem_cache_free(..., inode)
    spin_unlock(&inode->i_lock)
      <-- use-after-free

For filesystems that free inodes synchronously without an RCU grace period,
such as pipefs via free_inode_nonrcu(), CPU1 can free the inode while CPU0
is still finishing igrab(), causing a slab use-after-free.

Using list_del_init_careful(&isec->list) pairs with list_empty_careful() via
smp_store_release() so all accesses in igrab() complete before
inode_free_security() can observe the list as empty.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261209-selinux-is=
ec-igrab-v1-1-05173c1bbc4e@jamessawyer.co.uk?part=3D1
