Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.176
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797539817;
	b=1Jmw6BZhX4N/+evZfUhUsVE+NCwEdyk8Xq7nsL8ztU3x5jnZj1sdd3CBpSagYE+CyKC9
	 jxaKwH8uhiYkh23UMJKUVXfeBYAzQUi74bae7WTJrtLIgmiR1r6nUqVX/wJGdze9K4XgX
	 04ybEzV1DEyibCw8vD7fuilLx1fd4HKf5kPjDULkDW5CTkc6Jijs/97BMxusuIgeNQhhK
	 N4QDZiv8+YVXYLu0Oy/GRJAy0qYPtT0MfI3/iOjqBw6hMfScT9IMKVwzfrgUQmH297+M/
	 +ed/KkIDvCd48xfCoByIh1FfB07oJYdUIpGV5UgWGSO2QvnuJ7cYteA+QTTMHRHbxkA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797539817;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:MIME-Version:References:
	 In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type:Content-Transfer-Encoding;
	bh=VY8gleWqfy2OqfZjnKnUVweuyQRZqzLBoo7boTQv1b8=;
	b=4ScJngS5tXgNNExZN4juBcY4tIFDDkBpfY5f2OfuuTGp+L3SRETm66XDlxXdo25ZkP78
	 VF/3XBu6Ix/x5ehts453y+0fllYk8AjBeTeEAvkvKA4ots14RTqEMxvtini57c9hnu3/M
	 r6MFA11hok60rvvHFeMUiFa4pSXqbRjX+eaucUEKUGYjM3SnTikdqWz60sjC8i95bWV0t
	 uWHWqY5UNArkfkEP6yq+zuT8s2gQ4Rzb22Ak89/fJlMxGS89NG/J85OQ4pjzacTCzVsfk
	 WD7PBh4GczaquNKmvIjwaRtWhDGQl9neEplSnVTEYTXTCuStYVyljtWo0oir19ck/GA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=v4jwsn0O;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.176
Received: from mail-yw1-f176.google.com (mail-yw1-f176.google.com [209.85.128.176])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3AE0E606A31D
	for <selinux@vger.kernel.org>; Thu, 17 Dec 2026 20:36:57 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3AE0E606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=v4jwsn0O
Received: by mail-yw1-f176.google.com with SMTP id 00721157ae682-8b7bf894fecso16915867b3.0
        for <selinux@vger.kernel.org>; Thu, 17 Dec 2026 12:36:57 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797539816; cv=none;
        d=google.com; s=arc-20260327;
        b=Niwm7bdB7eRgx4NA7+yqH+VoEys61MxTi6WLEp9EEg9SR4d7NGbIreyitm+AQoMtsd
         FOxsdvdBg/cwvT5x6KUXaOQbbSAyhvKDipoBD2emBwHpd/wzoDy0P+rWCMXLDfDiPmqO
         4La21o1wQrfK+ubCopIVO79CJVP2Hqx+A2ZZFQ+iGN8zsmoyouEReMXh5xjbP1p1sE9L
         LNMkxlLK6+G1vILkDgjECmrJoSGcyub9QozNK56jdN/xol55NC8Rd6yyuTOOtN18TQ3v
         0NrC6+4tx4cSwjRQk6mG/2fzaCWuDIvQt01GU9wrNCD6vippGGFTGI/pf8HsW4uUo8dc
         hHug==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=VY8gleWqfy2OqfZjnKnUVweuyQRZqzLBoo7boTQv1b8=;
        fh=oY3YJwlQJe6qc1tfsT1YP2sL1SDhL9BUcCb87gGht54=;
        b=miSvbUBXkmphnxxZ+WgqG9PBFIgbleBVvLCuKj+GvlmbP9te09wXb6C9epEzwMR1/F
         STzsW8FRDZu//4mJq6RK5NeTYeC08rKt8t6GkceI/tJ5ZkZUK18chdh3K/h7npb4Bxxj
         9EJsVL9KLjf8Gg7NO51z9/YS7GImR7K3FawyPa8g5CP6aKg3XMvVrH6Pw3Ha74QvV5y0
         e3a7pX88e1PQ+xMLvyhbLT0XLVJ/O/OobeN9UxS+A+qcm5qsM12qcW6GZqqGAx61xMxZ
         M9hQdviO5oBrZ0oBl+gMp+mB4P7bGb8BP0uX53BkUwLQomGHXBT/Oi/v2tsOWn/uwrzk
         oNBA==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797539816; x=1798144616; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=VY8gleWqfy2OqfZjnKnUVweuyQRZqzLBoo7boTQv1b8=;
        b=v4jwsn0OYic9ZcbrX+vNzDc+N3ZgDSBKFNAeWzEm69sjNiluGiTPcW0z7fSaRq+MJG
         1nCO2Vbkw1C9HinVTwPy4uOKaCxplKCZeDnnHPHR9xAjvwIpBtrJs7i4GDKW4FrOmXeI
         2GmyJfK7kl2IBqZ0lZBWCll91w7Aj+INF8Wt/sYWHGqwa6CVIxm0PWeiml1wr319eASE
         kArnbMxp57vCUYkqvOS8UT0IMG1ALC01g4b/7MVDnMnWqXPaUhLAjUZvktXAFtDbua8n
         VmMP1+daz6tMKk/+U9sRb7AZMffdJfqGEUlfGYLZz7OSPyQaQ63s4gpIiia+5bvJ+J4U
         /2hA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797539816; x=1798144616;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=VY8gleWqfy2OqfZjnKnUVweuyQRZqzLBoo7boTQv1b8=;
        b=Zef+TxkaWzKaVkMeGmJuxSzoWHk1FwuZnrag82v+iqqARbk2UJFpA2b71TUVvmMy+R
         9XTYLGJoBjC55BF261B/Iwms61IA3TYgIjw7zJxGioOiBmVfPueux+GmEzDmi8do0t4l
         Gw028BKQPN0DZvtdF1pPLKDNtdT0A6+1FpF9/PrHL0F2A/c2+ycaoLJf9Am6UZCJgzHs
         0rh3utgza/PaIq5BJcTNmicfxn2LjGsCRy0FMyllJ6qTjbl+IUtzoIewa4VMWW0fcgzv
         673AKtsr3+/9cSPjZloQ1MKDS1UVJOY2RwEskNsj6kIW+DVeuu1UUIFQFNvvkH5mhZr1
         0Ncg==
