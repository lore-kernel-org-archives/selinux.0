Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.44
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796840866;
	b=r5qt0ZcWFmXPig3gNTbzCxQjCzPTSLTfbDnPI8FK9hfTAGZrzX69YXYQTPVDOgJO3fpo
	 kKSQo56M7KYOKm0rH3HorQdHuQHurFLaycYO3/YSi1agadlXZ6+JX1xVdUqIF5hDlo63i
	 +r9AcgMwPqUXnWAMIIcnzcgT2aRUH99+9ulIHE5+OdyPzbahPFLUkA7hoaROGRExc1pc3
	 8GaXtaLEEdnCTasJCGd+Bh2Kk2kGUGAdlx554mJCRf3V105JFvSkyjNXu9wGS8rTcZSJv
	 scnJpHBFgBwoC5P1PB0+JKzwQg8LiinEcn59p8uhWUXc8XJGsBN4zASs2EugmHwVYDw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796840866;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:MIME-Version:References:
	 In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type:Content-Transfer-Encoding;
	bh=f9AxUOvDMwXlIWiq57Zz4SE+r+Xto4gSfi2RULCAPzc=;
	b=1+oM2O4MxHe/VX3/gquXlqLy2PUNIH3xctfNhqt4l7MjzmoS97stPMhHfcAUcNZqj0tM
	 /P8XdSmnehQ70IdzrjrTaWGUfEzzhchAIp6W3rhQH97Y46leIXt7A7KYDEVTUb6PE9sOe
	 BLPB8Stg3bfSaa+HryuY9N5qBRPo4aT9G+hRCbLUJOqKeOZnBa4kKhbExpEDXPfFXK7Ym
	 G4W07uxL3BFetuStj2xV+IjU7b6ylVk3fWNdCjlcnPj0vmsWJtGbeqRUIU4G6CLnq8Crt
	 1YflWuCYAQIIO7xL5ItMomHFMtYw1uwU5U2PzN8hBiynibkVraspSaf2jpmNV/Ry9yA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ZDN4mUEX;
	arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.44
