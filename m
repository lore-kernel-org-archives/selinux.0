Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=79.135.106.29
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798024294;
	b=bpRrO7ME+To/ePuu6SSY8qTpqaug8Vck0VR5ZWbFzWGpPZZICZm3Dofp6cMfGUKVkod6
	 ONXsP0+gYi5J106OeK1DKo0IRI81rd8r1oKIjTTfxLv5rhu/prhJATI8JJJkDea9nLZd5
	 AJ4OZzO9vxcxq6O+kVyOMGnfgIHlddlMRJO20vnk+OmRaPnxMK++NNz7iKzCyuXfyBbZZ
	 7pjBX/OmRTxg4/YpzVKRKHQuJaZc7s/cpwAP/ubqtIAiWEbzPoM/LeZJMo6pYLrLk/yU6
	 V+zOlvJi8s3/6WBd9wICrF6UeqbU/ooyau21cS9rsi6wuXThtc8yuv0pfLggOK5fWXw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798024294;
	h=DMARC-Filter:DKIM-Signature:Date:To:From:Cc:Subject:Message-ID:
	 In-Reply-To:References:Feedback-ID:X-Pm-Message-ID:MIME-Version:
	 Content-Type:Content-Transfer-Encoding;
	bh=2zXejICtIEKkQ6WjkGAIUWSsTEc4JH1I8M2oqDHfoXc=;
	b=oIN3F3gQatXbmV76I2Yv7051u+Zky9bV1imAIhWYPzsUHWTyfATjvCIuEWWL2WdgTHCt
	 YSuhYZxBikhz8YDmPthztXiobjBvR+pWawo3PqzqvBcjE/wZ+mUhQPvcwKuEwKX8YgiEE
	 MOfp9n+qBi2yivvEZtDk2ebXb4hMtXtQKjnPHeS3kT/gQAIUDVyTqRnyunpaQ1KnVBWuL
	 oFySeuGYPJ+tRuSOFdBmM3a6vOs4uX/6aKWv+Uko1lg0bKxuCyoXBfGBj0szubT2s7rSQ
	 gaPwMHfC0MEX4jai6iD1k2CG6ETpKu/nTN0jfQpNCHDds7jKU6q8VDrN6Xi79tywQYw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=pm.me;
	spf=pass smtp.mailfrom=pm.me;
	dkim=pass header.d=pm.me header.i=@pm.me header.a=rsa-sha256 header.s=protonmail3 header.b=Ib7BrdcK;
	arc=none smtp.remote-ip=79.135.106.29
Received: from mail-10629.protonmail.ch (mail-10629.protonmail.ch [79.135.106.29])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 51D18606A31A
	for <selinux@vger.kernel.org>; Wed, 23 Dec 2026 11:11:33 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 51D18606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=pm.me
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=pm.me
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=pm.me header.i=@pm.me header.a=rsa-sha256 header.s=protonmail3 header.b=Ib7BrdcK
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=pm.me;
	s=protonmail3; t=1798024291; x=1798283491;
	bh=2zXejICtIEKkQ6WjkGAIUWSsTEc4JH1I8M2oqDHfoXc=;
	h=Date:To:From:Cc:Subject:Message-ID:In-Reply-To:References:
	 Feedback-ID:From:To:Cc:Date:Subject:Reply-To:Feedback-ID:
	 Message-ID:BIMI-Selector;
	b=Ib7BrdcK2lYyKDLYEYI/Sb6XgytDW701ucqpe5V1GMIxeCo8emT6VCzNlG8yw2z8H
	 6Dwrf1tJK6qY9Xiy9dqcES+AS1nxGGDqDVXU93/4XHOiHOUlE7v/y1yrskzxxO8Fid
	 jJn+tDJwS4XeTRVvtYp6MAFqXO5d5neAd02/mxLJ9YwVs539e6wEvAWILc0R9GF0ut
	 y8SQVOWwPtZL/l5O+FEqzFWpjFBs2kU4f76SagwoshKrtvX3sCOBF/SAKbTC6aYDE3
	 uMEpDASdvS4Du8OIjgDfGRD+DKziNv+ZITw6EJG7/EfMAk/p+0XlOVy5vwoMz/9iQD
	 VSzW4WJpSS2gQ==
