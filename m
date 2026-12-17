Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.170
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797534516;
	b=dKSDc28JJ3wv/BRpiznosRECVCPtGJYuQFgs0vO2olZwr5noNim0JiIUTVcWSUGvKrRt
	 HWIVodoVeqMeknhxc1uMwi/7VOHWvMhdZB8S1K2byt0htKFMMBGkNwGIanfRW7cc3j3qz
	 sGgVFpGvFbWMX3J8KvaZZKKRJgerr+MzG1DEHFWRYj0yP4aQVzdIJ3/MntM1mOM2fI0mJ
	 j1VPT7yFdv0/qYwHK0+eQryzodxSGG8/MB3TMI/zMwQgR5oZA/5QNyBjKa2DIDXUTyeNh
	 Lv4iOFpaUygtJrgXI6hA9+mgJDH6DPd6uIWphbLXFrJt9NAtvK0Buc17BKel6ZrzQGA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797534516;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:MIME-Version:References:
	 In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type:Content-Transfer-Encoding;
	bh=AfT45sMedZ+jz1gFDjhdEh8kKQswEhWpAfGXv594THg=;
	b=SqIIZnYMYi1+30YBBah2anghsgX+gkMgwvG91Tv93uJNp1t63m3yIDe0WJx+ZYFATGXw
	 XoLlBdgNf2qhb4hcpKsl+TaFkCr8wdfN70XwHB/uJt3cz+md6CiaxDBcsjERypZyE3ERj
	 /eQPiWgo7zPMCjdgv5RrnOaM1ahiYPgiqhaR7i5dpP3+tr0QkGBvPECa03G1LLmLLZBY6
	 3m8U5ZFa5bFIDS/Q4y6h0V05rJ03TTdg8Py5NuBajjN66jSkI+7IqSSB3XXAnodAgkOKP
	 fMD+hz2N2D9GDOt5lOv4PC1gcMr7uA6c2OwGancjHEFbigNMUDeL3LWJ3pO3/B4iZCQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=j9HwEpfp;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.170
Received: from mail-yw1-f170.google.com (mail-yw1-f170.google.com [209.85.128.170])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5DD2B606A31D
	for <selinux@vger.kernel.org>; Thu, 17 Dec 2026 19:08:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5DD2B606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=j9HwEpfp
