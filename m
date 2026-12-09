Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796832481;
	b=nz5Hku+A6g+eC6JEMfjSJ29sQ/iGEyNku6TaRusEL+w7KVxDVTKCihJGDkhPecTPwsBi
	 3Xzzoku+xwMeCJUUE+PQ9UediIrb++sbMVT9GR7iRXtvuRG/TcRSOrSlPOLYqMaug4lEn
	 RNsWHNQjhJ0jJDMzIaPLcogtw1MgMInK4kPOUUDhbis/lFKWKrBLRZqwRn25PvVwXP00s
	 CXlaw5wwF0Haqkgwq/+qKp1SPLnKoZyapUdxWzlo89XCqLDScRGGPnsMnX6Gjbfn4djIh
	 7zJcQXLxB6jaPPUQlNUAwjHXqXqYrebBzMtgXmx9fm/g8M/qIQTSo0eGi8JhkwlmOhg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796832481;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=ZUZzGcQFNmHXDdEy31E7PuV0NhPeq1UiCHloump1kAQ=;
	b=k2dw29yfTN7539cCzgOukKT6egRR/+LtcaFI+dfutGZ0RRASOSzhJ1gOt2BhhoBPbBjI
	 xRgXPpQ/opY2Mj8TDYCTYQiDa/tE99JinwOm1wx227s/e3Vk1aQ6cJXgoEamDn0UWDeEE
	 W/hL2Y6HMuK6tGuTws7/SfmdRGQaHWUQMA86HvGp1AqAL8wdApvWCctT0fT/51RCgknZ0
	 N6trlbkaPFAnEXN55kGiwqLsfGTaFBZh8/Y0Sjd0S1nrMm3dZGVTCiZ26Dt1i8DYZip9T
	 wyxOxskKA+w5wEdqZiw+2AnU9n6WU18X3f2h8FenLFH6lX84CbrvQQRFjRY/SPFNzRg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=iEDnGrJ5;
	arc=none smtp.remote-ip=209.85.128.172
Received: from mail-yw1-f172.google.com (mail-yw1-f172.google.com [209.85.128.172])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4067E606A31D
	for <selinux@vger.kernel.org>; Wed,  9 Dec 2026 16:08:01 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4067E606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=iEDnGrJ5
Received: by mail-yw1-f172.google.com with SMTP id 00721157ae682-8b5e346b658so12362017b3.3
        for <selinux@vger.kernel.org>; Wed, 09 Dec 2026 08:08:01 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796832480; x=1797437280; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ZUZzGcQFNmHXDdEy31E7PuV0NhPeq1UiCHloump1kAQ=;
        b=iEDnGrJ5mp8z3y/TP+901zf0mxxLYXOpVazzhdE2DCieuNNm6Hb4hG73G7aKgy82mI
         b5RgAJbDoz8U/EQoPOCPOs5J9/RAaPYNt+FTmAIs99E2dUaIO2jyP0tNuUYW9F27tsVl
         LzhjG6Wwng2n5dIz6PIwqh+HNIPEFL0KPV9QBq11VPb0bYW9tpwXgf41deq5cx9GrWxf
         nhMKFy+Zd/khCfxlLHkbnx7LRNU5vuYrPh0AytLe6cp7skWVuoWzlVrYnqPd6R4j6TYU
         bZByssvczO0BtAu4NIxYwsfCVVpniVDTZz9lQ+e5K1DS427mim4UYE0jBgiiVN6+6fdJ
         /iaQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796832480; x=1797437280;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=ZUZzGcQFNmHXDdEy31E7PuV0NhPeq1UiCHloump1kAQ=;
        b=qKS+gNOTg8F7dtqMb7a5jk7PPtxjvK74kPHtLzyFAOaUSflxbtmAvQwUFmpkvM9/Rd
         h0gxIqufwwE9pz+iC6uz0ENBYvk4WE51BlotntQDy1Y2tcxujheOLrqnN4nev1RBRIBY
         nUUSsdzCUOaStQtzCVq5aEd8//mk4SYwStHK5gmu9/3LqTikv6gtmS/jxHsPZMbcbgFG
         snL6HYbPLX3PG7eBnUM05seJrgjxt5ho3XO31421+AQAOQqhTY1sXpPx2eR1f+OfpigN
         tOYEsfuv4gJvYGHJJJ4K9T6UVJYW76og4TXSrl7P+CIuzcoUQg4VEoUzfkf+RHvP0+Vg
         eLiA==
