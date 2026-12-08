Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.52
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796763363;
	b=F93R+ftxw0kyOT0+CKZ7SE9VDWZnJ/GoStXCgOKl/V+lGBOHoW9pcsRKU5Q47/BRF2Ik
	 /qJqCTkv6LIvEFmOXElkJT2EWtpx/dY0c7/9ndH3Su2vGXO/1jDEiqhB7UwW9DzEGylqe
	 /KFJsezSGYbeY/LZ/kPfC4JWam7yq5pJEU4ZIUgrjvB+SDvM2WIxb8Gdnvk7reH0PdZuK
	 Y41xVRJQwiU69DJqtM5ry9+V6Fm2TdI3LeumvYdpQXD72zaOTtFGlkTng81SNfgCK44h1
	 jI7KKGK3Tw3/hzj2tTIFsB6pjrBzezL/bClE51dFmiM0ExPnvMx98LYPMz6NW/1S2YA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796763363;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:MIME-Version:References:
	 In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type:Content-Transfer-Encoding;
	bh=V7cP5rjzOYBZMklLxjGiG8hZtXxdsqhrdF9dkz8tmlQ=;
	b=rl8oCFrCUrTrW0FB+C8zW+1zDrPD2TNr1qMBAl2G5gOe07EpAkIv+RtCJKCy8P++Q68z
	 7yK2DlK4rlH9k7aic4ep54Ah6u7pzW2ZMR+j7U3dFR/mGcYwevI5oBkeEyx230YRHwfbA
	 6Vb2YU0z4vTwD14F7DiLS9qrc1lZdlA2PtvL5KheFF6sNEgjnOyw/15kTVkvd96pI9k73
	 x2UwWgAP/qNV3axDOC2D/KH4yFjU2NiBtVD5MGiy3yScT0rgR2DN7IXfgQI0ofiYgHCja
	 MkJVx48uLe0wWDGVGWlRz/vNspuYq3pL4IOOAvePZqfU1FQxfK00hjcn+sIwk3ZJ9gQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=M8ocZHrQ;
	arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.52
