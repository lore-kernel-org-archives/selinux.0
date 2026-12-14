Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.160.181
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797271670;
	b=n1vUG/Lt5Z6ylCgR9gsDjawfrzoPI8zuIudpcECbidK7CeIQ33j3DmhA00wo+pBPMXpH
	 tgxttDYoX0EO9RWeh1NO47sAJ74aj94ywTIJ3MY7/cOc742r5vD/HKLTWMM/XpNsigD+7
	 IHnPWI3vVQYvEIy2x7ST6QPQOv8uTJrnuxXwuIq45TQAGy/X657fM56xqRTRjeoqM9O1A
	 TFipVDFrem1eIBfgBW5ogGnM8ZS3+T5JAcBfGqHCnTVotcw6hzk4cjFfhkUkb14vVie1s
	 LvEwn1SkGf5OQ1elavaSZs5R8rMe6WjlbeWteoEl0E5m+NmSyBNwrZ+SogN0B92HObg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797271670;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=9eYCV0IJzh42KdkkBebCCqyY6IVq9N4zRfGKo3kqf0c=;
	b=KZ5tlBMmoRh0p3Rmz0++0JLyiPEPclM3gMyMPe/0EOvOBbJOqMfG1iXsnNm2oKFuRPYP
	 KTWfX7oYZl5V4QhNNpLW0DtNjNfF/oZ0CZqY2AJa457vpJA2UpXjxbijmMF5Zb/pt7w/9
	 T4tFSXyxFP1BUtv6SbdrI1Cs5h4/Hygo7UDksWRPbMYhf9BAxsbeyFvdeOEvJ5bePmMmA
	 54bHhlBpKsVtgIDktGIYSXYjPvEMFJIil22yNSt71NbAY40p5c85GM0nagSX1oT9UHuX7
	 ZX6Jb8DBjeEJi+bDux5dEyXNuJWUyq2tTPRa3vqpBtN3Kbjc9bXQlDZkFpwaWtczNZQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ozAep0EX;
	arc=none smtp.remote-ip=209.85.160.181
Received: from mail-qt1-f181.google.com (mail-qt1-f181.google.com [209.85.160.181])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 67D7A606A31D
	for <selinux@vger.kernel.org>; Mon, 14 Dec 2026 18:07:50 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 67D7A606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ozAep0EX
Received: by mail-qt1-f181.google.com with SMTP id d75a77b69052e-536c8f958d7so24289061cf.1
        for <selinux@vger.kernel.org>; Mon, 14 Dec 2026 10:07:50 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797271669; x=1797876469; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=9eYCV0IJzh42KdkkBebCCqyY6IVq9N4zRfGKo3kqf0c=;
        b=ozAep0EX62bryvErTkB7UOliNqyjtN2Ver98zM5ab5D28vlSZpWy83pUEblLHnIvqH
         Zj/GUk7jfDV4qS6rv8gZ5gi7uplqQE0L44XwpMap8fORXyLQ0VSAK253y25DzoQmv72V
         ZHPncVYHcfDY/wmTX+ErEYSZ4hx+HfMT1X+GTvt5EO9nGv6mT4vpnAkbXDTl7fjRM5jH
         iQlhT41/wMzdOH8e5j6B9kwufLBwKzg8umilkhPhivzVsuor7CFDS6VHBtW7zHREg6QR
         ooBKn0N9xKaoB14QH7LoLMrihDMwGirG74CMolvcaFhw5pS9vJtFT5ZJpt2fngLIT0ba
         1ffg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797271669; x=1797876469;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=9eYCV0IJzh42KdkkBebCCqyY6IVq9N4zRfGKo3kqf0c=;
        b=xUxL9tO+Vg5MHbcWrwTOMNJpRsRZpqiOtAxwlM2k+uP0TBrimwxNZN/bWeemU1MfZm
         cWyqSUAHKkyp/oZ23ZDMpERJ7PH9I1IYen3NsCNrncWydDGHErm0puhPkAs/eYCotVbZ
         cSwC6FSSR5oEuiwhxPtzf8RYXmsEW0OuQc5waW4XGUWLUrmogAwZIJiwpkVJMKepa7Am
         o5AU08AZo/dz2FGobI+RXNqPa2G8VpmXg0WYb1fcVGAVXvE/Edt0qYk6fTxmwDohFx74
         BEuZtp+rWaxKmT1hZhEHW0kV5Rhh2vOUpL0WIHEs5uRE9rv/WIY6bkm6VQqCsCyXaN+9
         YW5w==
X-Gm-Message-State: APuU4Z80IRn6T34e+4zl6n3Aw2vNs8YbVoe+l246m0n00ELpwjtGofOf
	MQcWfoQtK9QQkL28iGVSX32UGMvcdKJbw4lopd9r3ZeF7r6Qr32H0Q6QB07UTsvX
