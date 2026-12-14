Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.171
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797270647;
	b=vJBSMzzr7vcJ99byTRSliFbKNsTXYnw2WfqT6EZhJJeiKVH20/KIG0qBEKKzDvPfcUVw
	 gK0KiwUpcaaSTTH1GQfS57SSFlEolAMPnwnTVMCAeaxKlcyWTEhbK+0xz9fAUH0XOfHGS
	 cq2AF4VAJmHR677L2whPIkbkojjELmcNtzGma+4MA8HqCqgDWQFD38EdGOAMyYJuxYtAV
	 RlWIowu5c3LOZxpmZstFM32fsCT6WNbgWBxxC3VqNTQFer8P4PyHSiSSkdo4dR28mwJQM
	 mfWzJAgcs84ZtVmXwYyVubT3DUy3uOc7yr9OY8oBTp4KcA/AfZce3Z1WvTMXTdvAJhw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797270647;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:MIME-Version:References:
	 In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type:Content-Transfer-Encoding;
	bh=mFCaqPU+Y9v/Z98R70T7T/HYY2t6b/UZq/TfYFEEZTg=;
	b=RGFHWjECSoPWZdV4sANMtX0bN1Yeem3exn66dhG82bdn/Cuu2CJn85TFV+MHrtmiMqxN
	 z+H7lZkCijByq6926LRQTn+IappP4JZVYPxf/ZVHTrEdIX9AcKsM+OYfgSqbYQDVSsGBO
	 pT5W5lGHDIixODx5gB5otz6YMvZPSBt76wcXRQr1L3/n0ESZEywQL+swA1RqYilmZxypr
	 qXSWxOxSsgjz/gZpI2/7UmUwBO4owt6BKzo1yZsQPUhVdqvwNT0vTIw8WJxmihJWISC8U
	 cMYK4k2K6wezmQ1oU4xvwTADNAqt2DmawFL0dRTffJibHoJZW1WzIg+IsAYjkwYKpqQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=zLzxPkGW;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.171
Received: from mail-yw1-f171.google.com (mail-yw1-f171.google.com [209.85.128.171])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 053D8606A31D
	for <selinux@vger.kernel.org>; Mon, 14 Dec 2026 17:50:46 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 053D8606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=zLzxPkGW
Received: by mail-yw1-f171.google.com with SMTP id 00721157ae682-8b0ca1ebc8bso29616127b3.2
        for <selinux@vger.kernel.org>; Mon, 14 Dec 2026 09:50:46 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797270646; cv=none;
        d=google.com; s=arc-20260327;
        b=ooaSSfghYqeSAJLu/KdtovzSdjkwJYE0o+94ofZJFuBnLpIqX/FQ47Qt84lzt2qOYT
         L5u9B6eZNcn9L9U+IF1tuwuDi2XbrTdw9SXCAKnn4XuLTbO3T3ClOR39gh+LxO3e0LtR
         5NuYaah9otNpD1F7xjc8ImUS7E8pYmYnwzAZQPg/BFoRl/OVoSBGlJ1CUT918ciDGhB1
         m4FPVMiqOF8u0rEA9fL7xRC9M2Y98jrN9i05zLic7FTHfSDBzw5bJ371oPIh5KrengZy
         Mou2y3Sn0aglyXiCqs0G4F3gVfYK1UGtrjIQ4ispZD9/u+MRrPktKBdEFjpa6u8R6TuV
         6kuw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=mFCaqPU+Y9v/Z98R70T7T/HYY2t6b/UZq/TfYFEEZTg=;
        fh=RcyhkT9k9VItRxb93ZSRgx2TNVx4TSNFo9BUEOXiros=;
        b=CRQ2MrSMAIzgHeoisMYKAF+ASfxsXGFvuINGkTiRo4CfcmenS/wRtdDnO1UmbYJQCR
         WcQSygk+lcqxOfZURkzupuU7Stm5UmpYp3lRHSO6Igh/o61OqmSOw+igOP4l95qHgoKu
         rauopX0m/nujB+kmDGIpfgxjPihBTGdkVg4xey4NS8if4qUilI6fsA9Hgoq36PnAM3sE
         uyALx+KZTTCaheDQLxFRDEOZkamgHBtIH8SPUm4vZXm/sdUkmdr+lGDkPPhRJKfOu9QK
         t48p9bBg/RnLQgV1cx88+qM42qePiFwCLQTfmrYCWq34fPZxPHNyLO8mm5KGKR2OIW47
         ECYQ==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797270646; x=1797875446; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=mFCaqPU+Y9v/Z98R70T7T/HYY2t6b/UZq/TfYFEEZTg=;
        b=zLzxPkGW7XlWUKZfrw94iIVzlYpCjoGWyj4hvuSgavzBHhQ6o0GqiGIYlD6YhJB3+C
         NNoXDR/tf8KncTE7IgrdWRSW5p18N2om+9fkwQkkUKHM7J0/saa1/QjDzmgTTU+meaAE
         DUfPyIVWHg/4mRDk2hxh2SAN9Q4q1hQqyM9J4LnBBfZyFEQVRiJuldhIIxQ3q6Uk5ZPZ
         C9WuVhFI2uavzGeg+nC33LobYPvO/U2sKspVQ0dxXaPEd2dnjlsPiLfbZRcDcsvz3l/8
         3jhqa68sctvFIX7RohfLwi0M7JCo8SeKbz8wa3GqkZB/0p1udPa0V13zN15+day7tDsw
         /vtQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797270646; x=1797875446;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=mFCaqPU+Y9v/Z98R70T7T/HYY2t6b/UZq/TfYFEEZTg=;
        b=fbrcmbsml59uzsHE6JekoC274hrVb5h2jVYP5lL/iAzZJJwkjm/NUmXtGcHognSFB5
         owZfwR7DMhMTAsM9hIxx9PcnCuhepj4P185bwn78Mej+Vfd7vvDqhxnjjFquABZifETj
         1LoMzdFkPNaQmz98I8hbEY5Pgjd25WxLFnEDob/Mx92FsWE97mUN95pinrl4xtl2KTu+
         xZU/mdlCuVxhSAQUyCmzyvjccbHSBbFGRli3T4G+3BCCG5q67b4vBeHyWi32nduYGK9C
         G8YErQM1Uf1rq4DG+1plkKSQK2/i4pjg1/V5xUaONQRFr5ijloW0TFVqNWHW1agdzKLT
         zBTA==
