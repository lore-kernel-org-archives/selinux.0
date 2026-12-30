Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.219.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798660224;
	b=nu6MJV6pkcS2phexoEE291V4FC15JZTRb47wWh2OpdCaNJrqboEShJZ/u5X8xix/OGED
	 R0kIbF8e+ykaToLJ21HSkV16vj7OC2IvML0EohAlPd1ekZwjHsmSjjgrotx9UK2gl96yE
	 DPGbNiueOII1kapzvTjmzNEooqWSXeF556+SPi9CNNIVY+or2Ymq9UIa5Zb7ufo90pYn4
	 y98lvnBZBAVf8sJCfseZxkHmeMXaF4QEIngl6SMhNFAWZU4SOaWHGNLAkLtVe7gOgQY+g
	 RXxc3vZNq9ga1LR2wdaFEF0p5gSAUXaOX9HUDXV6Qcp75NiuTtZHXnNeaD7nB6x7OSA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798660224;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=m83AZR1m5m/ZaXxHZXRTiNwYfVcAQQiMT3MXlmA7v+0=;
	b=4ard3R3zTBv62FrnX7cyzY6KDIUJBB3ypCCW/ihBCUSw537eKxIz24IvyLiYh5c6Eaj9
	 S1aL4wxaZpiK+KXqjz5b0dpFluvTzrGXpI+TrFp5iMg6ozltG7A73O6Wa7Z68UcIwqvjC
	 78rthc9sNLPiUdPyT31hKjBvXMFHCWzMoCZL8NJVtW5QUFQiRLpaJ2YgP2V6jOGLmGor8
	 Fo6OlCMtwud/lut5lQswi5pzsr+gVUmGFFkt5iOJnLqoL1x4Z2uti3KK7lI88+BwyQzWz
	 GOooHzGf9VY8UpcZb/WtMnzKxYL+TK4x0bz/0Ta8OZWCtwzOCfXgMs62pLl7g81aWkw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=B7pIA883;
	arc=none smtp.remote-ip=209.85.219.44
