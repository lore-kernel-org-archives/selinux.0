Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.52
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796406776;
	b=OX5k68OHkwb8rfLez7EUJa4aLBMCUAk4A0oiGrWxMBIi0ujpJoNiIVI7MXjw3DC5hhPS
	 K3EPknWIETulsiIwK7qEgpX4np2JXrNWgxxUBngQQGG8zCdYxFNzOHg7GX2RAs9g91mUl
	 4/WNE6bmiOhpCbbm9JLgM+9deUfmGb9SM8Ououif+1HYEbZC6Puare0kvCvwXjM11QrjE
	 jajpfqGxVR3+DvXmt0a4iRIXzUCxsb+tiqMzt8EEW54WR6LBSmIGLMZQ+jQ4T8me9slpf
	 MCyTtnIcSm7+1cl0ibQmAjsdcSaOFnZK8aATgG81M0Gvb/MnDtHv14aZBR2IvMaaEkA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796406776;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:MIME-Version:References:
	 In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type:Content-Transfer-Encoding;
	bh=FMbMbtIihTX6QXDxroIA6XebyG/BVVk4udF/6YLVdMw=;
	b=WnAwAS2Zz2FZpQNy1XemORLE3UwyDtvrezq50g+WYKUgjrcoRPEG2KF3e456fR6rxz2l
	 gcsHLUurSZdYvX+bnfrQzvHWagyu+j5pY3WFlauuYB527gkQV/ZCHklAJI5FIvoQt/QoP
	 XzPlu9yFtP17HXALVIREeKeZVaFF1/iYk5lrQPf1C6xX5pLtJz+yaoBREapXuyZl61WZk
	 ejg0vvFzKGcnXx+9eOm3ovNYlK3nXTcZtc0gr0oTTnxl4DgffEtehPSp+8nKcPqkfKQWf
	 ckyI+5ywWkuUQ4VyJqSoo/Vs2w4Xva6uQuA6KbhjXGllUUdMqAwOBc+hqcuBgsVyMJQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=LfySZzU9;
	arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.52
