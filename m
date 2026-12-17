Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.178
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797534325;
	b=XG25QVwNWi6xLyik+dRudL+b1hyI7diKY2jAiWTUeHdXSF+Q3pTJKUsnVBh7D7j4yOEU
	 n1/zipWquFJ8d+N8ebniQIz1pHxV3YpJ8uEuHHTe5gjTOKfMyI00Z2lwPDpy1hS3UwsGD
	 DLxwrdy8bWCFtcAT41bdWW8C/82TT0r5baRGJtIgnBXaw2Xd8TsJ1Y5v+pu5yxQ0grBT2
	 WIB0bhbAP6QN5n7YOqGKSvt8yEreQjUEymVrH/1u8AOyNTBtUKxK7DEL5CnhReyKm9vTA
	 YSZq0GG4Wv/7bWf/to5r1aGcnUfAv0SjQK/XlrGj5byQYAiNjHo6c0PNCluz7TYjorQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797534325;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:MIME-Version:References:
	 In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type:Content-Transfer-Encoding;
	bh=X+rAFC7qvOBhCyeSewxuGivQIeOw1iQaFKeEmzsqgxI=;
	b=TcLngNC1M7T9XuwAehH3j86Rmh0lHpHeAq7LYiyk8giuegOB0CUSEyPr+ONFHHmwbjWq
	 hSeG2/0Q3Fkins8iTJ+Y9y3NbnwK8J/B2yhuv31E4GhTGJqUZqJBCzdYI2KZ2T9F+ZHVf
	 /5QywJ39dEo6rYK/ODscNkIdMAapnm8Ye3IbhnAhKCXSBwPI24/w64la2MsdFjUMlFSe4
	 JnjTg/lyiDVeJdlzMSU2wROS5gze3a/rWg3/VsCHVcAsHw2kwYpFxcme8E5LzEGJJaBLe
	 dXJTQgWiDKN9v6n2Jc2ItonE/wg+iITkGVQJRkSS0CI6WTslt/8BatqXCJri66FtgMA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=kAo+Sbj5;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.178
