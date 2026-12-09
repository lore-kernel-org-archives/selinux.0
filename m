Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.53
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796840804;
	b=br7bADnhfN2NHUmpf9y0WQtQqATerD5HjEdF8A8ucuj+FN2pCCPQGKKEZ7jfKNG0QSVv
	 GsuzbBsvl4GwcOemQzFrYPiWIzDAUEVjbGF92A92V7s+tc/81HWLnaS6tSIE2lwkkwPAz
	 ULHkVQCKLVp0HZ/gC5poOUGW8vE8vI1Zr/4O0xZ8oyLwoRnm4jira7HfvJa4gHfMSkX8c
	 HSSMHh6xFwrp07Qw8ghs+KKoxhg0ircusC9REoHh/dkfvCGzfxlAp+BojmubPVeIUVv0U
	 HxWyz1+szSSCJ71TGhmfZ9F1FY1XTZTQQWR4o0AbF0VSvnaPAXEDMsCuTp72xfmejEQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796840804;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:MIME-Version:References:
	 In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type:Content-Transfer-Encoding;
	bh=ZnNrO1vSY4U0TJq7FDH3GQyDsbJqtpYzVy+w735gIlU=;
	b=2XxsigSSBB+QFAW75OrYrMHAQlLM278qUyrAhXKYPp8wEaJbhEVyDTaXkRrpKFBW6kNm
	 RbHJ1clU4corfHlFcZq6QF4HDcSWU6dEfLyRldV2NnCNbdSYkqpvPjmg/9IR+Asv/FexE
	 x1O9/ZGVpZjq+mzgYdZ3ScrOhO9A1wxkGXDCx5XjCwc3MUJGUlqfU425FoSkq6xVDFXea
	 nNsDd2xqBdGauvqcob9ZbrdXL3bBUjZGbvanLGabdlLZTB1NaJgqffK41vgImWdUW/jH2
	 IEr0r0rX1KAJjjMkOS02tcFnEn81u+VKujBKy6LKMedZ3lfighx12v3YARrf0vypXeg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=IJ3iG6vc;
	arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.53
