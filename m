Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798056131;
	b=Gc2pgNbQNLz2pbRujMyuAF28fKCc9dHxBAAdFABJWizPrrnpeUNFMzNZtQOrPwgBuaeZ
	 pa0DiQTtN2dxCWsri4IFkBX1IyZMKHL4yIo3pRx/QSRGlTZH2OubVKTLk1lNnCRAD1kGw
	 q1z6onNgwDBX0iL2ZvFch3TZizIcgbumzJ4AqLLG4+pyf0e+8PN6uQizY9MNlo4HERP8y
	 QHWh83vW8d+UrTSDACSzEL2xRd73BhsfscYgjyheeKmxLjpFVWMp/MVQ6DpP1hxauyMbz
	 fYmWsfeNLffJYepDp2qYN+vzGG6LSn/TkNr020Ahz7STQzuNGG4Q2UtHzxnpvGmc8Eg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798056131;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=ldHI7fxwt7MJFqlLUEo0tIHkfhCh7ByFf2TsBQceW5k=;
	b=AODrrSK1yoWJkoPGQd1mNTpnZ0lnZlAbi9BtqjSWnCcxxuuQnJDg01I3g84PTSfK2DU+
	 ovFt5d7DWRzDWPUMgG4x7QKqeoGAna6JoJpcWJBPPSZ9mYllfkqPeFZUobBZa+fcdsMpX
	 R54uqfAWHuEhhx37DJlIb556nu4SgaU6MScdUcEEBryc5vBWTQ98d3FdPe8eifGxoZ8xw
	 IT6jAnJGy7ZC/iSGWa3TgPZrOi9hE428SaFrQfBeWdIAE+6ZdH+1QUWtSbTAT0TI54Ck2
	 8yoNk/1rIFWhB/sHGoG3F0tO1MKifs2RniQDVbjt6sa7lnISzqaAK48qqWMTgjoHQbw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Dw9coMsb;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 40E34606A334
	for <selinux@vger.kernel.org>; Wed, 23 Dec 2026 20:02:11 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Dw9coMsb
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 04F291F000DA
	for <selinux@vger.kernel.org>; Wed, 23 Dec 2026 20:02:10 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798056131;
	bh=ldHI7fxwt7MJFqlLUEo0tIHkfhCh7ByFf2TsBQceW5k=;
	h=From:Subject:Reply-To:Cc:In-Reply-To:References:Date;
	b=Dw9coMsbRkhhsZ/fyKRKQ5yCaUrGFdl24e4BUo9iTkwI7KkluK+dwdEXKmMNpvi9P
	 gQ3vk0P185K4dzAZVTHbsOtUCo6F+CX/ms5dStIdTnZTj4AXiXvOAO89+UqrJBNZCG
	 luU6Lh2AXxkwrk0/JvbeJ0cY1UcJNJ5yhtPy6R7T8xL7wfXULbTmw8ZIgHU3nQ3GVw
	 7FuDyykjE8cwC6v40eWVk+gxevxNv26vz5ltOXhFBNdzwD3G00lQMJotnnAuIx9MK2
	 Lx6SMgfHf8TQk1TkyDJAxxSUL4jOUI38/uajUdTJexgBMdb1EU8EBGsIyZJq+tLZVT
	 tvri7Bz+07UMg==
Message-ID: <sashiko-outbox-286564@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [RFC PATCH net-next 0/6] sock_diag: host-wide TCP socket dumps
Reply-To: sashiko-reviews@lists.linux.dev
Cc: selinux@vger.kernel.org
In-Reply-To: <20261222200147.131735-1-dave.seddon.ca@gmail.com>
References: <20261222200147.131735-1-dave.seddon.ca@gmail.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Mailing-List: selinux@vger.kernel.org
List-Id: <selinux.vger.kernel.org>
List-Post: <mailto:selinux@vger.kernel.org>
List-Help: <mailto:selinux+help@vger.kernel.org>
List-Subscribe: <mailto:selinux+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:selinux+unsubscribe@vger.kernel.org>
List-Owner: <mailto:selinux+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Date: Wed, 23 Dec 2026 20:02:10 +0000

Sashiko has finished reviewing this 6-patch series:

- Patches 2 and 3: no issues found.
- Patch 1 ("net: add get_net_ns_after() to walk namespaces in co..."): 4
  potential issues (1 Medium, 3 Low)
- Patch 4 ("sock_diag: add opt-in host-wide TCP dumps"): 1 potential
  issue (1 Medium)
- Patch 5 ("net: add a host sysctl for host-wide socket diagnostics"): 1
  potential issue (1 Medium)
- Patch 6 ("selftests: net: test host-wide TCP socket dumps"): 13
  potential issues (5 Medium, 8 Low)

Detailed reviews have been sent as separate replies to patches 1 and
4-6.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261222200147.1317=
35-1-dave.seddon.ca@gmail.com
