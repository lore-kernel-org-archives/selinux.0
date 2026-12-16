Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.48
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797448062;
	b=mYvrsfdgdonxMFXysJm5Ent9ZEJx98uSb/n5Td0KsYq2Bhw/VhYKB3IJflAbzOVWAbZq
	 5CxwhyoZZab3+i2Wwc42UPYcP9Qxb+Opaz8suWWfVVPAGFKDE5MNtl0ujx+wk9YfJbIgC
	 gR98+HtmvohvDpe86V6n24zSmDevgqlO6u2wMq9J7HXGzGPcz/JIGDeeJaj/4D7zA3+Na
	 LWvHwUSu72fCQvhuaTXnkCEqZnz/XRUsNUhX2pWpcBcB2jAmVh5W99vZdtzK8aRkHjbG5
	 RRht7zUjbcdIUEHQVxUxPZgufkgAnY5nVQphE6j1ZzREHVhPOVuVhJZNU2obZSeDLYQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797448062;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:MIME-Version:References:
	 In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type:Content-Transfer-Encoding;
	bh=Stx0S0JctA4GbPPSmieFim7LGAoG5cbjhKIxRIZTBFc=;
	b=oJT+IvlWCH80qBbbi2bjjAIzrhXdiUV/avTRP6ypQS9coDq/ZSuE4epkPlzHxMScVm8S
	 eCrFiNX+r7y5rFk+4Txu1ZfAd64mlZPYYOcyTevwk+b1uywlCACYtHYG3cHu3p4NN5c1n
	 fOpaDAw+EBbnNdOS2eTgvFDliOBaR9NkeRyU4X5aJdIhT1p3uZEmW2xYjcCppCe6rEq0E
	 u/fBt7/g8qYCoI21jhi2ry5qqvqHtakTLFDAlSWdF57zanmEGz04576WNzwu5p1Pd9Li+
	 pxXIDqdftRDxxV3DNRLqviCmLWNlfM+1qDgK6OK8TwUIrochg2Xg3Lfzi4HjfHfCAhQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=IExwMTZy;
	arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.48
