Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.172
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797434179;
	b=SLqgDgnwZkMDlKHGBpXu06bYtdgB/s9W6mjP8QJ7ev8268f3W9itQjSOs8dQ/W4DbRK+
	 SOzOOwWEeZRfr/34BwY1A/T3aHcAAYlUpfgOpajFryvKFa+BrVETNLQX8Ggk+WuPt0C4U
	 PBkco4yBLiEG3rAz8xzmWuBZFV1KB/RS8oJ5dYMX811mUavW6o8PYzPOFbSkz0EtIQzsL
	 OzK5qctO/YZaLezOOrl/FY2FWFWmNOlJ+YyYZNNQUuLnPSEV/JevFCIZcWqsaLYlU2Lst
	 rz0SgRUWvNafDIOjtLcozEQqLQwo/rRH1k+IAS+IJcai58pAUlf54oIAW7weR6VsHsw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797434179;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:MIME-Version:References:
	 In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type:Content-Transfer-Encoding;
	bh=IIv6XW5k9MVZpfmUZX98JrgyvFErE7B0hakyEbeft3w=;
	b=4I5d+GcmVnqI0UG5g92mha09UpISH2303Em3XUO/1PdQX2w1eYxMaPzvJIohVgAzjA31
	 tthasoQ4qpZeQTjla6PRq++OH0oTPB8PHZKrzRfCSD7u0et26VX6ad4fy6pnXJ/W69LdR
	 cyi8c9BVJGOWKs0tRXLCkUYh8XdW5qJ2QbIv3eCIVnaKBVZTmX02TrIzI8Eru1SwE/ds2
	 XIjAM2Lwq4apJjtAtMT2ITiap7QXVvhwluLPz9bMwSIHBjm/bZOTT0QibPJE+9sLOVegI
	 HiVrJ9VNvFSkBTwk39xEzWJnBIOECJ4DseSk0He+E79XpKF5pBnal1uecepj9428pBw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="AA/57mNB";
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.172
Received: from mail-yw1-f172.google.com (mail-yw1-f172.google.com [209.85.128.172])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 42E9A606A31D
	for <selinux@vger.kernel.org>; Wed, 16 Dec 2026 15:16:19 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 42E9A606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=AA/57mNB
