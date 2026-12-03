Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.45
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796315968;
	b=yZYzB/7olL2wYestTtsmtRv0e3LYF3yX9O0y2apisDgaNPWlFEu6riu1gTRzE5uApHgw
	 qafNqAJVD+FqaZ9dOuEGFdaT7NOEeSLTdXJwEfBtVa3LnuUD9usDgg875YaM3+c6JwstG
	 sVfO8qAtqr6R6uYRNXnFmw7KtfKv54IG/n5PSyQtrfIaA+ne+atprFVpvJPa7xC2Fy3KW
	 1F49SiqFSF8jMLpIYybefvUDl2quPj/8uQXWgST5gjlxSwoyXkQ+5SCUX6ZS1wJS9S1v4
	 cMMh8thcFuj5BJgknWNroxIFcRX4X2iXVFInLzo/vQfyaeCHviqQLM/JCISAxj3bJwA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796315968;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:MIME-Version:References:
	 In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type:Content-Transfer-Encoding;
	bh=bGomTHxSxVvSM4STufFkaRpEenBGvq9XU2oa1X0cX9U=;
	b=QMGyeiA6kuJM6jXVbEsQNm8Sphq0VID5pizX2QEkTCuc1f5pflQl56ZpAFnBvxwY9oRP
	 oE1KLEeI8mMbrvXhzadWoXLxDUHoqU35FmOyX2Hufz0zl26TxgUU52D7JicVYxBgUr2Lv
	 isi0R3YJ2CF+3g8EUb8gr1WQE7qBNYRuFu/CswNcKA/WJI7EKsWGLtSLqrW+rKi5Wkq6J
	 OJCUC1I1GwHacYn/eRwsm+EZpi4/MLa+0JUZVXzZuQZ1oAk0Jz2BRgTAucITBIj4snJUH
	 s+ukN4f8BFOb+jGB/DH7uJXT+S6CYD7lXH1/uCIbqC66xU0wePfHZM+mGrLFEbYKe1A==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ngeyTJGW;
	arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.45
