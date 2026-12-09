Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.219.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796777766;
	b=WY4nqMP2jsnI1w3GS5bghqNAuLIE1CDSJlJGDAE0ECZR0f2+HLX11VGlAWKwwOOyX0Ms
	 uW8aZg1CQXhtemd8CB8BYUrCweEfN8Ecy1T/bCjxQG3cQxEKWqJtX/PPa7dyHXtLMr+11
	 pOQCi8gjkXN/ntmaHLqBRB943U1b72aPlH2AnxfNvmr2Q/e47m8CPvPCQ3iMegRjlWiMN
	 CsETJrhb9XXfCt7DrIw5MHxY8768q7I4QwuNveTp8ub586/1qGR9yu5CjdO2vsT6eeLx7
	 ebP8Rn7zTZ7hhEbHwHvzEKz7MrxwxYdNFjFUO8TTjH2Lf04+vU483ZV8r5MrD3axIfg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796777766;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:Message-ID:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 X-Mailer:From:To:Cc:Subject:References:In-Reply-To;
	bh=zzkYrtIOrOSKgqoAc3JDP6stu9jJFZzY1YgKue0wM7g=;
	b=0TxysVZj687EqlX1xSU+Zr9ggzZbMxW5Ki+bYXiXQHbqv0DP1B8v5t9yrr/5OjI9McWo
	 o9BFtU9Jda8faKvj8BUpLR3JMHZT4z/jOCOJstsIAfxfwI8lMMMyjO96yjAPVX5udjVTy
	 jysvN2XnrGgiyixF8jUuOJ6zFOdTwnp6QrI1KxHIdc62Zjr8HqXK7MJqMkjJIvnNRhs19
	 IGX5kEzeOyoXUd2WirzzG2uyLBy+9BfO3Azcl66u+UcRUy3e06q1Q9cTCCLaZIili7Dvd
	 g4XMtXXiNObO5ojFgXx5nlGA5iWm0MTjWU2LZoHyLa80vyybelH2wfoI25lWQq7FfOg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=paul-moore.com;
	spf=pass smtp.mailfrom=paul-moore.com;
	dkim=pass header.d=paul-moore.com header.i=@paul-moore.com header.a=rsa-sha256 header.s=google header.b=FJY+lIFx;
	arc=none smtp.remote-ip=209.85.219.47
