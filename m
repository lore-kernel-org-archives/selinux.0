Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.219.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796920788;
	b=qUPm3H8dNz3PXiMdEgqHoM1uXkgwIvqL35xP2A3zJ0M856nHQsR+etF7P6XAmgw/HfZU
	 en48DID1wD2DcChp1234tJbSzfhC521xT/nY+esxLpc7Ykg3iRzuqY/o+c/WyCLj7GhYD
	 mvc4rFESqiPS84P/2JLtcnBsHSL80bTfXkchDexgg316zifatXVCTWz9ZrCXDo99MsmOA
	 6ckrGOQ38TA/rrR1/0QGByXCysRIMEu8wHvuw/gGmiisGglyIMAjVzgHX6q8jHktTmf1t
	 k7Gdal8o4LgvPKjbnt943gGB5NrKoKThqmRsRsJG0wPyR2NnEvP0Bz3f9/0KcmECh2Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796920788;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=EVetKq+eziO6vGTUsl4CBPk6DP9COxPHMlVYA7a8kVs=;
	b=yleg238k2H1Ug6ZXwkV5su0yJ8sn0UWZaltcDzC/R8+ymGcmxscoGf0kaS2d7k+5w6ev
	 Nkkisu7LI6EgsWduWqZIEdgifyJwvi431eoEjfUqWuVJWQRFaC49LY6A9aZmwUQaupbY3
	 L1C1GUasZOGKnIlR33WHxCuHu/Bebci5uxUXXRODYrH2QnUwSW2phiMFGEcEbYQnqyzS2
	 MVk+mbzKWv9gzI0ga9wBg2YSjI6VcXrbA8LpBH8Z6ZkaxHYqOZv8TFOMG7SjAdMLdV08z
	 hZLwGgaWigagErv+W1TbX6PK5OqiFxJNBCM+aKst9rcVCDRmlQEHaKvOxqODfe7qw4Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="mrXk86G/";
	arc=none smtp.remote-ip=209.85.219.44
