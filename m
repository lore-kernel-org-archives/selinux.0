Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.160.181
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798660233;
	b=NSJnbvVWxslp1EEJb/mtsq4lc4h7h1ABVvev2xxdeiOSliqEafIK5E3n56LcIfb+3JHN
	 8cZP+uRO/vnPux4CP7BN09E47sIcb2R7QGd2Wlig/i3TmQmafozsl5Db0AHZpHDplnM5G
	 Q5qvKDsddNZbajiQ+kyOprLURGBjGlYxdb1omawk3bTwlHiJYtlR0z7ZAimYTFwzwGowO
	 I6MKC0tA9Yw05qQ7nP7v6TgJn9xyXwh7YNDzBbEToA5cDLQ9iudKxrD/8UKYpmBmLffFn
	 wI6rP8wgAoWJpBu5Q2ureF98HT9NRMqOHIL+Aq6iD2/EPZGpqCcL+tDsL/Z2m72o7/Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798660233;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=7fHJdM0zU4GmFNNaTMhPLHCd+1v8fCQt+CcwBwZrayo=;
	b=K/2qfg9kHmQJ53h+RP3+GMV64xt8zybJz0Jft7bdjTnYuupzVtxPBLwpCa7ZMIuIcQHk
	 cjmHzVF81a0rIVhgNYLUTklXSJIUjAXm5nhuClH2hzxwJwbNvp8/waVxHHt1pBB0YaCEt
	 5dyDyJgmGphEB/NMFwIduErjfOoPEvRRqvjL7tycLF3FFCXX9LnPc2z7HB2W2IWwGqoFI
	 8whgzZ63pbdrr07W9j+Hdt8heXTAoLDM8YviEw2/65O4ldMk+r+sBNbwRlA6loBsY1PRL
	 QyguB+61KKpus/MhVmRsyVF+0GLC/Za8ukC6JVxTbMeWE6WZ1IPOboYN/olKMsr8AmQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ylPEmNRN;
	arc=none smtp.remote-ip=209.85.160.181
Received: from mail-qt1-f181.google.com (mail-qt1-f181.google.com [209.85.160.181])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7197B606A689
	for <selinux@vger.kernel.org>; Wed, 30 Dec 2026 19:50:33 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7197B606A689
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ylPEmNRN
Received: by mail-qt1-f181.google.com with SMTP id d75a77b69052e-55fc7e8596fso80390011cf.0
        for <selinux@vger.kernel.org>; Wed, 30 Dec 2026 11:50:33 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798660232; x=1799265032; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=7fHJdM0zU4GmFNNaTMhPLHCd+1v8fCQt+CcwBwZrayo=;
        b=ylPEmNRNNiV5E2CYyFR5BXY8rcc5VAgFv9IBB2IV4nIGe3FWxAM6pDkTl4MLv1wPTW
         WbQTHZo01aDwJy4Prk8oRUuSC9AP/g+NPGVXAgh8wInRCbHwHyVc7LpWLlc8Mgfb8lBT
         iK41Zn9fGbRKflDYIof+o0hZ3lLlVBOXf+Na4Mi0/6M8aTUTc/w9iJhTBxVZvPQGXUGO
         TBR70z7YsdRkh2DfP8e0MM0Sa//P3cFuKpUeZNFs261baue8nmYb5eeAAf7dLu/NnBfT
         eQbMjOCImD8ebQgnoNwmwfUi2O6swSebBHvh69h5RGdQcNIum0g0xXJtuz3J4R3htZXO
         UMuw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798660232; x=1799265032;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=7fHJdM0zU4GmFNNaTMhPLHCd+1v8fCQt+CcwBwZrayo=;
        b=I3qx1N2HoQXkMNp0WATN6YV2UzuwPxB2O5pC67xTr7izq11GiuDuwfC7/nGq47m395
         mfpIYi6b+oKipEBkgFAG05B8SziW1ITLhi3EBkaDGB9lZd/kBT9NA8tYy1RzhZlpq8Pb
         BRaT3zGj+zvWQuGDyE5c/ht60574EjsiHI2qicSPso9jjY4RXB+FkUE527ivzQSK7Sa2
         mcEASY7Bkql10+PDBNnT+YlO7RemjJfFwdmM4q+u9808tIaDkWU853iedvKZsYEk2wDf
         uBl32UqfeDedE28I0mB3+sRc96tax6d4vCknOosk338GiY+e+0nFCrqQGHO+Raw9KHvf
         B6FQ==
X-Gm-Message-State: AB4q+uGPCuNrJJQ7qfWzpSXGGxKs5PgOR0R4/0MIFJpu8Ul0r06+cF3+
	Y8kTtmpebya+565OSU2F/mHBCAKJ+6s+w7p7byqfGig+GWV028D9kjVqta3Fvtjx
