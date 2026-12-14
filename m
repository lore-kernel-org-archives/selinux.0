Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.180
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797274223;
	b=ad1BhRcOLt/KppZkSgSuj+9dcbz6DjBmzLy4Xwz/+DaZj7j9VDSYFhpRep9rTfxxMYu+
	 IaSuMhPL1eCOyEuLFnGQMCj/+JBcTcSSbq2XeDbQB3PWigQmjR5g3DTiBs2+50iq6GLLX
	 IhpzW9mwOHz+73bbyX4u2VipJo+cEclvRIywqr3H5Cr6SI36j73vJMzDpqMrWt/SnxtSW
	 macnM42ziQSh9pV1++ysKpspU24l4zG41HSsw0Gkxd59NhQo6lRlzsWvD+0od9rFf1S8Z
	 LXHhOfI3QBSW8Ll+z/5psNHD2xiUXixNCwwsvSS+6/gHjYIfd9kTnIl/TikNYQtJ8HA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797274223;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:MIME-Version:References:
	 In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type:Content-Transfer-Encoding;
	bh=XpKn73q4eGjcW87c1Sl7hS9JWr/l/nbsyUFQ7I7Xq+E=;
	b=QqUEBUTgNfdlt44n2zoOLRG68u7ANoEdSixgjWfHRCYTmawL7wDhEUxs4ZvkL3RBBZrK
	 JnHH1JclhhSIHy8xsnLSiYJ6VwVEU7n+EHwwbYr4cVcujK2G+cx1SQ/1bnZPVsn45ZcUX
	 kJNpLx0FsKpvM3d02jgdBxvDSodmIYB9hrzxk9Bup5SUKEtktkPne0eJfqXctvh0rShFu
	 RJ9a9X8BIovq0c4+dWAeGHYSxsJo2JaTHbNAiAsvmA3qCauTpnga+fuJXIFd9MnF188SQ
	 oXvr+D+Rtxv/NvAUCb2nzDnGRVtM0wdzupYCmZaSxjVA45qflposG5NEAmBxxtdkTCA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=PX01RxJs;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.180
Received: from mail-yw1-f180.google.com (mail-yw1-f180.google.com [209.85.128.180])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4D23D606A31D
	for <selinux@vger.kernel.org>; Mon, 14 Dec 2026 18:50:23 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4D23D606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=PX01RxJs
Received: by mail-yw1-f180.google.com with SMTP id 00721157ae682-8b4fb5d96b3so4913547b3.1
        for <selinux@vger.kernel.org>; Mon, 14 Dec 2026 10:50:23 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797274222; cv=none;
        d=google.com; s=arc-20260327;
        b=DMB4uzNnS/+iIbZaX4DNOfaypJ1+6u5BArm/QhTy/CsdClxoW7dyyy7qDZIdeu7JGv
         feQeY24erInMkBQZCmO/vQkchY/JqGlMTfG/7lrVxeyHJ/4L+hphc1RbPYz04iBnKn3j
         YNJwDhuCiuf8efBRWEpmBtJs9w5ul2vPxGt7K/DEzy89LZg936AqkzW9SSGpYikOBOpI
         +eNUZPgjFPuMHSPDgDVL1xtcQrKgEbbJER1xWdiqGceb4PFd1pYV17lOh0rhDZPVqVHP
         OAQ8nWvrETS/aIRcPU/1EdTGNLi1S8l69x8jfQBM6lhIEEd6aoSHY9vJcSWYktkPK6ta
         NmwA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=XpKn73q4eGjcW87c1Sl7hS9JWr/l/nbsyUFQ7I7Xq+E=;
        fh=RcyhkT9k9VItRxb93ZSRgx2TNVx4TSNFo9BUEOXiros=;
        b=oK0ZlyexvGRG96i714hIjBgOnrda4GBEjzOF9ewUpBR6g+vwpfmmfRHnOdLINn9x8Y
         ogNLAWo0Hy6HEO4ufShqnLz+XmGQMqrDTxDi8jxdjzuRqaV4DJsMpna9OoGlbZ1IZNCP
         JCsio7I/9ccR8xxww0CdkBWI7W9VPJca6xALBPipC5GOfTIZB9uOcN69KeZxj+gMEOU/
         Y6tq11pet1xAw+dsPeFzUEULOeJnrOacHYZrJDf/3AjrCLL1I3BKYC0FSuISGAQgVt64
         WJexLEMZ2PktgA2MSqSq51dXDLAv41YPEN5jbUTsVzL6VH6KGuNRykbiDGA41lXyFKQB
         4jxw==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797274222; x=1797879022; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=XpKn73q4eGjcW87c1Sl7hS9JWr/l/nbsyUFQ7I7Xq+E=;
        b=PX01RxJsP62LfuxGJ2IKs6cd19eHEB3ymLOnkg9fOLp8Qrd+7aeoXGW/uKC1156xae
         18cv1OOph4kRzpwCQ818nmvcEq2TenlRnNesBJmKJ6xKWWzdMW5N7Ipq3VosTvkSDvmu
         LXZ7qWMcu9Wjb7ly08OAXqh/NZb87F9jTzt8OatC9B/GeAwV/dFqMErJNReeAoOf2vD3
         XHSLrTtM5P37l9tuPE0fQXXcczBPmvPK2C/0k7/T3RksFXEmMKwjag5fOXUNa4ZuSD1W
         WoE3RIvl7z/VruRpdy+/2/XMHENDgJ3h/VXLKURgMt2JeBVJVacHFs9Zq17HMFA9UTu4
         awZg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797274222; x=1797879022;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=XpKn73q4eGjcW87c1Sl7hS9JWr/l/nbsyUFQ7I7Xq+E=;
        b=zwYnjKOqtdFpNQGrMj3/hKJJ7o3R93jAjhx0Lta91vfzoQme23WRSyFoqp+9rAX6mt
         S2WGxhy6/VkOay2+DpaGKjbnLc83aLxEyPP0DnL54nKUe8RHSLCEmORySZdlJjqbof9r
         IgIoTSrFLnQjrUUIPkNE0QdYah6KTIL5cRfipNyAptMfzCDeBxY3rVaF3+NXk7xoSA2C
         P4zEv6BPTtYODmIcfid0/b1XUZ256aFkuvD3Ru7qauxjIeXZGslCDt+Y9FvAi0WjTLz1
         tTJGuq5or9sMMDVmnWBG96O3/nryaaltaq0kvgVRJ+e1HXbapOzdEpajiihc4BhayNog
         EAVA==
