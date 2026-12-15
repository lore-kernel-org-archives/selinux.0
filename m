Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.172
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797364113;
	b=UcfUjggmEjcJUL5zPLdEUHDOFrebnB0/+EXzglwz46tdNDOjgJODcB2RJYy8LXIS8j4c
	 k+G8IARjJ7QePmASwE+RqFCv+5ejFcH0AJSd99OVDqPlyBHZ7XJnJMl490knAH3/bYzg+
	 TcSTgKmWTG8OTvEtdhr0iG8AYNP+P6cGkZBhMS3CFdFawiq553ppBmjFnzawep32fWscY
	 Jmyftbz+8uzxHUylwk93TOfqeEy+zt9vkEltLXP+hNSIftfQlFylIXFY0OekrMn5KQA2W
	 A2IC5zIZmcHuYyyruud0Atxjfog9s75yTPbksTY2OH1NXwQjGOq6mEWjaNRIcbvT81Q==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797364113;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:MIME-Version:References:
	 In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type:Content-Transfer-Encoding;
	bh=xfNLGqPNPdk0b0iCCIYlZRNMFmRQze5qsT7UsXgNB+o=;
	b=2mmP7j0DqiFIhAwjh1naSF60DZVAD64QSkxzCVJbSbWFLcDDrd8qkEbMikITl22zcOF/
	 M4QCsYg89J5AMH6xaQ5BJbEI4JmMd/9Of+WUhB4/DQ4Usu0lb1j0hP2Mt++IMJYGERkWW
	 ZCQUhps+m00ihEguuOZrr0Op+njPczhihl3Ng1fUTRjwFzjp8GxkuntAMcuvvnx3qCyOO
	 gKIITBiCy/tG2qLrJP7GQFkEE9aGO80gPh43Itpf2vs3GVyZjhouHqN8snvjvSWyWsR7o
	 XZl/w+yXU4uih56bL8J5gjfAQAfpPrbLulX+Ug7YoeWSzqZNHBwbF2vdH/kUJw+nXRw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=CeLCNYq9;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.172
Received: from mail-yw1-f172.google.com (mail-yw1-f172.google.com [209.85.128.172])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CF519606A31D
	for <selinux@vger.kernel.org>; Tue, 15 Dec 2026 19:48:32 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CF519606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=CeLCNYq9