X-Gm-Message-State: APuU4Z+1Va+zbMZiHQxR/OnAnaGWGQHRFLfKXpyYRWJrd3k4DdmUgw1O
	sMwVRMnVK5S+HUz/TeZQUH1X0VjQlbbveeqlp9u6Jvx2b1zhbknT0PZEXbPoNmEg
X-Gm-Gg: AZFdTZeBzhdiJWju2ftGJECTMZ0Nf2Npt9Y7kLyPP3RdJnaSph++Td4JFXAE5OjtOrf
	hKXPzpzu29WIc74FAYP2TejFGFjc8Kxb8ZOIRTnACMC9YonzOWZbLc2LOtOALFpCoWFQ/ZEP3VX
	v5danJpNH0G20X/Mmj7tNllVaz1wZGoBdJecXya35waFb8z74x3N37qgsDIcNqcH+3kWO3vaRhD
	M5eao5+s3CeNt4l/QYhbmIJfRIbR3gcr46SCluSRDmSKpPyHVfXeHHsVp75mowrpmRDxDzbsQSd
	WaWg1xe2LPGnBIfTMja7rom6hbtuTlEwcL/tgRgg8xjjFEbioE5EhLVEQ8nxK66H8YDutMSGTER
	U2cKdCEFLzZSgVg/Uk/Enn9zFoaMfcF3ZAVCngVmYgx6aG/2kilb4+qtXIBG/L6pE74Lv7jTiCo
	P1Pmqm1bIF6cmTn5pvQANN5wcabjYPZJ+k4aOhMxzfNC1xb1IVwayWszc10GCQ1LEi2P3zsUT+S
	FQWBUCRdwRQPSTgPHxNx7duBD9cRlaXfZy0v9bC649acdEaBwS6Zt2CGejjOc6yCwtZwIrxz//X
	y4xRvlHKadNW9x/KTmAWjnacZkgFC0KhGyWD36VoYmjMcItzAz8/YeEWAnL0IaFCv7Afcxj578p
	vNBweYUpfRsPDMAdEGzJmcLlmHLni8BTHZWf6mATbeM0oDkQaTT35AOqVdiLjTHz7YHqLyfElB/
	8TiIxAgKDExQuEKanVC9NgVqm4WHN3e1GwkFk3pMABAzAIFA==
X-Received: by 2002:a05:690e:4783:20b0:67c:33ee:8c36 with SMTP id 956f58d0204a3-6802db4d0a0mr989747d50.72.1796832480236;
        Wed, 09 Dec 2026 08:08:00 -0800 (PST)
Received: from fedora (ec2-52-70-167-183.compute-1.amazonaws.com. [52.70.167.183])
        by smtp.gmail.com with ESMTPSA id af79cd13be357-94ac4426df4sm210008185a.18.2026.12.09.08.07.59
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 08:08:00 -0800 (PST)
From: Stephen Smalley <stephen.smalley.work@gmail.com>
To: selinux@vger.kernel.org
Cc: plautrba@redhat.com,
	omosnacek@gmail.com,
	jason@perfinion.com,
	jwcart2@gmail.com,
	cahu@suse.de,
	Stephen Smalley <stephen.smalley.work@gmail.com>
Subject: [PATCH 2/2] libselinux: bound the supplemental AVC text in the log format
Date: Wed,  9 Dec 2026 11:07:44 -0500
Message-ID: <20261209160745.18110-2-stephen.smalley.work@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261209160745.18110-1-stephen.smalley.work@gmail.com>
References: <20261209160745.18110-1-stephen.smalley.work@gmail.com>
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

Limit the formatted prefix to the size of the audit buffer. Keep the
decision fields outside that limit.

Reference: ANT-2026-DE4NVEP7
Signed-off-by: Stephen Smalley <stephen.smalley.work@gmail.com>
---
 libselinux/src/avc.c | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/libselinux/src/avc.c b/libselinux/src/avc.c
index bfb1282f..932bc70c 100644
--- a/libselinux/src/avc.c
+++ b/libselinux/src/avc.c
@@ -724,8 +724,8 @@ void avc_audit(security_id_t ssid, security_id_t tsid, security_class_t tclass,
 	 * so do not append the query and the result there, where they
 	 * would be truncated.
 	 */
-	avc_log(SELINUX_AVC, "%s scontext=%s tcontext=%s tclass=%s%s",
-		avc_audit_buf, ssid->ctx, tsid->ctx,
+	avc_log(SELINUX_AVC, "%.*s scontext=%s tcontext=%s tclass=%s%s",
+		AVC_AUDIT_BUFSIZE, avc_audit_buf, ssid->ctx, tsid->ctx,
 		security_class_to_string(tclass), permissive);
 
 	avc_release_lock(avc_log_lock);
-- 
2.56.1

