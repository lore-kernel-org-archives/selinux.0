Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.219.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796920784;
	b=iL3/9r5hxnxfMudF6bf9BwC5M/DoAvcGH6jS4rsbspx50C0Hffpr3rM00h3hONiQYGbk
	 +D0m4IquoRuJ2Gr5xcNSmMneJmta6CPuOVZBOcXn7Z2zWHJj2Fnn9m0a09Ce66s15eVFS
	 upnzBAY/MVUYYfYTbMo+BJEVAwC59IIUYIoxhDD2+yQ/ODlQAZiUhM01ibbmf/I/Pn5fL
	 YrwJORbMYSMt+Lo09CmEsenICvNeKOwkFc46sLPZMMPNuNOXEjJkHOHa82FtZMA62lqzQ
	 92o3rVnokM3tIZkRvCYU4u09lWZz8Et1a2HnemXwvRdXcLfuhfo+jz5mAX2+en439sg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796920784;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=0QXLPr+xkc4ShdlhIOG8kjHKk80l5XBYnFVXdHukIbM=;
	b=sIb0De22nMzMmcRx5cjL74LW6VwusfJGRgrD06vpBwxJW3o6A/ph3KpkHrZwF7TYMNHK
	 jZiJKJC5pmfMY7dcd/sZn/Z8UA6zcPxG/55r9mJzrTV79KBcnUh+VxW8JNfl6PMQgIK44
	 19x8TAOLn3x1270Vlgj4QuUvWad/kuO5vnN3tfwkocDt9/rdw+PR8CreJxM0+Jasi0b+d
	 e32OfpbHDEbDmIx2UT/P8a0TznPV29CVgv63tapFiaYMhif8/BJKx+M2MhZIJzEVogPN8
	 AtvJRUZDaRAWkqKlj4WtPkQR83AyLll0lnp6wLaLt/dBBPeh8Oh8yVhKm3gO9OBahQA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ScWAKe1D;
	arc=none smtp.remote-ip=209.85.219.44