Received: from mail-yx1-f53.google.com (mail-yx1-f53.google.com [74.125.224.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 24387606A334
	for <selinux@vger.kernel.org>; Wed,  9 Dec 2026 18:26:44 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 24387606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=IJ3iG6vc
Received: by mail-yx1-f53.google.com with SMTP id 956f58d0204a3-67da7d18f2fso224426d50.0
        for <selinux@vger.kernel.org>; Wed, 09 Dec 2026 10:26:43 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796840803; cv=none;
        d=google.com; s=arc-20260327;
        b=DVYi4xcg/MThMxu5BJDjUL6hulc8hiLyVRA5Om5Yy0ei+aufLQUTlOHtaEppKtXWMS
         hzWaLg3aGoiC1ktijQMCgABn7jtVtJyQJ+cS2tfdUDLjKbmdzWETdyaWqYMZ4oNXmyfH
         /Ohd2yMudnWFrMYNGTXKFlgGh8Wq//5cQPYTUhQSi2XwlZChhhvncR9O8c0c0TY/cOu3
         V5WJM5LoyFO+lLsXjLAZITPtHJu2BL/+K1LcIya7DIfTNgRW8aWYOSac6bXFf6cfs205
         XUEUbLsbyvnX/rzEIvXRJwKBS6ZDwFimAM8jqyIsDNTnCzNmDCn1r5CGdBwJiFEgYi51
         uqnQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=ZnNrO1vSY4U0TJq7FDH3GQyDsbJqtpYzVy+w735gIlU=;
        fh=m742izxfU+gfuLZs7npES3SvQPnGwY3v+XXCGi1awJE=;
        b=CQF7pQiG7+lONrXW9H5sa2Y4/4bU9zUKYDDnjs4vCI1v4q74ue1Oh8NoDcF1HSk1pI
         gDEjxc00xq979EbhmMcwyZd/s+LtviDFKpu4EYZU8U/oVbNegOwjkEaj23Sv/oSUuwTV
         U65Q+Xrizv9ZmRfbh5Pg0UrqpZP/def6fB6PPkWqLxcVyuJLWP5VLyE7TXp/54pHLx/H
         hpYdbe3tMKkk1qP7Noe06OyzPNRfsKC8jAvtMc5/YapWdxvBBXx7fMccw7DMuokkqAfg
         CtS2AUxNtPKmUQ+z0OVjykGNRX4B5MNlpZgJ+HVyoME9bdc/3OHhqP/IkFMIJKY4ipaW
         JSCQ==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796840803; x=1797445603; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=ZnNrO1vSY4U0TJq7FDH3GQyDsbJqtpYzVy+w735gIlU=;
        b=IJ3iG6vcvfkpXm5gJhYJDN41166jvHsfNNP0x2rCZRb8Ki5m/W7NVvY+9aWCdHMyEH
         amQ7bJqWetxHyzucMa3gK8/YiLdbOlzGPP0j2os061Kk7ROw/1zelvNwzDHQapP835nK
         0VR25nEYgEOh4jp+MxTs3aunmGSWF3FoOfeczMGayhU9DCOuWEV4CZ/6sKrQ4udT9N7o
         wnrvmlXuxTAIhlExrF4GGyamwAFSVSu6PygAI/e90LwFsx0R7sQvOvvm1+sCCBhIooHc
         UXFNkml1PP0xRzEuRqSk9CcfyAKrgenzRrAUDYdO9PZarnqiizhCyOVCXQy4EqFhNF0P
         fNTg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796840803; x=1797445603;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=ZnNrO1vSY4U0TJq7FDH3GQyDsbJqtpYzVy+w735gIlU=;
        b=oG07D61w6GCRQ7zOD/Sz2gHDBnAqqcHj5Wm+RFSBSt8PuW9779pM+1rHB8RjEC0KR1
         Q+W+UbfmHCEZzk2wm1exJJgTkkxWw5+K1wOpikB+nl03XArRdMbk+fiuBmg+aYa/ywGw
         I6iWUHgNgen8yAd9lZMKbcs3fvJiHefrK8NRZAEJkd8wK7hPNsRwCeltSSBIhbuyvIVN
         +1kP4WUlBuzaaoACE9pKJCyNNZqFof+DFCldOF1QVcoylxeugUM5cQz2LFI1U907hUS0
         4Z5kE5ivaaX38n4Ggn+Iyk161MDXQjfLeWgsB61q/HVA5G5QYCiPLpjYLbqz4KcW42c5
         mISQ==
X-Gm-Message-State: APuU4Z8dung4/WGz9kQDE86/pGf0mIpbP1wkv1CYtUI5NM2Z9Rg5iOvM
	hQgBsvDjqW65GgKGmm2P133qmWn+YPJ1iS/gLJypSOEKjov7XIaOR9/I26VAm22cl4bDA+5hsy2
	VECaryQJtAfmU+1jvPj52eurTMpUGS06w/xvX
X-Gm-Gg: AZFdTZcSUAdj9JOvCyJzka3QFG92g0WOuud86wmlKh4heWy7Qilz5dkezorIXUKQkkl
	UAHHQiiQgMdzYfT11Pf5eS0d3/wvkZF4hyvrSZOhVH9WtdpCh8bsHN+Qk994aNsl4Zqw3E1bPcZ
	For1RfqNbs47CGmkhCDzaA+loPqdjqyjqXlIE2YtLhiis1Mau5l9lNQOqvyv3D/QLHghN5FbxUV
	Tg0HzT5wajh3tr33H+FcaBh3fmnKD6uCvKxqG1tSLu7TFTMbq0lJpXEzcdHW+1bznZNrUppTkWP
	/MHHUWCKtUh0iW9K01wNvlFWZP5gki96gmiSXHSQI4BwF0RATx9YS8CpCWdNQDquV1CzvkI8eeM
	hoZYfvtr4gNiTdkqLwO8CJ34XPEJfPIphm/4JbKxhU9HaJT+9m4v1m5rA933Okrk5kbobhu24Yw
	Y6cDUPY0afQMAyAnjP42ODC11BZQ9NwKV7zm2qppLhif6SjKcKKzOfHVOA/g==
X-Received: by 2002:a05:690e:4005:b0:67e:ccf1:74b6 with SMTP id
 956f58d0204a3-6803cc6866bmr160539d50.35.1796840803219; Wed, 09 Dec 2026
 10:26:43 -0800 (PST)
X-Mailing-List: selinux@vger.kernel.org
List-Id: <selinux.vger.kernel.org>
List-Post: <mailto:selinux@vger.kernel.org>
List-Help: <mailto:selinux+help@vger.kernel.org>
List-Subscribe: <mailto:selinux+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:selinux+unsubscribe@vger.kernel.org>
List-Owner: <mailto:selinux+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261209152850.17653-1-stephen.smalley.work@gmail.com>
In-Reply-To: <20261209152850.17653-1-stephen.smalley.work@gmail.com>
From: Stephen Smalley <stephen.smalley.work@gmail.com>
Date: Wed, 9 Dec 2026 13:26:32 -0500
X-Gm-Features: Aa3M54pcRDRcuytH04CFyKpRc2dGxWscPnXvQhp-0hwKeUWD5UynxWHKLPQh00M
Message-ID: <CAEjxPJ4FrDjMhxKazYA8Da30AaZFEZvrirrPrAtw44zisSGZNQ@mail.gmail.com>
Subject: Re: [PATCH v2 01/11] restorecond: rescan the watch list on
 IN_Q_OVERFLOW in watch(), and make watch_list_add() watch a directory before
 scanning it
To: selinux@vger.kernel.org
Cc: plautrba@redhat.com, omosnacek@gmail.com, jason@perfinion.com, 
	jwcart2@gmail.com, cahu@suse.de
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Wed, Dec 9, 2026 at 10:29=E2=80=AFAM Stephen Smalley
<stephen.smalley.work@gmail.com> wrote:
>
> Reference: ANT-2026-HGLTPOD7
> Signed-off-by: Stephen Smalley <stephen.smalley.work@gmail.com>

This series is merged.
