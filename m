Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.219.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797473329;
	b=wMJvKDmFv9dUUmUw7p7SYLgbHWrJ1PhZhy08BgN2Asp+OXXyOcM4Jdzn5EEObd4jTOac
	 QvBx5fISPamcAhiqOhkrqjsJk5bGXq1289OlFzheD9qBvqECaBt+T67b0QT3tFqUQocx+
	 kWxAJBs/jZ1lAE1j8umBUYx7iVLlt7ZcPn9dJF42eEPmMv4nqwjLkxxAFvGV5G8tslvYz
	 jb3AkqHBD8VbAw9uHQvC2ynmmVxU1YmcgZYWGdb9Ozpi4X+wQM7o/iOl4rZNO3P2Wgd89
	 +cfRSa5hyTYTCgAJt/tt1tBJa0fWXQq4pFhJ9pUwVi4lQMo+7vwEKy7BrUosJ7qgUww==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797473329;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=KsuOPOc76cjZwp66PKw1UPIam7knUduGhYqgU9ZVqKU=;
	b=TKPTsYd2YvDk41OnhiBp62TXdKNN4MHazay0haJCjeqvzycQ/6u/1A2DZKKyjLmtcpuK
	 9iNmgs9LceIc+X4qfYg01G3m+mL5Q+/F5ogsLr1A3dKthiqEFvfwBzRrB+otYsci6xMBc
	 Gl0imW/ZGT+jZe1dS/kOMnNwAJXAV//dHp2Uv92rZWFMmjHKrmIkIdippYgsPtc07glHw
	 NmDTt7Efb27jdIU/ObWQn+vs9bFZ2DA015xo3j5J0FyvWNBsPqbz4H/YnbNQMFAZJgIGi
	 Y1UiyJca2y2sAFxGnar08N9Z1gFwdDOL2Y33AgpIhKVbnuW+Vv/S8G4SNg3dsUxDeXQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=ieee.org;
	spf=pass smtp.mailfrom=ieee.org;
	dkim=pass header.d=ieee.org header.i=@ieee.org header.a=rsa-sha256 header.s=google header.b=J+MydQo8;
	arc=none smtp.remote-ip=209.85.219.42
