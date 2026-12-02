Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.215.182
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796183611;
	b=wRIwaH2vke8dYn7x67HPHIcHojVBZo9rEKSnDBJSDUlSUznzc7KyWTxhpRNJjRArIQaV
	 4SbXOuzwyHlGWk8p8wgII7xDsDY9kquQ/mbEwAH5oSVTHaH/i5PMv4tQWTOq7NkJupToC
	 RiH565nQ9+eXOz6eW0mEoVjLC7Y+DO3N++GjP4lcJV9GVTIGQ2NAN0nZOcKYQVi/r2A23
	 xJrIdwfPT/K4FiNByel5+6Ql+WlzgWu0zRRzDtMavJn3hkt3YqokC/mtiEdHFQNYPu0z+
	 0KjOgMTHWV3Jf/ZZCQt7FxRAWV4sCEtjgrGvO7VaPiXupfSiUuRs5UmzSKjy1Iwazcw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796183611;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=8rCuEEE7XGyIIDMuQopaApox1N7Je/PpPPB5eNeNHVM=;
	b=sMksjMORMOhL7J3REc186vL3ySuYHpk1aD9gEf22p8cC4tqKwaXa4MHyrNHop2ImKIB/
	 TkcB34NVdqP8yK+g6FRKSG2paS8/JDTLsPgH8mKWUtUUyD3HoQ/7Wosq9drdqp0XbS+hO
	 Ml8CKz0CKZoOH9nazoJu45ddX2H6QIxw8EuOAaiBIAcyuSSOtE62Ksz2Qj5bD+BqWzvfX
	 qNFRmLXjrjRWJM1K8eMO+FYrp63lND9Z3B2nV6NqOOEOy7cYsBBK4Hmjr47MUW5q8gmjO
	 Uu9Ua7zyCWAG0CtQj84qitVAm6EtjHdn0ANltZrn14Jd9dDrQRleMhUD45oj9UXaoEQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=paul-moore.com;
	spf=pass smtp.mailfrom=paul-moore.com;
	dkim=pass header.d=paul-moore.com header.i=@paul-moore.com header.a=rsa-sha256 header.s=google header.b=OCKXGXGi;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.215.182
Received: from mail-pg1-f182.google.com (mail-pg1-f182.google.com [209.85.215.182])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8D208606A329
	for <selinux@vger.kernel.org>; Wed,  2 Dec 2026 03:53:30 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8D208606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=paul-moore.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=paul-moore.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=paul-moore.com header.i=@paul-moore.com header.a=rsa-sha256 header.s=google header.b=OCKXGXGi
Received: by mail-pg1-f182.google.com with SMTP id 41be03b00d2f7-cddac941ed1so5653675a12.2
        for <selinux@vger.kernel.org>; Tue, 01 Dec 2026 19:53:30 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796183610; cv=none;
        d=google.com; s=arc-20260327;
        b=IW0UD9iT6mUKUY6YNL3HfV9A9TgkKBNexZ84ldyEIYl1g54jFAE0Kel7JExMgbXmlK
         ZKOMIi9wxm0NLpKVOAZ8pzytGeX4XmnCTNCVdpEQfhzUzyBJCmTQWZ56EK9L6ly05Gp7
         0OMlHfWKzfKLq+TYMGRRUSUxajDu8LiTPcFWvlEzF83oVi2z3nCfBb0HOmjE13XNxNUq
         FxD6r7AKzeJ+nKege9vR7l8XkXtUcqQ8iblv/LaB26BBXhS1FeLBf9J7tk8WK/JkemxN
         drkl3x6Heg7RMZvY7w5wREU2xLwOnrJO+9oL9ZcsWMc9B7hpzQlCNDkeo5gwgUlriwmW
         qJDg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=8rCuEEE7XGyIIDMuQopaApox1N7Je/PpPPB5eNeNHVM=;
        fh=kH+lJiiOAOTe5SSjIU7smw+EePJAQOwyT6ngByuOpn0=;
        b=BCzIFE9Smc5RpeQXGhZAsUyOlZj2mHvcbblJnCUVOZyw9KjAV6DhEX/shjcC2AujC7
         6deiuoUP7QIvsI+zWqJ0L9Mc5w1FjTOPilIVwYzqi+1EFmtfqcky7mzPj/El8QXMM4bM
         3zgsEdAHV/tlIQOBhVFnWSK4q456MaVq7919vnsGBk9mOBuLZzyfplfmCXgB/GMl2SyL
         MfbedPJDLotZgZTxfHm6+ma/Ima8zcEYKW0xhCIZY13L2XA6LhF9xn+UPAoOG71rkmi2
         PjAbPghCOsXoZ/qWbs//SRE0THNBMCmiHr8uubSwpAiDuYhUsr37PoCue2BubKS8DnFn
         yyUA==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=paul-moore.com; s=google; t=1796183610; x=1796788410; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=8rCuEEE7XGyIIDMuQopaApox1N7Je/PpPPB5eNeNHVM=;
        b=OCKXGXGi0f0rXIpCHVdCLpM5KTYfgo+3pPStnDMbmeAAGyTbh3d4jCgi8TnHU6eNrz
         HXaTBCijlgjPJuNKpqktO9Vfn3QjHmpX7te3u1IPBDLV5bjrpBm8xgMC8rue4RRUPOYZ
         8t3hPsRDd4l5j00T9855UArCqKAHl0MSZLIQi+xSNyJklC7AqLtM2p+5oIJyluhb0csH
         kAgPfKGXyjlm/kW/NeuM+YW0+Crff0SqWTjfdDLNPqPbIhY1+LMbParjnA2FN0UoR8aV
         6uk+U5eilF5zuX3zZNbOk0VCGWDCjqI95HwwhDYuWtJfVA34pdUV6WTidovjTW56YLaA
         druA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796183610; x=1796788410;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=8rCuEEE7XGyIIDMuQopaApox1N7Je/PpPPB5eNeNHVM=;
        b=FQ3AORqIurGA4pU4VVfhxXV1rvyp5IrgwgF/pDWTCtdCnHVYubdlGRUxF5pxorxGF6
         Co4/OFoNNyg3CMHwSKqr8CE/mJLF+bZq9HEOFK5HEIWrVWylRauwxImNze11eix8VtmJ
         A9TEJOG4GvCU+6OuEeTLI5ZAq248zxrEOLrlh3NFt6SMmfbsbfvoeR9+pq/8MR6IZlld
         OCdwxCExVAwkGNueSpReed72bhJoECvXM1YCkcMQBr0H6dJUaBMsi/SmBL8HL5uv+Mb0
         eZO/dLwmc8S41MJbVPA5npcma936Hg+/f6hRzDZauM7Ir+fFJi83BAa0osrXCxyhBTiJ
         1FLA==
