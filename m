Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.219.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796441307;
	b=TMwjjq4hcHucc9Xkps2tHFEFDKrQXTrk0VsU6LiMq9z58GZiZ3TiBMG9mKbnyx8TRDH2
	 LOvxQGwumrHPFe9d7rJkeeaG9Pbxfx2iCHgcA7IMpL/bji5Y38dpxB+cj9D1wMzJscKyn
	 L2OK68nCBjm5jBorcUPB0fH+Nl8V1p0336g6y/Dqc88eeJgAtAZoXrLbRxsNWE0zjgomh
	 Q/jTbsy/BexVZ4Br/St24ecJoK3Wzvz3OST9EHsMtKHmk7Dka1CjkAOrDd6o9bFFwVbf4
	 Acm0HRLVDEiO9KuIU3tTD6enY0rWTTk/HEpXb/eRihIgGNXB62PfClM+GeUzOK8/Khw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796441307;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:Message-ID:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 X-Mailer:From:To:Cc:Subject:References:In-Reply-To;
	bh=/WtvgRQDLOozxy7cidBJBuvLn4hu5BEg/PSAfSTA08Y=;
	b=VRsoCRjT76+1KAcv10nauTBeU5fnA91kc8usStPvYpdhGeJjRM85JSoIY49qQu/r2l2b
	 2MxcpPmkOSEF95naboQi3U2mgMkbkxkfJ2yr4ZWoBEvV5Xh2ol23POnokw/RmGSpsicRD
	 aH5I0K9d2xVnJU6B3I3Pj9sMxwaxBFC+P14GLOLX34EzKKlUHYINrYQCRcTT3Eqo0Tnvt
	 Lgp6w44nqGH0Flh7WErXPO7XhSjC80QyMn+kVfLnjt2aP9iYgISa1z+RJtA7UXE1oktts
	 /Dj8VA6sIdXkxnRTHf6hexZ2XGPZOcbPHKi+eLjV1k6p3MRDTeEtL447ff/f1HaNz6A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=paul-moore.com;
	spf=pass smtp.mailfrom=paul-moore.com;
	dkim=pass header.d=paul-moore.com header.i=@paul-moore.com header.a=rsa-sha256 header.s=google header.b=aSEC2vVc;
	arc=none smtp.remote-ip=209.85.219.42
