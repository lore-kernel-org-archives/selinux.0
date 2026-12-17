Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.169
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797539648;
	b=vR2CsfdrgkyuySUpWIjjSeUGh0CGvzcdufJMYNO51UMTLFYTr6BwB3SpnQnmSuNJcFLj
	 HOXpf6yqHnKF4jufsJqCzmm8iA+OShoHzMbu77onISY+fUUbw//N25mtzw5M+rrFyW1QK
	 dOvgkJCmKbDhkIeoxUf4TANxMZ55bRouyJOidLcGlQAbTS6BJygRUiO+fbMzdO0PyicPb
	 7dpfhxDSy8KRi0VX/suHfGPwwRW50Ouy1elf8L/HfQY4tgKI1fXSf4Axk1SYxwhMNfqAD
	 IWG8bf3RrgKphVe7SJVBHF9SzE9scp2qx7DHfvDhwu/8jm7ncNX24zG/QvYdH66ZsTw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797539648;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:MIME-Version:References:
	 In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type:Content-Transfer-Encoding;
	bh=baE/NTpLOBNqKeiCzHLFGlvmYDsnON80vfrU4gE3Mxc=;
	b=BKA8ZP3dLR2Vy/AEBKaDataxZMHPHJ5SXfjac4HaqaC55l15oyR8fL8QfNeLySJGAfjj
	 HZ7iD+QfYizHKtrX9cX8P8H8FB8DDSYyVIFA4XerJBgK5K0hXtAVJW+b0HaJZy+ypRjZX
	 uGGWmd0xTBzSC5YA5RqVMKfjOVNjAm7xCluGkwmGCRWKgELczdnUSzBVpiKh2Ig0vj17c
	 a4kG5vxPTYZushs8OFaAJbx1rX6jIzwBbmptMdpPOB5+eMY+ogxOTiEx/1tI8MQFTBakb
	 SrU7UKy+TGfGDzl74B2a1llC5pYj4tW5b7yHi0uYV9ILmSqSOYieMtNFRrNvcdrE8OQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=EZ7fIRb0;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.169
Received: from mail-yw1-f169.google.com (mail-yw1-f169.google.com [209.85.128.169])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 63B5B606A31D
	for <selinux@vger.kernel.org>; Thu, 17 Dec 2026 20:34:08 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 63B5B606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=EZ7fIRb0
Received: by mail-yw1-f169.google.com with SMTP id 00721157ae682-8b335eeb340so11302017b3.0
        for <selinux@vger.kernel.org>; Thu, 17 Dec 2026 12:34:08 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797539647; cv=none;
        d=google.com; s=arc-20260327;
        b=rP2dWza1z3+Za8TQN+jsOV7eodHrRps2TEgFR1TU5+jXtBYWg+9Brs/YA3+HICHYoQ
         FLyIIS4QA2O4BaAYUjCk3ZTt3PjT9YUxi852w/QdfnpKeH2/ovOe2+xiPPt74KysKI7G
         81rRvPHRdB0UmQdld+ySuZwo6ZS5KzIi232uo9BQiqRxGsOq+mMlxpN2GfttSxmRYo+h
         byPAf3wp1R3Gd1flzmUKqLWs+ekWj2SpZOcGZTAZgZmxJAlMlF8W2bfZpSsbn2MiUZr4
         4pWrTXn3KAM6wYASIYV9OpuK7nVb6QBPVaILWwCrki3QTNrGGyqBXtobk2iI8ugyqfdH
         cnmg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=baE/NTpLOBNqKeiCzHLFGlvmYDsnON80vfrU4gE3Mxc=;
        fh=oY3YJwlQJe6qc1tfsT1YP2sL1SDhL9BUcCb87gGht54=;
        b=i2A3ATEGNSM0e/hxaJUP0dZbX7+6bFSSW4UfSDPkAl/7Xf81q1VQdOqh7yERUc6hHh
         hMC/M5ceNx01aCkFK+HDP1NunJWpzyDDCZuYk0QrERHtU2aQv8KUrRTseNWkP4Xg9YOq
         qyp5R9+W39/JERomLwWEt4+Eh1AFwdZ3PI5t9irKceoayDw9Flodlu2UDvYZj/FFpoec
         qXnaLB0VP0qjvKEk7KPyIj2HY0qXgsPcbbyiJZhNh8t8JeRdu0CbqQyfmowOeNB07Fsr
         YQHcoYkxSRG+zUKvOsEiqyxUVbv+jd2pmcmjoY+ZrEpipvvSpdMJF0TvUXQ3IWUXHRlY
         dN+Q==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797539647; x=1798144447; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=baE/NTpLOBNqKeiCzHLFGlvmYDsnON80vfrU4gE3Mxc=;
        b=EZ7fIRb03wYH4hy1ksuZJciWOugcqoaRkgt/zarhUL/OPFfOkI7C/wOyflcP723ZNY
         RydbgFTh/4RjfhiN4vL/NIgt1xf3yvfgaOF6OW740kFAniRhMHORjjq3hOeS9PkVoFCY
         i1k8qbtmpAN/p6d4XdYuGCUoSjBTyeFekwmdXR9y8cbunIVL0m3iwl/7kG8CCf9rPqZs
         03g4EwhM81g2rFRauJTeXNyYMVjexJENGjHLCyOdIrZtyvS41IGx8yoQsSEok79URtbA
         fzpbF6UX6lumSjt4Uwlbjt8gW26JF8cZg9qkwVhVeS+DqQ02W5VgX5dA0Pgsl0o7jurr
         wkzQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797539647; x=1798144447;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=baE/NTpLOBNqKeiCzHLFGlvmYDsnON80vfrU4gE3Mxc=;
        b=a0qSjxOWhkS5efL2bD455dwi5JULbZR+Ubiixm+uGCT0emnvELzQsc11jwiGwHy2XL
         pKdJ4t6RWMKpvHrfNBnEQGSf1RmumQ8WMzZ2Yo+tIuZtN8oAA4B/hUg5yaU5QeajlMXc
         0uClXKXcP8loWw9W03o6OvZqkHU6wGkMhwiTpPihxdpPXu87xpXXryDV4eWrgGJmRy3U
         +QNXVNBX3ZsDQ0wA3GtunlsGFAzrmHU8t79g5Xjps5At7iJPUym4mJwq4z7tlMZspW3Y
         99YJNQRTniGU5p1s+TiZEvRROwuMgWPnzOj0Aprtxm8biKI/fKGYx5pOgwVOy+ZIi/li
         asmA==
