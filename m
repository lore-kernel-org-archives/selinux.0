Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.171
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797443302;
	b=jfXrLEvAKuIKtX9EuIixzmxSeKJaKOJFWiV5toj2zJ3mtoq7m+WzdiNC2e0REts4YJ5/
	 zZ21BIGLCuiF3JXidyHAQ2oAlxG1KA71PwaemmKG0sqHdyarcb9y7/4TwJXazOJy6R9BU
	 YN63TolVUzgdCmLlY9qURVLwByhvchMNZ1DUgEvLgyJfMdnxoIEwz6LJ1EXdlkbdeFgQF
	 u+lfv1JJD4ZwgaLCkGFxeQ7IESFtW4FIsX+Ht6HpYZL51PHt5kyv0q83huRVDaUbsAOrQ
	 QVXpXl25Kv0xwRgvv7Dp/PWR6l6c0/U6ANeEByCUaJ4GzCgLzkPrH8Z4gwBBNwMV29Q==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797443302;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:MIME-Version:References:
	 In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type:Content-Transfer-Encoding;
	bh=X02ZbXirWsfPLc6LNAY0coQPvHvNtJsWg6KEkZXg3aw=;
	b=Y7j9dx2ZpN4k/m5bPsbut+QHFJveJjiZjFw1eYgsSYTWUQK/lylF3tWfHNUiBWHlof7J
	 +o05kcO5CzhUq1PX/JYCR8j/92AXWGLhQswnsTNus3NItTuV99BjhgPFCuNQ2OnRP/VAk
	 X+yZ0XRD0OCzMteZWwPjhQPZbOjXs724AkbVrVftnwO/oxk2LgdosSn84i5siU4+xRrC4
	 INpaCVDPaWloxWS0gsGwwIW04MMFuOx4KpgTMz6/X5lnf40O7KCDSfh0JVwSqy6vQi3rD
	 xAwyyT7HyHCjTfdySZxfelxddIEH8GVdqMy5vfA+zT8vlTZVdh8ZdjyOILtTGGjJDDA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=vKQykz0t;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.171
Received: from mail-yw1-f171.google.com (mail-yw1-f171.google.com [209.85.128.171])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 875F4606A31D
	for <selinux@vger.kernel.org>; Wed, 16 Dec 2026 17:48:21 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 875F4606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=vKQykz0t
