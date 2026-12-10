Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.160.180
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796920789;
	b=LK52ki0jcW2CqLPdIfTKISqtwdTNfbILrbrlIoQzxPdUKJSe65vZROS/5kGCM38AH3Je
	 rrItvWexH4coPozXV0aFPuACUrRHb0uj8xOTzwtlSLT+AQ4YBUvZLHrpW0JHaSqKiGgiv
	 GZ/+6PLNCiL1NJPkIDyo1AuGvYztKkeXAjZZZ30q8siZo9x0BWdR1Rb3wydNsc0+pKOOY
	 YFor3I3b10ePLIO3NuL8b52c0aQDqzo4/vbyu9D8YGnCgbbdt0HEZ/eqCdPJ2I5OmVek7
	 u3qgPQMVjGWb6BFDAharMFjXGFaO/spgK7woN4cIX6BLDouGheWxt05DEmCKk3+kurw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796920789;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=1jqSv6zVIAlFNk4Hs18/OD75SkWUIqHE2KnA9cSJ/6E=;
	b=Ga5TnlFbQcZnfpBISruxnqBzN+Ur+XNO4JZjJsQ298lq+tNF4YGIVNrKZeueeSaqOhiC
	 FMXYRsHjqls1hHa+5AKWkZq5vtCoYog5V6mQQVOLRB2bSpN8lnPiBz3hg/dV8eFHcm8zb
	 jS65N5mfk6fqKzuzyPhqc40+QBrlHdQrBx8/MhDpDPbAXthNYCAEbKZ0I7VJa8jdhRqiT
	 tSA9TTooIA3biCoOorUK1jYBnPU+NNHSyzMIj76QK5xSblbAnoZUnnUGi2wsAWWr+/y5a
	 M13uCiLKK6u7h0hOsmitcZ2FGsEWJb6OqGmd9i/38y3YqwfgbUmgh9rYVsjUdwxm3jA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=eYoOQz+M;
	arc=none smtp.remote-ip=209.85.160.180
Received: from mail-qt1-f180.google.com (mail-qt1-f180.google.com [209.85.160.180])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E0237606A680
	for <selinux@vger.kernel.org>; Thu, 10 Dec 2026 16:39:48 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E0237606A680
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=eYoOQz+M
Received: by mail-qt1-f180.google.com with SMTP id d75a77b69052e-55c5b6584ceso7399701cf.2
        for <selinux@vger.kernel.org>; Thu, 10 Dec 2026 08:39:48 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796920788; x=1797525588; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=1jqSv6zVIAlFNk4Hs18/OD75SkWUIqHE2KnA9cSJ/6E=;
        b=eYoOQz+MVPCAMoiuyK7JKE5yAjwZFm4HVtxrkU3X7pftaHS/lAwjBahwO3VtwEnU8Y
         NDO79tE/s6AYA1gSzAHwBef2UMDK4KhQtWlt2GExdHM0QjDaYxyh2GZlD+LoQwbSQIFR
         tMNisKcjHON+14XzQWWWs9U8oLHUwctMgcvu97PxF1LLiXqMWxYNTVodmeyUD/7KVM6D
         N/FY2hRgU27/vb86GOzVQczqQW+Ns0BAnNB+ysWM6kfOpzIaUivXn57gdJcfU9Bg96Fd
         BK89B8l9YafI1USOkvTuGnvBGXGyTtYcBbggZXhKU1ZjaTm9GMrEv/HlRwlsIXs+EpfJ
         Lb1g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796920788; x=1797525588;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=1jqSv6zVIAlFNk4Hs18/OD75SkWUIqHE2KnA9cSJ/6E=;
        b=FT3ZzwjIqGbwKPIdqqdIpCwoAZY9Jo/MMFyPoo/Ziyvw6aPvWsmLFSs/fMHbeKd0Cr
         nkefeTRlgnhrVTfE4/Psg4SRWlxeKBYfmYKlLwxinUak6KNMx8ijaxGf3zcK5H6RBNjq
         Wg8/nrehkIzZtw7B8pd8dsm/pTzlSsaPE7AI/Yb47Csuf8e8u2K7PNesc4EZ66QxWIBg
         Rum4rL+WV8AekLRKnNqPdV3FYjPUD4ugEPr5sXqNieTpKv2no3iDUBExYsnMifmIapUH
         U0VOtn/jC+1ikiG3uZCbONu7WmOneGx7UzzqFbmwo75AjiaFOOxG+mjnU1STm8ZP6jTB
         ZeEg==
X-Gm-Message-State: APuU4Z/WolVoj9+vOKbQ0EkVB/FKzAEbE+ylivagu3KfUEzwQz1I8ae2
	zQW35DTSvr5PW//+QBfJB64E90KMhx07G0VlcpLp1iUwXHK7wLGpImkVb1sIL0jJ
