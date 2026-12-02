Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.219.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796244846;
	b=RU8tcLk09rzIzQ742QmxuwNdW/Vt2xVDD40qK4T8Pn+qs8fwGqDSZqAUTvYr274Zx3jR
	 aFo0mFLxqaTiCz8KzuNQ3c/72Eog4WBKUZ28CV7JLgX+c2um5lpDaOl9d0j9yPpqS7xr5
	 xS5I37eCwKDn/8WTirE5Fauw4eIdaQo3QKvJYYnNk9lU/GdWj5uoGEcESNO94NoLFIjZb
	 1t/D5xPX4V85T4iV2OsBIxQWrijOcIKpQhaVKCNao/pLlB6M5CZH7nNOpYv8hC5/rA08h
	 0Sj2/o82w11X+abMVSULhe39HikH+bAuVrI2f7Oh2+81MBkdmEwSAHvDL92wK9bRvJw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796244846;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:Message-ID:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 X-Mailer:From:To:Cc:Subject:References:In-Reply-To;
	bh=lO9BbnRzUWhG5BtrkqKhY37R7nqKkS9DqFxCnU7Rpy0=;
	b=V8DQKNswkYfIbhfiM/ejLutUwYXU4wphnpuItevjNRt/IZN6Q07MrAmIC+P6DZV7UdhV
	 90Fz9GbbSAH2e5J3mz0hgLeDa301SGYjHAziTjNATgRmFENlrY4uZ1oWracYMuj3+SmG0
	 IuX079m+dhR4eqg1ZBpYnjWgXWgZ36yPTJty9/RvXWJOps0JF2fkGdYdJ4cIpUwavHBWC
	 CafIHY5SRafynySHjIfdvL7S2z4TOaT5q/0HstTeO5lsvF+8wX2EF+Lq6y7qxoaMFigP0
	 fiP1aSuARYyOklnn6TMDaDnqt8sVnjJc/WKCtflUXD6VCAR5s7PkvHNOUieIvAuRKlg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=paul-moore.com;
	spf=pass smtp.mailfrom=paul-moore.com;
	dkim=pass header.d=paul-moore.com header.i=@paul-moore.com header.a=rsa-sha256 header.s=google header.b=anR8C0aa;
	arc=none smtp.remote-ip=209.85.219.50
