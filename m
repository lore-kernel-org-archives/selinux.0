Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.219.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796920786;
	b=kjjadmkqysmJaVOvnuuImqkiGot7lXmSIlGUmnFNLqaRWs8snZZ8Zn3K2ek4naoy6W3A
	 lu2GpONipKy9baR/RdENFMYr/+/n+vLVkuZCgd1+Q6hMx7x3C3XxZYO7UGiXVV/cBqwJ7
	 5WJ4mXzmpBi7UIg8v6dja6s+K658juEEZt7fP2aqSh7qVzRs6+ajHnr7u8BvEMqOzVmSI
	 FVqd0IYWHR0rtJPm/gtH1uAxkqYqOXSKpBckwCwQ1TsTxph3glouIF5JZZLakuCXESxVd
	 UfIOQ2wa2agIqH95yUykIjqg1jeLxcNQ2CdGTWeKCaJ0OY92RnUiJfvgQhOs9Olceug==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796920786;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=7G85kCb/nZZRKqDqNhNDDD0c7LoUYL6UuzKgn/AqrI8=;
	b=VNd2B80D4+f3TUkVgnytgEV2dQTI8FJwtZI+tffC/Zp3XpJcjJqoaIIEv+RkuUrcPUUV
	 oZ6bQidmCh20zOWBKV9yQijZNCzvNizX4pI9KrPgm/AP8NGbOFKYOq5QXNq3bN38eG8mO
	 8a3acnWYRLiaKVkvc2tgyb/jQ94+/f+3skdDbjM8nMTCJLzt2/WYOLySo6Giz5inOXo1M
	 yhVnCWgj7nv+AyPR7ZU44mj9dsEGqA8foH7CmKRoP1BhcCcB3fWRlAFXGY917yNVr2XLA
	 zQZ3Grhg0lQs4VG8NZIJ4nql3GZ0AQeZftcD3uIsCHnfB5DEkmzLFHPRj7CrrrCDfYQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="Sk/v7w9z";
	arc=none smtp.remote-ip=209.85.219.47
