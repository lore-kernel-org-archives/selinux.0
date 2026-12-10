Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.219.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796920801;
	b=vwFhyxGq5OVT6vpN9xXywQhbsxhv62eSHcW2IWmwOLtcZ+FiCYHLs2gM9JJiIaebUZvr
	 ak0XkMrJruO5LH1tveNeU9VPi9p0v+9l8NTZN7f51riwhvX+8DrHyJvfylVinhIWJIVe2
	 5awTdhCoVUygt/DRNPJxjd58Gcr6i4Fg3IMhbwcQiluuMOMxiQOhspv4m0+Oyx7zwPDd8
	 vtBfvULnWRX+TN2QCLKQNIng8sYRzv/Jf0Z1XyEWcanoUdlTJYpq0lg2QAzJWAAe124dx
	 MqmMVUCbbRRKsCtjPf+unCsGirsGASKFztRU9hTkiReRUJV5uThHAQkT6JEQIPEw+WQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796920801;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=bPAiBw/n6TEh0ShyfJT2g7i4H5atl/cqk5EyrhCDHQg=;
	b=hSioDj9rHAXqcOnvh5Rtsk/biCpT3gh5LRDKd+YGUuTCzzbMgEqrl2PYR1LQeNfPtWpT
	 DD3RBag5Jws20DlpdRvvsr3PdnYj9A/Adx5Mj2r8LLJlf5GEFDkCQOq1mh01RxAINvEtg
	 ou4nltXAzdt3J6CnLI3RCH/HLRu70oeHLCos59u/cf0408b6VQeuitFT1lkhEI8xJrfl+
	 tmm9NIfIPUdDfkutbW8/ZkeKhwfi3Vh/Z+qcTaUoRkO1fg6HAl5YFU/TUfAduu3szjgFG
	 2aZtmxb//QmMOrXWHMrHGd5IVftSh16g81kAugURFnfWW6AP2crc7D1PRFv0u5GNyNw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="jxjg/oka";
	arc=none smtp.remote-ip=209.85.219.49
