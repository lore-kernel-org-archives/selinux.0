Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.42
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796997773;
	b=LBEb+w868hcbStG1QVllCF1KQuwBEpxikDdnkEGefwJMtG3ynCM9tDd/aOMTo+k4/PVD
	 QEhmQa/9yqkamAEyrw3mpqRSwd1IwNXNtJQJ+XBjXfVEs36u023l7p5/3bjA4qQpdMbs3
	 aDBCQCw5BEoPbJ18IcoEByfGf/EOv5GR1Pkcq2szZJY0Qrq6maCrDBb2lxYhioDkX1Ffe
	 7tltMkZBNUeXLo3gPO2FC7jkVJkgi9hVExNANq8gilRax9gO/ZnqhLU/U6G2glarSXe+D
	 KBDrD81ZYc5BQZvjRi1VEueAobMqcpjkcPEXuYZUpU+kM7CXIbnxzFCH/W9O4ia6wUw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796997773;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:MIME-Version:References:
	 In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type:Content-Transfer-Encoding;
	bh=AkCR9NrP+x+0EYpycLIBtDgQzCm2uf1VFF/+g2Q9Gmo=;
	b=1MB5YWH03x5dHebjiDMZ1cB2/YNGcCv0kDX5TUqKJYPk5nDT8fBW+S2xONqtGL5BWDdu
	 U3cOF/ln1h6EaIpmU8et2G1A9CvufTso9dDnmH/aOGDLSQtvHlf+qFDi1FnQGUFQNgVJN
	 rw+wM0C7zpO3DHV/DweM6Z97VH3UJWvL6sAl2wFAfauThJCzNQmnxqAphQUL6CcWqWBcW
	 YrzixvGPy2/nOfM5qO7XZBTUYLmlK9S9LvQ64HElprcS2O83POrmdmWu4ViWyLh0MZ0wU
	 JDJcOIB+9GdhrZIk08AJSv/lf8QbIp8+kzl7EbqpUJAYWxfa8H9tS9ofGnmsGjhNdwQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Oop694l+;
	arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.42
