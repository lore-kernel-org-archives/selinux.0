Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.160.179
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796441329;
	b=Ja+Sv/BYLnSj6G+onIPsOXVWee5vKj0Ncr0pScdS7aveu0sIpYiUZbpREdWiomTIaFj1
	 r1m2925H8aMn646xSSxYKfo74J+OdySiY/mpBSkOfZPvUDOKpK1kMj2KMbeiEsP9nHzS9
	 Zt1hUQ7jQEA1oYPt+zs6a01nvhM8iVMq9R50wY7frqRX9bqENN2bjsjO2IToSLw6w9dZG
	 dzdGzjsQJp2NlXUZuKTLYfG2J16a2RG7VxTVgUHhzD9oTLfTkQ88vmv4INy5+IW8MeEEu
	 U1IqGiJ29xfDgGuWnxGN6DdoqHjnCCup1NtgKwzMJz011Kh/T+RZLc99Hmw++aoNYBQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796441329;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:Message-ID:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 X-Mailer:From:To:Cc:Subject:References:In-Reply-To;
	bh=F/0UBk794Hm00glJ7kQHWtIoHbE1+h3NTKQcpusybR4=;
	b=HHjMAs3Cy8pqXN7cV5KqQJCgZ5rIlk5gYypStOFQ/WMrj1KNJzX57qQ+jNMuBJQ3/1Pk
	 Pa4Ar3qs0jf49WqurY+H8ziTFrWul1E7d3bjQzjdyWQhHhVXTQRUIba2tnwumnlQad2Fg
	 ftue38PoXzlfuqmkpKWyigqZtmWBnBY/SIgv5Sy3YmweB7k0PH/z2Dr31I/fiuN8F6HSP
	 zeqrCiaWN1pFX8UXk2o/B6AnsA9yx9MZ099pl5LkcEYmT1FrMuDAP6MGszyZ2F7u7oX6D
	 7ybEFLF0v6G1TnCl8VdUUPRzdV3gwUk+s6Ggj7AfxudOhDmMJGBAIyqn1n2sJU1QgWA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=paul-moore.com;
	spf=pass smtp.mailfrom=paul-moore.com;
	dkim=pass header.d=paul-moore.com header.i=@paul-moore.com header.a=rsa-sha256 header.s=google header.b="A/ct735d";
	arc=none smtp.remote-ip=209.85.160.179
Received: from mail-qt1-f179.google.com (mail-qt1-f179.google.com [209.85.160.179])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 15C1F606A6B4
	for <selinux@vger.kernel.org>; Sat,  5 Dec 2026 03:28:48 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 15C1F606A6B4
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=paul-moore.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=paul-moore.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=paul-moore.com header.i=@paul-moore.com header.a=rsa-sha256 header.s=google header.b=A/ct735d
Received: by mail-qt1-f179.google.com with SMTP id d75a77b69052e-55db674106fso16157761cf.1
        for <selinux@vger.kernel.org>; Fri, 04 Dec 2026 19:28:48 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=paul-moore.com; s=google; t=1796441328; x=1797046128; darn=vger.kernel.org;
        h=in-reply-to:references:subject:cc:to:from:content-transfer-encoding
         :content-type:mime-version:message-id:date:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=F/0UBk794Hm00glJ7kQHWtIoHbE1+h3NTKQcpusybR4=;
        b=A/ct735dl0TWHRV/b8EBEkHgpbae++PTyvCfUo18AaQBxXk9rtXe9LtLmC5bWatNrK
         FrwJ5dwiwup9syTciY0Ss7aiEVbWcHS2gHMubIiiQBU09nq7LPDLg33cHwpXoVmyBUVH
         ixVAIOEs0SKscG4BIdNbqIJ5U7JGCMYhDy4fMuU45ZyXzPeg4D7WarZn9R4Dtk4L8N4o
         IXHc6q9MXqdKrJRqf/EY4IskA7qbqQ2Hc0ZhgJNOjNw8d0lMAJU4DNnN2OpDre2RNVj2
         kVstfPxFMeAiebyTEcVqvNam7aiLXKmDWKXkQUDvuYQ0AqpNM73EYkteMqBzF23TM2SP
         pbWA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796441328; x=1797046128;
        h=in-reply-to:references:subject:cc:to:from:content-transfer-encoding
         :content-type:mime-version:message-id:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=F/0UBk794Hm00glJ7kQHWtIoHbE1+h3NTKQcpusybR4=;
        b=cVE2U75Gy1FLV6vX4Wi3PCRXBkYPwkwexSA6Mf7eFTyH4Uv3HiCezYcqvjhnvvUPVi
         TNaQMzA69hJzkMA9l0sfFcLoKZJhDTeILE/H1W/8mLodw5+e9nQddCrNW7+fRZO0TjJK
         ZhxGQl4Ud6F0vjOeunWCR1nZoiQOc+Wq4h++ro7uqG1aF8FMd7izBOCVl0sub08mj/O3
         +t+y+ewK1XxNUrCDZY1CbMLlhPpHpv9Ok70KDzogH4vsVyPgQPeczcZ56LNM7+ILtYim
         qpgHhUKFLcT3nhl0Acp3BS6rHKFlEizQASL9JJoi7v3gMSPUSK6X4xKezrqf9Ol+GRxc
         fQCw==