Received: from mail-qv1-f44.google.com (mail-qv1-f44.google.com [209.85.219.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6A053606A32F
	for <selinux@vger.kernel.org>; Thu, 10 Dec 2026 16:39:44 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6A053606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ScWAKe1D
Received: by mail-qv1-f44.google.com with SMTP id 6a1803df08f44-921365696d9so232926d6.1
        for <selinux@vger.kernel.org>; Thu, 10 Dec 2026 08:39:44 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796920783; x=1797525583; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=0QXLPr+xkc4ShdlhIOG8kjHKk80l5XBYnFVXdHukIbM=;
        b=ScWAKe1D2c17Hu6Hrz7vOkO1kmfabCgrommh6HJqXBLOrP2tABKJoG9PE5CSlC5sfx
         LHKUsf1KF91379p6b/m7Bb9Hhto0C4lx/nUCBgcEPyX/0N94liHX99tl/rawv9KkEU49
         gZCLfEkZPrpJ0v1T/TNA0MY9eqkBKWUX63PF0CtAzFdMbBhPlquOAIxM2ZXcTPHBjzkN
         IpPeod/v+v6gKADK1JkXhWhZ3aQFtLOXumZHLnz2OlXBLsSzb1uYaPgtchypLbLOx84V
         Ffqws1VJSSQbzGQ/B1Ian8Qdk+yJCLulOkQBS+dWdtujK0StEVSFhJKaUD6TgyNodz0C
         06HQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796920783; x=1797525583;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=0QXLPr+xkc4ShdlhIOG8kjHKk80l5XBYnFVXdHukIbM=;
        b=BIaMmMLabO8ONLSyiuY9jEw38FG5RexMIyY228+4/4TC/b/gRAjv/didjWzgv0jmrK
         DdR14ooJ5dlPNZWpA53j5f/Mrq4mHvHTrmT7mCw4p8vvk48LUXb56FQreFlNvYFHDU+Q
         DSvxq7m7NJXDGTCz+QyFktqr6853B5bMsnYScGP0osLhfUgTPArmGHijmR7NTO+rQM1k
         AhKZQDweHiRfGPixc4w7lzQo4OHXVJ/Og9q42kq/NNv16PS0VPeDwKR8pPB6KlSWrbV3
         wF4Zzyyd04aD4n56UQhrI0ubZ4kiQzTjxMt5LhnHoKTEBpYP2mQfSlnyX33Udicb2X5W
         1cSQ==
X-Gm-Message-State: AB4q+uG30PXO+dzJVKmO+xtTLrCmFISZcCpvulkrq9jBTyDYz7XOUOme
	u+j1Hd/DD+I+VHrsQsWjwALOT4EjjgZ4xM53a6vtosCpT79DV5MfgOL/Pq3HH8Cv
X-Gm-Gg: AZFdTZeLvR64wJvh0yUsuf1tYY14+9iRhxueXhN92pIVtVOXDCWS6SWZbJUHDF6xsrN
	fni5QJSFcHivUBt19xJz6s4/bY6HqVLjzcGkzFz0wAMLpYGBQgtAiTwULEO5GRB2uX0hYvVmfDJ
	gAfzEZNFA0QGbJX4I+XEH6LXY6XFD/FzpZHAaWo8IBUpctJ2XkyllpAfMe5uxtmr+VEKVaxWPS1
	QNEYWClWPjq/mLXYSBXA6lBTKMjAVApHK2IOw1xDfEoLrdIYgYNnLtrsNWettRwUxLs9qKi1VK4
	r2VxJo1W2FEV1boYGJ/Xm+P6WnywLKoXR1sql8sElaILwc7wgOkBRxZJLZmaE3gnOdCmoMxUTmm
	0FG7nQclp2XCCi4a9I2XYJXM/eD0DBIfjmVjDgJDKRu89yEbESC3jsuTvewBj95D3QQF1j+5y+5
	Ab7tnkJNcfvh6/gvMFhmMfDcpQ6aAmIN5l3So7koDzgNNRfYne/7uD3Oo0+DSKJWELuAfyk4CUx
	WHEvdJktklJAKKipTILFqw7gyiwOa+xTeb91yORqNNrU859CnZ4HQb83pXmFBaT9QgPg2pTrNEg
	MLm8LjTlJDq/rOlckJkMq9yFj+QfVx/X2dgwyi/TMGvj4zG4sQsUNYXMlhbllo4nxql4TAdD5z3
	VfpvU9+lXdCQ12brFXFmF75/jaxQA7nL7Is9CHuJogznElRNqDHOP7wgfTq7HIEbtr5zTrUSnls
	O+qYIKRp8XT5SYtlcY+RAUqupDujMQaHB+v5mClIzX3YwQ
X-Received: by 2002:a05:6214:29ee:b0:921:b8ca:a064 with SMTP id 6a1803df08f44-923c370abcbmr84886326d6.47.1796920782618;
        Thu, 10 Dec 2026 08:39:42 -0800 (PST)
Received: from fedora (ec2-52-70-167-183.compute-1.amazonaws.com. [52.70.167.183])
        by smtp.gmail.com with ESMTPSA id 6a1803df08f44-923c318a79dsm45013926d6.39.2026.12.10.08.39.42
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 08:39:42 -0800 (PST)
From: Stephen Smalley <stephen.smalley.work@gmail.com>
To: selinux@vger.kernel.org
Cc: Stephen Smalley <stephen.smalley.work@gmail.com>
Subject: [RFC PATCH 12/35] libselinux: bound the supplemental AVC text in the log format
Date: Thu, 10 Dec 2026 11:38:56 -0500
Message-ID: <20261210163920.26034-12-stephen.smalley.work@gmail.com>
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

Limit the formatted prefix to the size of the audit buffer. Keep the
decision fields outside that limit.

Reference: ANT-2026-DE4NVEP7
---
 libselinux/src/avc.c | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/libselinux/src/avc.c b/libselinux/src/avc.c
index 0d5e317b67e5..546ea3e01e04 100644
--- a/libselinux/src/avc.c
+++ b/libselinux/src/avc.c
@@ -741,8 +741,8 @@ void avc_audit(security_id_t ssid, security_id_t tsid, security_class_t tclass,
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