Received: from mail-qv1-f50.google.com (mail-qv1-f50.google.com [209.85.219.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E95E8606A322
	for <selinux@vger.kernel.org>; Wed,  2 Dec 2026 20:54:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E95E8606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=paul-moore.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=paul-moore.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=paul-moore.com header.i=@paul-moore.com header.a=rsa-sha256 header.s=google header.b=anR8C0aa
Received: by mail-qv1-f50.google.com with SMTP id 6a1803df08f44-9213fddb596so109237426d6.2
        for <selinux@vger.kernel.org>; Wed, 02 Dec 2026 12:54:05 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=paul-moore.com; s=google; t=1796244845; x=1796849645; darn=vger.kernel.org;
        h=in-reply-to:references:subject:cc:to:from:content-transfer-encoding
         :content-type:mime-version:message-id:date:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=lO9BbnRzUWhG5BtrkqKhY37R7nqKkS9DqFxCnU7Rpy0=;
        b=anR8C0aaeyTsYRVcHKzSEnZ+c38+ZPiT/5eDfEPntrRV4EiuR7kJVbg71TXOaxbcGr
         uLf8ajTi89DWRNffbafLtQF5PRv0uALNws8sfWKualpsLei1q3JmNfAEPn8azvYsYBTb
         pJITvgE4SsM7fM0/VHnqudrWs6td8HSqpRdwO6Lj0Zg3pYjf1KFthxOPEYiik6AZJo+x
         +ZphMAdY59Sy3AJgsGdAHA95fw61++b6Dzaz5EJgaCNjn/Gy8gWiKNi4U8vmb0oGqmfZ
         NoveGypI9foT1MgY9sswwbeKJddqPu8I9fkhN/SSunJoYXVLTK/p7mCQYnNS/Wu6hqMc
         HUrQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796244845; x=1796849645;
        h=in-reply-to:references:subject:cc:to:from:content-transfer-encoding
         :content-type:mime-version:message-id:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=lO9BbnRzUWhG5BtrkqKhY37R7nqKkS9DqFxCnU7Rpy0=;
        b=lg5cg7FTnvt1LczMg+/hY7CYjdcebId4rjkOpadg9rg5jVOvMupkOhtrcP5RBRnj4+
         6OnBbvZOvoj5CGnrmE0hp9Ie97sggZDyVCgko0FYcYchp8UPO9a81r3bAXkPhg9Y1Ysq
         Ml9lKk7NhwCdSnTvU9eIY4soUs4N+Hu9ONAj1ogn++JmI1B0E1VSVEOZICHeqGWO2w1J
         5/9DcrygqlUzMBVBpHopqB7LsKxmm0nnDUZMXdqKjrRD7KA34dqxMhHckWYFo00vk3Ar
         Z3+t94WAPSuluR8TMYnNUjIjUzD7KbnkuunnK6LAjho/wePLtodQN124PEkDyyAR4fqf
         h42A==
X-Forwarded-Encrypted: i=1; AL+hErHce6HI36EE6qyeY5b5MROe4oCEBE7yBmOkAZcaGpeKBUZWp9cIkPhVrxMXs17sIrYZlmW+MbSC@vger.kernel.org
X-Gm-Message-State: APuU4Z/RglVKPqgc8jFVdF7LvuhtP3/DI0I73dA4xDcmWmD8t2QZwVcM
	ZW2/kBhjrYHk5NEt8qlC+E/VAS2hyhlbu+41WyA0hqzHQrPJmZT7JO6EfjlSUMfk7Cn4UHh32bj
	Don4p8Snz
X-Gm-Gg: AZFdTZfSg6uNiNGov5vou99Taaa95Uyr+ugVOLU5SgWd/g5eFcJTNqhD/NldBcR8grK
	k8DkQbsmWriWMuy4GnJlAfGk3Ev8cm+n2lEaAjJRY0VZUqODlI8BUcb4WveLYijZFoLgwOQUnHw
	d6XeIzGE3XO6jlrvff9dcVY+3FBnpDKhjYaJD+kgQLNfJYCD+6pUWlSN4ttdg2z21wJTgQDoC3l
	Fah4WyB6L02b3sjjhzmgMlWlqtCfh4sbMddT9bqaMIjuyJsEPqYF7kOXGAqNQaeja2uP87+Bgwu
	aHwWwHigYfTH70tEzpiAP10sJurXF86H3TzZFxnthVOin1twa6FUcM3/87YXLP05qTmt+HjyjxA
	K5GyjJsWCJ2yHJpE5ngbIqPcAgfM4S38mWCFE4C45bo6llQfYvVXQTIsunUppGeJhlxw9mN4fG9
	pMTZ7XJ1b1TdwcB8NzNwVn39358MSuNqULizykq8PZnbQVLAup7FWXxKe4hGayYYfILNUBUT3iB
	C6DwP31PJ60NXLiiRwSJKVkW7UIwwGd7clK3iWjTWsfBXDxIfaC5R1YOmMuVXWaC3FNQjaD021B
	6Lxn4EjuCFncH+VOVesdju/TUu6EFqHJOxRIExmkIrGp1//rXvEaJiiKcxmPWEje1HHPca+nwOr
	ohdfXvQ6io8OIQQ1tknjqv+v0XZYXhg==
X-Received: by 2002:a05:6214:d61:b0:91f:288:b3dc with SMTP id 6a1803df08f44-92134a7a7a4mr787293326d6.11.1796244844686;
        Wed, 02 Dec 2026 12:54:04 -0800 (PST)
Received: from localhost (pool-71-126-255-178.bstnma.fios.verizon.net. [71.126.255.178])
        by smtp.gmail.com with ESMTPSA id 6a1803df08f44-9217fd18b2asm205698406d6.21.2026.12.02.12.54.03
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 02 Dec 2026 12:54:03 -0800 (PST)
Date: Wed, 02 Dec 2026 15:54:03 -0500
Message-ID: <be81d8e29c35b5d36065280c7ccfc37e@paul-moore.com>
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
X-Mailer: pstg-pwork:20261202_1348/pstg-lib:20261202_1348/pstg-pwork:20261202_1348
From: Paul Moore <paul@paul-moore.com>
To: =?UTF-8?q?Christian=20G=C3=B6ttsche?= <cgoettsche@seltendoof.de>, selinux@vger.kernel.org
Cc: Stephen Smalley <stephen.smalley.work@gmail.com>, Ondrej Mosnacek <omosnacek@gmail.com>, =?UTF-8?q?Christian=20G=C3=B6ttsche?= <cgzones@googlemail.com>
Subject: Re: [PATCH v2 1/5] selinux: zero-initialize permission name array in  masked av dump
References: <20261109153802.76176-5-cgoettsche@seltendoof.de>
In-Reply-To: <20261109153802.76176-5-cgoettsche@seltendoof.de>

On Nov  9, 2026 =?UTF-8?q?Christian=20G=C3=B6ttsche?= <cgoettsche@seltendoof.de> wrote:
> 
> security_dump_masked_av() declares an on-stack array
> 
> 	char *permission_names[SEL_VEC_MAX];
> 
> and only fills the entries that correspond to permissions actually
> defined for the target class (and its common) via hashtab_map() and
> dump_masked_av_helper().  It then walks the set bits of the masked
> access vector and logs, for each bit, permission_names[index] or the
> "????" fallback when the slot is NULL.
> 
> The array is never initialized, so any set bit whose index has no
> defined permission for the class reads an uninitialized stack pointer,
> which is then passed to audit_log_format("%s").
> 
> Zero-initialize the array so undefined slots are NULL and are reported
> as "????", exactly as the existing fallback intends.  Rejecting such AV
> rules at load time is deliberately not done here: it would break
> policies that older toolchains legitimately produced.
> 
> Fixes: 44c2d9bdd702 ("Add audit messages on type boundary violations")
> Signed-off-by: Christian Göttsche <cgzones@googlemail.com>
> Acked-by: Stephen Smalley <stephen.smalley.work@gmail.com>
> ---
> v2: cc public mailing list
> ---
>  security/selinux/ss/services.c | 2 +-
>  1 file changed, 1 insertion(+), 1 deletion(-)

Merged into selinux/stable-7.4, thanks!

--
paul-moore.com
