Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.222.177
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797450484;
	b=wkIDxEqJZOhCQUAXB9ggB8YrUj9UKwuJdgeyQqPOZp2S8XCOCb316xGoRXGciJqRiMzb
	 JwZ36rPi4sZN/fW5NwItIemc+XQi9Ugx9qwOmGrTJX8BAyWsA2OsOQSsMO3NAoR8D9s02
	 82ZgAwOwCse7gQQSm9HSh9IKZHnh8Hx2hgr1rmT5XbdlQP0EIJMcAm+j1s2zXEvO6Hsrr
	 0fTzVQxQ/awhoKl1OIJY67mPzfDqhVUpNmlsWXWTYoZ2RQKIIvPeAKkaJT1R5jBp/lZ+q
	 nyBj9daWJRJ+56nO5jIMT7w4rKGS/ldvlt0WEEBOtwkYEfrf+k/TfyEyFrq4Y8QwvkA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797450484;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=4H0j/0Ka3TNtad62cSnz0oNPhaSm3EYf5j66yGc3GKw=;
	b=LZeT0+lSbviV1BwRJVLGUOlk1YGk3HM44w6Kc5UrD/jaNro0P7n7fNOJ6eyIcgsKt/bP
	 OWZ6ykMXTUwmwOYi/UPX9LnVJsBgVhe/q923mx4iIQyr2VLVRb36y3PQpqb5CFQfWbTmL
	 2WHlRuCEfJTE6nApjdiDkP2tL3qWkrUz8antxS/JLc103p9wuDJ5czp5D7LrSnkBENraI
	 zb6RyQNEYwY4vNscYFKX4of6oSBJlvk4HamuU+XqznkmAuVZWSc2mUx30p4LZu9pSfsL0
	 XSZFKLmQvgp5i0vvFJoZTP6HX9Juel9cKW3MXkQJqiUHjiSL08/lmcreU14VcEnlewg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=ieee.org;
	spf=pass smtp.mailfrom=ieee.org;
	dkim=pass header.d=ieee.org header.i=@ieee.org header.a=rsa-sha256 header.s=google header.b=Z6ln3s7S;
	arc=none smtp.remote-ip=209.85.222.177
Received: from mail-qk1-f177.google.com (mail-qk1-f177.google.com [209.85.222.177])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 16F68606A31D
	for <selinux@vger.kernel.org>; Wed, 16 Dec 2026 19:48:02 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 16F68606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=ieee.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=ieee.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=ieee.org header.i=@ieee.org header.a=rsa-sha256 header.s=google header.b=Z6ln3s7S
Received: by mail-qk1-f177.google.com with SMTP id af79cd13be357-9497a167a6aso47159085a.1
        for <selinux@vger.kernel.org>; Wed, 16 Dec 2026 11:48:02 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=ieee.org; s=google; t=1797450482; x=1798055282; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=4H0j/0Ka3TNtad62cSnz0oNPhaSm3EYf5j66yGc3GKw=;
        b=Z6ln3s7SspOe+G+jZFaQCLRvKKVVQ3vBsXKF2Ccc76eweVochEufgdLdIbmFX1DjJS
         RG6kGik5aqLkZ4uFMl4tX1w/Zz8Bhr1QoQjGbxFlydxPolXOLlNufQqwVD395LjZi467
         4FLFqA2YKrNMx4SWkHRZc8DhaDEhB8EZFT6F4=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797450482; x=1798055282;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=4H0j/0Ka3TNtad62cSnz0oNPhaSm3EYf5j66yGc3GKw=;
        b=sKy8F1XYfjEO6L6j3cIgTDB8KXdM1mQEzMsS30k8Suhy/0NLIy7gpKgJO8EzL+MyJt
         q+7vE2tSxasnu2CsU+kpWH/AqP4f0MgPIYT8SoGYiL1Wi5KjzEzOQHHfRl7gxMYmkCbB
         TAtre+GXerMHcsaxZwD/TO5/16FFbOMZA7sw1YPMCuWzCvIUvV+WYG4bEIw1jLc/O3rw
         UTklktNuwp81KJGYeB16BZ2bhSK0A9N50L/YjDe3e9roP3MbTF297mJbaFpQRfY2heuM
         ZYXLHdvGsz23vt81ilBm9Ny1kdmefDPMKOmuwdWGBUYvoGA9NJp/GohT/qJfLlEY5P99
         S5uQ==
X-Forwarded-Encrypted: i=1; AL+hErFZJjj3ylNymENd71hrhzQJpfOY7fDfEjkNgfqT/RkVrK5PsTbIpQWATe5CGSGlvwtJ5GhsHMOX@vger.kernel.org
X-Gm-Message-State: AB4q+uGGLtvkN7zyO8qzZC+tKGZveJ8QowGP4bc6EixrLlDkntZpL8YU
	9nJa0bExXhJ01MtJ8hQFXX+9Piq8XHwfsTDyym70CrAzW6vLVcO/wUVP1LWLXFQgaw==