Received: from mail-yx1-f45.google.com (mail-yx1-f45.google.com [74.125.224.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A55C9606A322
	for <selinux@vger.kernel.org>; Thu,  3 Dec 2026 16:39:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A55C9606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ngeyTJGW
Received: by mail-yx1-f45.google.com with SMTP id 956f58d0204a3-67dc7eb1442so15425892d50.0
        for <selinux@vger.kernel.org>; Thu, 03 Dec 2026 08:39:27 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796315967; cv=none;
        d=google.com; s=arc-20260327;
        b=ChdDl1ZGdsjKIK9u3Zqr2rrIEVO3qINkVPB8zq1CIFTSm0jqeR7NJV7KAYhqklnUla
         UjfjLn7V1v+j7i2taQMaqYHr8rVdq9mhu8ntFzAZFHfTkbyTP4Ad7vzSC+/v+UZaGih0
         N0Y5FZ398DIVT3m+0XV7nMIEguo9+O7ZzB8zjHLwitDY9PeJuLqrCuUezYClJVGPBBZd
         XxOs+cwS163XCByX8p1KgXW16HX6DqnzVLvtaB3sh5Ef51Bt2qKhfHHvUCCSj1zM4sQJ
         WjnG9eRd2dU406Pf4ShvXIiSgxjK0zHtQ13V3L7h+HHliOwZwiGPLdZ+o3X/zF0fZoDi
         9UIw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=bGomTHxSxVvSM4STufFkaRpEenBGvq9XU2oa1X0cX9U=;
        fh=Azb1aeo7jiM1V6gGKo+nKDE0PN6fIpDuUIvA+O4LG4M=;
        b=LmdqQRAloWK4LbrEBpJ/M7eIsqmE4G36WGe8omlQFtDk/1+Gr6fNHt9JcWN8fulCUH
         Jit4jv9b86O97NO/0pAN+JqjcUmcS2MQitaaNF7pEMraBBorI2yhoWfrWGeLZbyGX6A/
         RYLUvN6Wbg2K02y031s4xljpS/xKs48bKMcpMYBT44KNG5+C101w5HLFRK+IMNr6X7CN
         lbqq/4PcIfkugB1K+ilQaHY6DBocNxwJC8yC4VVffc027gays0oZ3JBY3h23tGpn8T0v
         dx4HiHAPd5ghOQrdtLz0+hkhumCDASEsErczWYomrk5EBOwAG8dp78dgZ/vlrgXPUS7G
         ZCyw==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796315967; x=1796920767; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=bGomTHxSxVvSM4STufFkaRpEenBGvq9XU2oa1X0cX9U=;
        b=ngeyTJGWQSmmg+vL3FkjfPD2n+OZ1t/7gPETOo702TL8VMR/NliIjSohqGltL0W0VL
         /BB0xcPx/H1tiN9mTRzLa2owLkoIcPzq/ZPLutcTA8wJINe/vkMbjI0OxcaqUXJkjfUl
         6/L1m9V3maZ8xGfFwG+5BEDKh+Wf1tXu5h8uTsj0uiYStWHhyvlwd8U9f693BfklEIqX
         ZTJZI9skCFQkwH3YzyZGUPpNbV54Ho5kGrDHsmaAIzDyVfrZfaFyCa1faSLv+xD8u0oj
         QV8RMvmKMZt1sIWV6DNXgFfGD3MyUGYg0AVXwltWzI/dZYAo4MEVgvRWNtKY8IN51mwS
         imtw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796315967; x=1796920767;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=bGomTHxSxVvSM4STufFkaRpEenBGvq9XU2oa1X0cX9U=;
        b=QSq7/wUnkWC/Wee7M5xFOw5ELS1Vb8nHUWYYgxCmCtYgHaAx9Ie0JfO7Yj/+N0VhH3
         qSf+saKvEjmJDPH09Wj16xR0Su9uaJCmJKxyTG4LVjeMP6oA7Ai2MpTuy5LSp1gJlbwd
         2W73FIFTio9Yu9CSAxLKN98sXYd46oSh4HSvTs0KNxQ+4jbsEw5Zojp7jQefaJVQ1n0I
         R+GEIkFImCLXzTLeOqaCpDr99oawckumBPDVIrvtGC2RhI4dv5mAQXkHbIsAArdX2onI
         nhnNfwzcyKCADdU5VJS52fJrMIBdSk9UYdHDluuSbB/qc5YjZuwooARgHzAlATTFu+zY
         xZbA==
X-Gm-Message-State: APuU4Z9hewN712oMHIMg5IRscY+8JNZELf0LN0Y8LvgeBhYryxcfAEU8
	rGMPeq46sNfQCo7TitxHOZWKg5u7VJNzf0wgHXnJTJ/WxIPhNBkGUlDQ/dewY7+asv/6BqbLFOU
	A4O6Degjqqv6wipW4KvysLHxmDc822oY=
X-Gm-Gg: AZFdTZeVTaCnd47ksX6MLYM0Dh3kaiiLxjqJtFpMBZhztAf7qzkSGcBD66f32ooIUUD
	fkjxBrPGQdtgys1YWoiaxhhg8P1gBCLHE+J/NYcqGuksFlyZHpxpkWicH0zvfNHaprNIoAau6Zn
	LiUC1WSev45Q5SVW54wIRjHAMWT7KIEqIGVaqIYyp+YvsrMKb3gM1DwTEo9QXEd5My5MPiUOLit
	tmv/7+ZQPUJypg2tBqG/c7EPrbCnYD43CnDHtF4lg8uNlOHPYM4UabctGkYIO0hOg+R4ZxH9Kh3
	hrZEjzbb2T4H1FIs3uXf+x2M/gqpfccg9lXzSstGJO+ZhD4MUvKzKTkZPxChfoC/U9XshgRf8lP
	QPXb2Kere9iV61LZ12xs2raHmNFxGeY/tbffgNJYVn+X4XWMDZCH4c/GLQCPIhcNGxWv00FYPZx
	xGv0o+a2E6oWSZ2raQQxyQqp2XtWnNCXSq+Hlc24LBzmGs5FCjbybDH/bjkg==
X-Received: by 2002:a05:690e:1689:b0:67e:9b9c:e8f5 with SMTP id
 956f58d0204a3-67e9b9cf15cmr8876407d50.70.1796315966598; Thu, 03 Dec 2026
 08:39:26 -0800 (PST)
X-Mailing-List: selinux@vger.kernel.org
List-Id: <selinux.vger.kernel.org>
List-Post: <mailto:selinux@vger.kernel.org>
List-Help: <mailto:selinux+help@vger.kernel.org>
List-Subscribe: <mailto:selinux+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:selinux+unsubscribe@vger.kernel.org>
List-Owner: <mailto:selinux+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261126032924.1868720-1-tweek@google.com> <20261126032924.1868720-3-tweek@google.com>
In-Reply-To: <20261126032924.1868720-3-tweek@google.com>
From: Stephen Smalley <stephen.smalley.work@gmail.com>
Date: Thu, 3 Dec 2026 11:39:15 -0500
X-Gm-Features: Aa3M54pYDIvdsYkm73QpIKp_iiJpx03RiVf_YQB3eIDqHgjy9OnjPeyPtDkCsP4
Message-ID: <CAEjxPJ5SP70mBkecny3E8U2BiThHW5BhCb7AX3=j_qOwn=wFsA@mail.gmail.com>
Subject: Re: [PATCH userspace 2/2] checkpolicy: warn on negative-only type sets
To: =?UTF-8?Q?Thi=C3=A9baud_Weksteen?= <tweek@google.com>
Cc: selinux@vger.kernel.org, James Carter <jwcart2@gmail.com>, 
	Petr Lautrbach <lautrbach@redhat.com>, =?UTF-8?Q?Christian_G=C3=B6ttsche?= <cgzones@googlemail.com>, 
	Inseob Kim <inseob@google.com>, Jeff Vander Stoep <jeffv@google.com>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Wed, Nov 25, 2026 at 10:29=E2=80=AFPM Thi=C3=A9baud Weksteen <tweek@goog=
le.com> wrote:
>
> Policy authors sometimes write "{ -foo }" expecting set complement
> ("~foo"), when in fact "-" is set subtraction from the positive set in
> the same expression.  Without any positive types (and without "*"),
> "{ -foo }" evaluates to the empty set and "~{ -foo }" evaluates to all
> types, silently turning rules such as "neverallow { -foo } ..." into
> no-ops.
>
> Emit a warning via yywarn() when a parsed type set has an empty positive
> set, a non-empty negative set, and does not have TYPE_STAR set.  Using
> yywarn() avoids breaking existing policies on upgrade while still
> failing strict builds that pass -E / --werror.
>
> Because the check inspects the parsed type_set_t bitmaps before
> expansion, standard cases that legitimately expand to an empty set are
> unaffected:
> - Empty attributes (e.g. "{ empty_attr -foo }"), where the positive set
>   contains the attribute symbol and types may be associated in other
>   files or modules.
> - Self-canceling sets (e.g. "{ foo -foo }" or "{ attr -foo }" when attr
>   only contains foo), which can occur via macro expansion and already
>   have identical empty semantics in expand.c and module_to_cil.c.
> - "{ -self }" and "~self", which record RULE_NOTSELF without populating
>   negset.
>
> Add a regression test script covering AV rules, extended permission
> rules, transition rules, role-types statements, checkmodule -m, and
> valid set-subtraction/complement controls (including empty attributes
> and self-canceling sets).
>
> Signed-off-by: Thi=C3=A9baud Weksteen <tweek@google.com>
> ---
> diff --git a/checkpolicy/policy_define.c b/checkpolicy/policy_define.c
> index 349cd355..5e9715ea 100644
> --- a/checkpolicy/policy_define.c
> +++ b/checkpolicy/policy_define.c
> @@ -1729,6 +1729,18 @@ oom:
>         return -1;
>  }
>
> +static void check_type_set(const type_set_t *set)
> +{
> +       if (ebitmap_is_empty(&set->types) && !ebitmap_is_empty(&set->negs=
et) &&
> +           !(set->flags & TYPE_STAR)) {
> +               if (set->flags & TYPE_COMP) {
> +                       yywarn("complemented type set has no positive typ=
es and matches all types");

Doesn't correctly handle the self/notself case for target type sets, see be=
low.

> @@ -2903,6 +2920,7 @@ static int define_te_avtab_helper(int which, avrule=
_t **rule)
>                         avrule->flags |=3D RULE_NOTSELF;
>                 }
>         }
> +       check_type_set(&avrule->ttypes);

This call loses the rule's self flag. For example:
    allow a_t { self -b_t }:file write;
The parser records self in avrule->flags not ttypes.types. The patched
compiler warns that the set is empty, but the compiled binary grants
the self write.With -E the baseline accepts this policy and the
patched compiler rejects it. Please take the self/notself flags into
account at the target-set checks; keep the negative-only source
warning. The same is true for other instances of
check_type_set(&avrule->ttypes)  (lines 1791, 2286, 3572).

> diff --git a/checkpolicy/tests/test_negative_typeset.sh b/checkpolicy/tes=
ts/test_negative_typeset.sh
> new file mode 100644
> index 00000000..23204c05
> --- /dev/null
> +++ b/checkpolicy/tests/test_negative_typeset.sh
> @@ -0,0 +1,245 @@
> +# Valid type sets must compile cleanly with -E.

Recommend adding some test cases of the above scenario here.
