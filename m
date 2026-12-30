Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.173
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798590416;
	b=WoJVROp5QI4PqGb3oFgGmH2GN8/L42CZWAcHgYXxiMFrKibRUpqX4C+XP1mTZAaIuIZo
	 OHi7sKVFPv0q1qcE3li2/jMrGy3ZRpqcu42XO5nuOw9SyIsem9NH0rreqwEfcuUD/47nB
	 WXkvYdEUpcSQNxSiH319UHA9t02JRWcep1YNBPDU5SEhQuqBZ2DdRISZZUGL1cTwL7UlD
	 fikZVhf1SyeU+AvE9xPOGn0Mxid+0PkB1NnmRyOItToOKUxqnIH8I+LgbtxTSCjhTP9d1
	 dK34QIQZyo1ALN7DW+xknjhJCCET28bMw75fZQb01Ah27q4BxkrhPI5lkAs7S7URBzg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798590416;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:MIME-Version:References:
	 In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type:Content-Transfer-Encoding;
	bh=TqiCCtkCYgL4dh6H8XljHEwQEvBk9MHQvtJU7mYICRc=;
	b=T3FrFLUIYyEkL/o71QX86n0m2dnRXaHl9U+FExI3mm6gMvh/dCD96ZyOTChvgfdBlKir
	 uCoeyoSzfZRg7uQjWwEx+m+vuQ0dUOItSU9v11ucopFvXRbdzjtwrGfMg23/P66b7uCzO
	 63s1owG64EZp8nA97jJyWU5rVJ17bhxdU5jQK3mjlSsEtH4gE7budQMWaNz/5r3IF71qj
	 TbynufcNrUyvUXK9ROB9Fky+cLCpbQcfgvPpJ/p5arGxxLHE5onjb1wfpV0rvrp4duzE9
	 VK4/OV5OuoTqTboda7UROgvpG3KOcagPyKfQHIOrU+kb2iyDDAy2JONRxiaJ7sZH/Dw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=bDsMBuy9;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.173
Received: from mail-yw1-f173.google.com (mail-yw1-f173.google.com [209.85.128.173])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 114D0606A31F
	for <selinux@vger.kernel.org>; Wed, 30 Dec 2026 00:26:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 114D0606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=bDsMBuy9
