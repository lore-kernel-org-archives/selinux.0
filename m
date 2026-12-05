Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.160.175
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796441367;
	b=LIn3lHuW7Q33Fbwbpv1uNHzqRwU+cXhBK/tK7Swefb0txZO6Nx+dwi9nfBIJWwd1XNRL
	 eRFVGtdg/rJau8eTrjaQdG0OOH69Tc2YaRVmidZE7R5bC5fuWSXS5329KNSAdyTNwzBb3
	 CvV1bxg02RKKyqVFP+o/fnL5FAP6QzMAMOQjy9DIU1jQigYJGzrLVb0z4hWP72zruegAh
	 tKoOu4R+DikvByRtLhgbYIgYjNU8LN9qu9M5nljKvUO+T3zAP5X8LyqqGgL0ZvGDtylWG
	 m62V7r+kKBzV3gQqNHVLm6uyxa7c5VxAo0aCYemKEnX2OEiBCYIGNZDQwtsVOj7Gb+g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796441367;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:Message-ID:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 X-Mailer:From:To:Cc:Subject:References:In-Reply-To;
	bh=/tZsNsEmY0uYxpHIcvSjoW1E2NNEnqpbqsDHog9EkZY=;
	b=R0VyCy4Nr2JV/IbjRZgRzzZQt6t+0dwDYSzDD1fcke93ny3vMctGqsOglarLMRwWkYnx
	 S+psoXYq1nhmMdI7k8WeGeJFLD8YygCDmCEy2RzMAnq/YUmmd7c3gtItxG/JOvqHj3FIH
	 XD1SmVtjAE2JF+N9Acz+GhKC4PewC8+HU9k1nt9J76zIBaociXRff1Qx6P0a9n6RWhUzF
	 xHuS4R+9vsbkYiIJruOi6nSZnhHkHz95HlpTbU2IUx+sV0rWKyPsL9GostHSIYpxPjtYZ
	 iiWmNCHlvAJiJkq5MliIWyGNUqA/SF0lxB1viScJhEZOcOk6x+cBH0gsqwgWyNRlTZQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=paul-moore.com;
	spf=pass smtp.mailfrom=paul-moore.com;
	dkim=pass header.d=paul-moore.com header.i=@paul-moore.com header.a=rsa-sha256 header.s=google header.b=JHBrBsej;
	arc=none smtp.remote-ip=209.85.160.175
Received: from mail-qt1-f175.google.com (mail-qt1-f175.google.com [209.85.160.175])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 78821606A336
	for <selinux@vger.kernel.org>; Sat,  5 Dec 2026 03:29:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 78821606A336
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=paul-moore.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=paul-moore.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=paul-moore.com header.i=@paul-moore.com header.a=rsa-sha256 header.s=google header.b=JHBrBsej
Received: by mail-qt1-f175.google.com with SMTP id d75a77b69052e-5361e313e63so17625651cf.3
        for <selinux@vger.kernel.org>; Fri, 04 Dec 2026 19:29:27 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=paul-moore.com; s=google; t=1796441366; x=1797046166; darn=vger.kernel.org;
        h=in-reply-to:references:subject:cc:to:from:content-transfer-encoding
         :content-type:mime-version:message-id:date:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=/tZsNsEmY0uYxpHIcvSjoW1E2NNEnqpbqsDHog9EkZY=;
        b=JHBrBsejm+wi1ng+3aJuhVIr0UgO4R3+rE4057i0hiJEorCVSDXZzSJYl2s2FftGrU
         Yj4ilaBYU8AAItvP3N+aiVEU/S/MkgSAG6i08s9xLqp3vwneNhuR57QMn7/yHMzN74WS
         dSR468qbunuW5yoxkAlCnEDt/HBCOdxGWDq4/S82W2IvxCz87LqdRfXFN/mRkni7pp1d
         xbVX35sSQYPmkh/yTW4CEuOQ7/sWgRDabwCS0CBxFTYOFo1MDZwWg12QVLCbCaA5n3zg
         uWVzu+H9484c3Gqb/4iVVa7H+W1y0+j8GX9dzbHNyG1Vzty7y5d9YPgm0QFAtFFCXSZI
         GoTQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796441366; x=1797046166;
        h=in-reply-to:references:subject:cc:to:from:content-transfer-encoding
         :content-type:mime-version:message-id:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=/tZsNsEmY0uYxpHIcvSjoW1E2NNEnqpbqsDHog9EkZY=;
        b=KyqdXCI9nZw+xkk7doA+8rHqDw+WGcf+ZbJn7AXxf6vNOmdyZX3H8cDINYRd4B9/cW
         CwbBzZr/0DTKSYFB0hfyK1afQ6hDDxElv3OsspR7nM9gLOhp9rcigvTzTI6Hfu5GlrX6
         q2HtTosYaPS1MJl0zfrSMmwbAT8yqCkWsSWxt0K38HuGX2xFGGA4pG6f2UgdG2HULvL6
         zHnZze0NavNhIYETsoimtI9xMrUjQQMbxO4h9PT3RytsuM8fHBAL9ZvMa/16blS7Nqp9
         b+SqjDeWoLIgWMmAyHGjVwo+zaLapZPGtZtNzyFECAZRVa0FKJODG+QQltxZT2sYk4EZ
         YFGw==
