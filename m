Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.160.178
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796441363;
	b=ERNxYNrEbZU4MCHfe3TCU+OX5huhzwfEfyUgW1DfL8hEJEWQEDvbxMR72tnsJOebjkad
	 u16ULvznCUPwK78fXNHWU9zC5UC6FYMlYW4cBJGmo5mUW/FLge+HLgD1m63Vr15aKQasq
	 o/VXG7WmwRv9Cx9jZTgJeBgGS1yT9BW9cujGdONMzzSz9Awp7eSG5akdSBIdE3dDYRI0+
	 hDMvgkJ9xEUn3lvK2ISiXVzySvpXhwSTv0EtRQdNJ6Izsd868+FscLoTt92LVtm83w782
	 qYXofbrOjM/XkK3XMeItwa9XhzL+HtJjzWQEmzfrkr4WTKLc9gahK/JwlgZyftBNcCQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796441363;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:Message-ID:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 X-Mailer:From:To:Cc:Subject:References:In-Reply-To;
	bh=21O1Tzkl+vwpD1mIWmHFkp3YO7FDanaZdCl3nMHBeFM=;
	b=KjehPoG6O1ZAnxzkBmJHaZl+5W8TN0s25qF+VrfqGxiizSZWA7lJ0UcHrGZeMYAv7siI
	 bzZY24EMvCdkWy8RZ/CzjwbjabjGYQsyfCOv0L52+0EtAgMkZ2Y5lOTpYPkKRUDHXG9GN
	 t+TUJt8P36AElgQF/0TOMrbKyhYlWFfugCDKHsSb7WeWQwF7DoJErKcPi8N3BW3aH+2Fp
	 wkMy3hjTFPW0eJ8BXZ3Tlkc2xDiWkUwnFgs6yxi6XuQ4zafVW3Or+viDz4wR64HUqxWvz
	 rZDb4xCA6OJmQlH16KnT2b5EguUaNBmWTFbrMXB+SZu833R5j3QK5VwutQvJK06nMYA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=paul-moore.com;
	spf=pass smtp.mailfrom=paul-moore.com;
	dkim=pass header.d=paul-moore.com header.i=@paul-moore.com header.a=rsa-sha256 header.s=google header.b=ZBUH3bys;
	arc=none smtp.remote-ip=209.85.160.178
Received: from mail-qt1-f178.google.com (mail-qt1-f178.google.com [209.85.160.178])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 67F64606A68F
	for <selinux@vger.kernel.org>; Sat,  5 Dec 2026 03:29:23 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 67F64606A68F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=paul-moore.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=paul-moore.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=paul-moore.com header.i=@paul-moore.com header.a=rsa-sha256 header.s=google header.b=ZBUH3bys
Received: by mail-qt1-f178.google.com with SMTP id d75a77b69052e-5364d86f7f0so19271851cf.1
        for <selinux@vger.kernel.org>; Fri, 04 Dec 2026 19:29:23 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=paul-moore.com; s=google; t=1796441362; x=1797046162; darn=vger.kernel.org;
        h=in-reply-to:references:subject:cc:to:from:content-transfer-encoding
         :content-type:mime-version:message-id:date:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=21O1Tzkl+vwpD1mIWmHFkp3YO7FDanaZdCl3nMHBeFM=;
        b=ZBUH3bysC7+wJ2zDbA2EOv3SznsrbIRRSImj/gfmA1p4NowctqFRs63UzZZmJAm8Ov
         XJ07jPW3j2UGGHWOsOfffZOS85M9VIGgB0Q6PV7aNlp/eJs9Vzg7PRkRlgMzj/lzWomw
         UjBIMxXyZXgVo1CaBEHIF2u276rF1YqMzeVmqLVpC32WaNkRJc31rR0YA5afFKIXuOlo
         iRJkFCD+5YP+JW61WfSjT2NitLhV1qC3OpBORlmqi35VWQbt411gSJz04Vw4Fpdvc/5F
         N3uqokbPYsVwGwbNPAW/WGUnqWV64ykBb4soicbIwmvp9QaAydt1wyM5g3hsV55v4r5P
         tmdg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796441362; x=1797046162;
        h=in-reply-to:references:subject:cc:to:from:content-transfer-encoding
         :content-type:mime-version:message-id:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=21O1Tzkl+vwpD1mIWmHFkp3YO7FDanaZdCl3nMHBeFM=;
        b=f2L6ee0U0kNqb1ftPTaqnzRExSrXKPzKEtWyiDvfxNWcwUimPzAaXMrbn1sVMOdxvn
         af/gFt7aC3YuG5/HsfR2gZTJkpuUMsQHEzVKhXIEn8Kh/tSQ30JhvLoUT5mnr30H9UP9
         IMZKMPvSmGBCskyCGG+SHHT629PwKVLT1F0qabszC+F6fQHeBu1v5NOQoYHkfZEH5t/u
         BDLBEREwijc+WG8KbJfTFIF9FuZXy2zcCs/ddT+YBHQ3Lm3VpzikLRVnM1nnSqLGDovT
         BxMRBulUhj2qNhkTEdrZVpXvvsbrBJSsSma5+M2J/QJKh/jNgHoKSOu70xGg9Nmw/3Ku
         Q9IA==