Received: from mail-yx1-f52.google.com (mail-yx1-f52.google.com [74.125.224.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9109B606A32D
	for <selinux@vger.kernel.org>; Fri,  4 Dec 2026 17:52:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9109B606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=LfySZzU9
Received: by mail-yx1-f52.google.com with SMTP id 956f58d0204a3-67990a45e02so1178965d50.3
        for <selinux@vger.kernel.org>; Fri, 04 Dec 2026 09:52:55 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796406775; cv=none;
        d=google.com; s=arc-20260327;
        b=kgSPz5IADMeabbTf0IhFGNzr+4j3M4Ro6XzxtvfIZyFfWvIyDwIWeRJFhOJ+JYhKO6
         oF3mWAbk8xW7AbfjD+CzQDXVfoo9rSH7dWAW4KLdu+ULnYQ65nSO+RI0sD6InO8Ctvrs
         rD16GEU/pFTd4VUzalfvt3yz04ATYqPor0L4eqWSG8Mqf3ERGYQee7n/st5eXanSzbdg
         Xi8dzPDoc8UDz0en7Jh1F8psTq/Pr3OApIHguXE/LpUBEMZcGfsirUs/6XN0JOC53YV2
         djK0yRvok4btHHdzNXOQD0KfHQA9jGgexeFlGID+E2BBtxQ4q+1x1RZprEWZdm5Tljw2
         iNOA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=FMbMbtIihTX6QXDxroIA6XebyG/BVVk4udF/6YLVdMw=;
        fh=XCM8fo7IfM89sTn06SjGxcUqBXOhXzH4qY9c7awlrP0=;
        b=TSzMwoKD3DsKLxEG+yZtMDlKjfqI5DAzujcTbaXZ15dTgoiIZFbxpUKHwX1W3iHjoH
         4unSAyoLec2NN47EnvWQ+1imBB0KXe1ttyJzrw0z7BML/YyTxVpsS4oJRKJKsV2wnVkd
         xh3eJXJGuvX4Z5Bx2vkVBi7iE86+kymtYtElI803LjdDFYhnej8C5GsLLe2vQyeQjv/g
         9Q1ASOd0fCxFdaKxpfW3fbnmuRwJIZL0d/Wwpl2oaRtaQ+76F40iWb3CleaM35KPTl+S
         5mXTCR9yvunPeoez8i+2+yRLtwcl/4+kWJLZ+ZjEI05MRHCII+7GTAPVAc5t0LC0XXw1
         HG2Q==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796406775; x=1797011575; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=FMbMbtIihTX6QXDxroIA6XebyG/BVVk4udF/6YLVdMw=;
        b=LfySZzU9CnBFW/QPl9daPF15HM7eDLqTCRCPKxOzxmk9WwqXd7MF/axOqUrsxIpuBK
         q7djR0jX514gMMutaRrkCa52YW1BR7YIdmCJxneRcZOuHPy4C01pimZ7ljVghPfS0vHf
         JVwhMzZPGG6KSajWsIPR6TNHbC+uj9Zrtt7Q5CkuqpNNskbqeB1np0k4nQb6ZWW0rjOf
         X9FZA+dLWLlgP8JGP7gA5jJXmPNvlM3WqqwmUOkhgJ35RiJCNbqkUyB61e/Ra7AlhfMZ
         7YDbXJI5Xmyk6I04eMj7coU5eGavUUBneBhNyb2+lhLT96DP4UU/zrwoXKFj1VPdkbwR
         +9cg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796406775; x=1797011575;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=FMbMbtIihTX6QXDxroIA6XebyG/BVVk4udF/6YLVdMw=;
        b=Z4jgcGETLaxe7fNe+woKGMo6KpHa5y2tpybDwYTzVIcoYRN3kyoIbvEk00F0l552HY
         rxXVnolfaHLCkhj5oqDEf/YSzwSGwcpypifn5dmD+vnqI29UZGai/V28yBvdIyIVhZWL
         F5K0plKHE285VlzGP24stTtXk5S47BNqb0fqNCIPz5+fcHICT3AS5vKWdCJ5lKcnNHbW
         NwA3mcez0asMl2FPqhOd4DD907TOvbFtKiwljcMBAb3oB43Oj/12AqnVgsNJeHjp3z5V
         JrTI5yhV1gVntixgItCFp7tH/kuOCKgbJ6JQ7uZuHyFDJ/7/d2pJ8T9TAOLAcvgxL7Fe
         7RWA==
X-Gm-Message-State: AB4q+uHgzPq2ft1G/YkIfGDGHxw/ISAA8sCvbKPhXGb/NOvhLOCumlRK
	+WtT0jx782lBWZ2O+KemtwXnKtaKGYMC8Fd+6eE1RJHuuNpZBUQP8c5BA44XSkk+R+rFmMuWXMC
	ZppNc8wuqgBxOgUZ94V9F1tGvGR/W3/NAoERy
X-Gm-Gg: AZFdTZeUh/IzyFqB3P+Nn1Qmqzzyn8UCk/f+NJ5zNTUu6iFLGf60NwiqEFCG9NwXOKG
	Yo6lCa+PKgNA/VbAtxHRayI5IPJ0CVEd1VUkxIydqtVm/Muo57/eDe3iAR7Q93sAo0uuEiNmY4r
	b29rk/gbv1nXFD4pOGydw9AwYrNf+iaJ94ttfEG89uHY2a0Kk8wG6LKm6zZinItwhPdg5E48asK
	VKPiGtH6qR8PQdI+2u3oUaSPWDftQKFKoOI1cChF4THgGuLo3gUZqy+WZHYHp+UKxKfsaa02ZoW
	0j+SR1wGVGgimz1Rj+doc4deS7mml55cUfcRl26gLoVrY7afp05bz2Ssbz6ETHOw0j9XIfPndIP
	tJZCX/o9QZhGNWrGhbkQqs1tipnsgXkL8JnTPsF1TDZunCUq9nJoJf7AIcJxCebrmrFQJ7pOv/Z
	2HbtRVHxykgJ2m3EDOaVz9owRzJ6A1+vy/upqrJHG+ZdTt7jvUIV3y9oZNSA==
X-Received: by 2002:a05:690e:4810:b0:67d:c4c2:1761 with SMTP id
 956f58d0204a3-67f724893b0mr1035577d50.103.1796406774664; Fri, 04 Dec 2026
 09:52:54 -0800 (PST)
X-Mailing-List: selinux@vger.kernel.org
List-Id: <selinux.vger.kernel.org>
List-Post: <mailto:selinux@vger.kernel.org>
List-Help: <mailto:selinux+help@vger.kernel.org>
List-Subscribe: <mailto:selinux+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:selinux+unsubscribe@vger.kernel.org>
List-Owner: <mailto:selinux+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261204133043.1270852-1-vmojzis@redhat.com>
In-Reply-To: <20261204133043.1270852-1-vmojzis@redhat.com>
From: Stephen Smalley <stephen.smalley.work@gmail.com>
Date: Fri, 4 Dec 2026 12:52:43 -0500
X-Gm-Features: Aa3M54qNkspDQkzwjWFNmOYZHObFqGL9-_1BjW8giCo6HVi3H_pmtb1lrJlFrCk
Message-ID: <CAEjxPJ5Ss0zJXjXmCSgNXAs7dnOq+REuhqJxvbpbaBzN7JmexQ@mail.gmail.com>
Subject: Re: [PATCH 1/2] libsepol: use primary type value for aliases in is_id_enabled()
To: Vit Mojzis <vmojzis@redhat.com>
Cc: selinux@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Fri, Dec 4, 2026 at 8:30=E2=80=AFAM Vit Mojzis <vmojzis@redhat.com> wrot=
e:
>
> is_id_enabled() checks the enabled block's declared bitmap to decide
> whether a type is available.  A TYPE_ALIAS datum has its own s.value, but
> its declaration is recorded in the bitmap under the primary type's value,
> so looking the alias up by its own value always misses and a required
> alias is reported as missing at link time.
>
> Use type->primary when the symbol is an alias and keep type->s.value
> otherwise.  The all-scope declared bitmap check stays unchanged, so
> declarations in disabled optional blocks still do not enable a type.
>
> Fixes: 5db3451844f4 ("libsepol: check all declaring blocks when enabling =
types")
> Signed-off-by: Vit Mojzis <vmojzis@redhat.com>
> Co-authored-by: DeepSeek V4.1 Flash
> ---
>  libsepol/src/avrule_block.c | 8 ++++++--
>  1 file changed, 6 insertions(+), 2 deletions(-)
>
> diff --git a/libsepol/src/avrule_block.c b/libsepol/src/avrule_block.c
> index 7293b6fc..8282a667 100644
> --- a/libsepol/src/avrule_block.c
> +++ b/libsepol/src/avrule_block.c
> @@ -166,17 +166,21 @@ int is_id_enabled(const char *id, const policydb_t =
*p, int symbol_table)
>
>         if (symbol_table =3D=3D SYM_TYPES) {
>                 const type_datum_t *type =3D hashtab_search(p->p_types.ta=
ble, id);
> -               uint32_t i;
> +               uint32_t i, value;
>
>                 if (!type)
>                         return 0;
> +               /* An alias has its own s.value, but its declaration is r=
ecorded
> +                * in the declared bitmap under the primary type's value.=
 */
> +               value =3D (type->flavor =3D=3D TYPE_ALIAS) ? type->primar=
y :
> +                                                      type->s.value;

The declared bitmap never contains an entry for the alias itself; what
this looks up is the bit that declare_symbol() sets for the primary in
the block containing the typealias statement (add_aliases_to_type()
passes the primary's value down). That accounting is itself a bug, not
a design to build on: a block containing "typealias foo_t alias
bar_t;" is thereby marked as declaring foo_t, so

    optional { require { type missing_t; } type foo_t; }
    optional { require { type foo_t; } typealias foo_t alias bar_t; }
    optional { require { type foo_t; } allow a_t b_t:file read; }

lets the second block satisfy its own foo_t requirement: the first
block is disabled and foo_t is never actually declared, yet foo_t, the
alias block and the third block all survive into the kernel policy,
and an else branch of the second block is dropped. Mapping the alias
lookup onto that bit hard-wires is_id_enabled() to the mis-accounting:
once declare_symbol() is fixed to not record a typealias as a
declaration of its type, no block on the alias's scope list carries
the primary's bit any more and this lookup goes back to failing.

Since an alias cannot be declared more than once (not even with
--multiple-decls), it does not need the declared-bitmap treatment at
all: resolving the alias by the last block in its scope list - the
pre-5bd3451844f4 behavior, still used for classes, bools, sens, and
cats - is sufficient, and stays correct when the declaration
accounting is fixed. symtab_insert() places the declaring block behind
the blocks that require it, so that last-block rule holds for the
required-before-declared case your series targets. I'd suggest fixing
it this way: skip the declared bitmap for TYPE_ALIAS datums and check
the last scope entry, and stop setting the declared bit for aliases in
declare_symbol().
