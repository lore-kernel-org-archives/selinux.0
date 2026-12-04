Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.52
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796408759;
	b=VGQxfry+vCP1XMsouKndLScc7327Rjj5oUPPmPwcSLCrxAPldQ3j7FPTcSI0YZiTpTm7
	 uijLq9lDbBQScoLpnD2q9zdMK7ABpFhcegccPmmKcGjif+DnU6fLE+e8Zi/4FTXgkdGkR
	 qGvDOW7Sea0/7Hl/zrRHbwkie+hT8x8m94DmwL9ZGdw62bsn3D1dVhilX5GXdOgx2UnNe
	 ZHFv4ZuVlDiYoPbWLnSnjgqFckGbNyTcmzqqjjki2ssAV2K4E6/Fk9QAKWJm0doNxL2rE
	 7Qljh4YFkENfkT4oh3ePVsdabqhok32084+/XlHLPkUhVS5431pHYYVYesaxrVcm7BA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796408759;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:MIME-Version:References:
	 In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type:Content-Transfer-Encoding;
	bh=Fx/kFguoGNvyC7O0dyvNwKRQxz04o4dGOenAjhy7WXs=;
	b=zfVdsRmFrOCgFtqptycqpwOTWiso9UDmR7Fxk3hhqp/7uXJO26o8+gct57klS5GEFIKb
	 B5Pjc8jLIwjK74mqBca4gvXf4AZtYj0J2QIBlNv/miiRZygaWkVBUOhkNhSwn63plBmwz
	 n/J2XflCtJG38FYapHgfA5Fm5UQPs+bwDl5NkWnZ4I9UEeAsGe9/gCmuWAL0m+GZ5pI12
	 8vEthBx7F7BCVwB7YzMbZmfZBUl0UuXnna69V6XmXo2I0PlfUNdE8bJcpUMvgnNevkcJT
	 yFG6LD/LofH2n2VHXzkWFdZ1gWzWHWZi0Ihb4uD9euj8r9qgMU2YMNo/Aq7azcsk0Kg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=bb3ksHaR;
	arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.52
