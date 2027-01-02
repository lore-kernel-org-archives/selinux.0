Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=178.63.66.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798857865;
	b=LpC8lMEb/ygSj3PaOZ2MCO1IxrIFqiw3c81/0wyGGZfJPmBGyGFaaRz+maSq0Djx1BmO
	 0fK3SU8Ul6V7QFAS9/132k+d5aWKld6tuqrvHI3PPz3qJxCDp6AUzrmYEn3wjHORge6ds
	 PlGjVsKg2CqeY1d23fK4Uj273dFiAfRvDMqu0Y5FHdox2hp1xnBUg+Q3Wt4rdrKv24Xbc
	 6bt+7FvsgXv/w2d9TsyPa/VT5DEKJfbuUg8F1VT7eZ8Lzw/mRaJuk/5NjV1q2Nn81tFYO
	 tOq+gzOlvyulI6k3ZLlomE69BatFQmmyU4ug8ZtxP+fK3jQ4om+V/bG/di3jjiuPNoQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798857865;
	h=DMARC-Filter:DKIM-Signature:Received:Date:From:To:Cc:Subject:
	 Message-ID:References:MIME-Version:Content-Type:Content-Disposition:
	 In-Reply-To;
	bh=xt5dqmAipXqBqrMvY2wTYHZq0E1xHrvGKBVQAmaWyI8=;
	b=iBjVR1abqU3Oc2kBRQxPBZeWvIHDytsYO1WFKZnhOgZdDd9xXQM4p99Xd3ZbeOnqx0wh
	 8b+8hWmCTLN/WWlYhIveD1OiqQ0Nvf/oatbevTLoUDTizxmQ663139N8ihFQCAqNBAitq
	 T5H3UGo4TGerBYNk2S1NbqncodANezhkNr/u66tSmqzJj1AnxoPnty5KZoPmkIg/wIa0s
	 PKqcAMtGGgRaaO0sa3ISy2CQSostCMKh6r6P131LWJDObgxnqQ0Vt5bbd4Y4pnXpNJa13
	 jQxtAGO+/1BG7w/2NVFziFuajbnurXAIOcAf7RyzZS3myQF459FqqfQx1eWBAFhuTgw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=hallyn.com;
	spf=(null) smtp.mailfrom=hallyn.com;
	dkim=pass header.d=hallyn.com header.i=@hallyn.com header.a=rsa-sha256 header.s=mail header.b=224QfrAt;
	arc=none smtp.remote-ip=178.63.66.53
Received: from mail.hallyn.com (mail.hallyn.com [178.63.66.53])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2D4C9606A31F;
	Sat,  2 Jan 2027 02:44:22 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2D4C9606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=hallyn.com
Authentication-Results: smtp.subspace.kernel.org; spf=tempfail smtp.mailfrom=hallyn.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=hallyn.com header.i=@hallyn.com header.a=rsa-sha256 header.s=mail header.b=224QfrAt
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=hallyn.com; s=mail;
	t=1798857861; bh=nuy959k+cGhkzvaPuOSY1vfPW88IvlDlAxM8Xpb645w=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To:From;
	b=224QfrAtdgfrMm0m9sXjCsO70RxgVd48KJK24BIlfEnbuRuVejbvkHjuKj9LXwYNS
	 lKZUjCXMExMrAYYg2fj6g64W/yvrdgSHXiJKzhw+8r+erHWoLeMT2oleUrhHKR7B02
	 KoWumhV7Wh73L8cdCyKh2B+1E5EWLY4tewpKajPqNnUlxvl6r7ZS+zbtsVEcoTn+A2
	 Z0Qifj0G2kjtHk+FxQILiAvbmkDMVf/S83FS+Zov/V0oZNLukEtcXS7tlOS5uaCxzk
	 9nvkEiVJerOJ91OM0fmtd0BZLWBmsF8k7fdUFXap8Wy9qOTjLi2RvBd40F7Yt1rX92
	 QGzSIpuh/TQ8g==
Received: by mail.hallyn.com (Postfix, from userid 1001)
	id 190F4519; Fri,  1 Jan 2027 20:44:21 -0600 (CST)
Date: Fri, 1 Jan 2027 20:44:20 -0600
From: "Serge E. Hallyn" <serge@hallyn.com>
To: Danish Khateeb <danishkhateeb03@gmail.com>
Cc: Paul Moore <paul@paul-moore.com>,
	Stephen Smalley <stephen.smalley.work@gmail.com>,
	John Johansen <john.johansen@canonical.com>,
	Georgia Garcia <georgia.garcia@canonical.com>,
	Ondrej =?utf-8?B?TW9zbsOhxI1law==?= <omosnacek@gmail.com>,
	=?iso-8859-1?Q?Micka=EBl_Sala=FCn?= <mic@digikod.net>,
	Christian Brauner <brauner@kernel.org>,
	Bradley Morgan <bradley.morgan@linux.dev>,
	"Dr . David Alan Gilbert" <linux@treblig.org>,
	Adam Williamson <adamwill@fedoraproject.org>,
	selinux@vger.kernel.org, apparmor@lists.ubuntu.com,
	linux-security-module@vger.kernel.org, regressions@lists.linux.dev,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH 1/2] selinux: don't check setfcap when creating a user
 namespace
Message-ID: <azhkhN1K9lxKNysL@hallyn.com>
References: <azbI4ydIgHV3WwhX@hallyn.com>
 <20261231222045.157917-1-danishkhateeb03@gmail.com>
X-Mailing-List: selinux@vger.kernel.org
List-Id: <selinux.vger.kernel.org>
List-Post: <mailto:selinux@vger.kernel.org>
List-Help: <mailto:selinux+help@vger.kernel.org>
List-Subscribe: <mailto:selinux+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:selinux+unsubscribe@vger.kernel.org>
List-Owner: <mailto:selinux+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261231222045.157917-1-danishkhateeb03@gmail.com>

On Thu, Dec 31, 2026 at 04:20:45PM -0600, Danish Khateeb wrote:
> On Thu, Dec 31, 2026 at 03:28:03PM -0600, Serge E. Hallyn wrote:
> > I'm curious, what is the goal of this mapping?  Is there a reason why it
> > can't use a different uid than 0 for the nested mapping out uid?
> 
> It's only there to mount devpts, which needed uid 0 mapped before v4.9.

Did you say 4.9?  As in v4.9, Oct 6 2016?  Is that actually the latest
kernel under which bwrap needs to map uid 0?

> bwrap --dev still works here without it, so no new API is needed. That uid 0
> is just the user's own uid on the host, not host root.
> 
> Existing bwrap versions still do this, so the revert is needed either way.

But this will only be a problem for bwrap being executed in a domain which
denies cap_setfcap, like xdm_t.  (right?)  Now the point of cap_setfcap is
to prevent you writing file capabilities.  That's all it gates.  And if you
map host uid 0 into a new user namespace, where you get cap_setfcap, then
you regain that capability.

If mapping host uid 0 without cap_setfcap really were needed, then we
would unfortunately need to use a more invasive version of Josef Backi's
patch series that included
     711bc24f1d: userns: don't let setns() lend CAP_SETFCAP

-serge
