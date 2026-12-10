Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.219.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796920800;
	b=Ac2e4BRqXN2M3OplYfuvm0XlKQpXqDITeGsTC8pwsPIakGLIE0S5R0Qe0mDGKKHpNQbH
	 vF+YHSDYbWJpScNUgU6136BZFcQ+jZc1gBB0XAzEHUUj4kZEslbAOJsnUrFK6rNPQXJqS
	 qcVz2dXBzDFJ/uPoBleX4tUeH+P5ato9V4Q1jXknpd88CSG+3SMl9bGskmNfyTruKsBpG
	 kLH1eMwNYyJx7Ff49UEl7xaaA8Np86LHhm45gNHN3BYlsnr3v6aCEiieoZoKoda/whYTO
	 7Vwj1wtj/Bu71vKta7dIui5VkTFa6cGuo9ZqEUluS2QJa/TBsCBC/3tnTi13ZmHqRdg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796920800;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=YG6PTUMHG10sF/4eVezd1vb2p9vMzfMFlSxjGYdgMNs=;
	b=enlWL712iVDVuoYTq3BjRlEWasjdirYyw19YJVLNWU73vFcUA4YLY14oBhsfhGZGhaxT
	 ugynVFZPPWIyagFK8ajedQRzOxGLZqgCPgVStG3S/TAieTfnMUY/a9XVDDX2DCs+2gsT8
	 vtX4gpS8pdvJeEx+Lu98bdIjDYj7scZiL3yWgUqC85KX+JLb5YtqitKmrYRCX7WPd1yiS
	 oSwqETR39jvrEy5i34ACZy4U/Qo3C1VTyGuSvhVUR6UVu209qLJwIzfsovVHPuBm11hLG
	 I3U3GKFuuxTLIjL59fHCnEBel8wBhgBZMYCkNwcT3mRke1woYV5f+a13sIRuvkywY+Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=WSzhYTaH;
	arc=none smtp.remote-ip=209.85.219.54
