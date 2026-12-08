Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.222.171
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796758352;
	b=B3v9hxPySnXdXFbRS/sAG3pLEWPOoSkuoSiglIqgyR63kV5tA/Yme3W6cHfnNcvZ0WXP
	 VG+NlMgXYZUpmkjnKQCxd2Php3LCORq/gZ1tCn7hACcwmfCA521PY9P1c93MejWxeoENn
	 zEffEK7xtuxmmK04hu5SLZqzoJj7/snXfwXIAL4w/qXSxSHldLff8SPTxW9kPnsmNoTDq
	 FC1NPtVy+d/mVC/vaH8SLBPoi/gTsbctCWW00yiXzzp7CPLcNdDeKeWMQgVsaLcmdQ2lC
	 V94aCVIBHqU1EQ6VEMss07OeojtD2CcuZ1Xc0IQE83hYx/AQ9VM5xwRx9qwMh7mib+Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796758352;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=I8WwMY6oDyPQvIZweLNFIhwQ6Rt3BpdyjR5PMmVcUtQ=;
	b=qBFHVBZ5AEBTfsML21PiOGIQqqujextv5xre25uum85evoI/yHXOAo/igfY2AQGa1W7a
	 sTGX2C/swOqUfDztjm+t1nrxjkej4b+7qWF0RkuCUpNNvBRPXO3gXOaAz4RgWc1q1/q9Z
	 oBMtWg3kcWzKTOKfhzTvSJvJLc24vYBYSdwNXSXY1Kc9wOFkcjwHtrJ5bCSbaGXTmBzxB
	 J5NsDu9AgKsDNqhZCvOoSywTBG+ZJBS/z0GvEVCtUlZwv+QSDGPlC/gpfx4Z2wGRg+TP2
	 RuL3+hdLM74BEHOaMWzK9qScZJbP6BH+mvDUfml99EZEg3/ZWY085qEEiiuBw6ei0nw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=cDnWXvfO;
	arc=none smtp.remote-ip=209.85.222.171
Received: from mail-qk1-f171.google.com (mail-qk1-f171.google.com [209.85.222.171])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2F032606A33B
	for <selinux@vger.kernel.org>; Tue,  8 Dec 2026 19:32:32 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2F032606A33B
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=cDnWXvfO
Received: by mail-qk1-f171.google.com with SMTP id af79cd13be357-94a7badcc59so20932685a.2
        for <selinux@vger.kernel.org>; Tue, 08 Dec 2026 11:32:31 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796758351; x=1797363151; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=I8WwMY6oDyPQvIZweLNFIhwQ6Rt3BpdyjR5PMmVcUtQ=;
        b=cDnWXvfOdx1jQvjIOzo3aFF7gg4L+sSfukjnOWwxY61k+EOqujIfptSy6TavjIB2+z
         /0EdsKDgxTlTeWDUgME6qLeI1QyGIUNf4NeqBUJu5Ki5sJpS40HP6JQpblpjK39JAyvD
         xXZfzCp3ePeXQEi1mp1Oxerlcod7gZu1CMsaVQ9eNFf+hWGSFGq/bfRAXHy+13Y+BnSh
         +wsjBlBP82XRNbtGP5Xn3PTeplyn0yh+Hxt8aq60h5goV97xU5LifS/jF1R/dvHJTNeq
         ojVzBxVjlR9eF/GHej3HdEj17lBn/2LnUitqPqhmaxPJYtTe0K7oQUrVm3DZUP9qYOWR
         BA+A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796758351; x=1797363151;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=I8WwMY6oDyPQvIZweLNFIhwQ6Rt3BpdyjR5PMmVcUtQ=;
        b=1eJrjFb8lplrrrQD2JKu8ofqBaYPz5trLAv4h9PwPJSHvEuficgWalQdxmSCHIwoKI
         Ud+NLJyXXSjXiFghvG64CLFxRdeM9Ecrz2EETH2RtxW8RqreGOupFQrn8ziAArz0wYK5
         KaV/aluvJCf+wi5Qxb6+3f0kQ9TinAgZekqwty60kqel9dxGmhd3YRcV7AuIyRrMahxS
         EdIoZm5fUro7Jbx+eOOShHc+0yY8rsYyGxXBnRP7Qdmf0N3SwIZ5hARj+T39Wnb+LUdh
         DEdTTeJnBKuWPbw+pJZ2kOnSIPzhfZOn7lngHd+TAGiYuFjoJtoBwQIkp+r9qTQNR+Bk
         RCww==
