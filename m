Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=54.240.8.57
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796810367;
	b=uHcrBwxX/r7cyyCnYCwteKjUZV5yBUyNh3IX3coJ/oLrTCFzGwIFNdUyN5ueHdFTxJhD
	 bRFdpbMS9stdQzCb1GVozGcNykpSD4tbWRkY6r7vOQG5ttzwtBGvaSWBIKhjHxU/zMVJq
	 CA24lGUz/CgSmB6KiscU7/hW8vAT5JIA3UdfU/D4Y5oiDmrJVqauFp/En1Kjj8KkPZCmD
	 L9OeT00BvOGFrcZS/V18pU9gh+EyxZJIWH4k5QdhbLa8XzOh10z2Du5UJ/b4u85TkfrcR
	 M1RGiaAquh+7LajFe1E7aoN+ucX1BvcZnHktsrIyzEDexpCyaVeoIkrbIWeoOEVj7ng==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796810367;
	h=DMARC-Filter:DKIM-Signature:From:To:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-ID:Date:Feedback-ID:
	 X-SES-Outgoing;
	bh=Jzk6uWOI3ckulXMdR0DxUAtsYUtKHh8BATtif1VQBKE=;
	b=aR1CSm6eiqyAPX+OOMxNQr7pk9egu1AQ4/RVFe/XG/r/d0IPR5uabCXE2IXKUKo+O49A
	 Xaw1rlNg6gD3ZSYp18jW4ZhwfQgUi01768uuplumdV9ZAKhHdxhc7VjYU5VV5MURugKs2
	 rvWeIuh08BjzKR8Gx3CbB5PBPCQB5VK0A2NW/j5+Bex6lZyz6cTtkrkwJmlDnTF1RqAGR
	 UK/QFRMdO06a0u+/ThIS6v7QLrapifZlWWR5htrhRiFh1V6x/I7BE98uF+Fi6RnbiDwcq
	 JRokEcfaJAmxC5iW48Vg4aRUSiZbRvLDqP/+2CUClvBVRFI8rdi+gvkvR4uCQNmO+qg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=mslogicmx.net;
	spf=pass smtp.mailfrom=amazonses.com;
	dkim=pass header.d=amazonses.com header.i=@amazonses.com header.a=rsa-sha256 header.s=224i4yxa5dv7c2xz3womw6peuasteono header.b=eQ3lwW8N;
	arc=none smtp.remote-ip=54.240.8.57
Received: from a8-57.smtp-out.amazonses.com (a8-57.smtp-out.amazonses.com [54.240.8.57])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6C997606A31D
	for <selinux@vger.kernel.org>; Wed,  9 Dec 2026 09:59:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6C997606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=mslogicmx.net
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=amazonses.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amazonses.com header.i=@amazonses.com header.a=rsa-sha256 header.s=224i4yxa5dv7c2xz3womw6peuasteono header.b=eQ3lwW8N
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/simple;
	s=224i4yxa5dv7c2xz3womw6peuasteono; d=amazonses.com; t=1796810366;
	h=From:To:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:Message-ID:Date:Feedback-ID;
	bh=Jzk6uWOI3ckulXMdR0DxUAtsYUtKHh8BATtif1VQBKE=;
	b=eQ3lwW8NqPabhLVM/ZvhzzlJ3pQMoyGehyzZvwEES80eVxJ77jXQ3IGtJLuhbJ6p
	WGXA6CYWFRBIcv5d1oq2W7eF/ICq7yKmcArprRkfT0xCrrzkNjIgGmPskCpX9RKciXT
	blI+k1ch8U0RIBhwH1e2gj+xxuPgizvZN6bCTXxY=
From: Customer Billing <support@mslogicmx.net>
To: selinux@vger.kernel.org
Subject: =?UTF-8?Q?About_your_AWS_account_(?=
 =?UTF-8?Q?suspension_12_December)=E2=80=8D=E2=80=8B?=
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
Message-ID: <010001a25a3e5e06-d9473989-088b-406c-a86b-b38ec04ed9e0-000000@email.amazonses.com>
Date: Wed, 9 Dec 2026 09:59:26 +0000
Feedback-ID: ::1.us-east-1.n+24UPVcaYZJiGnc8Dt+DsYB4MesNF1Vay6PuGlAPgo=:AmazonSES
X-SES-Outgoing: 2026.12.09-54.240.8.57

Hello,

We need to let you know that your AWS account will be suspended on 12 Decem=
ber 2026 because a recent payment did not go through.

Please sign in to your AWS console to settle the balance:

https://us-east-2-final-notice-0ffd.s3.us-east-2.amazonaws.com/account/fina=
l.html?ref=3Dbilling&utm_medium=3Daccount-notice

Kind regards,
Customer Billing Team=E2=80=8B=E2=80=8C
