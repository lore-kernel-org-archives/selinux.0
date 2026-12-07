Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.42
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796659755;
	b=iHV+rJarEsB6pH3QAWATWDHDJMzgCO4c0ATndiLIKLzVVVUeNQwiBSBNOi49/LintrZj
	 +Z0wsc3L3i/oA9LL8KOV9qTEhU8hNEAuc3iWWuES8bqCtLd8EarqRpIpwP5O/WMZ1q23b
	 W7wUAXuARhGdgt989/fmMeiyiwp/3Zr0nW+HBzGjA3owr327X6IiAD5OfarpzjVXKscrQ
	 12I9WGD+DieDIk6upMJI+v4OC1/M1X3USVxPwZQxDV0y9ujqgSrxrI4niMlQWD3LBRDMw
	 JK84Q5a3ODd+s2HP6JboUIZH3nJofCXdvgYYUIrrRRIYUmB8HcNKvIBxS9iRQeUXPSA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796659755;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:MIME-Version:References:
	 In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type:Content-Transfer-Encoding;
	bh=Uezj3JQz3Who/VtdeNzCXzNYE5xUuXsGYl/UYGdvQfM=;
	b=JwZTNf3LfZrZBj7NPsqe/RCAEjoBceWPUjf2i7KYt4imB57n1/YpbV8XdIHrYqKF+SKX
	 7K4HTPwJOJrwoj9xIsj9Xpa3zEAV2860O0Fl1NcLrIrrw3q6Fe3VXy7+F2TIOv3UQyTv/
	 dRX16KGuQVn/SbQR0cAwm5X77pTSAyFD+W0bL1AQpKH0/p886bAblOqs1RiAgqq4Ta/W1
	 InuUeCg/y8258h4dpAvznEq/oktoPu0By7YHISMLAvu3my6G1pWP3c2poxFvSvKxf2roZ
	 ystNDyRwPlIo2rmSyIsICUNvr1ehVXZ8s8ceLTSuvux+fw0eG71ggkC3BgqKCCLowKg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=W7FUqUc8;
	arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.42