X-Gm-Gg: AZFdTZfHYQ6qncMlXvkzTkWqL/X8VjdqrQgSJt8JrRzgRs7/TRaNCozA3Yy7Hyi2Ceh
	TF2KE0f3AbdWvO5G084XPKisGc6AHnoOGOBal+RjiJgNST0pOYf2dI1LsejMKmfeN0HQXiw3Yyn
	AizrV9dXVxlkyp3Bafy6Av6SyFxmEJdaMrJg50yH06EHIJSrLSEZjIYuxPZbC4hrq5JnODsyjcR
	v0cH53Ve8RAoScu48ZncqoheXZWCK6Vrl8f2zZ0JB/URLdZGJiC1Lm1Bl5JFJKsSCbH2AyavVyU
	txHO+VpoApK4ygnoxvXNJzI9FE2QU6dtP9jZz+FhCDVCu/VJGzwLr0gk4P4N3oyp7OYN+hGMpcN
	/XpAIIbFRah2XNh0UVGO0On5G6M/82kO/nDjIQwHJDmAee2gfJP26h/CljdQ9L+S3kSm/tZWjPv
	dilvD0IQ3JemR3K1yd4p/O4IzD4B+BuB1mcgvuVCyDzqdeiKIDu/s5asDKmG+rd0vFJlpPwqMpj
	daSCew40Io0IadiL4cerzd3MWnKFDkHhwvyG+f3cdHmzMC8yAvcuLkhKkmVNOhAHb4LMGSWSBfr
	kJdq8nTXFkiBygO5ozYVQ17gSHoPdBFHElyNS4kQQ2DwVBeTWpCfounSnTIYtxFRTKV0ziTnYNU
	fLjkx2I/nLAQy5Nkn8VzidQr9KesQPh9Pgw0GajUYc7BzNO6tVBt8IjAfIe+hTuvKtz2Ktz+KsZ
	lfr8b8u954VA1DYbUDjEz3hcmG6YUqW8z7Tdzc/3xqKcaRHedSTBMfNhdYzTJe0SeQNg==
X-Received: by 2002:a05:622a:14cd:b0:55c:abad:a72c with SMTP id d75a77b69052e-55e99113af4mr2897111cf.56.1796920783083;
        Thu, 10 Dec 2026 08:39:43 -0800 (PST)
Received: from fedora (ec2-52-70-167-183.compute-1.amazonaws.com. [52.70.167.183])
        by smtp.gmail.com with ESMTPSA id 6a1803df08f44-923c318a79dsm45013926d6.39.2026.12.10.08.39.42
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 08:39:42 -0800 (PST)
From: Stephen Smalley <stephen.smalley.work@gmail.com>
To: selinux@vger.kernel.org
Cc: Stephen Smalley <stephen.smalley.work@gmail.com>
Subject: [RFC PATCH 13/35] libselinux: keep AVC contexts within their audit fields
Date: Thu, 10 Dec 2026 11:38:57 -0500
Message-ID: <20261210163920.26034-13-stephen.smalley.work@gmail.com>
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

Format the source and target as unquoted audit values. Replace
unsuitable bytes, including the field separator, in a temporary copy.
Use a placeholder if the copy cannot be allocated. Leave the stored
contexts and the access decision unchanged.

Reference: ANT-2026-OAFUS2E2
---
 libselinux/src/avc.c | 34 +++++++++++++++++++++++++++++++++-
 1 file changed, 33 insertions(+), 1 deletion(-)

diff --git a/libselinux/src/avc.c b/libselinux/src/avc.c
index 546ea3e01e04..cdbeea1980aa 100644
--- a/libselinux/src/avc.c
+++ b/libselinux/src/avc.c
@@ -10,6 +10,7 @@
 #include <selinux/avc.h>
 #include "selinux_internal.h"
 #include <assert.h>
+#include <stdbool.h>
 #include "avc_sidtab.h"
 #include "avc_internal.h"
 
@@ -702,12 +703,39 @@ static void avc_dump_av(security_class_t tclass, access_vector_t av)
 	log_append(avc_audit_buf, " }");
 }
 
+static bool audit_context_byte_is_safe(unsigned char c)
+{
+	return c >= 0x21 && c <= 0x7e && c != '"' && c != '=';
+}
+
+/* Keep the SID unchanged; only allocate if the logged value differs. */
+static const char *audit_context(const char *ctx, char **copy)
+{
+	size_t i = 0;
+
+	while (ctx[i] && audit_context_byte_is_safe(ctx[i]))
+		i++;
+	if (!ctx[i])
+		return ctx;
+
+	*copy = strdup(ctx);
+	if (!*copy)
+		return "?";
+	for (; (*copy)[i]; i++) {
+		if (!audit_context_byte_is_safe((*copy)[i]))
+			(*copy)[i] = '?';
+	}
+	return *copy;
+}
+
 void avc_audit(security_id_t ssid, security_id_t tsid, security_class_t tclass,
 	       access_vector_t requested, struct av_decision *avd, int result,
 	       void *a)
 {
 	access_vector_t denied, audited;
 	const char *permissive = "";
+	const char *scon, *tcon;
+	char *scopy = NULL, *tcopy = NULL;
 
 	denied = requested & ~avd->allowed;
 	if (denied)
@@ -736,14 +764,18 @@ void avc_audit(security_id_t ssid, security_id_t tsid, security_class_t tclass,
 	if (denied)
 		permissive = result ? " permissive=0" : " permissive=1";
 
+	scon = audit_context(ssid->ctx, &scopy);
+	tcon = audit_context(tsid->ctx, &tcopy);
 	/*
 	 * The callback may have used all of the space left in the buffer,
 	 * so do not append the query and the result there, where they
 	 * would be truncated.
 	 */
 	avc_log(SELINUX_AVC, "%.*s scontext=%s tcontext=%s tclass=%s%s",
-		AVC_AUDIT_BUFSIZE, avc_audit_buf, ssid->ctx, tsid->ctx,
+		AVC_AUDIT_BUFSIZE, avc_audit_buf, scon, tcon,
 		security_class_to_string(tclass), permissive);
+	free(tcopy);
+	free(scopy);
 
 	avc_release_lock(avc_log_lock);
 }
-- 
2.56.1

