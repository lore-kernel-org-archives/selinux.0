Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.160.181
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796933228;
	b=nTJ+FTbO2iiPcQHLrLaGkN6g1184qp/kZRwc4MKFKRCfpwcF3VKZI8jN/fIXbzN0A7OT
	 Strtv3wBAig5xSQaDAq0RIi0A/O7l0EXBh9xVQzYGmiv3JoAk4XyAmYs09qBauSJYlb4+
	 IBRZ5SXkYWi5co/mRUQhfFX1pWRI4f4SAySEVcqnOTNIMa9H9NBhsbiAblppfnzpE+Q/e
	 Km+IIW7t2oSIYGwt5vs1wjV3fRGnvOp8+JLVcryAKN1aFZpw0x8wxnWtt0Mv8mbyGNqS8
	 I/jTJt0+z0CHFGR0rdch5JokcpQY8mpLXOnvEFNUz4EkXVJKoqkkrurjG4uj/YzPfew==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796933228;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=ArSwKawIIgxL+vDuuf1Va5H39jG104Tr7LJ6Sw0iy4k=;
	b=lLygozlPaoQXXqtexpdBi2+u4hdq1mgNt8EfYJ0KUUBUa3YGQkJA0KNHj2eP+yS4Ktpq
	 mtQXrhNjSBoZ/XyoHhlwBlmgiWXa9dF0boK5LRzqet32JNXxlXymbn47dP2glKo8+3Vn0
	 mKnUS0sDLHdiQ/QBRU2jliVXzllbse+0Zrmvgq5kOAcWtmY+j/qYTihsFkzZKIkd9B8o1
	 sNnDlxcka3+4uftWTG6Im0LtbCBbaI2yePnpaugSFcS7q8hEY3xGDP/TNphDxAV6ctnKS
	 FGM/pRICDuHGfoyVQ8oMg9JNGD9dlsUBU4SleutmaVVdaqWW4QjnvaE/oaCajjlY4Hg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=HzZnAhPt;
	arc=none smtp.remote-ip=209.85.160.181
Received: from mail-qt1-f181.google.com (mail-qt1-f181.google.com [209.85.160.181])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EE5D7606A33E
	for <selinux@vger.kernel.org>; Thu, 10 Dec 2026 20:07:06 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EE5D7606A33E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=HzZnAhPt
Received: by mail-qt1-f181.google.com with SMTP id d75a77b69052e-53644b28706so1289691cf.3
        for <selinux@vger.kernel.org>; Thu, 10 Dec 2026 12:07:06 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796933226; x=1797538026; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=ArSwKawIIgxL+vDuuf1Va5H39jG104Tr7LJ6Sw0iy4k=;
        b=HzZnAhPtFXyZrAj1FheoBnnNVGd1Tg0eDrTGK22g7vsFe4ZqFl0wgOd95XD8wwIqBf
         MToQGjxCriXsVk1TmOqstHtfpcaYKtvUBakC7zEfyAip8zdO2FJDI7GULp5mA0032TSB
         h27WDQVgXokbfYQKxjz/bGIaAT6vGlxeHg3cUo7V2gUGl5FIWFs92ql/Sg5P25qAOmwm
         3reI9LlNYbmNfLKv8i7upTMSRiZbgxw13kKojVRc79CYeqV45MXPssUlPICW8CXRY5xF
         iCO0z6oss08hX0oG8Ze0/CqVd+6M7xfYIuxYASnuBRQxLLdn6JSZZW481pVgCA27EMNh
         bwdw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796933226; x=1797538026;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ArSwKawIIgxL+vDuuf1Va5H39jG104Tr7LJ6Sw0iy4k=;
        b=zZ/0m+tcK55Z5/hMpW7Sc9DU0SdBJ2OaRoRc/wfuzqrzKOn7njRsECf/74SfrYAOgc
         o00rS6O0j/7FW2ybuFnBfapzGBWP36H3pCtnKbX3dMX3T9HvE7nRWCQ4/rTT05KX79PV
         WD+Z8hz580vjCZqoZWLBKJE15sgLVn9MKSgu6YNHep7p+MWePj0x0HJfDS3IT80P0m88
         s5+XRiioP91BvPcgYXKWLqd6B1zzOuEZSAx2CwNhrjeHrJbsBRmTMzL/sujLIXPnLIKj
         pEbDCJfdRpiOLGkEjmTN/5hnZqT+vAtMXPyxdS3mTPNfcEnaudfDWnN3sFB//CAymq1W
         3ggQ==
X-Gm-Message-State: APuU4Z/u11hE7+lsBnMFs0bJ8bylM96cm1f53t2Gnxp1WwLoIeHdidTw
	tF9weyRCpDQTLgsTMayHva3jpVoHxm7JHI1NhZdEFS4gWLUJ6m+yCgFz/PnPtsPr