X-Forwarded-Encrypted: i=1; AL+hErE95arSClucTb7jEK9tAelzgHatiTxxs1qHm8frB6CnHpT9lH7dOwHZ1kuqpew1ViOz8/8LsXee@vger.kernel.org
X-Gm-Message-State: APuU4Z+00tezMgLXzCkmi4yWaiT6JiR0QKL4S2JekKMTna1LqarcDCR+
	jwTXtw8oFSbeOO1i7sr1jaIoX6N/woCv8ZBxUWxsPEeLZ8KNdCNnZNcPzuvWfRBHj0YJ2dlUwdY
	vODHsZ/x8xN5YhC8N21aE1eyKdQySftytSSFMCzBq
X-Gm-Gg: AZFdTZcWRiHQg47egYZ/dyCm5/t9BQ2IQFklt8cNjHosuAExlzlQ6Y5eoyeMuyx1crN
	P2uxB0ot13pOP3fVjVNfZxSpud/eBcJ6UiV48rauSzrOvKVxLN27X+kct7Kjkrof7H1SoMCCxRp
	7bN0jQZhimH69O+SNVR5ieREEbgD9awWTmx0tJUh9Zth2vAExkZ/MXhHxdvrxZjGjvqfPiL2WIs
	vwbdy9lUYgLiYagM0Vt6G9XCm8Qix88m8gR+G26bSnPQG6EYjWTfX2xp3Dqx0ociG4EcVM+2fxl
	ZvwQhGjHZ1tkpyXnlxpdpLXl23pYxRUEmFq3F0yrZXoUOndZ2BY/Y75FWwZLc9JvekIaorA271D
	aqGmxoKZ2y8SLDbXAsM8OddI095IGIhvTOLvRtrb6Q7LoacoBWHOX1T8rteaiai4EPu1+
X-Received: by 2002:a17:90b:1644:b0:3b0:ae41:2711 with SMTP id
 98e67ed59e1d1-3b41c911824mr38227005a91.24.1796183609731; Tue, 01 Dec 2026
 19:53:29 -0800 (PST)