Received: from mail-qv1-f47.google.com (mail-qv1-f47.google.com [209.85.219.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 26639606A31D
	for <selinux@vger.kernel.org>; Wed,  9 Dec 2026 00:56:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 26639606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=paul-moore.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=paul-moore.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=paul-moore.com header.i=@paul-moore.com header.a=rsa-sha256 header.s=google header.b=FJY+lIFx
Received: by mail-qv1-f47.google.com with SMTP id 6a1803df08f44-921e49d62d4so2784996d6.0
        for <selinux@vger.kernel.org>; Tue, 08 Dec 2026 16:56:05 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=paul-moore.com; s=google; t=1796777765; x=1797382565; darn=vger.kernel.org;
        h=in-reply-to:references:subject:cc:to:from:content-transfer-encoding
         :content-type:mime-version:message-id:date:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=zzkYrtIOrOSKgqoAc3JDP6stu9jJFZzY1YgKue0wM7g=;
        b=FJY+lIFxfmFhs3V/TPQzcdTxBTIlY/Y8XcxFHGZg4GLUPCBUYZ5v/mPE14JxSRXZAd
         BNH99/MPJ0FlNDRTfR/5+RGtS8gAf9UOWqpjyfNFqyhWSuLYOPUeziNDeqmXgwyVFPUd
         xM9i4boksrnsnSbekjWCBRieMOXcagbEDOlH9kJr62ZFDLYuQBO86/0OXHG6flHHNuh+
         NN9Az1lh0t+WbkMqbE3fOytOUPgu1ndE46FY47e5Te2/YDMhl4hmpfB26woO+VrOZfEZ
         2Ox22H5wb5vLQHg3kB3MbAJNz7Iro99nbqxBpDhj+xULldbEaUYFsPYqom1h3t/xPGUc
         Xn5A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796777765; x=1797382565;
        h=in-reply-to:references:subject:cc:to:from:content-transfer-encoding
         :content-type:mime-version:message-id:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=zzkYrtIOrOSKgqoAc3JDP6stu9jJFZzY1YgKue0wM7g=;
        b=seK+xDwIFkI5Xo5pwb77b9jgipw6UI7fopm94rxzEIds8xhvjchtbHT4W1luTDA/Uj
         zlb6/4O02VM2n0GHpr3fghlyAYnrz9NepnP2MXrAfwEYwbagt2YQQaHPDLBtCBgFwaHJ
         Qjlc0h5n9DQ0KXQUvpTy5/ixIKr0/He6fQ9YbYfe/L1Zc1blC/+x0EOHbpZeQf7+7j+Z
         oITQGvF8MAce463FlRuXN1lEdxBgWCVc+4yWA7RVKrUxp/+OohwgpOMKwW4upwdYDMNj
         Pho3Kig6CrDPjsqvqci97+hcZXmIwJaEYt7BmlxL6fKx10E6ulRHtCpM01ufetN5J94u
         I2Kw==
X-Forwarded-Encrypted: i=1; AL+hErGfStZxuRgfjaXctrPFwlXPTRGJZ9A7bJGjWAYilDcDnjtcbsUXwDLfB2Ae5wIYfStgA3yhNXE4@vger.kernel.org
X-Gm-Message-State: APuU4Z+lr93NTgYkTIX3bBk2vK8+x3tbpjXDt17meM7XI7nUwP+fuci6
	/4eCsAnDP9nC79ZZxqTSvTfu5dzdCu6FN5gZLax8o71NoiXjWsNzK2w0sd0Wc6hajA==
X-Gm-Gg: AZFdTZc6qIc64sB8TGKEKG1j3sFVIr0KQMZILccw2cXu+oOI5F7R6rd7b2WADmSmllO
	f/MF/Ag6BmaEH6RbiTPunh7cRTiM1Yjc+sjmJqc+LXGM6g9m6VhBFT5nHijS0FoEXkLY+Abvv22
	6jr13PfRnccNJfGwYmrBMhl+lZu/LF49XiZoLkWZDZaEqU9YevV3CRRw5Hq0NF1RJoED/XpLG0p
	UN+E5vqvbZKmshJqgI0WoKttLEcsQpCQmxlt0Ir2MXtWsZn1IUGYTtbOmIYl4kPXlabMy/caRq0
	C6qUI6Op0kRUlO985tD8iZWGnnz/i4HHKc7hULiHSPQzua6T3KVxkqIfxoc0TgS+R0iZWYj7NRh
	hCIqzGNnr34JmMVkTNPub0qbFCB5jBKpiFT7INNf4yK5VyArltCOpJbClwW+QpiRuJxb+Mgkiba
	P8eoer080QBmlffZ0/qidNZKhdsY4Yf+2KVvm/311lgT1r43ureeUoHxxqeN/nfQahxTdBTVM9b
	A9NQnXukTRLijb9+uCqQwNQLE3199Eca+A4dW6AzLXZVyrM4w0erBeVz9gbw4TbQNCYYrNkPLXJ
	MoiqT9O+y5F+Dcm5vrWilc3cpTktuTg43n1z2a7PAVZvKhuEIWZc50iGeL9yyc9SUrKnjh3107y
	0JriemmflIaqLQvItzOb8yLJUNr88GG1BmhSmu9Oo6X8zDyDgwqM=
X-Received: by 2002:a05:622a:1b8e:b0:536:48df:345a with SMTP id d75a77b69052e-55e7d9db9a4mr13190141cf.32.1796777764928;
        Tue, 08 Dec 2026 16:56:04 -0800 (PST)
Received: from localhost (pool-71-126-255-178.bstnma.fios.verizon.net. [71.126.255.178])
        by smtp.gmail.com with ESMTPSA id d75a77b69052e-55e7c43b6fasm8897291cf.10.2026.12.08.16.56.04
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 08 Dec 2026 16:56:04 -0800 (PST)
Date: Tue, 08 Dec 2026 19:56:03 -0500
Message-ID: <b0260fa1b79bafac7a7b5bc260aba139@paul-moore.com>
X-Mailing-List: selinux@vger.kernel.org
List-Id: <selinux.vger.kernel.org>
List-Post: <mailto:selinux@vger.kernel.org>
List-Help: <mailto:selinux+help@vger.kernel.org>
List-Subscribe: <mailto:selinux+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:selinux+unsubscribe@vger.kernel.org>
List-Owner: <mailto:selinux+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0 
Content-Type: text/plain; charset=UTF-8 
Content-Transfer-Encoding: 8bit 
X-Mailer: pstg-pwork:20261208_1847/pstg-lib:20261208_1629/pstg-pwork:20261208_1847
From: Paul Moore <paul@paul-moore.com>
To: Stephen Smalley <stephen.smalley.work@gmail.com>, selinux@vger.kernel.org
Cc: omosnacek@gmail.com, Ziyang Guo <guoziyang25@nudt.edu.cn>, miklos@szeredi.hu, akpm@linux-foundation.org, 18670333770@163.com
Subject: Re: [PATCH v2 1/2] selinux: recheck backing files on  remap_file_pages()
References: <20261204211116.32439-2-stephen.smalley.work@gmail.com>
In-Reply-To: <20261204211116.32439-2-stephen.smalley.work@gmail.com>

On Dec  4, 2026 Stephen Smalley <stephen.smalley.work@gmail.com> wrote:
> 
> remap_file_pages() re-runs the mmap permission check on the file that is
> already installed in the VMA.  On a stacked filesystem that file is the
> backing file, but the check is still the plain mmap_file hook: it checks
> the backing inode with the caller's credentials instead of the mounter's,
> skips the intermediate backing layers, and can deny a valid remap with a
> spurious fd { use } check between the caller and the mounter domain.
> 
> Reuse the backing-file recheck that mprotect() performs: check the user
> file with the caller's credentials, then every saved mounter and the
> lowest backing file with the mounter's credentials.  The helper is shared
> with selinux_file_mprotect() so the two paths cannot drift apart again.
> 
> With an overlayfs mount and a policy that grants the user access to the
> top-level file but no fd { use } to the mounter domain,
> remap_file_pages() fails with EACCES and logs the following denial, while
> it succeeds after this change:
> 
>   avc:  denied  { use } for pid=123 comm="remap"
>     scontext=...user_t tcontext=...mounter_t tclass=fd
> 
> Policies that deny the user file or a backing layer still deny the remap.
> 
> Link: https://lore.kernel.org/lkml/CAEjxPJ5tOwBfXpqbb_pFkjtHGtrHYL_idAj=es9QDGE1qPLDBA@mail.gmail.com/#r
> Fixes: 82544d36b172 ("selinux: fix overlayfs mmap() and mprotect() access checks")
> Signed-off-by: Ziyang Guo <guoziyang25@nudt.edu.cn>
> 
> cc: miklos@szeredi.hu
> cc: akpm@linux-foundation.org
> cc: 18670333770@163.com
> cc: guoziyang25@nudt.edu.cn
> ---
> v2 fixes missing parentheses in the second patch of the series that
> somehow didn't get picked up (note to self: always check for
> uncommitted changes before sending!). I did not make any changes for
> the low severity comment from sashiko because FD__USE is only checked
> when the subject and open file SIDs differ, which is not the common
> case, and the order in which the checks occur should not matter. Open
> to further optimization if someone finds it matters, but I don't think
> it will.
> 
>  security/selinux/hooks.c | 56 +++++++++++++++++++++++++++++-----------
>  1 file changed, 41 insertions(+), 15 deletions(-)

Merged into selinux/stable-7.4, thanks!

--
paul-moore.com