Received: from mail-yx1-f42.google.com (mail-yx1-f42.google.com [74.125.224.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5D80D606A31A
	for <selinux@vger.kernel.org>; Fri, 11 Dec 2026 14:02:53 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5D80D606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Oop694l+
Received: by mail-yx1-f42.google.com with SMTP id 956f58d0204a3-67df3b1ca06so958545d50.2
        for <selinux@vger.kernel.org>; Fri, 11 Dec 2026 06:02:53 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796997772; cv=none;
        d=google.com; s=arc-20260327;
        b=mLB22lNioJf+moDISkRIGg1DJ8UIGcGJnjTmOvnZFRzXSHAvx0v2G7Vhczteo14k0d
         6dkpTj2dwNRJoPWpai70GkiJCu5KHREd2gfWg/1EBiXlihEN33tnF1RS6WNX2VLEVmxX
         F5PYbvhYsFueXqxwu2WNz8svnqHk0feiGGtwJPeLgd2hyVdlbJWebJh5LweAFdwBZmV7
         xzp+Yfi5Wg1+rr+uBnQAcILihTJSPXXF01pU/YNKpeGwM8U0Mz0i3RN8LlNag8oXvSp7
         UXzD/dFAReA6vQVqmewnyuwb/idh2FCDfjhpPqjtGbFCureTnY4xGGUd7XoDWcVSvZ5c
         1C8g==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=AkCR9NrP+x+0EYpycLIBtDgQzCm2uf1VFF/+g2Q9Gmo=;
        fh=oY3YJwlQJe6qc1tfsT1YP2sL1SDhL9BUcCb87gGht54=;
        b=fU5Lq0Wax4s6AOseriyFInXrj8XzpDDximtOFUPp8L17M233F8GHnCy6HQwY8phU1j
         aKki6fh7mu5kGHqd75PMagIGxbH7sIgAc39hwHDCj53QGmPjnxB5xoVC+lAfCHAqk0wR
         upqlEltHJkdSEdm6A7OgHYqbsIQnzwkC2Hdin/ddfTmclsQTjSi6vsOiV96QCJjUyRFJ
         kZ7Ebh/oYMO1Aa6At9uC8GxzlpmlfOcYLM1yyI+HQS+AUpL6QUkuxmtLAzpeXodrgrp+
         xtJKxG8t1fsEsYb9LvNCbWBQFGmFBCmNSe0co7XECkalMQcWzI8H0mMpG/jkVr2hmdtP
         ujlw==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796997772; x=1797602572; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=AkCR9NrP+x+0EYpycLIBtDgQzCm2uf1VFF/+g2Q9Gmo=;
        b=Oop694l+04qom0+ZTWYym9H9VHhZemFnvBjJOKwaC6b6WdVljDF7/gltC8XVze3MPe
         41DJrwHoo+VHTH3ZGR5O7GZfMlrDqeNXc6rpzJ7qtY+4wut4LtAfh8SOBfOkFXtWOc7Z
         GD21cZBx3e27QFnIHQu5xqJpcNnvQN78ZygdSeR/A8Sb3jPe79AzLslthjl3PpaUiXzC
         b/bXtbdN45PBEAglXII1dCQhofqDhgUQGUhD7EyamvQNd1ja/htr/mj1FthB2BqwjPMv
         I8UUOZezEo3yNtTkHUA9T/fziOu4YhTv7Z/mKIRlSeoHHA7j+BUGU8VPgkOM9iWWEyCJ
         TFbA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796997772; x=1797602572;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=AkCR9NrP+x+0EYpycLIBtDgQzCm2uf1VFF/+g2Q9Gmo=;
        b=rFNmo//9UNsbF/hXTx3CKh6hR1h8mMsZ1iI7peJcfHO3LNOffsqcge/hoMknWRX4Gu
         qcdn6kywE3wTl1vTz7yrvXzUC8we9edM6ioLdP6f4kbkVmMcPFq/i906x6diRXd5n5V2
         ywMpdpEmE5tK6jjlQ31/PsFhHctVqM2dOGwBoKn6+rzB+wQ9NQLGa+WurhAdh3r7V1OX
         EoR8C442r2tcdQj3+RFWu+QhmgWKnuLvy36/ifHeCeVPt3WQfHQVGjALGIlkI8DA4PAk
         OmI1FYcDicQbOohy0+c0npjLQkdYksc0Nsvm7tNvkwSUQDFBJuLpm8rYaIDL6k2nOWxN
         YarA==
X-Gm-Message-State: AB4q+uFbqnSyabE/5vWU9xVMLuI9kGKhYI0sjvDi8TrIBHhc67rODnzf
	8ecL6R/bxcHeCFiVKM6Per0VwQz5OWzjaBHnpXTunKu8jC6aipjRrI+Yrv6KGNUuDh/9A6H3eVa
	QYQbJgCWmrqm7th0gnxrMFAKJZjrH4pwCBMOi
X-Gm-Gg: AZFdTZf8uM+DWvGY2eFT7H2a9LUz2CtgVX2baVkvTdj0dRU8gTG3pmDEUYVDCqXcwg9
	xE065s65xeafpm4mbZ9A2cfVyJppVYDzfC2CPcVT6qL58ooPlQGvMZ3Umreh2KGpnfYAxFPpqDO
	hV+sbZpto7GCE/1KHD/+LQEx+h/8FobP2NXSds8AyFKKeA6TaVjUzaCrKkduUpz3peKajoX4A9/
	RFiGBTLczGgeuyXju1EDsQSzTeYV7P1Pofekye2sp0A5HtIN4m4pKbRX8dpI0xkieHolUL80RG2
	fPjqjXNQa3LrkgS89RQfRAumhJKwgrQlmhBJTHfAqLX5yX0UwTHJqbcJkyJuhTvMkRDXAenpqeT
	7/55iMaZO/1oWIm5habKTYR0PmzG+cTGNpUcURsIxxh6+BYBb78lEblpa6jJZKwEJ14N4wgnung
	FwB+PBwcIKHklmXCdUv8nf87YuVg+mHDskA/XWr6IoXmxPapUF5p7mYhxb03AvNAzUSB5gg77eI
	0YDSG3E
X-Received: by 2002:a05:690e:1916:b0:67d:b898:4b38 with SMTP id
 956f58d0204a3-6804fead6ffmr1718863d50.9.1796997771420; Fri, 11 Dec 2026
 06:02:51 -0800 (PST)
X-Mailing-List: selinux@vger.kernel.org
List-Id: <selinux.vger.kernel.org>
List-Post: <mailto:selinux@vger.kernel.org>
List-Help: <mailto:selinux+help@vger.kernel.org>
List-Subscribe: <mailto:selinux+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:selinux+unsubscribe@vger.kernel.org>
List-Owner: <mailto:selinux+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261210200554.27967-1-stephen.smalley.work@gmail.com>
In-Reply-To: <20261210200554.27967-1-stephen.smalley.work@gmail.com>
From: Stephen Smalley <stephen.smalley.work@gmail.com>
Date: Fri, 11 Dec 2026 09:02:40 -0500
X-Gm-Features: Aa3M54pfIH6A4nU8aqnRykxlvF9LFU5YsrGgPtX78xgVgG9tzmhmb_MvEafGMnc
Message-ID: <CAEjxPJ7VuzQ7GDAfL8jKvv=PJ_YD9-=H-T9AHs+uvvwN6wcjJw@mail.gmail.com>
Subject: Re: [PATCH 1/2] newrole: omit the rejected context from the failure audit
To: selinux@vger.kernel.org
Cc: plautrba@redhat.com, omosnacek@gmail.com, jason@perfinion.com, 
	jwcart2@gmail.com, cathy.hu@suse.com
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Thu, Dec 10, 2026 at 3:06=E2=80=AFPM Stephen Smalley
<stephen.smalley.work@gmail.com> wrote:
>
> When context validation fails, leave the new context unspecified in
> the audit record. Keep reporting the attempted context to the caller.
>
> Reference: ANT-2026-A1B7D9OO
> Signed-off-by: Stephen Smalley <stephen.smalley.work@gmail.com>

This series is merged.