Received: from mail-yx1-f52.google.com (mail-yx1-f52.google.com [74.125.224.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EDF93606A330
	for <selinux@vger.kernel.org>; Fri,  4 Dec 2026 18:25:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EDF93606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=bb3ksHaR
Received: by mail-yx1-f52.google.com with SMTP id 956f58d0204a3-67bee1f693bso893651d50.1
        for <selinux@vger.kernel.org>; Fri, 04 Dec 2026 10:25:58 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796408758; cv=none;
        d=google.com; s=arc-20260327;
        b=j/rNsT96MkOH1nDJf6SezIqEvM2Sq43woTTfAwaG6+tSDMRv6iN3HQ61RrVe+1bYr9
         MUmd4tSMZWvQUvZx/9mcQwOl/nUyzXblWFeXV4iAWQ0ZfVhiYDBSmn7DeAAT52lyv4Xz
         R9ToTpK8XFLKp9HNTqYBex9VT3ULjo2pgNWWAtgLuTgHIuBFEg4iQCbJiVScKWl/FyZw
         vTv8LCLkJ1LOA2de/1TxbF+J4/lzZvy0uADkcio7DgecEAa+9oeZIg2QCWIrKGH002sE
         tkuZ3VBe6UkYiN7TSKP9x3VdQl/rYQzDZAyecHa+ruwcglRyqGVt+slPTJMDHywPfWCj
         wBAg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=Fx/kFguoGNvyC7O0dyvNwKRQxz04o4dGOenAjhy7WXs=;
        fh=ld79FUC8ZpuLrVgCu5hr/HRc7KesE5UCLwUpwDwdBUg=;
        b=ccQwEhpXYxl4uzGrJUKwgrSBVDpCnQ1Nz1viyaOsBrlvKz06pbptUglVBQ1PiRuWuk
         A0IxelxMiXCX5u6AFM7BmUTfmRFwjOPodR3OxeCcqtOKo9WK+XDv31QzNT9FBqCbZIUX
         CTrAzYwoATjCs8xFLxBYgEYG8aD0keI9GcnbPtby5ktT+uLHO20Wp62EYq1F1DXstjlD
         w8UkxSTjq/ziJAq8ONM7jXNH0TcB822N+lIF1M4AhKvyH90bdcW5AYXDqgOmIPAAq5gT
         YUKEm2Q1ZD4vg1lp+VdOtWvfOEOXio4KfPXd8qMF+G0tZARII0IA9ke3w9ZJjK5SXXAS
         F2xQ==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796408758; x=1797013558; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=Fx/kFguoGNvyC7O0dyvNwKRQxz04o4dGOenAjhy7WXs=;
        b=bb3ksHaRxvCE6eyS027jzcfsxvDHHexXZ79Nhemso6EgRSWX/arJGbDPDf6fRksWSV
         d6nyaN7rps06WXYEUkC40ghqrGewyeNvPj/0AM1WHHu3S3TM0vwUOJxkKAO6rij1dL3j
         HlwHyyU7MHqwP0V3s2e+oAI9k7Xr4uH51v2bB8uL1hc7rO51vSvyt8WRMo9pPlqHiR62
         kgKu92fq8Lec4WyCBP0VZW34dGnLjGRVVKQTcyl40a/a+8FXgZfgIN+5NMVGpgOgszGR
         55DNWM+GWU6Tgk/9OvFqDSm1GH/2n7DT5sTpLo3HJEWDq+8d1le3Ag+7ygRJP4AGvF0q
         tJ1Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796408758; x=1797013558;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Fx/kFguoGNvyC7O0dyvNwKRQxz04o4dGOenAjhy7WXs=;
        b=NhUlPX9HW6SqhVBjnSZWqZOFPqpsInH5EBK0jYxrrb1SZVrouqu7lwsnqRzTdKn/fc
         mYdfVZVUXVKk+K1wyHgGI8BsDqREvBRzHbzmKlbSkm5AU/1FYKJlOObGS1hSOIQQdZyB
         2iDtxCTegWqv95juq42/QKniXdGeihGedmRezg+NdddTo5gnPxnVwd3ocF5Cyz/EJI+8
         XYckQX8vuNiM0J6KLri8y+8dVT2PW87QmDAXQn+yffkBBhf4HvgQXcX57tSNQgFv0Ogw
         cDAW2PD8t4uGFIel5U0D+q7so/XNZV8/4Rmmoxo98/VwWjpM3Axiy2GUsoCHuEjOEpRK
         xj2g==
X-Gm-Message-State: AB4q+uFsXtEUa+e+39gOdHNmkW3Ptf6K9xTjg3dtQRxdAlrPtR1+r0Yu
	Kziv8SqRl1RayUH8XEgwLVFUh7ffm3cfnuaQpQRmhuptLGV2RtuyfcQ6kK2TqQp6Mf8HR8UmKCL
	/K9z9CG9FJm1oPI8PWFv/GUiX1kq5i3xeWEG0
X-Gm-Gg: AZFdTZeWCkEGXQ/RxLeLBW6BnGp4N2PMW6ykjZL6gTwvLc6TaXi6MmvzcL2o8b5y0jI
	3KpnZpQp5mahGHnBdDemMl0oukcSWgTf1osat9DVi83+kbexldO0ZccWyvKlKTU1O/7piAdOLcQ
	L///sfGbnddAowAM1HkKHDeBfnryLPmhJ7dIynGRV46EwImyGca1A6SdXXB2/EMr+MMVhhKtjaN
	6T5EjrUbpS7M/o2dRaTyaWCiufKX4cG5LRScQ/F/cLu8OxbrDRSfvMDC7DXmBdJrhlk8tErsBXe
	el4W9tCxjyHttwdizwtzURVJDEmn1CPwYmOta6yxwZvvud5PMh5K6z/5eelYGxqvlJcKKsieDcm
	QgfDAZ83cGyPGt6n8jgoceZUhpynBEzwSa0Vnd0oOEwajTKMv8fR/omDUCv9j+2nGTtpSZvZNGW
	XxWJqh4zykHfuV935/LqAWZ91st4Yo31mw1PfE17kGzirVCpavwXSWWQxPtQ==
X-Received: by 2002:a05:690e:b8a:b0:679:cc49:55cb with SMTP id
 956f58d0204a3-67f72482055mr1508877d50.99.1796408757863; Fri, 04 Dec 2026
 10:25:57 -0800 (PST)
X-Mailing-List: selinux@vger.kernel.org
List-Id: <selinux.vger.kernel.org>
List-Post: <mailto:selinux@vger.kernel.org>
List-Help: <mailto:selinux+help@vger.kernel.org>
List-Subscribe: <mailto:selinux+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:selinux+unsubscribe@vger.kernel.org>
List-Owner: <mailto:selinux+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <DNC591KC2LXD.29NDLC15TCZKL@cepl.eu>
In-Reply-To: <DNC591KC2LXD.29NDLC15TCZKL@cepl.eu>
From: Stephen Smalley <stephen.smalley.work@gmail.com>
Date: Fri, 4 Dec 2026 13:25:46 -0500
X-Gm-Features: Aa3M54ruYwxADEtRZSGQNE4vc95SEbHOWqGMRMlrmovU9x7u8KgMiF1opj-yfnk
Message-ID: <CAEjxPJ7+C6Bz4mMno0fVk86VC2464go_-gvhR9V87owfk5begw@mail.gmail.com>
Subject: Re: alternative to audit2* and semanage without Python?
To: =?UTF-8?Q?Mat=C4=9Bj_Cepl?= <mcepl@cepl.eu>
Cc: selinux@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Fri, Dec 4, 2026 at 1:08=E2=80=AFPM Mat=C4=9Bj Cepl <mcepl@cepl.eu> wrot=
e:
>
> Hi,
>
> does anybody know about an alternative to user space SELinux
> utilities which wouldn't require Python?
>
> I am using a minimal host distribution (based on openSUSE
> MicroOS) using distrobox and Flatpak containers everywher, and
> I would like to eliminate Python from the host system. fwupd
> (where fortunately Python utilities are used only for management
> of firmware uploads and they are not required for end users) and
> SELinux utilities are the only ones which pull in Python for me.
>
> Alternatively, I can ask a friendly LLM near me to rewrite
> those utilities in Go, but that would be only the last hopeless
> attempt.
>
> Any thoughts?

On a production system with a static policy (e.g. any policy
customization done off-line and then pushed to the system already
fully compiled/configured), I'm not sure you need any of the selinux
python utilities. You can pull the logs to another system for running
audit2allow and then push back the regenerated policy, and similarly
for anything you might want to do via semanage. And most of the logic
for semanage lives in libsemanage which is C code, so just rewriting
the semanage python to go shouldn't be too large a lift if you truly
need it on the end system.
