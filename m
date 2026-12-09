Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.160.169
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796832848;
	b=4DbBCCNK6qePvkdhZ0deOc0Vdfr1PZm76sqmYmPMibaLWJvG2pet3eUm0drW3DLeKriZ
	 ITNpkXp2SAb4a/s77KVmEVU+RtolfaqAYFfhOcAQMsC8Woqc5GkLmAcv/w9uiMSbIAafS
	 vNn25FNIk6tvn0fPe9JwtKY+a+cTcnciTySleIgQ5wKNewd6hQ8DrNfIxWupprv9VjtGK
	 n1hOaWRYv1XfyTa5vIe+7a+tZm3yEUJbl5Ak37fGoZWbAln3icqZzJrJdO4I866NRRtvg
	 eeA7ZkUyc5OATdPaG4qtYLbkZ3SknpcrOoM7P4cVLhkPQxJd5bsq2FK1xYO5vy0rE6g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796832848;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=JWnLhqBg7g4sGpk0hYGp3CaiQziOCdGG5xYccpgsAFQ=;
	b=MfveIXlPQ/hmaIwsgaY4R6Zh54LcWczLjfbuLsDzWjTNvyMoanfNpggY6lNumB5Vo3Qz
	 BtfHE1HTEOU+U41n89UYWFKbnsaEM2dbg4/tagF5mS29rabNuaYY+WrQ23oNT0fHgjdqM
	 JftjPJ7Zxk7PJBrj70AGn3Y79tOKUtUVM/9ck09v+Pl5Z5FTLC/d2tE2BmRv4IrtvLJjG
	 Qhi1pr5Pc02jOLCm1hamC/oOmsODP9QRNqDmunasyOTYYkhCI4smUzFhE96NguqVVnY6p
	 F8KiaLpUUUAU+vy0NEL3+y1A4tqPDC8LKp2lMLBpRHIalTDj38H5efbPFQW+5KefPDg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=fex2pTIn;
	arc=none smtp.remote-ip=209.85.160.169
Received: from mail-qt1-f169.google.com (mail-qt1-f169.google.com [209.85.160.169])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 91051606A68E
	for <selinux@vger.kernel.org>; Wed,  9 Dec 2026 16:14:08 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 91051606A68E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=fex2pTIn
Received: by mail-qt1-f169.google.com with SMTP id d75a77b69052e-55d360ca878so8296171cf.2
        for <selinux@vger.kernel.org>; Wed, 09 Dec 2026 08:14:08 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796832847; x=1797437647; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=JWnLhqBg7g4sGpk0hYGp3CaiQziOCdGG5xYccpgsAFQ=;
        b=fex2pTInsx5jqc4QlZZaI5dbqfaEALutVTQaQKpbvW+zYh9z6FIx719Hi76Hb+H20w
         w7iNwOBWFT7I0bz9GB35DzgtViz2WuHxX9gBWihyRoK+2oEf3jm6KexFYwrx5nMOIC6k
         eUuafGpOOPOrmf8LAMWyTVUVpOvs7W1YtPZ0ypSyKXyAzJISU2svRTP+LqNg+MHRm7N/
         pYpqOFC3WCW/W8NCbGIqHBP8op3XXNwp1og48qjcq0r4bU8qBUTquUUCqQhZVws8uB45
         iSnP+xVh4kSRAHgmvkgWPULuYc88MhvWVVlXCfQWGlFXIXrKaP9w2O04hcWm8t6s8kw5
         EMnw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796832847; x=1797437647;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=JWnLhqBg7g4sGpk0hYGp3CaiQziOCdGG5xYccpgsAFQ=;
        b=tz9VAfJdL2cej/mlSsKAWYWp5IXCXbFUiXkK7OnsQFEc9Mn/hlVHJ/Tb8LfyDHdeAS
         K8V/ua6mCLSeDOT/7Yy1n/gIyKqqFG5E38yRGesNuM+8j6Nx1WWpyeJxfzV30YJv5LRh
         NAkM0I4iKX6N4mtCEYRWD/WolVz7pKXUMIB3XTajc9S7aYef/06jBS7y6ftZcGPgQfZt
         /4Q2uh71mYXQqBLe4sEifihLbyVJ1rJtv3lNMb4dcBTLexrSvovJK5g25rFtLg++PE4T
         rkXb8utJQXClT6ivQKF69MGFToA80+E3mSG/ADlnom6xBEWLwm3zQptmL45BD6uU4lL9
         W8Dw==
