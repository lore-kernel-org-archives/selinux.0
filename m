Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.51
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796320927;
	b=b3SjMMcxKnyKvbGqsxcqOEFfL/isWxpgCfhN62mUW4cibPW3AeaL2v5JR3VGCPXxYj9M
	 XZzis+BaMBlmUI+/vfbzhHls4t9N10G/0O7SnklkuwCUGrV/JKDlXdpU2H8Y271p98O09
	 aaUQIRHAaETzlBq/c7zmjN/vEzLhsWpqY+27agPmAoh5EMulVnlgxge3TF/aPuZ1GEP4H
	 rEUs3IFgI4F0aMLhx/i9u11poGBXK2r1yHAT8TwnSEsfJCwRWpT7r1qxlZ3cs9wuXA+zr
	 dx0hYCkAKkfuPBSAEW/ITXXH+D+MsYQqiHym4C/KLiorK07wOsudQFHdg7lolf1t74w==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796320927;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:MIME-Version:References:
	 In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type:Content-Transfer-Encoding;
	bh=PcWE/W91bOTKujrl38Ygs+LgFlz3ubgSp3PpCPmREDI=;
	b=QU5xlT2OEoR+ZaRKF+k2pWXmqATOa/Udm0Y6VLAazOF7YYx8QrRuvfMORlJ33OPVteLA
	 igB4QlIFTV4a191mMTwFcOloU6yTemzk3RVsA10tDbMpHwRW7uFwKBTUu3TgUwUsIwbKr
	 r8zISNwu+8HFkMMe9wPH58frpv6asKhbV+XjBkleZ1UblNB1bLpKt3RcMUjdr4lcs+deY
	 o/TmsLM2QiQrJFC45o7YMhnqR9RqHQYLMSrDG0cxOAF1hsltaPMWFZpN98QhGobA2m8fZ
	 1obXs/YIzK0qDoFSubDWHbRz05ycARC875rzSf/U2kxcfuJwNZDqrByLKBVRYdIGi9A==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=PUPG8tXH;
	arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.51