X-Mailing-List: selinux@vger.kernel.org
List-Id: <selinux.vger.kernel.org>
List-Post: <mailto:selinux@vger.kernel.org>
List-Help: <mailto:selinux+help@vger.kernel.org>
List-Subscribe: <mailto:selinux+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:selinux+unsubscribe@vger.kernel.org>
List-Owner: <mailto:selinux+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261124-late-2026-mmap_prepare-v2-0-0b0d99d655f9@kernel.org> <20261124-late-2026-mmap_prepare-v2-6-0b0d99d655f9@kernel.org>
In-Reply-To: <20261124-late-2026-mmap_prepare-v2-6-0b0d99d655f9@kernel.org>
From: Paul Moore <paul@paul-moore.com>
Date: Tue, 1 Dec 2026 22:53:18 -0500
X-Gm-Features: Aa3M54qXNLa11mW5-PL34ooS1lFeTy3AYUCTJ0H2BEELNWwT3VEgSOopmIOJVkY
Message-ID: <CAHC9VhSmBBCFSsG8jXm7fKfPEBLY+sSy4mca3-iwMK2H_Niq8w@mail.gmail.com>
Subject: Re: [PATCH v2 06/13] selinuxfs: convert mmap hooks to mmap_prepare
To: "Lorenzo Stoakes (ARM)" <ljs@kernel.org>
Cc: Andrew Morton <akpm@linux-foundation.org>, Juergen Gross <jgross@suse.com>, 
	Stefano Stabellini <sstabellini@kernel.org>, 
	Oleksandr Tyshchenko <oleksandr_tyshchenko@epam.com>, Madhavan Srinivasan <maddy@linux.ibm.com>, 
	Nicholas Piggin <npiggin@gmail.com>, Michael Ellerman <mpe@ellerman.id.au>, 
	"Christophe Leroy (CS GROUP)" <chleroy@kernel.org>, "Ritesh Harjani (IBM)" <ritesh.list@gmail.com>, 
	Shrikanth Hegde <sshegde@linux.ibm.com>, Haiyang Zhang <haiyangz@microsoft.com>, 
	Wei Liu <wei.liu@kernel.org>, Dexuan Cui <decui@microsoft.com>, 
	"Michael S. Tsirkin" <mst@redhat.com>, Jason Wang <jasowangio@gmail.com>, 
	=?UTF-8?Q?Eugenio_P=C3=A9rez?= <eperezma@redhat.com>, 
	Xuan Zhuo <xuanzhuo@linux.alibaba.com>, Jarkko Sakkinen <jarkko@kernel.org>, 
	Dave Hansen <dave.hansen@linux.intel.com>, Thomas Gleixner <tglx@kernel.org>, 
	Ingo Molnar <mingo@redhat.com>, Borislav Petkov <bp@alien8.de>, x86@kernel.org, 
	"H. Peter Anvin" <hpa@zytor.com>, Jan Kara <jack@suse.com>, 
	Stephen Smalley <stephen.smalley.work@gmail.com>, =?UTF-8?B?T25kcmVqIE1vc27DocSNZWs=?= <omosnacek@gmail.com>, 
	Joel Stanley <joel@jms.id.au>, Andrew Jeffery <andrew@codeconstruct.com.au>, 
	Ryan Chen <ryan_chen@aspeedtech.com>, Billy Tsai <billy_tsai@aspeedtech.com>, 
	Bjorn Andersson <andersson@kernel.org>, Konrad Dybcio <konradybcio@kernel.org>, 
	Abel Vesa <abelvesa@kernel.org>, Jens Wiklander <jenswi@kernel.org>, 
	Sumit Garg <sumit.garg@kernel.org>, Scott Branden <scott.branden@broadcom.com>, 
	Broadcom internal kernel review list <bcm-kernel-feedback-list@broadcom.com>, Arnd Bergmann <arnd@arndb.de>, 
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>, Richard Cochran <richardcochran@gmail.com>, 
	David Woodhouse <dwmw2@infradead.org>, Andrew Lunn <andrew+netdev@lunn.ch>, 
	"David S. Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>, 
	Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>, xen-devel@lists.xenproject.org, 
	linux-kernel@vger.kernel.org, linuxppc-dev@lists.ozlabs.org, 
	kvm@vger.kernel.org, linux-hyperv@vger.kernel.org, 
	virtualization@lists.linux.dev, linux-sgx@vger.kernel.org, 
	selinux@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
	linux-aspeed@lists.ozlabs.org, linux-arm-msm@vger.kernel.org, 
	op-tee@lists.trustedfirmware.org, netdev@vger.kernel.org, linux-mm@kvack.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Tue, Nov 24, 2026 at 9:04=E2=80=AFAM Lorenzo Stoakes (ARM) <ljs@kernel.o=
rg> wrote:
>
> Move from the deprecated mmap hook to the new mmap_prepare hook for the
> policy and status files.
>
> The policy file only sets VMA flags and operations. The status file remap=
s
> a single page, so use the PFN remap mmap action to do so.
>
> Acked-by: Paul Moore <paul@paul-moore.com>
> Signed-off-by: Lorenzo Stoakes (ARM) <ljs@kernel.org>
> ---
>  security/selinux/selinuxfs.c | 24 +++++++++++-------------
>  1 file changed, 11 insertions(+), 13 deletions(-)

Similar to the vma_flags_t patch, I didn't see this get picked up so I
just merged it into the selinux/dev branch.  If you are merging this
via another route let me know so I can drop it.

--=20
paul-moore.com
