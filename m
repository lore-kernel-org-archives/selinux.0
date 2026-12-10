Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.219.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796920796;
	b=Ezo71l3QuM6J1vC/0p1EN3WmK+gRD8BND7gXhJcPFeH6ai3Hmjk+0ThqAPTk71nZJw4T
	 Dt+EFl5t/jfhLWA82C+Q3eeDkBbxEbxzTHWNXTk7LPJXJp6seDOp1xen686LLs3UMfn1G
	 cv5BrZ7QvvHpaXMH2RaX5lgyhf59fsyHSI3RRUO++/G0Wt8FEeU7syO4PvSQhhAxGy/fz
	 /NFFybXIWWJ3p3H+5VGuml6h3eU74ps3T03EZtk4w5/KiLPFJ/siwUppzkMoQut88yLC5
	 2+M1MEAOVXru2Cc9gJdt4g1cQp2iIBLgqMm9c/DdIVak32iu4kg2BI434OXLkJ75ZqQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796920796;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=8zLBMcoichd8seozjeRUyIVv5DXLi0u9E68DfphtsGY=;
	b=PKYsd/sZpWpd0i4X1ORyXv6wcXXDrJeZhgylahFeyq2wTJ1guXpvomdZu4OOYvh/6tZJ
	 UuoiiDX2dNi4qkdo25MstHcyIye07Gbk8nF5ubuqHyqLOVoEk4bFY2H/gCTj+W9xB0aSw
	 wp8+Tizzz0VG81m1JhTCejB4R0nxmCI56+lMQJ4YUHxOC21cH/MbevfqM5zvPdIcg6s59
	 6F/56lwIwndJTnPMHJyKyymTJSb+P+EeHwQrZ8yTWlsBSTs+TV+GoX7tx8TjcPIozSkDU
	 l4mslztIgo2BDXEcF+uzvXx96Gm4ZAzu647zw5aukY2ff9clRiQ/98b7X3vCy6M9UfQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="mcJ1Mke/";
	arc=none smtp.remote-ip=209.85.219.42