Received: from mail-qv1-f42.google.com (mail-qv1-f42.google.com [209.85.219.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8F44160A3825
	for <selinux@vger.kernel.org>; Sat,  5 Dec 2026 03:28:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8F44160A3825
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=paul-moore.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=paul-moore.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=paul-moore.com header.i=@paul-moore.com header.a=rsa-sha256 header.s=google header.b=aSEC2vVc
Received: by mail-qv1-f42.google.com with SMTP id 6a1803df08f44-921df7e7f36so21550306d6.3
        for <selinux@vger.kernel.org>; Fri, 04 Dec 2026 19:28:27 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=paul-moore.com; s=google; t=1796441306; x=1797046106; darn=vger.kernel.org;
        h=in-reply-to:references:subject:cc:to:from:content-transfer-encoding
         :content-type:mime-version:message-id:date:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=/WtvgRQDLOozxy7cidBJBuvLn4hu5BEg/PSAfSTA08Y=;
        b=aSEC2vVceRUog+FgShFKAtRb6UyK7DTUnlPyvoOu4Ni5lZLp2VCZjI5hbFlUqSDeyF
         tPWeIHtyAdbBasRTL+2UD473wYY7RELPubluu1HbtzdlPU4BkH81IpGjPdIflzg7lBH2
         7QcYEJ/3jG6yHvnCmGdzm3vHy3+lwG9eihQLWSZsyAOvvbFcnBcLc2WdyMAs1tgimakb
         aYgv5PYeGlilEvJrwiCbEkXHigvNRXCdQfpqa01b9DQeUlFnwrmlenk/BnG4wtnehANo
         Vk5V2SiyI1etV00kGh/Zm8lFSjZ6d2NhnOExEYiD3XobfBqOCVzF4x5k7YejJV9PBhZ7
         Vcsg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796441306; x=1797046106;
        h=in-reply-to:references:subject:cc:to:from:content-transfer-encoding
         :content-type:mime-version:message-id:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=/WtvgRQDLOozxy7cidBJBuvLn4hu5BEg/PSAfSTA08Y=;
        b=BIGoT/W+E6zI7eFCkLWSaOs9xTUN5k/t7kamIf68QfKcMz9IvHkkGqSXccPpDYo9ZW
         bnIeW55MrZrTR6cEUWeVyyfS+PEZ4DlpUhGaDDYjz07ifShfoJb9csJr2Mtt3/WNJ1El
         RTv744yWxTc68An6/JsGLCcmBH8utBKKVFyt2uJ7p/4TaIPYPic6G077jLamPLlxP7RH
         sNx8qjNu6Hm2S7ftFOm326mvvGg2FXmHTPiPnlpO/M87zQYp9OnriRlLJiW8icTkx+5Z
         Xw2bQ2g/IcxrVPycYk6TorGGvlPf9JLbf5mNzbIiN/dmXF8h99HBOvpZh07CdR923om2
         b+Zg==
X-Forwarded-Encrypted: i=1; AL+hErFLvIPPdiHIHpDjwtWzWGPzUU2EAhvmYE9uJAAYs/nswO60SNTiLefK5blnI09Yx1LWp5rKIL1h@vger.kernel.org
X-Gm-Message-State: AB4q+uF8kSZzZPGPhiEV0E3/w+AvxbfuCsrFTrMf0F2TKjarjU+R5b/E
	A7IRdCf9WPLqtHo2SQ7YYQlycvgfmrrztEKuc424DgGfLsa3dn6+zgTU3Zo5wBOwLxBqp8+eNDk
	y6aBIpg==
X-Gm-Gg: AZFdTZejSWbbB4tQpTUN2jIJRYa0IgKjLk244BpYdSZOuvp5jDrPwF87LkVV5ySwVAS
	HwfF746ObVsUD1PDc/G7F6Bx9Gs0qsS3UT4FLt35SE+6p9qOujaR218sK78F2r60ZbWK4wZ5UyP
	GDliWZiDHToUTiTk8Qi4eYdF+PCa/Zmvh/V40hVZsiTNfbC6Vu73F2Fyx38/q/ktRr0VKNtDZaN
	y8Z4U+2AR0KH1KMS4SFOnHtLYOFD1eEW7M5sz7Nbq1gYbedYAmjlMSb1M3mDrmKO6Aoquv5F+FL
	BcIiObENi8i9My/6VIsVEJpEjncRIHsIKa6sCos5MroixYtnmU6dpKkPoI6/USNYaVkiwL9DCjQ
	vrF11Hip1lD/yvzQzt/ZkI0zelACR4x1yGGHBagMGVdZnxaOpuRtCAOLOnSg7UPCr+Ibm1ob6GX
	VHTyAC0t2iDlOE83Rys+Nuqb0r/NGLPMmK00xqDKmAI4O47QXhMB72dRkeu+++7u4vEVc/TM1mK
	xzCQX9D4UnIia7OUlzS5UME2gqsUPdykVSZ+H9crLXnG6vDgOWqcJzVTENMAYYo8U2z/BFuUgdp
	2fikul1BMTwhOXqiaTQGGqlsR2X/XxKATEI6Ue6qo0EFFinHyXdpr2Lx4oBBHfUt09OTZ7DXNTN
	TlnF4tS0QLGdsc05weMTxZ81I6XaoNw==
X-Received: by 2002:a05:6214:4612:b0:921:dd7c:a42d with SMTP id 6a1803df08f44-921e24706efmr66142716d6.39.1796441306478;
        Fri, 04 Dec 2026 19:28:26 -0800 (PST)
Received: from localhost (pool-71-126-255-178.bstnma.fios.verizon.net. [71.126.255.178])
        by smtp.gmail.com with ESMTPSA id 6a1803df08f44-921e04e3abcsm38128716d6.4.2026.12.04.19.28.25
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 04 Dec 2026 19:28:25 -0800 (PST)
Date: Fri, 04 Dec 2026 22:28:25 -0500
Message-ID: <3d68b5a3b4dd6177cb41e3d52075a54f@paul-moore.com>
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
Subject: Re: [PATCH RFC 4/32] selinux: use vmemdup_user() for policy loading
References: <20260928174643.2458710-3-cgoettsche@seltendoof.de>
In-Reply-To: <20260928174643.2458710-3-cgoettsche@seltendoof.de>

On Sep 28, 2026 =?UTF-8?q?Christian=20G=C3=B6ttsche?= <cgoettsche@seltendoof.de> wrote:
> 
> Replace the open-coded vmalloc() + copy_from_user() in sel_write_load()
> with vmemdup_user().
> 
> Assisted-by: Claude:claude-opus-5-5
> Signed-off-by: Christian Göttsche <cgzones@googlemail.com>
> Acked-by: Stephen Smalley <stephen.smalley.work@gmail.com>
> ---
>  security/selinux/selinuxfs.c | 13 ++++---------
>  1 file changed, 4 insertions(+), 9 deletions(-)

Merged into selinux/dev, thanks!

--
paul-moore.com
