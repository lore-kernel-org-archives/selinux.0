Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.222.170
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796217981;
	b=tw3kk3QzoV1oZnEFzBR1eJLVNnx55kPxXMDyBve1LgeKzjS+P60NTDQi8zSZl713REuj
	 khOPA2/KoiGbXeVZDDsdDTHqVz8RYU6X2fU++TwQ6F4C/95Rs82Bpuc4UYesPfUcRtsLh
	 Q+98BSyQTTXDx5J1xF0IpawyMzAPPtT1aluoPDA2AGZWBjmnOduxsL3OLYtQ17+uG5TLS
	 nIvg82LRnrW/Gqn4C84nLbwOtXnrqArysA3/oAbjcugGU6Dk8CoTYaCaKW6bXRZan8ORW
	 43+G3v9/NWv0lWznqNter7ICXHVP/RixZqyw1AacSjSCeBEo5SpawVHT5+l/Mzr4iFg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796217981;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=G0gTS/+7cooLyIS3pShGr/hDqwZr2B4znvjsA3V7mDk=;
	b=fNpyFp4c7oqTaSJo6wBLhSwiquLLCCPVUym1XAoLrR6HOo2AQJdi8rX7hrML0ztrDRu2
	 pHlLWp/0PL/uiDEAt3gpyQ9BXaE6rupFKcx96hJucvThemSGG/EBuKklwS+yKFhLVDy+B
	 XMrkusuxL7RnF11V6jgyob0KyykN8skWYykTkqa5Zz29n3aD/W6xIQ4PUfatyq56NSivc
	 P+77eGenhAFdguD9p8fAGe5Qr3Sigshd8EgnOK5BvfMkuCihm2vcBziJ0+MCgXSX1p1U8
	 Qw44uW/dj3BiK9ds11KTCbKvLJJLrFLZX4yvl0Rnx43VFgUN98eTUH4B+DCm6WBM2Ag==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=tyYUsm2E;
	arc=none smtp.remote-ip=209.85.222.170
Received: from mail-qk1-f170.google.com (mail-qk1-f170.google.com [209.85.222.170])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E3351606A325
	for <selinux@vger.kernel.org>; Wed,  2 Dec 2026 13:26:20 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E3351606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=tyYUsm2E
Received: by mail-qk1-f170.google.com with SMTP id af79cd13be357-949664ee41cso1337538685a.3
        for <selinux@vger.kernel.org>; Wed, 02 Dec 2026 05:26:20 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796217980; x=1796822780; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=G0gTS/+7cooLyIS3pShGr/hDqwZr2B4znvjsA3V7mDk=;
        b=tyYUsm2EjE1OcEIxD+E/cJ+BZ6N00qw/oqvTKOuNgsg84K/Rdfz9YFpF/ItbEO2DZ7
         iA++0uFPDiJlHdBHbR7HLrnSz5VYbolJZV54MiAavUA5SBTHjDWlIosgzKvS/kwnvEB3
         W94tj2XvoCIASEh0PfhJ/s+zytPht5N5jKvqM3ZUPPv4eC5+2IgJxMosqdIAWPMJYexy
         ql26b64cSd/7qmZp3ZIgmC4Er4wolVHrqCocNkh6WYN2RGZRtD8u1Q3mw4C3Tf7CfAJk
         Hv4YAWEbvHfz2mp0C0bTocvL6VMMF83NDCy75JFRAQMCyRdn0AcaeKmdyabHxoShWlVG
         PZmA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796217980; x=1796822780;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=G0gTS/+7cooLyIS3pShGr/hDqwZr2B4znvjsA3V7mDk=;
        b=pX28lHlvJ9tbL8RJNlV8nxWi50bosGoVGa1tcBf4tQ6wm8IO1YEMaTqXV8tE0Wb7M8
         17HTbrddg6nWuNSiw0DxrIBXv/J3GyB1TN6SCTaYoOs7Ek8jiASJmIdFqHAL5tPBWzUn
         wU52/iOGkne3ECbprFzkeBRE8KS88RFXd19xZAEv+sd1XHqA+X8YciTnRubjHdVGm1Ee
         /Y75IF0TIZsLXCb2NSXoy3E7eNwGHffWVazVR6mBwfEq8gf8RiZmEyhTrzlm2q+Nhr2m
         N8VqCWR232ceUxiqHIhZl8CA8F5wi9HvpSqqq/X9nkf82Q6rk0YwPAfknUF+ozlOM3qo
         1G8g==
X-Gm-Message-State: APuU4Z8INdVg3Dp5vyXwVIkpcYMA6P5rPsvFBGdBX1ITca1MA4/GuMG1
	ER/OrTbJpZ8lCFRVkXNcROYIrOUAz628vzTHdhjrLKbNOvkSb/KAdn4kM+oI4euN
