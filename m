Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.48
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796737845;
	b=Rg/quxaOa8JAgAE3C0LclmNrRYdGWqB9rcbhRskTuqteeWabJk86kMVkxDiXSF6bK+20
	 IJy1osBcLX7PnG3rY5SG1Svc7rJX3CPR6b6IYdUwo6bZp2BBcKcbdDe4IF3w4R+vslWL5
	 BWgtLEZJ8AGmhsdWZ6Qdmxejd8R3ExnsTcntxUTE5O9rUaTq+/ob2lIMPqOWX332u9R0S
	 jlxH+uMSq8vqlmhZa7UptRR7MUlTknGVVcpbzGY4mNAXE11VHKf9XEZk0CgprH9zTmXns
	 Fl6uFhWeK0lIfq7npC7Sj+1eXuoNAoYSZ0pmuaLbCuWOXzh7kODDDEyQ3xWKyPq2dJw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796737845;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:MIME-Version:References:
	 In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type:Content-Transfer-Encoding;
	bh=ByPuCkNEH9pMS69xCQ2BYo5FeH6kQfdHrgU7CF2svWE=;
	b=EtsnvPjDVCf8QXYL9huzZrQg9gXOA8TVurbL7m0CV6djCYtC4XFJ/xsLgqKzgVRwZBhD
	 bxjmG/fiCw7gmwjRTP35M47TpIvtBzCOSMXP/NR6biuU3Js12KwLdfTGO8fpHrSfXOt8K
	 fQZKrCpyx/2i3jFTeuBIFmCDmnEl3s9oCqfhPnPLjy8uoQ7er/BgDI0CjdKBJnEKF6Fu6
	 3P4gDvy8jqILEfx7VxM1rAJ+outt1Di6DRXm4dmlrKoSEXxhWaBsuFK21HzpeJoZhIxqz
	 qvIT5IarDpZo4SZ0Qior4q21xBqrnhGNil87jWiqrBcGCb2QV/AxTkwUix6oZAUowsg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=rSby0veQ;
	arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.48