Received: from mail-qv1-f49.google.com (mail-qv1-f49.google.com [209.85.219.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BB0C2606A330
	for <selinux@vger.kernel.org>; Thu, 10 Dec 2026 16:40:00 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BB0C2606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=jxjg/oka
Received: by mail-qv1-f49.google.com with SMTP id 6a1803df08f44-923d573f6cbso7210076d6.3
        for <selinux@vger.kernel.org>; Thu, 10 Dec 2026 08:40:00 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796920800; x=1797525600; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=bPAiBw/n6TEh0ShyfJT2g7i4H5atl/cqk5EyrhCDHQg=;
        b=jxjg/okaG4rLdV/k9D71wPv3vSvjWY+lIDFOUyGsa7LvGld6j6ZqyAt1IO2mw4tLuE
         5v+R7vTuSie4zBOIWOyxk/T0M4blR3X1FNaF90Qjg2eCQTpKfxW9PvdhfMtuMuX5zNc3
         FtcKePSzj+yUAC8deppSN6b6P1+2WQt7UMU4MyrBKtiPM/uWhz63gKo3GhHb6QO94o68
         gOj7UQeMM46GlMIHLbHrqtg5ILiRHpxHc8E3jTunjZLnePaIeLmGlaqMt9yBS4T5TNef
         KjRmnghbMJeShbAEboO8hvwCdKnkp5hwK+YPl8a5AYxEp0ygNnNbsIt0OD0RrsgMO9T6
         7xBw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796920800; x=1797525600;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=bPAiBw/n6TEh0ShyfJT2g7i4H5atl/cqk5EyrhCDHQg=;
        b=FNONjF9n2kv5KDEaa5QtkT5LDukkse/j2K8VWx3x2BTHjSBWFBNumoBh20Aj6CTEId
         KguWnO7fmUYfe+q7Zeu/nX7PIUjVKMu0EcyzdFvDaIIyMxDjvBTby1rTw/ShmHItPBMu
         CbD1rHusTfeAKf8dDnfPk01RkasUjO7VJUo5Oiap+67WGo/ehOrGVFrfCJYtK2XybYpQ
         Kxc97JhUVeCtAXy/wN9jqiJQmoCdrS+lEi4XNKfcZnIAoPJfnkonanqGbLN2Jtk4OSCS
         Q0D0az6eQ5cj8kxakIQ410y63hkFY1bh98zLLi5x56QUFlZCYjXlnNsoGIFbaYDh8ng1
         ci5w==
X-Gm-Message-State: AB4q+uF1ERzJVYaFGmKd3zvrJ0W3zQKVUArpAOQYk9VRov+/muCznoI9
	zCGwcFQuYBi1xPKRfuAs12YP7xEnv2KHeZTYezAMUlYGF+e9v7QYeYCmgXGEWF1I
X-Gm-Gg: AZFdTZf6XJMeM3EqN8Pyd0L29Vgo3/H6TuE73ToRt5R25hvM5TQ9xo4QCpYga91YxXo
	wXg48vUOvzjr/zEbLsgEk02MsT22vILVT2l27SDYAJZr7068nMfTU+zNSVv5YB3ul0CEWwNrS28
	nsiBv/p2Rb4HcxGSFodIbIGKfCnCx+V4VMgGcMLHxIXIoZVWCIAlV/9x22tad38GsygNi011ARH
	6Ng5BTZXpJMWUIkYQorutCFAThmS96mzy6XwsyO5jTcbdhYPtZx2/nlK1k+5EzAYpPZ92PFBHfC
	MzaReCzMrvyMEXpl3Tf7TZVyBmfEwV8Q7je6uje6zk5/RclMyecuZ0wVXah/oI9wbw0xiH69lX5
	+uUrysp3RO0zq8QkMVAy2cRWuToOXu+XYYLnEU44NOo5Tdgsd14v56lsoHQwqeXfMPtLhMv5wqr
	8+XF4KmNJdZgNkT3kau9l2nLEYLM+FTtK/yZ4domW4LYQbB3XneQe7MhD4KQHIFF7hWxQ73Z6/5
	nrIwnaJclKIrV2AvpAJeg8U9X3lp3JvZgitgD07WK2S4d2nrxIVj2KeD/wqCum02eej9kduVWL/
	LZue+ubbotHQMczPnS0OFmVgeiKovMfxjP/H/dri+GC/Zb7wXHK3zT1pHlOhDR/ZsZZ2nFrWu/j
	tzZbf/+U30TWVWh/JSCyJwrpOoARVfRpka2F3JsVUTJGqfWrRIklwXRUGRAFC9ZweVUlyfW/AgQ
	BckY+ZHdFYBX5u2348iHBmnJSWWT4iYk0pdht+gvmMm98K
X-Received: by 2002:a05:6214:29c6:b0:921:f3c7:6aa9 with SMTP id 6a1803df08f44-923c3717032mr96003966d6.47.1796920794283;
        Thu, 10 Dec 2026 08:39:54 -0800 (PST)
Received: from fedora (ec2-52-70-167-183.compute-1.amazonaws.com. [52.70.167.183])
        by smtp.gmail.com with ESMTPSA id 6a1803df08f44-923c318a79dsm45013926d6.39.2026.12.10.08.39.53
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 08:39:54 -0800 (PST)
From: Stephen Smalley <stephen.smalley.work@gmail.com>
To: selinux@vger.kernel.org
Cc: Stephen Smalley <stephen.smalley.work@gmail.com>
Subject: [RFC PATCH 35/35] fixup libselinux sestatus format
Date: Thu, 10 Dec 2026 11:39:19 -0500
Message-ID: <20261210163920.26034-35-stephen.smalley.work@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261210163920.26034-1-stephen.smalley.work@gmail.com>
References: <20261210163920.26034-1-stephen.smalley.work@gmail.com>
X-Mailing-List: selinux@vger.kernel.org
List-Id: <selinux.vger.kernel.org>
List-Post: <mailto:selinux@vger.kernel.org>
List-Help: <mailto:selinux+help@vger.kernel.org>
List-Subscribe: <mailto:selinux+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:selinux+unsubscribe@vger.kernel.org>
List-Owner: <mailto:selinux+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

Signed-off-by: Stephen Smalley <stephen.smalley.work@gmail.com>
---
 libselinux/src/sestatus.c | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/libselinux/src/sestatus.c b/libselinux/src/sestatus.c
index c83f28500998..607216462b1c 100644
--- a/libselinux/src/sestatus.c
+++ b/libselinux/src/sestatus.c
@@ -499,7 +499,8 @@ void selinux_status_close(void)
 		selinux_status = NULL;
 		/* Closing status alone does not discard an inherited AVC. */
 		if (!avc_running ||
-		    __atomic_load_n(&fallback_pid, __ATOMIC_RELAXED) == getpid())
+		    __atomic_load_n(&fallback_pid, __ATOMIC_RELAXED) ==
+			    getpid())
 			__atomic_store_n(&fallback_pid, 0, __ATOMIC_RELEASE);
 		return;
 	}
-- 
2.56.1

