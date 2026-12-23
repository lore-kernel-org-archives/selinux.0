Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.171
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798032227;
	b=bBtWNQttzf4QcpPY0RQHtD8T5pG1UCzsnm6P1yGnQ80EPcktrsVt3JxhZscI+m1adTO7
	 zXSePGLurIEjyk0BF3CZqMYp7ElPiRAulZYZ6T51FkFaonPwPTIjko6q9V1X007xDPjHx
	 xg3Uqssq2JX5NHZCfoeaMYjF1dHUzJW5y7ob/uEUSKjq1V+gpi9EFwPlFc6iMZYhojseN
	 larM+CCP3T04izPtFoWHnhqcwjOYtb8neCrIkstLNvMXUc9kMTjFQ6KBgZCaodBwdrG6P
	 kgsZZUXfQRx7m7mJ4hXAytG+sFAgmC0LsQqFcW/LyUEKmw2dOK6hzV9a+HYrb1VYAxg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798032227;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:MIME-Version:References:
	 In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type:Content-Transfer-Encoding;
	bh=UVKtpzRu75zGDA1b9vBNVt8TFkHt8xoXYZ5dEGd4rIs=;
	b=eNhs7BrUnSSNEm41Tk3tR2XcGOpdzH4eRfhM7yRTgtf0rcXYxoAl4/47rWOBenWLVNHj
	 MwzNHQRV11xW1c7n4chPpoJbtjSYQUgLFkey1UrszgJmnXFk77C2uLOvQIwMTDFW2TTAP
	 J+iYH/mcKUHg3S6ZyZ7mmCA9wKWhj1BW4uREIA+6cmKflpZFLc/r+5kxHlOv4TO7Etb1q
	 yNWMYqWqlFlKhzAzy/Qx+27UOIjT1B1XKdBpTdyqbR4Om8GB6WHCuFW9aylXniRp1TQNf
	 gO7LPRAbLmU98I7ldCgHDUbOq0xZaV5+ZI1TPsl8sXRACpbRLlPvbnbM23z+51Orpqw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="nGz/f1SD";
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.171
Received: from mail-yw1-f171.google.com (mail-yw1-f171.google.com [209.85.128.171])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 332AE606A31A
	for <selinux@vger.kernel.org>; Wed, 23 Dec 2026 13:23:46 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 332AE606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=nGz/f1SD
Received: by mail-yw1-f171.google.com with SMTP id 00721157ae682-8b7ccbd5fb2so17034167b3.2
        for <selinux@vger.kernel.org>; Wed, 23 Dec 2026 05:23:46 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798032226; cv=none;
        d=google.com; s=arc-20260327;
        b=hmncge5Ye2Q2VsYn6aVK1L0wrh1/MeOzUTleZ3DrC4t//4lVjHw/pL2T5AOX7eolPb
         TpzBo4i4pswLJtooSCYwCzgkEPqZSDaoJN4vHt1ciLn3leh5WCn3zAs2xdZKU8QEW6Y3
         4kNYG7FbQ+ZMkfbYKVgWOVqp6Rc4uRifE5F75DkXoSff1jOn2ao2zR1w9Uqa/4UgLX35
         o+xjgYp/8Y1k++nwzoeo1++BrThPspdC4ZIv1PnKb73Ry9ZGp+xnXqNuE2dxDdZ9Hk6n
         pE5lLrCwjiikLCymZgkSaW8LgIlBUg9iI0t/BfJIsFnLRWRCwzGdO4jfv7xHiKLqJNNS
         eZOA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=UVKtpzRu75zGDA1b9vBNVt8TFkHt8xoXYZ5dEGd4rIs=;
        fh=0cf2GLi1RrNryc5KHNxV5T2cDZ0QErl1IU6O0365bis=;
        b=FddA3/riIYm74J78L+OqtymPymhODNMXm4s1ymEM0IJ99SrEYVVqbyrfp8EzUbBlMH
         GcHjRy1GzP52S+N+bPOpbYBkRuCMn9ePnkR7+mJUeyJ5DlDqsy5UZj//KqvS4thjxGOK
         kMLxuAGQRAIErfXW9EBGmbKkBXnpLCo30hj80u+fZ1fIwGpYFsLPp8zzd74yKvRyZxlS
         Zk20Yo1m2ioNSLoLsXO2NlgfocCNNxXGPbinKytl6ds8n+46TEy4tLEBHkLj5qQz2uB4
         +UYxMBT9uveZsAPMxT7pUNS504yDZ0keSlIPjRuYCc2zarFm6+yj7/+RwMdzJNh8+/Cf
         BGWg==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798032226; x=1798637026; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=UVKtpzRu75zGDA1b9vBNVt8TFkHt8xoXYZ5dEGd4rIs=;
        b=nGz/f1SDOnJiWjGmyZ3e8qQKoTJssAsD4JivL+NRj8BeLCFwa5/WHOv2A2VqYAugVy
         NOlt5uMN+hbCME5XNsAHcbWmNfUO2Jf0D6FKKJBcvY+vhvcCgAbUXOE9YNZ747cSrLwR
         UhwN9oX8XwuNnET8gb2WR2btFyMyb5Ouf3563RTafLYEnb3S1U6S3odDT3kLY50gGjKk
         6fEKeUGoXht5LF474nvYBdY08T1VkwaS5V26M45PX4ZfjYrZ8SxdAEm/2y+GU4S6rnE2
         /JRqor/m0ey3+tSmL6em5RgUFH6NkvPCiqd2v1fdUbrJTFBkQ7soOMN1i3jvM9lyk/jS
         rfdQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798032226; x=1798637026;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=UVKtpzRu75zGDA1b9vBNVt8TFkHt8xoXYZ5dEGd4rIs=;
        b=lB/iUizcwnzPPudu85aZ8CUw3z7XcR/njkiGTXwauOj5tySkg0/TbFtygD3G28Y/su
         egku9uZHjUEbFwvfdXqEEZXw4rzWOuDhNLt3D3Qy6DassvzOQh9FlPr3h1z0y+6RFxoK
         FIvR0ZhxpgQdH28y2u+VuA+Y9UGVv9BugL+vHHN95ADXS1GEdeefqEjPtIF56JJ/NoPf
         2wCT2OMl2QxYy28bmke/hle5psRPbkf9eIKGSGM6y6oLtMTXKA1jtFMezdRG2KydVP4y
         7L6A2CmZVA2BarozvjkfOlLqS2p4KWTqMudUXoG/ReyZnOwTYhQIyM0EOsK/Z7h3SX84
         aioA==
