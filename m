Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.48
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796053876;
	b=eBQxdZpGrsfhgbs2T29wnOB5Qe2Pi1Ho6wRB2xB1G9SfqBT7bxZthpib/1d6tHi7UTsA
	 NUYLPdTfBonCagiWXcuKUlDwaJDmB+PPQmJDjFS7dGBPNu1IOsi7q86Ebk3j6bToUYdab
	 gWtbZUZQ8Ikn61uVyYzM/FZ6DiB4eGv8v+V7BcAtpM4yW0EWrJ14MD+dMMToFujFMP7tW
	 OL1TRdaXS8OeMzgSAwK8VSpE9wEe0AKRX9ETZ59CFZT7v2DwZHYnwbW5CGEIakHhxR9um
	 0KySnXOXtRw840IFErzRRT33zW1bA5z31LTaSvEpu8CTNtehZk66P2skOlBMhMzzosQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796053876;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:MIME-Version:References:
	 In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type:Content-Transfer-Encoding;
	bh=pACCMu1VNNq3uZafHdg+iNAbntAb8FkLfVBT4QWe7NM=;
	b=SmMxqWsAGR0mHXiyin0ybadUxtHFc26yzoOA+tuuqG2bGji9zoNiLAyH8KlrLRzCdTI0
	 FHVI9ED3/9zhm2RP63rsW08xCpesXVyFitixIK88wKnKa+cnBl95XBps9pSC++5jcXZ3q
	 CAA+GToB9p4dGMGgp9ssXiBLl7E8lYI7JNvGPysHYN2zhy8LNaxAtD6rFxtCEBsvot55x
	 OzSHbDhbq8hon0iNHgN8i3S4LKdbgYdn9P1rx8KaUo4UOj1ysjw0Ir+m0HyrAngfCSNGl
	 q0Q71L3XjUP15QSoRKFgT/gRWn+vRRnMojVSX8V4Q/wzSWRXie8iJsW5ym20nDlib/w==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=qv3o0wfa;
	arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.48
