Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798039146;
	b=2FzJRTLXGCaTc/aux64KSlGZEg42yGR25xPTr3HifeONu3lPf0EP6V06CtOD1SZv3U0t
	 CgG1WoD+PqdY3Ai357gB1N4LRmiU2AnS1znrN/HZhqLayd9PssDVmxIuaaDVc84UmsYv5
	 XxFolflJRJer3/ZVSS9cTEHpjR/kH+zwTHuB9B2RwGJKA9bbvfQTBJkoqsZoHFvkQvUxx
	 6czHm0MHKgDu61SVYBBmPhspIptI0ClPDoIG1hX9cIdUmX5PsTuV9CsP0VpI7+SY8cDXg
	 15SWR92iO7a6PuWXydvUog1utaHqIkG5UQt/vJNmbSuTf3HQas8xvyCsRlv1VBUQzsA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798039146;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=tUdSV1y4uOS3RrW1aEkL4hcoi7EeH8D9nmIawurJPdI=;
	b=Qx8V5Z6q0V7grIvESLgLP6iZv8AOAXIOOT6A+T1lMXHX7JAYGebjR+XJHLreMYHm364j
	 Ya5IPoG3+bWSJ9kz9rOfITStUPLAcRPqzyxoxByvBWVeZiWgiw2+ngulNHgS4d2ZZsfXP
	 XdbU+ZulBUwojgQONkKfmmQZEt0myZOig8+XrMEoUjdCx1tzeVE7zi33ePBzdmMeQkw3n
	 ciigaBfUULriHI3cLCfs/OK3dbHixGGtFzqaLiIlAJArHKEcG62vu8qe7rtY7LSMFO9oS
	 mAMWQyCZT3pikQMf/Sa+pjF6zyTiNqDYzkXWkTnHxDxgWvQIymkp90TG7cSxh/xYhXw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=FamwRVrb;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 19702606A31A
	for <selinux@vger.kernel.org>; Wed, 23 Dec 2026 15:19:05 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=FamwRVrb
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C54D31F000D9
	for <selinux@vger.kernel.org>; Wed, 23 Dec 2026 15:19:05 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798039145;
	bh=tUdSV1y4uOS3RrW1aEkL4hcoi7EeH8D9nmIawurJPdI=;
	h=From:Subject:Reply-To:Cc:In-Reply-To:References:Date;
	b=FamwRVrbwXmNNXLORE21q4YzthLQfBOYrmZnK2FuK3E3IQ12lI2tHpRBgbqgRt6wP
	 doohOqZf2aO/hhr+ZgEvrnleSPHV1yhDgehLEuuq4e4Tu1SPZ6t9bsgWqZt/HZuKBa
	 ORkULr0Izj21a2eyCd/v2beRIvYdkFCisNsK83xWNHZuzJaXh7mfzc9teAGIqTGiRP
	 FWa7Qb4SQbbwDT4pO/4P/Jmg2a9JOB8bWg9yLBD9xEp+/EgyTGymraDL+MrwZRPd1H
	 FaDjkuv7wcdLIxNGsUAXvX7R+1Cr4gDaVffAsnICLB9pxOVmNOsdfHIGeglj6U2xEE
	 X6nXr39Ros4og==
Message-ID: <sashiko-outbox-286337@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: ping: [PATCH v2] selinux: fix memory leak on early failures in
  policydb_read()
Reply-To: sashiko-reviews@lists.linux.dev
Cc: =?utf-8?b?c2VsaW51eEB2Z2VyLmtlcm5lbC5vcmc=?= <selinux@vger.kernel.org>
In-Reply-To: <SDI4njJ3pOCDwW2UEt9i7R6LvvzF6-0E5dWunGHVAMFHIhhERolHmn2ZuM0MonCiRZjQUyLjX1TMs5d9y8SOs5NygKK9UCVejb84MQRQIYI=@proton.me>
References: <1mW6X0tPNm96HEZ6fqir_qxHi_C1uDySQ3V03u8turnxqzoVITBt7yfZjr9F6Ry5miS2Lxfy2uXIpoJF_mn1DBLYWPSJD2MoxKBMzCtjQp4=@proton.me>
 <SDI4njJ3pOCDwW2UEt9i7R6LvvzF6-0E5dWunGHVAMFHIhhERolHmn2ZuM0MonCiRZjQUyLjX1TMs5d9y8SOs5NygKK9UCVejb84MQRQIYI=@proton.me>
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
Date: Wed, 23 Dec 2026 15:19:05 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] selinux: ping wrapper breaks From override and
  Author/Signed-off-by match
