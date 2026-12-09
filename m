Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.160.182
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796830161;
	b=j0AIa6KS9KjpuZEqC2JLowFQz2eFqZJJh33HB/mSj2XAsuVmak3n9465rpmklEZY8yu7
	 TfZnW4Gl90jegIFQR0kdXoeaQKkn0/TCzkLFlJ/7Sfw1hXCT1jS60HwfoiIyggzIU93dl
	 uJ4eUaW+l/uM9ZaF/JMjqMAn9Arkadm2gOFfcrOH4E1//TalnaSkvcnme5u9aAjtK+NHW
	 jnW/55ATjy8qpbad2OPTUJKIKRzx49ZvAcn+vIXqPfJX5jmCWD3WsvJNyLmAwv4rZydGk
	 oaaAW6KK/GpEM31nWbUSJBf4OXTON3JzcWC25a0W0CPC8wxIuIKmif/dlH/OIYjlQyg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796830161;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=Rr0jjEuU9jVnsKpXl7pFnzqxAW7SePJG1HOmEiNQXFE=;
	b=L2Bz3Rms5kGg7/uDXu0hexr+B/VI7P/WUUHxXDlldFBkLfolG0DZmQ2PrYT5JKqWd8tj
	 BZ3jnEdPq4XMLinQ7AjM5kedyWX9RdO3FESTyamfNhrMcsXbXaCtx5Phb1hrDwSLAo/OS
	 Nve2HKYXs+dBnN3MKQyntkHRaRMpQhY/ODgdwDzZ4BlDNKdtdfV3jput8QuWajwDPnf+n
	 qfXsU/8UjDyhuuBjMV9pt6JPr6h/rcXCCsEp0aU0h/DCjjTFC0Rl4tjSxokVkipfabRbL
	 XPmjfFEDd8nldttjfNaxFSmuIWxGbjBcpj1bV6ullTHhVDcE8uWbqckF5yfDyGM37SQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=y8DmEPZ8;
	arc=none smtp.remote-ip=209.85.160.182
Received: from mail-qt1-f182.google.com (mail-qt1-f182.google.com [209.85.160.182])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EBDA1606A69A
	for <selinux@vger.kernel.org>; Wed,  9 Dec 2026 15:29:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EBDA1606A69A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=y8DmEPZ8
Received: by mail-qt1-f182.google.com with SMTP id d75a77b69052e-55e4d1d96fdso5374851cf.0
        for <selinux@vger.kernel.org>; Wed, 09 Dec 2026 07:29:18 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796830158; x=1797434958; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Rr0jjEuU9jVnsKpXl7pFnzqxAW7SePJG1HOmEiNQXFE=;
        b=y8DmEPZ8+7zlmPGGAa5Oc/Y/ifCpBOW6Q7cjUXrRBG35AvvxQE1VvemDnKrDVIaNkR
         YhrZPM8ZRM4PCFASk873zeJ8wQGTZBKZSiWm9qWfOiu/4hrN1EiIeADxiQbfMZuzo/0z
         FKRqgBJwjktwxilcHOfzk6Kh2/IHQz8N4fNUG57ZP4daYSLwUcwejhkaY+pWBCkUitoZ
         QBLJBlqEotNLdw2yu8EfgNrh3DTWbhcs4X7sOpEbvJ/4d0SgIRD0BeftC8bwfYJyIHdS
         MSRJZyokxOurvDAhU4gvZ6NsivXrdb9aXH2FDgGg9k+U1Q80I6kt65XSuunm0J/cLPAe
         n3Dg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796830158; x=1797434958;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=Rr0jjEuU9jVnsKpXl7pFnzqxAW7SePJG1HOmEiNQXFE=;
        b=IrkqFZNxRIxvMfE2rp11eMMOu38QOQB9kDfOJwJCqkZ9KSFeoQ3UFl48rb8RHH0/i8
         Rcil2c12mzBNztptAWIhCUwjr+ukHYNAPJsvvgO1yhG6o0zqvra1c2NjC6ueCSgt/H4p
         wbGXsE9ZR98vJ7PWVjwR3sYQ2EtLaqpeGvTHj+51+u1K9NwdTXRDtcXf9Nx6dOrCxvXh
         Cjl0TU+z14ihPydEVcT8tT5A+niiddrV13RuC9BmWMbo+YgUzCdmRJf6DW6GqP9/ar7n
         JI3Hf3VbELwO2DmtFUlrn0gI3tIVVDSNHJGW+Eqht2zNsMwcoHyOhKVRkafrZgGPfBQ7
         /4Vg==
X-Gm-Message-State: APuU4Z8QuhhQQZruibO8yEOeLCJZc7FfCLh187MRktA1CVlEAcN0NSnO
	cMXmRkL8ITR6KRwGjP2GcIvAPTihXiuQKxw5t0dPI6kzlVze57M9JhDvXE76llgg
