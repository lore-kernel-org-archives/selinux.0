Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=54.240.27.205
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798037564;
	b=ccxoMvxxueyRhiPuLlH8zh8JBssGPtchcT96YTgmlPUX1KdX9bGY2XSc/6wAWkB2nMr3
	 sW26eylH3AmulUGIRyKaUirg12OQoV6XdYFlLX3rGNV8tMKuoYNqtmvurxl0gpTC4XiXi
	 qlFsBdwKU3Q3dpKoeSGiKVTf9GnSYWp6FpdgRCHLZSyGpYaVvyYvkpRfdRUpZawEZU53d
	 icK4k1Wl9Jy8BzXSx4nt7SDmdA6jFmq+VVqsCocUCSqEJD7Dmyx1RzTy04yYDFaFHQr7g
	 Oce8ER6mZ05mVMnrZ15oUmTP3kt+9ySLC2LST+0qroPfvJS8aJCz0sq4dKjlN5cSWIA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798037564;
	h=DMARC-Filter:DKIM-Signature:DKIM-Signature:From:To:Cc:Subject:Date:
	 Message-ID:In-Reply-To:References:Content-Type:
	 Content-Transfer-Encoding:MIME-Version:Feedback-ID:X-SES-Outgoing;
	bh=LySusVpKuV4t8eAptYW2zLSeFRmCQxcwuPJkzSyk8I4=;
	b=tEz6rSYsLsymiwOC+KiA14Dq7JCeGeLvxIMLoNCYG5DpTdbzvh1QHUHqrAxy4iGQ7WIc
	 I1dYgAkmj6U9Y5FAMR4Orb7uRBf/wjaU1G3XP+yG2uAAx9s/3J8URu6oLFSnZJZWaEBf4
	 2qUZXxAhAFfUjN6NH6K6cZNPoFViTCHyXDXGQJQ/e7KBsvkAGzuTPXDbtWWHk3ZFU5/DT
	 TWyNEvIWQO+Gy1lr4jniMdx0alj3cmOKpEe7fRdltRI2i9PNOEdLlhsGdQ6NHnbTJmAlq
	 AvYcNN8I1gLB/3xKxOG2gEeHixzcgt2+WQKxiNLB6P453eG8tN6ZpWJQeQvidp3D92A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=lime-technology.com;
	spf=pass smtp.mailfrom=us-west-2.amazonses.com;
	dkim=pass header.d=lime-technology.com header.i=@lime-technology.com header.a=rsa-sha256 header.s=qowqvhjm6afz3clx5gdyljzijri7jh7i header.b="NOwvl/1G";
	dkim=pass header.d=amazonses.com header.i=@amazonses.com header.a=rsa-sha256 header.s=hsbnp7p3ensaochzwyq5wwmceodymuwv header.b=douu932+;
	arc=none smtp.remote-ip=54.240.27.205
