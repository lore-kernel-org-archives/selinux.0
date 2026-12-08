Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.173
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796763321;
	b=QMT/z12FH83LrKXipI5veiWE8SepxY4qmjnIrBQ4jYRFhAINek/3P18we+5Bbm9SpYAT
	 uyP1Uh1/Xt9kIiOFsvq1VLqLFCIxpSGPhD8j5RmJUyOfdRNC0aPtJ24fIv2rqtiQwSjeG
	 HZY1+yJ2DnHE7ky/46JqD3KbSwSYrb+sF4Gk3XiX6sk5yFlBiZNh6jPedcghLbu0b7Vld
	 4uR2ADFd0cg8F0GPTZtAGhj71BxgpriAPr+30CMxRz0qm/5CUzFNRRFyC7/iUIe6oGnL4
	 ecAkI5Wji0lKzxEi198wBdFYJVU+8P5/SNzOMn+ZXtxOc9oD+Ht/3RDwmz+ljEK3NVw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796763321;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:MIME-Version:References:
	 In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type:Content-Transfer-Encoding;
	bh=qgk+OBHhPcqPqnKUlXvrculd9WhqHslpKFlbg9W4nr4=;
	b=MmHPU7dkmAolFLrlif3CKYjHtQiXg2ZkDHX6Lepv5jVLRGgoGU7PMruuIwiZ8WqoRRSg
	 N2TE1v+SfAkGh5svkXmauze/1rzKNDj14yDdvfVhZndG8/LD37tlzdkycwGX8YkxN4Dq+
	 QwG4Qq+qc8r64J7Ku8Ksf/eV9+KZ6arACAafWJWwMvtPktEGiWo2/JppYCzA0ikuPjmIE
	 k4Du0kY/YVP2517cMVFVI+YPLhk4VWlVcboul/m2OkpPnT6IWtDRGwhDKgq7C3fV9N+OK
	 +VqCeIBIzqGZLtrDnwWLPQl5F/RJIkgcoGJbDnH9eiYsVNGnAB/LiXEjZ24Zx3fmjNA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=euftKRcF;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.173
Received: from mail-yw1-f173.google.com (mail-yw1-f173.google.com [209.85.128.173])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2A803606A31D
	for <selinux@vger.kernel.org>; Tue,  8 Dec 2026 20:55:21 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2A803606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=euftKRcF
Received: by mail-yw1-f173.google.com with SMTP id 00721157ae682-8b10d24345dso325817b3.3
        for <selinux@vger.kernel.org>; Tue, 08 Dec 2026 12:55:21 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796763320; cv=none;
        d=google.com; s=arc-20260327;
        b=Gtt1G33H9Ik8rGqC+BLop0Bci1xvozlos34KGn/Iu5H2wTDS1q29k/lSQq94+Gbom9
         pB/k5nyfUJvMcyWw1kh59z/5XBWfWB/ecyENPh2jUvybPYMV103ULpMH6RD2VLzimiPE
         5pssp59aiEHYeNIOGaGpMBZDfJ0OYwiw7P6JekTCn+Z7a1we9B3cnt3SEX+rCuIAGPNT
         kzTaleQyUFSK4Q0oC0hYad00P/9bnwsPI/iJHXPNsm61A6ZjAOyFstdQ7mrZgM90JZxl
         +PvNd/eFFYo8qhTFPgxSknHeZIXKzTKCRB1rjcCka2tfYN8VAIchVffNFYXTIYfo4CB0
         vOmQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=qgk+OBHhPcqPqnKUlXvrculd9WhqHslpKFlbg9W4nr4=;
        fh=6Mmisv3tqCGut7eq+7kGwxyD9Y7DsDlIu4cEZKG10yM=;
        b=UGCth5oeFnkDf7Wyv6eEf8MFzmloY+bBVDdNaqh2swGXA6MAtF+Hz23hPrR5tP7P/I
         dVR+KKwy3RCXfy8Pz4A5+F3RrvDcuNBf3+cZsE06od+DZceUaTs96isD1s7zfj3wrs24
         XkhkteOHJeyWAW75ARBARsuJLg/gUDbPZWxwSkigv2yE/7BqdORVqVuOx7PsOXP5a4gN
         C62QnxoFf9eg3HdWv4PiVR4E4XwDYd/lFMcL7ZEODTJomAOWt7Xp4leC/ZKKzHXqOCmh
         ZcGdN6rp19ZHCxT9rj7GpMDhfOlwIwtQQHUeVy0tPcl5G+DBTZffYE+SJuTsvczITb1o
         4qcQ==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796763320; x=1797368120; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=qgk+OBHhPcqPqnKUlXvrculd9WhqHslpKFlbg9W4nr4=;
        b=euftKRcFqBbvnk7nmJbtGHWwUIJjti1xoabfyQRzIvvZ9NTsOH/aCQ+99ky5XX08SB
         NtuRnb/f559Td9X6I+YkQmuQFV/2GnNseLrZcJtBG/WB3FBqf0kYCMWi2tQ935wZRwV2
         r+5AKit9mW5Q/iW4PhPQRJmi0OfOVKIrEi7z6n1l1Cerb52ns/9TFVT9eWhtDvhV/SZn
         au1IYLMD4jF32JUs6Chib/RaimkS6F/TXSaW+TwMFaXNVD38w7i7nOVDstIXUkiyELf8
         AxSRaT2T99x06RKjZyf2EwgYl/73SMiSpyDf6BIH8GifU3eCxInh+v8OSEQ0cQnVo0QZ
         bxIQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796763320; x=1797368120;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=qgk+OBHhPcqPqnKUlXvrculd9WhqHslpKFlbg9W4nr4=;
        b=qOjoo76/5X6w5ywxZJAzhglC25CNKpJWul1nAvq9aLyxGXZR3SStklaSR5bGffuAI6
         oM9YbasgkWSQJ2Ew8LCQVTEwPnocEDuQr39p6+eWd+MRMJCO+gNJn0gtvwRdi0tyZV4+
         LMqjDQd6bAarAjJZZvMO71xg6hXlf6t9dmwDuAqecVCkU7R/MvtnJ4YdQ5Gr3OzXT4TD
         hFb1sdcH217gOpC5gCJ0JPD1KgVTjr0NR7sJ9iCTMi53yrKL17vOmVoWTC2/Q8XFLJT1
         1PA2Ny6/7aMHHlAV8znadOPpaXckH+sGndiDgUgxnaje9rKSlVTlrd3xd1T0UDwJjCD6
         xzvw==
