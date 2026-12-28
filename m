Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798474168;
	b=zYzO2nAm3W8rAyjY7G6MsDrWq4NeLtsxdXJKfHWf4jjX1JJce2rbZurAuDK191gPE/7/
	 Dta5lzIX/L+pN3TqwgVJX+JGxlLN5LvzlTa57r4R+quR1QnJ6bkPj83H8XqdYt1ViZYu6
	 HcpmBAL1lvij6nevNBifuiARpC5mIj6B4pJJD5kZw6lEu5k8wNk8JzIdgkhwl6yOAFbzp
	 z5Zduia5ccisNrgLuVIyUspTklVaBUtp/4OcmJG+ceDPftYNG7dXxVSxMmTPBMvt33LDL
	 zliZLpOBI9RnaUGNej7KmpL7YF3qGgWomXsf95PWUFWOgiuCGH3iJL+/GlIvgOnXi/A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798474168;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=wjUIImN7FB40Z1Cixib2u+MwVOc7WKmk/PsseDmlrlQ=;
	b=v/uMX1oX41hA2VV75xqxMCwLxbpRu9Ymz+DXttsHefn8/LzXoRF2Ktb3hB9CuAJricch
	 tfmFF+cUOZmNDfz89O22icG5o/RcGRzR13vKO6XwkKZHQhoIZqnc/DuQFpwTDKhevcf2u
	 tdgBm5Hoi63z79DN10y8MY34xsgbVfWqXRqHLy9ugoZEbxw0CVbcs/SUidsHqRB6kNL5x
	 cCJUIrSnBpCd6QEN7mCd3cOmmWh/O2EBnzMvlNpz6ZvA2zYu0wXE2x9lvmshbJsIvcmv8
	 NvxUnpBg8Ozk6dV87mXxxTOmKSTQy/nDLHCJYhs3Qa1I0cwk0T1OMbvpuUSbkotU26Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=CCM91Av9;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 15FD1606A31F
	for <selinux@vger.kernel.org>; Mon, 28 Dec 2026 16:09:27 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=CCM91Av9
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 9B2CD1F000D9
	for <selinux@vger.kernel.org>; Mon, 28 Dec 2026 16:09:27 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798474167;
	bh=wjUIImN7FB40Z1Cixib2u+MwVOc7WKmk/PsseDmlrlQ=;
	h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
	b=CCM91Av9LbB9t7TpuYn2cfyeTlSpHLYk9+JuPNGWO4g8gwIrQHCknjVnpwTadHSyi
	 FrrfneTw5Fg9eJ4/LjIo47WXlRdd4zJXQIRGgcNQ+ndX2aR8YcW9HqfpVdpK8wQ0dN
	 tY2czRRK8kSy1fAwTdNLGEZxl+O/77PxTOMyc8KyMSbosManNFQQKQgqJDe2UNyGty
	 Ch3zrHsFd7W4z8UA9ty/wxwWaVO53iPMsOKOAohUnUf8pRzWN0krhx894Ibk0IDAH1
	 trYF187q5QJ+AGjnZUTQEMq3lyjLh0W84LhTzkJ6jlG0HF7Ab87FUla1zyi6+gBO12
	 6eNv6J82N0VXQ==
Message-ID: <sashiko-outbox-290607@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v4] selinux: revalidate permissive-opened files after
 enabling enforcing mode
Reply-To: sashiko-reviews@lists.linux.dev
To: selinux@vger.kernel.org
In-Reply-To: <20261228155325.1782-1-gofursp@gmail.com>
References: <20261227042032.1055-1-gofursp@gmail.com>
 <20261228155325.1782-1-gofursp@gmail.com>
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
Date: Mon, 28 Dec 2026 16:09:27 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] selinux: cache_gen bump permanently demotes open files off
  I/O fast path
--

commit ce8f3e7b1e6c201c6c824974f0327ac0fd5290e2
Author: gofur triad <gofursp@gmail.com>

selinux: revalidate permissive-opened files after enabling enforcing mode

This commit introduces a separate cache_gen counter in avc_cache that is
bumped on both policy loads and permissive-to-enforcing transitions, and
returns it from avc_policy_seqno().

> diff --git a/security/selinux/avc.c b/security/selinux/avc.c
> index b91f914d292e5..ccf6f403fba6d 100644
> --- a/security/selinux/avc.c
> +++ b/security/selinux/avc.c

[ ... ]

> @@ -576,9 +577,23 @@ static int avc_latest_notif_update(u32 seqno, int is=
_insert)
>  			       seqno, selinux_avc.avc_cache.latest_notif);
>  			ret =3D -EAGAIN;
>  		}
> -	} else {
> -		if (seqno > selinux_avc.avc_cache.latest_notif)
> -			WRITE_ONCE(selinux_avc.avc_cache.latest_notif, seqno);
> +	} else if (!seqno) {
> +		/*
> +		 * seqno 0 is the permissive->enforcing transition from
> +		 * sel_write_enforce() via avc_ss_reset(), not a policy
> +		 * load.  Bump the cache generation under notif_lock so
> +		 * concurrent enforce writes cannot lose or roll back
> +		 * the increment: state recorded before the transition
> +		 * (file pseqno, task AVD cache) then no longer matches
> +		 * avc_policy_seqno() and is revalidated under
> +		 * enforcing mode.
> +		 */
> +		WRITE_ONCE(selinux_avc.avc_cache.cache_gen,
> +			   selinux_avc.avc_cache.cache_gen + 1);

[Severity: Medium]
Does bumping cache_gen on a permissive-to-enforcing transition permanently
demote all already-open files off the selinux_file_permission() fast path?

Unlike the task AVD cache, which refreshes its cached seqno on a miss,
selinux_revalidate_file_permission() never updates fsec->pseqno after
revalidation succeeds.

After a temporary setenforce 0 to setenforce 1 toggle without any policy
change, every pre-existing open file -- including long-lived descriptors
opened in enforcing mode -- falls through to file_has_perm() ->
avc_has_perm() on every read or write until it is closed and reopened.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261228155325.1782=
-1-gofursp@gmail.com?part=3D1