Received: by mail-yw1-f172.google.com with SMTP id 00721157ae682-8b502b9b702so20704977b3.3
        for <selinux@vger.kernel.org>; Wed, 16 Dec 2026 07:16:19 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797434178; cv=none;
        d=google.com; s=arc-20260327;
        b=PtN9osJlSHG8UtOIfBK82fAZ6ysV56BvrR43/ktY4/z6jb3iNljNM1AvjII1yWRpKY
         7xN0rLRrA565pvdgEbe9/zRcfUwD99CM2ZJs/k5ZuxpeRJ+oUSl2YwuZpHJGd7EmWqi2
         Wv15rRLoVY7OtYDEhnrwXrP5dUpG7nPwTK2+EKT88lPidJgrhsA6TOc13j4xPByRyXHQ
         I6OXLvrZy0rN50DgidugHu2r6vX646pyyov7Porazpo254Quwjnfs2uNgmCn68PdhKwL
         hFnegdsNDCzOBiV3Chb2FAbYihM1wBlaYeCZYmXR02CjjApLNwQqFvAJapzIIKcMaNnZ
         RD2Q==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=IIv6XW5k9MVZpfmUZX98JrgyvFErE7B0hakyEbeft3w=;
        fh=wOpRchjx6/pVT2Lw1enCA34JTwS0J4u52TpHsLHU8tE=;
        b=mV6C45Bd697UZjuVYC0Rr2ZlNmvuMAtk5JPUizV9SK1FNbKeYNXnHJ5CFr8uuZprFN
         Miw7kW/CRV+TUkifYUy9YpuB5xt7jzEdce6PA37N6yBZJXw4nvgZMlVmiDA03/CmHIw5
         2hd0+Trg2y0BPOG3koRPTlhawYr7yHOcDzY7yNNBujv9zkv6VKdcbi4cyO2/kF4VpBX2
         i3Awyg/6fPjnBfWaitbXT+7VF3NkI3OYhEWJlhiRiP3tfAu7jfUt1dUJflKKmDRnnzuF
         AZQWmh2YpyryQz33OjRgjqtz+D2mDogefO8Apn1GQK83EyyWM9JQoxZPugOn14L/xNzZ
         TSJw==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797434178; x=1798038978; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=IIv6XW5k9MVZpfmUZX98JrgyvFErE7B0hakyEbeft3w=;
        b=AA/57mNBNG6POkx5j6LKLdSCh7eLtNfcX3OSOUihZUrui/NNg/0Z+qvQ2uvlwNyYIB
         EVHV7AowO7xXj2h18ojg4kBJ7hhersjG86oh5LkxF42poETPjsSL1TevC8aRrkDkE5XP
         G5UyJrZdRAsVn99BbsLE0j+PGTzNieLgkavTtyGyExEOMMfw3ocagBtOqFXYyaYai7MX
         j4YZ/4QdsfWbSLxRccIJpt4UA6hadlTt2FQhaWNa2aXIrm/aGc34LX80H6LViMz7Zuzx
         D4h2P2yVzSJjigwPEhPJrAIAyJD5CFsTaMggYEQ8JC9ZLCYB7Qe7AMCIExyDMSxg+0jA
         7kPA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797434178; x=1798038978;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=IIv6XW5k9MVZpfmUZX98JrgyvFErE7B0hakyEbeft3w=;
        b=K9V2HLKIkHf1IbmtIQlzVXSy5iwQjW5Q9jr6YG5ptO4xqwoinTRLhFEYdvDoGVr03I
         Al9FM1y73aAi5i/HFCSjqJqWKTNrDeF8DFOwX2M/JLzemVoKwNh8Ic4IkEtse04eY0D7
         +/Gj7v8dxrQGGZGAZmCVxgNQBDVIhw6IK2y3aHnGvF8mUAOetIEN8TwX8NAi9jFroyGI
         Uv72OV/VCQv+C6AxDejIFGMbxCGXGSTYGHVlT1fZDdMNVcxbk+SgvX1LvokoWnmWKAGQ
         5lVXXwu+vgc0vsr3mYi/bMYd6O5dRUHuRh8sdltPPG7bdyQNk12ccVpNNLGYIFm4GZsj
         ScUw==
X-Gm-Message-State: AB4q+uGeIiy88Q3zRdrA3J4Eyz1VMuGZyXmeLZ22cAuFa3LYHe7C1i1h
	M1dqM1QjepEpouHZuaMqnJUwXv0oNHTwAxFu7BMqTuUFpyKmwijhFMc9uNwdymQ9bHgAUa8gE/o
	9okFkjEj96Y+oQv6IftxxosnAMuesRfg=
X-Gm-Gg: AZFdTZdYmc4XCiFJ5eM7J0d/KPZslz36UpsGjVIfDTZJ28mA6Cr5VuuwjZo5UKIYcFT
	0VP9zUMholNLChTj1XKZKfr4AcySvOBmEGa+wklLA1a5Htfmb5M2sCbTC5ITrjewgStHV7lq3JS
	/NabKCNJUx4KQU5AnOKH+Ea7KbY951g/Yypou+nosd0KGjnnipi0pr55Lp3HpP3iOeAj0TI3YI/
	WOmskGky/7UlTmy8n9KiBEgtgrW9MQXpYhR7SxCDyvIUNe7S/0Xe5NMg2yC+PwajKVoOil8CtQw
	hbM9orXQC4PQ8PoqcWdtmGgvXmZGU8N5VtiNMZ83lR/68f5hQH7WHh444N4lVaWqoMViyt1ONtl
	QR2RQMJXA+mffelhyGjdklVsRoGa9uN6GYGYJE+axP3PdnQNmO7kCj52jciA9bWZ4KrlGefyfQw
	z9zoBI1JmLpPovW8DqRvyQS5tLb6dmiwQ0h+jKEWOA9u5LjrDOt/d/4mh4HpdkUWelVc1k3irAw
	yI/tM0W
