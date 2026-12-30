Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.173
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798647508;
	b=3JU2lbsRqBqpb+EHvpSaUvrK7hXaxXkU3LRya5d9Tih7M49fF4wRPsg2HM+T4jC7wjJ9
	 Czbd0dmxvM7scAbMuLNA9uBtECpKJI13wm6aYjuhNzTjys8HUjJOiE0fvvKjKPjGPzTgy
	 o3NxSo04k77eSq3crR3ido5HNhDGIJ9ftPCouDySGhlubZQ7KWqx0j0NAVadvERMFaHRY
	 BLUmk8VG2zFjagnsbjQdqRHcMELpezF29Ty+g1UPEMXpTK14YFirgKMb5BX0n/9ibN7YU
	 VvWYBtBWXCZ4tuLWGFJ+cmi3iBbrywDKwW93NHr6K/2RZE5e5zY1FZGIvXHEi84LLZA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798647508;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:MIME-Version:References:
	 In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type:Content-Transfer-Encoding;
	bh=dnCWZMfYaB33FPKPoTVKLhoNC458/0jwDVNwrEFi+Bc=;
	b=nWv4OabHu3k1CUuWlAdz/5vNHrLGHdng5x5knrEKeBe40Ue821KqmFkV22JVnZc5KgDH
	 j7FiQRSEAGf7C7l2lEd4bWYYd+KwCeXXTfHoY/q4TUiPgq/ZAkXOh0pMD0HfY/VEhGa8s
	 7HRXJUFpYaOPI0l88RW5dwcppDB9abrd5UYp+7sujvDkl30Ie5f/wkQ4iF9/aCw0BJ59f
	 YbmswUF5UeNC8FukUdGBx9YvF9JqX514Ud2wEVxNIehs9ATJgV8Kkuozwofs609DEBhyK
	 LFA2Jdz7Tb6vWWstWWNWx+GvnX3BtpBsUCb82AiOS4QySYdUJtD25DEy/q0m85i7joQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=U9PAqGD5;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.173
Received: from mail-yw1-f173.google.com (mail-yw1-f173.google.com [209.85.128.173])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 49140606A31F
	for <selinux@vger.kernel.org>; Wed, 30 Dec 2026 16:18:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 49140606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=U9PAqGD5
