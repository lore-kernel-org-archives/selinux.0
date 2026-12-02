Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.160.169
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796244852;
	b=KHioZiizx/A0paqskKq91c0kzDl/HjGZ/2MM7KXsLaetWAobxgGkFQ5esA66ZoIKd0uZ
	 4btDcD0o9RDE350Bgyl9dScfS53Hv8EUXuq+7asNjiDXDrU4ETQBzFI3m3KVy8LGFccbQ
	 jhbT+1BWXiWlqTJ6ybITaI6+Mt+yDLjSxJ1P6RvUADqwPIlEnR9Niw4F7c3rEqJoM67PU
	 FNcD7Dy37KfYvuM1rVrG4I0HQTg/LS6Nk+ZlcFxZFyjUPJzFmnHshUOKnFaoP/KySIFz6
	 54Cokty15S3Lliyn8LhETW60Kz+XKbW39Y0HQI/0LO1MmXTp/p2l4dVcXn5azk6mIjA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796244852;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:Message-ID:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 X-Mailer:From:To:Cc:Subject:References:In-Reply-To;
	bh=/yLYvrOkdWaFK87tELEmcbAlXjDEa0cUslW0CvhIVYQ=;
	b=2jIJ9Od/u6xfluFA9agGuoKPJoblSGtVO6DNKBThEhqw0VGcj/ydlN1XY7q1sCBhOX2L
	 yDyFVZspvrg29hR3+4MDAEN2F+19fWmIcx/H/f7jFk3X+6gsaUdK76Ylk3Mc1QB0gQGNl
	 C0ufbbi6OY9FPsyqQmwD0ZIzkETUjLK4Z587aBhQRSCXcoeoKobAOoRjiZJKXPUq0+gO4
	 4xn55gCiHOdf6RzrgTSr/FAZbF2rx/u/U8recjK9y8JvDHqc361jI1WcF+YURz5QTqepr
	 wST+8BzsvDTHondbf15vC8hZvgif/k424mdLMKyjEhUDY6ta/uPhI4jbQ98BfZ2zzPA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=paul-moore.com;
	spf=pass smtp.mailfrom=paul-moore.com;
	dkim=pass header.d=paul-moore.com header.i=@paul-moore.com header.a=rsa-sha256 header.s=google header.b=QKIdSTOM;
	arc=none smtp.remote-ip=209.85.160.169
Received: from mail-qt1-f169.google.com (mail-qt1-f169.google.com [209.85.160.169])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 18977606A322
	for <selinux@vger.kernel.org>; Wed,  2 Dec 2026 20:54:11 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 18977606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=paul-moore.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=paul-moore.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=paul-moore.com header.i=@paul-moore.com header.a=rsa-sha256 header.s=google header.b=QKIdSTOM
Received: by mail-qt1-f169.google.com with SMTP id d75a77b69052e-5430f70c827so156130091cf.2
        for <selinux@vger.kernel.org>; Wed, 02 Dec 2026 12:54:11 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=paul-moore.com; s=google; t=1796244851; x=1796849651; darn=vger.kernel.org;
        h=in-reply-to:references:subject:cc:to:from:content-transfer-encoding
         :content-type:mime-version:message-id:date:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=/yLYvrOkdWaFK87tELEmcbAlXjDEa0cUslW0CvhIVYQ=;
        b=QKIdSTOMtPRhj/NxLC2Mv0ZpOwaqkmGdKhHjtMBMAvi5ytVb7R7UsFR1N4aFU3Gkqz
         0zfYZ3WhiujmN+eODK4e7Lr5glHtPPAraIkILCFUBmypy9T5efJlUVR+sINRCZQHO50d
         k75peYTcdTO2CdtITeq79jbkWedwQYwqPxOcPWmcITnx4SvuN1PJsXHHQCA6DS8MdA+/
         Om3fgdCZ/dIPQZPJ2JDc5nAnm/LjEFBqbmQK/sHivcLizu4QYES8ABXBvYPNe+eqX3rO
         AON34TijAtwevxcZDpOL01UZSuXPrg0o/SRlsTZUU9YmxS0SSexnsy/HrV6m2OEEzjQN
         jlCQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796244851; x=1796849651;
        h=in-reply-to:references:subject:cc:to:from:content-transfer-encoding
         :content-type:mime-version:message-id:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=/yLYvrOkdWaFK87tELEmcbAlXjDEa0cUslW0CvhIVYQ=;
        b=CykkHSKXqmHaJL8ZXrVVLTstl4ZAh8CU3YsiP8KyrlyuIjbABPBlSe8zAbwxlNc/Vp
         8HDu0OEVeZ4V//5nw4wQO7sHwFLsosU1A4Mdd3uwHQMQIyNmdC093MXsmNIXlk6w+5SW
         cow2GEnCdUxtoC6LOM6lBllQTpUhEAK03c3AhtEsjJfuTFU/XEl3Ji7iNWZ2DYktCTor
         3NlhkCcdHZI6XpEGKZtyVSd8Q8rsmGaCryfFWwSoocjm6oaQBPYwH7Lmq3Sb8sPUxZZG
         fTZweP2eG6lGLExNEp9YVSOnAWaD6CiE7ymHT2wd6dhXngWdB/stdvz0uT5TSaYzRaQC
         RP/Q==