X-Received: by 2002:a05:690c:6f86:b0:8b4:d882:4a14 with SMTP id
 00721157ae682-8b7bafe447emr9925827b3.5.1797434178001; Wed, 16 Dec 2026
 07:16:18 -0800 (PST)
X-Mailing-List: selinux@vger.kernel.org
List-Id: <selinux.vger.kernel.org>
List-Post: <mailto:selinux@vger.kernel.org>
List-Help: <mailto:selinux+help@vger.kernel.org>
List-Subscribe: <mailto:selinux+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:selinux+unsubscribe@vger.kernel.org>
List-Owner: <mailto:selinux+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <VYtPgNi_zp1Ew0SbsK-8B1xOYPFSgbAwgJM3poy-hLJiacj6bGbIMgva8HkCQ-LzL8YVqcYZ2CUqTfTTUeOOUIixBoayxXp4p2-EXjpFM1w=@pm.me>
In-Reply-To: <VYtPgNi_zp1Ew0SbsK-8B1xOYPFSgbAwgJM3poy-hLJiacj6bGbIMgva8HkCQ-LzL8YVqcYZ2CUqTfTTUeOOUIixBoayxXp4p2-EXjpFM1w=@pm.me>
From: Stephen Smalley <stephen.smalley.work@gmail.com>
Date: Wed, 16 Dec 2026 10:16:07 -0500
X-Gm-Features: Aa3M54rSAlK83SYoMSvaoUMLfXZWv7oZjc67J-SUJ7K4ljmiytXQexawb1Ip5aU
Message-ID: <CAEjxPJ5JmOo1Pjh873S5pccegOoEO6g723Fw2c-+4bn9h1-e8A@mail.gmail.com>
Subject: Re: [BUG] semanage import fails for a login mapping to a new user
To: Dennis Lamm <dennis.lamm@pm.me>
Cc: "selinux@vger.kernel.org" <selinux@vger.kernel.org>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Wed, Dec 16, 2026 at 3:23=E2=80=AFAM Dennis Lamm <dennis.lamm@pm.me> wro=
te:
>
> Hi,
>
> semanage import fails when a single import adds an SELinux user and a
> login mapping to that user:
>
>   # useradd probe
>   # printf '%s\n' 'user -a -R user_r probe_u' 'login -a -s probe_u probe'=
 \
>       | semanage import -N
>   libsemanage.dbase_llist_query: could not query record value
>   OSError: [Errno 0] Error
>
> Neither probe_u nor the mapping is there afterwards. Putting the login
> line first, as semanage export does, fails the same way. Importing the
> two lines one at a time works.
>
> I hit this with Leapp: after a RHEL 9 to 10 upgrade it feeds the s
>
> The error is the same as for a mapping to a user that doesn't exist, so
> I guess the login check doesn't see the user added earlier in the same
> transaction.

Thanks for the report. I can reproduce it on current main, and your guess
is right. seobject.py looks up the SELinux user in the policy, which does
not have the users added in the current transaction. That lookup was added
by a0e538c208e5 ("policycoreutils: semanage: proper auditting of user
changes for LSPP") in 2012.

There is a second bug behind it: when the transaction is committed,
libsemanage validates the login mappings against a cached list of users
from before the transaction, so the import would fail there too. From
reading the code, that one is as old as semanage transactions.

See if this series fixes it for you:
https://lore.kernel.org/selinux/20261216150852.895593-1-stephen.smalley.wor=
k@gmail.com/T/#t

With the patches this works if the login line has a range (-r), which
semanage export writes on an MLS/MCS policy. Without one, the mapping gets
the range of its user, so there the user still has to come first.

Until then, importing the user lines first and the login lines in a
second semanage import avoids the problem.

> semanage export to semanage import, and the login mappings to the custom
> SELinux user on my test host were lost.
>
> Reproduced on:
>
>   Fedora rawhide, targeted: libsemanage-3.11-4.fc46, policycoreutils-3.11=
-2.fc45
>   RHEL 10.3, mls: libsemanage-3.11-1.el10, policycoreutils-3.11-1.el10,
>     libselinux-3.11-2.el10, libsepol-3.11-2.el10
>   current main (29419cc)
