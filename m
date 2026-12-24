Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.167.49
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798115730;
	b=QDzBQxm/aiwt3x1b03Ak1zqz1InR/Q+sp0DKwFc2+GaS7ggR9iJPigNaLOJQ1WCFBSsG
	 li2eSOvS55W/WCHip/OmR70GvdimlBSkWnZikD2Mv31HSxrAvxYdRN4daPRjSVbdEp4Ld
	 yakNgPVQnRGPgFW66NQNs8ndb7+z3L2kTdpLuu0T5jeV22pLELDk3aR2SxWga2UQLe/po
	 0jC1/7d+dWeqXNO4BfJF1sJhSZe8EUk3l+OjfqXBMzFAELO5jRsoaghDeTv79reaIHIEd
	 RvjE0FuJZ5/q2a1cmp6I+OWFoKE/IrymuCWoTX0xv1LKBOlpmZp03UpXFZUWfYUoAZg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798115730;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:MIME-Version:References:
	 In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type:Content-Transfer-Encoding;
	bh=qXBgnTTYW/9JxQJrOryasXlrUSttOd0zovkWjYqxrrQ=;
	b=UY6kSJEJOv2qr8fldfgrrk6ykMtiUwT9gIGJUqWZSHS8pq3zjnxrpjEKlKLBRB924fYQ
	 PxmCgZpSFEdd+ZRSwvbGE37WQLMAenmWFdzUUpaDB78GoakWs2Q0Jw20HDUC8JvRJLZeP
	 kD8NG7+DEIYPPa4U06QseTdnWpT4W6Yd7Ja+4rEf6J8+m7HmNMGi/B/b0kZpmjNmHIXe3
	 fPwCoze/XNC6/nfJD1mYDC+h1CPIbdy30UuRsbi9ufW8nSwzlhOjb0mdsQ3/5ddZHxWk+
	 F3VgeAwlOkvC9fxuAsP+tOy0+PXwT/qeGIV05HBsDElsL/+JbaD6HvFsxpikwH+2xIw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=lime-technology.com;
	spf=pass smtp.mailfrom=lime-technology.com;
	dkim=pass header.d=lime-technology.com header.i=@lime-technology.com header.a=rsa-sha256 header.s=google header.b=P1NwdNJP;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.167.49