Received: by mail-yw1-f170.google.com with SMTP id 00721157ae682-8b503e2a87bso12788477b3.3
        for <selinux@vger.kernel.org>; Thu, 17 Dec 2026 11:08:36 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797534515; cv=none;
        d=google.com; s=arc-20260327;
        b=RH9i9wCh8myVEGZH7zEAbdeQzNtj3S8YOO7PoJbehKh68eCNhkj5nvaQr3q5zFIRzA
         bmCzLQcvHHas58M66baph6IaNjFs8oELA1DU6YH6pDavpQrAqoIw0h2RJ5QZASQePGgD
         AoDHhbfzAm+nJeiF5eAayoKVuFGiz+0bYPZ1PmcCebFKNRJJyEmHFS6oF5H2L6lpSpP/
         ScX+Aiy+IPoRzAcJkudY3+FmsM3ldwQdnlRTwMd/tXyAyevNPnlCWQBpEhAGPNAxD2eN
         7425IRBApkDyvP+czD7aymmxutEQX8CvZPKU9keFtWSYCCsXHBSgEZCQTEgrIQsoQhCU
         0UGQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=AfT45sMedZ+jz1gFDjhdEh8kKQswEhWpAfGXv594THg=;
        fh=gXnozRp1NJZTAfzuhpMFGyzFP5fPkhw6XbaqUBKjvm0=;
        b=p73rhYHT6ntScNaIbPudD0CmRtJ3njSg4IntBWomcTE2WfXiz/FyouQXKoH78wuRbv
         A9niqYl4o1EmLIHngKIvzbqp/VLvy3J/sneMXGxrA3jycUNTboXXI9kr0WXedEUc0JhV
         TjqZGWLYhNTPxc60Dm7wLZLtVpndfY1pOGxJOBk+KWlUHBpFYIkwa3pFE11oSTztog1h
         CCT7gfP1UhP+uN1HRXJKio/xD6MrkvarpQFh5LrjMfql7pp+lRZpJPKUUTXDZkFIU/Jd
         9u3/ErusZCt98xX+vccyTVU5+4eLs04wSa91Y1nNakFpiiDe3F1DVNecoS6HbCa+2Ra3
         Kqhw==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797534515; x=1798139315; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=AfT45sMedZ+jz1gFDjhdEh8kKQswEhWpAfGXv594THg=;
        b=j9HwEpfptn5mQ0eZekmkVnkdXt7E5n+7PJHpI5+l0NYDt9fW7P1KdpTXm2K2KoZiFb
         R4+kyAHHD8La+ewn4Kat0bqn2/innd033vLamxCFL/fVgOudpYbq8BnDkXhAYpoCd2se
         NGrNiY2kGwQ5oeDVBv/FY9uUAqz2ybymY3OggHLoFgeAqXsi4+biWLuhy6W3Y2rEF3Pa
         P+I/w5zc+vba3eiBb16v9aAAAJA6vXrkJXatfpOghcGvhR/je8nLE029jRbbd5b9tCey
         ZJIiqMIg1PxBxSXKd+1sPbhxwaqX50g33mFulpJWEjvgAKrmERUTtKWknb9GEoX6cnEj
         7oVQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797534515; x=1798139315;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=AfT45sMedZ+jz1gFDjhdEh8kKQswEhWpAfGXv594THg=;
        b=BQQ/B+sEADYeqtXL7IPOVTyQ4tk/+5sEkZPqlXlo6zBh0k/hLpnSshOQDiWE5kLU7+
         OLPGbTprU2ABgvHgv+XXxO96Hy5q7RZsQjVYGQae/vrzj1QjR4MpZOw6/wHI7ZcfaEh8
         K4L3ZYydTyfXQ+kGjOD282QjI/+x68q+c0bmmpWIKkz+IDAlyTxjYyNywtp9kUJ4LbQZ
         cHJgGUWVtjWaLcKBIg1G/u39hb+fXVAoRdiz2F2lxdjZFZ0rcp9KlRol/jeXituNu923
         TAAX/hq4yv58oixhvx5UuWQhaFrBpnTkbvT2iXyRayjlBVG26dmgfNwijoxKmVUAThGC
         VVsg==
X-Gm-Message-State: AB4q+uHJHTC1k2tKFEsF9QwS+CPar+AFeAtFgOKmDfMOq+RzIIuN0tZI
	TWHF0x14fUZOfVnMkWxdlCR5BQTlR1Ry0ibPACv+uTaju1NvpwGjPhXrmDOLQDQAIglsHNlKWlT
	do7zJz1+Du0r/MisBmylNXAIippxDvwyzW+AF
X-Gm-Gg: AZFdTZdpNu1mxprZ3N+UjW0Dk4QBA10dtCTiUYiao2u/Mp7JFOJ33Sd6ERvlYXgHtJ1
	eUSEBGoH4d4dVhJp18NeIMMEPE9PW/79XjcL7Cja9tDiltyDZ/x+3szw2/x6sfJvRRm0QYM1CPx
	vJbWtSJWeJ1kd/9QjvFbm55Ftd3RQLW9vT7RFDB17KR0kSz2WthDqltFkkQNM0ch+foylRd0RZS
	8DKIoHGu8onkoluHDiahvRNiv1amUpA0WoUrPc1rlypkBb20vQ0qpXT36L+SjMbySlTfJHdNoVI
	0Rb1xu8TLfPPJ9eIgNfKicc2glTbbGZsxgPb1d4Wje0WOSfgho3U75dIUCXKgiC2NP4qOpxerVp
	xyx6HuM9R0lc6aDMC82rRl77O+3rxNXCjvWCZDauU8ZDmtJaqUn4FMFbLj4iqVWRisDmP1rHVG+
	3TunroYkYdwub5vVchB/9Rxy6u36Yv+ciE8BmguQWLNKWls7p8v5CskywAWVcxcaS2Vjz0FIzQV
	uto2/e4