X-Gm-Message-State: AB4q+uEjQ9G2kKKFH24PaqPZOlAUtTwNpj2dlsJ2XoFk1hgEWx+GxjGM
	kry7J+KELxhUurEIUqxwUBhjo+YKfdWHpveczm6DMK2Y/Qbn3J41lHq92qsStZUKQN/a6LQ6mds
	VdKuMeQebmv6ASwuD9ZuJSPGMUfbecNoVOroDj9M=
X-Gm-Gg: AZFdTZecrnd6NljitwGrmmQI+xZOw3CEe882ky3u8Bn3pSi46YdzqzeWkZPn7UDqyFk
	RGiNoAC8iyf2r8IBjqnUtRurMxuDfjp7NixYsmHm7k3vREEll73YKlsX8RUfA4Uso55rfb5uIZZ
	wr8OFoo+vn+koKkCkUhcUszvon4AEjnoDYuO2WjKM4MCbM0vjg7Gmy5oN3XayUzHx9kRyOOTZvv
	rtG8z96nTXOul9eJgn1XrPyMnb7ep4p+ee2zDysxgn92mDwb/HRT/iVVK8yn+JbVGkz1gJNM75s
	KlCY81UHb0S1Ver7O4uhSVbQAb5dxW/ISP1NCn2YSQhGfEVEwJC2eEltOgPQhCEXDw/JDr+Ioip
	+3FHKnabAgdLFm8rjAMBrgumOlW1W8x2xHuQGAlD38ozfFILdH5J0HKPP6YK5gyYT5xshkx4TVC
	yFCCjnQArdDFufASZi+uvH3NjLw+Px/8J8AZEUSQHkwy+6tKi5mhjnbMYqKG8GV1/9fnMOR/81D
	heVFun2
X-Received: by 2002:a05:690c:31a:b0:8b3:1390:fc1a with SMTP id
 00721157ae682-8b91909aa1amr18615727b3.2.1798032226117; Wed, 23 Dec 2026
 05:23:46 -0800 (PST)
X-Mailing-List: selinux@vger.kernel.org
List-Id: <selinux.vger.kernel.org>
List-Post: <mailto:selinux@vger.kernel.org>
List-Help: <mailto:selinux+help@vger.kernel.org>
List-Subscribe: <mailto:selinux+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:selinux+unsubscribe@vger.kernel.org>
List-Owner: <mailto:selinux+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261222191930.120121-1-david@hardeman.nu> <20261222191930.120121-2-david@hardeman.nu>
In-Reply-To: <20261222191930.120121-2-david@hardeman.nu>
From: Stephen Smalley <stephen.smalley.work@gmail.com>
Date: Wed, 23 Dec 2026 08:23:35 -0500
X-Gm-Features: Aa3M54oTVazjfpxDz4FIzhb7aGqzqJe8juE2cev_FlT-MZJoTCNQwrsAsPxbe-8
Message-ID: <CAEjxPJ7S5jQ1AeSPXoG8HHSc-SDZs=o1NTQftqSdNf0DaGbbdg@mail.gmail.com>
Subject: Re: [PATCH v3 1/3] libselinux: show progress percentage when
 relabeling a mount root
To: =?UTF-8?Q?David_H=C3=A4rdeman?= <david@hardeman.nu>
Cc: selinux@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Tue, Dec 22, 2026 at 2:19=E2=80=AFPM David H=C3=A4rdeman <david@hardeman=
.nu> wrote:
>
> selinux_restorecon() only shows a percentage with
> SELINUX_RESTORECON_PROGRESS for a mass relabel of "/"; otherwise it
> prints the number of files processed. fixfiles -M relabels each file
> system through a bind mount, so it never gets a percentage.
>
> When SELINUX_RESTORECON_XDEV is set and the walk starts at a directory
> which is the root of a mount, estimate the total from the number of used
> inodes of that file system, and print the final "100.0%" line as for a
> mass relabel. setfiles always sets SELINUX_RESTORECON_XDEV, restorecon
> does with -x. The mount root check uses STATX_ATTR_MOUNT_ROOT where
> available, so a bind mount onto the same file system is recognized too.
>
> It is only an estimate. It is too high if the mount is a subtree of the
> file system (e.g. a bind mount of a subdirectory) or if files are
> skipped, and the percentage then jumps to 100% at the end; it is too low
> if there are many hard links. File systems that do not report inode
> counts, such as btrfs, keep showing the number of files processed. Mass
> relabel handling, including the audit event, is unchanged.
>
> Signed-off-by: David H=C3=A4rdeman <david@hardeman.nu>

Reviewed-by: Stephen Smalley <stephen.smalley.work@gmail.com>