Received: from mail-qv1-f54.google.com (mail-qv1-f54.google.com [209.85.219.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2E340606A327
	for <selinux@vger.kernel.org>; Thu, 10 Dec 2026 16:40:00 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2E340606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=WSzhYTaH
Received: by mail-qv1-f54.google.com with SMTP id 6a1803df08f44-921df8ee95bso7972776d6.3
        for <selinux@vger.kernel.org>; Thu, 10 Dec 2026 08:40:00 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796920799; x=1797525599; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=YG6PTUMHG10sF/4eVezd1vb2p9vMzfMFlSxjGYdgMNs=;
        b=WSzhYTaHKivbwMPzvrF2EFqiAtNs/4FxFM0cd61N2CtIREqpEKJsNagGbDyo4BUKxW
         TCTCUWS++N1BspX3puN44f9dTO0VeLK0h4uF50Jh3pq5IcELY0/IlRCs4RlFfRZffwKr
         gBYWilRbmsXDrLwoVRlV0djLGKkmOdGyH9yXqF8wlIYAha4pYV1npE4koXYj7EgFgwbK
         0hmPPGoz7cNUMn/eweWulrA997VUxEzlWljz/FKESjzEHkGMbAzPyzv8uv0ALNksh8Nn
         D76Bu69ywEFcLOg3omtvtmYhuQQD14P6P/jCPAA0sKl2fT+gi90AcMthjesh331Xmi2B
         O2zg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796920799; x=1797525599;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=YG6PTUMHG10sF/4eVezd1vb2p9vMzfMFlSxjGYdgMNs=;
        b=Ez6O8iNwK1YAdOmMrVED+dMyvYbVHM7UOc0u2+Jjyx9YFIbomrbWpQ7S9J/JrPcXc5
         M94uPTjCMv+GKDY2LJSKfK3xG5Akm9gOWSChYfifV6aC5jzz9EBaCqMuiPNCZFzbbTWO
         VOmAeuJ/Wzw/z4LmVPyhRZ1JsBOODOHq2RBHcvJhWMOwqkIbNfNyVvv2JNnHK2xPNEfp
         s7yoR5gJiW3zydu2sTzVQGuXw3iBDByVAbxC6NigZE3eBEgx88dRECeD5LwrnvpR06iv
         vl29UhN6G2/tzqa8XaqZFZfRZ4WFPUSkUPEzrh6MGMlBROsB7qNXaP3MAXiZlzb2adsI
         sY8Q==
X-Gm-Message-State: AB4q+uEPGRUvqfrrhDRUNN14di7YC3OL2mZiG4IEkmCw3LsSNBPIsF5A
	uOP5EO82LMR85Lv/WenWlkJNtSY56leCNeAJMkQ0SIoszzKpGEC3nI8+hOptb1wp
X-Gm-Gg: AZFdTZd6C1CpSTx2MBY9Rxm7hY7+HMi1iWG+dXPbn0z8ZEL6Rq03/0JHwUbQZR+zn4x
	OwsairYnGpl2bNjh820oW1WbZrEtB5i+VlkgYTZLzVWbRxNElpiQdXZoc010dlz1ntp99VVXYue
	AK3WY1k+pwFU9iSWT/YmYH7Nx6zFpAJ8mu2cCXZKUaaBFSUlvV8Yd5Cwju6v6w8Fw99IJDTx7UP
	24/WrAJRlWrytGypJHkGYoE5j0tUvq44j7HG5ICliejF/P6hB2ZWpJdz9kib04VkMZ/Arq4sN+v
	DYmJqAScSMM7oaEi0F8a1LUiYcgLABIQxXE4cR/fmi/xY9BbLMsgwC3Hlt92YlfW89N83szDjj7
	ujCSxBc+nLu1FYzmH8gXS8Cy9BJRFayZ8PjNccg2DV5mhmLwIJirZ50/c87N0JyWcl60U7Fsz+j
	sHM7ktkAd+Xnh34avCrrYpqNjctAsNj/zWac7jwNGtkKFlVQh1aOBXbQRil9hV6oxmOaxnGMZZE
	BqBSs0xvo/7IJx53cTcWdWgRlFJGdHuys73k5VbEg7kx59iLH2TwxlHxg33Gw9CtdF9XNrwSz/r
	OvrIBykZphqkCzjgtnArJXx9P6nvZ10HKP+ld6oVcV9mVc+AmUCiAOnRoE1pNnMv0kqv6FSsmUz
	0Orp/Ix8HygodbDKHT72VEM0TLS8mwHZTWAM+m2986NdMA+T+T5dUzs830wdLyhKPmL0UrRpDCb
	KihiGhBlg+LR8OOBaCnob1r1o5OgC/MGO2wsZ+yvIkj+1I
X-Received: by 2002:a05:6214:310d:b0:920:fc19:1215 with SMTP id 6a1803df08f44-923c36e5226mr103915736d6.15.1796920793864;
        Thu, 10 Dec 2026 08:39:53 -0800 (PST)
Received: from fedora (ec2-52-70-167-183.compute-1.amazonaws.com. [52.70.167.183])
        by smtp.gmail.com with ESMTPSA id 6a1803df08f44-923c318a79dsm45013926d6.39.2026.12.10.08.39.53
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 08:39:53 -0800 (PST)
From: Stephen Smalley <stephen.smalley.work@gmail.com>
To: selinux@vger.kernel.org
Cc: Stephen Smalley <stephen.smalley.work@gmail.com>
Subject: [RFC PATCH 34/35] libsemanage: validate writable module metadata before extraction
Date: Thu, 10 Dec 2026 11:39:18 -0500
Message-ID: <20261210163920.26034-34-stephen.smalley.work@gmail.com>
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
index 7b892eb0d119..80267856a4d3 100644
--- a/libsemanage/src/direct_api.c
+++ b/libsemanage/src/direct_api.c
@@ -2115,6 +2115,12 @@ static int semanage_direct_extract(semanage_handle_t *sh,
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

