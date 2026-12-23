Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=54.240.27.69
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798045312;
	b=wJIMwTGAS9RKCujxZeRBD3Wc6VpBZ30tb6PZIXgJ4OOffhqJZo6JkJZh1bt0dvjAUT0i
	 rpqorTlfNCjWL028MDvdUONZSLDtyHLih+5pd2ueSthyOk1yYggvSD6JFCESROdmK38Rp
	 Ewx/f4+Oez4wjnIdjQejYYPf3AKYTKZV9ZDNQOGiQtRvt3o6xjjiUaJXSBLsVqDa2WdfA
	 vvGUf+iqYBlHzgq/ot3fDOEjjjnEs6JqAh/efGam0sQCoa/cCjPlV9pUGg6jcdMQpYVmX
	 BuWNJYbwDTF1OvZpx1n6ZeYof1OETX29/A+dytai1tjl5R72Kh7z7J4/A5CEDRzFNhg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798045312;
	h=DMARC-Filter:DKIM-Signature:DKIM-Signature:From:To:Cc:Subject:Date:
	 Message-ID:In-Reply-To:References:Content-Type:
	 Content-Transfer-Encoding:MIME-Version:Feedback-ID:X-SES-Outgoing;
	bh=iPHg2N8qtFtczpq809C6ox8+XsG4s+Ts0e9td+wfDxU=;
	b=YUJVu1/kzG4M1I10EqlznAgyhzWvMJsUtOyW4MNHo61BBiAN5PeelBz5Ntz82IwbmMf5
	 iyZkaJkgAZ1frssZWXP6/UaJ8m+ccGdV5G2k6khNpjwmxYa0ma6hZWyu7B2NjFinMDWTF
	 OpOuJGnl2zvN+09D0qJreTn1qDiNVUEsa+0gwAWumucw5FVYlKiQwei9SAoYACvPwW9qo
	 0D6jAm2hDPCm3wcA+pii9EugTc9NqoGN3L+P5k6ch1inDgy4c1+Ki1t5NTiZw1u4qiwoe
	 vNEfw47hrdvB3d1uc4XAUVd4WHTHollwqj/buSpA5SPHicRFjVxvAW3tdWdHObqunHA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=lime-technology.com;
	spf=pass smtp.mailfrom=us-west-2.amazonses.com;
	dkim=pass header.d=lime-technology.com header.i=@lime-technology.com header.a=rsa-sha256 header.s=qowqvhjm6afz3clx5gdyljzijri7jh7i header.b=RV+ELcFx;
	dkim=pass header.d=amazonses.com header.i=@amazonses.com header.a=rsa-sha256 header.s=hsbnp7p3ensaochzwyq5wwmceodymuwv header.b=04w2RYTX;
	arc=none smtp.remote-ip=54.240.27.69
Received: from a27-69.smtp-out.us-west-2.amazonses.com (a27-69.smtp-out.us-west-2.amazonses.com [54.240.27.69])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 331E2606A31A
	for <selinux@vger.kernel.org>; Wed, 23 Dec 2026 17:01:51 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 331E2606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=lime-technology.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=us-west-2.amazonses.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=lime-technology.com header.i=@lime-technology.com header.a=rsa-sha256 header.s=qowqvhjm6afz3clx5gdyljzijri7jh7i header.b=RV+ELcFx;
	dkim=pass (1024-bit key, unprotected) header.d=amazonses.com header.i=@amazonses.com header.a=rsa-sha256 header.s=hsbnp7p3ensaochzwyq5wwmceodymuwv header.b=04w2RYTX
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/simple;
	s=qowqvhjm6afz3clx5gdyljzijri7jh7i; d=lime-technology.com;
	t=1798045311;
	h=From:To:Cc:Subject:Date:Message-ID:In-Reply-To:References:Content-Type:Content-Transfer-Encoding:MIME-Version;
	bh=vTjdn5RJcz5l67z7eTh2ulvPtYhO6+RmaukEFeQQMao=;
	b=RV+ELcFxMy+KcJ9uLD81cchqPA13iTaIba8Ny44OM0B6t46FOhK4yWHo0IQ4IEks
	vXgldnjq20seDbQYA4Vof5V5jOhuT/eJNtdoMLeEDba+/uBBW8srPNs6Z4I4gFzc7C2
	Zhdk2U9p0oFMbtW9s5naiwYriaWg3xArhMzubKTLV/776dor5NWFS3c0nW+XcvSl1Ue
	D1F/PxHAKblo7NI1oN6B/1vdC6KEyRDKaBIlrYtTIHj6jeeoKmOduzWQbRQFTjswJd+
	P3g0YT9gk5xufBMo6e/yeVUK3F+y26LSDzvyYScix1G8U+6M0jTwJjWNnbTTRt1ofni
	We/ZEqg8JA==
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/simple;
	s=hsbnp7p3ensaochzwyq5wwmceodymuwv; d=amazonses.com; t=1798045311;
	h=From:To:Cc:Subject:Date:Message-ID:In-Reply-To:References:Content-Type:Content-Transfer-Encoding:MIME-Version:Feedback-ID;
	bh=vTjdn5RJcz5l67z7eTh2ulvPtYhO6+RmaukEFeQQMao=;
	b=04w2RYTXM/5ljNtWmV3b3KbShpY0Lbm/IyiDTTsaRjSuwzMvrckMIdsrryTPVdCm
	cl8P2AwHf3QgvYqj8Svy5Aq9cHoiTQo5AP4RZWb5gDwfe93DBtAnWxqFD4UnubjlK1g
	e/ZVXMg8VDzE3fTIQm1rCV8l64qG2uZaDRvI92Ms=
From: Simon Fairweather <simon@lime-technology.com>
To: selinux@vger.kernel.org
Cc: stephen.smalley.work@gmail.com
Subject: [RFC PATCH userspace v3 1/2] libsemanage: relabel the destination
 after a successful copy
Date: Wed, 23 Dec 2026 17:01:51 +0000
Message-ID: <010101a2a3da2217-19d3f4bf-93c6-4a0a-81db-741d56072690-000000@us-west-2.amazonses.com>
In-Reply-To: <010101a2a363e888-0f0df229-4eee-487a-a613-f122a27e84f9-000000@us-west-2.amazonses.com>
References: <010101a2a363e495-c1807d65-d5cb-4364-bf4d-e4614b2b4c93-000000@us-west-2.amazonses.com>
 <010101a2a363e888-0f0df229-4eee-487a-a613-f122a27e84f9-000000@us-west-2.amazonses.com>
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
X-SES-Outgoing: 2026.12.23-54.240.27.69

A failed write, sync or close leaves the old file at the destination.
Relabel only after the temporary file has replaced it. This preserves
the old inode metadata on failure, including when a caller has linked
that inode for rollback.

Reviewed-by: Stephen Smalley <stephen.smalley.work@gmail.com>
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
