Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796691482;
	b=mvKx7EdgWPl1Lrjt5BfsdxDIR1ljlrYMGs+1mTIy+ZjpFlfrFPY6E3Frrp46Pl3J50+R
	 MrMoBKilG75TYQkDLTlptfuTfKs03Q26KvVEqvDbGV/fI4Dp3KaGcEtIdY3Y+f4pGYud2
	 bVzPeNLnqD1iP2Ziq1QI1e6a0+yj2jAy8XWWf7UxolxSJVtOl2vXwTBSrNvvFmm1moZpC
	 0o9k6hrS+3FUenVr6bgsCT4OIOFD26jqstxMFNoSLNlbjHvFAh82kzwCGO0ByI91X4dhj
	 YfrMUDnyc4bNDNsSb48S+rDhh1ZrlnZcYe4yhKylUK/msIwihjZ+vDI77lzUyl0x3OA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796691482;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:Date;
	bh=4zcPGYAtJ3tlX8N8s4GgEzNKhpkI72FdAEjVfXjOsWY=;
	b=4Tquf+91B5N7FN/LbrHPgjUWe4AFN+XCGeAx12ScWSt8T15S/DdG3XUE5o93L/XLH0Xg
	 E2oS++k5822T2aWZFqbRu9HRqIR3QmWaiOLuBIeoHhyHHS2VLhBrhMPgJREikIPRPdLAD
	 z1QLqJC9lFCBEP5dOxA6oDYi7bZA7qA6XgY426fBzTTEJRTfYaFbBGyW5A1HHhFhq+4zA
	 IM6KUF11JZ6JtKjbe7d/IqE3noYBIzQB7U8eIKpQJvBmH/i0Uf4AlAgMzbY7qEmB0q97f
	 O8hNqo8tF1nMYDh6yJxblc3Gnh1HJKgUaqtfgLgNAJDyLzKhQaE52esRRiPHHj+59/A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ETCKWV1F;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BFEB3606A31D;
	Tue,  8 Dec 2026 00:58:02 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ETCKWV1F
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 204B11F00936;
	Tue,  8 Dec 2026 00:58:02 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796691482;
	bh=4zcPGYAtJ3tlX8N8s4GgEzNKhpkI72FdAEjVfXjOsWY=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=ETCKWV1FPeycJBxefYmzvSCjgB3cge00E56Lyc1csCgbBELDll4yEileHQHiL6KKW
	 jMpQzz6b371MXySlGvX0FXpAYu4u7PbsFehovds3S4UwPBCYgo0nEokjl+jFNXwajP
	 3B6GLDmC2jMUKRIybJ4Ld8++OXaSy5ipl1LkCTUlplE2kKjGBK/y/zJ5XuM+pOw01s
	 pQFXH0txdTeNfagGlWpkpKOl6dgc2557We7PnA9i1hQxAsXTzyFPIS/Qt+7vJz8cEG
	 lFgrlSKw8wlLs/SbCBQheXTrbGk04H3dAQcjlcXAyJQzvGFQSkwvj5mc2q74h5nuJX
	 RkKESJKqRs00A==
Message-ID: <sashiko-outbox-255503@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH RFC v2 18/21] proc: look up map_files vma without
 exec_update_lock held
Reply-To: sashiko-reviews@lists.linux.dev
To: "Christian Brauner" <brauner@kernel.org>
Cc: "Jann Horn" <jannh@google.com>, "Linus Torvalds" <torvalds@linux-foundation.org>, "Arnaldo
 Carvalho de Melo" <acme@kernel.org>, linux-perf-users@vger.kernel.org, bpf@vger.kernel.org, selinux@vger.kernel.org, "Kees
 Cook" <kees@kernel.org>, linux-mm@kvack.org, linux-security-module@vger.kernel.org, apparmor@lists.ubuntu.com, "David
 Hildenbrand" <david@kernel.org>, "Peter Zijlstra" <peterz@infradead.org>
In-Reply-To: <20261207-work-exec-update_lock-v2-18-74de97910ece@kernel.org>
References: <20261207-work-exec-update_lock-v2-0-74de97910ece@kernel.org>
 <20261207-work-exec-update_lock-v2-18-74de97910ece@kernel.org>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Tue, 08 Dec 2026 00:58:01 +0000
X-Mailing-List: selinux@vger.kernel.org
List-Id: <selinux.vger.kernel.org>
List-Post: <mailto:selinux@vger.kernel.org>
List-Help: <mailto:selinux+help@vger.kernel.org>
List-Subscribe: <mailto:selinux+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:selinux+unsubscribe@vger.kernel.org>
List-Owner: <mailto:selinux+owner@vger.kernel.org>
Precedence: list

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] proc: initialize __free(put_task) variable directly in
  map_files_mm()
--

commit 62d00d9c0ef869226ac5eab4bb378cd1f2199e7d
Author: Christian Brauner <brauner@kernel.org>

proc: look up map_files vma without exec_update_lock held

This commit moves the access check and mm pinning for /proc/<pid>/map_files
links into a new map_files_mm() helper so that exec_update_lock is released
before taking mmap_lock for the VMA lookup.

> diff --git a/fs/proc/base.c b/fs/proc/base.c
> index 7685660c36241..b28bd6c57e1d8 100644
> --- a/fs/proc/base.c
> +++ b/fs/proc/base.c
> @@ -2228,18 +2228,40 @@ static const struct dentry_operations tid_map_fil=
es_dentry_operations =3D {
>  	.d_delete	=3D pid_delete_dentry,
>  };
> =20
> -static int map_files_get_link(struct dentry *dentry, struct path *path,
> -			      struct task_struct *task)
> +/* Check the access and pin the mm with exec_update_lock held. */
> +static struct mm_struct *map_files_mm(struct inode *inode)
> +{
> +	struct task_struct *task __free(put_task) =3D NULL;
> +	struct mm_struct *mm;
> +	int err;
> +
> +	task =3D get_proc_task(inode);

[Severity: Low]
This isn't a bug, but per Cleanup API conventions, __free() variables
should be defined and initialized in a single statement rather than
initialized to NULL and assigned later.  Here task can be initialized
directly with get_proc_task(inode).

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261207-work-exec-=
update_lock-v2-0-74de97910ece@kernel.org?part=3D18