Received: by mail-yw1-f173.google.com with SMTP id 00721157ae682-8b9694f4fa1so25250977b3.2
        for <selinux@vger.kernel.org>; Wed, 30 Dec 2026 08:18:27 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798647506; cv=none;
        d=google.com; s=arc-20260327;
        b=C5f7SmNO9xx9KYX8T5M4+lfPKKIEUlcT2Bn4Kd7cfM4v3d6mOqIRQJDetkXq+k6I8T
         CSaZta27rkxEin7mYce6Jq28PMmY61xAjr35x4N2SEXFO/C1ypKNw73/UiEWfWFAkp1Y
         mE2XcJH+4o/J5tjwPNJW5VtixsQyWIT1Nfw408tx51hdtZ7EpnaBpng8J76DAX2hnQ1L
         uNug1pqRomojuRsHodi5KA74auXv9S9mSNFAIaqMZlU/Us9/eq+B4ia39zliLDpj9LAq
         fg2+DfRfr2us1NP44xGk3IaEZEJP7ICtJ/C2VZpiPiQgzqFqEQZmOKiXFYY2TAfs72D1
         sQww==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=dnCWZMfYaB33FPKPoTVKLhoNC458/0jwDVNwrEFi+Bc=;
        fh=oY3YJwlQJe6qc1tfsT1YP2sL1SDhL9BUcCb87gGht54=;
        b=Ieb+IguqBY4SpgSTy0g6qIneZZ9c0OG80neUI1IAOt2lPJXu7Cl/AwSZsH+1hx6Hk/
         8QorX28WPi3Uk5FEWZZs2e+Z8iKzA57k3QLljIDqPJtSVY/jiGQ0CcCNJPCaw5VuMscp
         VJw1QxFFTUJRcbUDpxhNRLUJwAp0zmrrDKdfhe3RVuJmIzF+Ej7e729e6dKQ2PtYPiJW
         5+y1rcboc01tDPP6JX0zRn9kJ8Mkcjpt7I0P3crjAwXPbTb9Cysb/kzbnF3tJqBSDNkt
         am+FyYZaFDcvKL/suPKdYCbclfbS6T8cJQpmMzYJgl3JZM1SHfVxz+Zr35Zw6wNBol0P
         R/hA==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798647506; x=1799252306; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=dnCWZMfYaB33FPKPoTVKLhoNC458/0jwDVNwrEFi+Bc=;
        b=U9PAqGD5lZmFjYwzK+NnBDaBs3DQGDlct1VTGpvmVpQ5srOqpAX6ZTJB0lqGW6GuHs
         wqdIimAQnFaZNRqQ8ZdhLa9xJ5Mq2h4Bkk9s+eKmNE5F8uCoOa2OzIsEMPDDXsRx8n7a
         HGQn7YN9w4qLYB2lyEWhdhxB0Z1j7Kgkn6JtzDaGX8VHsVLSXK86kxCTDApiYWDMpTib
         ZUroaxgSqPM146SaToRsk567mYZTKEUvbzGVFGlOzjG7Wfnx3llva3t4YRpBEMdCC1nb
         T1lcPTjXYcQSk8mngOvHkZI5zpvj93Xi6eJUIPcIjxDqHSHNG1xpWVzbHbagG/P1pW0y
         sk0w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798647506; x=1799252306;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=dnCWZMfYaB33FPKPoTVKLhoNC458/0jwDVNwrEFi+Bc=;
        b=Yi6aN+9s9dT6ckmPCki11wymGO+uNN5nm5A0pb8G7pMrnBe/BLdToOE5kEa9o7Bm2u
         I6BgbDTlezxal1jGHURt1tVZdRNhXZpytlNuvEunXvtrWgGLvmTp3wcXqh6oOnMIqti/
         GJstXIXQR7E38pL4TMrRNZF49M5//7nid6ngXwcHfsVnvfB4LMfP8yJZGxsWYtUsC+Gi
         jRFxMezMY5XlmDWbJh6pM6mXltSeklQxbxYUJo5CujivBb2p5JxHH/RKTieaxjhQquox
         602LctAjsUkM3rOY82OElL/MG5eHbWZx2ANbKoTXmXpKbPK2f94RxHXiZLxtKYMUje/S
         bj/g==
X-Gm-Message-State: AB4q+uF353IuFjKU100BMRF4iLhB33A6rfaihK0XJwPEoZB+ErAe4lMP
	KI2Rr+aWmOCzDwdFfV7zN1ZzEr6N0f48jTG12JCyPgFVy2EsBaLi4KuqtNYc67gpsur424jFet6
	zS2VzTM048rrjWT2QBG3PKP7c8my4tGCsj9x4
X-Gm-Gg: AZFdTZc4QvMIr30Kc9mlFYSxXscjtur7KC9wOW7im+AotQ0qDvBv5B/7j6nRKTEF+V6
	wV+k5Lj66fx0eSh4h8RbJADDjl78c3x5kuusYlgxn+W7JfymcxMY83S35oJURnXLVShrv2ZyCQY
	7RAIXkYFHcfzcA+7Okvfd2trHu6J9zUm0k2k2TpIjp7kWw4gBIWTAzDbGLP+0HzHNzHlwnVDG3W
	h9DwLPBA93fsXS4YAlCN3letB9cQK7a8nOhjT71crZ0Hnx/TqyY3bnIdYeoUSVq61TLPjGgmRk4
	GdzPqVHy5wG8yeuJdOK6KxeUHAUddC5teD3eAZ0cbyp+dKLwppq6/4512/P5T8Snps0jgUifGVe
	6rcDvet/8OhQ3hKuDBZRlfTRjzleB02zXdqpQCiyw4VHFsaS0xn1OHmYSACeX7wWdHqmxD309DN
	AtpfHtQX9lof29COr8fCnVIGunqdraJ2rP+FVzgUhjQFNx6tiT0m87qgQFpE3K3s/0YKuev2YPc
	SOG/ZYt