Received: by mail-yw1-f172.google.com with SMTP id 00721157ae682-8b4c685c751so11484617b3.1
        for <selinux@vger.kernel.org>; Tue, 15 Dec 2026 11:48:32 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797364112; cv=none;
        d=google.com; s=arc-20260327;
        b=ek2Yb5ZS2tFIxmLCi0bir5K5tRHkGYSV4Jl6kt7JoFGjzxdFSwpPaPS1USrFSavmaN
         zudDMjsX2nM2ENjP+Q6X2ca67T7UY+iID2AUAz8GOjC/9TCuh3RcIs3bgbLBkb/4em1g
         9R86moPNRT8L4vh+Oq1W0OCHFVmbRU9OCNZkpbsQ2UcFA0/xwMJ1CUjTlroZgqW4thrS
         fKjvwL+zk6hJ/4RL5lYKlJjPDjaRB0iICWM3i13hw3a9RQiNL7nxXum3dROEb2vgUYdm
         aZEqQ1i4LwLnndHXNXj7mXB+H6Ypwwx9EAXryyM4jP8VzegYq9Bq8UBjEv74RuiEFP6t
         52Yg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=xfNLGqPNPdk0b0iCCIYlZRNMFmRQze5qsT7UsXgNB+o=;
        fh=5+QJzvROxDCOLyqLZu15Mecc6E6RMVWMDE7QEnHFDSI=;
        b=SmHEGEC1gSHeuCefkQunGD7fb2zSO61hLVqCgqipXEH8iPB5Yc7QttksPktn8rya3B
         q4Qlj5bovC1M6qD4lWIh6iS80uUevGVDZD8lQRFuMoMbLsLIESt4ARdItRA2NU00kp31
         o7CtJkM4OydhfswbyKAM1yXs9h05zyGfcrL5uJNsCTHOIDS5ibn6zlKjQNyN4l1wxAEf
         Dnnvh5eAFjUyr2kGZx9OYV9DvBNQetMv3hIQv3lyibtGw94MDlWJPUqWv3XZx96K2wq1
         C38SOaaZf+iXY+nj8tnd1vZUXV4chkwAovX6H+jpX1P0DnirG628RTlS7Z/veE1jADoA
         hxAw==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797364112; x=1797968912; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=xfNLGqPNPdk0b0iCCIYlZRNMFmRQze5qsT7UsXgNB+o=;
        b=CeLCNYq9QUEsGDL1uKwXE6JkcOFXApu5RPLwiq0/N9PJI25T07FhvhxL8PPQXe+btD
         FQhQkZc3S1Vgt0MjMh0qdC8nPbVHmByBHstgDscC4ajeD5ISpKqsQDqJvPrxyLxMN4Qc
         Pg0YyzHu1lvaGuwWkEgjr6Pia/P9EvaDy8GeupFdCMbQNbpJXigbT/K1ihRt6rC30ssk
         UyDiuTOThyrvhVTnt46o75MkVQ3HyLoK9iK8ujbE017Tc+tXdBuzlK5I3Cix/swPOCIs
         MuO6jrDRzY10ea3rhZ7IkOqtAGpTvXmq5hSl7wD0VcZvAF82qqNeQTlKpCH0yAjRW0Zn
         kO2g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797364112; x=1797968912;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=xfNLGqPNPdk0b0iCCIYlZRNMFmRQze5qsT7UsXgNB+o=;
        b=TpYPWznjpul3K3GlTXOd82GS2nlbfNT1GyUNglHI0tvW2FaQ7FtLJHVxfiCXpEwc1z
         017SclqfE7CatF6qOyRxq+dN+oDJ1y1UXxJWhE4Etdl7UasWmDBK/U2sts22TzV5BphD
         gOmf/5TmX9x++RTxuCpv3FJ/I1uQbEdsKKBxZ2lvU+nDqmHNoblFry99ZmioUqedQifR
         Wcpgct293XUkE8CUFmvNN1SH5V+iTdrfeE5LOhJbiogqkJKcaChn+6Fh9tGHU4A+jbUi
         TankFVvBvrBYLCYsbSpf6UQojZdZDcor29g4pra6c0MjmuPpK7395dKCeZ0mGbgHr9hH
         pQ/w==
X-Gm-Message-State: AB4q+uEtxQOHd/J6m5PXHU6ZmioPQPApLSV1/HSuMl5LhRjm/aaQnTaJ
	9LUimC+wog+thHkDGWNJ533xu7RbDG7xbN313qyr2Ba3nQT5DFvwnFtEGcrDHzWIJzh1fh5aivv
	vEOgt3ORd8TkTiCox5SSO3aIhaTt0mc1pWTrIuvk=
X-Gm-Gg: AZFdTZemGgdVOSmRAVkMBkyzIos5N6/G28y6/lKQh+hYt0gYQc4Zag4f1uWaIdipxuQ
	s6TmZE7+eLKGywbyc9M7iCOLPXwykI/8yUlDPNWzc6i8aJB3bwQwmjm6pkV3P3A7xUG2PRE9AxM
	Bq6nRj3nf2q5EroI63WZPe6H4YOzWnNF7Bcp9os5jGurSjT8/Z2IF65RMk4Tx7zB1abIHXnEQT+
	S1otvFgtU9fSkcz1cx9MbAPkFQp8pv4ZwljwFnRT6tKPy2P0M8FEryqZZ31ZvxQh/txp5taHDn2
	A/eLpVhPLpas/5/xnWeant+d7Ykh1JcPub8SWAbOpshoeTR+RuGJPjI64a1Yr142YUE00foLIqy
	3DgZgJtG/m1DsWP7veDXOvTJcXyjMEi1i7ftsMN6dy8xlEe+wvo8z+G+4IWEef6I+62bTAXMXmp
	8drrRTY1jN6+t3AcyGrSRCqNUV51rHAb8l/aOrZAzKh7bkZVUqqeA+svCmk3kOlNFhy+Ty8iiKz
	ht/UKFIOQ==
X-Received: by 2002:a05:690c:e3cb:b0:8b4:deb1:4af6 with SMTP id
 00721157ae682-8b7bb0cf8d7mr725577b3.45.1797364111844; Tue, 15 Dec 2026
 11:48:31 -0800 (PST)