Received: from mail-yx1-f42.google.com (mail-yx1-f42.google.com [74.125.224.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B7BAA606A31D
	for <selinux@vger.kernel.org>; Mon,  7 Dec 2026 16:09:14 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B7BAA606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=W7FUqUc8
Received: by mail-yx1-f42.google.com with SMTP id 956f58d0204a3-67da564d9f2so3869438d50.1
        for <selinux@vger.kernel.org>; Mon, 07 Dec 2026 08:09:14 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796659754; cv=none;
        d=google.com; s=arc-20260327;
        b=h7GCSVNL2MK3EsI8bGcQdJbZOvcNDCnoUMUfaloLUY+S3N9X0YOLmsav9op3iyYB9f
         /vODxCkIHOObDzWEKko7D9kA7xVqrOyyMqIYa33kQbXzukOCOiE/UXpu9jmc5yZ+hjVE
         aLIyuEug7Melkcj8+STaRodo8k4Qo23AWPzSl+ARyLZMXC/wzZPMUI/mq9++w0Q39LYv
         cRapOQMnFEtW+H/bwFHaDNwTF25cYgpQhiYosToEBFefqf4u3C8ugfP7AnXwzPXdL9qa
         sezB7cfZNuLfDDOuQxgV0NAgNpvom2OCXJE/I6KJgo1KbCwsDFgFmxryQMLBdpUtpJ1T
         8XLA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=Uezj3JQz3Who/VtdeNzCXzNYE5xUuXsGYl/UYGdvQfM=;
        fh=iL8rwutMMxTF4dZhTlkU/O2I7iBj9Ylp5mV3tV4+Lcw=;
        b=HhasNU74KUfIz6ndTxuosEHDQM4R+iwwDfZlru5bfu8bPoYN3Qgk7miGMOG+dIi0Vj
         dWVLzvcO3Xc24SKe2cadOIMwVnkjABTPbFcKyo67c2koI+lqZopTaL40gCA+MgM7/6W0
         PGGkD+HmWzjsdRR/VfAuoT05pzhEYwwJlmbGDlkNAtbxIwr9aksGxJoJdgzQtZO/Ul2/
         iG2LjjHNvOAr4DD1CkBqHM6LWcztzQNGhlr5Lgo4cHt22wQAtX7aN+XKdXNDwsYSl97m
         HmcRMSJxjVY9Sq6uniruPG8vptGQyGA71kvK5IM64A6pbplKqIbqSRR+ZWsGgvpbh+bq
         HyJg==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796659754; x=1797264554; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=Uezj3JQz3Who/VtdeNzCXzNYE5xUuXsGYl/UYGdvQfM=;
        b=W7FUqUc8bFaqlDaGQ2lkVAyOLVgzYTlChpYBSumXEKtjehF0v6E1L936xAfgP8lM/7
         3f2FFXOGiFj4GRUL9s5RErmnqIvgrPLR+Q4a6HfDXXeJvD+DsAcDMssk80GiC5G0h/wF
         Yxysi0+tXBtKHt9Ahb+WK3ZZV9XDNXOztn8l8W1buqKFsTqLTrufgaUUFL9ZfgFYMAYm
         O+iPSDGkPImlGV6lLYkOsdm/2lDl5qL0MZiLjOg1job0G0lk0HiB05rQCUfvcrMsUta/
         Xf72Qv6mZmguUe1HgjG+CFwLRZiFg9Wx1zafmvu1c7GFG+ZL9lZpjA7oSf4QYyX6ZiDl
         thHA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796659754; x=1797264554;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Uezj3JQz3Who/VtdeNzCXzNYE5xUuXsGYl/UYGdvQfM=;
        b=fHx/Z1b6KwtuGNVeTQK+T11N3ra7BOWE9j+PUSBBmE5V48OgEYBRT836DuqAKfkpIP
         83vqQ5PHYs24Jz3+1bL2wlkpyZzjM0qAC3GMSjAhi6nwO6LN0je/pMcYPc8hJOE1P6lT
         7PiDk8STV1M1aVG3Z8IPcsvXZjJ5qHG07huD7pBXIsVzr9U+vHc8mh+an6TeySCov3cY
         eINiLxZ9IGVJSWScrEHfxJWJ7Dnc6hmjMHfcWVWgmdDZgdFL+AAFBeZTmaB+O7WnlV2I
         XiyYB5m0VRKKYXgSV+mLo8Jlxr8xGJanCAcUfuYZzKIiKL5pzKu8+T3DcIQoRjS1BNqn
         V3/A==
X-Gm-Message-State: AB4q+uETEI1BgRkZ04K6rIB54gtxSxF7CoJhOqVChluKJt+v7rPPOr2x
	QF/aX4Er62tseVT04+dDox7ryNTqMaUUqNDhHW9Z7x6CqeVHx5MmS5qwzaBqd0rdcAVvabrF4qR
	8ZZNl6hFwD2QhpcuR+IS1cqsJ8KfU63bBu0Ak
X-Gm-Gg: AZFdTZdvNYtjbGZAIjeFXLcu6m0MxpAQa4xYR++vHxkbAHbkYn1nD+05chql5f51rW6
	r1Qbw6incPD6V4Kv9nD7EZ2FCCLZOAKg2gS9o6Q/of2rzeq/6UM6T8nyBFH9gYR6axnBnrdYerw
	SRxs5zW51RsvOd8s+lJPBG31RoNp+rfBtj4aLhy0/vGJyZRYC6BjSnZpjz8lh4Wo6j0f9Nq2Rbr
	suGu5Uv9QS0uJzFiBQ/GDJHbZGv+KmjUZVFqg4lt/t7sE4jwq1I4ZgfMP0V69JmKffLS6TDJsl5
	+jEqUNMzSitLAQNbA3/DdfI3QFXE3QK16U6L1JgUvVSK0/gkPPROpHPjVbzayW3Z5B91Df2HMv/
	uSvhoXC7R5eJB7y/vlbsx3CQiC+4WW86yRq2mSlo/g40fYOFXwX/2IWfImbY//5NcM6bqFoMitx
	/RDt8L6Q+PB0JyBtg5B5YVcLrJYFO3F7+XHWweESBadiBJ7/f3HZnvV3u+7Q==
X-Received: by 2002:a05:690e:43cc:20b0:679:ad30:eff3 with SMTP id
 956f58d0204a3-67f72418e5cmr3026155d50.64.1796659753828; Mon, 07 Dec 2026
 08:09:13 -0800 (PST)
X-Mailing-List: selinux@vger.kernel.org
List-Id: <selinux.vger.kernel.org>
List-Post: <mailto:selinux@vger.kernel.org>
List-Help: <mailto:selinux+help@vger.kernel.org>
List-Subscribe: <mailto:selinux+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:selinux+unsubscribe@vger.kernel.org>
List-Owner: <mailto:selinux+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <CAEjxPJ7zg-CAV1Q8SDc28jqfD1EwbF7qH97BY1MH8AycL-m-KA@mail.gmail.com>
 <20261204222139.1488541-1-vmojzis@redhat.com>
In-Reply-To: <20261204222139.1488541-1-vmojzis@redhat.com>
From: Stephen Smalley <stephen.smalley.work@gmail.com>
Date: Mon, 7 Dec 2026 11:09:03 -0500
X-Gm-Features: Aa3M54pFIZOVqY6L3hjefHBiXRWItyAOGWM9Nh4X7IT4MfPBbWelUslH_2JOA2Y
Message-ID: <CAEjxPJ49c18-UzMcqizLKmUwtwWywRkyRBvJPnzixqsyxJMsKw@mail.gmail.com>
Subject: Re: [PATCH 1/2] libsepol: use primary type value for aliases in is_id_enabled()
To: Vit Mojzis <vmojzis@redhat.com>, Petr Lautrbach <lautrbach@redhat.com>
Cc: selinux@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Fri, Dec 4, 2026 at 5:22=E2=80=AFPM Vit Mojzis <vmojzis@redhat.com> wrot=
e:
>
> Thank you for the guidance! Your suggested fix also resolved the issue
> you described in the addendum, but only when served as monolithic policy
> directly to checkpolicy. When I tried to modify it to match the
> other tests I had in place (split it into a base policy and a separate
> module that are linked via semodule_link/semodule_expand), the resulting
> policy contained the write rule again.
>
> I have to admit that I'm out of my depth here. The third patch that
> appears to fix the linker issue is pure AI creation, so feel free to
> disregard it or fix to your liking.

Unfortunately, your new series still fails to work for
declare-before-requires among other cases.
Apologies for not finding it earlier, but it appears that among the
~300 fixes sent to us by oss-scanner, there is already a series of
fixes for this bug that passes all your tests and the additional
cases.
I am going to dig out that series of patches and post it separately to
the list, and then you can follow up with any of your tests not
covered by what it produced.
