Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.222.43
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796907713;
	b=Xh/c1CPLB7Ib3PVS5jgENI2Ub2IRiiVbkZ7a1tMgWxXzR/WQKwsALHi5lStpsP7B1wPL
	 cCQf45YfygF+VdWnatKwfRSTNiUt0qt+SndSI7CU6O6bf6HmzWyO2qfSJgJHOtWiL8XaT
	 +XdwBaP8pEpFpJ+MP0nBhjO1hKl4JL3QwGHIaOUWbqegwGUFYgJcPCP/MfufKf5lxq83t
	 VLujwa0PcTAn1WNcdYXq5deeuhN+IKI6EJ97D2MJzQJF8ciptpmMwrSHsmgDrL4UkurrP
	 +OgI86Fwpm4DeHO11203aAa41pdweisLIzGdbE/5YeeEQ2qt+GgLOwrka33YSCJHaMQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796907713;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=Ex1HzOCnKbfOnkfu2GO57szvBkAx8uZaM1Rphr6jFt8=;
	b=nPItUy0Qwld7mH5OeLYHHnzYVS7Gy7mnE1xQ8boszkNNQAP5OLB73z33H6nu8Yzt4go7
	 M6eoPVohauQG0uLj/Q/2BZ1pfRzuNczGMfxLh7pzcSlMN15z4/jeWBI+lay+vLraMoHCN
	 wuxqjOiQPfGYoZJf3lYbt8QNZlDVBkMeTFQv1Ks5KOTZ1RIZotlZWj1gQWOk4oUqwLEXu
	 DSOT8pwuPWBEFi3Khw4f+hiaR8t5JUuoPkAUkPgZH8qiif4AgJGh0JwLwvD8fk73qCMtO
	 TzgmoLJEf+EBXNp6GE78/TfSTuAKYj6hBt67sWBH+aAS7AR9ez418eLAfTliz7i/3gw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=yoVXj4vs;
	arc=none smtp.remote-ip=209.85.222.43