X-Gm-Gg: AZFdTZegnAvYiY+ElMYQ1/ltgBfk8V3MrxitDsKR36zwQpeY5tJaLbJFDmga+rbWUJA
	111lfKXCRSTvf1pFGo4QbiXNKM/aBnWwBDT3oMIXthvlDMFR4KQejzNWOU9PNbggcdpCWh3OMvO
	tgQop/NMSxU5uuArrxtXiXohLpN4Se2HEnetzpqhsHIJgs+OnKVryaEWPB4Mp6KZNVNGetPXZPI
	t8Fj2zGUE6WS87pECVNi5NeFAMm7pXUSErRt/MPBTW4kstQUtsX+aVijrBbogc5+IjfFe8k7oaP
	ZjVbFTtr4VVETMXqWdJ4yN/880B8hVCcvzyVOT+x8wml8pAtRGUI+npHU7r2m1uMGlAFQN7g1as
	7LXjGdWAeI656aOg1rkMzEU0XFMvkoykGm2JrCg5XZ7z8TNQ00enH9QhZIj3vFbcXW7rRa8Gc8i
	lpP1EPssQZVIxBg4OaK4xm09/Ixs0Bnhh/LDZ7Fo+WFGSB5vdF1AIewHVGg8dksFrsArSNw08+s
	DTP6UTaIMemguKY4VJvRAAupBLarRwHtNTP5qTJzyJbLIzsjZumXppnSq2atFVvoia1hGWa8Ts7
	8cTtC/SQyBx7ITgtALGQe5pYYgijzeDsBVtXsXTNyJZotuOVUKRVEQkEKFoK1KHbJe0zB77LSMU
	97Fr5HB9NpyyUDZVteF5D
X-Received: by 2002:a05:620a:29d3:b0:94c:a370:37e7 with SMTP id af79cd13be357-94e6d544992mr205857685a.23.1797450481929;
        Wed, 16 Dec 2026 11:48:01 -0800 (PST)
Received: from ?IPV6:2601:145:c282:5650:84fc:67de:571d:eaa1? ([2601:145:c282:5650:84fc:67de:571d:eaa1])
        by smtp.gmail.com with ESMTPSA id af79cd13be357-94d3ec831efsm249791485a.33.2026.12.16.11.48.01
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Wed, 16 Dec 2026 11:48:01 -0800 (PST)
Message-ID: <c9d4e65b-966b-41f7-99c3-12cc842f16f2@ieee.org>
Date: Wed, 16 Dec 2026 14:48:01 -0500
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
Subject: Re: [RFC PATCH userspace v5 00/17] libsepol: add public API for
 policy introspection
To: Jan Janasek <jjanasek@redhat.com>, selinux@vger.kernel.org
Cc: Stephen Smalley <stephen.smalley.work@gmail.com>
References: <20261215224949.306324-1-jjanasek@redhat.com>
Content-Language: en-US
From: "Christopher J. PeBenito" <pebenito@ieee.org>
In-Reply-To: <20261215224949.306324-1-jjanasek@redhat.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

On 12/15/26 5:49 PM, Jan Janasek wrote:
> Hi all,
>
> This is v5 of the RFC series adding a public, read-only libsepol API for
> policy introspection.
>
> It applies on top of the series "[PATCH userspace v3 0/5] libsepol: MLS
> category and sepol_user_modify() fixes", which has to go first: it holds
> the fixes to existing code that review of v4 asked to have split out.
>
> Thank you, Stephen, for the v4 review.
[...]
> Questions for Christopher
> -------------------------
>   - The new portcon, netifcon, nodecon, ibpkeycon and ibendportcon
>     iterators duplicate the existing sepol_port_iterate() and friends.
>     Would those work for SETools? If so, I will drop the five new ones.
setools iterates the ocontext linked list itself[1]; it doesn't use 
sepol_port_iterate(). I didn't look at the patc, but I'd say to go with 
what is consistent for the C interface. Then I don't think it will be 
much of a problem for setools to change over to it.

>   - Does SETools need any of the constants dropped above?

I'm unsure what the list of removed constants is. The POLICYDB_CAP_* 
ones? setools doesn't use those; it's using sepol_polcap_getname() [2] 
to get the polcap name.

You can see what setools uses from libsepol here [3] that file is like a 
C header, putting the Cython equivalent of the header contents. If it's 
not in there, setools definitely doesn't use it.


[1] 
https://github.com/SELinuxProject/setools/blob/e2fe988d53879208541b1309ec203fe814bbb3c1/setools/policyrep/object.pxi#L241
[2] 
https://github.com/SELinuxProject/setools/blob/e2fe988d53879208541b1309ec203fe814bbb3c1/setools/policyrep/polcap.pxi#L17
[3] 
https://github.com/SELinuxProject/setools/blob/main/setools/policyrep/sepol.pxd

-- 
Chris PeBenito

