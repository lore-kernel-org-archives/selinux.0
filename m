Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.179
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798032830;
	b=VJwtfy137wPiB5ZzTgXxLqfppafgP563jTCcybFi6mxVLmV/APiqB60XrmK1c8/hGzmj
	 ASFhh6YiYeZ69YHgTvuBYq+psp5HcHZXx7RhFlinQosY2xhCDSrwuF9oiRF1qxxJp2Ane
	 +4Ooj0ht22HOEUM74GzX4v/JvjyUBsj2F7SdrEnBjC2Ba/HAhDMC8HyMPoVEHR4PTNgFS
	 kvg7UMprF7eXp0OqwRyqdQKuYkl9U0tjYqTwCyBn0rY5NHsvJAVNneFxaH27FFxRhObBP
	 1tyvqqAFo97P0hG5CtyP6RyfDTNZFmN27H7ES/y6bHYfwUDEeYucHdGILNvzgCD1zjw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798032830;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:MIME-Version:References:
	 In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type:Content-Transfer-Encoding;
	bh=kP173ehuUp5ujlJ5xwxhrITzKUewd65a9gtqQLgIhgQ=;
	b=2dTsXVTiZCL/OEU45QAb+FzUagRQeuN5G/Q0yPoCSOwmW4PWm8G81aNSj+195mTUTrc3
	 PFHpea+iRQ4s2YvIeJ22NXayVTQW1oILl87ORluy4/W25CHNra1ot7ECI+HSTNxQJH2hw
	 RiABGdCUkEIDzkwt7D+Xh/VNUQYNOy8TB8TtdXqbACIv8yTHKac84tCwpxDGLuwl9ze5A
	 0rY7OOV9hVSFuwCmbRA7XGgl9SPiwEaopZxtCxtckEfKZFAkfk69isNKLJ22jHUjeGs75
	 kBwufeQKLTu1zjhcQ2KMqLH0NeFyYbZ6OijGYC/B57kSwqFesGNFbKRkxzk0h5XcG1A==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=xwlZseG8;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.179
Received: from mail-yw1-f179.google.com (mail-yw1-f179.google.com [209.85.128.179])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D5CB0606A31A
	for <selinux@vger.kernel.org>; Wed, 23 Dec 2026 13:33:49 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D5CB0606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=xwlZseG8
Received: by mail-yw1-f179.google.com with SMTP id 00721157ae682-8b8f73b7093so17593027b3.1
        for <selinux@vger.kernel.org>; Wed, 23 Dec 2026 05:33:49 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798032829; cv=none;
        d=google.com; s=arc-20260327;
        b=ckvO/hSMez4rXu7OUy5yTKEJbC/gF4Bu8wud9omKUrlEf+y00sgPSEiDRaFP9WBf0g
         hAWRwYPgUwwSn1Nt1aE51BZloquy/YxG6BA+o7y4BhzxW32Af0ruuU/6CvhH6RD7OZ+j
         8dWxurgVhHOGXom5xTIFLfO3kVUC7TiKO1aaSBDMIVWjPNKn063n0Le53dG6YEvWBarU
         7HEQ0EZNUcCVY2ohhR7IV2tt4RWwQYGUgKKYm+UxxmgLlOxGvqYVodNCUxb/EubhnPvq
         dSFSupmZ8xbE2abz4v2+wRws7ExeeJGAf95wO+5ZGmHzgm0an8RITSuFbUp8YyQxwLzc
         hg1A==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=kP173ehuUp5ujlJ5xwxhrITzKUewd65a9gtqQLgIhgQ=;
        fh=nLVoALUFZSrwurvPQjFmXrYPz3Y3dOfHBU72wNgkLVQ=;
        b=HyoIyahA/nomcxIjBZ92Gw0RB22z/8tKGWxpugwCvmSj9vyrzAqC0HsA0VrIYq8l3x
         X1VhPPRphQKgNFgf2iE0H5y2vigCJDznrTkJFSo3ltoc7RNtl67YLgsne62LdXu+k9lA
         A2r343MJE2aNEe4Ui/ivoIcUxrnW+vdJ+iUOqKxNsue/vtERizT1yeE/dT64LyCPzLDK
         D9IRbWtkWHw+Tr5IzzBeW5jOvJ6O7NZc3EOB0RwObtw/I1GR4Ek4E6a+sZgyYoB3E+xo
         Ew7EbS+q49lPW9hOyS1vGCDzrUTJAvxb0ErPc+uFT5wGQNIEm5BO0KsP0BBoLmNNieXE
         ALOA==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798032829; x=1798637629; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=kP173ehuUp5ujlJ5xwxhrITzKUewd65a9gtqQLgIhgQ=;
        b=xwlZseG8XETpDp1q8fkSgl5NXEkRg5GBMz9LBn8kgoyDY8PDES1Hi0fhwS2ocqHbRl
         XnTlKVxxCRl4opLtSjtRSSzkxZUg0R4QkXR2EEHJQQMybbRdgIiarxXQxxNBz+kmN0/3
         Qdj4d6slIHko004pdnx/kKjQfzaIpUC5dL6BpyMv+k3m+zTL5uPYUcZRCdIfomefgFN/
         IdCSxCC+axWVnIWLScXpqaZ/MIIXhHEJfMUTKOL4hz8w3aejFReePiEZBATXUu6YNXx0
         xl1PgIVMyBqMeubTUcDylVqRsn7Opn1Qt7c/fYCTciuQNGp9o/m/b3zDtdnI7DPknvmE
         hiFw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798032829; x=1798637629;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=kP173ehuUp5ujlJ5xwxhrITzKUewd65a9gtqQLgIhgQ=;
        b=LJkMslgLufyajtQuenj0Rm082iNxfYK5PZsJCd3fuxPrga6ef1B5mvAk/ZiAao/V4C
         AvkVdFhSnOXFKgTZmgtX1lbahGG2C8KobzHbNaT/lsfoM3Lw0M2rPOo2Eyg8pU6P8Fjt
         jmqI1tq4cDj/QSCJbkPX4gzRcXNH+RkSuCVhIJIZoxKip0K+u34ESc4oKX0ZKsMsk61s
         jdi1/AfNzHraQeNWGgqEJK8b6TVVyuvRAIdoW2xsv48qYcnEf3wswbUT5pHqXWnY6T8n
         ev8B/K6rlLqVgL5wsTeLLDrHcp6/rd7sKhit6+sCm4/i+S9w0IBaqnoYLP45PpteOWyB
         vP2w==
