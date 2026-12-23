Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.177
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798032275;
	b=OQMlaAneF5TlWtr33RafG5f6pxKsDtAiRLbJiQaA7f8qB7RULTWDnfsueQArn5mcIuvH
	 hVvM6LgHsura9gw6sTEfX9D6q01h/rLTZ76NpegE3spKcqJUPwBtoEJLxHNQZVsOIE2i2
	 XiRgYMsGz8G8iJoAWgu+YGnuoCDYLkfVoQ+HL+B3Msq+Q+KhMRKXzcczfiHyhHtf1H1qF
	 AwYIesq8tdylnNs3cA6lqUGRKL5kNLtjKOCIGHRFbE3dJv5vX6TXHb/0VnhpeFj7a6Kad
	 44d8C2Mh4RlP3Gg8wCK/XmGqqYg2H80DduffmDj9X1bIWlLvQZgVNVQblsEX2DQCtiw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798032275;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:MIME-Version:References:
	 In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type:Content-Transfer-Encoding;
	bh=Y8aMSmyQ19WHdupQIVQxHrJKFijkJ0z93X2ld0cxn48=;
	b=4THNBePecUyimksByRO9Abc6mUbbvAP/CdlaIxVRYgAj3YjKWWHTTsFzyOQ3YFrS/CBi
	 Sy5YfoR7P0f6dnvNgwgmcgw6z5ATjEbepojVMJ1kIehfk51BW/zCW/AmDC9aeAr4oD23k
	 5USoxqVHGZkcjolqOMiJfZ4JNr5K3gLhJUlWCEg8vapTZ9hAqhgFuC03JPM7PXEElLo36
	 mDwecbZOUF/Zgs1Z19ocvOmCTg+3BBmRRUfiF36Vl0D1P+IoUx8FhhHcde2S4Z617mNsj
	 XWFBLrAUSs+FlDwoeaJiDqHit5v7TNJYLkpHMzECub2ZnFa2xZs0NlSUK0jC1HkvmJw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=EOMvKN9W;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.177
Received: from mail-yw1-f177.google.com (mail-yw1-f177.google.com [209.85.128.177])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C9894606A333
	for <selinux@vger.kernel.org>; Wed, 23 Dec 2026 13:24:34 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C9894606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=EOMvKN9W
Received: by mail-yw1-f177.google.com with SMTP id 00721157ae682-8b8fcc245baso17353777b3.0
        for <selinux@vger.kernel.org>; Wed, 23 Dec 2026 05:24:34 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798032274; cv=none;
        d=google.com; s=arc-20260327;
        b=sb0bgtq0TSOAjsWVZFHcV7W7lFEaTISKlmf139dDqDMJU6v+BmYqfBt6vCWn9vr5JE
         C3rrvB8CB7EPvvJDezQnk5FF3ddiZm+s6eDB8V/8+pQty3A90aAxZhVk2REQdMsf/e4D
         dGgt3NtEsqiEgmdxw4k+egqDvNml/QjttLaK60CPVhwxtnwlioCIT/ql6bL1Zg4MiIAD
         uHaojmfIh5yUbZhyvSZWvupYRrZOFhDztTtpqSTTdw/FlaVW2ijdohxzJmWD3k6GLPsy
         rvh1Cy6SAh34uMmJHIs6+ZfWj3kclkeEP7xMpUq1/iPLZyJq6Ddn0VjD+fi4eXT+xv9G
         2aoQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=Y8aMSmyQ19WHdupQIVQxHrJKFijkJ0z93X2ld0cxn48=;
        fh=0cf2GLi1RrNryc5KHNxV5T2cDZ0QErl1IU6O0365bis=;
        b=ZwgOelD5smHkDkplSJe7FLez5RYtIy6IP6ZjPf4C/OR3/h6THa2L0tFE+sQKmAYu9o
         SU6QZfX1wMGmnok9Vsf4Ev1NDRprMwcTYCCyIb7h/Z8FCtd1bHwzEn6BqOZnLnHjnbZ7
         wB4phZxfUFRvJCzHjf2HTFoaAKPTVDvEIrYCjCw4Rv1OG8qguitLCJh8rzvTCLuq+XVA
         yhPtdaSbD6tBkUqZ3LozisWOBRu8lwwTHOwJNSWTMaTQE4Rp+ME5sIvbTZNH7B5o19+b
         OgrgVgvXDa/cRIUgCsunHoc+qZtUyL2MmPnMVnNILpE+NUDZnB0LIQ5okdr0Aa8tM2uV
         6Pyg==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798032274; x=1798637074; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=Y8aMSmyQ19WHdupQIVQxHrJKFijkJ0z93X2ld0cxn48=;
        b=EOMvKN9WvzgHd2PcSyadPubO7BTu/NFqso3Sr9omITbcAthXzTVS5Guhel3ActAv0F
         sNELaSiVHjJ1/TRb8HQ0ZD2+2fpXo7dorsgdzW2rJuCmiLfMaO8QnwIq4M3eiAYL8r57
         2cSv4+H0BNfo3FAowSd4Brc5Hn9aBPx9rsiTQIQwiDdWSnzZmu8Q2TLWKvO/UyMZFS4p
         H3psdoZzZz9hbioSkYfw6hoDKa6rdygVJEqqMwS4fub59ktA5zEadmEzdF0Q8lG75acq
         CLfFVaqPDQWSgI2wHy5v+KYD2JTmfCZhBQy3d9rv2fbwS8/M13w+B68cDrZ9ZgLpqQvR
         rD0g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798032274; x=1798637074;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Y8aMSmyQ19WHdupQIVQxHrJKFijkJ0z93X2ld0cxn48=;
        b=m07Our+qRWGO6SRIfEhdfj3Nu2cNfBes/STm8kq3sSnrzNudMu2GI5FA9YqqMoYSap
         UAZ/yW6Khdmg9W71C7Nfdz2Ep2GVOBYcL8HOKvSjbTZ78jETLu8GiyhbReBYxGhT7gtw
         a+SzirXFKU7gbZFSdyL0jg/iUGyfqVePDRJ5YgpMQgqw5eDfqmFle1PReX9nMM1J3MUt
         AoWOIBlbOkvIKVGHTkKaEo0zU6ZDEhuqSQsNMMcvzwXsWN3QSkBb30NPQMBhSb6Qsbl8
         0TmHeFDgKswEpCbE5wis3eaTWoqiOo2TLPiu2uukWcqkTzmK6hBFnQkHivpZSWppV8Lv
         Zd4A==