Received: from mail-yx1-f44.google.com (mail-yx1-f44.google.com [74.125.224.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 350D9606A31A
	for <selinux@vger.kernel.org>; Wed,  9 Dec 2026 18:27:46 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 350D9606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ZDN4mUEX
Received: by mail-yx1-f44.google.com with SMTP id 956f58d0204a3-67db3a48dc6so1167073d50.3
        for <selinux@vger.kernel.org>; Wed, 09 Dec 2026 10:27:46 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796840865; cv=none;
        d=google.com; s=arc-20260327;
        b=QMz8zT3wqTttvNp9vwZJrRiHz6OxyCiqUE9oBOHrt13ohGXFUh+++Eu4DX32oWZgIB
         RWUn9xCVv1deNKySYni+Z5vzivxaYx7Fu1AMQiSAKQhPIr6e3U6bGD9aOLFDwQ8PV7Ou
         hMakIU/LqYaoU3Tsu42V2EG2QQ3T5cLuZVDc0lGx7+vQ7lwDBHyQvFr7eSdnoFCmcjA1
         qen9MyiS64J9ULbwd1MHfrh9NdWu1WY9Jj0soISSgVlo3nRn9cx8JyHaBgQQlowQPzmA
         66Wa4afphiD5Y8kEtRHk0UgBy4N/h6ir936FjUw3aNfADX9SVgJbs8sZ/IhWjFYZbd1d
         K9MQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=f9AxUOvDMwXlIWiq57Zz4SE+r+Xto4gSfi2RULCAPzc=;
        fh=m742izxfU+gfuLZs7npES3SvQPnGwY3v+XXCGi1awJE=;
        b=qEwgjTV2UpCU80aEYFOdshRGpo3KMWlQ9KVsrxNKRK7L0BJ34D2un3s6hASykoLFaV
         ADy/g8zwQWkKhRFNj9Jd/YUPl5gAyFS4umk+HIz7TCmZCyxVg+DRVgX86lScZjNxf3Ek
         0nhNdavRR1WiOC8JJXVqOrJ7I3Xd6TQfvpnuueIl0bYWfgH/0ElEGQ/i9J7kHsNW+NX7
         hMuHuwB1Wsz6JKHOmXZOj/DxVo6a8wDRNa0TdqfywE6is58cDYUgx8vTfqgDO24bGA68
         xoZvqZeD3jpp2W5Je7ttRMSJmJMmtnfh/smntnS3WNqbMuWV7EbHQXYAGDupA12v6Inu
         I8tQ==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796840865; x=1797445665; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=f9AxUOvDMwXlIWiq57Zz4SE+r+Xto4gSfi2RULCAPzc=;
        b=ZDN4mUEX+0Q3E6MybruOtDUpajsHxZgAw4F+R1PuPVjzXQlrrf8uJX+DFANwmb4FlO
         FhXPNMPDYvDb6/zWO5Z3h/vKs4TiZnq4uWc4M6q9ao0pjkwT+lToeW+FeDpxtyZZ57eA
         qG8Nn+nWwAHUnaGmUfjKSBTzEIOoLf1tcYFi/W6Enk0U5h9XBU0xNdnLTGvL53viGAY3
         G52/ywKJmsAAOywV/WcJMEVnF/BtN+1o5PUx1Q69QaGHTA8f7O5BXU4RnorqZBjKkgCo
         cfq14Pd+QxcXFdT56A0ro5zvlaBTYnwjIPmpt8YRiwhsMPHkY6el9HS+T6qKhNSi4BfM
         Br6g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796840865; x=1797445665;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=f9AxUOvDMwXlIWiq57Zz4SE+r+Xto4gSfi2RULCAPzc=;
        b=0iDmz20ajwzYEOW3l13ouHjUTCju67+5nksLTJD1QBF2a8neijv7irIpxY0mq2vaW6
         gWL4pT6PqByaviAHPMTwSRK/pco2YEvHn96BCagQUgiODicX6VDCEhbGnx8m4czYXvdN
         PhSTnJqV2wy7KbaZoYAuuWjTWkIegbP7B6tgW3GWh6BC8o1zxiMtcs+r+yJV09/2Jhj4
         BEF5DIlVcmoMFHaS+GLPMuYuxWW1TmQxSygD3bp9gYEdeEajhquqrLi8KrxAZguT7LL0
         mFXEOM99DIZ1ffen8nbLbtX0tZh/Rd98JFuhMFAFwzoZNbQYXqwgPdsWo6j1dsb7R3pI
         q2xw==
X-Gm-Message-State: APuU4Z/uPH0vPsYpajDvDSiz/Jz81G+2LOrxzP3Mcfsy9gzf6mkmLATh
	+RIoRgT11mHQgfbopC2rAL876ao0EkfN9EcBd2DPY1V9KBDXZ2Q88U4zZ37XMvQ7lDLrrdS5er5
	0ErWyO9rnRf6Jto1GNkYcxin2tPog+P6ql0b1
X-Gm-Gg: AZFdTZcKSBQ8XIvne2uww0FOWI5mzsv/o5SaAQMO8EsE9OHidmlzvQEgj8aIYrits7M
	XnKEQIke4SDyJugXKXghgcckchmKITxV6dQJeMZi4IuTkKAMzgXv/rIAbPi5goZAXFv2A609CQ1
	kMbggoFFZeFzZA0aFOt9OVkGtv68QwblR7IwcKU6+ubswtoxKc6y9uOgaBrgmdXy80SNG4MygNa
	QBWYin0BKYCHD4ny/ESo7RjDYbmQrG9J85URw1ARMHKa1l9smE18lvhhCH2gHIztq5ezDRBehjh
	LtuUzq2l5AJ09vPnPx4OAl7lzw+zcmXHqSDDy5Vu594Cyl2DsH1VQ58cyd2YcZYcrzB1q2k3q4H
	kMcQLSiMulVjncd0d9ZJft6CZkpzSYu5o2LUh2DZINylWagtSvegqE7D7oopH2VxMpyjwuFA7M6
	Cox7e0Ci+jwlb6p5qWB734RwKdl44oSc0srsK22XdeERn96h544hJWpQgwdw==
X-Received: by 2002:a05:690e:134b:b0:67d:b7ed:26d2 with SMTP id
 956f58d0204a3-6802d9737f5mr1278749d50.21.1796840865300; Wed, 09 Dec 2026
 10:27:45 -0800 (PST)
X-Mailing-List: selinux@vger.kernel.org
List-Id: <selinux.vger.kernel.org>
List-Post: <mailto:selinux@vger.kernel.org>
List-Help: <mailto:selinux+help@vger.kernel.org>
List-Subscribe: <mailto:selinux+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:selinux+unsubscribe@vger.kernel.org>
List-Owner: <mailto:selinux+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261209160745.18110-1-stephen.smalley.work@gmail.com>
In-Reply-To: <20261209160745.18110-1-stephen.smalley.work@gmail.com>
From: Stephen Smalley <stephen.smalley.work@gmail.com>
Date: Wed, 9 Dec 2026 13:27:32 -0500
X-Gm-Features: Aa3M54r6weTJVS5NdcuL1zUakbuCbAGKzJC4cxJMrTlGR7vnKxo3Qut24E9Hx3I
Message-ID: <CAEjxPJ6_3sWG+nsH2c_brhLU0i2z_g5770L_4F-cpeRa62P_Rg@mail.gmail.com>
Subject: Re: [PATCH 1/2] libselinux: avc_audit() passes scontext/tcontext/tclass/permissive
 to the log callback directly instead of appending them to the full 1024-byte buffer
To: selinux@vger.kernel.org
Cc: plautrba@redhat.com, omosnacek@gmail.com, jason@perfinion.com, 
	jwcart2@gmail.com, cahu@suse.de
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Wed, Dec 9, 2026 at 11:07=E2=80=AFAM Stephen Smalley
<stephen.smalley.work@gmail.com> wrote:
>
> Reference: ANT-2026-DE4NVEP7
> Signed-off-by: Stephen Smalley <stephen.smalley.work@gmail.com>

This series is merged.