X-Gm-Message-State: AB4q+uHwSikjkvldz4Yg/L2R0SDoqszGN/7laYMQUGmJ1VFEXkKdll7j
	sdGI3xYlgysbOf/FPKx/95ZwEy11UAWXnARUy9IjryZMU9tewxcOONyvJ5ZjmDA1q/hUVs0L5DX
	k3wz5lycDlksMl1nnjb255f5KogsqklIBFQMX9aE=
X-Gm-Gg: AZFdTZf23vo5cLewNTOmZDms4eM4v2nLkSQ0UZ1JxODMeiu14LZRsUZsyrED0wU2IAA
	WWFzNfrG5GeVV4PaKmK/HWc3x2bIbasCXa5F7YFPAyUvw8DisF+oVRW05TSAKg2UJ8a7+aHX37J
	kFjKbWDVmgLir9aWpiNRjE2Q/j8a81J0z/+gbNOsFZR6Lubv6kERbr3OKhetGbIQscwOarJbkf3
	wCg1hjHAl+Ln2tThJTxLmk5XFc9xuYOA0LuQO9AMw7xw0h56RHS/Tya4UEGhXJcFteUbD6R0wyv
	tFvnVaporZBRAyxv01xmmPzzdxdZSkXKsx6ckITU3NMsFF4076aacYgm/zsHyZI4hBXa3FX+FFE
	UuILY2JFONs+LWjPaCb1Cb1rs65VyUpn1z37ab/jEkY9KISMTGYAbPrdHHTTbJEZyKfVS30lxL3
	VJrvKOfTkzvwJ5g/AJXEyARhr+zyoTxZK1bTRHtOfOFVJFhxUjyJYUyp1aocrbkBoDqa9NYS2ZC
	j50mLTI
X-Received: by 2002:a05:690c:30e:b0:8b5:6a79:6290 with SMTP id
 00721157ae682-8b919201c0cmr13705197b3.36.1798032828641; Wed, 23 Dec 2026
 05:33:48 -0800 (PST)
X-Mailing-List: selinux@vger.kernel.org
List-Id: <selinux.vger.kernel.org>
List-Post: <mailto:selinux@vger.kernel.org>
List-Help: <mailto:selinux+help@vger.kernel.org>
List-Subscribe: <mailto:selinux+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:selinux+unsubscribe@vger.kernel.org>
List-Owner: <mailto:selinux+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <RzX6GChTx22x88vpi3kWYTBgzUiK_761J-b_FESeUZAdAh-EO_Slqtzi6vZ93uNVwgbgSZHi7vyM2cM8JIDjJeOoKq-8udDjdZBjuCzEowg=@pm.me>
 <fcCPUKk7E9fYSYnJ21CCizei4SALJaHzIz0lnQ6A4wm-bZgSHNMZ09qVBbEe4fSGbtRHlZHkrNAc0b9OEazWTjhx1rPQqQn1eoAru7YaYZ0=@pm.me>
In-Reply-To: <fcCPUKk7E9fYSYnJ21CCizei4SALJaHzIz0lnQ6A4wm-bZgSHNMZ09qVBbEe4fSGbtRHlZHkrNAc0b9OEazWTjhx1rPQqQn1eoAru7YaYZ0=@pm.me>
From: Stephen Smalley <stephen.smalley.work@gmail.com>
Date: Wed, 23 Dec 2026 08:33:37 -0500
X-Gm-Features: Aa3M54qAGpcLc-Sq1yBfSAp-hrCE8Tt0lZNrpS7ilVMUwipFZOmXgmPKN7LVCIs
Message-ID: <CAEjxPJ5VanwxcLshaCNdFq+j=sj_ivNrb_Hj=wJ2ORE1wd11KQ@mail.gmail.com>
Subject: Re: [BUG] libsemanage: failed policy reload leaves the new files in /etc/selinux
To: Dennis Lamm <dennis.lamm@pm.me>
Cc: "selinux@vger.kernel.org" <selinux@vger.kernel.org>, 
	"simon@lime-technology.com" <simon@lime-technology.com>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Wed, Dec 23, 2026 at 6:11=E2=80=AFAM Dennis Lamm <dennis.lamm@pm.me> wro=
te:
>
> Sorry, I missed that this is already on the list: Simon's RFC patch from
> the day before covers it, and Stephen confirmed it there:
>
> https://lore.kernel.org/selinux/010101a297cc5886-c0311165-7058-4211-b00b-=
7e2bc32a84f8-000000@us-west-2.amazonses.com/
>
> Please treat my mail as a duplicate. The only thing it adds is the
> secure_mode_policyload case, where every reload fails, so semanage login
> and semodule leave the new files in /etc/selinux on every call.
>
> I can run the next version of the patch against that case on RHEL 10.3
> if it helps.

Thanks for the report anyway and for noticing the duplicate.
Until this is fixed, a rebuild without a reload,

  # semodule --noreload --build

installs the files of the store again, and does so while loads are
still refused (tried here: the installed policy and seusers match the
store afterwards).