X-Gm-Gg: AZFdTZcSNCri2oGhXG/C4o4MTw545U9azSHdpA4D3xPRKmGAGJ0dny9pgpFWAY0Blle
	uK7qhN7eJJLwbUxRILt0uTVhqQ4ne9kvSfcx4RwC5/hQs2TUkkBishyiKoeNtMSU+53i6GKkahG
	jD7cIz0kAJThCghhpaR+abTkHOCyjdKkbVp2sxK3lPrfkANvyT12Q6zvLKpQ6NZCtZ5e2Y0EWZ3
	kWzvuNLjePY3V4wRqWN9T9rw1RgLOIBp1dqmFKR5zL99p9optcwxMLfJ0DT/b/3BvOIOMGAZ548
	jxbR45cRJbSMuqTbewwGSEE2qyLIzgoaKxEpGKFJDbqfTqYorlTiZ5uGpK+yNhgedPKHTME3GvN
	CSBSshxSEhpkX62UKJC9j5Wf5hGv1SEvbHwcnuyClixhdP7VabeJ96LVC60NotA1P8Quy2pPbTy
	mAb8PDT5Zx8iTR9kBHdm6/Rqj7LNd957Wa656UclU4Jxi6YP7tdA8uZVtE5P7lE3xPiRrsFqJwB
	nYb0hxVWXr1nXMFlFYV234KE2+8BiMxh+7j1dTRvpBJyXPUy7EfrEjPUECpZ9M7uD6ZCg3M3dH1
	gkmEIkLEL+JYdTiaH1dltieUABmjTcM2e0KC+EPyotPX21liMnG8lvivixZol0oRylegagFDHUZ
	3EDaREk+B7Mvm+0L4Q7/YMBFvk/AYoKsipeLqWvDeQKwYZVosCeisc66Jg4WnuIHB2GDAahmVZX
	/CHB0GM8hPfL88FkyvGnM2cVcGCPqMUe53Zm1UBioMRhpaw5qQuXqQ3F16Dir87VdCep8=
X-Received: by 2002:a05:622a:4010:b0:55d:333a:9c52 with SMTP id d75a77b69052e-55e7d916e50mr41505331cf.11.1796830157717;
        Wed, 09 Dec 2026 07:29:17 -0800 (PST)
Received: from fedora (ec2-52-70-167-183.compute-1.amazonaws.com. [52.70.167.183])
        by smtp.gmail.com with ESMTPSA id d75a77b69052e-55e7c45bee0sm23557121cf.15.2026.12.09.07.29.17
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 07:29:17 -0800 (PST)
From: Stephen Smalley <stephen.smalley.work@gmail.com>
To: selinux@vger.kernel.org
Cc: plautrba@redhat.com,
	omosnacek@gmail.com,
	jason@perfinion.com,
	jwcart2@gmail.com,
	cahu@suse.de,
	Stephen Smalley <stephen.smalley.work@gmail.com>
Subject: [PATCH v2 06/11] libselinux: accept logins/<user> entries without a range in getseuser() instead of silently falling back to seusers
Date: Wed,  9 Dec 2026 10:28:44 -0500
Message-ID: <20261209152850.17653-6-stephen.smalley.work@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261209152850.17653-1-stephen.smalley.work@gmail.com>
References: <20261209152850.17653-1-stephen.smalley.work@gmail.com>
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

Reference: ANT-2026-SY2PVETF
Signed-off-by: Stephen Smalley <stephen.smalley.work@gmail.com>
---
 libselinux/src/seusers.c | 29 ++++++++++++++++++-----------
 1 file changed, 18 insertions(+), 11 deletions(-)

diff --git a/libselinux/src/seusers.c b/libselinux/src/seusers.c
index df9385eb..8b7426fb 100644
--- a/libselinux/src/seusers.c
+++ b/libselinux/src/seusers.c
@@ -337,23 +337,30 @@ int getseuser(const char *username, const char *service, char **r_seuser,
 		goto err;
 
 	seuser++;
+	len = strlen(seuser);
+	if (len && seuser[len - 1] == '\n')
+		seuser[len - 1] = 0;
+
+	/* The range is optional: service:seuser[:range]. */
 	level = strchr(seuser, ':');
-	if (!level)
+	if (level) {
+		*level = 0;
+		level++;
+	}
+	if (!*seuser)
 		goto err;
-	*level = 0;
-	level++;
 	*r_seuser = strdup(seuser);
 	if (!*r_seuser)
 		goto err;
 
-	len = strlen(level);
-	if (len && level[len - 1] == '\n')
-		level[len - 1] = 0;
-
-	*r_level = strdup(level);
-	if (!*r_level) {
-		free(*r_seuser);
-		goto err;
+	if (level) {
+		*r_level = strdup(level);
+		if (!*r_level) {
+			free(*r_seuser);
+			goto err;
+		}
+	} else {
+		*r_level = NULL;
 	}
 	ret = 0;
 
-- 
2.56.1

