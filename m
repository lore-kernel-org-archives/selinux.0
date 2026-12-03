Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.54
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796322094;
	b=4qutJsuUilqYp74nTH/kKIj/gY6YfCsMcubvYX7OjDZzWdxRa2Oc1lWkVxyvECFQn0wj
	 Cux9K5D5OxBvEmYUKLlk9ztgbBrbx/Vy19/G4yqCkZ5V6reJG8zLC0w3jJwgcNuQLMrbz
	 6RfxSdZxfH3NDcTnpQQG45Law08CKhjIDxPkD6n/abHkARgLPnRNuHK0Wd04tYMFYvz/f
	 asShv2MwX57IoqTjSR2ULSb6k6OAKqG60UtUOSyCIz3sEq8VYKKkoQUURHdHp3qjX0qOz
	 sXVj5y3ACm9zISvCqY4YTmrFlUb1Smu85jlwGj3IDQdxaHaK3UTlBhFH+kZArwcpvug==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796322094;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:MIME-Version:References:
	 In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type:Content-Transfer-Encoding;
	bh=bjtpadTP/bdKAITO3BtUpGAtS8McbOiclGOrCCGgexY=;
	b=XOzffp8wbOw01rNiujESBa5ahisLZUgq9+d/ihhp54H3I6LbTKYjltCOrMTCT2C28q3c
	 Xm7NYfO7dOM7oXtGIoJDToYorfCPHX2Ep7/9xvdZ/XrZrzoCbhxUss71vQt0h7qGj2wXT
	 b2sLog4tItcXYUwsNH4bAmXEqcpmYi+GNACyazX71WE/RfZkaXpf7mgtIyKWyxYY1Yb6v
	 LX4duRpxIiAn1KopbJQAg5IQg+K/AkgEOAa4CM5CyGR7RYEFgAc1kaghCIc995l1Hp89F
	 vDRb4BrGOOeRvfp4fD+NAew63Montk0RoWpBZm+MWBjE7BPOV7I7iPwBGvKJzbHe5BA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=JmNQZ135;
	arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.54