--

commit 19b88e9c5172719f8eacb029eabbaf980438aa6f
Author: vaibhav agarwal <contectforbusiness@proton.me>

> ping: [PATCH v2] selinux: fix memory leak on early failures in policydb_r=
ead()
>
> Is there anything wrong with this, or do you need any help? It's been som=
e time since I received a reply. I know you all are busy with the holidays =
and work, and I also just want to say happy holidays to all of you. I love =
all the work that you put into maintaining the kernel that the world relies=
 on
> -------- Original Message --------
> On Friday, 12/18/26 at 12:34 vaibhav agarwal <contectforbusiness@proton.m=
e> wrote:
> From: Vaibhav Agarwal <contectforbusiness@proton.me>
>
> Three error paths in the symbol-table loop of policydb_read()
> jump to "out" instead of "bad" on failure: the size_check()
> on nel, symtab_init() and roles_init(). Every other failure
> in the function goes to "bad", including the analogous
> role-transition size_check() just below and every read_f[]()
> failure inside the loop body.
>
> Jumping to "out" returns without calling policydb_destroy(),
> so everything allocated so far -- the symbol tables (htables,
> entries, keys and datums, including nested structures) built
> in earlier iterations, the current table when roles_init()
> fails, and any pre-loop ebitmaps -- is leaked. The caller,
> security_load_policy(), frees only the sidtab and the
> policydb container on this path, and the policydb is
> embedded in that container, so all of those allocations are
> orphaned. Repeated malformed policy loads therefore leak
> kernel memory without bound, roughly 66 bytes per attempt
> for a single valid commons entry.
>
> Route all three failures to "bad" instead. This is safe at
> each site:
>
> * size_check(): symtab[i] has not been initialised yet for
>   this iteration; earlier tables are complete and
>   destroyable.
> * symtab_init(): hashtab_init() zeroes nel/size/htable
>   before allocating and leaves htable =3D=3D NULL and size =3D=3D 0
>   on -ENOMEM, which hashtab_destroy() handles.
> * roles_init(): it frees its own key and role datum on
>   failure and inserts nothing on failure; symtab_init() has
>   already allocated the roles htable, which
>   policydb_destroy() then frees.
>
> In all three cases rtk and rtd are still NULL (initialised
> so at function entry and first allocated only after the
> loop), so the kfree(rtk)/kfree(rtd) in "bad:" are no-ops.
> "bad:" is already the error label used at the top of this
> function with a fully zeroed policydb, so destroying the
> partially built one here follows the existing design.
>
> Testing: reproduced in QEMU (GitHub Actions run
> https://github.com/thisisforlearn/kproof/actions/runs/48776777043):
> 100 single-write loads of a crafted 65-byte policy (valid
> commons entry, then classes nel=3D0x10000000 failing
> size_check) each return -EINVAL; on the unpatched kernel
> kmemleak reports the leaked policydb allocations
> (common_read/str_read/hashtab_init + policydb_read stacks),
> with the fix there are no predicted-site hits and the
> -EINVAL result is preserved. checkpatch --strict: 0 errors.
> Harness: https://github.com/thisisforlearn/kproof
>
> Fixes: 9f515660c829 ("selinux: check length fields in policies")
> Fixes: e0ac568de1fa ("selinux: reduce the use of hard-coded hash sizes")
> Signed-off-by: Vaibhav Agarwal <contectforbusiness@proton.me>
> Acked-by: Stephen Smalley <stephen.smalley.work@gmail.com>

[Severity: Low]
Because this patch was picked up from a ping reply email, the "ping:"
subject prefix, conversational text, and forwarded-message header are
embedded in the commit subject and description.

This also leaves the in-body From: header below the ping text, so git am
does not override the commit Author.  As a result, the lowercase Author
name ("vaibhav agarwal") does not match Signed-off-by ("Vaibhav Agarwal"),
triggering a From:/Signed-off-by: name mismatch warning in checkpatch.pl.

Resending the patch cleanly without the ping wrapper (or pinging in a
reply without quoting the patch) will let git am apply the in-body From:
header and keep the commit log clean.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/SDI4njJ3pOCDwW2UEt9=
i7R6LvvzF6-0E5dWunGHVAMFHIhhERolHmn2ZuM0MonCiRZjQUyLjX1TMs5d9y8SOs5NygKK9UC=
Vejb84MQRQIYI=3D@proton.me?part=3D1