X-Gm-Message-State: AB4q+uEWWNXxqKo/NDIQMja5jQm1/MCyBqxxaEiIGxmM+sxS8xdHmpvY
	f4zx4cHRI3j++LAfIfxT9wtBEtpt6UP57SqwISVPZnqaqYtHAJx0ILIoVzfN/ULuY9rbIV/Jyye
	ciKgXXN5h7LF7URZwEGl4m9hnNDq8QLNczMK7
X-Gm-Gg: AZFdTZfoDznt7GWsZyW1G6ps1DKEzOv6HBUWRNd9cDwU1CVHJrExe/rrcPoMllgKMqq
	RFFJnk+Wxf2s4zRVmMsQkIHNr2BEngL18gnH+Z1P0dHiQuP1thGWx0sM9jn6wkqArAd9kpqxNoP
	i0cb6o11arN0uDOYeSjq0AUErRpfF85K8+vBzPnsrJpfan84v7RQW7iUa/J0kvyjxfU0YmWKsFw
	JXlLNMb+uMQH6qvbZwCP4EhzuCdGA00/CKzZQC3W5a4s9H/FrmnSniJyWjp5PymPdgZq0gcm6v0
	5jq0dJNB0fUr1AMCU0gWlXWvjNxo60kyzIJ6WG+ecr9ui6dbmd57dZbZ2XRgzTDJnP03FWUNJLf
	xUiu5wU+/ucc+gdeO7waEi4DvMlL0udE4u+IJWSAqLtDVNfGU+8/nz7V7qLbtfKQoO0CK/drrb3
	8o5/1PQhFc2t2QP64jYUZOp0y7dZvxO6qNeWWrPmhLxu/JrZc2xe4+/8jUposD7Q7hpFyBU0ytW
	mzlogZK
X-Received: by 2002:a05:690c:4d43:b0:8ae:b617:712d with SMTP id
 00721157ae682-8b7d89972bfmr13143767b3.13.1797539816340; Thu, 17 Dec 2026
 12:36:56 -0800 (PST)
X-Mailing-List: selinux@vger.kernel.org
List-Id: <selinux.vger.kernel.org>
List-Post: <mailto:selinux@vger.kernel.org>
List-Help: <mailto:selinux+help@vger.kernel.org>
List-Subscribe: <mailto:selinux+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:selinux+unsubscribe@vger.kernel.org>
List-Owner: <mailto:selinux+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261217203116.1943423-1-stephen.smalley.work@gmail.com>
In-Reply-To: <20261217203116.1943423-1-stephen.smalley.work@gmail.com>
From: Stephen Smalley <stephen.smalley.work@gmail.com>
Date: Thu, 17 Dec 2026 15:36:45 -0500
X-Gm-Features: Aa3M54qsTcZ2th6ZM5ecDDUhEGvO_YTp7O_7pPJCI5UKVdl292g3Po_dRv90mVs
Message-ID: <CAEjxPJ5ENgmD9Lerf=BfBLCRnxAwr0oKjxX5vEGbmqK0fddgPQ@mail.gmail.com>
Subject: Re: [PATCH] libselinux: do not advise re-creating the class mapping
 on policy load
To: selinux@vger.kernel.org
Cc: plautrba@redhat.com, omosnacek@gmail.com, jason@perfinion.com, 
	jwcart2@gmail.com, cathy.hu@suse.com
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Thu, Dec 17, 2026 at 3:31=E2=80=AFPM Stephen Smalley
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

Apologies for the duplicate, please ignore.