Received: from mail-yx1-f48.google.com (mail-yx1-f48.google.com [74.125.224.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B89DE606A31D
	for <selinux@vger.kernel.org>; Tue,  8 Dec 2026 13:50:44 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B89DE606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=rSby0veQ
Received: by mail-yx1-f48.google.com with SMTP id 956f58d0204a3-67db1f6f50eso4528203d50.0
        for <selinux@vger.kernel.org>; Tue, 08 Dec 2026 05:50:44 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796737844; cv=none;
        d=google.com; s=arc-20260327;
        b=U/Mvqr8icB8AdzFZ3p03rA72zHo/QCCymMBygW4BkOuvGzLBDLCi7UzPMJUoYiAyB7
         xOpEhnWBHl63M18O/dxoaPDOo4eE7NLVsbWK019u434lxMlZRp6twoAHZ+dvPOyPyg0F
         +WA8MG2oIlO7K9iGtjGTz1ffcIkV/JKWe6T0l2b9SAqdLwy3NF8X20HYGdBU2Ja47uIy
         rcJa13kuCvfmDZ3c/Mk6VkvQNc8NDauelxWWO5kBl0QBZIKIz6k0+rNfxkIcUhb6kcVq
         ga74ANrYbzNhgI8O4vMKSIKFoSiYXub+nK39e9TEOvoNyApc12SY5FbKY6itd8ISTzdn
         d9cw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=ByPuCkNEH9pMS69xCQ2BYo5FeH6kQfdHrgU7CF2svWE=;
        fh=XCM8fo7IfM89sTn06SjGxcUqBXOhXzH4qY9c7awlrP0=;
        b=IaLe7LcwWiRe6amUmnpAu2sqV+yyjpUUFV/PDNKZfA5KNz6Ma501T3No8AyXkYzO0D
         /UJ8ol0J1pAZR+GnXv25R+1fQhtIaY0LTebOKVKBkcRmqsgDME1j6rZeResxgr52NCQx
         9dTeN51QVQKOjT+Motk7oSQwqlox0kft14xYxO2AZy+fSVlwg73hooWSG7+qimJesQCU
         1W/M59KTa5AGBL6BxwYgiKYHqnWuDElekWaaoKZyTffTB76dSDwp81VOa18Brr1iwcue
         fQ+ANpND+VKR1A4C+yNw1cZjRTLLePbUQjGGcn2tFf/gYJya8c0vfEhKntM8hs3NknXx
         HnUw==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796737844; x=1797342644; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=ByPuCkNEH9pMS69xCQ2BYo5FeH6kQfdHrgU7CF2svWE=;
        b=rSby0veQLxoPX1mT4i1V579ICb9OtMJ6P2H/3ESd2zx+2oT2lgRrC/uZmP1/e9CuT8
         KKcz8QJ+x/lKze9nSXhMUo5QTUgnqlA7gpL87uwY4oKvdwufCPS6l8LyGpuxSwrewxQQ
         El+p9XmOrlgDEa61RvYOuRVSPU45T5BZ3z54zxgpMzYdRdPRB/RrmNWAnshg9LuIbVhv
         DWAhJq8qUKbnVrPADkG4rjQ2tn7o/a1+3kiUuXMHeazg+1LNGpazM9sSslNikme7wHsS
         5g3422QpxGzbD04Tahx724n7QTBRRMgwaGqnJyVIQiLakvEcs7iEUUXa2DXMeWj3bj6J
         v1zA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796737844; x=1797342644;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=ByPuCkNEH9pMS69xCQ2BYo5FeH6kQfdHrgU7CF2svWE=;
        b=sdKyvHthoJsBGlOXyj9gjg93rGwaIxRYEIBorjsEqoNKyyFkkfnC4H/2SSIGimTo7V
         ouJBpUG6+793orvSGjxrEnypmzj0SpCfY9KU5Tdq5TistHncCm79n+cKVXeRcsoQbWN+
         oeQKeU2y7zBLAmiKW258LDpdSMww140nNZLf014Rozx8/Qk7iY9NaZiZ1pata20WseeV
         O1TqX4MYusAiJizi88/p8O08xfOq4dpHyHcL2NFIMUVOPMUasn9Ki2agjS9M/192Btep
         +UdjHg9l4uJVu2pTYRJa86NCcv5bl9CmjfE/8g3OF2ropdxRS1J3OiINJwpLJIPAS+Sj
         UEYQ==
X-Gm-Message-State: AB4q+uHlwj6zPpFqDbFZtPy3ThtMiTwvLRTwjBEQwjE/EKwQoL1NP3JL
	8fvCE3QIY0pfGWKU+kGb5MqUgDYRpmpENIQsjJpPZN5iLMFL02G0WoIY3dPvTCs5N1mXOH5qz3u
	dND3vPtQxMmZ1EubHdrNDI7QVQeApE7HG5nq4Lwk=
X-Gm-Gg: AZFdTZfh5H6xDEyWxa2dAkSp/7DlbYDNqjq49Hd6np1zcFtvG3eLLy0qERSpt1iOtms
	4oy2vavoqWzOigSwbomdahweIdDs3I3Ci8/QL7d9jdKw+zYWh9biJrxP44pNVQZuiYqaBMZiiro
	qsJLzScc0NvXLnz9vcxGRV55cHxzyRO/L4CCEuwmla5BJJjUSKk60Vlq2WjeCHRkJhxmnIzy33y
	Qmr8HEiso+UlrEZYh2PHfhoJpbiSTBCBpkT6O9o24Tr63hrZ2kRubLdYVrsftVnN8Sq84ElUkNM
	Ihud1QrTITvjcODm5XV0c2PbJXuklSlHAJS+0zoyfHOwWVltqDFrYhof+gSKfu4ZRJru/MUcnvD
	uyd29pp7AZfhCV61dk37EUxjFvZw5GQwO81a+TTw6Xx5NcES99IJKO1D6qmHtdjSz6qwdUV+f6b
	MNu+kCAVxgBFBqVZT8ywS73V27xuE9RlWtNQAol0wnKWqzGv396jt7NvCpHw==
X-Received: by 2002:a05:690e:43cf:b0:67d:b1bf:c425 with SMTP id
 956f58d0204a3-67f72479e17mr3942700d50.96.1796737843570; Tue, 08 Dec 2026
 05:50:43 -0800 (PST)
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
 <20261204222139.1488541-1-vmojzis@redhat.com> <20261204222139.1488541-2-vmojzis@redhat.com>
 <CAEjxPJ4Vu1TwUcfYjV-WDJLasbO71k8LQ3y=0aStNohGV+xOaA@mail.gmail.com>
In-Reply-To: <CAEjxPJ4Vu1TwUcfYjV-WDJLasbO71k8LQ3y=0aStNohGV+xOaA@mail.gmail.com>
From: Stephen Smalley <stephen.smalley.work@gmail.com>
Date: Tue, 8 Dec 2026 08:50:32 -0500
X-Gm-Features: Aa3M54oHOWsdnZA2RypBwE6gIPFkSAMW-DdAuOiHgnl6i-U9-ZKu1v0Dt6kQz7s
Message-ID: <CAEjxPJ4LUMabL=hpR49rdNQL3d3HxdCOKm091haPZdqn-_+PUA@mail.gmail.com>
Subject: Re: [PATCH 1/3] libsepol: resolve type aliases by their last
 declaring block
To: Vit Mojzis <vmojzis@redhat.com>
Cc: selinux@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Mon, Dec 7, 2026 at 12:15=E2=80=AFPM Stephen Smalley
<stephen.smalley.work@gmail.com> wrote:
>
> On Fri, Dec 4, 2026 at 5:22=E2=80=AFPM Vit Mojzis <vmojzis@redhat.com> wr=
ote:
> >
> > is_id_enabled() checks the enabled block's declared bitmap to decide
> > whether a type is available.  That works for types and attributes, whic=
h
> > may be declared more than once and are made available by any enabled
> > declaring block.
> >
> > An alias is different: it cannot be declared more than once, not even
> > with --multiple-decls, and its declaring block is kept at the end of th=
e
> > scope list.  The only bit the current alias lookup finds in the declare=
d
> > bitmap belongs to the primary type, set by add_aliases_to_type() when i=
t
> > passes the primary's value to declare_symbol().  That records the
> > typealias statement as a declaration of its primary, which is wrong: it
> > lets a block satisfy its own requirement on the primary type even thoug=
h
> > no enabled block declares it.
> >
> > Resolve aliases by checking the last block in the scope list, the
> > pre-5db3451844f4 behavior still used for classes, bools, sensitivities,
> > and categories.  Also stop recording aliases in the declared bitmap in
> > declare_symbol(), so a typealias statement no longer masquerades as a
> > declaration of the aliased symbol.  symtab_insert() keeps the declaring
> > block behind the blocks that require it, so the last-block rule holds f=
or
> > the required-before-declared case.
> >
> > Fixes: 5db3451844f4 ("libsepol: check all declaring blocks when enablin=
g types")
> > Signed-off-by: Vit Mojzis <vmojzis@redhat.com>
> > Co-authored-by: DeepSeek V4.1 Flash
>
> See the alternative patch series from the oss-scanner-provided bug
> fixes related to this bug.

An updated series can be found at:
https://lore.kernel.org/selinux/20261208133927.5978-1-stephen.smalley.work@=
gmail.com/T/#t

Let me know if that fixes the problems you are seeing; it appears to
pass all tests for me.