X-Gm-Gg: AZFdTZfnU4OQXHuvsXNl4BY1US285IBAL+Kil4l0d5XgBsyApQodmebpQ7V73ct7Z5z
	bqjQp6+7DtwgirEhb7dY/lO+IVVmz0sBzeKlYPnahsBGz3vZRnV34exRsRRKflLfKyLwyhV+Vnx
	LKY0LF8hBNhEm/26H5j1vivF207ljkeEyLevAY8zHD1btZSiuYhPzJKhYCBT2Mwby10J1XTPGr9
	hYIquCcUUKs2IzbyU9bKpWa+Xpo5rNJ3QpcM2SV3SmlxbT+G6COfXYhEqe75nT/OaDwBiqe6wU4
	D983Z6sNrsE+s5PBW4MQcrUvQK+mrWuuaHPUvWgBwV7NdSg+jorRmq3nfpmJa1M44vTn+I/xFm4
	VeGopyVS/d8vLi5Ic3qAKKFBZYzuZ6wC/8QZZQTz9v/aOiNqZbvgpogc8TFuJSYoZu/fPRHtBdz
	LENP6tqaGN8NcWy+X/loAiLNpQfsU40Ac29XZEQZBueti+CVBmDklRscUMfyJnhEVc7lvMvK2yV
	WgxLEEmJ5oFMJkx+GSTUUOe5QNMh3W4Tmmve0vjFK5pEa6dsyp9H66/O8lWcJ6pB6VLxZZIxDOP
	2V1WwWt0dPxesi/CtZ8dOId9dsq7MMt8XWiLjtBI03chYdl0Gd+yWz1pAUnseOZ5LLbnGc73tJ8
	1bRqn919VhOabYCuaulHFTqH6gvTE+NQ8AyAzf/d55FgmrULSJYmK7utIaQgMtGhE6jegfFtrqQ
	Owy3KZMh1+uCRhHI127D2SIgt95Lbp2pTB2EH9C0SzH7SytA==
X-Received: by 2002:ac8:5f89:0:b0:533:340e:7483 with SMTP id d75a77b69052e-55e98fa6422mr14092231cf.5.1796933225784;
        Thu, 10 Dec 2026 12:07:05 -0800 (PST)
Received: from fedora (ec2-52-70-167-183.compute-1.amazonaws.com. [52.70.167.183])
        by smtp.gmail.com with ESMTPSA id 6a1803df08f44-923e3e8f3fdsm2927626d6.10.2026.12.10.12.07.05
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 12:07:05 -0800 (PST)
From: Stephen Smalley <stephen.smalley.work@gmail.com>
To: selinux@vger.kernel.org
Cc: plautrba@redhat.com,
	omosnacek@gmail.com,
	jason@perfinion.com,
	jwcart2@gmail.com,
	cathy.hu@suse.com,
	Stephen Smalley <stephen.smalley.work@gmail.com>
Subject: [PATCH 1/2] chcat: start chcat -l from the login mapping in effect
Date: Thu, 10 Dec 2026 15:06:49 -0500
Message-ID: <20261210200650.28010-1-stephen.smalley.work@gmail.com>
X-Mailer: git-send-email 2.56.1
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

Start chcat -l from the login mapping in effect (getseuserbyname)
instead of __default__, so %group mappings are not ignored.

Reference: ANT-2026-OUN3AQNP
Signed-off-by: Stephen Smalley <stephen.smalley.work@gmail.com>
---
 python/chcat/chcat | 12 +++++++++---
 1 file changed, 9 insertions(+), 3 deletions(-)

diff --git a/python/chcat/chcat b/python/chcat/chcat
index 27d8e63e7846..d901f0967840 100755
--- a/python/chcat/chcat
+++ b/python/chcat/chcat
@@ -76,7 +76,9 @@ def chcat_user_add(newcat, users):
             user = seusers[u]
         else:
             add_ind = 1
-            user = seusers["__default__"]
+            # No mapping of its own: start from the mapping in effect,
+            # which may be that of a %group rather than __default__.
+            user = selinux.getseuserbyname(u)[1:]
         serange = user[1].split("-")
         cats = []
         top = ["s0"]
@@ -155,7 +157,9 @@ def chcat_user_remove(newcat, users):
             user = seusers[u]
         else:
             add_ind = 1
-            user = seusers["__default__"]
+            # No mapping of its own: start from the mapping in effect,
+            # which may be that of a %group rather than __default__.
+            user = selinux.getseuserbyname(u)[1:]
         serange = user[1].split("-")
         cats = []
         top = ["s0"]
@@ -244,7 +248,9 @@ def chcat_user_replace(newcat, users):
             user = seusers[u]
         else:
             add_ind = 1
-            user = seusers["__default__"]
+            # No mapping of its own: start from the mapping in effect,
+            # which may be that of a %group rather than __default__.
+            user = selinux.getseuserbyname(u)[1:]
         serange = user[1].split("-")
         new_serange = "%s-%s:%s" % (serange[0], newcat[0], ",".join(newcat[1:]))
         if new_serange[-1:] == ":":
-- 
2.56.1