X-Gm-Message-State: AB4q+uGdOTSJFtfVhvAMoXaMsOzhOkFn2fes08w1/tGD4yFwbs8Zrwey
	MPlVWpL+SIvSmar3gc0CxZTrXEKbJNnE2EsuuAy6Y/n2iVlv2sdwyu3CXV+nJrtfamXVx9iVv2f
	4kLPuoiXRx16ahpvww4F3CuUl+Bahzc9AbhK8
X-Gm-Gg: AZFdTZeNfXhAV8Vu/wuTG4TLaLCQ9vXfzMcT3HDWfOpt2/d5k+m+vH5eByDi7ScOWBT
	2nqVw4glU50M3qNnzpPAF8bA5UK8hP8yv+RviS7XuCImJj1fPv84Hsfv0OpLRsle6CSm3VaV/NU
	JyU7aezuTUBcgX8/ikwclnlpkxk5pQzXg14RsvTgYUmisahcDXYmDcKtaw6pN6HUPuuf5zx0w2A
	JxTrDjoQ2e8Q73JaqlHSbbgX5OcFWChTWVA7G6xWddUIXyAGGz4PqHH7D2lCrN7nxLmpnAEGl6j
	V1HxO0xfZlWyG7JxmLnR0sD0bv4TYL4lXwQUaMRYNv9XOPJQMxfz9nGrFaJRyS5vM4BxCaCjAGy
	DX5Ud0Grly1xMv8le8yFPJwtqJerrUybawnRPEEiInRn5AzJaWEeEU7cokfQ8sKxITj6a92maZx
	jGqmyw2bOWfovH2SLlk6iwWu3n6ZvQEowARj2aFS9dLA0mfAHDb74MVIohPhPZCG6zCcYZvPtkV
	fE8pTk=
X-Received: by 2002:a05:690e:12c4:b0:67d:ea44:ef04 with SMTP id
 956f58d0204a3-6802db62cbcmr146406d50.94.1796763320190; Tue, 08 Dec 2026
 12:55:20 -0800 (PST)
X-Mailing-List: selinux@vger.kernel.org
List-Id: <selinux.vger.kernel.org>
List-Post: <mailto:selinux@vger.kernel.org>
List-Help: <mailto:selinux+help@vger.kernel.org>
List-Subscribe: <mailto:selinux+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:selinux+unsubscribe@vger.kernel.org>
List-Owner: <mailto:selinux+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261208192616.31055-1-stephen.smalley.work@gmail.com>
In-Reply-To: <20261208192616.31055-1-stephen.smalley.work@gmail.com>
From: Stephen Smalley <stephen.smalley.work@gmail.com>
Date: Tue, 8 Dec 2026 15:55:09 -0500
X-Gm-Features: Aa3M54o04q_-TlfGuUox9dHhS87OFxXGiXCH3h0TD9lis0DGHYh6I0C-qni7TTY
Message-ID: <CAEjxPJ5QPH_qXdHYZehyKB2EL2YW5p7zhhjiOR1z_44dGJx4tQ@mail.gmail.com>
Subject: Re: [PATCH 1/3] mcstrans: account only for categories handled by a
 modifier word
To: selinux@vger.kernel.org
Cc: plautrba@redhat.com, omosnacek@gmail.com, jason@perfinion.com, 
	jwcart2@gmail.com, cahu@suse.de, joe@nall.com
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Tue, Dec 8, 2026 at 2:26=E2=80=AFPM Stephen Smalley
<stephen.smalley.work@gmail.com> wrote:
>
> Reference: ANT-2026-4APNIGAN
> Signed-off-by: Stephen Smalley <stephen.smalley.work@gmail.com>

This series has been merged.
