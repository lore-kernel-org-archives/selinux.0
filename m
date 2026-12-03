Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.54
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796319432;
	b=p/XWmWSexUW4oZPEvTHyZuXTiOq1rjp7E/K6BxYQ8yD1ZqTU2H323zrlUdJIpSpFK+B/
	 G6qCmUHdgUec6lG0sx4l8fGXpakX22VtwG2kUCyHzZBcqWcZ99agLcCyd/i0yzknLa50G
	 FrYL1s9lm7rDtP8NRkvlb531cCyWBZZs17IiQ02xPRxDL9cy3yNA7BWqG55LVIZfuqHmB
	 rsu/FtfngkYjLhb51UAgZ8fcqteCL8dYnHti+iK1SyG5JjVVxg8brdQ3IZBxkS+StqBJ+
	 6nWaF0rFVL09kFkIWBQ3/AA92u1zlToIiT+F83RW0R42EYqdh4MuFIwaM9bfACLWFfA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796319432;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=8x/WtUaxJiDPEEWJDy6OTTmneq1tnsaFAYLCd4wSNeE=;
	b=DE3Z59FcH0cXidBh6KGkXmptSHzyu4LV4bM9WiU1rnCuMLgXagVga35EmItsmyxGe4OA
	 94MslNSoKeQzbK2tSQUGpGG8nkkvH9RNPENSWLM5rJp9iiRm6labXN8FEdthOh5StAJaz
	 sXpoNo8ce/K29iqV9Ahuy4UucIciAuwqZ0GauzUnQOPeoDO0m9i9lzTURJWckIOkRYAVZ
	 Hi9xDlwlGpdpc6jWKJ6DF4WLBSXHZHaseQcJ3EJ+x/ZK0lIHZV/M2J46OmrAcXpbNVWdl
	 IOrwueMuFbhmhIML/mU2J08usz+5qlQlbe0G9gyKomeLGzsx/l+G/Bnpa+7G+vKF8Fg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="u/P0gpFA";
	arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.54
