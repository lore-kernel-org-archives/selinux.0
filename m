Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.161.52
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796623792;
	b=i1gMLcKfZT86N3ZQIQkd8urkJB9054d6/K/cnlZg/qoUIIDw0wqyE4jJLu5OrqgKQXbP
	 QojcnSveV2KgEqn4rAwVOvd4qiSKO8CvKjsyBCesOA46HDB/lwWFQm9LqDsGTOER42wu1
	 gJ1ERHUhU3vBfHrbslFqYXGoiKbWUxdi/RTqnjtQdq5FFZWN4hIKuCyqFGuUFNVIxQnaO
	 wkkWaeSJ8qOMLcMCaD+VeiPh8pKjfKGDMK7s5nTuhFOyhixfQWFzG8UQdhLu2A4EyQb/m
	 rC0CMinQPb3rOuj8ay5T0CjCFxi9FyZmWuKbUpbj/uXQaHeqhD5VUT44woDGH+jEtbA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796623792;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:MIME-Version:References:
	 In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type:Content-Transfer-Encoding;
	bh=YBtEXTa5guEF6uPGo8AjDizqKX1TawyEoS+bDYECzT4=;
	b=xDjaq5Z3mV2ffbVpV1dd7zq+dH94VyEySh1uU4d5T5g7JmefB4hRsg5po4o0t6S81j5Q
	 qpAdoNBrHPTExaevR07jE3TN57wVCvVlAj40pZatldg5DinTltLhIOSO8PwY4QLe0zrZA
	 4YXVxIxD+PI+1bGjuKlVqw4Ta11sQS5RxDT3niWPxsgzTFrgvSS3CLAIoS7Ei7wnvqlXc
	 66x6vl3zKjTaFQUUq1AaUbHXdyJDXlEH7k11xfEbR5Gcgg6A4ByQL7cuabxCqSj7lLHT1
	 aitAfQqN/CSk0JFsb5VZNBUOXYM2eobKU+zHZeALTTwBjOpDsEm5yLDL6ix9M31T5WA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=ieee.org;
	spf=pass smtp.mailfrom=ieee.org;
	dkim=pass header.d=ieee.org header.i=@ieee.org header.a=rsa-sha256 header.s=google header.b=cC0xUjHB;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.161.52
