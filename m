Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=91.218.175.171
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798756774;
	b=ZMOhswF9UzOOuRtFLOqHcPocUdM8YipgVGEv+DiilM/EuurXANW/ktXZSyjTRtBlAO21
	 eZDT2DITO6yPyuafzbTtR4gIJ42SYDiJLQ/lTgpXneSbwmkm+BgkE554TXnnU9ohtuOg7
	 6Iry4iRL89UKEDIbZfntoKWsuFmINWSD4FxYmxVMoVUqvadX1kS+bC5JS6iEweZzkX+yl
	 6dXB3IdqTL1jBcYuRlGmeTU4jgu/myBgI8moasH+VCNHEtETYtgg8QYDxb4zr4VyoVYP2
	 HV2wq0/PdS+Bzo3rMtuC849jnL91LqatsQiPPf9HIK0k/j1kH0znImyOzsuSPiWV7OA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798756774;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:Date:From:To:CC:Subject:In-Reply-To:
	 References:Message-ID:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=ugOUc9ZdYxXm843noxasGDfzxvBGpUuFtVWhmQ1QDeY=;
	b=PzRVjXAl7pTZbbqXnxvOaYgv1lC6G7NWY5XpUiv26+Y/k4qNk17KiwY8GGhDmOGD2P9/
	 TaApgBRtdsRKNCpVLkQ7ufdLpTnO77zd90u5t3XE9AStKniiMnpc7PYI8ctAFbrtbdCIr
	 mZhBfkmpbPmYBOWBdLfiCD85AuDqcOmUMJWu/f4MemG8l+ehvPZvie94T54y3zVuJZbLU
	 nRWZpx+IxK/3tTwdpnToV4lY1PJtBsZpPnlIxES+OwFKjqt2Nb+Vvo7bPWauHCa8IzvjS
	 bqgYWU5fz7bYWcDeZSy8+eb363vDYJTWNgfqyl9BrugS4jKG0HO+gJXOFlRvBWVlhmA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=upShTPUN;
	arc=none smtp.remote-ip=91.218.175.171
Received: from out-171.mta0.migadu.com (out-171.mta0.migadu.com [91.218.175.171])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7DE13606A683
	for <selinux@vger.kernel.org>; Thu, 31 Dec 2026 22:39:33 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7DE13606A683
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=upShTPUN
X-Envelope-To: selinux@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=ugOUc9ZdYxXm843noxasGDfzxvBGpUuFtVWhmQ1QDeY=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1798756771; v=1; x=1799361571;
 b=upShTPUNH5yqDhuE2CGC1i5lJHiLBD2pX9dJHYktWYmrgLWm0Hoe6i5aA1+/h93XCuAh4XuJ
 DkGIcRTAEZ8XyRPo+nBzf/lq3U4WXGmot/E5/yE/hkBqksrEChn4TIrc7ZYFGv2P3sH8Q1B+Ko9
 M1XyGk1W5t1+9efM/3ygY690=
X-Envelope-To: selinux@vger.kernel.org
Received: by smtp.migadu.com with ESMTPS id b9196b9f22a9029c;
	Thu, 31 Dec 2026 22:39:31 +0000
X-Mizu-Trace-ID: b9196b9f22a9029c
X-Migadu-Flow: FLOW_OUT
Date: Thu, 31 Dec 2026 22:39:29 +0000
From: Bradley Morgan <bradley.morgan@linux.dev>
To: Danish Khateeb <danishkhateeb03@gmail.com>
CC: Christian Brauner <brauner@kernel.org>, Paul Moore <paul@paul-moore.com>,
 Serge Hallyn <serge@hallyn.com>,
 =?ISO-8859-1?Q?Micka=EBl_Sala=FCn?= <mic@digikod.net>,
 Stephen Smalley <stephen.smalley.work@gmail.com>,
 =?UTF-8?Q?Ondrej_Mosn=C3=A1=C4=8Dek?= <omosnacek@gmail.com>,
 John Johansen <john.johansen@canonical.com>,
 Georgia Garcia <georgia.garcia@canonical.com>,
 James Morris <jmorris@namei.org>,
 "Dr. David Alan Gilbert" <linux@treblig.org>,
 Adam Williamson <adamwill@fedoraproject.org>,
 linux-security-module@vger.kernel.org, selinux@vger.kernel.org,
 apparmor@lists.ubuntu.com, linux-fsdevel@vger.kernel.org,
 regressions@lists.linux.dev, linux-kernel@vger.kernel.org
Subject: =?US-ASCII?Q?Re=3A_=5BPATCH_v3_1/2=5D_Revert?=
 =?US-ASCII?Q?_=22userns=3A_security=3A_Infor?=
 =?US-ASCII?Q?m_LSMs_of_capability_check_during_userns_creation=22?=
In-Reply-To: <20261231222639.161011-1-danishkhateeb03@gmail.com>
References: <EE1D338B-6727-40C1-AD95-4ADDC4967C20@linux.dev> <20261231222639.161011-1-danishkhateeb03@gmail.com>
Message-ID: <A65987ED-2928-47FC-B329-D5B2B9A7C619@linux.dev>
X-Mailing-List: selinux@vger.kernel.org
List-Id: <selinux.vger.kernel.org>
List-Post: <mailto:selinux@vger.kernel.org>
List-Help: <mailto:selinux+help@vger.kernel.org>
List-Subscribe: <mailto:selinux+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:selinux+unsubscribe@vger.kernel.org>
List-Owner: <mailto:selinux+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain;
 charset=utf-8
Content-Transfer-Encoding: 8bit

On 31 December 2026 22:26:39 GMT, Danish Khateeb
<danishkhateeb03@gmail.com> wrote:
>On Thu, Dec 31, 2026 at 07:11:17PM +0000, Bradley Morgan wrote:
>> Huh?? What does this have to do with the bug??????
>
>Nothing, the fix is 2/2. I only reverted this because nothing uses the
>flag
>after that.

in the thread which either sarge or Christian commented on, I think they
suggested a user, a good way to not nuke flags, is to add a user. Id be
happy to review that


>
>> NAK. This will have a user later
>
>I can drop this patch and keep the flag if preferred.

See above :)

>
>Thanks,
>Danish
>

--- Thanks!