Received: from mail-ua1-f43.google.com (mail-ua1-f43.google.com [209.85.222.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 80ACE606A31A
	for <selinux@vger.kernel.org>; Thu, 10 Dec 2026 13:01:53 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 80ACE606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=yoVXj4vs
Received: by mail-ua1-f43.google.com with SMTP id a1e0cc1a2514c-99bf7b97f12so560920241.0
        for <selinux@vger.kernel.org>; Thu, 10 Dec 2026 05:01:53 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796907712; x=1797512512; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=Ex1HzOCnKbfOnkfu2GO57szvBkAx8uZaM1Rphr6jFt8=;
        b=yoVXj4vsPvyf+JLl+0OC5PThyXnY2ur+nO9ClsFmD+arp70LiY78v1XYhjGB4QHX62
         hhmtK+SZkWRQS/fkkXpvZg1NIbkft7waaQpE+zIUkCcXYn9r1IrWx8wQOVmsqZPcarHN
         7Kv/4KhYdI0aNiM8mQ4w/uKUjgDdpH1vTOAXsF2eLoSEv7uLjH5Wj3OiqUQHUNuMf2Np
         gaa0c5ES+pBwn+13i5HhVo78es5KuL7hgR5lyUbPIW4vMAxFdaP1/xzjjeV7vvGqkLek
         SV85UKsyBCNjN/N8mUxOMjjwA/uhvXSxAc0Z+iOyj+2pzuZxJ9KT/epImSWoInWLgU43
         H8ow==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796907712; x=1797512512;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Ex1HzOCnKbfOnkfu2GO57szvBkAx8uZaM1Rphr6jFt8=;
        b=bKvXOL2hwbU7Ng+6a6Xmhg0H3jhBWW0/9ugmLFhJxBsxJoaQAbz0/SvvglyYUxBNZs
         YCUOsZbnaC5jaVYMRgolWM7zIZmN+z0688Ex40BRf9U0Sh0DzrZDlq6mlZkwjH4YRhTT
         F4vjsKzLlMMA6y/y3eKxcSDuQakgahCJYUjBrM6IxOnUKDvHUbNKORZ/FPCLZz186vZP
         9XQdIRv/pcdH1tfcTtXpFIxkOD00xnYpKJREjeNOhjBBmT9/JfIMkoUaWxy8q9Wb9BmJ
         NhBv1IgL8hAMtZXUgofO00RgDOQXd0K3NiOOtFnMLosXhBv3Ll0cmqVeGNTuRMpAOAp4
         eMRQ==
X-Gm-Message-State: AB4q+uGBitXyLbq/Th+YTRbdO0uh1laWxK8ugiwM9ED0mwAd4j4dZvif
	l00iiqU/zIVzQhydD7JoaY418GrqsJLq6hfiyubPcBYBP2se77RpVX69sPaUkFYt
X-Gm-Gg: AZFdTZe0ucnePsdrZbgwDtr1vX843AbGbV1FOdU+J4x59DaIqlLSXB7LxY+pE4HEOW+
	wjsAZETEPd0wd1zmPdk+j0KtB8RQ+7gJXowA+gCmaLL/Lmk+yHffS1z5sBFl1ig49rCTNdfeGZL
	qjxV8E83xLVGa20p9ySajCZ+VLVMNYbuuRvyVKdFdJfUvv0zn8pg28ZPFi8pJLxBspHOfOKr+9k
	owvzaymEwbSFiyD24LzrIXo1NINjEVlyLsAAkE8ld2+M09dQRJ8GGigUJbOZ2XYpZO6+m3BU5Gn
	5i92OIs+us2qy6ia1qVEHSZMLzy9gYzmXOpkmQGa4PG9AQ5gF9gjGHeWnF5wKh8HnFukIcS9thg
	r5u7/mHFrWzEc7M2Wm0VtaIKEpR8oCoCwIXw9pqQvWWxT8iY4PxypzV74C78Hksr3EKIQ7GuUJv
	C4b3K5S8rzZKsEYjaTwSclylkSwaEAb3UqXIraK8qEwRwQPlZcQ4LmB2WBRe+HaQi7JwGtpXR1I
	8V2RfkYL9CJyU6PAls1+/d2d1nAuhbu6rI9kaOLykmCSTcDE7c1MFzuTC7FnNKUeEge3GDY5Sgj
	6jzVN/6aphGSc3i0Vvz6mKA/JZrqNqhye33nfhN0uFxNFz90+zupIoZR0eszNVSG8WBdjaU48in
	EeP/+9lrk+A/ufybPHRQ3r0SB36BDowCTC1e21h6RBT9572hGieLIaI3qzyYfySN89A9bqsqzN2
	BCGjXX132l2qR91/3ai6nkP/+W9f8W1MOl3m74oeTk4WwlNA==
X-Received: by 2002:a05:6102:4188:b0:7db:1b97:9798 with SMTP id ada2fe7eead31-7db5b9bd9a9mr1215513137.16.1796907707743;
        Thu, 10 Dec 2026 05:01:47 -0800 (PST)
Received: from fedora (ec2-52-70-167-183.compute-1.amazonaws.com. [52.70.167.183])
        by smtp.gmail.com with ESMTPSA id 6a1803df08f44-923c313fd54sm40778716d6.16.2026.12.10.05.01.47
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 05:01:47 -0800 (PST)
From: Stephen Smalley <stephen.smalley.work@gmail.com>
To: selinux@vger.kernel.org
Cc: plautrba@redhat.com,
	omosnacek@gmail.com,
	jason@perfinion.com,
	jwcart2@gmail.com,
	cahu@suse.de,
	Stephen Smalley <stephen.smalley.work@gmail.com>
Subject: [PATCH 1/2] Revert "libselinux: bound the supplemental AVC text in the log format"
Date: Thu, 10 Dec 2026 08:01:31 -0500
Message-ID: <20261210130132.23189-1-stephen.smalley.work@gmail.com>
X-Mailer: git-send-email 2.56.1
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

This reverts commit c361ac586be84bd2cb0b359259511a19b1fdbed6. On
further review, this could break external users of libselinux that
hardcode assumptions about the overall buffer size based on the
longstanding libselinux internal limit. Apologies - I should have
caught this before merging it originally

Reference: ANT-2026-DE4NVEP7
Signed-off-by: Stephen Smalley <stephen.smalley.work@gmail.com>
---
 libselinux/src/avc.c | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/libselinux/src/avc.c b/libselinux/src/avc.c
index 932bc70c..bfb1282f 100644
--- a/libselinux/src/avc.c
+++ b/libselinux/src/avc.c
@@ -724,8 +724,8 @@ void avc_audit(security_id_t ssid, security_id_t tsid, security_class_t tclass,
 	 * so do not append the query and the result there, where they
 	 * would be truncated.
 	 */
-	avc_log(SELINUX_AVC, "%.*s scontext=%s tcontext=%s tclass=%s%s",
-		AVC_AUDIT_BUFSIZE, avc_audit_buf, ssid->ctx, tsid->ctx,
+	avc_log(SELINUX_AVC, "%s scontext=%s tcontext=%s tclass=%s%s",
+		avc_audit_buf, ssid->ctx, tsid->ctx,
 		security_class_to_string(tclass), permissive);
 
 	avc_release_lock(avc_log_lock);
-- 
2.56.1