X-Forwarded-Encrypted: i=1; AL+hErHrLQahFE14uir1JdgwGUY+NXR1QMammeW1ShsNF2Iwvr4dRlgt4e5NIldETqI89lS6M3ZRBBrP@vger.kernel.org
X-Gm-Message-State: APuU4Z8gajF2nmtq+Zr3cjgBIq4CtBjRDQBPHWwIuymn53k2f/Hx4QGT
	8J1Iuaggyo5JZi0IvcSKP+iMF1voxPa86djzwul9Q3irJ0zo1H1iefPEZpCQM1z2Vg==
X-Gm-Gg: AZFdTZcLCUmgCS9CeDqCP3nOq3dQlFkHLtASYY0DgcaMfKFLnDk+Xo5I0zA/mA58uAS
	2K7Nni3lcqNDzSBSj/X2/7954vz9qXhcTs7Hnut3WURsIjo+Nk0zV8WWl6UOg+mZCdLRx5R1rHI
	GZWze2YOwBPseKoxQA1UXJxJu9hyGP24YXesYeftC8v7jDrWRvgGXb+BRa7WLM0gdUDTO3BiWsE
	aofNHfM2QppqL7SxTwp7p2gPsqwivSJuEU+YzQ1SuEcAqtp7chVOUAyVdGA2HDmn3JV6IYPT6JE
	pgMZiHF2qDmMtwGqxoFWz/h/fTmyZ2RsGdHFc824fGBT4il52ndGMbfgOyaEvtpe9FikgbZmL4C
	DjGqOhgAs4KpOrsZQeDi0FPSWaAYDbxZqonfCWjCMfpTBYuj1xAGQETQ23MM2gwQ/DCU42Zh4DX
	YZD9igg4SSL7jA3rNIfoPsyeVFzsYYs9B2KdVR2dHTg0mQpNNV6q7qWCSsNpnxpMs25FsXJaKfh
	QaAovLdztOTvGQESpe/yRYDX1M2rdtKwu56USLfVg0StHnxhSuAbcXzNncYi3fGuBZIKI7Ab+DI
	b1e0qgepG8Z/XfZn4QqstezLgxkYSWGO7Lbr3obdy9hfAPr82+RKf6qyQkQWBWbli3s9YznK+oX
	PJ5qQrxSZKc0rH3t7+ixmFPuhGw5hRA==
X-Received: by 2002:a05:622a:1386:b0:55d:3201:3084 with SMTP id d75a77b69052e-55e3896ccaemr66051301cf.14.1796441366666;
        Fri, 04 Dec 2026 19:29:26 -0800 (PST)
Received: from localhost (pool-71-126-255-178.bstnma.fios.verizon.net. [71.126.255.178])
        by smtp.gmail.com with ESMTPSA id d75a77b69052e-55e3669008fsm35964121cf.26.2026.12.04.19.29.24
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 04 Dec 2026 19:29:24 -0800 (PST)
Date: Fri, 04 Dec 2026 22:29:23 -0500
Message-ID: <dc236c85a9d9fea6452f2a878718fb36@paul-moore.com>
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
Subject: Re: [PATCH RFC 32/32] selinux: drop unused policydb parameter of  context_write()
References: <20260928174643.2458710-31-cgoettsche@seltendoof.de>
In-Reply-To: <20260928174643.2458710-31-cgoettsche@seltendoof.de>

On Sep 28, 2026 =?UTF-8?q?Christian=20G=C3=B6ttsche?= <cgoettsche@seltendoof.de> wrote:
> 
> context_write() never uses its policydb argument.
> 
> Assisted-by: Claude:claude-opus-5-5
> Signed-off-by: Christian Göttsche <cgzones@googlemail.com>
> Acked-by: Stephen Smalley <stephen.smalley.work@gmail.com>
> ---
>  security/selinux/ss/policydb.c | 22 +++++++++++-----------
>  1 file changed, 11 insertions(+), 11 deletions(-)

Merged into selinux/dev, thanks!

--
paul-moore.com
