Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.44
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796914954;
	b=xKZvJgR4Pl5z39f7mLicYQlOlb/1L0gdfHNOU/lqMR0UIaqxxO1Mc6DlGGNYE3Cps0xR
	 7icESBQffrw1krEcCF2Wfdb885OZYtwl+WtqnheXZ8IQcf+Q1zGujD+sJtglO1E5U4k91
	 RUdIIxvcAYTjdyocS3JvfEtxz8zOGlvM9F0dIMe0ir6NB9qRxvSerC2aJtqNfHaMrTcEK
	 ovImpvy/FfqVeAiGuWzEaYvvyM2lJLyolqbysDYJJBo6xSTkIXA2HMm37YHc7FduuFn6j
	 +7abyfSEJbjZRF+AroK1GRT2hmAsSkc1gjhSyftZE2dh6zJKr5mjLKPzRKpXl4BWubw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796914954;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:MIME-Version:References:
	 In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type:Content-Transfer-Encoding;
	bh=4wSxd/VFJiHuHCdb0mrQul6Dap7f5mv/3t+6IHjbuKw=;
	b=XYaYOJmJtQBl0bsy1l+wyxofmsANMa4375cFii0s2cbNrexe6Ky24M5aPHjacqeGWI7e
	 BNIpxhcRqYM793moLQ1O17i2Ge3XFR8UhzQDf3B8IIPL5jBf8EsMIwiDQX3wsP2A84QTI
	 3KB2SqlkFKcXl0GPA/dMe6GK2UaNDraQ/Ypy4NoPZEnS2eI6vd5NAdugyPC9BV53FXI/N
	 N5oJTg7vFH0Cf6kX7t8L3C0chhO5HBleHUAzDKNOiiNzRXCh0ezDx7aa30s87X1N+muGu
	 7QmwzMzCKZyaU7hfLWAdr+BauXP+G3UhlnJIaobBhAVWH8DvnoU+2FBLMEGzXux2nDA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="m3NswD/N";
	arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.44