X-Forwarded-Encrypted: i=1; AL+hErEEtyqKAhn1jWoLwfhvqhl0lmoADkE/padmWM0sl8R8r2fwt8Clm9U8su+7pwTGjMOe3OcqB2IH@vger.kernel.org
X-Gm-Message-State: APuU4Z/BimIUxfdNlicl1qwis27kIhc/PpGHnFBnQpwW/acx1BUJe/ye
	h35keRH1JuMyuHJoJXfam4Ng2fxSt0JzqnV3Jb7jFZJBK6qKKHaAGzHi6q4ZJcgW3g==
X-Gm-Gg: AZFdTZdAYSSwjJyCKN/jHDbwHYpvCPLCRXSxGwYZ38hjMhiZ5H1HeABipQib8kTaNH0
	vyS5hPgK5oZOyn6WrWihjTZMi8ebiCJuDSmxaTDp/D3onmfxSnnWEHhIGajjSSo3N5x9PRcyLTL
	+XQ5yYIKzsJ3KpHnn4q+dgXhz7Xp2T1uEbolggmfs8ytrQJ9c4TJCPP+X1gqPXTaTK7CjMDga0W
	uT1ysgkBQJ3dcED38ufnfVZawJtXoly+MV05OlX6LjCa8XCwWDhULwuL+5qOY1K9L6oe01mpPg/
	kaJ6Hkvand9L9hpnVBXR9LeutjA5hYc4VkN+FLg3N6D8NBfxyLh+VfE8vU21969evbooa50u2VW
	C7GfnZR3GfAuPZ+jDdgXqUDZKZtk6vbqT4pYvBeBH3+WhNBwcwcuA2e8z6H8NjJq0oKTjPKAsAA
	LToPb22X+UxiuBN3us593bl0a+eGNiFSrsUOfWzcSZRl/6wX+xQcaHjfN1D/wbt3aTukF5PGjw8
	EpixP41J77/ZtoAQk7jqsOc1bfYpfx/XjtP8C3gh2D0MXs603FisCORaRghS9zMgD6vWuJPXqHU
	uU7EufM9p41MNbx837BZa/zIM6jCT41Wy7fBTAsf7fqq7HsyN7uzHKqqJC4C6Ozd+5TqurthfF0
	e+TcmqurnbEgXfJAxyAqo4BoycmHBWg==
X-Received: by 2002:ac8:5d45:0:b0:55d:2c79:32ab with SMTP id d75a77b69052e-55e38d865f5mr67887141cf.37.1796441328106;
        Fri, 04 Dec 2026 19:28:48 -0800 (PST)
Received: from localhost (pool-71-126-255-178.bstnma.fios.verizon.net. [71.126.255.178])
        by smtp.gmail.com with ESMTPSA id d75a77b69052e-55e359d0b28sm36894131cf.0.2026.12.04.19.28.47
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 04 Dec 2026 19:28:47 -0800 (PST)
Date: Fri, 04 Dec 2026 22:28:46 -0500
Message-ID: <e0619502b73e8ab6366ff73762220514@paul-moore.com>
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
Content-Transfer-Encoding: 8bit 
X-Mailer: pstg-pwork:20261204_1745/pstg-lib:20261204_2121/pstg-pwork:20261204_1745
From: Paul Moore <paul@paul-moore.com>
To: =?UTF-8?q?Christian=20G=C3=B6ttsche?= <cgoettsche@seltendoof.de>, selinux@vger.kernel.org
Cc: Stephen Smalley <stephen.smalley.work@gmail.com>, Ondrej Mosnacek <omosnacek@gmail.com>, =?UTF-8?q?Christian=20G=C3=B6ttsche?= <cgzones@googlemail.com>
Subject: Re: [PATCH RFC 13/32] selinux: remove unused SECSID_WILD and  sidtab_search_force()
References: <20260928174643.2458710-12-cgoettsche@seltendoof.de>
In-Reply-To: <20260928174643.2458710-12-cgoettsche@seltendoof.de>

On Sep 28, 2026 =?UTF-8?q?Christian=20G=C3=B6ttsche?= <cgoettsche@seltendoof.de> wrote:
> 
> Neither has any user.
> 
> Assisted-by: Claude:claude-opus-5-5
> Signed-off-by: Christian Göttsche <cgzones@googlemail.com>
> Acked-by: Stephen Smalley <stephen.smalley.work@gmail.com>
> ---
>  security/selinux/include/security.h | 1 -
>  security/selinux/ss/sidtab.h        | 7 -------
>  2 files changed, 8 deletions(-)

Merged into selinux/dev, thanks!

--
paul-moore.com