X-Mailing-List: selinux@vger.kernel.org
List-Id: <selinux.vger.kernel.org>
List-Post: <mailto:selinux@vger.kernel.org>
List-Help: <mailto:selinux+help@vger.kernel.org>
List-Subscribe: <mailto:selinux+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:selinux+unsubscribe@vger.kernel.org>
List-Owner: <mailto:selinux+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261215090544.173864-1-jjanasek@redhat.com> <20261215090544.173864-12-jjanasek@redhat.com>
In-Reply-To: <20261215090544.173864-12-jjanasek@redhat.com>
From: Stephen Smalley <stephen.smalley.work@gmail.com>
Date: Tue, 15 Dec 2026 14:48:19 -0500
X-Gm-Features: Aa3M54pBLUOmgYzyK_X57YO656gBLjc_mygUUOHtASWy8fK3elZdjVDgwE0Htjk
Message-ID: <CAEjxPJ5=K-mESpDxmmxCaSZEPQ0nxOBXTTONju6f=72thYXRqA@mail.gmail.com>
Subject: Re: [RFC PATCH userspace v4 11/17] libsepol: add AV rule,
 conditional, and boolean iterators
To: Jan Janasek <jjanasek@redhat.com>
Cc: selinux@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Tue, Dec 15, 2026 at 4:06=E2=80=AFAM Jan Janasek <jjanasek@redhat.com> w=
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
> sepol_bool_query_by_value() for boolean definitions. Fix a potential
> out-of-bounds access in bool_to_record and harden boolean_record
> accessors against NULL arguments.
>
> This changes the behaviour of the existing exported sepol_bool_count()
> in three ways. It now counts p_bools.table->nel rather than
> p_bools.nprim, and reports 0 for a policydb whose boolean symbol space
> has not been indexed, so that it does not disagree with
> sepol_bool_iter_*() about whether a boolean is there; nprim can be
> non-zero while the reverse-lookup array is still NULL, for instance
> after a policydb_read() that failed part-way. Both reverse-lookup
> arrays are checked, not just bool_val_to_struct: policydb_index_others()
> allocates that one before the loop which allocates p_bool_val_to_name
> and runs the cond_index_bool() map that populates both, so a failure
> in between leaves bool_val_to_struct non-NULL but empty. Checking it
> alone would still have let the count disagree with the iterator in
> exactly the torn-index case this is meant to cover. A policydb whose
> read failed part-way is outside the documented contract either way;
> what this removes is the disagreement that
> was reachable through it. Third, sepol_bool_count() returns SEPOL_ERR
> for a NULL policydb or response pointer instead of dereferencing it;
> sepol_bool_exists(), sepol_bool_query() and sepol_bool_set() gain the
> same NULL-argument checks.
>
> Add sepol_policydb_av_to_string() and
> sepol_policydb_extended_perms_to_string(), public wrappers around the
> existing internal av-to-string helpers that take a sepol_policydb_t
> instead of an internal policydb_t.
>
> Signed-off-by: Jan Janasek <jjanasek@redhat.com>
> ---

> diff --git a/libsepol/include/sepol/conditional.h b/libsepol/include/sepo=
l/conditional.h
> new file mode 100644
> index 00000000..127372de
> --- /dev/null
> +++ b/libsepol/include/sepol/conditional.h
> @@ -0,0 +1,156 @@
> +#ifndef _SEPOL_CONDITIONAL_H_
> +#define _SEPOL_CONDITIONAL_H_
> +
> +#include <sepol/av_rule.h>
> +#include <sepol/handle.h>
> +#include <sepol/policydb.h>
> +#include <stdint.h>
> +#include <stddef.h>
> +
> +#ifdef __cplusplus
> +extern "C" {
> +#endif
> +
> +#define SEPOL_COND_BOOL 1
> +#define SEPOL_COND_NOT 2
> +#define SEPOL_COND_OR 3
> +#define SEPOL_COND_AND 4
> +#define SEPOL_COND_XOR 5
> +#define SEPOL_COND_EQ 6
> +#define SEPOL_COND_NEQ 7

sepol_cond_expr_iter_next() returns the internal expr_type unchanged, so
these must stay equal to the COND_* values in
<sepol/policydb/conditional.h>. Please add them to the static_assert()s
in policydb_public.c, like the values in constants.h.