X-Forwarded-Encrypted: i=1; AL+hErHhKUz4bnL2jYr420dx1eQTDuAntwCM4AQQA0aDgNyjap0dkmhQAzfuBTRHJyMl5PxMt2BilzUk@vger.kernel.org
X-Gm-Message-State: APuU4Z8yuNAZ7bl7aoWV4365SNf88orqUFTCbpIBEO+1+OKOa75SKvx8
	2SMYgoWh1dX89xGreRavzCwrdtB+eCcpK9hcSE0vYlzXoYGU6aN0XHW20swwpoXaJw==
X-Gm-Gg: AZFdTZeS0doEtKYOb5bZjVO4XPduV+pcD55yyWbysu1dKD0W4ZtT38czGC9xmMYF/oL
	kYibuFsLGs5t7shBmz0p4qO4V92JfVMGssNK4wdRfeBHKpzMT2fibBwuJmmlmOkxHMyivIt8xg8
	wxZQMoU4BL/KPSQusd9gsO9g5a8YmdBn/PvzIahRPb26xWmDtfqDg8gDQBiSG0qjbwGwXho3qui
	S2TVYxKa11GTcgtTQUTH/QZXf7Tth45NXjUlppsPsgzjxbTwdyKs2pTK05D9zVe8mskxTh0mHa9
	sXTj1pDcYiOTvpJ5UIqLhSB9vuviO2hMTyr08ZFEAK1ja4iU/TU2alu8C/3d7WkjvWXITS+GMZq
	BJth4cpGnwl88H1ZORh+1J8jVUCqXKewY+q3mq6K84ywmvwZkbIXa45n9ddJHKyj6VDJ6tUCaW+
	5YDiuN9IdWuiY7PT46Nfm0U0bl2bpHkL8ExjPCT2RCrzslmazvN/1i7bRR7Zl8FLhoi8f7ZwzNm
	GazvleVqBvlvA1MZHWqnTdkXObKTotbn+3gmnoroYW+3TH5jdh4iISIixibzhoSbUnO1Q3Zl0wx
	WzltVdkjTZxF8axFVwPVbJRlpIHyyBFqNiEVPr9HC/U9bvBFhuO8ZqmxrhPpFHxHVMru3s2zBzU
	JVaSwbm0Kb+GqTVJ5fpNq/k1E4Y+WDA==
X-Received: by 2002:a05:622a:2513:b0:532:9ca3:a400 with SMTP id d75a77b69052e-55e38957a66mr65762611cf.16.1796441362409;
        Fri, 04 Dec 2026 19:29:22 -0800 (PST)
Received: from localhost (pool-71-126-255-178.bstnma.fios.verizon.net. [71.126.255.178])
        by smtp.gmail.com with ESMTPSA id d75a77b69052e-55e366671a5sm35965671cf.16.2026.12.04.19.29.20
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 04 Dec 2026 19:29:20 -0800 (PST)
Date: Fri, 04 Dec 2026 22:29:19 -0500
Message-ID: <efbf7924321498dfdce3f29959cb38d2@paul-moore.com>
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
Subject: Re: [PATCH RFC 30/32] selinux: add level_val_to_struct[] for  sensitivity lookups
References: <20260928174643.2458710-29-cgoettsche@seltendoof.de>
In-Reply-To: <20260928174643.2458710-29-cgoettsche@seltendoof.de>

On Sep 28, 2026 =?UTF-8?q?Christian=20G=C3=B6ttsche?= <cgoettsche@seltendoof.de> wrote:
> 
> mls_level_isvalid() is reached from policydb_context_isvalid() for every
> newly computed context, e.g. on each security_compute_sid() call.  To
> get at the level datum it translates the sensitivity value to its name
> via sym_val_to_name[] and then looks that name up again in the p_levels
> hash table, which requires hashing and comparing the string.
> 
> Record the non-alias level datums in a new level_val_to_struct[] array,
> filled in sens_index() next to sym_val_to_name[SYM_LEVELS] and freed in
> policydb_destroy() like the other *_val_to_struct arrays, and use it in
> mls_level_isvalid().
> 
> Allocate the array with kvzalloc_objs() and release it with kvfree(), so
> large sensitivity indexes can fall back to vmalloc just like the
> existing sensitivity name array.
> 
> The result is the same: sym_val_to_name[SYM_LEVELS] only holds the keys
> of non-alias datums, and looking such a key up in the (unique-key)
> symbol table yields exactly the datum that registered it.  A value with
> no non-alias datum still has a NULL entry and is rejected.
> 
> Assisted-by: Claude:claude-opus-5-5
> Signed-off-by: Christian Göttsche <cgzones@googlemail.com>
> Acked-by: Stephen Smalley <stephen.smalley.work@gmail.com>
> ---
>  security/selinux/ss/mls.c      | 7 +------
>  security/selinux/ss/policydb.c | 7 +++++++
>  security/selinux/ss/policydb.h | 2 ++
>  3 files changed, 10 insertions(+), 6 deletions(-)

Merged into selinux/dev, thanks!

--
paul-moore.com
