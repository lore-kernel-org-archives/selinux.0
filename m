Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=23.251.234.3
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796893616;
	b=0mQPO9X90Ru2wN8+CUm3pbup3rNjTsR9AVoH98r9r61SXslOKB2hHKi1HoPK9/UJ0xhG
	 CG52aOADp6+35IPWgCprxlLl/ockixu7r74ZklHV1kuqvpqgJigrKcOp2YfaHdQtl8dSo
	 u28xp2svg1cTAa3ay+gJr8E+LUCchuGdv4WUc/QDaNgvH9gXFo9Vw6klhb+GaZ0AdYx3g
	 V2WIIVV+delppi4exMDi6lvkykV87a85NkramZ6kpFAM7ufE/bfZM84gUhKVjlUL+F6qf
	 1O5Pjg4ji6CdrzLywUZDS0DeiO6bexITWwwkw3z6a1QOcLFZaR4WpKXrUq/Lx4SMMBw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796893616;
	h=DMARC-Filter:DKIM-Signature:DKIM-Signature:From:To:Subject:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:Message-ID:Date:
	 Feedback-ID:X-SES-Outgoing;
	bh=7YH9Nd6vXymcvKsFy89C0aJsLWoQmM0W/2eRIe1Vdnk=;
	b=cv2C+mbUOEnvLqqm3Z96xt+QA04l19OkD04qYHdv/HrJi282xNWBUkcY6e9mjlYurIMH
	 kMKK76kdefWKuJnGQVqvrci2r3wT4JtUuy6e0Di9l0SyJW+cd8xrwYRo30KI/x1N8yY7+
	 R7q7zus9UWUukxLeb7Uk2nQUcH3Nh1pJs7qp7ir0hM5IqOzhqqp9Ixxx+NQm3AeuufYX+
	 +KtCcs69URbhmrNwSYHw5+WT9U9T89TZuBdIiitbvVbXa9aI6zJsvfxAJbC6q1cJzLJVK
	 PK0ZePZQZi4FyO2HOt4+Qk2aBf/ZB2aNcon8+i/7pIL8ZMDWb6yyaOJCf+19uY513Rw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=chinamailservice.com;
	spf=pass smtp.mailfrom=ap-northeast-1.amazonses.com;
	dkim=pass header.d=chinamailservice.com header.i=@chinamailservice.com header.a=rsa-sha256 header.s=dhsz5z7vkfw4ydv63ebsk4cxzpnfwm3n header.b="gOoQr/oH";
	dkim=pass header.d=amazonses.com header.i=@amazonses.com header.a=rsa-sha256 header.s=zh4gjftm6etwoq6afzugpky45synznly header.b=D1dPyZVb;
	arc=none smtp.remote-ip=23.251.234.3
Received: from e234-3.smtp-out.ap-northeast-1.amazonses.com (e234-3.smtp-out.ap-northeast-1.amazonses.com [23.251.234.3])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 35F91606A31D
	for <selinux@vger.kernel.org>; Thu, 10 Dec 2026 09:06:56 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 35F91606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=chinamailservice.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=ap-northeast-1.amazonses.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=chinamailservice.com header.i=@chinamailservice.com header.a=rsa-sha256 header.s=dhsz5z7vkfw4ydv63ebsk4cxzpnfwm3n header.b=gOoQr/oH;
	dkim=pass (1024-bit key, unprotected) header.d=amazonses.com header.i=@amazonses.com header.a=rsa-sha256 header.s=zh4gjftm6etwoq6afzugpky45synznly header.b=D1dPyZVb
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/simple;
	s=dhsz5z7vkfw4ydv63ebsk4cxzpnfwm3n; d=chinamailservice.com;
	t=1796893615;
	h=From:To:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:Message-ID:Date;
	bh=7YH9Nd6vXymcvKsFy89C0aJsLWoQmM0W/2eRIe1Vdnk=;
	b=gOoQr/oHse7xYfPcfHlX2CmayOIP3SpU13X0gV3B15Swjrm//wHA9JPc/AzF2ULg
	Z6yzm0WORjvhCCugRyR9gyEaFK9EMIjsP/78qvvqwMmPyyzM5O3/Fr6ZN7hQluWyL9u
	EMIrCO370SC75XXbrz/6m7Ai/IlywglQrzc1RMMwlhxNLP+hk8bxnTuHHUoXVnl8Bu2
	wt1+0aP6zXLFg+aAV5G9uoLa1Ze8MsB8EYb8gpQYXJHpFqggtpsrNi0EmEVt+2tX6eH
	k2ZmiklvVVdVm3GkZyBsepLdgOP8Iq8mTfjNFcbPOLmDFkDpc4sC8gga8bLwjH1ByLh
	OlH0zoct+A==
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/simple;
	s=zh4gjftm6etwoq6afzugpky45synznly; d=amazonses.com; t=1796893615;
	h=From:To:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:Message-ID:Date:Feedback-ID;
	bh=7YH9Nd6vXymcvKsFy89C0aJsLWoQmM0W/2eRIe1Vdnk=;
	b=D1dPyZVb+qf2AT6iMAmLpAI7peH8tB3N/1Go4aibN7OvINA22HmFypivicI/riik
	Yihi5XDcZ/I74B94KLKx+tr/5N+r5vEa/Piy1SqVi/M1lOqKrY0dUljQYJl5sW7xQGC
	jgi/oa1/2YDdH/zOLYQ0HcX/mGbdHYLpao0Aqdys=
From: Customer Care <care@chinamailservice.com>
To: selinux@vger.kernel.org
Subject: =?UTF-8?Q?Scheduled_suspension_of_your_AWS_account=E2=80=8C=E2=80=8B?=
X-Mailing-List: selinux@vger.kernel.org
List-Id: <selinux.vger.kernel.org>
List-Post: <mailto:selinux@vger.kernel.org>
List-Help: <mailto:selinux+help@vger.kernel.org>
List-Subscribe: <mailto:selinux+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:selinux+unsubscribe@vger.kernel.org>
List-Owner: <mailto:selinux+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable
Message-ID: <010601a25f34a39d-931324ff-57d6-4873-9388-caac3acd41fc-000000@ap-northeast-1.amazonses.com>
Date: Thu, 10 Dec 2026 09:06:55 +0000
Feedback-ID: ::1.ap-northeast-1.Ft7eluOYmSKQUkTcnI8PM+9Xat6Asi8qc1bS/8WgUkQ=:AmazonSES
X-SES-Outgoing: 2026.12.10-23.251.234.3

Hello,

An unpaid balance on your AWS account has placed it in the suspension queue=
. The suspension takes effect on 15 December 2026.

Sign in to your AWS console to settle the balance and remove the account fr=
om suspension.

Kind regards,
Customer Care

https://us-east-2-suspension-notice-c529.s3.us-east-2.amazonaws.com/account=
/suspension.html
=E2=80=8C=E2=80=8B