Received: from mail-yw1-f178.google.com (mail-yw1-f178.google.com [209.85.128.178])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6BCAE606A323
	for <selinux@vger.kernel.org>; Thu, 17 Dec 2026 19:05:25 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6BCAE606A323
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=kAo+Sbj5
Received: by mail-yw1-f178.google.com with SMTP id 00721157ae682-8b4e2fcc300so9660267b3.2
        for <selinux@vger.kernel.org>; Thu, 17 Dec 2026 11:05:25 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797534324; cv=none;
        d=google.com; s=arc-20260327;
        b=RUTeS3vlLNfnTZUURHIT/oLb3MuHJJc2IMUx4lNPuWj26KqlhyedwS404rPuq+e9KI
         DxH8sJj6EW89yBJgWNMw+QZZIB/wSeUzcs1xz513LwtGbJr5ou2yyxkIbc4UG8BodCp4
         aAykv7Z2D+FMoZDHWbKCB4d9zpQY9WL8xKsS9IXQ4MsX7rr01/grbzRCu4L19vUkWKa7
         QHh10rAOudapIPTOn9n+DU+lJx81++KVi+jNs6QluR+uy9wTl5Z9SWUTfiSs37Wafr50
         k8R/qQ46jMubchGnqnQa5FagzMYmgCBOFZvcpHPaHP9DatoUqFOQRtSOVaWBrL9pQ0KJ
         B6WQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=X+rAFC7qvOBhCyeSewxuGivQIeOw1iQaFKeEmzsqgxI=;
        fh=oY3YJwlQJe6qc1tfsT1YP2sL1SDhL9BUcCb87gGht54=;
        b=EVJdL311wRV+7vpOasql5EjD5MYbl3ZnBav9y1beuwQ5Gmvi2dn14HlQiEMhdBsNxJ
         0tuGh7c/HEusd3JPv70g19d8LX+qRh5NiTpGXUUx8vvkMfjNOfKfw+JnAeZJtSIkqXJr
         UJBs4g76jk9seglPC87QnrJDNhznVmQxrtsQk9/HQ+Y++SSk2XqGfpOYsnC8ZwKtLW37
         mtYk5rvKIVhqqwyIwh3cMP8sMc9rGqs33lOxTODvgPE07U4W+z0/2qFsGa439mvZHyCR
         aNMMqViwE6QVHRauPcE4a7MaOjgPr+lOc4JkS9sNSel+i+ak771Pp+EAEfbjd4WEV/6s
         dOEQ==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797534324; x=1798139124; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=X+rAFC7qvOBhCyeSewxuGivQIeOw1iQaFKeEmzsqgxI=;
        b=kAo+Sbj50quyLtY1VOLd6uM1qscfeMsYX7wB2J/13YDbe+t44nPlp3sNB21+kF2C4R
         bBz8rZLgdXAADDPq20jTcd5biER66o5clhdG62dh6uxdEnYliFwfOtN1g08IcvbSf3Dm
         jGHUuv9XWZa8Uc1cQOE7HlMDFyHBOaAcC/xXnjUTegO6aOU7ltbapb9MyCd0SGYhbBt5
         HUw/zuSOVmpZNl5LNDnAGpbxYiN5XRJzC/zXCt+9YI9m8kprW8JwAVirmgRHn1GGumfY
         Z/2nghbnmq09qG6fBTMSAtqtyZ3w6/rHYOxEzLsXdB1slCq+5RFkM1L84jx5RrmPQSYr
         yGjg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797534324; x=1798139124;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=X+rAFC7qvOBhCyeSewxuGivQIeOw1iQaFKeEmzsqgxI=;
        b=FmLl0CAiWIG3+4OrAI9YwrjBv7KAfH7DdaHJ4vw8xvJXwJ1LCL4fK8FPiovcHQ7lbR
         6+G/BehUouMv1MBhSj9k2eoGcQnMD9FbnapX1t8Te81oR/ZO9JybA/As+eQ75soeUweC
         ofe4ZfvSfcXweGWu+CtCkQ93F2diErv2UXjXxv3RT65wLBk1Nc4NSrEuw6u6nt+H0aTX
         MkQlF9nW1h2Ndi/4HbRgJDhBeLnVSQhCz5oI7Qx2lMsNB/S473l50iKz5AhUFmWZb4dx
         yKHdpjXWgStlXTe0ND2xWM0Zpeg1wMh7HoEDfo0Kbu1pmcWNjgVT0yNgaU9oEIJN94ZK
         Tt7A==
X-Gm-Message-State: AB4q+uEChxJBmqKO5lbKvdUhUJo+UArGec5YUXbM8cxoUz8kbqfIha9t
	7lurCVb4c7DMTOV2b0ORX7CrhYkrvSA3CXGxc/kIiXzhpu9Vq/WsPib4GeDh1sbWnRPnR6D3YjU
	gwpZiFXkmcDRuBTWuKA197P5JHK2UY/iiE1gV
X-Gm-Gg: AZFdTZfnB1GliiGpzAIwHNqK63ooCZF69GbSNPt+MjT0k9qHVxJfFwfAGrnTN/4kzkd
	1yv3PxQIyThKdaU1XZMoTLB6OkEzKr8ZXeZoNx8cbBNk/d0hFp3RPbDMb6S0Gu2oVdONYwyzFp2
	RErHwzzr9ZCcMTFnkz/ez5YvZf8QxXKqeLnHHfMhyWhyIT5oO/ck76nwS3fpF/4EyARn2vGVfyY
	rQ+5fIVihGniez+lbiaPsGIJbMBC0yFaiBU9V0wlnm73MelxvyKrBqxZFVEBCRlcz0D/UmHhPJ6
	pzdZytUGTaTIKYZLpOVV9/qBITddJIG5seAWSx3AhJjIIsrLDDRPuVh8Y83yX7G6SOGndkhAQdl
	KEGBRMLs2mdwWZRQGOmkidDbd2LCtTLdN3USed8o0ad5Or8WWIUVXyYARHZRLKWhCf1ONFB9kiI
	HNduV7PZuQ/mI6LqvKJkcaEzmZ//3AAg6Gwj5hP8GHmaWDPD9d2cVpOgCSrNDOPzCjzObPb7YJK
	PcAzLT2