Received: by mail-yw1-f173.google.com with SMTP id 00721157ae682-8b8ed09eaa3so54830597b3.0
        for <selinux@vger.kernel.org>; Tue, 29 Dec 2026 16:26:55 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798590415; cv=none;
        d=google.com; s=arc-20260327;
        b=aXsbmP1s1htsvJdMWcVH0yE3rns45nd4wkCIcRuPpRI9rVJoltDpPNDTDywFEkaRMq
         0F8P21YZ3c0o8BqfCEdoitDSB54n6aF79Ql8QnvRuXeZbVIN2iX+Sa2U87wNK5krGQ2v
         QzGvY4skhbwo5PRLDQ4ZAdejXDH32fWwNyHcifglS2m+NkCOHjeApbZ6XS2L0/wjRVG0
         5Q0GUr7mguyV0oXWqVLnJE4A5c4vtwCSAsjQ1wQlJKCHqV5HnPUv7dIv43H+4Tqn72Se
         4nDfyz5y9IwrxfojZzURS2Igwh5oSMxLIm5J+G55aWHiJBt93Sldp1Sat38Hs1ejq7SF
         wq7Q==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=TqiCCtkCYgL4dh6H8XljHEwQEvBk9MHQvtJU7mYICRc=;
        fh=y56n1FKGsPTj1mLwiux8/jxuAeOQkutEZZUb79puFns=;
        b=G3iS8VLjG2aisSzmY4PNio8DHXK+tDY7JQNFZoXRLD857w2EiAUTwibXgbaWBUSPAN
         asA3//W//7sXpDPO6IwfmzPhIg+yQsuy1nmliAhARw0opLa0F+DmfyO8WoNwOHS2b6vQ
         /H7wF2Xqwnd68xrgkjjlqdZ/b9JO0Rz4OvaAICTpbDJozOQeP2r4jtZnVXBzVx8vQy3f
         4i7TyskPdZoNkhdvr+mxwooPpVOb2hyO69h8cwVWeLy1oZPInHOT/88NhRFOL1HTrumJ
         h1QT9BLPTRYJoIHS8G/CIu7gONZ4xWqyC82YpBCjhuTTti+uwfJwfDwCnUARq6k6tT5J
         Q5Lw==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798590415; x=1799195215; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=TqiCCtkCYgL4dh6H8XljHEwQEvBk9MHQvtJU7mYICRc=;
        b=bDsMBuy9vWvIJqFlyAzRiNhJlFZ47/pqFM0LrhJjHOS6JgZi+sWghAkmrZQxGGOKZC
         hn6scwayUWQGe15ausiDlZ00wPyNLtHzLil5EAWAPAjyLXrBoSkzIHMYyc3F/yDFp2TQ
         zyvCKKClvvwAMT3EqTVdRvYYcEjHYByPeVGYgOBZNQdvy301fzR3iBHm+sVCD/jhisOF
         OoLYo5B2vr3NNnu4UTj3tlG0V74HPMgEbzsl2gzlgKoV9kFzHd7taJWC8CRCTq6hrsmC
         r7MMLLjsgvDShWs7QCreiyUGJ3b5Y7QN/H9zqUTxZ3omfYfw7PyRtq6D7iJc1adL0Hxp
         qq9Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798590415; x=1799195215;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=TqiCCtkCYgL4dh6H8XljHEwQEvBk9MHQvtJU7mYICRc=;
        b=Q02O7UdkYLRqjoe1hZu4Jw3qlbS2oU6uL68m5aVKqXihIEHX0oTcD3KFOOUJBjh6mb
         sUp076/U9rey3h4BwYFFOC/xVdB3DgWqVDHtWr3F4RU4qB1wXvdJLZMu6tluYjT29o+k
         I7Isn9GJfCHklA0w7A4t4pCL5qpzUKbkGkV9it9Hal9aouU41JWH8/rEeN4gDAXatwSx
         GDSDreBgEbX7yuBx4mmubpCUSfGejGCRWv9D28piMNaYaIU3BsUjrtWiQfPBgGSOU4eE
         wmRLuLemJs11e8by/BlEVxiQEcCDjTKI837p2+62UEE4IDuBA0U2TB1Cp3EWjn5cqoVr
         griw==
X-Gm-Message-State: AB4q+uFCDKEg7EECtaMsDQsafD/nO+gye+Jcn7x4jH8NoGI2stMqGr+4
	jZbkHsSuF7K8miZrvnlmG6hZxoHsVn21Tq2iSXhli7NhnJQVyQu5EwRnweG6qie019cVTX9OTHY
	frHYsvmDa+K2Kwa4q/kZoV3Etj3TqjMY=
X-Gm-Gg: AZFdTZe7v89xwXuEeiPp+9lUT9GnkWEJSvCvEY/5cpr/iRh82+4K8B9z4fO3N8NBfBj
	WfG618qACCt5JckhSrKZcwhhgRof2MFDXbB6Fc9TLlg0549u72N6v60ED3nuZUxFc2HY+AVsnBG
	x17esUVZWoSzg3DmJjfce+UJ3Kq0gCZO/tM2w1cvCIAeqOx4sf1+t0L/76s2Prax/QQcdwr9s+k
	fVGV2oNX1/AdzJGA9yqW6hOgLY5hn/ICK5ro4PWKj5znGEJOS4kwVj5aQXoJVdehi8RR5ca3y1d
	z+2vnUzhJiLG0cboC67Xril37SRlvsyMBB7cwwMH0ybDSHjl7NRlT0s1vNcI1vMZJy+LkRyUufl
	hj1waAqwHHrSuE9IJQ1W7iL3oH6ZV3Uq2RQBWZlXr7Y7OLCFD/T9FidAjFGciY1ITRpiy1gGVlg
	XOZRUKQnvoZvdsbKPOUDZcUM/dio6NzkssbOAxzGySjifSpUquzL/3plWjcBn2x45feSycNLTJ8
	0x7vbYNBw==
