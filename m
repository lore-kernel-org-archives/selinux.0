Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.172
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798589999;
	b=D4Da20PVgdJ6I2hop2bRYi1QEGSIwDNssFyETJBfjB6WKk6QkfmD7ggpNDsezsmnoHpr
	 fc3LNe+dlUYM/dWrEgjaP4s4TIdMgCbuJMxCxrfMC3GtHXo5AywKUuAbFAgMxNBhLSkY0
	 7WXfCf3x6Q6T0n1NYn7jdQ7RIzjwIiChJMPUUgYb3R5R6lyCPHT1hmdgoLHgypvp/reyw
	 eas2qU3O0H86f/YxJMTW7iZerldRO5OOGtUnJS0lZANrRLcxCqSKYHNe749ZiNt9vuKKb
	 3h7jaLsEBkDebeYHGyIYZSz2K76WihcOKnEMkaZvf98hvkzAf5OVHtp0FwZGanMK8Hw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798589999;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:MIME-Version:References:
	 In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type:Content-Transfer-Encoding;
	bh=UyxZNiA6h41Fi6nvqILkLx5e2+14fkvFgUNxtS7NfJ4=;
	b=OoUhHtoRiAP0m/koykDMu8h4cz8wkgKgKB0fILsTWAuVM6XuWZ4lJVMiG2Q8QkU9Rq5G
	 QOQgYiyHbJBQJL9q5Cai7Pejsq9GGEVW54VYZObCKWcrWkvIPzaNoH/nidHz52SYeJz08
	 wuM8fQCzc8i7HqBD9TL87aWZxZaafcsgvgZAkYRtP4MyISm5IkIIUbaqzcgLLyD6a7CHO
	 Nkfbx0A3fX+Fq7SOT6lin9gwbk197bQt5TcmSRwqvZEIzE2Ta/xuEd8TOhsC34NOOwaNM
	 188BWZOKymYapXFTvvcdFuB6WASDC5SfDCp03k+GwVKY0appPr0lb5XGQOKDyuVMvQg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=h7uMznaO;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.172
Received: from mail-yw1-f172.google.com (mail-yw1-f172.google.com [209.85.128.172])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3D151606A31F
	for <selinux@vger.kernel.org>; Wed, 30 Dec 2026 00:19:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3D151606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=h7uMznaO
Received: by mail-yw1-f172.google.com with SMTP id 00721157ae682-8b8e3244f6cso62222287b3.1
        for <selinux@vger.kernel.org>; Tue, 29 Dec 2026 16:19:59 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798589998; cv=none;
        d=google.com; s=arc-20260327;
        b=dafFpzX/cIJbXiWF75dwZPv0U9XbmCjbqu2Z+ZkOaPzMLotUbzvAy0+7Fk9M4iYth1
         YukGc8xJbDZbSt+Pbu+ScEIdTQf22zBLD3GMp7uRsnAWGnXiJr4hIWkcJinv9BRRPFc1
         /97NBo+F4Lq0E7TIckKBJZ60ayuBpi1FrIAU0NeuT6HPqDFlH+3mfCOhC3Y8UMbfsxSu
         51qeodAVAWDgRNlkX/13dSXD1yBIFgQPXFFPYUz3u/vPOOWrQ8/7urBd1NtQs8wnpKFp
         UCrjcWcr5O3PPddQoQMCP2N29YbvYS+PDlsxTJc7J1i1ipuPrIak3QeckgWUsqqPyVww
         BPPw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=UyxZNiA6h41Fi6nvqILkLx5e2+14fkvFgUNxtS7NfJ4=;
        fh=0cf2GLi1RrNryc5KHNxV5T2cDZ0QErl1IU6O0365bis=;
        b=JSd+7dlTQQge6bIl4wDq+OwnCahpdMmYxmFI8zKm96Neugpfl0koX4WOWbcuKNboRW
         LtcH7WcNhV+2e+Cq+KeLcc1W2DtbAI8xqiKu2B/W92JwwBKqeZoHnTMKCAnHmtZqPDbh
         GyIyi3pORviJq46KQUOSLsMZk3uw67ItLH8R3XPKdAzD2an/im44wO1WrFwvcHJdHLXG
         dHCY9A6Bs//0ktcFH7lbs+ghjm5c83LOxCoIKBP6X78AnCPG7T6asqkmwJnnYM2g3dp5
         7at93P4AzQrCvInZ25fcwGfCmBdv9PcR+1fxC0dFMIQ7YrA0yU+B9QLl2YnWD68vYRbV
         4nJw==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798589998; x=1799194798; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=UyxZNiA6h41Fi6nvqILkLx5e2+14fkvFgUNxtS7NfJ4=;
        b=h7uMznaOTFPYxL32Q++g4qetwimptAmLCT+BDYGRd1o8Rh1dLfBY6/LoUK0fjpuB9u
         8LKFQu0P4upCLX6wE2qO0wUlw+B0XFIdmJGJyJtM562sa6b1Zx13kMPvGiTnlgYOvEtX
         LMTgVu0+S/q/Sxrbb8/zPKqdbrz5jAlgF13DEPz6fOp4P4yZ/x9h/IqKg6EaE4pjxHZf
         pbMYTX7T1bd6oDbBuw9PhYk9dIKnpbKCNdotgF9tff+xTWlVEqpaso5rq13if6LSbGe9
         XtIwyTia8OoFilbuYoLK957F/+3JU4CS/5XvsS8nQIMZeJIhsEFVp7KRnHEg3xDqnZzt
         41Tg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798589998; x=1799194798;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=UyxZNiA6h41Fi6nvqILkLx5e2+14fkvFgUNxtS7NfJ4=;
        b=Md+G7jwZbhWim5irQvxc1Cqw6A12zZksCNTohahTar3EIf2JZvFvrj5FXeu5cGTRrD
         wDLSMb6+TOqg/hkfTqtw3RTv7bRKgfzt5llN4dsZWCmYg1u89uyZqoHNTrHDQQEs/I8K
         IsUEDZbxELuI3KdfRyscg2TcpGYVUwXtOT50BxDhYbNX0yKRBeSG3n793nuIQ5r4wtnw
         o8cLSIECrB4knuxRU3D2h8ehd1Ue9c52aoxzPBrAa0QM8BGJEwac5s/oZhpxrYOvO5r4
         tNG6GSLuk/6M3ttQwTGRoDiXURGHAvVyVnX/XcOUkBW8k8DZwbg4BWrhQEDgslto02KW
         XAdg==