Date: Wed, 23 Dec 2026 11:11:28 +0000
To: "selinux@vger.kernel.org" <selinux@vger.kernel.org>
From: Dennis Lamm <dennis.lamm@pm.me>
Cc: "simon@lime-technology.com" <simon@lime-technology.com>
Subject: Re: [BUG] libsemanage: failed policy reload leaves the new files in /etc/selinux
Message-ID: <fcCPUKk7E9fYSYnJ21CCizei4SALJaHzIz0lnQ6A4wm-bZgSHNMZ09qVBbEe4fSGbtRHlZHkrNAc0b9OEazWTjhx1rPQqQn1eoAru7YaYZ0=@pm.me>
In-Reply-To: <RzX6GChTx22x88vpi3kWYTBgzUiK_761J-b_FESeUZAdAh-EO_Slqtzi6vZ93uNVwgbgSZHi7vyM2cM8JIDjJeOoKq-8udDjdZBjuCzEowg=@pm.me>
References: <RzX6GChTx22x88vpi3kWYTBgzUiK_761J-b_FESeUZAdAh-EO_Slqtzi6vZ93uNVwgbgSZHi7vyM2cM8JIDjJeOoKq-8udDjdZBjuCzEowg=@pm.me>
Feedback-ID: 144620015:user:proton
X-Pm-Message-ID: 630629b99c8a6a08470920d7bcdf290b1039c0c9
X-Mailing-List: selinux@vger.kernel.org
List-Id: <selinux.vger.kernel.org>
List-Post: <mailto:selinux@vger.kernel.org>
List-Help: <mailto:selinux+help@vger.kernel.org>
List-Subscribe: <mailto:selinux+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:selinux+unsubscribe@vger.kernel.org>
List-Owner: <mailto:selinux+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable

Sorry, I missed that this is already on the list: Simon's RFC patch from
the day before covers it, and Stephen confirmed it there:

https://lore.kernel.org/selinux/010101a297cc5886-c0311165-7058-4211-b00b-7e=
2bc32a84f8-000000@us-west-2.amazonses.com/

Please treat my mail as a duplicate. The only thing it adds is the
secure_mode_policyload case, where every reload fails, so semanage login
and semodule leave the new files in /etc/selinux on every call.

I can run the next version of the patch against that case on RHEL 10.3
if it helps.

Dennis

Sent with Proton Mail secure email.

On Tuesday, 22 December 2026 at 20:06, Dennis Lamm <dennis.lamm@pm.me> wrot=
e:

> Hi,
> when the policy reload at the end of a commit fails, libsemanage rolls
> the store back, but the new files stay installed under /etc/selinux.
> semanage reports an error and shows the old state, while logins and the
> next boot use the new one.
>=20
> I hit it with secure_mode_policyload on, which refuses every load:
>=20
>   # useradd probe
>   # echo '(type probe_t)' > /tmp/probe.cil
>   # semanage login --add --seuser user_u --range s0 probe
>   # setsebool secure_mode_policyload on
>   # semanage login --modify --seuser staff_u --range s0-s0:c0.c1023 probe=
; echo rc=3D$?
>   SELinux:  Could not load policy file /etc/selinux/targeted/policy/polic=
y.35:  Permission denied
>   /sbin/load_policy:  Can't load policy:  Permission denied
>   libsemanage.semanage_reload_policy: load_policy returned error code 2. =
(No such file or directory).
>   SELinux:  Could not load policy file /etc/selinux/targeted/policy/polic=
y.35:  Permission denied
>   /sbin/load_policy:  Can't load policy:  Permission denied
>   libsemanage.semanage_reload_policy: load_policy returned error code 2. =
(No such file or directory).
>   FileNotFoundError: No such file or directory
>   rc=3D1
>   # semanage login --list | grep probe
>   probe                user_u               s0                   *
>   # grep probe /etc/selinux/targeted/seusers
>   probe:staff_u:s0-s0:c0.c1023
>=20
> An ssh login as probe then gets staff_u. Modules behave the same way:
>=20
>   # semodule --install=3D/tmp/probe.cil; echo rc=3D$?
>   ...
>   semodule:  Failed!
>   rc=3D1
>   # semodule --list | grep --count --line-regexp probe
>   0
>   # seinfo --type probe_t /etc/selinux/targeted/policy/policy.35 | tail -=
-lines=3D1
>      probe_t
>   # seinfo --type probe_t /var/lib/selinux/targeted/active/policy.kern | =
tail --lines=3D1
>   Types: 0
>=20
> So the next boot loads probe_t, and the next rebuild from the store drops
> it again.
>=20
> If I read semanage_commit_sandbox() right, on a failure of
> semanage_install_final_tmp() it renames the store back and calls
> semanage_install_final_tmp() again, but that copies from the same final
> tmp directory, which still holds the new files. That would also explain
> why every load error is printed twice.
>=20
> Reproduced on:
>=20
>   RHEL 10.3, targeted: libsepol-3.11-2.el10, libselinux-3.11-2.el10,
>     libsemanage-3.11-1.el10, policycoreutils-3.11-1.el10
>   current main (3c3bc3d) on the same host
>=20
> Thanks,
> Dennis