X-Gm-Gg: AZFdTZf0WTD2dQR33TIZM+8h7qs7i7m3Mtt7v7EdQTuE3EY7QZR8LIs6AJgsj/YM07s
	4BN6xq+ynYrTQkq4w3q7WnRKu0H6ut2NywrRPaaS20r7C/9chqj/uOr+rI0Ku80C+ofMIj7nMBG
	yKJrqvw1ewTP2pHrElNA4fhofN+ssnAe6SR0xhOsWB+CBqAVO6H7Ed1qTAFUUMxk1ZtE17xm8PU
	RIxH0wklTzHC77SxBkN22tU9pJw2dxLQHdwdgR04J3oSrNEs49Psz7xt5Ofpv90dVvXiiqIxf/q
	HEreY8QdTAzbRv15sgeUp+ItFp5kFxWG88UdaLnd3GgQKQAnVE91Mj6AKdI2bLKQGuV1d00Vlqo
	hizely3rTSkyCk5Dn6jt5agV9r6U/KCkBgRhuJe9jedK0SB2cUUOtlqxsqQ0Y6uVvCfyM9PMzwF
	OIfpAXqq1IhHWl0fLQ15CBEPGT3Ca/PhIgyCvveLFQrVe8pjIVhPStKjHNq7pSkyJ17YfgqXYcp
	Umv+nf+jGf4pRUIDnLtPi3+gi1j2rilZvc6xxv5gQqA1e5mflRJXgrZBSRpH9gjdVRxCzXBZbdL
	jidR8dcHoaZgNJYfjXBMNPtonH6CzJhgOoHoHaGPvTui3N0CGBrbJWGbA6ldZs+wKGvF59WJ/vp
	1HBQzuDcoS1LMFy/rgxcV88E19sPblqNFv2UviDEsJtaVA5qI5kFGfDgI8jVLVH8Wb+9U2FBg0m
	emu1gW0cbFgDt/48ZBdor9osKDUSz9M+HGYYwKq6SzGb+DO2oQa2UhnXR1e8KtTUegCCaJ
X-Received: by 2002:a05:622a:ea0e:20b0:560:2b9f:4b14 with SMTP id d75a77b69052e-5602b9f57acmr14457171cf.19.1797271669109;
        Mon, 14 Dec 2026 10:07:49 -0800 (PST)
Received: from fedora (ec2-52-70-167-183.compute-1.amazonaws.com. [52.70.167.183])
        by smtp.gmail.com with ESMTPSA id d75a77b69052e-5602c41a6a4sm4491081cf.19.2026.12.14.10.07.48
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 10:07:48 -0800 (PST)
From: Stephen Smalley <stephen.smalley.work@gmail.com>
To: selinux@vger.kernel.org
Cc: plautrba@redhat.com,
	omosnacek@gmail.com,
	jason@perfinion.com,
	jwcart2@gmail.com,
	cathy.hu@suse.com,
	bsloane@owlcyberdefense.com,
	Stephen Smalley <stephen.smalley.work@gmail.com>
Subject: [PATCH v2 1/2] libselinux: do not reopen a running AVC in selinux_check_access()
Date: Mon, 14 Dec 2026 13:07:32 -0500
Message-ID: <20261214180733.190261-1-stephen.smalley.work@gmail.com>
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

An object manager may call avc_open() with AVC_OPT_SETENFORCE before its
first selinux_check_access() call. avc_init_once() then calls
avc_open(NULL, 0), which clears avc_setenforce before
avc_init_internal() sees avc_running and returns. The mode the caller
chose is then no longer fixed: the next status change that
selinux_status_updated() processes replaces avc_enforcing with the
system mode.

Fix this by not calling avc_open() again when the AVC is already
running.

Also accept any non-negative return value from avc_open(). It returns 1
rather than 0 when the application has already opened the status page
in netlink fallback mode with selinux_status_open(1), because
avc_init_internal() passes on the return value of selinux_status_open().
With the "== 0" test, avc_ok stayed 0 in that case and every
selinux_check_access() call failed with EINVAL.

Signed-off-by: Stephen Smalley <stephen.smalley.work@gmail.com>
---
 libselinux/src/checkAccess.c | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/libselinux/src/checkAccess.c b/libselinux/src/checkAccess.c
index 8f8739b58056..df0af8285e86 100644
--- a/libselinux/src/checkAccess.c
+++ b/libselinux/src/checkAccess.c
@@ -15,8 +15,8 @@ static int avc_ok;
 static void avc_init_once(void)
 {
 	selinux_enabled = is_selinux_enabled();
-	if (selinux_enabled == 1 && avc_open(NULL, 0) == 0)
-		avc_ok = 1;
+	if (selinux_enabled == 1)
+		avc_ok = avc_running || avc_open(NULL, 0) >= 0;
 }
 
 static bool allow_unknown(void)
-- 
2.56.1