Received: from mail-yx1-f54.google.com (mail-yx1-f54.google.com [74.125.224.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 88CA5606A322
	for <selinux@vger.kernel.org>; Thu,  3 Dec 2026 18:21:34 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 88CA5606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=JmNQZ135
Received: by mail-yx1-f54.google.com with SMTP id 956f58d0204a3-67db1f6f50eso112162d50.0
        for <selinux@vger.kernel.org>; Thu, 03 Dec 2026 10:21:34 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796322093; cv=none;
        d=google.com; s=arc-20260327;
        b=nTuSwX9pt+HJuhkQhKkbawRGIoc6owmR6MzoMvYio8W6FvJzjLVxXwec+PMo/1btVV
         65Ck3u9L8bkqtTgM11WXWfRcPGmAJY5xOdKsZEQf2+oaRyhyr1Q5DI5NTUcyxemm0sX+
         ypvQynG9sm+bLEIe6P0V2v3Vjvh5ajZzgou9dlB0KF78+kPrLKghhi42KWqStXzh4OrJ
         mirmn0LNIKgMMlnNCp0mc33X4vs9j0ljKqEV7RTTX8T3n9G4/gWZonHm+hrVnUcK1CCL
         l3roP8ONIh+Hp96IB4i1AO1irIDDjZmLB0GdiYUc1HfLwFbbVex8yP/QZGPniKY1hno0
         eCkA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=bjtpadTP/bdKAITO3BtUpGAtS8McbOiclGOrCCGgexY=;
        fh=5BxwEK/iVIzhs7kNCBs0/zEkT4yGKFLka6Po5B0u4CY=;
        b=nSVGPd7RwD0A4maNiG7o8w3o/0dN/r+CjzxbQvXQm03r3QYJqDMnn5fybY6GV4OEL9
         blygTqABgKxF1/2gJF0zTJrw6DwknMAcx4t2ZmU6bXC8URWMXQJ4Rg48yTzTEyDj9voq
         BHzpTJubFe8s3dT0bTHnDi00oZC2SXw+IdTLmQjygJQZlWFgwDGALI97rg93ftB79ZhY
         5DwQpfxzDYFnqtPZ4r0mAIdlw9842QWkz80ZTTSnJyZ9e19BBmyRN2gMHMj/yLSeNxCG
         8qv35q9dHnu3abud4WZ32qBebVtx5LPVKe7x5BSm9iyfcUYWJZUNKANxmJ7kDhfhmCeo
         JA2Q==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796322093; x=1796926893; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=bjtpadTP/bdKAITO3BtUpGAtS8McbOiclGOrCCGgexY=;
        b=JmNQZ135CqLOsW8mE/uvY3uzboJBVGXwYHgL+KCfSseWJiItVGdbkvz0tp3OC+AxvQ
         QLN94axhfErAq8YE60g8xK3xHTI1iSesok06LLa94Acx/9aKzpzZddm83UGAoaHRSQvm
         ay08MbFfmDnKKiY7WuzCyMxaXc4Xch5uemftxAWY+KGcSxc67B87P2Is7F9jy+xIwjwO
         q7IETiXN6mcEfpKVxBGPADcrIZBrf3qjMl6SJ8R35nSse384UveUcL+hQHgTLEFppz1R
         zNox5TKNjNQ1tOn8fWaLzwqRF5/La2jJJqAjK65DaM9x6IT8AJ4TZh4fjYiA2BxCAIAI
         M9ug==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796322093; x=1796926893;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=bjtpadTP/bdKAITO3BtUpGAtS8McbOiclGOrCCGgexY=;
        b=l0qfHTrx/+4+DP9Awc7EOKJsNVhuWTSCdoyjOoQJ5szYy4pDnbFVl58bQij9bPCk6z
         iuelZnHcdvT9khqNOJ5Wd0Gt4yrdGFCzeHsoFznwRMNoqogbg/mshSz8VCEXOOAhOSdv
         otTRiR2hnB8BWGeJRDLIVk3wcWo7bGM+PtOeV2MweXfYLmYQSgCh66aJ4yDWDucs+LIV
         buLEKOlc5sbfDjZiuQBXIC3XT4l9kNB35LTxqwVoBdiXjrkcY2kpXdJk7Q0pg4JGT+g0
         yzcQ/XjSSxrVGg11E6ZH9TXDumGk+jCXGVh38XpmCABZsdqnkVbsbu/LlT1syVqq1g4F
         d7dg==
X-Gm-Message-State: APuU4Z+dgMWiUEzDp4rK+rYMSEtJSJzyWHiBO0y4v8KhvPTMvAG7Ys3d
	dCfUyEV3EcP/zJzyyzgB9iogcMW1DUxrQ1JQugWbqpl5qupVyDUeA3NQmhrvwGEnZf9VA6iQXBB
	nMF7rpYHyDnLgB+CJpilQk2fuuedK5Z3U0+w37Yc=
X-Gm-Gg: AZFdTZeX2NeaIqm8fjvFFRJygWxnq5M4jRn3ZfHTSw/yiibMWC6zUXLzeJu+ZmSOaD+
	pPvZAbROKw4/8kfI68nzr9HnWnwADxA6VREE1U8Bjp7cRAvvemJejFR9x0FAqB5c93g5SXz+5dj
	9dCnWTCrIcM/R9v/rLS+vWoUL4lwy4qD3ut0zgoRo7ZQajlNMW3KUVLKKNauzz3wz7k36wQ1hoG
	wjg6hCOKbhmNPK0iIHoAbc5oWnbugEtlfyzMvGBj/R0Uzd8JXwO41+EhQjj7uNM5Y48LWU4gY6B
	IlizzrytBHRsGFQOpUR3GXDPvBbzNArDzHX8y9SULdtkmQhHlGeJqP1jwTqY1xpsyZNhmgfyfR0
	WOZFjZ/MUUUHCzCKQ41Op5J2PRR5E+xbjadP8BfEz8ZiqcLqjWpb2SHJqMgaaAZa3tHeUyqknzd
	U/vbtUzY+mWr22gO4E3rceDjpPfEahMRB6GwzNeIYhUUhisZQl01DNWQU8tA==
X-Received: by 2002:a05:690e:12c6:b0:67d:b4d7:6351 with SMTP id
 956f58d0204a3-67df44b86fbmr23047944d50.95.1796322093525; Thu, 03 Dec 2026
 10:21:33 -0800 (PST)
X-Mailing-List: selinux@vger.kernel.org
List-Id: <selinux.vger.kernel.org>
List-Post: <mailto:selinux@vger.kernel.org>
List-Help: <mailto:selinux+help@vger.kernel.org>
List-Subscribe: <mailto:selinux+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:selinux+unsubscribe@vger.kernel.org>
List-Owner: <mailto:selinux+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261110112931.99557-1-cgoettsche@seltendoof.de> <20261110112931.99557-2-cgoettsche@seltendoof.de>
In-Reply-To: <20261110112931.99557-2-cgoettsche@seltendoof.de>
From: Stephen Smalley <stephen.smalley.work@gmail.com>
Date: Thu, 3 Dec 2026 13:21:22 -0500
X-Gm-Features: Aa3M54rxvLIHR-I_93MiWaRoLWZU1K6kCarGjvvHHVfaAtmjHdrGntqbZD3y8Jc
Message-ID: <CAEjxPJ4nyE=bgsehZT0=sCtvvG5gXS2C4kOf5uFZUcd-o16tGw@mail.gmail.com>
Subject: Re: [RFC PATCH 3/8] libselinux/man: document previously undocumented functions
To: cgzones@googlemail.com
Cc: selinux@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Tue, Nov 10, 2026 at 12:54=E2=80=AFPM Christian G=C3=B6ttsche
<cgoettsche@seltendoof.de> wrote:
>
> From: Christian G=C3=B6ttsche <cgzones@googlemail.com>
>
> Add documentation for exported functions that had none.
>
> On existing pages, with .so aliases where missing:
>
> - getseuser() in getseuserbyname(3)
> - context_to_str() in context_new(3)
> - set_matchpathcon_canoncon() in set_matchpathcon_flags(3)
> - security_canonicalize_context() and its raw variant in
>   security_check_context(3), which also gains a RETURN VALUE section
> - selinux_get_callback() in selinux_set_callback(3)
> - selinux_flush_class_cache() in security_class_to_string(3)
> - selinuxfs_exists() in set_selinuxmnt(3)
> - selinux_reset_config() in selinux_policy_root(3)
> - selabel_hash_all_partial_matches() in
>   selabel_get_digests_all_partial_matches(3)
> - avc_context_to_sid_raw() and avc_sid_to_context_raw() in
>   avc_context_to_sid(3)
> - the remaining policy configuration path getters in
>   selinux_binary_policy_path(3): selinux_homedir_context_path(),
>   selinux_file_context_subs_path(),
>   selinux_file_context_subs_dist_path(),
>   selinux_customizable_types_path(), selinux_booleans_subs_path(),
>   selinux_translations_path(), selinux_virtual_domain_context_path(),
>   selinux_virtual_image_context_path(), selinux_lxc_contexts_path(),
>   selinux_openrc_contexts_path(), selinux_openssh_contexts_path(),
>   selinux_snapperd_contexts_path() and selinux_systemd_contexts_path()
>
> On new pages:
>
> - selinux_restorecon_get_relabeled_files(3)
> - selinux_trans_to_raw_context(3), also covering
>   selinux_raw_to_trans_context()
> - realpath_not_final(3)
> - selabel_cmp(3)
>
> Also add the missing alias for matchpathcon_init_prefix(), which is
> already described in matchpathcon(3).
>
> Signed-off-by: Christian G=C3=B6ttsche <cgzones@googlemail.com>
> ---

> diff --git a/libselinux/man/man3/selabel_cmp.3 b/libselinux/man/man3/sela=
bel_cmp.3
> new file mode 100644
> index 00000000..c87511e1
> --- /dev/null
> +++ b/libselinux/man/man3/selabel_cmp.3
> @@ -0,0 +1,50 @@
> +.TH "selabel_cmp" "3" "2026-06-18" "Security Enhanced Linux" "SELinux AP=
I documentation"
> +.SH "NAME"
> +selabel_cmp \- compare two SELinux labeling handle configurations
> +.
> +.SH "SYNOPSIS"
> +.B #include <selinux/selinux.h>
> +.br
> +.B #include <selinux/label.h>
> +.sp
> +.BI "enum selabel_cmp_result selabel_cmp(const struct selabel_handle *" =
h1 ,
> +.in +\w'enum selabel_cmp_result selabel_cmp('u
> +.BI "const struct selabel_handle *" h2 ");"
> +.in
> +.
> +.SH "DESCRIPTION"
> +.BR selabel_cmp ()
> +compares the two labeling configurations referenced by the handles
> +.I h1
> +and
> +.IR h2 ,
> +which must have been returned by
> +.BR selabel_open (3).
> +.
> +.SH "RETURN VALUE"
> +One of the following values is returned:
> +.TP
> +.B SELABEL_SUBSET
> +.I h1
> +is a subset of
> +.IR h2 .
> +.TP
> +.B SELABEL_EQUAL
> +.I h1
> +is identical to
> +.IR h2 .

Not quite identical. The contexts are not compared, only the other fields.
You could say it compares the match specifications and that equality
does not guarantee identical labels.