Received: by mail-yw1-f171.google.com with SMTP id 00721157ae682-8b502b9b702so22581737b3.3
        for <selinux@vger.kernel.org>; Wed, 16 Dec 2026 09:48:21 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797443300; cv=none;
        d=google.com; s=arc-20260327;
        b=H0TxO4cGninGKS02H3OYZrVbfvmus/UfPKjMYhcWkCCObHoGO57OjMEre9Arv64yey
         WnZl8ivZ9oq6txUZrEH1SaitTiUFPsVTqUQplSbzrtB5jhzrsy/FSCutV8Jqqp8hQyYF
         bDN5YQ6B779p4BPWYAHf5FFcLRmBReyHVHwanfMZGQ0YxSRzLooAlpDeixA97zzD/1l2
         fDwHu84ZFwmbKJbzGDmppe7PIsELBrFE/740wRsNxhmfGvLeEw8zBrQ1HN3bzHhnHcGO
         bGvh1i7/H1bfDgqrKb2TKFMkNFZr3LqTGBwCOI7mJeeRe+Lc4CmPOauaAWvCmle9DuCC
         M7vw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=X02ZbXirWsfPLc6LNAY0coQPvHvNtJsWg6KEkZXg3aw=;
        fh=BszdgkZjMgwmyY4h0WGUR/y/DgLsg4KSM8NxxdpgErE=;
        b=aM8CW1Oh8nhQhG6aBLHOzwRmE54mvQCYaQHKDc8qQAXmV1/EDWpCnbByZUOwrWi2lA
         w32mmVylgCRYqID5S/TbE4vgt6FMaec92yvodKp8cgHmaTRI9i5hQgZxIY1mzAKls0/o
         X31VIAGJqSRyJBdioZ0YJziuYOUI0S+vtuihl3y+NJLXre//i7txS2laVp0bP4f91It1
         31QdYChBxl/H6jaBQYv1axw/ekZOzvdO7YxUzrCj0GcvHF1EpeDDDylzwNXRAyt1Q3SE
         ysp4oNOpiijMA+M974SOlpf5CvxQ4fJGEPLWHr+f9OUBBKVjU96M7Hwtap8LpWEiKFO9
         UP6A==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797443300; x=1798048100; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=X02ZbXirWsfPLc6LNAY0coQPvHvNtJsWg6KEkZXg3aw=;
        b=vKQykz0tAK6LGjNOqPkSwXrxMcC/6hzSdNhujYE2dlXRscMTmLOeIePaOPG6/v9+F0
         ihi/UsD8+x88TRbKHui11UKHfTKMiKk38AAmfNJ923x4gjhoww9x6a1gBXvbk7CnO6UC
         cvWa8cqMLFgiKAsHxMFdC3ytKk3yTk4LqxZSP8T+9JeliJ9G+1/amm50oS5wRG5Ez9o5
         vKcCWbYOUPaQdBqHTmm7mDtIGTIz8MWIeRIpFbARJxLwyHv02t1RiTOWtD6d4ixmb2Bp
         jDCoOsxTRc8QUOV4FEx6BQAgKFTfMCP0HxeV1RLfHaAQbJ9Ns1wf3bnm2Hx3oe1anWpo
         bS4w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797443300; x=1798048100;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=X02ZbXirWsfPLc6LNAY0coQPvHvNtJsWg6KEkZXg3aw=;
        b=EfdhySbdtfzOV6yYiqRHKTp0nT2UsHR9sZqRIhX4hAJcLAkust9ix/gAPspH0XFzNa
         qrlNLtKEq7Cbc2Wj8+tGjpaFUV04NgH/hYBTMjXdV58OZwtq9H3rxSGxQ422zVOZ2c40
         KirUzm/9VmGgqrcWnl8GsK21Zo+IOZ/sw/0qGJqb9zvbpUxdNWp/CKR8DGaY76SVfjrD
         8n9VOzfgHcWj8D1Xmrex7mBTpV5a0oK+/onMXI5jAyFOvHsSpZ0Rzg2TmuaIvp2TIBSn
         R0qLMn10L12WWjPyJAkX8XBn+CTPjaZU5q/zOeGrNJ3ajiQ5s204lKKxfcMTr5esyYtp
         Bz3Q==
X-Gm-Message-State: AB4q+uHIfggMuMG1CKXpfSo9vwaXKSMnC+wp2HKsNdnvgOIHBttDrCdW
	0LRt4sPdo8lrhW4MWL8LOalN2IrK/8qdp+zBEMapDMbJZdu7L29eu9bQjdbvEZnr5FhI27sVvza
	p8+ymYkOdpUsoT01kQdmxX/G2yciJmo1C1aIM+Dw=
X-Gm-Gg: AZFdTZc6cODjERWyfBrFebpiThtEHAtJrn9eHAudhPTF1NKrfMBwTRs5Jj+zsSRiJaP
	zm++1ZgU4vnOppf66YAH93BgXrtZMZnCFb0QksMeO4ZmirucKdKBmaEW1VL5qdnBM4I9pYP2XDr
	ZXmjNhS9apvxLq3QKklATISWzLClBhGJUb5m66PrUvccfkNHwztzMCBaB1RMmzCCuimQtyoKjJ7
	dLU3pX8weTJZdudIWqQV9tGFPlaRze+rdGMzPqY40VLLPV2DF0TAzY9GmeLkSzsn/Rb3HDXsSe2
	NYNo/TYy1tizGY5MroOGnS4GoK4EiXa19EWS7y3GJOtOepNCgDlXKErTqTqCIZaXdL3eu4TWpY7
	kKsGINz0LXedKgNPBmg6lwW4Sm8WEbKxCzsG7pmZaH9u0Knzwsf+KG+gGiBelNyZBfT10wx7w/D
	Vd08QInCWAlvNNZpF1hUaNMTizdlGVeRjwj1cVd9R2YenWcb59yss7GPJVwQNXI7QUsK+w4qNc4
	2zsv78BZUrhdBE/k6DBInNuBonFhg==