X-Received: by 2002:a05:690c:f05:b0:8b9:55c1:534c with SMTP id
 00721157ae682-8b955c1627amr33680737b3.1.1798590415000; Tue, 29 Dec 2026
 16:26:55 -0800 (PST)
X-Mailing-List: selinux@vger.kernel.org
List-Id: <selinux.vger.kernel.org>
List-Post: <mailto:selinux@vger.kernel.org>
List-Help: <mailto:selinux+help@vger.kernel.org>
List-Subscribe: <mailto:selinux+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:selinux+unsubscribe@vger.kernel.org>
List-Owner: <mailto:selinux+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <010101a2a363e495-c1807d65-d5cb-4364-bf4d-e4614b2b4c93-000000@us-west-2.amazonses.com>
 <010101a2a363e888-0f0df229-4eee-487a-a613-f122a27e84f9-000000@us-west-2.amazonses.com>
 <010101a2a3da2217-19d3f4bf-93c6-4a0a-81db-741d56072690-000000@us-west-2.amazonses.com>
 <CAEjxPJ5N43DBp=6hZhSGLYixLsyKeja8++PuEkYoW9Fs7cY9ag@mail.gmail.com>
In-Reply-To: <CAEjxPJ5N43DBp=6hZhSGLYixLsyKeja8++PuEkYoW9Fs7cY9ag@mail.gmail.com>
From: Stephen Smalley <stephen.smalley.work@gmail.com>
Date: Tue, 29 Dec 2026 19:26:43 -0500
X-Gm-Features: Aa3M54oeQeNjF8YdTdoR9O1czceGujYZVLhIyM6ODgkwbnGuiw5g5R1-1zZL_dE
Message-ID: <CAEjxPJ4ZMMaUyioQTxS12cqh1VhC70x3rMh8D8Z91e=oUbk=3w@mail.gmail.com>
Subject: Re: [RFC PATCH userspace v3 1/2] libsemanage: relabel the destination
 after a successful copy
To: Simon Fairweather <simon@lime-technology.com>
Cc: selinux@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Wed, Dec 23, 2026 at 1:08=E2=80=AFPM Stephen Smalley
<stephen.smalley.work@gmail.com> wrote:
>
> On Wed, Dec 23, 2026 at 12:01=E2=80=AFPM Simon Fairweather
> <simon@lime-technology.com> wrote:
> >
> > A failed write, sync or close leaves the old file at the destination.
> > Relabel only after the temporary file has replaced it. This preserves
> > the old inode metadata on failure, including when a caller has linked
> > that inode for rollback.
> >
> > Reviewed-by: Stephen Smalley <stephen.smalley.work@gmail.com>
> > Signed-off-by: Simon Fairweather <simon@lime-technology.com>
>
> Thanks, this one is good to go; I can merge it now or wait until you
> have a new version of patch 2/2; your call.

This patch was merged and included in the 3.12.2 release.

For 2/2, main has changed since you sent it. These commits fix the same
bug with a different design, and 2/2 no longer applies on top of them:

  aa12739d libsemanage: put the installed files back when a commit fails
  678eb49d libsemanage: do not leave a policy of a higher version to be
           loaded
  2cac1428 libsemanage: fail the commit if a file to install cannot be
           looked at

They also hard-link the installed files and keep a record that the next
transaction uses. The record identifies the stores by commit number
rather than by device and inode, so the next transaction can move the
previous store back itself, and it can do so without a policy reload.

I compared the two by killing a commit before each rename, link and unlink
of the store and the installed files, and then starting a transaction in
a new process. With main the next transaction always began, with the store
and the files matching. With v3 it was refused from the first store rename
until the commit was finished or the old store was back in place. If the
policy could not be loaded, or a store rename failed with EXDEV and the
commit was then rolled back, it was still refused after the rollback. So I
would rather keep what is on main than rebase 2/2.

There is one thing that your version does and main does not: it syncs the
directories. On main only the files and the record are synced, so after a
power cut the order of the renames and unlinks on disk is not guaranteed,
in particular if /etc and /var are on different file systems. For example,
if the removal of the previous store is on disk but the removal of the
record is not, the next transaction is refused. If you would like to send
a patch against main that adds these syncs, I would be glad to take it.