X-Forwarded-Encrypted: i=1; AL+hErHLGdNo5MqunW/kQm9dA7efINcXMpqdaW5gWgAE/5f/TqVvosqqSnaIj5N/a8IgWjEIUHomqlwr@vger.kernel.org
X-Gm-Message-State: APuU4Z9lFZTA2NVGiU1KrI0D6Hv1V4rzaV7lbWE2fytxqEH5NwwFXYol
	7nEx8C2DUSeI9gHW48/bb8iI8qePfKBjgV7G/FzD3XFfAWebjclCCdu2SoubaSdEtCeu06sLU4C
	LIG/Mf06J
X-Gm-Gg: AZFdTZfUzoxjbS6ymbSDZbnUDLQAZUAV7v6uAf5tGHy8qvDe5CoO1o2dBx4ahErTD+b
	Dto4x43FzXpw8MzXqUdoJGMbYQHDovLp4TZcroqoBnUJxacesSsSh6RH7rKskafjR4i2wnRSIUE
	DNbuzvbL77H3RPDBjvKdCxHFrh0nEb/Dnh+i4WVABFXgczS3YfmCm4oM00Zu6KEDeNLJy/5HPtt
	TbStlhu3fm0bSG4t8bYY803bHuC6TTnamIlQwMpnUlgxJl0mdOoGEV1P8td4BQ500WftVtR7+Tf
	TC8MjiR7MpnKsXveT+lgRqgfxSkJtmV9C9tK0UIL+tSz36kwKS4McUbxCLv9kzc49JuNOvknUlM
	ML+MppU5i8DGmROasiyZX39r++scX9aX7ZP/GD1Z2kZ5HImMV41DYSD46PUUuBQH5NO1RKkA050
	CJcxXqcrAgUHCh0paKdj7IqOSHCKZYBa30g+LVa6be2a6fLQDXY/mUi2KL1v2FqF/4u8aJBjtS2
	4Qth8Wf/B1BkHjCaDNH+rYrP3S+RG68sEoMGJw2gu4xlfxnThVhr32Z3Pm0Z+YElw+yVFYAbqUs
	3NezBFlF7MAs7aTjOqZ4g3F/3mPb4I/WNSEQd9Md0U5JkBZW/Ay7UCkXGBEZtIMQ/kUZfWEtkPE
	2ANAgI0/+FabqpQiTqBPsDUsH+7EH8A==
X-Received: by 2002:ac8:5d08:0:b0:55b:9d8d:f299 with SMTP id d75a77b69052e-55d769e8964mr806168591cf.21.1796244850936;
        Wed, 02 Dec 2026 12:54:10 -0800 (PST)
Received: from localhost (pool-71-126-255-178.bstnma.fios.verizon.net. [71.126.255.178])
        by smtp.gmail.com with ESMTPSA id 6a1803df08f44-92134a0f5d7sm360668976d6.37.2026.12.02.12.54.10
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 02 Dec 2026 12:54:10 -0800 (PST)
Date: Wed, 02 Dec 2026 15:54:09 -0500
Message-ID: <7f26952cf8dc6f081a390e9b61188e8b@paul-moore.com>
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
X-Mailer: pstg-pwork:20261202_1348/pstg-lib:20261202_1348/pstg-pwork:20261202_1348
From: Paul Moore <paul@paul-moore.com>
To: =?UTF-8?q?Christian=20G=C3=B6ttsche?= <cgoettsche@seltendoof.de>, selinux@vger.kernel.org
Cc: Stephen Smalley <stephen.smalley.work@gmail.com>, Ondrej Mosnacek <omosnacek@gmail.com>, =?UTF-8?q?Christian=20G=C3=B6ttsche?= <cgzones@googlemail.com>
Subject: Re: [PATCH v2 5/5] selinux: do not cache permissive grants after  enabling enforcing mode
References: <20261109153802.76176-4-cgoettsche@seltendoof.de>
In-Reply-To: <20261109153802.76176-4-cgoettsche@seltendoof.de>

On Nov  9, 2026 =?UTF-8?q?Christian=20G=C3=B6ttsche?= <cgoettsche@seltendoof.de> wrote:
> 
> In permissive mode avc_denied() allows a denied access and records the
> grant in the AVC node via avc_update_node(AVC_CALLBACK_GRANT).  Enabling
> enforcing mode relies on the subsequent avc_ss_reset() to flush such
> grants.  The enforcing check and the node update are not atomic though:
> 
>   CPU A (permissive check)     CPU B (setenforce 1)  CPU C (same access)
>   avc_denied()
>     enforcing_enabled() false
>                                enforcing_set(1)
>                                avc_flush()
>                                                      cache miss,
>                                                      avc_insert()
>     avc_update_node(GRANT)
>       finds the new node
> 
> Toggling enforcing mode does not change the policy seqno, so the node
> inserted by CPU C has the same seqno as the decision CPU A checked, and
> the seqno check in avc_update_node() does not catch it.  The grant then
> stays cached in enforcing mode, and subsequent checks allow the access
> without a denial until the node is flushed or reclaimed.  The same
> applies to extended permission grants.
> 
> Recheck the enforcing mode under the bucket lock before applying a
> grant, unless the domain is permissive.  avc_flush() takes every bucket
> lock after enforcing_set(), so an update that takes the lock after the
> flush of its bucket observes enforcing mode, while any grant applied
> before is removed by the flush.  The current access is still allowed,
> as it was checked before the switch; only the grant is not cached.
> 
> Fixes: 1da177e4c3f4 ("Linux-2.6.12-rc2")
> Signed-off-by: Christian Göttsche <cgzones@googlemail.com>
> Acked-by: Stephen Smalley <stephen.smalley.work@gmail.com>
> ---
>  security/selinux/avc.c | 13 +++++++++++++
>  1 file changed, 13 insertions(+)

Merged into selinux/stable-7.4, thanks!

--
paul-moore.com
