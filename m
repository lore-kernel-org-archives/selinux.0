Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.178
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797280957;
	b=xd8qP0mMSxxFFw/jslAxCqPU+vcCslmhaEIimG2TvfxHF6ARLXTWhrDLeVOsFxiVfWWD
	 mxTfE0UppcdLyuGYJa7XUDRRdrSd0USh9+DDRqeS/Bt9y5h+QCon6zIVy0XB2lHqJVNcv
	 FSoHya3Z538RV0E1n37NmvEnNISTe3NRrbwXXtmLmz2TDlpi2fJzAUTpRNJ98vxkOHI/S
	 wzx+ESsLAg2U53EdFq2DzZ99j2hYEXA6JbZzdhE5BytjLpl58Gz5Aequo5dAD3m76PyJM
	 M5unBQYMJJqgajCwIoWY1DRDRw2JLdsngCIPNbzd5SfhOh52Vjn2ys6Wf/GMYqmX+zA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797280957;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:MIME-Version:References:
	 In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type:Content-Transfer-Encoding;
	bh=i8Hp+8B3oK9dWVsrt/Sz77dESdPvdBThg0w35kG/TEU=;
	b=t6d4/eTXkDa9Zv6InzAIRqxxARZckSk0XSOAL4j00ZssOo6UhLKtrpSrTI/HPVfCSiUN
	 f2f75lUxSPsMdWXbMM1Vh0kWbbcQ1xcORNYrUucyarRRAMGk64zcKZv1EGIF0xU1V1TtO
	 nZivuiospPIwrnu6uYg28935m8Bh8WrreaEOA5MDa46/AiuCSe+vV7w1sMVSPHa/cMtSj
	 AkYuDaOipTzhl4Pi5jJckKg/b157Wu4G3EGr+/MzerxK4OFD8RFDjtB/Ep9CmZnEUgRKT
	 MTc13AyWvy75NzU5TlB3BbJSwWpcugo6NBrYIzy3/EMPmOYbmw5mFcnHNyvqjslqtFw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=PERXCOzF;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.178
Received: from mail-yw1-f178.google.com (mail-yw1-f178.google.com [209.85.128.178])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CD89B606A31D
	for <selinux@vger.kernel.org>; Mon, 14 Dec 2026 20:42:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CD89B606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=PERXCOzF
Received: by mail-yw1-f178.google.com with SMTP id 00721157ae682-8b595601695so87387b3.3
        for <selinux@vger.kernel.org>; Mon, 14 Dec 2026 12:42:36 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797280956; cv=none;
        d=google.com; s=arc-20260327;
        b=SD2JZm5Nx3l+F9+/ZYXmlsEp+odJwF15itNPwWDAPZApSaU7FXb1JuTf72ynZBUbHe
         oRpsyYF2DIwE4DMw8fikqWJ0aF0ECVq7nt0vB6mbeTrq4QQb9AilfSND3U4pgZXVDZ/s
         6v56acnJCrbsvsVugHgW1Jg9zymc+BGwYn+HRl6TuY36BBtWnFhxMS0Udl8JEV/cHd1e
         g7fXfHyhgOsVcUOpi/+S5lfmZx8Z3FvuJMPBIKQwNMRz+g9CoiVSn82sJEb/EvLtBhpe
         rpOay78Rmok1FMQW9pZLovjIdwTAFxldq73AH5T0utCwYCzRHR1BXsGq8IYpclkWcE2/
         dDAQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=i8Hp+8B3oK9dWVsrt/Sz77dESdPvdBThg0w35kG/TEU=;
        fh=BszdgkZjMgwmyY4h0WGUR/y/DgLsg4KSM8NxxdpgErE=;
        b=SClytCuoE72kpw9+JlslLLFeG2IcP8HDoyAfWTdhuCHWZUuEX8PtZ0LMxabQHObpaq
         s8hy7k1R1oSY4TheCEq9V0jxPP4ulf5P9ox6aZjR7p3wG13vNdO60qSjOQQdRaxSa4mU
         2lXJmkOc0recP93gm9yCyvhb79OJKNaSPCSmTM5qwpKYL/7wDMeUUdD63ACu2gAwsXYQ
         8tnEbV9IiYPeMX1I8aGbucwI/AeNDhvIB0o+UXP2d6Rtpi52piYPJch4dFkNCmv50zU4
         aZ6qT6T0BQkdnjHMkiGxUod88PA5R4TNlEK4KjhKt7ovU7zjT51kAKW/Rq8VhW/puAQ+
         lA3g==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797280956; x=1797885756; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=i8Hp+8B3oK9dWVsrt/Sz77dESdPvdBThg0w35kG/TEU=;
        b=PERXCOzFyELUK0liuShT186TlmjfPw5KpMrgqZEl6ZFsxT64kELj29aRQgRfmJGnsy
         X0B+7X5tbPZnIVvRgSxTCLjJaxq2qsR6c3P5vybJXlQZ/W8Guay21P6gCpazT74hrg0o
         8fj29cE6ULxhct7iD6dvUiHMLxOmZY/6Ujga5N+8z4W+efbT5VvwaegN6l3m4LYbWlkh
         9X0X0i4I1pMkrFDthNdJe8vj7GowFZNa/dLJsuDH/ZfoDSVJnpmmdp1wF/mYF7WgtIUH
         Zim+uYESlM/K888cBZ9jUZkugJv5kteQ3x4kN0NlGg1T1Oj/0Y5kElCtMW0CQPAXMf1O
         stsg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797280956; x=1797885756;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=i8Hp+8B3oK9dWVsrt/Sz77dESdPvdBThg0w35kG/TEU=;
        b=Xl8Ix1XrMG8UP0pXP51XRQH3SHhzzWqZG5rK/Bxi3kr2V89m+QSl1MFVUTPst2O4PQ
         cBfXwPFfX5IooXEevbsGgIk+49DwNsF3kA6L+FbqfVaUyPFW9nqoHmXCJf/Qkl4XaGvc
         RLrr3SZdz1eZqLUtlWxV+rq6P3N3TMFljH7X4UhxUy2+Xu25rX7v0rddW+/Sq3v8irzl
         HX1uUpbA29cLJrSYNif27uTeCVyCxtGDvDHvieO8eWhSWOO2iZ5MdlSo+MdRvDPPz2Fc
         dKen0eVcSWn82k30p/KH8o7iTzPf7dg/e5vUjFivCxRojCPEe/MZ+V1q6Qo2QT0bzNQ3
         Xbzw==