Received: from mail-qv1-f47.google.com (mail-qv1-f47.google.com [209.85.219.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 62E53606A32E
	for <selinux@vger.kernel.org>; Thu, 10 Dec 2026 16:39:46 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 62E53606A32E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Sk/v7w9z
Received: by mail-qv1-f47.google.com with SMTP id 6a1803df08f44-9213eb1f3a7so85176d6.0
        for <selinux@vger.kernel.org>; Thu, 10 Dec 2026 08:39:46 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796920785; x=1797525585; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=7G85kCb/nZZRKqDqNhNDDD0c7LoUYL6UuzKgn/AqrI8=;
        b=Sk/v7w9zFDNe0vzUsyE7D29G+vO+pOmcfgd5rzQtoOZsZsws8Xe245WZdsG/hwzOym
         /7oT8XCMBmRzQLH+yMt0/IKCxHAPwrg1oGAGkrmBRZxUTXJIx+n7mgeVuC2DKVZjiChb
         Jgrp3AUZkVB6I6AH7ebJxxvHEhMExCzZxz0z6o09yXHxH+VlElu2SqqIspFedXocaZDM
         wcioDpzBSr+MNSwC4F+N3GWN/cRJ1/03FEHTAHsOBWv+TVeRF6nzjIndRvfMnllh/QDW
         +dkdes2x2wKFfR6klWhOjQZaE4Zud/m37WNAB1B29sX6TkjUduG/LP0Qh4CM3Q/693VE
         UCcQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796920785; x=1797525585;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=7G85kCb/nZZRKqDqNhNDDD0c7LoUYL6UuzKgn/AqrI8=;
        b=nX1ME0NlSpd0yAEp5CWDk23PzYcsqy7N0htTNJUn9gStyJ8wpC1mXkkIpZD5JC8XTM
         IlGvgi/7Cj73uKjTTgDOI2YNANSk4iybPixk58kMrqK3jR9IhKSMm+6u8Dx7JhvuMTtB
         Hwkea79xjH+ov1VzjtRF2l9v61r1CeLB+kUEqQ56pLSp4Wj7vjMT6RyIGykCigBsCNS1
         wET6Tmku/gwOGYaeqTgfi7We2nRU+SkMPWbupSRfEMjSsnOEJPkvVSakIOHGw4nmyL0k
         ninrHf7IGYXMMc2Wfn5+ZnasPvI7ym+OHb5R69rOAK7i+WIG3J0kaXGMKpsyIoBvgtTP
         OA4w==
X-Gm-Message-State: APuU4Z/NDTQTj9HfNg4vOt1CuVcU9ofmU73mjep3YOsKMn84Fjo5Hk50
	l04dS5wGvZMqnaV/eJsQn1Y4wyP4HIK36y+zTBcjpQsZ2zXOSgneCCGYqcfbWmGx
X-Gm-Gg: AZFdTZey4I2Gj2pjH3tHGO4UllXfmI3loxVNkfCjJdutEUbYSDVUDwEic1+Obb37AUE
	U5oki0VPkPI8qRTcUWz1Frd5zS79XMoVbMpWb7ahfPm36I/p4spBj+AWxfZgJAwOQuCONLJtfgC
	lmtO0lz0pgvjGttb33LjTclsYVZ6bPkFfyn/1gQHOvPuPPBHi/F3Ghb4O0GW9HBAUCp9Akj7F+1
	E2Sh97Q9vu/uot6zVthwqK1fvIvcCnGQ1BuVJMkuQddl3i/q7PqiKw/WQ/KlgwzuI8oINtKC4Ie
	bNUareTCFXeM9IDXuCLtsw3KVOtXa10uSy+AvXLXi/eZGj46WQLdqKtkWV8RPwS1hrInLHEba2U
	upZIpsp/5SCBAv990W8EID2pHa/xF1saIXjRkfI9E+z5L9MbwFtgwU20FYPCyGs5Jiys+Ya/Gyx
	y4MA/wvzVzWQaxtp49AvQmOR3fA1vE+f4i7Y0bS9colPh72pMfiSS4f2QC1+GFF02WAyNuSMqoH
	sB4vyvU5RoemMCUoAmawz4uJP88+H4VG7L5yaxKMQ0sih5hV582qFrxNDWkXdIbJgPSEN95wHau
	pk7JGKZBU8H/yjuEe7ueeWkGS9a2pc9x4vM040KNvZR6GOM9n+mFCng4tIdfIFZzJm71TNKjAmq
	qCp7S2YvpJNMBcnQwbcB9D5QvhjvzPQ1epUq+07DricydzGTL9YG+cZ/euUazWVvfpSZrt6xXnA
	grADANlim3tQ8muav5H8xY8Y16YcGlDrLP0JT1bVwEMXuzKw2lkE9GYuD4wTgJxrWTCQ==
X-Received: by 2002:a05:6214:21a7:b0:921:3454:ca22 with SMTP id 6a1803df08f44-923c36b2965mr100767786d6.31.1796920784837;
        Thu, 10 Dec 2026 08:39:44 -0800 (PST)
Received: from fedora (ec2-52-70-167-183.compute-1.amazonaws.com. [52.70.167.183])
        by smtp.gmail.com with ESMTPSA id 6a1803df08f44-923c318a79dsm45013926d6.39.2026.12.10.08.39.44
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 08:39:44 -0800 (PST)
From: Stephen Smalley <stephen.smalley.work@gmail.com>
To: selinux@vger.kernel.org
Cc: Stephen Smalley <stephen.smalley.work@gmail.com>
Subject: [RFC PATCH 16/35] libsemanage: validate writable module metadata before extraction
Date: Thu, 10 Dec 2026 11:39:00 -0500
Message-ID: <20261210163920.26034-16-stephen.smalley.work@gmail.com>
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
index 1be50ec73f58..18ff7d0afa9c 100644
--- a/libsemanage/src/direct_api.c
+++ b/libsemanage/src/direct_api.c
@@ -2091,6 +2091,12 @@ static int semanage_direct_extract(semanage_handle_t *sh,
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