X-Gm-Message-State: AB4q+uF77FcDH/5UALH6fvCkMGcT/UH3NqBJcTa/F//wCWqqoIHOSudZ
	mdtHU0P5/JhKdbRnJUEnvFE2F+F8OobsIvZUCrIzEfshcSLl7l8ouNg4IYUsLPZSX3kO2BXmgt/
	bA5rxxrbi+pY1VbZtyYbxu0lwAm8WaNWavsLC
X-Gm-Gg: AZFdTZeaXwNJPbDn4ZyLbt28RhjyvuhUrnMf/yWHFn//4lOYgDZOHI1YwX2HqhX5L4+
	VndvMk0YmheBUxGaXZ04yupOo2V4ewlpbsoQKYid6COwLfLHUwL5uxq5G16ukO2vy57FS54UnrA
	gCXojouHVabcWhXHat1O9gvzVaYZhReV6CVjhrSPqF9o8cICWlAYWnLYoogtSwCYyK/TwtTgncT
	ku+JHg12fHkxG0CPJjo6jjjDN/8TVaOg8OoniCSsqVTf9SJfdY+Q13kHWlX4R4k5ozQoDTNfCbE
	ovw1ZXeGYKdS1n+YQyWF+bwtrUJFfpB4/xWbWfv+Ogb9Uqjf1FyESuORJhYt5ZIzUGMsma1jfxv
	0Ehq8OE9ZzAom7tAyEi8RcFwDVaDZ1VXX3n/sogH12FeEQlfZAxH05aZ2O6L+4BGCsN4fHsS3iV
	4ccL9iQZnW2M9bPTupoJmQj21jhjUW1n+FDYkh2b5ZgRtt0yEjxBzkmlEWobVMgaaR+vslTViXU
	qqa0kEl
X-Received: by 2002:a05:690c:e1ce:10b0:8b3:416:b1cf with SMTP id
 00721157ae682-8b7d8a04594mr8500337b3.49.1797539647540; Thu, 17 Dec 2026
 12:34:07 -0800 (PST)
X-Mailing-List: selinux@vger.kernel.org
List-Id: <selinux.vger.kernel.org>
List-Post: <mailto:selinux@vger.kernel.org>
List-Help: <mailto:selinux+help@vger.kernel.org>
List-Subscribe: <mailto:selinux+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:selinux+unsubscribe@vger.kernel.org>
List-Owner: <mailto:selinux+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261217191954.1939776-1-stephen.smalley.work@gmail.com>
In-Reply-To: <20261217191954.1939776-1-stephen.smalley.work@gmail.com>
From: Stephen Smalley <stephen.smalley.work@gmail.com>
Date: Thu, 17 Dec 2026 15:33:56 -0500
X-Gm-Features: Aa3M54pzN3uMsldp7XKqpLf06iSUbUBzTo7Nb45GyFdqOlSS-mw6OSZpuIrZLtw
Message-ID: <CAEjxPJ75Z1B9iLUTCGyGyHetqqhHPk1kaqoeVwVvdiLx7D2Ayg@mail.gmail.com>
Subject: Re: [PATCH v2] libselinux: do not advise re-creating the class
 mapping on policy load
To: selinux@vger.kernel.org
Cc: plautrba@redhat.com, omosnacek@gmail.com, jason@perfinion.com, 
	jwcart2@gmail.com, cathy.hu@suse.com
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Thu, Dec 17, 2026 at 2:20=E2=80=AFPM Stephen Smalley
<stephen.smalley.work@gmail.com> wrote:
>
> Since commit 784b029c3ffe ("libselinux: update man pages for userspace
> policy enforcers"), selinux_set_mapping(3), avc_has_perm(3) and
> security_compute_av(3) tell applications to call selinux_set_mapping()
> again from a SELINUX_CB_POLICYLOAD callback, in case the new policy
> changes class or permission values. This is neither safe nor necessary.
>
> selinux_set_mapping() replaces the mapping without any locking, so it mus=
t
> not be called while other threads use libselinux, and it leaves no mappin=
g
> at all if it fails. Applications are expected to call it only during
> startup. Policy updates do not change the values of existing classes and
> permissions while the system is running; a policy that does so is only
> deployed across a reboot. An application that should use classes or
> permissions added by a new policy can be restarted.
>
> Document this, and add a THREAD SAFETY section to selinux_set_mapping(3).
> Also drop the statement from the other two man pages that the values may
> change across a policy reload, and qualify "no shared userspace state" in
> security_compute_av(3), as the functions share the mapping.
>
> Reference: ANT-2026-35UAFHO2
> Signed-off-by: Stephen Smalley <stephen.smalley.work@gmail.com>

This patch is merged.