Received: from mail-yx1-f51.google.com (mail-yx1-f51.google.com [74.125.224.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5B7A2606A322
	for <selinux@vger.kernel.org>; Thu,  3 Dec 2026 18:02:07 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5B7A2606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=PUPG8tXH
Received: by mail-yx1-f51.google.com with SMTP id 956f58d0204a3-67da69e7c31so61853d50.3
        for <selinux@vger.kernel.org>; Thu, 03 Dec 2026 10:02:07 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796320926; cv=none;
        d=google.com; s=arc-20260327;
        b=AFZBqYce1Z5afnIS8WdFaKkkZs1GAeFOvrxjTv4iwDEw9oyyyj03ENKsQss9V5eUFe
         7pBYpORVNmeVUuy98l6TmLTisPgW3UKfClwAJ23doZFZBwVnUwDkb1XapZkn7nXWZHER
         f4V9SBfW1wi0i4B4Z12V4RCHw48FdLVtd8pKkRl+rXiZwMR5BhbHV6QjGvFCSuvK8Et1
         JDJBNBF71uNOD2ckRLoKnDZp3OnxmE1hVPmciGV1J3DUaz9Gt6+v+aHYPUMOa6UOYPPm
         vX4m/zser923sAyxjoXKVFnBmPGzZbh2mYmRlQF6u+ztuh9JTRE5mOSswbNYreIsVEd9
         XQ1g==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=PcWE/W91bOTKujrl38Ygs+LgFlz3ubgSp3PpCPmREDI=;
        fh=5BxwEK/iVIzhs7kNCBs0/zEkT4yGKFLka6Po5B0u4CY=;
        b=KgnXNyul2HJrL9jpKhlPLiuoy5OVb+nZQtRbG56QbEei8HpH9tJdRMe0W4SwrSJXEO
         Ef4c89Qgrv0dvE+iMKlDQtkE0PspzvY1KvF29DOu6ZPJqWJUE2L/lMUsuFGzn9c1kV/m
         9t+b4xohEd5wxsbCY+Kd26sch69sJb88VKdrI2Q/hss2TjMy7WMYNLACkBnhrt/3ZrTv
         tQ5xfo/74647bl+8cZUEsE7APbWcHxq9jEWdCzWV0aJ1laukSm+/Brnti7eNUX2maCi4
         lLucJwbxgGAE+vAPR4wfIVLsldTUamNvGO78rxbcc8YYKa8JoW5kG0tJlRSK5a2BE5i5
         Nk+g==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796320926; x=1796925726; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=PcWE/W91bOTKujrl38Ygs+LgFlz3ubgSp3PpCPmREDI=;
        b=PUPG8tXHHBZahB9whJRqUSjKPIr9gXoh2X7wY60oKkLGnfer9ROGJqGtrbacRhodRr
         h4OBiwRLeMI13xSGjlGAsXlw2zS+9PNHvlPnP8mBuf1/tcNHUASmIi9LggXfJt6MvrUy
         W8bDUoSMQ3uvv34VlZID/8bf8/RETlXx+7mT++EtibtpKO3XDkl1u/lsB017+st3DWwv
         iFOZF6QuX6K7cpfed00aWj4jIp8cWozTu2HvK3PKlhJUHADT7fMLcsLaMD4iqtHkmjog
         X5Tgh9Nfrokq8Rzxfu7OPi5eSGOUonkj/avC9q+XovymD13NsnoVnDsVRAF+CblAvGO9
         5UWA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796320926; x=1796925726;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=PcWE/W91bOTKujrl38Ygs+LgFlz3ubgSp3PpCPmREDI=;
        b=zxcFUtkqAbLJFfR3De+YMS6YbPKz75vj0L7EIZOwfJb6m3WIxLb6FcLz2oi3nsaQc5
         jzCw05ahuj1TYJq3Ro+JsxPu24WjMdH/hn2rNWCqc6JT4+1oFK/vnp6bFnI3LwrhoiI7
         5XU5v5P3+jl5kda6y6OapIcrwCtVf+kquY6QHwz2cyoxk3NC+e6DZpL4uZ/9EKGvbHpN
         ZVKfHx9mN1T4VFaB/71wWAO0FGjOE5FQ1vu2ERB8QdcuoJm3Csqp1f5amT2r59i5+qMz
         9WF/Hh/rbSjEkzliktcrnZVjV1UcP0HaiaVN+h3v6XXJm7/ro3yAJcguuY4nZv195iV/
         uTsQ==
X-Gm-Message-State: APuU4Z/i7vkkC1cbPaaJj3BNSflKsWUZfwdu1eDzgL43tL9WDqgGtZw+
	jNS2m6iIxUN/XqCG5Bw5jPRBxcWzo/4KcC9V5Zu1psOI9fgXJI+Fo8MFzebOdcscfVpWGq9xRTm
	CCrBzeZ8mPExTHnhh8+AnPlRiRMN6wsY=
X-Gm-Gg: AZFdTZcwzy9wKogOK/qo4auE5535AnOwlCcwxgNwCuFnOh0wxyc30+iUc70bJBDNyDc
	E+1uh4cL3ZPVZmlpmyc7E/kkwXPoVH/zNRYBY1Bj+lgH4sP1dJeU9rGzmL8oghbWgFKnlsGUBPF
	hzTAy8lp1T0qLNDxaEzsvuQGdFQLTmUcXattBgE2G7/VR0TDEwUOU9PAKOLKJoCWz4vmxFrqVYw
	ZXgb9XXamaFaopQLUf5bu63AWHmtoXef2bpHUJPqwjmYBNd+b5wTZlg97QZvBjnejar0qOA39TI
	WbgBkpTocHDl86kjMZNiJ0DSUaxNk6zPdf2qOvB2sAuyKQMtMaj114+wHDpyt3T1+Iref22Sd40
	twFoepJNtnHTHaTCFykShKVApL5IN31SNefF90Ftm4Phq2zOuzGTumLpuAxF21dNfyU0tkt9E5H
	sM02uyuFnDq+lwrscmwD6PWp6pewaZveJndN0DtGpkfaItRpRTahPiHAGvLw==
X-Received: by 2002:a05:690e:450f:10b0:67d:9bce:53b6 with SMTP id
 956f58d0204a3-67df448cff7mr14994356d50.68.1796320926453; Thu, 03 Dec 2026
 10:02:06 -0800 (PST)
X-Mailing-List: selinux@vger.kernel.org
List-Id: <selinux.vger.kernel.org>
List-Post: <mailto:selinux@vger.kernel.org>
List-Help: <mailto:selinux+help@vger.kernel.org>
List-Subscribe: <mailto:selinux+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:selinux+unsubscribe@vger.kernel.org>
List-Owner: <mailto:selinux+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261110110739.67209-1-cgoettsche@seltendoof.de> <20261110110739.67209-6-cgoettsche@seltendoof.de>
In-Reply-To: <20261110110739.67209-6-cgoettsche@seltendoof.de>
From: Stephen Smalley <stephen.smalley.work@gmail.com>
Date: Thu, 3 Dec 2026 13:01:55 -0500
X-Gm-Features: Aa3M54r7y6kmTMeL60Uffhq3Zk0dvVGn8pMklvcCzpAZgzh6j5ceWSleZwPQsEU
Message-ID: <CAEjxPJ6dG7bO2irmpv=65x1earPVrECi-xpoYxekjJWfeSU4Qw@mail.gmail.com>
Subject: Re: [RFC PATCH 1/6] libsepol/cil: shrink the avtabs before checking
 neverallow rules
To: cgzones@googlemail.com
Cc: selinux@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Tue, Nov 10, 2026 at 6:12=E2=80=AFAM Christian G=C3=B6ttsche
<cgoettsche@seltendoof.de> wrote:
>
> From: Christian G=C3=B6ttsche <cgzones@googlemail.com>
>
> The number of rules is not known when CIL starts to build the policydb,
> so both the unconditional and the conditional avtab are allocated with
> the maximum number of 2^20 buckets. Every neverallow rule is checked by
> walking both tables with avtab_map(), which thus visits two million
> mostly empty buckets per rule, regardless of the size of the policy.
>
> Add avtab_rehash() to resize a table to the number of entries it holds
> and call it once all rules have been inserted. The nodes are relinked,
> so the pointers held by the conditional lists stay valid, and the
> chains are kept sorted as avtab_search() and friends require. Add unit
> tests for it.
>
> Compiling a policy of 101 modules with about 30000 avtab entries, 853
> neverallow and 64 neverallowx rules takes 1.5s instead of 2.85s.

One performance question about avtab_rehash(): for N nodes with the
same source, target, and class, avtab_key_cmp() returns zero
throughout. Each insertion starts at the head of the new bucket and
walks past all previous equal nodes to preserve their order. That
costs N*(N-1)/2 comparisons for this group, independently of the
number of buckets.

Could you include a rehash timing with increasing numbers of
non-unique entries for one triple, for example conditional rules or
xperms, alongside the normal policy benchmark? The existing test
checks that lookup order survives; this is a separate question about
the cost of preserving it.