X-Gm-Message-State: APuU4Z+ymqD0c2y2DxR/P63UqOv1NBDM/nYYs1Ykll+szeIAoYWOe6Bp
	CShbQ58baER+JwRTeBMXLU6VfA7pcwepNsQkA/a7uoW+Piqbsbq3fE3L+9IPkMVw
X-Gm-Gg: AZFdTZd+ZUtA25+rSeEnHBTauYKUtoFda4B5Y63PcU4K4B1wYllX6n+GLerKuilDEh4
	eUwGuIzypCdlW4+6PNzQBus43DJpQ4BZDFDJkgPJ8FJu9ZDI5bxG8tg3yGxlTAos11zwF69vAfG
	3aFpRV9XaSzZfPSnYl2uqVzumOKSq+n61MFGlOLYicd1xaDnBSpmZVDn/6yLFgFI0eXtzf3KVsD
	R0zuEYtkdDyD3SoaSbwKBQ29id/jrLE7A0Ai0PfY0kxivXbYi0ybBSxaqR9llvzRKbkL0+o7L5z
	upmRWtrGLORc3bi51Zv6oKtACQrdRONs1G3fQ4kbUlmqv4FkhyuQM/dWPAwjSzxM3fl/gaM+3g/
	sfv3zRcphJS0LIoPKs3o8ZFh5J7pOXVAZJ7msnA4h8xiQMTnEXZXCorSw/LxJdMkQY7x/jQ7vSU
	8tsNpI627h5vYLSiyilCO5/PPjs+NF6iEi4IPboVgHWu2lsKVCb7IikTA6rWWu7PgBMShLKa6XJ
	VT9cGi1XHQj/pzB7HalJgrtUn7jNdv4qrdr9BIYj+uNGpyed+efw6+c1cD899qpa5T8NB1rHYxr
	00TB9THJbpOo51e6ov181FDiG5JlWsL7Z3y33rF1AVi/WqgK2yNr88rDPaf+sujKNVZucp/E6tb
	GO3lfa9iVFLpAUXMLESxTlwi1TxdQAis9eVRzzHvodeB+7DAO0BBYbPtfQtpeWBLU1VllIOEpff
	AOcubzfkBiy+IbESGk6IrW54OZF/2a/+1pbYgP8zYlLmP/sA==
X-Received: by 2002:a05:620a:4483:b0:94a:8bf:19b7 with SMTP id af79cd13be357-94ac2e4a43emr108403785a.18.1796758350953;
        Tue, 08 Dec 2026 11:32:30 -0800 (PST)
Received: from fedora (ec2-52-70-167-183.compute-1.amazonaws.com. [52.70.167.183])
        by smtp.gmail.com with ESMTPSA id af79cd13be357-94ac442bb74sm856385a.23.2026.12.08.11.32.30
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 08 Dec 2026 11:32:30 -0800 (PST)
From: Stephen Smalley <stephen.smalley.work@gmail.com>
To: selinux@vger.kernel.org
Cc: plautrba@redhat.com,
	omosnacek@gmail.com,
	jason@perfinion.com,
	jwcart2@gmail.com,
	cahu@suse.de,
	Stephen Smalley <stephen.smalley.work@gmail.com>
Subject: [PATCH] dbus: reopen the file contexts for every restorecon request in selinux_server.py so labels follow the installed policy
Date: Tue,  8 Dec 2026 14:32:17 -0500
Message-ID: <20261208193217.31338-1-stephen.smalley.work@gmail.com>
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

Reference: ANT-2026-DRZP5PSA
Signed-off-by: Stephen Smalley <stephen.smalley.work@gmail.com>
---
 dbus/selinux_server.py | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/dbus/selinux_server.py b/dbus/selinux_server.py
index 3da2ef30..4bb60ff6 100644
--- a/dbus/selinux_server.py
+++ b/dbus/selinux_server.py
@@ -74,6 +74,13 @@ class selinux_server(dbus.service.Object):
     def restorecon(self, path, sender):
         if not self.is_authorized(sender, "org.selinux.restorecon"):
             raise dbus.exceptions.DBusException("Not authorized")
+        # libselinux opens the file contexts once per process, but this
+        # service outlives policy updates: reopen them for every request so
+        # that the label applied is the one the installed policy specifies.
+        handle = selinux.selinux_restorecon_default_handle()
+        if handle is None:
+            raise OSError("Failed to open the SELinux file contexts")
+        selinux.selinux_restorecon_set_sehandle(handle)
         selinux.restorecon(str(path), recursive=1)
 
     #
-- 
2.56.1