X-Received: by 2002:a05:690c:a419:10b0:8b0:aae7:5c75 with SMTP id
 00721157ae682-8b7bafe4440mr9305157b3.4.1797443300523; Wed, 16 Dec 2026
 09:48:20 -0800 (PST)
X-Mailing-List: selinux@vger.kernel.org
List-Id: <selinux.vger.kernel.org>
List-Post: <mailto:selinux@vger.kernel.org>
List-Help: <mailto:selinux+help@vger.kernel.org>
List-Subscribe: <mailto:selinux+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:selinux+unsubscribe@vger.kernel.org>
List-Owner: <mailto:selinux+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261215205317.462-1-bsloane_git@owlcyberdefense.com> <20261215205317.462-3-bsloane_git@owlcyberdefense.com>
In-Reply-To: <20261215205317.462-3-bsloane_git@owlcyberdefense.com>
From: Stephen Smalley <stephen.smalley.work@gmail.com>
Date: Wed, 16 Dec 2026 12:48:08 -0500
X-Gm-Features: Aa3M54oOWc5P6KLc0cIsDY2cioTTfPLRwp_brcGwJE8da4mSooYYRJimNDiUyFY
Message-ID: <CAEjxPJ43jo7A+v9CymzC6YbH3Z=JaNLAn3R3yrGQA1Y82PXUGg@mail.gmail.com>
Subject: Re: [PATCH v2 userspace 3/5] mcstrans: Report filename during config
 parse errors
To: bsloane_git@owlcyberdefense.com
Cc: selinux@vger.kernel.org, Brandon Sloane <bsloane@owlcyberdefense.com>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Tue, Dec 15, 2026 at 3:53=E2=80=AFPM <bsloane_git@owlcyberdefense.com> w=
rote:
>
> From: Brandon Sloane <bsloane@owlcyberdefense.com>
>
> The setrans config file supports includes, allowing a single config to
> span multiple files. When reporting configuration errors, we now include
> the filename in addition to the line number of the problem.
>
> Signed-off-by: Brandon Sloane <bsloane@owlcyberdefense.com>
> ---
>  mcstrans/src/mcstrans.c | 23 ++++++++++++-----------
>  1 file changed, 12 insertions(+), 11 deletions(-)
>
> diff --git a/mcstrans/src/mcstrans.c b/mcstrans/src/mcstrans.c
> index 002240c0..d9da04ba 100644
> --- a/mcstrans/src/mcstrans.c
> +++ b/mcstrans/src/mcstrans.c
> @@ -811,12 +811,14 @@ static int process_trans(char *buffer, process_tran=
s_state *state)
>         tok =3D triml(tok, "\t ");
>
>         if (!*raw) {
> -               syslog(LOG_ERR, "invalid line %d", state->lineno);
> +               syslog(LOG_ERR, "%s:%d invalid line", state->filename,
> +                      state->lineno);

Just above this hunk, "invalid line (no !, =3D or >) %d" was missed and
still lacks the filename.

The errors in add_constraint() ("unable to parse line", "unable to parse
level", "unable to parse cat" and "unable to parse mask") have neither a
filename nor a line number. That is not new, but it would fit in this
patch. Reporting the location once in process_trans(), when
add_constraint() fails, would be enough.

> @@ -888,15 +889,15 @@ static int process_trans(char *buffer, process_tran=
s_state *state)
>                 ebitmap_t empty;
>                 ebitmap_init(&empty);
>                 if (parse_ebitmap(&state->group->def, &empty, tok) < 0) {
> -                       syslog(LOG_ERR, "unable to parse Default %d",
> -                              state->lineno);
> +                       syslog(LOG_ERR, "%s:%d unable to parse Default",
> +                              state->filename, state->lineno);
>                         return -1;
>                 }
>         } else if (state->group) {
>                 if (add_word(state->group, raw, tok) < 0) {
>                         syslog(LOG_ERR,
> -                              "unable to add base_classification on line=
 %d",
> -                              state->lineno);
> +                              "%s:%d unable to add base_classification",
> +                              state->filename, state->lineno);

Also not new, but since you are changing this line: this is the
add_word() failure, so the message should say something like "unable to
add modifier" rather than "unable to add base_classification".