X-Gm-Gg: AZFdTZdie+KIwg16VkwZ1NkwOVUtPRJ0UG8ClPmrVloqSZla4h4iJvy9EBMKeEoi2mb
	u5qTH3WT9HfsU2thKHrnsLYfCTvwWY6mjPTCOfaKl2FEPKrQWQ/nTLhLqIYqcrlfZSAnaTKeDgg
	4xyI9jg0lp7a5gWrvan9h+zCWVJoopq6MKkk8FPnlEDo4vSo8RWFqgR9qqNm30gGajGZfpZ+jZz
	Kjvhm/CHgHP3ATu/Vcv2Gw1TsJZyFkAuHT//ZI6ar6bqG1kc9RQ2AknBXtyNpqMXK/Irznh9Pff
	Kflc7LKuHXx9Yf3bJEJgx3qDiESXvObLpVGk/mLHLAWqx+dM6TUlQhBD/Q3LA1A6zlzqFV9kFPP
	Ezlof+LuplD+0ev6NQ9TwXDcVyHnjGThM20GMT7UoQJiDIkdXt8S0+fRsoGxyPNrFqWcHhP2zpW
	sC7lz/a9odJwY5ia2Bg3Rv3m8MShzWHUuW/dA5GTbsJuxkf2uXF1t06jzTgUHCyXBiHFmKcBVso
	yH6+1LyEsXdDwzi/hva6gMmr2ZVc1GnH2viipl2SKetNze0rFIP//I14FG2B8TD3Hj2M43/BS07
	ziXwPYH/N71bCAm7EF2m8oQovm5xQdcvo13jsT1Om0LX0zTUcGt2I+LR/2HUOk2kugTaWXG/4Yj
	aQo//HCvNgWK2ck89RubAocOnJ3JMXPy1N4JVzJKmL7M1FJKoUsiY5HGoporyRdinvBMhvhav/g
	LmJxRtwaNGV9LiPLAuvHEiKad8Ip5EkpVFpA+BAyuy0udtpgG/5YaFiVLe+2LInALheY0/
X-Received: by 2002:a05:622a:138b:b0:538:684:448b with SMTP id d75a77b69052e-5608f504a9cmr442241981cf.60.1798660232416;
        Wed, 30 Dec 2026 11:50:32 -0800 (PST)
Received: from fedora (ec2-52-70-167-183.compute-1.amazonaws.com. [52.70.167.183])
        by smtp.gmail.com with ESMTPSA id 6a1803df08f44-9248314a9basm269284746d6.21.2026.12.30.11.50.32
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 30 Dec 2026 11:50:32 -0800 (PST)
From: Stephen Smalley <stephen.smalley.work@gmail.com>
To: selinux@vger.kernel.org
Cc: plautrba@redhat.com,
	omosnacek@gmail.com,
	jason@perfinion.com,
	jwcart2@gmail.com,
	cathy.hu@suse.com,
	Stephen Smalley <stephen.smalley.work@gmail.com>
Subject: [PATCH 19/37] libselinux: say that a status callback which uses the AVC can deadlock
Date: Wed, 30 Dec 2026 14:47:49 -0500
Message-ID: <20261230194807.4107545-20-stephen.smalley.work@gmail.com>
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

selinux_status_updated() holds the status lock while it runs the
callbacks for a setenforce or policy load event, since commit
4f0643952066.  The lock is not recursive, and every avc_has_perm(),
and so selinux_check_access(), calls selinux_status_updated() first: a
callback that uses the AVC tries to take the lock that its own thread
holds.  Before that commit such a callback worked for a setenforce
event.

The restriction stays.  avc_add_callback(3) names the AVC functions,
selinux_set_callback(3) only the three status functions, and neither
says what happens.  Name the AVC in selinux_set_callback(3) as well,
and say in both that such a call can deadlock.  It does not always:
selinux_status_getenforce() and selinux_status_policyload() take the
lock only with the netlink fallback, and read the mapped page without
it.

Fixes: 4f0643952066 ("libselinux: sestatus: serialize selinux status updates")
Signed-off-by: Stephen Smalley <stephen.smalley.work@gmail.com>
---
 libselinux/man/man3/avc_add_callback.3     | 2 ++
 libselinux/man/man3/selinux_set_callback.3 | 7 ++++++-
 2 files changed, 8 insertions(+), 1 deletion(-)

diff --git a/libselinux/man/man3/avc_add_callback.3 b/libselinux/man/man3/avc_add_callback.3
index 40f59bb34ab9..cffd8a751255 100644
--- a/libselinux/man/man3/avc_add_callback.3
+++ b/libselinux/man/man3/avc_add_callback.3
@@ -193,6 +193,8 @@ nor the userspace AVC functions that check for status updates themselves:
 .BR avc_compute_create (3)
 and
 .BR avc_compute_member (3).
+A callback that calls one of them can deadlock: its thread tries to take
+the status lock again.
 
 .SH "AUTHOR"
 Eamon Walsh <ewalsh@tycho.nsa.gov>
diff --git a/libselinux/man/man3/selinux_set_callback.3 b/libselinux/man/man3/selinux_set_callback.3
index 9f2087a8796f..b3f36ac7ef12 100644
--- a/libselinux/man/man3/selinux_set_callback.3
+++ b/libselinux/man/man3/selinux_set_callback.3
@@ -144,7 +144,12 @@ with the status lock held and must not call
 .BR selinux_status_updated (3),
 .BR selinux_status_getenforce (3)
 or
-.BR selinux_status_policyload (3);
+.BR selinux_status_policyload (3),
+nor a function that checks for status updates itself, as those of the
+userspace AVC do (e.g.
+.BR avc_has_perm (3),
+.BR selinux_check_access (3)):
+the thread can deadlock trying to take the status lock again;
 .B SELINUX_CB_VALIDATE
 is invoked from
 .BR selabel_lookup (3)
-- 
2.56.1