Received: from mail-qv1-f44.google.com (mail-qv1-f44.google.com [209.85.219.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E56F1606A329
	for <selinux@vger.kernel.org>; Thu, 10 Dec 2026 16:39:47 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E56F1606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=mrXk86G/
Received: by mail-qv1-f44.google.com with SMTP id 6a1803df08f44-921365696d9so233366d6.1
        for <selinux@vger.kernel.org>; Thu, 10 Dec 2026 08:39:47 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796920787; x=1797525587; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=EVetKq+eziO6vGTUsl4CBPk6DP9COxPHMlVYA7a8kVs=;
        b=mrXk86G/pDgJpzIOigckq3YfYWykhPA1c8YdQOp4Q5k6Td+lswlRd/vs63IUsA1PWJ
         LgREf61vTtGnD0yibtFDXt0zRHNIxpYfqXezflEIr+Zc9dg4bK0khfi6zy4lBqSVPO+Q
         yofPZhhlqswD4eaVBYO4GvDrFQXEPr9rv8ThTdMt99gRcYGZyTnrAQLANkn651mS0QD0
         JwTCL6RBzbaWnpl/6JnkrMrinVRfCsgL20yH2rDMwmE31DS4yBuDtvE5U1xuk2HITDMZ
         S9Ol4k3GINNtDh1OPEgEbirhaarAsqAG+3Xk/yIXbpE+hIFXJGcVa3iDpFNi7OKOKHnc
         VFFA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796920787; x=1797525587;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=EVetKq+eziO6vGTUsl4CBPk6DP9COxPHMlVYA7a8kVs=;
        b=BFlsWKEyOsVWQcv3jYLF85K66ek0GvcMOcltVQ+K1/AllkyQ3oG2G05QPGXJ8bDEU4
         8IWpT+mgtceNppnCoMHsj7ZBhvPEVzG/T4eFTExFuHV6zU3njCHuyCNodc7YvpmPjn5U
         5Xfm6Dgvp+UlKLl7oCZn6/pygE92lGYdzEZniJaBWJEAfz2PnEnVWFEzgfhDHAou9A+L
         frIkPj3kTcN6SGn2Y+QxRBmRdWZLVKXZG/0ScQkHjHTZpyU/e5HII4bips0wA/kPSrTt
         2Uyam/eVu/LjXsZwLLD+ZuEELuzIVnidXo9dO/5xIzmZ5WGAQ14W6b5oDFhqKD65rt5P
         ILPg==
X-Gm-Message-State: AB4q+uHZtHjnSeoxVPhbgaRSLpcefVxXrhsNNvwys72VYxF4LI6MgZBs
	MSXRUz2sTdyKdaDuM8rvBKbnjR2eand8vH2t4MtZTSqYBDeECMwFgSxi8jx6WJLq
X-Gm-Gg: AZFdTZfMYDc2F+k2sOMYd5TL7n8Q5txKXQPzsJABMkIDx2h3Rrb0wvoYjWNNDd8C1ih
	mhobS7MxISR92RMp9i2qFnmORfbLwbhO0zzfpYdzKXOAznV/2PA1AKx3wjEeGVqLVXQvL41DSSr
	+smxxpmWZy5NLk0jq9dwWNUiE1+IOGcxEmludKTlEQfEl6lUsHSd3c2rXy6PnT0MvyxehlkIfVg
	Yw4vjWpHMgDHczlF8cz5jg3cfXeEHv6JcnT9QiXG+JuIaO8mM7D45HQSSD1YfX4tI+iKE3k4UX1
	Xf2DkCPb4uGcgV7Ih9R13AJsMqJwgP46ULgBEcDoUNwwGmPb/wSn6cG6BTDxzIHOjlj5fj8JGuD
	vJWp0kFYd426JroAHVf9OsyjwAlbwMDRo+HwGU1aM2biE5OoOdCjFDPUaVOJLXTTtq7DURDP2IX
	IQCb9X6QnfMYwznwXHpjlfGwRmqRJRo3EW8Z8bJAjXCQcfMJvY0W8Vlg4fe33IZFcmYmhofzZ5E
	PiDL+2weV2I+rhIKTEM664SKW4MHc6S4ynGEPsLJGofj2LXjr2un7bDkKcVUIKtVPoy/58ScP3G
	4DyEW+jkFTPeYj9rlNuIPuBto/fXCfsOSbenVQTmFtgRalw8ZTlt7KDDB7kFIVQ2vXj8rU8wOeg
	hlcZL24NIfV5+FlDdcnDRUwNmpNF7SuOaXPKJan+OJ8ATIhPSWVQySfJezyNMh3SQzhdrMjwyfc
	8Luxp1/cQReLTAOj2eeqrks0/AkpoNTGWoSsky+KfErY3e
X-Received: by 2002:a05:6214:250d:b0:923:c251:9123 with SMTP id 6a1803df08f44-923c35eedbfmr102251086d6.8.1796920782140;
        Thu, 10 Dec 2026 08:39:42 -0800 (PST)
Received: from fedora (ec2-52-70-167-183.compute-1.amazonaws.com. [52.70.167.183])
        by smtp.gmail.com with ESMTPSA id 6a1803df08f44-923c318a79dsm45013926d6.39.2026.12.10.08.39.41
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 08:39:41 -0800 (PST)
From: Stephen Smalley <stephen.smalley.work@gmail.com>
To: selinux@vger.kernel.org
Cc: Stephen Smalley <stephen.smalley.work@gmail.com>
Subject: [RFC PATCH 11/35] libselinux: avc_audit() passes scontext/tcontext/tclass/permissive to the log callback directly instead of appending them to the full 1024-byte buffer
Date: Thu, 10 Dec 2026 11:38:55 -0500
Message-ID: <20261210163920.26034-11-stephen.smalley.work@gmail.com>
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

Reference: ANT-2026-DE4NVEP7
---
 libselinux/src/avc.c | 34 ++++++++++------------------------
 1 file changed, 10 insertions(+), 24 deletions(-)

diff --git a/libselinux/src/avc.c b/libselinux/src/avc.c
index c9009bb17f1d..0d5e317b67e5 100644
--- a/libselinux/src/avc.c
+++ b/libselinux/src/avc.c
@@ -702,30 +702,12 @@ static void avc_dump_av(security_class_t tclass, access_vector_t av)
 	log_append(avc_audit_buf, " }");
 }
 
-/**
- * avc_dump_query - Display a SID pair and a class in human-readable form.
- * @ssid: source security identifier
- * @tsid: target security identifier
- * @tclass: target security class
- */
-static void avc_dump_query(security_id_t ssid, security_id_t tsid,
-			   security_class_t tclass)
-{
-	avc_get_lock(avc_lock);
-
-	log_append(avc_audit_buf, "scontext=%s tcontext=%s", ssid->ctx,
-		   tsid->ctx);
-
-	avc_release_lock(avc_lock);
-	log_append(avc_audit_buf, " tclass=%s",
-		   security_class_to_string(tclass));
-}
-
 void avc_audit(security_id_t ssid, security_id_t tsid, security_class_t tclass,
 	       access_vector_t requested, struct av_decision *avd, int result,
 	       void *a)
 {
 	access_vector_t denied, audited;
+	const char *permissive = "";
 
 	denied = requested & ~avd->allowed;
 	if (denied)
@@ -751,13 +733,17 @@ void avc_audit(security_id_t ssid, security_id_t tsid, security_class_t tclass,
 	avc_suppl_audit(a, tclass, avc_audit_buf + strlen(avc_audit_buf),
 			AVC_AUDIT_BUFSIZE - strlen(avc_audit_buf));
 
-	log_append(avc_audit_buf, " ");
-	avc_dump_query(ssid, tsid, tclass);
-
 	if (denied)
-		log_append(avc_audit_buf, " permissive=%u", result ? 0 : 1);
+		permissive = result ? " permissive=0" : " permissive=1";
 
-	avc_log(SELINUX_AVC, "%s", avc_audit_buf);
+	/*
+	 * The callback may have used all of the space left in the buffer,
+	 * so do not append the query and the result there, where they
+	 * would be truncated.
+	 */
+	avc_log(SELINUX_AVC, "%s scontext=%s tcontext=%s tclass=%s%s",
+		avc_audit_buf, ssid->ctx, tsid->ctx,
+		security_class_to_string(tclass), permissive);
 
 	avc_release_lock(avc_log_lock);
 }
-- 
2.56.1

