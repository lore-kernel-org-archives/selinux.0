Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.160.173
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798742560;
	b=yZu/NDnMDuHMRsQzRxV3nZmqGsxhbw67lDlm3OI98ICrwp+NyjTtFn1oPV+QQ8ZhuF5M
	 akYgUrlUO4DHlVpnvbdl4aCmW+MMJUJ1xxdyBHPf+uzp3Ulcl8PHyxd8BphoYsCvS8oiq
	 zMB/66xvnPmCAch9njMuzPdqZflROfJpTOhQI9QOokJETGJhfBE9pxvV/vDbgiFNZMKI+
	 mDsVFjIGaQ4XdhQ5+h5zMngIpxrbwmdruaCBsKXGl3XkxMZ1NNMlSfdMHPoTNaK6z0C81
	 AthLzT/v4VzOvILfGJ+CaUwQh6AoSvQgxS/IvhySoTsHAVyK2YwI9FOijqj/xgZxP2A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798742560;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=e27EqtUe7nR+UjmvHbYf+x6sFbsP7Ya5uc3OUk1TNUk=;
	b=PyFenjhaNihMvs8J47rC6KrZ+422dWdyxidghDPgy1MoUFk258IsO7PtDMqSTlFKFo5c
	 /qavOB5NdtqooB5eZW86AHS+8xSkP505UTpZWslFvdtuxW2qMAMaYTVr5Eos8E9Ko1AMB
	 hmLKTiriA5k5FzTn+dQsTHH8w+Zx/7fbT4mDRgSfJZNSzo0IAgrXKSXsRHoWVJhBVdrSL
	 MOA+BRZxnQ3lsDwshFSHuKu381WPT2xpOjFIGTLNwTM7ee7q8K5uFpqx80MflePQ9sevi
	 n/Dwsx4ee1LQ6pl88d2v2FkLgFSTCk6p/5o2vhT3RyL2dMSMtc/1sw0xX+Zicxq90rw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=AJdTXbH6;
	arc=none smtp.remote-ip=209.85.160.173
Received: from mail-qt1-f173.google.com (mail-qt1-f173.google.com [209.85.160.173])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6AA6D606A684
	for <selinux@vger.kernel.org>; Thu, 31 Dec 2026 18:42:40 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6AA6D606A684
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=AJdTXbH6
Received: by mail-qt1-f173.google.com with SMTP id d75a77b69052e-5623b93f4bdso47785581cf.1
        for <selinux@vger.kernel.org>; Thu, 31 Dec 2026 10:42:40 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798742559; x=1799347359; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=e27EqtUe7nR+UjmvHbYf+x6sFbsP7Ya5uc3OUk1TNUk=;
        b=AJdTXbH6HvYPuBcqUobhvGnCen/+ISc4qcUfJNzr3Nnbfq/yJM2o0oBfNzQU/bX7Qd
         kfYcDPtyMvMWavA0ILzYCPlGp82H7uwSBtuTmmpHMybm2AarVJPtixfj9OjlTeLsCsuc
         9Yw0HSfOc3tScFuWPxcs1PEbZxBdl8VlOAwUiv+pKI/oZo7U6CPlNj4cS4zvEc5qoSI2
         zq/Vwc3N55++6k9X248FIXI1ao0pZi33NJJuFWS4H16ogn8cs4nav0L8jFt9iabBopD3
         v+bMAYa2xqMTpfYpSr4DBq6vVHnujkwrv6pGE59xgos3vau03+tWBZ+FyqrLkieAQC7O
         FJrA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798742559; x=1799347359;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=e27EqtUe7nR+UjmvHbYf+x6sFbsP7Ya5uc3OUk1TNUk=;
        b=rpfRDSOu9Y0k/pdS+J+i0U+10Y+N4YTW8qdmovqidMmol8a5engDDaasRdO9KHjR29
         c3VixCswaLFDG2JsOnhspuTqoSJJL0hNOO+xf1mduf4pun8Smw6DWxHO9Z8ck3r/uFXp
         3o0P8kwJw01ZXRJe/lKguz/pILm1HZSeknAVZpaqXoL3d1Cn/XSoBEaKzUymXy/yTXuC
         WfFIn8pBzoK5ny04YLfbVPIC3FJ/SyqHZs3PtOt+wYj9zcs0ImiGPZND4r2s/7Kz3I77
         T8nP6YE5eyNmFpuMGB7E4kRJ5XLv4Fk7wJMibn67N09xAZrU4vaW7K1RPzNCJGI97UyF
         16Kg==
X-Gm-Message-State: AB4q+uGi8xd8U5FTgS0VRw95AC3pZ4ksIQeJNu+0ZcRNFBlamQ6q9OzB
	+1/hJX3NYuqn7Tm27d9aTeXygvYEJLXS/FxmvWP8U5/Gh7VBR3gOYYls6x7bLt8h