Received: from mail-yx1-f48.google.com (mail-yx1-f48.google.com [74.125.224.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5CD2C606A31C
	for <selinux@vger.kernel.org>; Mon, 30 Nov 2026 15:51:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5CD2C606A31C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=qv3o0wfa
Received: by mail-yx1-f48.google.com with SMTP id 956f58d0204a3-67da62357acso74690d50.0
        for <selinux@vger.kernel.org>; Mon, 30 Nov 2026 07:51:16 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796053875; cv=none;
        d=google.com; s=arc-20260327;
        b=R6YPSyb/3Z4xRY6fBPVOBK/NMXNCdxv1sdvuobhEoqS33AQY92vku8VmeZ1T2Wzx/0
         G9vQ6vjHlNDHQgjiH2uQ/kdZQoZ0K+9P3OOoOm7VrqtyrohCed0Nkh/Jp9sGi5CcurdN
         Kl724EPnETma9wnsARqz+L1VDKLaxXzgDY1mOnnz8yr3DaUPbj+vbSa7s0OIYK3K7ogg
         6+3S9bHx3Pn1zKVp+g5CqB2PqAXx+bOCjuYBuETDzHgr+7Bth0ReyjYG9K6DCpHkx8c1
         fVOPN+qJ6tUrpDMvaWz8g+WpHNpvNYYQdWF4ON1o28eGy6WYVzBGAcHIwMSOGHBM4xab
         LuEQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=pACCMu1VNNq3uZafHdg+iNAbntAb8FkLfVBT4QWe7NM=;
        fh=2kSvFokoyR7P6Kzm73UdicZpH3MPCSagWFj9Uo8DjbA=;
        b=Rwe5LyAxD2oc9Ax032hUpoXuAVWdwnPCzdd7nYXj01UCia2VsJMlbW8PEo7pYyVCF7
         2VtvtPtwxbwdLDEnVI2DRsJG/JDRFRFKkv6Q4jugyWZhMa8bsUcW1tRw1KpDa/T/pYsM
         rVhuogx5nyZimhNynokOw6lggkXAIo6RTFURRY1g6SbzwxXSv8A7NWJtFGJsqLYz3evU
         3UuFropx4SDzwHUj8omhnq89+vqCltERJVhcDb1ge/1j3Jdo4lVzmYLRSRftuep47fz2
         qxMN/fn3yrfEWTeETH7b1LO0BTWX95ORno02PKyBRe3x3PF1pBxAZ6QXc1UJY7ZVKWZ9
         faEw==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796053875; x=1796658675; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=pACCMu1VNNq3uZafHdg+iNAbntAb8FkLfVBT4QWe7NM=;
        b=qv3o0wfaOJis9VjWr3x1IYQeUcfyWbFDMiP67kVG+DKWR08A/mlc82BXDiXSnnoxi0
         5vCNrX3k8U1bb5lDokmBKqqqOs1Id3o+UIRT7DSyR/5UeqJj8bYgNjLSKp8fWlN69bSP
         KQ1CZmhxiaHTzy7Qkq1t/96rQeFnkXWMxWxh2csMhmPa/sfKoxyRNnNIYVR0QZsK2Tkm
         k8iCwwG9V6PSPNPI0tYJUix2OoMJ/hQoTj1ZWLZX4LDHrIz98R3yA1rfFDWtGM43+bn0
         +/xe7EIKRrwuOZNv2YFdF+ZyaQm/xyXKy8CvXsFbkPsGvTmQ+KyiobSubS8xKochhu7X
         mpfg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796053875; x=1796658675;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=pACCMu1VNNq3uZafHdg+iNAbntAb8FkLfVBT4QWe7NM=;
        b=BEoIQu4zv09N8pAqCzA7HMdCPduJaX1ZhKrDbej5DXNXGEnWzqvklhU7tiE2Fb1DgG
         Ekm0NkBhGN/QGy4mv7lKu3sHvQbGXNwu1bQ7PXBiuIVFKKQiGSrIjLveqlXbJoOEk5I4
         G0A9u3XlKbV6Gsb5SIa3U113frzMwGjnKXzOwG0ugcLZ7e6+sbHT7M2n7Z37MvtxKVUA
         lfEDYze3586bJEZDCx70rD3nXM+Ww/DaFzM7AMNjRdr1xlqID0lp+4MPmH+P25anLOB3
         pNZlmkrdT3i2A0TtbkAjRGX4sopwwA8rA91tm+EDBAkTUdTrjGe1ymRoTQ897g4/uvO+
         rFFw==
X-Gm-Message-State: APuU4Z+4oC5gYioHVWCTA7QgI6kQ6QsBqYTquVPJ4wPU7a/GVBFIWL2r
	ms+O41fncItB2Phlvru2bgqyOrrTGtiFtTD9mf+1R+ZBJUL24rgNXzkiSaA0Jg3pUGUAYlHTW2d
	64O3vgzxbAVzYiZUi6IFg2QbHrObhef8=
X-Gm-Gg: AZFdTZdw4mCJMwg/tVpDQ3wwY+EtZiTIIINSKT60lt6pKS4JwGM3E7wX9ot1OPjdLIX
	zYaSC3GNjqjk4iJ7VI2v5w1915z0+JpmJ2AUNO9UVB79Pbw87EmZKLLkCGiVMkQkUz7Dxp/pfd5
	rGeu02LMscCAu24OzTYRXQe31QbHuIah9uMWtAhIMJDqCRQmh5e9x/Mm9/I8HCfe2ZERF75BaTP
	wPqAAWV0+lh4rK6wuX/AN3nAZclzaCzQxGgBybph0VwSZJC518X45DTIZ0bUK2FsnCc2x4PUF3n
	XMccJzLye4FBvartQ/zjVrLJ4DvVCnNHyKOTL3w+LJhEX0x2VmOwOisyMp2AbU2CBE/ViK6SyPy
	WAtzd+BFbWQxbhG1oWNlEUL/KSkY+SlmKmBFWEAL9R1gvGFSVT0BdTGD9a9kWqAfXe6aG+2DO5v
	SWobp05tb1pp+2mLg7TTXUyy79keWq4Y6KucBCHwDkBDc7vGBguGn0O3EDl9g=
X-Received: by 2002:a05:690e:450c:10b0:67d:b6fa:b7c5 with SMTP id
 956f58d0204a3-67df4455d2dmr10830965d50.45.1796053875240; Mon, 30 Nov 2026
 07:51:15 -0800 (PST)
X-Mailing-List: selinux@vger.kernel.org
List-Id: <selinux.vger.kernel.org>
List-Post: <mailto:selinux@vger.kernel.org>
List-Help: <mailto:selinux+help@vger.kernel.org>
List-Subscribe: <mailto:selinux+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:selinux+unsubscribe@vger.kernel.org>
List-Owner: <mailto:selinux+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <CABqaJzoaJMVNNg+BdKrg0O8NUDsRy2R=YGotTG6c1zHO4ySMNA@mail.gmail.com>
In-Reply-To: <CABqaJzoaJMVNNg+BdKrg0O8NUDsRy2R=YGotTG6c1zHO4ySMNA@mail.gmail.com>
From: Stephen Smalley <stephen.smalley.work@gmail.com>
Date: Mon, 30 Nov 2026 10:51:04 -0500
X-Gm-Features: Aa3M54ooR66cQc1NulxmYJxF1P6w1Fst7UBxXmlxw1-rAPkhKo869GQRNwtrSXE
Message-ID: <CAEjxPJ6v+zSKsPYg4zdb0sY1UTT50Dj2QzXmXpX2KprG9k+n_g@mail.gmail.com>
Subject: Re: libsepol: sepol_node_set_con() crashes on an unset context
To: Daniel Tesfaye <dl@ieee.org>
Cc: selinux@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Sun, Nov 29, 2026 at 8:45=E2=80=AFPM Daniel Tesfaye <dl@ieee.org> wrote:
>
> Hi,
> We're reporting a bug we've found.
>
> sepol_node_set_con() crashes when the context attached to a freshly
> created node record still has unset user, role, and type fields. The
> sequence is public API. The process dies in sepol_context_clone().
>
> Reproduction:
>
>     sepol_handle_t *h =3D sepol_handle_create();
>     sepol_node_t *n; sepol_context_t *c;
>     sepol_node_create(h, &n);
>     sepol_context_create(h, &c);
>     sepol_node_set_con(h, n, c);    /* dies here */
>
>     ASan:
>     SEGV, READ at 0x0
>     #1 strdup (interceptor)
>     #2 sepol_context_clone  (libsepol)
>     #3 sepol_node_set_con   (libsepol)
>
> Root cause
>
> sepol_context_create() leaves user, role, and type NULL.
> sepol_context_clone(), returns early only when the context pointer
> itself is NULL, then calls strdup() on those three fields with no
> check. mls is the field that is checked. sepol_node_set_con() clones
> the context it is given, so the call above reaches strdup(NULL).
>
> sepol_context_clone() already returns when the context pointer is
> null. This context is non-null. Its user, role, and type strings are
> null.
>
> Observed with
>
> An ASan build of libsepol. The same three strdup() calls are in
> current context_record.c on main.
>
> Expected
>
> sepol_context_clone(), or sepol_node_set_con(), should return an error
> for a context whose user, role, or type is unset. The headers do not
> say the caller must populate those fields first.

Thanks for the report. selinux/main is currently frozen for the 3.12
release except for medium or higher security fixes or medium or higher
bug fixes for bugs introduced after 3.10.
I don't think this qualifies so I will hold off on resolving this
until after 3.12 is released later this week.
If you disagree, let me know, but see our SECURITY.md file and
https://github.com/anthropics/oss-scanner/blob/main/projects/selinux/threat=
_model.md
for how we categorize security bugs.
Would you like to submit a patch fixing this yourself, or do you just
want us to handle it?
If the former, please see CONTRIBUTING.md and submit patches via git send-e=
mail.