X-Gm-Message-State: AB4q+uHMIshc1Y3TZmwMHa/8U+lOhobbfZhnV6Yj1SFWuTFqJCndbHVL
	BfpTGPeiKiu/hdIMFTdeed+6yyzIsOf0gedl/stzMfsCW4tSJ462b9FiS60IjA6TEQ3aXftDNGC
	kwUDdU46B06obSnOPUDx2YHVjxvogYSA=
X-Gm-Gg: AZFdTZdtF9cO25b1AQSfmRlgv5ivFf09m1SR2CSLrOMl5E2XDxE+REYeHXtaBXQH0HN
	Yfd46EkWzJkVR40OZfd6H6YSz8bEOYJs9Nn6m1rtvI3OpxyAT4F4QL/g+evynI4u1fVLhjbyAt7
	Ae7ivY0XBa4urZ8TkeeoqGnvUlj6Xy61/0OClnassHY1ZEg2015vH0DnOqvCbdt16XFQCN1J90Q
	QGwVCSJx9bmbFeu4bynMXYyXimRvWTb3RFkSkVXRDvg63Ux3L1HGGlfQT4rwn23I7cvNH9jHPPa
	7jleODJXy/h/UpEG/ujfYexn8Nl1KZxY2Ro8GRZafCoL0tME5GNSILrEVIlXQrNzFPHk0UXQKak
	mYEbKKdSCRF6stQDUdAUg4WmbgwWAEY3IZXUdMoRFcabys+F274rGZtznDqMQB7HPP3QhYX6yYg
	SbJinbC2PzYhugCd4Wr1kRCteR8nJZxdc1NOr3wqTBxYSNd6OC9z3VDDakbXryXcZ4SxnLcRcdc
	5rsLYOn
X-Received: by 2002:a05:690c:c4fa:b0:8b3:35d2:c49e with SMTP id
 00721157ae682-8b77278191cmr35761307b3.68.1797270646006; Mon, 14 Dec 2026
 09:50:46 -0800 (PST)
X-Mailing-List: selinux@vger.kernel.org
List-Id: <selinux.vger.kernel.org>
List-Post: <mailto:selinux@vger.kernel.org>
List-Help: <mailto:selinux+help@vger.kernel.org>
List-Subscribe: <mailto:selinux+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:selinux+unsubscribe@vger.kernel.org>
List-Owner: <mailto:selinux+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <179726285080.1837000.12684059796609858380@gmail.com>
In-Reply-To: <179726285080.1837000.12684059796609858380@gmail.com>
From: Stephen Smalley <stephen.smalley.work@gmail.com>
Date: Mon, 14 Dec 2026 12:50:35 -0500
X-Gm-Features: Aa3M54piawQjBV-Vw-xWUN2171NzouhE2NujKgUn_zCWTllTR5sKp3ar33u_1eQ
Message-ID: <CAEjxPJ6AcY0Vvxp444v2GOT1OG9TVj4cYtmu5RTaA0xsKVZcdQ@mail.gmail.com>
Subject: Re: [PATCH] libselinux: wrap calloc in test-descendant-oom for GCC 16
To: Viktor Pashaiev <w.paszajew@gmail.com>
Cc: selinux@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Mon, Dec 14, 2026 at 10:42=E2=80=AFAM Viktor Pashaiev <w.paszajew@gmail.=
com> wrote:
>
> GCC 16 (-O2) optimizes malloc() + compound literal init in
> all_node_specs() (src/label_file.c) into a calloc() call.
> test-descendant-oom only wraps malloc, so calls stays 0 and
> assert(allocations >=3D first) fails.
>
> Wrap calloc as well and move assert(!outstanding) after free(stored),
> since stored is allocated via calloc after the hash failure and is now
> tracked.
>
> Signed-off-by: Viktor Pashaiev <w.paszajew@gmail.com>

Acked-by: Stephen Smalley <stephen.smalley.work@gmail.com>