X-Gm-Message-State: AB4q+uFalA9odihg6phxjdYMxsGgLgJkqB3RoWNdJHOH4NoG/vmYs/sT
	p5/bEpVbx5f5gTbDPdUYioAnRj/x8MTvm1ILSBGR/p9xNUv0/pOm8OlSgMVHrEQ4F2vfdjSsVyt
	+6baJa2IMgLRTFp4XegEry6WjvP/3XRd7uLq+
X-Gm-Gg: AZFdTZe8FSObQtM474KUb2Op6qE8/9T1Q+L7wa7fx2vljm7rQ2lblGHj5YFm9A+wOwE
	pjYgam6yeR959iBhxwuYt3kUdr/9jJgx51k1QzT53MK6d9CAMyY1NsYRwHJFjdzRXkViKTH3LGt
	KOktFZqI8dwTe2deXSOEiPXVdfUFn5Zbxmy60SfVyxQiiP3EaoC6+bq7aTTjuUpkNzK7Eafxc3a
	kEnXwpxehBnEXI9WVZZcaf6Gfj31oPXKGtIKuXXnDdAZOWYk2nz3mbW/vAEwreI+pkjpdUFtGgM
	1P4l6tYTuv5jr0Y7dlp1rk8wUvxIpqKZQs95EeXN1G6CZh2AJeW0ytr5RnqpMN05IpEx2COdr+6
	2Xiimy/K0QjL78qtLbVNp04cRtaX/+3a/cKRmh3uM8EU7raAfQBTy5v6jDiCP608DFvO3DeIlko
	/+oUz+l51YIbj21+Kb511rPeqf+D+DzgEcG2Mb243/zme1S9w0KTfyOZ+21oiNh4lWOaNpJSTLD
	Tk+oEsoFQ==
X-Received: by 2002:a05:690c:785:b0:8b7:d7e3:b202 with SMTP id
 00721157ae682-8b91938230amr74718017b3.59.1798589998285; Tue, 29 Dec 2026
 16:19:58 -0800 (PST)
X-Mailing-List: selinux@vger.kernel.org
List-Id: <selinux.vger.kernel.org>
List-Post: <mailto:selinux@vger.kernel.org>
List-Help: <mailto:selinux+help@vger.kernel.org>
List-Subscribe: <mailto:selinux+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:selinux+unsubscribe@vger.kernel.org>
List-Owner: <mailto:selinux+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261227192335.24609-1-david@hardeman.nu>
In-Reply-To: <20261227192335.24609-1-david@hardeman.nu>
From: Stephen Smalley <stephen.smalley.work@gmail.com>
Date: Tue, 29 Dec 2026 19:19:47 -0500
X-Gm-Features: Aa3M54ozehqJ0nocXhE4PwK9gMe8AsQoDhBiMtvMOeYJs6HPBwcyruHASLrp_oM
Message-ID: <CAEjxPJ6SY2_iyN_XocEWjBqHDe9-Aim0-BGCC-vOicSDGL4CMQ@mail.gmail.com>
Subject: Re: [PATCH] libsemanage: genhomedircon: don't fail if an NSS service
 is unavailable
To: =?UTF-8?Q?David_H=C3=A4rdeman?= <david@hardeman.nu>
Cc: selinux@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Sun, Dec 27, 2026 at 2:23=E2=80=AFPM David H=C3=A4rdeman <david@hardeman=
.nu> wrote:
>
> If a login mapping exists for a user that is not in /etc/passwd, and sssd=
 is
> configured in nsswitch.conf but not running, getpwnam_r() returns
> ECONNREFUSED. genhomedircon treats that as fatal, so the policy can't be
> rebuilt at all:
>
>   # systemctl stop sssd
>   # semodule -B
>   libsemanage.semanage_direct_commit: semanage_genhomedircon returned err=
or
>   code -1. (Connection refused).
>   semodule:  Failed!
>
> This can also happen while the system boots or during an upgrade. It is
> especially unfortunate if the policy is what keeps sssd from starting, si=
nce a
> fixed policy can't be installed then.
>
> The user might not exist at all. E.g. Debian's policy comes with a mappin=
g for
> the user sddm, whether or not sddm is installed.
>
> getpwnam(3) lists the errors that are real failures, and says that others=
 can
> mean that the user wasn't found. So only fail for the former, and otherwi=
se
> skip the user with a warning, as is done for users that don't exist.
>
> The downside is that a mapped user who does exist, but can't be looked up=
 at
> the moment, is left out of file_contexts.homedirs until the next rebuild.=
 The
> same goes for home directory roots that are only known from such users, a=
s
> get_home_dirs() already returns an incomplete list in this case. The warn=
ings
> name the users that are skipped.
>
> Signed-off-by: David H=C3=A4rdeman <david@hardeman.nu>

This was merged and included in the 3.12.2 release along with a
further commit to similarly handle a mapping of a group.