Received: from mail-oo1-f52.google.com (mail-oo1-f52.google.com [209.85.161.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CA3D3606A31D
	for <selinux@vger.kernel.org>; Mon,  7 Dec 2026 06:09:51 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CA3D3606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=ieee.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=ieee.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=ieee.org header.i=@ieee.org header.a=rsa-sha256 header.s=google header.b=cC0xUjHB
Received: by mail-oo1-f52.google.com with SMTP id 006d021491bc7-716c0217635so3054039eaf.0
        for <selinux@vger.kernel.org>; Sun, 06 Dec 2026 22:09:51 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796623791; cv=none;
        d=google.com; s=arc-20260327;
        b=NEzCq+c8ePN050oMyFiGNph/e5btjmg2Gd9iCEbaSfODJzR7mj6cup76p1+8xwCJJz
         U2P9tEnCjZurxDcZ+gwKaFkYtymBjcwlLAlFVZOsVxExB43ILFafMIz9bdD6VHy8Vwl3
         EmuM5qKkttgy87umGqm93VXFz9I1bnRfoWM+HbKw2Pj1wyEcJNzzfkhQbJGhi4xNC94T
         Lvb/im+r85pO1okibWiHYcZEQa77ys47i8pGKgaguQCXVFuh7hJLUmZuDxQePDlkW4BZ
         GDYLbHxavnTZSeujiFhC50Ct1NNQZVCjzlEfxxzj92B7GmZ+nXkS6F/1v7Mmb5xFtBmU
         Yi+A==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=YBtEXTa5guEF6uPGo8AjDizqKX1TawyEoS+bDYECzT4=;
        fh=nOcPTm+jzSpUJDDJhvsoEQt/GcMQFmPB1BDsWNtwPZ8=;
        b=DogLBH+DDAhojMFupBwsyLYcYDsQgGmUqvQ+CZQcIyQSVtFH3cAr/f4hVWrM3nfURE
         6N2FPPgYcyc5c8vbzb2VTT7R2KCsrKKjP6EsOsWdEDe9apV1YP3EUP5DbMGJ+osE6aSb
         SqRdcjjESW3DcxLkzmojf1v7U0v0jyH5L5P1ddr7nP1qHdvUgEFbzDgDKhzGR7KvlksP
         yjGBH42m5dedE0q5YfL2ZSI3/JyN8xp3wHAV8WfYHQDPGwzcD4OPcDlllSetG6/qUtU7
         Mp0IBJ7sm4+2aKIaqYeyVZyFkFnJo5XtEKOSWHqw9w8DaFYr866IOMXAUiI+Pj8gQsl4
         pKcQ==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=ieee.org; s=google; t=1796623791; x=1797228591; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=YBtEXTa5guEF6uPGo8AjDizqKX1TawyEoS+bDYECzT4=;
        b=cC0xUjHBxa1vXXH+uLoUpSy//Uk3eqx623oWK1rvxLhTb6xj8od4Dg/Q6m7n3EaB/z
         v699qBvpOFBYYP3PzY6gLabsITE/h3UsZ8giLEKKxoS8/WO1GVgmrIVsLci8sDeREaIF
         B9LbimbXT5Ok3drJmxhXXoggfxKtNwEHiBgMA=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796623791; x=1797228591;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=YBtEXTa5guEF6uPGo8AjDizqKX1TawyEoS+bDYECzT4=;
        b=cRPDnEFEcnfo195cyz1rbj1cpV3BiD3+soZrf3ahJiouObXlhHrXrDFRwQDpaesMpg
         DSOgPuIN3CUXdUlAfCTSPks5h/AMXEkDfXbOqY+wFvCd+Eqrv052nAP+HEyptxnsNArs
         DEAxLZgidrCcW3Hcqbu4HpUzptdW6pNDRzQxkzPd7WuNuR36lf32mQqvEl4vsJfpU8Mm
         89I8gFr9WAylosyaktbBVfO1/s9pEqReLl7iz4hfa4zE4PREvIn+TLYQcGkpLpDfbr9i
         3akFBcaqthch42ujZPq+e6VK4p78VAhRMgP8PJnglp81b4tl8su2+knm7Bc9eDzYu8ly
         7XLw==
X-Gm-Message-State: APuU4Z9fDbMferaN0m+A8mGreazWWU4OmEPFIMWeObj3w4bcSIXOuA0G
	xdJcC5edTnJf9z7L0Tk24InIYjfPrRHDtxvYQTKWQqHFMVIOS1nmN192f4pzNcO2o8ysK89PYV7
	YjO7yPrlbwfelr2aUCJxiCDKZgsmWIh4Gs6QG9Os3
X-Gm-Gg: AZFdTZd0J0pw1ltrxx9dP3VfiC3ctbmYkousgeJLzHrFqZyThOn8RiJjPbiJmnJIxuU
	LC/rGDbwkoAEBSBp5hCV+dKPfgyQoqRJ8gSgjbN6Qsh7unDfWW/S9HFYImGk4byMtXLHyX2wfnv
	4JYKca9Su6i+M5TJ0uYpDsjzEVCeCp/Mfcp4wjRACw7mPk65CotYgr5cnFh80mDHGvZqFcz5E+t
	ZYUS+KAta6XlEvH79HQJGF9JmbdO7dhdk07xyK8Xq6CmcWj1rsjBa/8CC0z2kGDS63TFxv/v0AI
	qrUqjChnuw1uHpV9ClBvn+qlnVGqTkpSHjA6X2pNgx/4+eXmSeG97f0xpJGnxnVCwl1kmkjoCrO
	5qPE3+78ibVSRmMYFJbWGru+EWodBKs0cLYy58JG1V+QIw+JYMzUM3tVUdT3qPLrNCYbVog==
X-Received: by 2002:a05:6820:1a08:b0:703:ad5d:e673 with SMTP id
 006d021491bc7-71bdf6a588cmr8697913eaf.30.1796623790766; Sun, 06 Dec 2026
 22:09:50 -0800 (PST)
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
 <CAEjxPJ6v+zSKsPYg4zdb0sY1UTT50Dj2QzXmXpX2KprG9k+n_g@mail.gmail.com> <CABqaJzrWvv2k8Uyy8_c8Fc-9dkDegmerJ28nLp2YqLJDoEzLkg@mail.gmail.com>
In-Reply-To: <CABqaJzrWvv2k8Uyy8_c8Fc-9dkDegmerJ28nLp2YqLJDoEzLkg@mail.gmail.com>
From: Daniel Tesfaye <dl@ieee.org>
Date: Mon, 7 Dec 2026 14:09:42 +0800
X-Gm-Features: Aa3M54p6bEN2skanTU3qQZYlM6XdcRJitZKFyQLb6QN1Y27nRYYqPKMXs7k9Qkg
Message-ID: <CABqaJzr3FYC5=JwVftAioh5VEfHEF2xec8iwD5GKAMSekO6fPA@mail.gmail.com>
Subject: Re: libsepol: sepol_node_set_con() crashes on an unset context
To: Stephen Smalley <stephen.smalley.work@gmail.com>
Cc: selinux@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Hi Stephen,
I hope you're well.
I really appreciate the quick reply.

I am terribly sorry for the late reply - this somehow got left in my inbox.

Yes I agree with your assessment per security file you sent.

We would appreciate if you could handle this - we just ask you to
confirm for now that this bug is new/and will be handled as it is part
of our fuzzing research.

Thank you,
Best
Daniel



Best regards,
Daniel Tesfaye

>
> On Mon, 30 Nov 2026 at 23:51, Stephen Smalley <stephen.smalley.work@gmail=
.com> wrote:
>>
>> On Sun, Nov 29, 2026 at 8:45=E2=80=AFPM Daniel Tesfaye <dl@ieee.org> wro=
te:
>> >
>> > Hi,
>> > We're reporting a bug we've found.
>> >
>> > sepol_node_set_con() crashes when the context attached to a freshly
>> > created node record still has unset user, role, and type fields. The
>> > sequence is public API. The process dies in sepol_context_clone().
>> >
>> > Reproduction:
>> >
>> >     sepol_handle_t *h =3D sepol_handle_create();
>> >     sepol_node_t *n; sepol_context_t *c;
>> >     sepol_node_create(h, &n);
>> >     sepol_context_create(h, &c);
>> >     sepol_node_set_con(h, n, c);    /* dies here */
>> >
>> >     ASan:
>> >     SEGV, READ at 0x0
>> >     #1 strdup (interceptor)
>> >     #2 sepol_context_clone  (libsepol)
>> >     #3 sepol_node_set_con   (libsepol)
>> >
>> > Root cause
>> >
>> > sepol_context_create() leaves user, role, and type NULL.
>> > sepol_context_clone(), returns early only when the context pointer
>> > itself is NULL, then calls strdup() on those three fields with no
>> > check. mls is the field that is checked. sepol_node_set_con() clones
>> > the context it is given, so the call above reaches strdup(NULL).
>> >
>> > sepol_context_clone() already returns when the context pointer is
>> > null. This context is non-null. Its user, role, and type strings are
>> > null.
>> >
>> > Observed with
>> >
>> > An ASan build of libsepol. The same three strdup() calls are in
>> > current context_record.c on main.
>> >
>> > Expected
>> >
>> > sepol_context_clone(), or sepol_node_set_con(), should return an error
>> > for a context whose user, role, or type is unset. The headers do not
>> > say the caller must populate those fields first.
>>
>> Thanks for the report. selinux/main is currently frozen for the 3.12
>> release except for medium or higher security fixes or medium or higher
>> bug fixes for bugs introduced after 3.10.
>> I don't think this qualifies so I will hold off on resolving this
>> until after 3.12 is released later this week.
>> If you disagree, let me know, but see our SECURITY.md file and
>> https://github.com/anthropics/oss-scanner/blob/main/projects/selinux/thr=
eat_model.md
>> for how we categorize security bugs.
>> Would you like to submit a patch fixing this yourself, or do you just
>> want us to handle it?
>> If the former, please see CONTRIBUTING.md and submit patches via git sen=
d-email.