X-Gm-Gg: AZFdTZeToaIzqR+JdTHqwm8hlu7qDjv7RAbv9qHAb49Qu88SSA/g71KClzCO9ldQjJR
	CaiF6nyMauQ7+JRTLnyoYoruK8CfsKP2neqHdcA3eS6v8l/ycrn6N90DlhAiE8PxvF9eZdihCkO
	liac73rCkPNNz6rpL5m9GnS73JKKL3fUzEvlYsXKyfq2Nr7vunU6zcIwmhScuWXm8L3z+X3qrKa
	fI0syW2IMN/8K9C8IFuAuEgt7EvMv7SA64y1F6lgt/cwQaN+qY8lcRkcVaqhmJbJT1+mEugkSNo
	t1loQBySCpqaXBEaXNRrR80VeSnOR2mbhXLRNSznDkzyjtxRgsgyASr2GhtO1Domx/lr95J6xdS
	HRhJkObKZuT5dPYBVJMWFLu5Yo6WH/zPizj8dbr9MoVicht0Smx7p3OM1qHIztEZIoLOKoWBH3Q
	OKwSPhtjyo6J3E/4DpC9/0+x1XO64tu0JAV5FIv1r93f2UBu0AbmpAAiHFiWEPIorfv8ZbkcyiY
	UqwW0Vz3D4yHvEB7RapyKe23jRm4K4iItMrjoZZx6zMBTShDYorf1Q+48VeMAN8NKFIMK+305+j
	A87mRaeBU9mArv+UgGbqd3N9KBsa0ep+GLvBCT1XHBrFQwTmRliwyF79ET+hMfyTQTO7ah+NZ8i
	CDC7u/u4CYDOLsEIQ5sUj2x3Ln7g2HnNzZIqTf3yhJ1bmSmE89s5mx2DXobQZxIzeNte+eWSFTt
	kCNG7VgARaCekDzQSUZ1f/Ukc2gRKM4iB6ce5aR0/mLpIPm2QubtxNxaubFW6NDvZI42IOqa1cn
	ky3iGseJIebqwkxpg==
X-Received: by 2002:a05:620a:2985:b0:953:85ce:f738 with SMTP id af79cd13be357-9562c4d9701mr5044610485a.30.1798742559427;
        Thu, 31 Dec 2026 10:42:39 -0800 (PST)
Received: from fedora (ec2-52-70-167-183.compute-1.amazonaws.com. [52.70.167.183])
        by smtp.gmail.com with ESMTPSA id af79cd13be357-951df522d83sm2836238385a.18.2026.12.31.10.42.39
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 31 Dec 2026 10:42:39 -0800 (PST)
From: Stephen Smalley <stephen.smalley.work@gmail.com>
To: selinux@vger.kernel.org
Cc: plautrba@redhat.com,
	omosnacek@gmail.com,
	jason@perfinion.com,
	jwcart2@gmail.com,
	cathy.hu@suse.com,
	Stephen Smalley <stephen.smalley.work@gmail.com>
Subject: [PATCH 5/9] libsemanage/tests: check that the test policy was read
Date: Thu, 31 Dec 2026 13:42:18 -0500
Message-ID: <20261231184223.539356-5-stephen.smalley.work@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261231184223.539356-1-stephen.smalley.work@gmail.com>
References: <20261231184223.539356-1-stephen.smalley.work@gmail.com>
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

write_test_policy_from_file() ignores what fread() returns, so a policy
file that could not be read in full is written to the test store all the
same.  A compiler that warns about the unused result, as gcc does with
_FORTIFY_SOURCE and optimization, stops the build of the tests when the
warning is an error:

  utilities.c:127:9: error: ignoring return value of 'fread' declared
  with attribute 'warn_unused_result' [-Werror=unused-result]

Fail when fewer bytes were read than the file holds.

Fixes: 638e2f9df021 ("libsemanage: add helper functions to tests")
Signed-off-by: Stephen Smalley <stephen.smalley.work@gmail.com>
---
 libsemanage/tests/utilities.c | 8 +++++++-
 1 file changed, 7 insertions(+), 1 deletion(-)

diff --git a/libsemanage/tests/utilities.c b/libsemanage/tests/utilities.c
index 48e8ee24484e..1e21efcf538e 100644
--- a/libsemanage/tests/utilities.c
+++ b/libsemanage/tests/utilities.c
@@ -124,7 +124,13 @@ int write_test_policy_from_file(const char *filename)
 		return -1;
 	}
 
-	fread(buf, len, 1, fptr);
+	if (fread(buf, 1, len, fptr) != len) {
+		perror("fread");
+		fclose(fptr);
+		free(buf);
+		return -1;
+	}
+
 	fclose(fptr);
 
 	rc = write_test_policy(buf, len);
-- 
2.56.1