X-Gm-Message-State: AB4q+uEw3LSSULrVG1wOdFuMwCnztMyDGxoCG9SxZSoqj+eMDGewFyPo
	DD8ag5eQewEdQpbNJE3EK2jav6L46LARNqH2+IKnlKv8nWbTK8SP1yB3kqU7lwlPaZeOnCnTXw1
	XYloQeNVanZbYKKPalf3yfbRbcMcyv0Q=
X-Gm-Gg: AZFdTZe5pm/+M7XWOOGRfAv8NjrYdxXLN+m8xXXfgqXgOse1EsLzb1Fz/TjMyL1Bm5G
	j2y1Nwi7zKDZskul0QNyxSPGJklM/Sk5dBRuNYZeSaZL2g0jbQ6n5NpWY7GVutYJ4AU75EC5tRg
	jCjmVJaqZA+qgIOHyIRCdlvLU9t90HLAJ0wmu1sALrYY2C3sQKbFJZbU1jit8yC72EyEnjK54uC
	gs3X+IOLeL2y7nwrLxJHMIkEGALrwDIR90L9HbJUP7HSsBOy78LjaAsknRczkX4lj9kvFWOlpsd
	Gl9Frc3ho6O/VOBn9UaJDfhJrPpy3g95bikY7NwFDEAOj6oHO1VLtXQ+DuRPq8yt+8GAuwG8YKN
	Ghc7K/XJFVrVSE4dw4V0TABLTzs8gWvGTvl6RPoil7AbPxDTtmgCSHd3DiPk6y6IS1eCKsJowpZ
	nwtQLTDmrh0A5hXAnf02BgXwYtdLRytboNpPZvrcnf5xsOJrz4xdNfX0JSpaJBem0xpk7w9GGpf
	LeaY1VG
X-Received: by 2002:a05:690c:39d:b0:8b7:71ac:d634 with SMTP id
 00721157ae682-8b7775d56f1mr30906487b3.38.1797280955703; Mon, 14 Dec 2026
 12:42:35 -0800 (PST)
X-Mailing-List: selinux@vger.kernel.org
List-Id: <selinux.vger.kernel.org>
List-Post: <mailto:selinux@vger.kernel.org>
List-Help: <mailto:selinux+help@vger.kernel.org>
List-Subscribe: <mailto:selinux+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:selinux+unsubscribe@vger.kernel.org>
List-Owner: <mailto:selinux+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261211212714.1174-1-bsloane_git@owlcyberdefense.com> <20261211212714.1174-6-bsloane_git@owlcyberdefense.com>
In-Reply-To: <20261211212714.1174-6-bsloane_git@owlcyberdefense.com>
From: Stephen Smalley <stephen.smalley.work@gmail.com>
Date: Mon, 14 Dec 2026 15:42:24 -0500
X-Gm-Features: Aa3M54rz3_tVbtknJQUTXezIn68IkxU4Eksk41mF2WP_vdXE2MhqdtHGNvOd330
Message-ID: <CAEjxPJ5NrqLBFd5S3jOjfPGE9zY_+TPCUbiK18A0GfrT1BFi6w@mail.gmail.com>
Subject: Re: [PATCH userspace 5/5] mcstrans: Support relative includes.
To: bsloane_git@owlcyberdefense.com
Cc: selinux@vger.kernel.org, Brandon Sloane <bsloane@owlcyberdefense.com>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Fri, Dec 11, 2026 at 4:27=E2=80=AFPM <bsloane_git@owlcyberdefense.com> w=
rote:
>
> From: Brandon Sloane <bsloane@owlcyberdefense.com>
>
> When parsing an setrans config file, we now update our working directory
> to match the location of the config file. As a result, we are able to
> handle relative includes as being relative to the location of the file
> specifying them.

There are a few problems with this approach:
1. Changing the working directory with chdir() affects the whole
process; a simpler approach would be to join the Include argument if
it doesn't start with '/' to dirname(state->filename) before calling
glob().
2. This approach doesn't work with the fallback configuration roots
(/etc falling back to /usr/lib, as documented in mcstransd.8). Joining
the Include path to the dirname as above would also fix this
situation.
 3. This changes how existing configurations behave. Relative includes
used to be resolved against the process' working directory.
setrans.conf.5 should describe the new rule. Either all the example
configurations should be converted or none of them.

Other nits:
- Make sure you always check return values; chdir(),
get_current_dir_name(), and strdup() can all fail.
- Use /* */ comments rather than //.
- Typo "activly".