Received: from mail-qv1-f44.google.com (mail-qv1-f44.google.com [209.85.219.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0420A606A31F
	for <selinux@vger.kernel.org>; Wed, 30 Dec 2026 19:50:23 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0420A606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=B7pIA883
Received: by mail-qv1-f44.google.com with SMTP id 6a1803df08f44-926556efd5eso94277446d6.2
        for <selinux@vger.kernel.org>; Wed, 30 Dec 2026 11:50:23 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798660223; x=1799265023; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=m83AZR1m5m/ZaXxHZXRTiNwYfVcAQQiMT3MXlmA7v+0=;
        b=B7pIA8832o6DFOssFZAIKAIKwxXRcheP2AwSSDunjW8k2MAQnimkaHggmh8dIlqJ2f
         z28G5/B083YAsNGN4Sp6PWfQ8ERBeNR8GJ83QGY6wITXmb+FgVqtpAibOT8IljDCmiaT
         NzxQSJQjLiDjufbvfeIQdnBoI8mFdpdPjwiVekKulQljTTXvR5Cx+VaN5DGdDMjiikGG
         zhRMA3/I/BuGD7CN6ubhyi4E1ewWzO1scIY6/7jvbtv4Jcyu/NxrgtkS06EqWFDJHB0n
         SrrHszcTvBOzAWJY7cs6usFdUG+QZzSeFY0VzWc1b9k2bz/db5Sy2Pil7aykVE4WX3wz
         FxWA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798660223; x=1799265023;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=m83AZR1m5m/ZaXxHZXRTiNwYfVcAQQiMT3MXlmA7v+0=;
        b=1qMVMsTH0MZQgh5iMrP8bIFrY4m8Qd6NF5SytxeYSOgOXUwG9M7Kddg37+oEClSK65
         I6VxXx9axLL1TdNYpHEQlR04yrmxlUbNOlE7yYiwLgeznLEXqAQazQdBV835ebcTZEdm
         e6DBjnl4gEIOUC4BJYm6F+N/z+7sspr6D/SKgM2GtCH4yhdzC3hWWZ+GygQqLJW8nCxd
         ghEPK03K8Mhe1ox2Anv+woHynnvDRmCXGjOOC2MFFbkxcfoo7lK/Vuqaz+AqzAQVLFF8
         tCKtZfrLS1ZDJCjtAn4h1LlQ4HmBjSEjHZLg6r839B0CEKD+0XzUGJaEJ5ievAD8X4b9
         jq2g==
X-Gm-Message-State: AB4q+uEw8R+6WWaDPWiPpQ1bxHlWxesbKOAbzWFCdTop1t+n0TXsiP7S
	kl+HPYxN00YzK0XbNf7UvbetQkGZ7NYf527765fNSP4A2VHt57kWjUrp2jvaTC8X
X-Gm-Gg: AZFdTZdffvlAuEwcRrfdoubJJzqe8EZoirw0qb7KwnWsEVIYjIBjfBVaDcwWQnV2smV
	Sz3E1fQ4YZ1UFqgf/gzh6eVkNZPoSwQKENL8Tt4wDupYjXMmIzMtoVqI18nEOMa1KQyVYPyOAT7
	eGOtxr9IKEN6Ez1fk3kD9WYvlXYPDx+3lT0TG9w8BVH/uUs70rtuxFRZdu0ijZh2v7GaARy1k5U
	r7Tr6ISkgmxST9cjOHuPsADc14nYZ2grADdUYj0eCHVfBdjDc585BJdcWUaHIUMSoarzfTno5T3
	uEPRkVPIrSm+6auyNYneDMWkuaVTAG2B4wzHF3T8fyh9pphxBt4F1u/MKIjXFeSKYLrbiRB5EEC
	JLRLwYftI9dXGDQUk/IGAyCJ1kuMzqzeqnhv9dje6VbZkLauFD0Kk42PdzUj6nRLNZfObmnaYxI
	LwclJBxMjvJgOAH7cnUsZYCn2jBSsnsFoKzMVt+bhi6YQDl4gG/3CVUKSphG0PbZGhWx0Htc2p/
	PW6peFLtfqngKsR1DD4niAbByEUt0NO5SMAn8yL/Z89fEOHCClWnPg5igkJPf0bSzpNkDgeOuA/
	4ANh1pQiVdQEcsNcRrpBk8S2LgaCglg/vFKOQVLiXzaXTO6feE2d6xJ+WvmweFO7H7ky9PMuRyV
	t0EqB8GzdvrXHvDMDBABX4/6T3kTS4VLI1s7kR+yIx9cb+vGjmMVg0tOtc/gbjQ04SXz2WzdJfG
	XFcH7h4LQQZWQBaBZRtEKCKZts+dbsXmydIy6E9nL3MT636BngTsmgsApc37afNhbBB+mv
X-Received: by 2002:a05:6214:440d:b0:924:8db4:2242 with SMTP id 6a1803df08f44-9249fc5ac48mr446855526d6.8.1798660223030;
        Wed, 30 Dec 2026 11:50:23 -0800 (PST)
Received: from fedora (ec2-52-70-167-183.compute-1.amazonaws.com. [52.70.167.183])
        by smtp.gmail.com with ESMTPSA id 6a1803df08f44-9248314a9basm269284746d6.21.2026.12.30.11.50.22
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 30 Dec 2026 11:50:22 -0800 (PST)
From: Stephen Smalley <stephen.smalley.work@gmail.com>
To: selinux@vger.kernel.org
Cc: plautrba@redhat.com,
	omosnacek@gmail.com,
	jason@perfinion.com,
	jwcart2@gmail.com,
	cathy.hu@suse.com,
	Stephen Smalley <stephen.smalley.work@gmail.com>
Subject: [PATCH 03/37] libsepol/tests: define _GNU_SOURCE for vasprintf() in test-ocontext.c
Date: Wed, 30 Dec 2026 14:47:33 -0500
Message-ID: <20261230194807.4107545-4-stephen.smalley.work@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261230194807.4107545-2-stephen.smalley.work@gmail.com>
References: <20261230194807.4107545-2-stephen.smalley.work@gmail.com>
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

test-ocontext.c calls vasprintf() without defining _GNU_SOURCE, which
vasprintf(3) asks for.  The headers of this glibc declare the function
by default, so the file builds here; with -std=c99 it does not:

    error: implicit declaration of function 'vasprintf'

Define the macro before the first include, as test-neverallow.c does
for the same call.

Fixes: 29419ccc6406 ("libsepol: print node addresses as text in error messages")
Signed-off-by: Stephen Smalley <stephen.smalley.work@gmail.com>
---
 libsepol/tests/test-ocontext.c | 1 +
 1 file changed, 1 insertion(+)

diff --git a/libsepol/tests/test-ocontext.c b/libsepol/tests/test-ocontext.c
index e6ec6d7ee169..62590d2402dd 100644
--- a/libsepol/tests/test-ocontext.c
+++ b/libsepol/tests/test-ocontext.c
@@ -1,3 +1,4 @@
+#define _GNU_SOURCE /* vasprintf(3) */
 #include "test-ocontext.h"
 
 #include "helpers.h"
-- 
2.56.1