Received: from mail-yx1-f48.google.com (mail-yx1-f48.google.com [74.125.224.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 761CB606A31D
	for <selinux@vger.kernel.org>; Wed, 16 Dec 2026 19:07:42 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 761CB606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=IExwMTZy
Received: by mail-yx1-f48.google.com with SMTP id 956f58d0204a3-67db8985419so2539801d50.1
        for <selinux@vger.kernel.org>; Wed, 16 Dec 2026 11:07:42 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797448061; cv=none;
        d=google.com; s=arc-20260327;
        b=pZ2WuV931ybzVgjKRisF2GGFuLuXv57Y7UsgCYrIVMuY0F0m8oobUrwgXu12uuCHV+
         8Qegm1T8jOCDKwS+di1eEuL7PfotuG3Wm0EZ/KXrCyVD0oiuPypQNeahJBgNphDEAOjC
         G6UwcQmFcpbRsZzHvOWLHEno9OjwcKp2/r0rvT/Ii+UTT7f8QO1XvybRLaghdJ5N9f/P
         /5y9p6v9iA05OdRcgiOErWaPCHTI0paBN53Khg5qPRG5zv9CnCD1kI7hSvwGSTHHyWWR
         /3kY6C2fNQ7hAhIqdgeR0D77vUkwmldrrwcb8cBZefmK5glB9diSAfiGfaq8ZP6yy8uk
         HnTA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=Stx0S0JctA4GbPPSmieFim7LGAoG5cbjhKIxRIZTBFc=;
        fh=5+QJzvROxDCOLyqLZu15Mecc6E6RMVWMDE7QEnHFDSI=;
        b=UG4qaAGdNhUogq45Dp17etqZC7ROzUT2Zo2PVmPQOCju/NaV7XR/zj+Yl3eW79yAFp
         0BN/9/VQRxDXVQubNTbdIzpyJc/YYOtcS2DNNpLPMMx0t1fVRWx0QA+hqCJwER2R+NDb
         kzXGvy4jNkRmXFXPA9yDdatY4AF83VptkdsTLr+g+ZIDsakPbQedoEmHACP94elkJTRp
         4JgE1kA7f9G27OSXTkE2z0kbpbmuNekOJncDJ1rmbgxBwocQcXcCOHN0rxN/IKnpOTao
         O2x97WXLWzrd+TN5US2WOY4GYcUcbjO/u8HLRpcCUUYqh2GUdDATET+VciMqwTEiRtSI
         G7rA==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797448061; x=1798052861; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=Stx0S0JctA4GbPPSmieFim7LGAoG5cbjhKIxRIZTBFc=;
        b=IExwMTZyMIBnrfNw73f/mU72btsikx0EitlN5HqESNZ7ZcRs/9U3Xpt2N8YkYCG7Cq
         iq+trofq/bUVWUY3UHV6zeWlCSFPrAegIpYo2nuDODVqIJT2YLSl2xT5j8+T0dNpr+iu
         NNZKyOua/RGbWZgkmKTOae425xJDU0HpfS4NLhob4HNlgOHllPpsea4DTjVEmU0vlXzM
         W059hqzV5pUp+zWnoEkcI/n7jtmxVid3cbN3f74tHLg5sF6oK1DTdt8HZMbOJMDtIvRl
         ybvE9nM0Pn6R1dvCsa9VRchdlsG5fofCi6pllpsqVs+pEB4pUGv3tCNsevXNMkzAzcbN
         HXGw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797448061; x=1798052861;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Stx0S0JctA4GbPPSmieFim7LGAoG5cbjhKIxRIZTBFc=;
        b=QOJX9yy4aSsaN6vJdNCjkmQvAkDk6VMcOsN9nyOJra1Ew/KxhgNmJ9YS58cC6wgKWi
         ezdcrxLL0V/u4IHu/EZFd94WDS6COd8mxW/0JBkW3q5Xq4MacipdGmFmN1oMVtmxkJUD
         TskzIbNl1kTmg8rWv2f8H4ZFgxTNT6pzsR9wWKoGCOtAdRLOBwD+6Mhzgh5kqD/fi7hA
         N+AFgquPWb6haqNVPnNljIPNXl7OYWJyZH62iZQ2qc1t5/ky07wMnOuPQ/s+EJhpEhQO
         YTWJxgM01pzn0EOd7Am9DAGZep9LvZm+8Wfn1ON1DQeAus8aoEBzY+3Di/a/YqgbHHid
         TabA==
X-Gm-Message-State: AB4q+uFFyz7PgXOcdLRN8+aX+UzQ7H4J6psmASM7+Xteh8vPajCIpRzp
	lV28TKB5bKoBZXYgLo+oQRXBsl0gZLddJb6j2zFmuV5bOoQeRs560wfs+KPl3673PP43EFgtyZN
	AYz9LH6vz83phVIvfSU0KqjntEjnKiX+BqnZ7P0s=
X-Gm-Gg: AZFdTZcZgqFrhEZydV7EZ2zLLs70FYWpf1F1DqDciBjMMHP8My78T9k2gAt4JwUvta4
	QTi9/JzxPfhoRAyaUqaY2i6i45PSjjJSU+DzOXaMRTkJrRh67CFARid3Xj9TjqW0HNA2cFMT3nb
	dJg927YQ7LOc0hwzpDOUxpFvyr/2dmWju8J8nOiWUjoQSFYjuq7e6Ozx9oFy8/PU02Vlc02UQlW
	4b00pIwArZPpR59MAJMdeqzLlaNGB9eLPGriWAEqZat6I7zcWp/jD6IXKZxPuYOPTK2oH8A1eHv
	NBVCx7jOLdm4V/FucwdASsmzpmNs6TOIII6QYycaQC/kv2cOvQVKXwLW7sSkEoijOojdT6/SDgM
	jjBVZnHfuet7yqgvsJf+XSX7+QPYm13BdwDyx2gDm4wXocUD0Hhhgu6VYbvaSf8auaqXcjzbpMd
	4Wef8suzw5AhHz7F5zdXGKk+Xy6Oj5OGzGU8iO3Rmy37PHoJNhsuN85SOe5S5z9yLB8IgT7kcnp
	mXMiFOB
X-Received: by 2002:a05:690e:128c:b0:67b:eaf9:5d5f with SMTP id
 956f58d0204a3-680a44a2f62mr1514077d50.39.1797448061312; Wed, 16 Dec 2026
 11:07:41 -0800 (PST)
X-Mailing-List: selinux@vger.kernel.org
List-Id: <selinux.vger.kernel.org>
List-Post: <mailto:selinux@vger.kernel.org>
List-Help: <mailto:selinux+help@vger.kernel.org>
List-Subscribe: <mailto:selinux+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:selinux+unsubscribe@vger.kernel.org>
List-Owner: <mailto:selinux+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261215224949.306324-1-jjanasek@redhat.com> <20261215224949.306324-12-jjanasek@redhat.com>
In-Reply-To: <20261215224949.306324-12-jjanasek@redhat.com>
From: Stephen Smalley <stephen.smalley.work@gmail.com>
Date: Wed, 16 Dec 2026 14:07:30 -0500
X-Gm-Features: Aa3M54riYkcacjJEBq6rirtRJOAYzXD57lzlQ7eNpCpyzFndfvx2BYW4U1TmaSU
Message-ID: <CAEjxPJ62m92_B1BZ4T_YhWNW1zcEUQQQkZsLCeeLNjbRm+VZZA@mail.gmail.com>
Subject: Re: [RFC PATCH userspace v5 11/17] libsepol: add AV rule,
 conditional, and boolean iterators
To: Jan Janasek <jjanasek@redhat.com>
Cc: selinux@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Tue, Dec 15, 2026 at 5:50=E2=80=AFPM Jan Janasek <jjanasek@redhat.com> w=
rote:
>
> Add sepol_avtab_iter for iterating AV/type/xperm rules with
> source/target type, class, and permission accessors, plus
> sepol_perm_iter and sepol_xperm_iter sub-iterators for decoding a
> permission bitmask or xperm bitmap into names/values.
>
> Add sepol_cond_iter, sepol_cond_expr_iter, and sepol_cond_rule_iter
> for inspecting conditional expressions and their true/false rule
> lists, sharing accessor helpers with sepol_avtab_iter via
> av_rule_internal.h.
>
> Add sepol_bool_iter, sepol_bool_value_to_name(), and
> sepol_bool_query_by_value() for boolean definitions. bool_to_record()
> checks the value and the boolean indexes, since
> sepol_bool_query_by_value() passes a value from the caller.
>
> This changes three existing functions, exported since LIBSEPOL_1.0, so
> that they agree with the new iterator on a policydb whose boolean index
> is not built: sepol_bool_count() returns 0 there, and otherwise the
> number of booleans in the table (p_bools.table->nel instead of nprim,
> the same on any policy that was read or expanded); sepol_bool_exists()
> reports 0; and sepol_bool_query() returns NULL with success. On a
> policy that was read or expanded, nothing changes.
>
> Add sepol_policydb_av_to_string() and
> sepol_policydb_extended_perms_to_string(), public wrappers around the
> existing internal av-to-string helpers that take a sepol_policydb_t
> instead of an internal policydb_t.
>
> Signed-off-by: Jan Janasek <jjanasek@redhat.com>
> ---

> diff --git a/libsepol/include/sepol/av_rule.h b/libsepol/include/sepol/av=
_rule.h
> new file mode 100644
> index 00000000..c108a244
> --- /dev/null
> +++ b/libsepol/include/sepol/av_rule.h
> @@ -0,0 +1,157 @@
<snip>
> +
> +/* For AV rules: permission bitmask (inverted for AVTAB_AUDITDENY). */

Nit: these are the internal names, which users of this header do not
have. Please use the SEPOL_AVTAB_* ones from constants.h, as the comment
on sepol_avtab_iter_create() does.

> +/* For xperm rules: kind (AVTAB_XPERMS_IOCTLFUNCTION etc.). */

Ditto.

> + * For a rule whose xperm kind is AVTAB_XPERMS_IOCTLDRIVER the values ar=
e

Ditto.

> + * human-readable string. 'specified' is an AVTAB_XPERMS_* kind,

Ditto.