Received: from mail-yx1-f52.google.com (mail-yx1-f52.google.com [74.125.224.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2F1C6606A6B9
	for <selinux@vger.kernel.org>; Tue,  8 Dec 2026 20:56:03 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2F1C6606A6B9
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=M8ocZHrQ
Received: by mail-yx1-f52.google.com with SMTP id 956f58d0204a3-677d35fd1d2so302800d50.1
        for <selinux@vger.kernel.org>; Tue, 08 Dec 2026 12:56:02 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796763362; cv=none;
        d=google.com; s=arc-20260327;
        b=F0tVxwldmUEf3/18Los7lcJ7HamjBRSzUXJ9mVEJoRxdcuuZHwkIYQ2o9KFWi7lKY2
         BAnP9losVaj5/CpRuAl38f6p8UZno6PLVp+xsDMjPhEU2rc7r4cWghdABta7zPlMn2A+
         7OlYMSQLnnwygMUC/enU30b/nPsL1YAvG8atYNcwCpisre47YIRDQULFywaS4kz1BPep
         o1DKTd+foB8+aDcRbhXnELaNHpGCvI5sFmkatXiyK9mR56Da/vzF6qm9yH1X87nejD/e
         Q48dBT7vjjIaKf0r+LrncNCMHOOAHgTSH4EUq1XCWeYG+3xK3epxatHBR8gGBB3IVCva
         nCwQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=V7cP5rjzOYBZMklLxjGiG8hZtXxdsqhrdF9dkz8tmlQ=;
        fh=m742izxfU+gfuLZs7npES3SvQPnGwY3v+XXCGi1awJE=;
        b=NmHywbpCoM3zdD9F3thzOmnhqrB1Lcz/G6M27WdzxsAchyqJGFEFIB5fHouIzhxiG+
         hDTZI9RT8NE4+JlE5RkCkQ4fQ5MHDvA/Ga8VWlzWFtQi1NscdkRAiDLzRT1U5PcFk8pJ
         UGTCLXGea1Kn7vtgE+/mdeAdcD8/KSVDSIPxdmGikd+7qEIS9FkJ2z04JsrIlyQAIOtg
         OYRWd4KTKa1Ksl0kB9zh8AedKgPHOkF3Sl6JwuZJu1bh0YiGjl+7RnMiFM04rwfcaran
         SN1eXugKMfglwIOgB58t0BGlyAhyr9XF+vHNN5AXUf0LjxbnTB1CvZieob2oX9YQPKOA
         gb9g==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796763362; x=1797368162; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=V7cP5rjzOYBZMklLxjGiG8hZtXxdsqhrdF9dkz8tmlQ=;
        b=M8ocZHrQXovzjYZQaHm4o/ZsR/59YLj/G99Sb0my6G6EpA1sldutQ4mwth7V/z3cw/
         6nmPgIfuT8TJBpeqf0/AsNkbJ5rQzcmkk4nQgiUi/eRs+8p/LBwNswgrCS35euZkWzKC
         4VkEkDRxsmMgz69eV6/tK+wonZcTkrn1iD8vHw9D9SYHE67QiDE+Wk4xnE5sAj/3kGQJ
         bRscD/bI7kzorF7J1u3HB2MnrhaF0E7gE7KYC0d5fmdUesqpzM/rZUlnLvxaqKEJ45SH
         l+MFKDJudBCxtOr+GcoqvPNM//CwUmOKZ1DnxMa/vvuUpml9opnbPJoKxL++qtm6Q//r
         IeIg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796763362; x=1797368162;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=V7cP5rjzOYBZMklLxjGiG8hZtXxdsqhrdF9dkz8tmlQ=;
        b=xa0aOOfAm0W1VLKqm/WNOI87dbxBiujM4SlOIuYKvPiP9bZtTYJvO5qklW6jc7clsh
         TfkMRjdnwkVEOz3jPVV5cotbSVHN/VYrQZzF7kXf7oqAWtXjx1HaJdOLApF3AV83Lbvt
         BB+Tqk1TcbClrM2RMzpwRU3YbpqDWKA7H7nbZqpj49TehzWrcNvWxgLYfW23hCklLSY/
         hbd/XsVVdKXx1FaDqHv8+9mP317bptTKLVve6KNfS90pRkzzDs0tB1vGD5uJZMZKtRzK
         nA+cVuGg8aE6XXPTpKHRKnYzpU/Nw+Bo9VXX6l6Nt78iNNcxxWzqPNg39r8vuN9nww6o
         Qp7g==
X-Gm-Message-State: AB4q+uGdmQ7PIBtQKw1SIThO0lQaYsQPuDulVbMEwnEHPcyWhfs0UpzG
	JSvf+UZdNEdAPzcnujB9XdJhNHybogEHaq30IbzMPKHBrQOftfzf1SJRF2kJ1p1tdqAVOEXEZzh
	HOgDmEjmNtJUeOSBBKFY2JxWhmo2p4ihzdX0k
X-Gm-Gg: AZFdTZc/VmlS/zS+p4auZLCf71WoNasIhDgCGxeK0+j+7ljVkD9LT6pcmUzJzFlKA8x
	suWH1JAYE/NT4kgERg9EuJmySJSPdoFTDW/csolzFaiJQiwWvdN/59OdgrtzXygANiSV6W6HBja
	rHB3ngNeSpA/XWiGkbVFXCc+navs9JWfNusI9VpJYJysjRmWnD1vVy08TXGKX+wPDKC0FmF5EY0
	Avm1nfPXYzX5k3AJOsRlVQH7BptwpDDdNiB/x70/F8+Y7OBBKEfhCssahgV0o28AAaoOXRcFQpy
	ZbIakLkgBajzt8icb0I6BnfQlnB76iVkUOoM5Iz+17P/u4QdrC+akJhcfRGWTLWHx2nYf3KL9Wx
	cXhq1thl/2Uf1W0QpUIs9GffH+pApCr5BJ0JDv9E6EsUmtcI/dSm3OGL6vVzYs0y3ZG6C0y4Sk1
	lpo2aNjZMSipji6EE2Zp6cFp2kWQ4dC3WiHZ40py44LjpVC8/wZDfY9rQwpw==
X-Received: by 2002:a05:690e:bc2:b0:67c:6b98:766 with SMTP id
 956f58d0204a3-6802db03213mr107784d50.85.1796763362230; Tue, 08 Dec 2026
 12:56:02 -0800 (PST)
X-Mailing-List: selinux@vger.kernel.org
List-Id: <selinux.vger.kernel.org>
List-Post: <mailto:selinux@vger.kernel.org>
List-Help: <mailto:selinux+help@vger.kernel.org>
List-Subscribe: <mailto:selinux+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:selinux+unsubscribe@vger.kernel.org>
List-Owner: <mailto:selinux+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261208192740.31121-1-stephen.smalley.work@gmail.com>
In-Reply-To: <20261208192740.31121-1-stephen.smalley.work@gmail.com>
From: Stephen Smalley <stephen.smalley.work@gmail.com>
Date: Tue, 8 Dec 2026 15:55:50 -0500
X-Gm-Features: Aa3M54oCOdBDg2l4aZ8MTVqqRawTd8v32cQcm_0GSzJf_xd_02Q7II8Oc70jsNk
Message-ID: <CAEjxPJ7QGbp1M0yBk=4xV5cS-hsJuZ4GM-SQE96Qc-rmhC3pYA@mail.gmail.com>
Subject: Re: [PATCH 1/2] sepolgen: test BADTCLASS where a second BADSCON test stood
To: selinux@vger.kernel.org
Cc: plautrba@redhat.com, omosnacek@gmail.com, jason@perfinion.com, 
	jwcart2@gmail.com, cahu@suse.de
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Tue, Dec 8, 2026 at 2:27=E2=80=AFPM Stephen Smalley
<stephen.smalley.work@gmail.com> wrote:
>
> Reject unknown object classes when analyzing audit records.
>
> Reference: ANT-2026-HY4J7JPS
> Signed-off-by: Stephen Smalley <stephen.smalley.work@gmail.com>

This series has been merged.