X-Received: by 2002:a05:690c:e68f:10b0:8b0:f116:1200 with SMTP id
 00721157ae682-8b7d8a24255mr7515057b3.85.1797534324388; Thu, 17 Dec 2026
 11:05:24 -0800 (PST)
X-Mailing-List: selinux@vger.kernel.org
List-Id: <selinux.vger.kernel.org>
List-Post: <mailto:selinux@vger.kernel.org>
List-Help: <mailto:selinux+help@vger.kernel.org>
List-Subscribe: <mailto:selinux+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:selinux+unsubscribe@vger.kernel.org>
List-Owner: <mailto:selinux+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261217182031.1937041-1-stephen.smalley.work@gmail.com>
In-Reply-To: <20261217182031.1937041-1-stephen.smalley.work@gmail.com>
From: Stephen Smalley <stephen.smalley.work@gmail.com>
Date: Thu, 17 Dec 2026 14:05:13 -0500
X-Gm-Features: Aa3M54qqC2tuCzHNN8J3Gpw12dqHe_zcFgJ2RxVkEjyQ6Kj2ngffOoyqnqqChB8
Message-ID: <CAEjxPJ7GWipOELuAgQSbicD6A2-KXwiq9OKg29-jsjay8-CdEA@mail.gmail.com>
Subject: Re: [PATCH v7 01/13] policycoreutils: fixfiles: take
 fixfiles_exclude_dirs literally
To: selinux@vger.kernel.org
Cc: plautrba@redhat.com, omosnacek@gmail.com, jason@perfinion.com, 
	jwcart2@gmail.com, cathy.hu@suse.com
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Thu, Dec 17, 2026 at 1:20=E2=80=AFPM Stephen Smalley
<stephen.smalley.work@gmail.com> wrote:
>
> Except with -N and -B, fixfiles collects the directories listed in
> fixfiles_exclude_dirs in a string of -e options and expands it unquoted.
> A name with a blank is split, and one with globbing characters is
> replaced by the names that match it: with private[1] excluded and a
> directory private1 next to it, setfiles and restorecon relabel the former
> and skip the latter. filesystems_to_relabel() drops the wrong mount in
> the same way, and also breaks names that contain "-e ".
>
> Use the array that -N and -B already use in all modes, always quoted.
> Nothing can depend on the globbing: an entry that does not name a
> directory literally has always been skipped.
>
> The mount points have the same problem. They are kept in strings that are
> expanded unquoted, and in the notation of /proc/self/mounts, where a blan=
k
> is written as \040. An excluded mount point "with space" is therefore not
> recognized as excluded, and setfiles is told to relabel "with\040space"
> instead, which is a different directory if it exists. Read the mount tabl=
e
> once, decode the names and keep them in arrays. setfiles expands its
> arguments with glob(3), so escape the pattern characters for it, as for
> find -path. The options of a mount are now taken from its own line, rathe=
r
> than from any line that contains the name of the mount point.
>
> Blanks around a name in fixfiles_exclude_dirs are still ignored, as they
> are more likely left there by accident than part of the name. A name that
> does end with a blank can be given with a slash after it. Say so in
> fixfiles(8).
>
> setfiles and restorecon compare the excluded directories with the canonic=
al
> pathnames that they walk. An entry such as /srv//data or /srv/./data, or =
one
> that leads through a symbolic link, is therefore ignored, although fixfil=
es
> prints that it skips the directory. Resolve the entries with realpath(1).
>
> Add a test that runs fixfiles with a scratch mount table and stand-ins fo=
r
> setfiles and restorecon and checks their arguments.
>
> Fixes: 275560b2a380 ("policycoreutils: fixfiles: introduce /etc/selinux/f=
ixfiles_exclude_dirs")
> Signed-off-by: Stephen Smalley <stephen.smalley.work@gmail.com>

This series is merged.