X-Gm-Gg: AZFdTZe8es86uucnUFbU/H8iOkIJS/+YjgQJWNa6RfLfiaekMY48vMtqF0SAQXAZ8YD
	+v6WYaLOWHCmnEQh1744g9uzU1YqEd0rJSgni3OiwK6qwvX4t6lEWzwsa7HmngrZC4I5TBPmxQn
	9wOJYBZMNEqxaDTsf4W/k5sbSasL+qvyzZ+JKidgNHLFfX46Lby8c1MG0uGkx3lripIvnShyaT/
	5TVwQ01VkuYEidtRAGZkIIVH8GvJEr4+Wo/lzTf+heAxnlrU6s4oNmE0RYskpqqwQQi5XprwF2y
	kI4BxJIAsPi6zOHYKXP48YiaIyPC7KCE2ywbn+V1BKoI2Cd05lfnq3tMNtQ7k/rxmHMYAeL6XNC
	COgOaYtB530U3UhEMQpX9OkbhLflk4ZdX6dShPyMlPVbbGeKfzcBaQtBiUqnMfA6f1x3EC+oFqm
	O7KcRjzyhtTZMgI6Ax5T5EsAT3SZZvxEj06rfn1xRdNQvlx2i6ovBU/f0l09lP74vcUlY8sPkO+
	vinNYIOdnJ2N3O4A8Gqb34CcTtedhHVpNDbM8EUpSrgrWzeC0E1yP36yStjurcKrNFxNIQdeZB6
	kaWXidm9OBpaBmSAqXKLO23vOX7/xaPnniKDdEsuwN8Z2aTuKHsFqA7u2Mw6M3RFvcoJAIsez3b
	A7AtS82n8FqxQJ1gi+p9Wt96IMWEEPp60m9HzwAmr8890r5MtdFJGTSLhwcscOVF0/WInBZeBxr
	bzj3hZ9ouMc5V3ApSBgX5dxuePqq1RU3Fi/sWelnvKsXLGscCU7Ufq0/y0mCQqaucSHuI=
X-Received: by 2002:a05:620a:6a87:b0:93f:2eaf:64d6 with SMTP id af79cd13be357-949bab316f5mr7511237785a.48.1796217980035;
        Wed, 02 Dec 2026 05:26:20 -0800 (PST)
Received: from fedora (ec2-52-70-167-183.compute-1.amazonaws.com. [52.70.167.183])
        by smtp.gmail.com with ESMTPSA id af79cd13be357-94a0175c67fsm2073026985a.31.2026.12.02.05.26.19
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 02 Dec 2026 05:26:19 -0800 (PST)
From: Stephen Smalley <stephen.smalley.work@gmail.com>
To: selinux@vger.kernel.org
Cc: plautrba@redhat.com,
	omosnacek@gmail.com,
	jason@perfinion.com,
	jwcart2@gmail.com,
	cahu@suse.de,
	jsegitz@suse.de,
	tweek@google.com,
	Stephen Smalley <stephen.smalley.work@gmail.com>
Subject: [PATCH 12/19] sandbox: match whole path components in copyfile()
Date: Wed,  2 Dec 2026 08:25:41 -0500
Message-ID: <20261202132549.117317-12-stephen.smalley.work@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261202132549.117317-1-stephen.smalley.work@gmail.com>
References: <20261202132549.117317-1-stephen.smalley.work@gmail.com>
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

Only names below the source directory itself is copied into the
sandbox; a sibling whose name merely shared the prefix is not.

Reference: ANT-2026-6UHKPD0L
Signed-off-by: Stephen Smalley <stephen.smalley.work@gmail.com>
---
 sandbox/sandbox | 9 ++++++++-
 1 file changed, 8 insertions(+), 1 deletion(-)

diff --git a/sandbox/sandbox b/sandbox/sandbox
index 80fa530a..6120f6ef 100644
--- a/sandbox/sandbox
+++ b/sandbox/sandbox
@@ -86,10 +86,17 @@ def error_exit(msg):
 
 
 def copyfile(file, srcdir, dest):
-    if file.startswith(srcdir):
+    # Only copy what is below srcdir: compare whole path components.
+    srcdir = srcdir.rstrip("/")
+    if file.startswith(srcdir + "/"):
         dname = os.path.dirname(file)
         bname = os.path.basename(file)
         subdirs = [name for name in dname[len(srcdir):].split("/") if name]
+        # A name to copy is stored resolved; a relative component in it
+        # would step outside dest before source is even looked at.
+        if bname in (os.curdir, os.pardir) \
+           or os.curdir in subdirs or os.pardir in subdirs:
+            raise ValueError("relative component in %r" % file)
         nofollow = os.O_RDONLY | os.O_DIRECTORY | os.O_NOFOLLOW
 
         # With -H or -T, dest was writable for the programs of earlier
-- 
2.56.1