X-Received: by 2002:a05:690c:c62f:b0:8b4:f46c:cc71 with SMTP id
 00721157ae682-8b7d89e63b7mr9394877b3.33.1797534515226; Thu, 17 Dec 2026
 11:08:35 -0800 (PST)
X-Mailing-List: selinux@vger.kernel.org
List-Id: <selinux.vger.kernel.org>
List-Post: <mailto:selinux@vger.kernel.org>
List-Help: <mailto:selinux+help@vger.kernel.org>
List-Subscribe: <mailto:selinux+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:selinux+unsubscribe@vger.kernel.org>
List-Owner: <mailto:selinux+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261217182136.1937105-1-stephen.smalley.work@gmail.com> <20261217182136.1937105-2-stephen.smalley.work@gmail.com>
In-Reply-To: <20261217182136.1937105-2-stephen.smalley.work@gmail.com>
From: Stephen Smalley <stephen.smalley.work@gmail.com>
Date: Thu, 17 Dec 2026 14:08:24 -0500
X-Gm-Features: Aa3M54paoASrpwCWu2D3VYWY5qfOWg-3UVHaJ3i6qakxuDOAogjr8WSOwTj2FRk
Message-ID: <CAEjxPJ7HRJ=8fo9D7xvuUzzXhQPRfLWLyE9A-v8w+4LzAzvY1A@mail.gmail.com>
Subject: Re: [PATCH v4 2/6] libsemanage: use the users being committed, not a
 stale cache
To: selinux@vger.kernel.org
Cc: plautrba@redhat.com, omosnacek@gmail.com, jason@perfinion.com, 
	jwcart2@gmail.com, cathy.hu@suse.com, Dennis Lamm <dennis.lamm@pm.me>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Thu, Dec 17, 2026 at 1:21=E2=80=AFPM Stephen Smalley
<stephen.smalley.work@gmail.com> wrote:
>
> semanage_direct_commit() merges the local users into the two policy
> databases that hold the parts of a user record. It then validates the
> local login mappings and runs genhomedircon, which both read the users
> through the join of those two databases. The join has a cache of its own,
> which the commit never drops. If anything queried a policy user earlier i=
n
> the transaction, both use the users from before the transaction.
>
> semanage checks whether a user exists before adding it, so a transaction
> that adds a user and a login mapping to it fails:
>
>   libsemanage.validate_handler: selinux user probe_u does not exist
>   libsemanage.validate_handler: seuser mapping [probe -> (probe_u, s0)] i=
s invalid
>
> The range of a user modified in the same transaction is stale in the same
> way, so a mapping can be refused although the new range allows it, or
> accepted although it does not.
>
> genhomedircon likewise uses the old prefix and level of a modified user.
> After
>
>   # semanage user -m -P two probe_u
>
> file_contexts.homedirs still has the entries for the old prefix, until
> another commit generates it again.
>
> Drop the cached join after merging the local changes. Drop it again at th=
e
> end, together with the database of the prefixes that the users were merge=
d
> into: if the commit fails, the next transaction on the same handle would
> find the users of the failed one.
>
> semanage import also fails earlier, in seobject.py; that is fixed
> separately.
>
> Reference: ANT-2026-89P1EHGI
> Fixes: 13cd4c896068 ("initial import from svn trunk revision 2950")
> Reported-by: Dennis Lamm <dennis.lamm@pm.me>
> Link: https://lore.kernel.org/selinux/VYtPgNi_zp1Ew0SbsK-8B1xOYPFSgbAwgJM=
3poy-hLJiacj6bGbIMgva8HkCQ-LzL8YVqcYZ2CUqTfTTUeOOUIixBoayxXp4p2-EXjpFM1w=3D=
@pm.me/
> Signed-off-by: Stephen Smalley <stephen.smalley.work@gmail.com>

This series is merged.