X-Gm-Message-State: APuU4Z9pbIKCFNyT3EVUq+avvBoITTLfiMGD2z3xhiUp+Y0mBrCxHSE7
	B6e06p7TJ6am9uVte3AcyBBhHCtsu/LnDwiA46p0QdPrcGOVCGsWFHOdgD64C+yU
X-Gm-Gg: AZFdTZfQZ31zodwlv7294DiYDMZuNw1x2zINgFNaj+02Cikb8dxl6uxUxFNoylIBC83
	lsh1ol1fYB+L66rdNEtfodJ/WzqOj5QnRvqHso8atzZ6kwVs7I0qboubo0PIXxGiIYn50ZR+dYj
	35Cj6gRJFUwSpqa2lyEyS5YiqxBaD3k8b5j8bKGvtIIhzLW+Epczr6A19TuKO+Pj84yckXhuWfs
	tPO3Re2E46rXyqMc3ScVHH9xevplkbTc1QxUlN54+Tf/jF7kg179dwjVZKcuGmcytPN8hC7zWa+
	NHGUrWiOef0J0IlefEKWzCmBDONuRAcWXmyzFt3FFLeB8DU7DoCs61E46Ma4w1iQH+9jgIZIPbJ
	6jjaSOV9aSEtD/q2KhTbjuhEsNJKJPpmv3QKdJ32UWikPysL4bq6d5H/pD85jtKHR+KwVZpuv8d
	9opImzgI0gGoCE7Fjk9VAJVY+qOz+ztFaUARdAxCTiEMROToYC4m6n8a9IvuvcxyAzRzpGoJpVJ
	RHuhmN014jnuHDnGsvUeX+uPklXa9TjSuGpDQbakRAXwhdr37nEzpZyc+l0IYgDS998KFhOs2Le
	N/2x3R357kR9jcLmdfop4Yta2fgWhMgVC8X5IOw1XPDLbCwMhOZf5ObQmBPgNlAj8TM3KebSqO1
	LlomGOPXFyN6v15/ZpsYtT1/BtmD99pgYCiMO6fag/UL6adu7mhQTmpQF25CyrullYcSHWFo8Df
	kp9wMKBbToHjmS4X/4ewKLlYts4GGUNi734GZrkLBAfZQGwg==
X-Received: by 2002:a05:620a:2710:b0:948:48b8:6738 with SMTP id af79cd13be357-94ac2ea7926mr536187585a.7.1796832847496;
        Wed, 09 Dec 2026 08:14:07 -0800 (PST)
Received: from fedora (ec2-52-70-167-183.compute-1.amazonaws.com. [52.70.167.183])
        by smtp.gmail.com with ESMTPSA id af79cd13be357-94ac4448cc1sm210863085a.31.2026.12.09.08.14.06
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 08:14:07 -0800 (PST)
From: Stephen Smalley <stephen.smalley.work@gmail.com>
To: selinux@vger.kernel.org
Cc: plautrba@redhat.com,
	omosnacek@gmail.com,
	jason@perfinion.com,
	jwcart2@gmail.com,
	cahu@suse.de,
	Stephen Smalley <stephen.smalley.work@gmail.com>
Subject: [PATCH 2/2] python/sepolgen: do not use interfaces when generating dontaudit rules, so audit2allow -D -R emits dontaudit rules, not allowing calls
Date: Wed,  9 Dec 2026 11:13:47 -0500
Message-ID: <20261209161347.18171-2-stephen.smalley.work@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261209161347.18171-1-stephen.smalley.work@gmail.com>
References: <20261209161347.18171-1-stephen.smalley.work@gmail.com>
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

Reference: ANT-2026-R9J574A0
Signed-off-by: Stephen Smalley <stephen.smalley.work@gmail.com>
---
 python/sepolgen/src/sepolgen/policygen.py | 6 +++++-
 1 file changed, 5 insertions(+), 1 deletion(-)

diff --git a/python/sepolgen/src/sepolgen/policygen.py b/python/sepolgen/src/sepolgen/policygen.py
index a5af521a..d47169a7 100644
--- a/python/sepolgen/src/sepolgen/policygen.py
+++ b/python/sepolgen/src/sepolgen/policygen.py
@@ -255,7 +255,11 @@ class PolicyGenerator:
         # a will contain a list of access that should be
         # used as raw allow rules and the interfaces will
         # be added to the module.
-        if self.ifgen:
+        #
+        # The interface database only contains the access that
+        # interfaces allow (see InterfaceVector.from_interface), so
+        # an interface call can never stand in for a dontaudit rule.
+        if self.ifgen and not self.dontaudit:
             raw_allow, ifcalls = self.ifgen.gen(av_set, self.explain)
             self.module.children.extend(ifcalls)
         else:
-- 
2.56.1