Received: from mail-yx1-f54.google.com (mail-yx1-f54.google.com [74.125.224.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 21FA7606A322
	for <selinux@vger.kernel.org>; Thu,  3 Dec 2026 17:37:11 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 21FA7606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=u/P0gpFA
Received: by mail-yx1-f54.google.com with SMTP id 956f58d0204a3-67c246c0c60so1022369d50.0
        for <selinux@vger.kernel.org>; Thu, 03 Dec 2026 09:37:11 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796319431; cv=none;
        d=google.com; s=arc-20260327;
        b=PXPFjiquOnMY+kklxTmwMro2bzI2Et7vuTjJg0h2KNB2xl/924pQZVR1zg3ezgGFh9
         mgCacgoy86LbABp9M/Juo3LhSx3o86lOg52vZdobK888i3jctsMedGr7c6RBYYP8wbNb
         rLD8Gdi/fKS+hr5zl1In6ZGauBJ3LhXLWIFJudevVAud0Vg0o5qgJc3VvWPe3ltdJtCn
         4SPwcd9H/js5p68u87d0HFT84ry8uya9rYGWKMp5p1dOLU+AW2yzHI+oXqwO/ZwLapX2
         fRFXvekIYQVcFlQlEvl41hh/bxzk9zwswhB4Ga/l28P5f7+xOanVnT1GoMXrD6UV1Y0T
         wKkg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=8x/WtUaxJiDPEEWJDy6OTTmneq1tnsaFAYLCd4wSNeE=;
        fh=OwaYlZFAJeXGfnnDglKONI5gfYGguVZiU8jKgYLda2s=;
        b=ETrH7z404NzrzpMUcJWa4xvJlhkCXQs4CyV6gwZfk/lS/dze6bl13PPa6iQD26YAwq
         YG5O/UmWGjPBBdODJuL256qnDE/ZPGrU5qkCoQOAhD3DtqD3az7CQ77BW1cfk4DfICRD
         Y5lLdD/kMRNMgvBiBeMsvmJvekvGtAyyew2R1sWozmLbu1gnScZyqX9bGwzJaLpMItwV
         ODMTc8lMPye7hn/JxlnZlAUCHoyIQ2GGVh8cKbZb9TveWzXRwH8ZhyzhbWSjQDSx9eKN
         94rBEt+/lqyPuNhGXUUz3qVLvhoUUp0VQPp8NSCIYc12OYQ9i0YwIEYvCGbtmier2muz
         Mmow==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796319431; x=1796924231; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=8x/WtUaxJiDPEEWJDy6OTTmneq1tnsaFAYLCd4wSNeE=;
        b=u/P0gpFAbe+MybZHIyo7aJQWRgb93CFt3DLp/pCZDBgTNAmkDiB9QHesNXhdrNwGtr
         qYqCgO3Rxyl1XWW9qO0FHzIHGiEOl5E0JiNLA2GVA7pwa1BuruikfLOokFXgJ0MvRYI0
         DShQa230qSYXfhbLdlqgZwJa0wW4fphgBJ3wTxTY2tw5E1nfr+8mKJhvEo6DQUTPqzRg
         UnDO0JpgYO4uuYhoto+CQBzPoNJSHaF/KtZudL6M2Q4evcT9zvJJC72i2un2XyDD07qm
         C+QMkhEaumEOklQNyEUQ7w5XaFWrD/aOti/tqBEBVNdUhxwyc8zO72BSfH5LKlcJ80+q
         MZ1Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796319431; x=1796924231;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=8x/WtUaxJiDPEEWJDy6OTTmneq1tnsaFAYLCd4wSNeE=;
        b=ahXdN4UTDw84/Zjqzj4gP8IeR3Tv7qWlyU3l6vKdOb7IxD/QmiRLVMHsYHBKveDDjs
         T2lk4+HnjWf1u3D69HgjxhYClNbuvOntlUZFU8LqBmn82Uysb9kPS2q6JCI+x2eqU/c0
         OYZLoj1Fg6fA0rNyijGgndNN4DgT3BCZlgLhbXrtA4XwswWxnibIqvCkcwX+28Z3ulVA
         vHKIFOLYW/KPgsJS0dq0K+TnZ7j2PS6t+MfMldAF3mtz4gOiPaUyjolBF+wN9+pB9kS7
         WiKIB2Aolsy7pc69+tlSU6JJ5YGpmAGixoBNe09NI++H92VTmVLFyQ8NP19TuPoT+j2j
         S8Uw==
X-Forwarded-Encrypted: i=1; AL+hErHIcrra+8k1BwtAU0tzMxfuQ8DusniocjoFT2T5irxPl6FSBomTLgxBGdr0K93RZvgZ2Li4V1EE@vger.kernel.org
X-Gm-Message-State: APuU4Z/KvncRX78TSxpYwuMlH2JnSutY/lDHqcqdSecfYSegili/eNWP
	4xAscWoV/lVq8VOZ3YKj1IBI9gIRoD/UHrBzmJw+FBX46BRTNPo+8UQBdeMld1PMDnNRXpwwzD9
	JxdTfDRX57qSaqqD4RD60AvemqG51Q/o=
X-Gm-Gg: AZFdTZfhXXqAjMQpYbClAyOAMS9JTJVF83JHkD6v4hE9SwN/LekYdN0y97SJ1MktV7t
	SM44eDT8Qu2crhE56IMb6oIf8BUE+PnApgKopVxziJFdVOBh8FXreHznucP9wehlYcb+IlJBES2
	l/ShiFS+jWYPunDTlrXOvtTpEQBJL3eP+GqADXEHzvJoThvZk0WWLPF3NL+NHv+Vj80+V+52nT/
	oA2lrWdNd7fs9GJ9m0UH1cMjtL/1r0Rc2+VbVrbouVZoP5bykvhM8Aw86Zy71ihws4SnDCkk86X
	28wf0WKV9eKBja5dm7uRtJGEDcB3yTC823WSAg/G7tGls+yUJEwR768VURwhOlMQT2j1Rey+S0Y
	AnvDtA/72J3MREVYTRxZQZhKvhA+KsWGNbh4HS1zb+Bla04Se/3UCg4lfKrq73YMYvppnXUF24r
	IG2cCmS8rZGD7/K1TiPxGK1gb35brp0qooAckq6KbR6iqH2lirJMJQFV7VOQ==
X-Received: by 2002:a05:690e:11c5:b0:67d:a565:a57f with SMTP id
 956f58d0204a3-67ecdeae529mr1409701d50.6.1796319431053; Thu, 03 Dec 2026
 09:37:11 -0800 (PST)
X-Mailing-List: selinux@vger.kernel.org
List-Id: <selinux.vger.kernel.org>
List-Post: <mailto:selinux@vger.kernel.org>
List-Help: <mailto:selinux+help@vger.kernel.org>
List-Subscribe: <mailto:selinux+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:selinux+unsubscribe@vger.kernel.org>
List-Owner: <mailto:selinux+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <179621430413.2669974.16944159499886043558@skku.edu>
In-Reply-To: <179621430413.2669974.16944159499886043558@skku.edu>
From: Stephen Smalley <stephen.smalley.work@gmail.com>
Date: Thu, 3 Dec 2026 12:37:00 -0500
X-Gm-Features: Aa3M54oO05JeDfR-1LM1T_a_KIJdqP9TpB42CzFKH0RXIymcH6g6zlIYZ1J-kPo
Message-ID: <CAEjxPJ7x4-gTuzjouGnpAxh6Sd09p4ceqAKUFaGu75X5e0FGuQ@mail.gmail.com>
Subject: Re: [PATCH] selinux: validate primary symbol count when loading policy
To: Kyuwon Cho <kyuwon.cho@skku.edu>
Cc: Paul Moore <paul@paul-moore.com>, =?UTF-8?B?T25kcmVqIE1vc27DocSNZWs=?= <omosnacek@gmail.com>, 
	selinux@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Thu, Dec 3, 2026 at 11:41=E2=80=AFAM Kyuwon Cho <kyuwon.cho@skku.edu> wr=
ote:
>
> A policy symbol table can claim more primary names than its total number
> of entries. policydb_read() accepts the inconsistent counts and
> policydb_index() then allocates its value arrays from the unbounded prima=
ry
> count, triggering the allocator warning for a malformed policy.
>
> Every primary name is a symbol table entry, while aliases only increase
> the entry count. Reject a primary count larger than the entry count.
>
> Fixes: 1da177e4c3f4 ("Linux-2.6.12-rc2")
> Signed-off-by: Kyuwon Cho <kyuwon.cho@skku.edu>
> ---
> The issue was found by an LLM-guided test generator that we are
> developing as a research prototype.
>
> The reproducer loads a malformed binary policy whose first symbol table
> claims more primary names than total entries. Loading a policy through
> selinuxfs requires root in the initial namespace in the tested setup.
>
> The decoded trace is:
>
>   WARNING in __kvmalloc_node_noprof (mm/slub.c:7151)
>   policydb_read (security/selinux/ss/policydb.c:855
>                  security/selinux/ss/policydb.c:3045)
>   security_load_policy (security/selinux/ss/services.c:2328)
>   sel_write_load (security/selinux/selinuxfs.c:557)
>   vfs_write (fs/read_write.c:665)
>
> With this patch, the malformed policy is rejected with EINVAL and the
> reproducer completes without the allocator warning on fe6ff8d5d675. The
> patch also builds on the current SELinux tree at 85cb16a3dcc7.

See the issues noted by sashiko in
https://lore.kernel.org/selinux/sashiko-outbox-248262@kernel.org/T/#m18b9ad=
5163dde72fb65995319bedffec0f301059

Also be sure that you can successfully load valid policies after your chang=
e.