X-Received: by 2002:a05:690e:43cd:b0:682:343:fa32 with SMTP id
 956f58d0204a3-6820eb3ea6fmr3498185d50.71.1798647506264; Wed, 30 Dec 2026
 08:18:26 -0800 (PST)
X-Mailing-List: selinux@vger.kernel.org
List-Id: <selinux.vger.kernel.org>
List-Post: <mailto:selinux@vger.kernel.org>
List-Help: <mailto:selinux+help@vger.kernel.org>
List-Subscribe: <mailto:selinux+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:selinux+unsubscribe@vger.kernel.org>
List-Owner: <mailto:selinux+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261229140203.3824633-1-stephen.smalley.work@gmail.com>
In-Reply-To: <20261229140203.3824633-1-stephen.smalley.work@gmail.com>
From: Stephen Smalley <stephen.smalley.work@gmail.com>
Date: Wed, 30 Dec 2026 11:18:15 -0500
X-Gm-Features: Aa3M54oYh8MZxkY7vFp-EUXbwiu8a_QDMILbkBxtY1dufw6X5qbBUtVHnvD5QoE
Message-ID: <CAEjxPJ6fKE_-BpPocwStPcqaftcf8jJD2U=wKQbqUKmuTYGumA@mail.gmail.com>
Subject: Re: [PATCH 1/2] libselinux: do not abort at exit with two copies of
 the library loaded
To: selinux@vger.kernel.org
Cc: plautrba@redhat.com, omosnacek@gmail.com, jason@perfinion.com, 
	jwcart2@gmail.com, cathy.hu@suse.com
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Tue, Dec 29, 2026 at 9:02=E2=80=AFAM Stephen Smalley
<stephen.smalley.work@gmail.com> wrote:
>
> Since commit 4f00cb83682b ("libselinux: do not read a failed strdup()
> at start as SELinux disabled"), released in 3.12.2, set_selinuxmnt()
> stores a static buffer in selinux_mnt when the mount point is
> /sys/fs/selinux, and fini_selinuxmnt() frees selinux_mnt unless it
> points to that buffer.
>
> selinux_mnt is an exported variable.  A program that is linked with
> libselinux.a and also loads libselinux.so, as sefcontext_compile is,
> has two copies of the library and one selinux_mnt for both, but each
> copy has a static buffer of its own.  The constructor of the shared
> library stores its buffer, and the destructor of the copy in the
> program does not know it and passes it to free():
>
>   $ make -C libselinux
>   $ LD_LIBRARY_PATH=3Dlibselinux/src \
>         libselinux/utils/sefcontext_compile -o out file_contexts
>   free(): invalid size
>   Aborted
>
> The output file is complete by then, but the exit status is not 0, and
> libsemanage takes that as a failure to compile the file contexts.
>
> This happens when the calls inside libselinux.so are bound to its own
> functions, so that its constructor calls its own set_selinuxmnt(): with
> the default CFLAGS of libselinux/src/Makefile, which have
> -fno-semantic-interposition, or with -Wl,-Bsymbolic-functions in
> LDFLAGS.  A build from the top-level Makefile has neither; there the
> call goes to the copy in the program, which stores a buffer that it
> knows, and nothing shows.  A sefcontext_compile from an earlier release
> aborts in the same way with such a 3.12.2 libselinux.so, because its
> fini_selinuxmnt() frees whatever selinux_mnt holds.
>
> So selinux_mnt may only hold memory from malloc().  Copy every mount
> point with strdup() again and free it without a condition.
>
> This brings back what that commit was written for: if the strdup() in
> the constructor fails, selinux_mnt stays NULL and SELinux is taken to
> be disabled.  That needs another fix, one that does not change what
> selinux_mnt may point to.
>
> Replace the test of the static buffer by one that checks that what the
> constructor and set_selinuxmnt() store comes from strdup() and is
> freed once, by fini_selinuxmnt() and by a plain free() as the
> destructor of another copy calls it.
>
> Fixes: 4f00cb83682b ("libselinux: do not read a failed strdup() at start =
as SELinux disabled")
> Signed-off-by: Stephen Smalley <stephen.smalley.work@gmail.com>

This series was merged to main.