X-Gm-Message-State: AB4q+uFR1bgEg+wMFaskuImjcqzE1clsIjrb7TBqyZUtLRCtMsI8BIxj
	gZYlrxaRFwN8w6bg6VUilfCtUpQJwmiuQAnO8zxURwhm8uXiU4XLroGRqR2NTJLEuzSdh3/bPP+
	JVucCj++d9Volibxv9B6XHpRPNu67K3s=
X-Gm-Gg: AZFdTZdAs8FNUdp3jIp+e4ySa3vyrMrM7vHYH6+4xD8vd8bN4sLzN7qxH0r2E+JZYPv
	L2j439nBsEVcILvMzEWVc21NfvmhTuoluTujHKE6ncubo1JDpYvuw3MbagTzWYGBhfrcZcpXW6m
	T40K+RC1QjpIHcDKUx5QtTvLii/xX3C5KJJS5DacVNDgo7RrqZXKzEYQ+P8aRY8zxws50jRTOo1
	6MidxFyztABkeEHNarON3y112Hn21rb5oOpvAAk2vAmLhEAr0Ey9KFPv8NAMsPP7zSYEGVTJ8BJ
	eiFNI3BPRFjmdkVPibCm73rEs/rpacM7xZdGWAw2fnHHKMPd16fKVXHjAwgvysiU7+jwBmY6uW9
	uHYwXPfX/W7VkbdyCzewCuEE7zgLM7zeQPqsf4CENbOtF/YVyaNAfXwbKq14a3HspECFvPYD/Mn
	OdlbNZiqcbBxlrkNjPaoRcWNo5zFJOVopR5meC95XiG29qYQhdIfEOpZXPtfPbOuiFp15h8gkWU
	ucz63nqxoyUuh8OkCLMopApwnboaA==
X-Received: by 2002:a05:690c:7107:b0:8b1:7346:f1a2 with SMTP id
 00721157ae682-8b91925b059mr22334307b3.28.1798032273815; Wed, 23 Dec 2026
 05:24:33 -0800 (PST)
X-Mailing-List: selinux@vger.kernel.org
List-Id: <selinux.vger.kernel.org>
List-Post: <mailto:selinux@vger.kernel.org>
List-Help: <mailto:selinux+help@vger.kernel.org>
List-Subscribe: <mailto:selinux+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:selinux+unsubscribe@vger.kernel.org>
List-Owner: <mailto:selinux+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261222191930.120121-1-david@hardeman.nu> <20261222191930.120121-3-david@hardeman.nu>
In-Reply-To: <20261222191930.120121-3-david@hardeman.nu>
From: Stephen Smalley <stephen.smalley.work@gmail.com>
Date: Wed, 23 Dec 2026 08:24:23 -0500
X-Gm-Features: Aa3M54oPIWiHDeDYpOFJA8sfCgXZiIca2oV-yHdBpt7df0lQKnomS2Q2K0cjWe4
Message-ID: <CAEjxPJ5C0L99bN9KHJuMJnr_yu6j5hq0TefPg4qrYvC1TyJFBg@mail.gmail.com>
Subject: Re: [PATCH v3 2/3] fixfiles: show which file system is being
 relabeled with -M
To: =?UTF-8?Q?David_H=C3=A4rdeman?= <david@hardeman.nu>
Cc: selinux@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Tue, Dec 22, 2026 at 2:19=E2=80=AFPM David H=C3=A4rdeman <david@hardeman=
.nu> wrote:
>
> With -M, fixfiles relabels each file system in turn through a bind
> mount, and setfiles -p shows the progress of the current one only. Print
> the mount point and its position before each file system when there is
> more than one, e.g. "Relabeling /home (2/3)", in the same form as the
> existing "Relabeling <mount points>" line.
>
> Signed-off-by: David H=C3=A4rdeman <david@hardeman.nu>

Reviewed-by: Stephen Smalley <stephen.smalley.work@gmail.com>