Received: from mail-qv1-f42.google.com (mail-qv1-f42.google.com [209.85.219.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EA05E606A31D
	for <selinux@vger.kernel.org>; Thu, 17 Dec 2026 02:08:48 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EA05E606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=ieee.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=ieee.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=ieee.org header.i=@ieee.org header.a=rsa-sha256 header.s=google header.b=J+MydQo8
Received: by mail-qv1-f42.google.com with SMTP id 6a1803df08f44-9243be03094so1216506d6.1
        for <selinux@vger.kernel.org>; Wed, 16 Dec 2026 18:08:48 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=ieee.org; s=google; t=1797473328; x=1798078128; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=KsuOPOc76cjZwp66PKw1UPIam7knUduGhYqgU9ZVqKU=;
        b=J+MydQo8K/I3P21J+PrOIt9QiSjidjNiOtslGoWQMMq52zjgiljQI7Sd3mphFsolqJ
         SnaH+XM0rISUDmucsHBObdL5ASTGbQQvigTiGVnKERhTJ60jLdX9O5yiTht60Ny8dxGg
         mc+esSYdnoOMrghfCZ3iVuBep3AR4Y7W80BKY=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797473328; x=1798078128;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=KsuOPOc76cjZwp66PKw1UPIam7knUduGhYqgU9ZVqKU=;
        b=R2RRBNMn2Ng9BowOoWwjIfuQvwilypd6p5DQ/dvLprImx+HNN0VWIh7Vi+sjJW0efh
         /Q8RPor3Q2C+BLwnDjoHAmzqlvceYGB8mbR5t5D94kF/Sm8mObM90HWAHLPOMePo1yJ3
         41CviuwN2QwdnuJwuQvU5jvXrY4XX58O0EC3fAebYDexrr2jENd07L10wmCPpNou6Jie
         3ITGS4k8Cp90s+1G6phF/KIvd9DBTrUSmsd2xv65yskVdCE1z7uwrnsVnVBMLNxw2hzP
         /f2dHMpNnVso7dfKr1MN1PwyqZi3Ye2q6J9TaZOTbIV5zY37wi4mv7iETb+gPCr4YRJR
         Lc4g==
X-Forwarded-Encrypted: i=1; AL+hErGXKGfQJeZenaES2EhQTKAaYh0P49Zb6jnwwB5fQguIIEjjrn3aE5RFMVfUdSBZGz7gjs7UgAgs@vger.kernel.org
X-Gm-Message-State: AB4q+uGJqyR0fbfR4JnibxF2DhmJ6AU2HmXn2skii3TOcGhDIy1qoZWW
	ymzhs0zK4gTrNGEO6T8Se+19GZDXo1r1o5TfZTjQT51XJ21JjPSu2fl+HphfpHVcMg==
X-Gm-Gg: AZFdTZc7ACVkMJ5vEdEnKbyduehkutzFAIcNqdkXfBYp9K5iaxd2q8Tsr5k/4MloG8U
	WIbTN3CT0wTLNL6r/yYXGhdYky08yEWbJgspJ70Kgw6L+JjZZ04fJWXA5g6xMyjC0Jt3umso3LO
	urnpeQLQjDxCAnsZKFbKbGPDLCppo+hpbpnV+aQ/+VI16KxqFZM5Zhulsbw9r0TzA+09ImFXsfV
	7oLb+moYy0A7pbp+FIBwojhVq52189D8wVwwTCeS16OuQAxBi4v2NLjjjxpB5GFM3CVFxdFGEne
	kZSS2sD8rT/U/nmjEe3eZM49zK1A8nE3U+DUEXD8cVjbUseCWJddmtpt/7dRjs6VbdnSxwckufk
	VzLitGmV+eXh6d5m3ZwKHcF15VLX2I+Uvq9mrtjSq37uqMQPOuOwGe8xqIcEt6bwWxtUSpn3ngn
	8IRhhOW34c63ir38VXejj9VI1iyjJwjO1iZRh8rIJHR1R3GW+0Ew2SzDsAcH6ZPQFNroyccNdVu
	9WPik2ZQ+cufwfpESMOUrO6eLrRM1hPRFcJ7Z2o8KsFzg8Pjn9cD2D9APu64zkxCL5KvuoR/l1c
	r2Bi6mgtKGpCPtsslrKY/g7KyyTxhEvnV3cupAvmiq9+XGAJPT8tG1RzG++9Sgi1Z0KupYFQKIx
	REs58bqrBKUqlg3JK9Xj1iw==
X-Received: by 2002:a05:6214:242d:b0:924:498f:65f1 with SMTP id 6a1803df08f44-924535fea63mr7315066d6.49.1797473327822;
        Wed, 16 Dec 2026 18:08:47 -0800 (PST)
Received: from ?IPV6:2601:145:c282:5650:84fc:67de:571d:eaa1? ([2601:145:c282:5650:84fc:67de:571d:eaa1])
        by smtp.gmail.com with ESMTPSA id 6a1803df08f44-924357fd35fsm33234536d6.23.2026.12.16.18.08.47
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Wed, 16 Dec 2026 18:08:47 -0800 (PST)
Message-ID: <70066c8b-019b-4a7b-bd65-0fb0e59e2cd6@ieee.org>
Date: Wed, 16 Dec 2026 21:08:46 -0500
X-Mailing-List: selinux@vger.kernel.org
List-Id: <selinux.vger.kernel.org>
List-Post: <mailto:selinux@vger.kernel.org>
List-Help: <mailto:selinux+help@vger.kernel.org>
List-Subscribe: <mailto:selinux+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:selinux+unsubscribe@vger.kernel.org>
List-Owner: <mailto:selinux+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [RFC PATCH userspace v6 00/17] libsepol: add public API for
 policy introspection
To: Jan Janasek <jjanasek@redhat.com>, selinux@vger.kernel.org
Cc: Stephen Smalley <stephen.smalley.work@gmail.com>
References: <20261216225515.837661-1-jjanasek@redhat.com>
Content-Language: en-US
From: "Christopher J. PeBenito" <pebenito@ieee.org>
In-Reply-To: <20261216225515.837661-1-jjanasek@redhat.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

On 12/16/26 5:54 PM, Jan Janasek wrote:
> Hi all,
>
> This is v6 of the RFC series adding a public, read-only libsepol API for
> policy introspection.
[...]
> Open questions
> --------------
> A test consumer using only the public headers matches seinfo and
> sesearch on a Fedora targeted policy, but has no value getter or
> name-to-value lookup, gets MLS levels only as strings, and needs
> <sepol/policydb/polcaps.h> for capability names. Which of these belong
> in the first version?
>
> Christopher, SETools uses the enabled state of conditional rules, which
> the API does not report yet. Would sepol_cond_rule_iter_is_enabled()
> work for you?

That works for me.


-- 
Chris PeBenito