Received: from mail-yx1-f44.google.com (mail-yx1-f44.google.com [74.125.224.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E6DFF606A6B4
	for <selinux@vger.kernel.org>; Thu, 10 Dec 2026 15:02:33 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E6DFF606A6B4
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=m3NswD/N
Received: by mail-yx1-f44.google.com with SMTP id 956f58d0204a3-67db6d4054eso2170451d50.1
        for <selinux@vger.kernel.org>; Thu, 10 Dec 2026 07:02:33 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796914953; cv=none;
        d=google.com; s=arc-20260327;
        b=le8DYRcX9iXanpGSwe93ajqmL5nHJfkRajJr8MEq8ea2s/VgXpJItGBQMmTDn4eeVg
         QtXPg8+df+ob13wbmJ+uYsDdt0KGYRQ0mxqiLBOyisauMNxcGdczoQ436OODINE+wPEu
         hjhce0FOuddHjITxC+MIgGJ3CTfCMQJ2zqjxRJwwknlYNCMctwHlGUOyNpRY4YYHmY2i
         oyudnmJ8DJGIpZ/M/EU4mAJiohhg35k9YkTuwIzMVxv0E5KUkdOis0BvpIQxSs0A/i1m
         QpmHbsGjYe7e/85N/BFh+lBRrb/Unl5jzulNlzkxhQq/y2JbqAkGEXOoPA2PgBzFCUWB
         GAEQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=4wSxd/VFJiHuHCdb0mrQul6Dap7f5mv/3t+6IHjbuKw=;
        fh=oY3YJwlQJe6qc1tfsT1YP2sL1SDhL9BUcCb87gGht54=;
        b=lzD+ZdPGPgWV5sqn77Q5VqwaNKEkN4k1QCbzbKHT+oZfE4caVKDFXRg9jVDd4uJaZr
         kXAVOkya7wDZ4G/AV1DV/RVblmU2GwEG6VAGV8m1yG4cmFiceUCx7fWsbGh8D9IrGsp5
         3LIBAaiKMupDbjU8+9LIMj6y6+kNzSygsWj+1jD1g5LiOdOcVmMhR5s4s2AqIIfxycFi
         KziqiMegZFZ4vB9edhN/7Zzi5F3RRuEE3odsp+ZtfGyXstnxoo8veaQJ3mihb2sM9tn0
         97597Q4RNIDEJehhlFQvLkaM9EATPQPjNPDCfIt5IqYIfnvli0SZUMJMMxKeMp6Gde1p
         c+YQ==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796914953; x=1797519753; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=4wSxd/VFJiHuHCdb0mrQul6Dap7f5mv/3t+6IHjbuKw=;
        b=m3NswD/NB/ZA2w+/gz0xmYvCC9+s4cmnwiKwuT0a46CD7vuGEhhk1NXBFiV01l6uix
         uKCGfllEKy4Pk3Q08nd/zzjBfTYXIVY+HvZuVgP4dqejXMTk27N9Q1jbeO6HkL0c5lCA
         6lkksZBlAUsjBlofLcebQrkCOPrkPcB4uWDT1NIrzqfXNXZ9C6Hw9XVGkO8K3Z8+B2PV
         9nlUSFPTR+hRqCBZG8ae8U922NijweBsb7JwbTnmHMzsmvFlFQjFCL+XytX0dMwP1cOv
         V6GhV+KyHAma8/MvgmM8nz27eGoP8dHNCTpMSnX2360TcD+b4K+MNCqHdCB8lsL49AUp
         MbnA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796914953; x=1797519753;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=4wSxd/VFJiHuHCdb0mrQul6Dap7f5mv/3t+6IHjbuKw=;
        b=CPXqfRwj4hc/nX93www4GsVSbhXuqa8QmZjpX1vAbDflX0Y1JQmeKj0DbDeznsY8Mx
         jjhLbsVhXPT5NZEqJ9rME7Rsk8X7ag1T+i6iBSrtuY1JvDsb4oSyfTTAQgsUTM2iGdz/
         EmbNSsUn9rrkhQ9UzzA/DYhM8qHeiyEuxOQl9j9xi7G0TWs631zqVDHWb91s9Gxr99PS
         ML3YP8RAaYwX6hq66xbU/lIHiL1+Z9HX+EFzIXiUZCay2ygD+rMwcokMc9aLYt5kDJdx
         AOPA3S27q4pWmp8wUAOBmHyteUna3CAbmpjzfs/qGqBMzR+dWhju7X/QXk658/7K8DXG
         Jh5w==
X-Gm-Message-State: APuU4Z8LGEeKJAtRQyqILmylcjJcKps/3npxZx9ZPYEnLw7EdeOf6oe/
	Tp1ye44JhCFmUxBdQn3muNRXdPEHcgXgZ0Yu2BQpabILI7m/XS3BCaNkm+s/Pq9ooVSg5w9EA8J
	GrNtvHG8VZEW7T0vOIc5VC5bPASTNiR+6d1NZ
X-Gm-Gg: AZFdTZca9DGhkYyBN6P3HSkVnz6Niu3Z3AJHPiZAbvpikpj6QkYkSh3I30NNfmgjzws
	psNf6r4IaCNxbdVjPFwbhTLdvdJ/JUQlWfRCa+rDSk1OFqTh5FF/6A6elZyN8ypZbn6YVoTa6wH
	pVucCuO171njfYM5Xev8HwTdGfyyQ4Tp2J585/3VeWn+AgfPnMK9tgBH2dVDUplnCnZAZt3OuxI
	0OjdUqoLltdO37B7LLLhZwXFJ2SPwOBv/efFbdfpEpD9qqpMGwbsw6eAyPciziEh2hhNv0WCrQr
	Ph79ciskdbErtwK982rDplQFUFAWswTjFdWkYaKuXBPREvNNMOpiq5Hh8NlK+FHtTStfy3E4Ll8
	HF/UnOvbgc5WIucimRoM963kWiI7QYTi77qUMK01Cnhyz/sIawsvt4Rt0TwMQPgZLMtAmwBQYCW
	LsydN1K88OuKOv4qJW8oYzT3j8cXD+U2IyTdnHFvLF0TGUTeXEZdjT8I4HrQ==
X-Received: by 2002:a05:690e:a49:b0:67d:ad09:ba96 with SMTP id
 956f58d0204a3-6802dad8701mr2702212d50.19.1796914952634; Thu, 10 Dec 2026
 07:02:32 -0800 (PST)
X-Mailing-List: selinux@vger.kernel.org
List-Id: <selinux.vger.kernel.org>
List-Post: <mailto:selinux@vger.kernel.org>
List-Help: <mailto:selinux+help@vger.kernel.org>
List-Subscribe: <mailto:selinux+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:selinux+unsubscribe@vger.kernel.org>
List-Owner: <mailto:selinux+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261210144552.23792-1-stephen.smalley.work@gmail.com>
In-Reply-To: <20261210144552.23792-1-stephen.smalley.work@gmail.com>
From: Stephen Smalley <stephen.smalley.work@gmail.com>
Date: Thu, 10 Dec 2026 10:02:21 -0500
X-Gm-Features: Aa3M54oYnaicwvs51fVnhQTRmf7kobk7f2w7ef3IbZY-H4D8B28Qv_Pon7XSFiE
Message-ID: <CAEjxPJ4Cr4_FguviXhLppVLwnb=wey5DvEbJNoiQqni3-0LoqQ@mail.gmail.com>
Subject: Re: [PATCH] python/sepolicy: put the relabel_files macro after the
 spec header again and do not leave an empty spec on error
To: selinux@vger.kernel.org
Cc: plautrba@redhat.com, omosnacek@gmail.com, jason@perfinion.com, 
	jwcart2@gmail.com, cathy.hu@suse.com
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Thu, Dec 10, 2026 at 9:46=E2=80=AFAM Stephen Smalley
<stephen.smalley.work@gmail.com> wrote:
>
> Since f03b248da3d4 the macro was prepended to the spec, so its last
> continuation line took in the vim modeline. Insert it between the
> header and the base section, whose leading blank line ends the macro.
>
> Generate the spec before opening the file so that a path that cannot
> be represented does not leave an empty spec file behind.
>
> Fixes: f03b248da3d4 ("sepolicy: keep relabel paths literal in generated s=
cripts")
> Signed-off-by: Stephen Smalley <stephen.smalley.work@gmail.com>

This is merged.