X-Gm-Message-State: AB4q+uE8f8m/2od7rlmTA7KkoyRNrT5CcRiMsvlE15Cvt7t4Lx8ij2B2
	mTDnWKl7u6t/gfLvSE+J7n8rnyNf+Fxv0zNClC9vt4Jn9elgf91lsWpAZWelJw98G6WkhOV9awi
	iXs4TbbBImJWdkx0W70tQMFUjICbm2/k=
X-Gm-Gg: AZFdTZfkDBHz2uAZPq7nUo1UWZmwvrzfQHLVRFbMSDliye0Guvw5S5tn5TavvwLPSt2
	uXr4a+ilwxtoZyvPw5L+vZRs8usE/dzsPoc4BmKGQ2ct1BcDBCwp/ZlcOXVF3WnDrjDa8KUyVT3
	L/JZXQkz5hZ2zcLlYCS89lITIcg8O1zBB4ilZaKITP1QZna6HOrhzonk7SxLNv0Av/6tW65NM0Y
	LARcc209PL+5PQBFvoB3NJDPSB2mvu5mjUf2RacO6tNpVvyDEBwrCRGWDPvrqCoPoUiswiIh8so
	0UwQYuCPbiDyKJUqc+0lbnMrkG5MFJS9GBcU7BrwyIm4HyJafNMvyrK94IVhI7s432/nc8brn6r
	xRzxlSB+kM7jRJii+917vb3fmKkUfLqitJ0PAlAh+Ztq9ZHDoavvyHR0r6cP2isrVb+Dtk/IqTf
	DXvER5VzlhAzZ6JJO2glK5UvKNKuioFlyXyZ7iD5rH5b1nJu0ZXXDlPpf4BU8XDn6/RMJ9mzuaS
	CvakTEl
X-Received: by 2002:a05:690c:61c1:b0:8b5:2a0:606e with SMTP id
 00721157ae682-8b7a0c1fc31mr3919997b3.18.1797274222227; Mon, 14 Dec 2026
 10:50:22 -0800 (PST)
X-Mailing-List: selinux@vger.kernel.org
List-Id: <selinux.vger.kernel.org>
List-Post: <mailto:selinux@vger.kernel.org>
List-Help: <mailto:selinux+help@vger.kernel.org>
List-Subscribe: <mailto:selinux+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:selinux+unsubscribe@vger.kernel.org>
List-Owner: <mailto:selinux+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <179726285080.1837000.12684059796609858380@gmail.com> <CAEjxPJ6AcY0Vvxp444v2GOT1OG9TVj4cYtmu5RTaA0xsKVZcdQ@mail.gmail.com>
In-Reply-To: <CAEjxPJ6AcY0Vvxp444v2GOT1OG9TVj4cYtmu5RTaA0xsKVZcdQ@mail.gmail.com>
From: Stephen Smalley <stephen.smalley.work@gmail.com>
Date: Mon, 14 Dec 2026 13:50:11 -0500
X-Gm-Features: Aa3M54oXvnYj56nXi1L96ONF-PooX-6nrzyJgRgBbPrwv5ANyw3srvFErsWUFQA
Message-ID: <CAEjxPJ7F58Cy53O3WZQW+qx4V=6FfLeAKuUxLjwXR=b5K2tVrw@mail.gmail.com>
Subject: Re: [PATCH] libselinux: wrap calloc in test-descendant-oom for GCC 16
To: Viktor Pashaiev <w.paszajew@gmail.com>
Cc: selinux@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Mon, Dec 14, 2026 at 12:50=E2=80=AFPM Stephen Smalley
<stephen.smalley.work@gmail.com> wrote:
>
> On Mon, Dec 14, 2026 at 10:42=E2=80=AFAM Viktor Pashaiev <w.paszajew@gmai=
l.com> wrote:
> >
> > GCC 16 (-O2) optimizes malloc() + compound literal init in
> > all_node_specs() (src/label_file.c) into a calloc() call.
> > test-descendant-oom only wraps malloc, so calls stays 0 and
> > assert(allocations >=3D first) fails.
> >
> > Wrap calloc as well and move assert(!outstanding) after free(stored),
> > since stored is allocated via calloc after the hash failure and is now
> > tracked.
> >
> > Signed-off-by: Viktor Pashaiev <w.paszajew@gmail.com>
>
> Acked-by: Stephen Smalley <stephen.smalley.work@gmail.com>

This is merged.