Received: from mail-lf1-f49.google.com (mail-lf1-f49.google.com [209.85.167.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A41A0606A31A
	for <selinux@vger.kernel.org>; Thu, 24 Dec 2026 12:35:29 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A41A0606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=lime-technology.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=lime-technology.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=lime-technology.com header.i=@lime-technology.com header.a=rsa-sha256 header.s=google header.b=P1NwdNJP
Received: by mail-lf1-f49.google.com with SMTP id 2adb3069b0e04-5c5cc57c6cfso869612e87.2
        for <selinux@vger.kernel.org>; Thu, 24 Dec 2026 04:35:29 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798115728; cv=none;
        d=google.com; s=arc-20260327;
        b=ae1krGFag0joX2VqtTRY6MeLvvFE69Exl2XCp0h42xc+E3Ff7Eq9++5ZdCF3mGqgN7
         C7ZSL/Ht89y6obN7frxLdKBtF+rQP9RPvXsNckkRw1vlXtrMP0oJoa+9Egc95DN1oPkW
         yswQxhU3EoEOTYTIYqpPTSCnjQADZPdJY3WnTu16LVs4DZHuUgpDCv3Php7D/Tfb7RoI
         1hKPNF59aOTkQep+SRUChocDqs8sJHABIAgPk9Q/pwzJU0/Wd4dyL7YyjhRg3ldg1JiI
         sMMFlBGT5WH90dRA2JmFnjS9a6ueZm9F5E2+A47cs9PYyFHbFRvx7/yGxhdFOyYZ0xKD
         bb0g==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=qXBgnTTYW/9JxQJrOryasXlrUSttOd0zovkWjYqxrrQ=;
        fh=nOcPTm+jzSpUJDDJhvsoEQt/GcMQFmPB1BDsWNtwPZ8=;
        b=VNNwEU4BnkO/lBIxhNCr/0YG1qtTOGibs80Nc6P76bQgrOqmlZC+eJJguk+GQzsGGR
         rDzsWkcP1lOcqpZIqgOGIONSPwlHUr96SrR/Vqej8a3uf4Mzw7lYRVZNgw1J/bfLEj/e
         nHM1aBGN27AZdIV+RNIwds89bYL/3e/mqh066Y9Uuw6oqmq5hwMcjHRZhMY0bE7eJ8fr
         ysxDRLxNQYp/4xYCHG5tylhyNYCzHSkfzsvh2BDEn+LN2pCqbakZBGQiAMbzNnfI+PtB
         2Jivvoc/hCG6PXaS2rkknzh1M5sxX7LOcUSVG9/K2NJi3cfHZ7IoIJjNxzIdjM7cGuqj
         lYBA==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=lime-technology.com; s=google; t=1798115728; x=1798720528; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=qXBgnTTYW/9JxQJrOryasXlrUSttOd0zovkWjYqxrrQ=;
        b=P1NwdNJPd2DdWEASOL1QSHbOtU7rXQQvzI59560DKkYUILxm7SfFOcvBr5Y5ukHdQF
         Woo+blLzFcLIf6kW3A2p4GHGpcW9wnlEe62FWSgUxnguIUXFjxpq3BCntDBuV8fH8oTZ
         seR1f7gbAgaqTzFWReQFPb4GtlG6qk8a7bTTk=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798115728; x=1798720528;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=qXBgnTTYW/9JxQJrOryasXlrUSttOd0zovkWjYqxrrQ=;
        b=Ka2EyzZYrBxNbapO6R4ZrIcJNV1GpotG36qtVomsK37/LxOUplTivmAh5vURE5ZGa1
         aKIoesb1PnvJH5x0cFalLTetiZCtU3/eR1LjCnXxMh6Dafpmldd3yF4zil+S61FveqeE
         IOwD21da7/s8C/cPHt3iRtj741x98mAoAu4cOlEwMZTAUGzrf/DCVDuq2Hj9ZenB5fK2
         rooGfiYRP6yWIWXLzyMK6slF5gd0+ol3lQ6K0qfGeGepIt4YLiKeUEFZkiDcme3eioxV
         EU4zn3xLF1kK1ct5XgLmmpQgYRs5QXGTYtbeIqGKJ7WoZnGkJhCGXexj2BRl3IfqTjKf
         f/Hw==
X-Gm-Message-State: AB4q+uE81DV2BShcELF8deNdNd8kS1z3ubtbf7MJkZ0hVkGIpDy44A1g
	pO7DWaAtN0g++krQjrOqPmWPNFpxdVD0Y+oMdnvnwfU3QnewdzbEpleM9FytMTaG5R3bPhdElRW
	OzkTrXpKI/3tGtVHas4Cyz0fC0QSiVDM3NKGbejGQHw==
X-Gm-Gg: AZFdTZfvyPMfgAeuiPjzWvkT4lLoks2sFP+/xAq/M/njZDVKr9y/0F4/A5uHhCDLhtO
	6Zj6ErxrEjMXwdpl3gWV8ua99l9oMTGQ3iPZVF/CwozJ1b2U8JHWI+j/lCr6TNBPKRCFcgY0RBp
	HxVUjcXGInvWJ8Oa9LgQfPfzse9fiYscWSBnuw1855/6Fyv+ddKl0337ExW+pJ22O9Kw7fos8E1
	uAcm3OWHvhpTItaHu9edWZPLn3P4SAtjjaKE+DHsK/dQDT9jiq1Xo+WcDYZdr7wsDr3P2q+obmT
	gPf4GQl03lv1ePXO3YWATERMRRGUvy+j7KmDOnwo4VjViOmkNRi/8YKaPwoVvqaS+OX4TsMXAMG
	7uu8ssOL6HLT/B4TmCgZHrCES37di7mb3lIRhhUgSM5u+cuGb1VPwN0kkbL9DuhdC2BmhI6g12n
	Q+xd82bKa3Pd42pfLaG0vLEnDk4s7ecfT5InhllBX6a+b5kXRdgg==
X-Received: by 2002:a05:6512:3055:b0:5c5:aa56:f85e with SMTP id
 2adb3069b0e04-5c5aa56f911mr1923050e87.49.1798115727744; Thu, 24 Dec 2026
 04:35:27 -0800 (PST)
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
From: Simon Fairweather <simon@lime-technology.com>
Date: Thu, 24 Dec 2026 12:35:16 +0000
X-Gm-Features: Aa3M54o0m8RwXlxzJMBJUsQcnDJZlbAsxyli-KgPuvQxG2zD09DlsQzY2OAUowo
Message-ID: <CAPxC5eEPV4FTK=fyLPrVV=pOLOpsgO-fivKp1cCiosKJBERN7A@mail.gmail.com>
Subject: Re: [RFC PATCH userspace v3 1/2] libsemanage: relabel the destination
 after a successful copy
To: Stephen Smalley <stephen.smalley.work@gmail.com>
Cc: selinux@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Hi Stephen,

I have sent the updated version of patch 2/2. Please feel free to
merge this patch now or wait to merge both together.

Regards

Simon.

On Wed, Dec 23, 2026 at 6:09=E2=80=AFPM Stephen Smalley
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