Received: from mail-qv1-f42.google.com (mail-qv1-f42.google.com [209.85.219.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 25EB1606A329
	for <selinux@vger.kernel.org>; Thu, 10 Dec 2026 16:39:56 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 25EB1606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=mcJ1Mke/
Received: by mail-qv1-f42.google.com with SMTP id 6a1803df08f44-921365696d9so234246d6.1
        for <selinux@vger.kernel.org>; Thu, 10 Dec 2026 08:39:56 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796920795; x=1797525595; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=8zLBMcoichd8seozjeRUyIVv5DXLi0u9E68DfphtsGY=;
        b=mcJ1Mke/jmqD5lA9Wd8IHzR8pMsYrsVvVNLPuyJWYTXPbBTQ7BhSfkpXp1w+/cFnOU
         SBeahk1O1lCtjMiWCv4R+omIgoa0JxQzhMytxlngcZkXHyu6Zu6cl3v7UgCKCwQebMOf
         wUo7socJsLT7LlbVmWCvuycAnxaJZ9VJB/03wSz1cVJydcolDq1vb+Ljj4nvRrb3ymCg
         Laz+ekoyKsPTdYaAioXVrLb9eWDaAYklR3AOZPuQDkmgfug+YTXWUl7RqWYeRZR4qNRe
         n0xOi+jqIzB4fo+XpuAVWmgsJeulCQuTjTXAtdDj4JY9IyMCHKMxTKYSwsVcUA+c7P2w
         zeiw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796920795; x=1797525595;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=8zLBMcoichd8seozjeRUyIVv5DXLi0u9E68DfphtsGY=;
        b=QGBkIl8HJQcAA6qjk6Lf3oqpYVQL//ohp13on4TgDhgOzYe6D74ybcd7P8hcZC5Z9w
         rWfSnkNMKKcMPfN2s3eIyFRyEnqhla87QDAhpXLLB0lV9PTux4HHSaLIujbJzAJwDXUp
         9AU5KB7CrwXKetihdDqzaTPM03DzJPkAxlKXSc6L8u1fpJ/Xn7+eCqN/PPtWrGAvYPb9
         77BGaireMVePf9tR6emIrJuDUYo2Zh01Yloyl/hFRij1YD2Ake6crQmUP/d8zC3FpMgH
         ZcEPZVCnt+PPFj7foRRVxkeP0PiDDt+pmw7HQUwcsbfd4NjPpiCnZyvYZqSnSZpJmOjH
         Bagg==
X-Gm-Message-State: AB4q+uH+00WNZrL2JWDXKoijkXC1I6yqfPQ2vkR26MgaRzivq1SM6bFM
	2HtJ3mupZ50GUrbn6CEYoURCmyIGzjLql9KPUk1WCJook4mb1ylrUkMtkeNEC47c
X-Gm-Gg: AZFdTZcMoquJeZgY6w81HGo7m3uo6gCWvO0GhVeUitEQhsCjx6xIgNIlIDwkZemHrfP
	PC5gRlzhUMKYT+7nKn1yiABh9KJpuA0b61Z63H6OslEOtCdwQTf4HAGybaI0sRhTdIw61Ra9n0G
	Bpdsc+7mVMOLEBPu983GPv2BSo5LzonSJBDrztbJZdJgf2Rs+BDm75uxNyssdzR4kzy7wqUvm67
	IiAMoQAjiJnrc/N1jPLEaZI/KWXmTomhhSIrqwXzkjjQB5kKEuJQqA0RF3e1iVFVFnr4syQLL7J
	96wCq6cheziP1HAxxgxMJvoQaUAys+KfHZO1J245LbLA8kbgrfj4+tMhmqzaLQvjX7p4+FGbU5x
	jGfE7ridTdULsyQJYxNaC/rLrT9HWlV0vfCMlsUNzaTHo2EcCRE/0yPnor+qvOYl0cZO4tbZ0Zd
	t0D+V6LgchNAWti7jRtqYQC2Lusgma/4nUgiT7Wbmwy1exMyz5zu+EwJl+MStaeqgD7CHOBa3Dj
	sIMyWOJgp1p+PhhgEGqBXEY9GSandeab+0ImPltH6rWhhp/o5ZTeersFfXrps2fcPkEursfhfrH
	ewFRai2BezWLo3UN8ZG7c4riFoITNst/lUx55voUobBUQDLxbh93SlwxCR2vdFVGglaawP2bD7r
	aAEnRJsHWq8vmJBv4b8V23vdDOW4pjg4DzWjeMwf+/n2WqE8eARg1fVdHXBnb5wMiOyzzZqEoqI
	UuaZcBg16PA6tNhlhXuTwxPB5MMmlEOqckqOrPDzVWg/8fVQ==
X-Received: by 2002:a05:6214:858b:10b0:923:d885:e3e1 with SMTP id 6a1803df08f44-923d885e4a8mr21330556d6.17.1796920789870;
        Thu, 10 Dec 2026 08:39:49 -0800 (PST)
Received: from fedora (ec2-52-70-167-183.compute-1.amazonaws.com. [52.70.167.183])
        by smtp.gmail.com with ESMTPSA id 6a1803df08f44-923c318a79dsm45013926d6.39.2026.12.10.08.39.49
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 08:39:49 -0800 (PST)
From: Stephen Smalley <stephen.smalley.work@gmail.com>
To: selinux@vger.kernel.org
Cc: Stephen Smalley <stephen.smalley.work@gmail.com>
Subject: [RFC PATCH 26/35] libsemanage: validate writable module metadata before extraction
Date: Thu, 10 Dec 2026 11:39:10 -0500
Message-ID: <20261210163920.26034-26-stephen.smalley.work@gmail.com>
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

Use the same store shape check as listing before selecting an extraction
payload. Leave removal and the single-store path unchanged.

Reference: ANT-2026-87ASFN4F
---
 libsemanage/src/direct_api.c | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/libsemanage/src/direct_api.c b/libsemanage/src/direct_api.c
index cbb27986c8a4..7b892eb0d119 100644
--- a/libsemanage/src/direct_api.c
+++ b/libsemanage/src/direct_api.c
@@ -2109,6 +2109,12 @@ static int semanage_direct_extract(semanage_handle_t *sh,
 		goto cleanup;
 	}
 
+	if (semanage_ro_root_count() > 0 &&
+	    orphan_cil_cache(sh, _modinfo) != 0) {
+		rc = -1;
+		goto cleanup;
+	}
+
 	if (extract_cil || strcmp(_modinfo->lang_ext, "cil") == 0) {
 		file_type = SEMANAGE_MODULE_PATH_CIL;
 	} else {
-- 
2.56.1

