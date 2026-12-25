Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798168332;
	b=v4IA2kIIo8z8pKrto5Om1uDKYzUWvzgG5i13qvKHCks+bpTzuoeg8aNIkJWTww8YGTDd
	 IHJmxA+HFgVVY++JCrv6FwUJ73x0KEgm9Oe6vd/P3o4c3+CozlPTsC3FFbnPlZ6VFtxN1
	 Tll54GsTO+djdYMUM9jVcTJeWIZvGeuMQDBXPPE3uDnxokXoGipAp+ZMS6dM7HNdFOr7B
	 S2pXAWT/EmUdH6WiJBkwitxMnBMV7JPwBuqrz9UR5RzhAJcIf+buqvtztqmmUmPYfY0wS
	 6PaOFzzaQEW68FZKBfmqBHuSRMfrmDlGvvB9wd4xLzgB8AjUb87MQe/aqMJeG4W/KqQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798168332;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=6V2Sc8AG4VDbJ4QY512RCEMSz2v9iCgtAq2oQCi2x4Y=;
	b=S73wp9o9AlJ63f0PYZj2p/PTNYN+LMnV1UMjKIpq/kw1/UfjsNAciO5p9E+JoYMQG84h
	 jse+bD59Sp77Ix1ujnY6nZ/LbQlqYkKya4mgYI071FFUQbhKnQ/2COZbuRV0DAshJ5UlS
	 aQIxVJXywAinzaiNwVhU9ukAGaoy74gDPmJIXDL2TPtCYbC8gwNECEUWEEmnu6j6RQBg3
	 T2UwgQXcz3ra0oS26uTjVyCJJC+SULXUqiiJ730QvD0B66Ql5Kxt/1UP8fqQ0yXB7d0N0
	 ohMWv43IZ/nB5YMJ/hJyzcRYIbKGiBFaNNrGrpkT9wwidfMWV9UWggGU0qbvTT8hAYQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=mbJ9C153;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 90079606A31A;
	Fri, 25 Dec 2026 03:12:12 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=mbJ9C153
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 4F7251F000D9;
	Fri, 25 Dec 2026 03:12:12 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798168332;
	bh=6V2Sc8AG4VDbJ4QY512RCEMSz2v9iCgtAq2oQCi2x4Y=;
	h=From:Subject:Reply-To:Cc:In-Reply-To:References:Date;
	b=mbJ9C1538LfHnWlRtQxEEI2vPVTV8pzMTCQ7Ei+a16FK46SD9AzTqr66deGFTEewp
	 DmUZIy0J3YU3H16dwon6msl+2p9gVHtN9LZX1mlrYRZlfmvYK97RRrTyLbue1i1+0h
	 R9LTPX5w8EccYi6HptAFuDJT1EmsyywlsCqLAO8XpgTHp9dsG77du18KNQXgzEdix0
	 OXVopaU8yRN/6mXRyCUU1j1owUNjZEWGKL5V09AMKJMRIOe/P9fyE04SmfCw/bsZ5E
	 qwU/fXGe30OlROBUIXMVOLmPvN2T7L7u84NsY0ZJdfWnLeDiTk9QNIoQ9oYaqJcqNw
	 ZKqeb+AW08LGg==
Message-ID: <sashiko-outbox-287866@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 1/2] selinux: don't check setfcap when creating a user
 namespace
Reply-To: sashiko-reviews@lists.linux.dev
Cc: selinux@vger.kernel.org, linux-security-module@vger.kernel.org
In-Reply-To: <20261225024254.88465-1-danishkhateeb03@gmail.com>
References: <20261225024254.88465-1-danishkhateeb03@gmail.com>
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
Date: Fri, 25 Dec 2026 03:12:11 +0000

Sashiko has finished reviewing this 2-patch series:

- Patch 2: no issues found.
- Patch 1 ("selinux: don't check setfcap when creating a user na..."): 1
  potential issue (1 Medium)

A detailed review has been sent as a separate reply to patch 1.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261225024254.8846=
5-1-danishkhateeb03@gmail.com