Received: from a27-205.smtp-out.us-west-2.amazonses.com (a27-205.smtp-out.us-west-2.amazonses.com [54.240.27.205])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EB560606A31A
	for <selinux@vger.kernel.org>; Wed, 23 Dec 2026 14:52:43 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EB560606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=lime-technology.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=us-west-2.amazonses.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=lime-technology.com header.i=@lime-technology.com header.a=rsa-sha256 header.s=qowqvhjm6afz3clx5gdyljzijri7jh7i header.b=NOwvl/1G;
	dkim=pass (1024-bit key, unprotected) header.d=amazonses.com header.i=@amazonses.com header.a=rsa-sha256 header.s=hsbnp7p3ensaochzwyq5wwmceodymuwv header.b=douu932+
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/simple;
	s=qowqvhjm6afz3clx5gdyljzijri7jh7i; d=lime-technology.com;
	t=1798037563;
	h=From:To:Cc:Subject:Date:Message-ID:In-Reply-To:References:Content-Type:Content-Transfer-Encoding:MIME-Version;
	bh=TjeT/t600cuUWl812baaA6RftmbWOtfkzsRNeZfAZZA=;
	b=NOwvl/1GqDfLa+TlpEcN6i88vUlPDRGRAB/4zerh/hP17OzguD5YrdD4NYxVlLjO
	/p14nSDSd9MRWCoh/7l4VWNxEkgPU9fw4y/Y/gOdOO2Nzl/cto0iJXHCnuKDB8k7xWL
	5E3F3XgVcVtbuOBp3ORPCghZDMiWWwJhlMGjSYDyZXdQvpt29Lg1r8t70X7GiQtyU6S
	nePHOuoj9IXx7m9FgQjYMpbQZksO9O2/y02qpxJwJs6JCHwXC3ARK0+UKrLpd5kZxKZ
	aDXMxPDXaht+7EQahTytpdmZRwttQJhQ4/Es4gy5j+b3BOb3tSy/SPGQwi1t6ZOfELX
	VyTrIA74nA==
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/simple;
	s=hsbnp7p3ensaochzwyq5wwmceodymuwv; d=amazonses.com; t=1798037563;
	h=From:To:Cc:Subject:Date:Message-ID:In-Reply-To:References:Content-Type:Content-Transfer-Encoding:MIME-Version:Feedback-ID;
	bh=TjeT/t600cuUWl812baaA6RftmbWOtfkzsRNeZfAZZA=;
	b=douu932+wvsNHFtMRmOjPFvacpJM+j5THq0TwMjKPr31uUscnJQkvwOqqvK+wtSi
	SXcOM0tqrjh1oTB0wVLaabGEre2Hg5jQFO2SDGnDKE/Em9nLkODohAaYO+3j5pR1tFh
	23oSXW/+bN25n1WAG9HVgTGCTFP+sOe1BJuKf/9c=
From: Simon Fairweather <simon@lime-technology.com>
To: selinux@vger.kernel.org
Cc: stephen.smalley.work@gmail.com
Subject: [RFC PATCH userspace v2 1/2] libsemanage: relabel the destination
 after a successful copy
Date: Wed, 23 Dec 2026 14:52:43 +0000
Message-ID: <010101a2a363e888-0f0df229-4eee-487a-a613-f122a27e84f9-000000@us-west-2.amazonses.com>
In-Reply-To: <010101a2a363e495-c1807d65-d5cb-4364-bf4d-e4614b2b4c93-000000@us-west-2.amazonses.com>
References: <010101a2a363e495-c1807d65-d5cb-4364-bf4d-e4614b2b4c93-000000@us-west-2.amazonses.com>
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: 7bit
X-Mailing-List: selinux@vger.kernel.org
List-Id: <selinux.vger.kernel.org>
List-Post: <mailto:selinux@vger.kernel.org>
List-Help: <mailto:selinux+help@vger.kernel.org>
List-Subscribe: <mailto:selinux+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:selinux+unsubscribe@vger.kernel.org>
List-Owner: <mailto:selinux+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Feedback-ID: ::1.us-west-2.xARkzjMu0fo7E6GQ7417QKVSxxtxp2LwwGoVph/f1Sk=:AmazonSES
X-SES-Outgoing: 2026.12.23-54.240.27.205

A failed write, sync or close leaves the old file at the destination. Relabel only after the temporary file has replaced it. This preserves the old inode metadata on failure, including when a caller has linked that inode for rollback.

Signed-off-by: Simon Fairweather <simon@lime-technology.com>
---
 libsemanage/src/semanage_store.c | 9 +++++----
 1 file changed, 5 insertions(+), 4 deletions(-)

diff --git a/libsemanage/src/semanage_store.c b/libsemanage/src/semanage_store.c
index 8131918c7..ee018e506 100644
--- a/libsemanage/src/semanage_store.c
+++ b/libsemanage/src/semanage_store.c
@@ -1010,10 +1010,11 @@ int semanage_copy_file(semanage_handle_t *sh, const char *src, const char *dst,
 		retval = -1;
 	}
 
-	if (!retval && rename(tmp, dst) == -1)
-		return -1;
-
-	semanage_setfiles(sh, dst);
+	if (!retval) {
+		if (rename(tmp, dst) == -1)
+			return -1;
+		semanage_setfiles(sh, dst);
+	}
 out:
 	errno = errsv;
 	return retval;
