Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.160.180
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796920784;
	b=KvXXqkqY9MKntfcpzSf3waQFYemhwo5KMk6g1dQJR1TbQAVFi09+fBHnSpG/p1q+j1Th
	 qreezq3c3UB9vt4iS7bs1wS825/b8q7dKm26R455F8uVBZMM56SaVRNXa2wAUWrLdQXt9
	 muOU9EWCNBwWIlzsCmpyjVsDAX4S8pVK8KfB+Edl7sq90ZWwDM1qaP+7O6XZBflMjKgRC
	 vkj6JfzDPgRLqoM5jF23RX7q2W1o4bxZzfuOXlkV4JaACEwIFmwRedBE2c3/nqiRQwzm6
	 rdICqQ61IKnquQeiK60CtY8GjYSHaro4uyhYMNbdd5gTO32ynWT2mljdAKJLPNfwgSg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796920784;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=XYkVlo4sdjhT2oANSrMHGnVnbElZyCQC5wAsB8jL2+w=;
	b=fQCjb3NZVEMx+TtS/N7CluI8XaDGnxpRgTl+ZFRVTl8gKFJPR6BzLbMyX2OZaHwjwZLz
	 QxpIkDI+L23FW+JKpoD+J7uVobowmpZpPOVl3dD/9wmQ/Yo1tLMulWvYvuY3xwmB3KAwM
	 zAH+Kl9oQQ9yU3oFnL5JB44EgStaZIXNNnmVVI97Dlla+icDp6adEZDDFwdQ4ngadrd0u
	 P4mGxNy34ywIyfY2z+71aaT6gLYRzidgBryoZBVILIb7cubF1M77B82Z30kYYZ+ywXVbF
	 6TWA1pmk6DNTm598VlypgiAACZMMq191QYTV9hKkbTcaLBB/JOII7UMpDDIJnmgSyfw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=FIKy4Tch;
	arc=none smtp.remote-ip=209.85.160.180
Received: from mail-qt1-f180.google.com (mail-qt1-f180.google.com [209.85.160.180])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 84D77606A338
	for <selinux@vger.kernel.org>; Thu, 10 Dec 2026 16:39:44 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 84D77606A338
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=FIKy4Tch
Received: by mail-qt1-f180.google.com with SMTP id d75a77b69052e-5430f70c827so22884191cf.2
        for <selinux@vger.kernel.org>; Thu, 10 Dec 2026 08:39:44 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796920783; x=1797525583; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=XYkVlo4sdjhT2oANSrMHGnVnbElZyCQC5wAsB8jL2+w=;
        b=FIKy4TchgW5M9Vi3nrwlZuwqF6AWCjcZaGgbCVBlbSDWjSfHdffPllo3t6DZ766iHl
         /Ngrlf7kXBG3XUl+AYyvxAgX55NKbQtmMEvL/9NGmCsdfpKMBKYj0dzzAOTLbdQIMIdb
         kYJkHl9XRbBO4SLqM+6EipGPOMLo2qSZ2Y3Jtx0gi5WDEsgHTjcq2s1/9uGgEqsKmq5K
         yZVGWjoyeb6rBXwcQ8vejvCY8/NW44p4roDqTenPX7booVNfUutSlUGHTxRkIlbKyiVz
         5ERDhHHrSiRQukuSwFeOBgXyl/9ANiv3p4baEUtU94zQ8vEw1MBrmdd30azBiMYrUmKt
         1VTw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796920783; x=1797525583;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=XYkVlo4sdjhT2oANSrMHGnVnbElZyCQC5wAsB8jL2+w=;
        b=zEjdTqSxB4m3EIyzA+8QMglDeo+xlGKGSUWHUm2CSYm4TL+yUi5ahuewhJVDUcEP6G
         yNV7tBOoHM80/Nchsp3vjeSYxb2gE14ViyRdt2EocBBGUubNjcG8kGI3UqPX6qXaWNjm
         yc6a7IGHbte4iarVP1ZYIrNlz8qLo1DjxYWWEyGEPBSQCjB+cSVQLpg9Jl+9qoZmEOQI
         KGikTUWw2rePb6Foz+rtpunt6JZjCgi1etRH+Yzdsbm2h3LvM9RJ3nOnbDrCK1+qj6QQ
         uEiYeUvHtS/PjFqrDMRvXS7ADbSK9wDReQn3dvyhigSr+o/LAyns3jTirwxhwlTwx6xm
         vtdg==
X-Gm-Message-State: APuU4Z+o7l8HGzZ8y4Qx8Qw8CO8f0ZIkAgRmmWtFYmrPo9kZQhXc79Fw
	uKTAfnaBPsiy707qmWxF/Vb0WBYkfdRAVgU4bXW+78RhlV0e9PttcHDV2iGdEWk0
X-Gm-Gg: AZFdTZdfnbRHZCgDFxIIz+F+wWZ5cVp3FVUs253+Ag1r86AkQtRVI8Jgkfv5k5ozTd9
	NAfD0RD5mwRnnmjan2g34KrZ92Ynn0Kzd+vZt/XvSukdagz5xt3oSMuLHlFCpn+GmUCMGs1GTCi
	27oSWivj2jpp0M8b2Q6AYBk2dLahH/hw9GlBKpC2BibpWAVZALRlnZjsmUNFJe4ZymRYwfxDnCZ
	VrP6KakisrM/Kf5uedvtdBFTPG8CrsxSPmPrOF/aodxcHotJsCY7ESuDjjVCrve7CvVzM1ceZjO
	+zOPsKhMIqjTNOku7NR/wwIdCOJXRvFjjE4Es9nxAJhaqf+d6YYxPUn/05Pthp820BFVGkTSeSD
	fFGWhvuM7BMG44r3x87wM11iH9MBIyoCO3ff+IlJr0Oi1LkayhQfMnCpOLG7pG5Vt7AvoIfkoAv
	1b0DtmIzWAbvyom9ieEH1+NZQ+0d6IDG+j7WS7jPQTZX2T6KQl31eTPD8d99XCAvZ6C+iUpV1nG
	cNF9XjUD3J/ggCKBkukfEGmkWR0TJVTmPygBHIV4imirhTYHUHCMnVHcKE6UrTmaEU8RerRRUqz
	/5In9L9ioP5h6eLUUFT/LQDxlEAmjuGdNnMDqXkWe0uOUgVQl02ODKYEV3pw9d+zjThIkanK7/W
	wV5OyzAdN6Uaw8s77cknnWJjpY5DeKaQPJOv5fRIaS/sDokywzbdwDb9ooy43+8VUaX8CPaHEc7
	cO5Fb9gi5tU9iTsfeDJwvskd6RUytNd7KjfZTf2ODvYxYEvg==
X-Received: by 2002:a05:622a:1922:b0:535:2047:6363 with SMTP id d75a77b69052e-55e990a4412mr3050521cf.6.1796920778835;
        Thu, 10 Dec 2026 08:39:38 -0800 (PST)
Received: from fedora (ec2-52-70-167-183.compute-1.amazonaws.com. [52.70.167.183])
        by smtp.gmail.com with ESMTPSA id 6a1803df08f44-923c318a79dsm45013926d6.39.2026.12.10.08.39.38
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 08:39:38 -0800 (PST)
From: Stephen Smalley <stephen.smalley.work@gmail.com>
To: selinux@vger.kernel.org
Cc: Stephen Smalley <stephen.smalley.work@gmail.com>
Subject: [RFC PATCH 04/35] sandbox: build a minimal environment in Sandbox.__execute for the default mode, as seunshare does, instead of passing on the caller's
Date: Thu, 10 Dec 2026 11:38:48 -0500
Message-ID: <20261210163920.26034-4-stephen.smalley.work@gmail.com>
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

Reference: ANT-2026-7UNPILE6
---
 sandbox/sandbox | 14 +++++++++++++-
 1 file changed, 13 insertions(+), 1 deletion(-)

diff --git a/sandbox/sandbox b/sandbox/sandbox
index 680c3dc8fe73..e89967ab0627 100644
--- a/sandbox/sandbox
+++ b/sandbox/sandbox
@@ -611,13 +611,25 @@ sandbox [-h] [-l level ] [-[X|M] [-H homedir] [-T tempdir]] [-I includefile ] [-
                     cmds += ["--"] + self.__paths
                 return subprocess.Popen(cmds).wait()
 
+            # Without seunshare there is nothing else to keep the caller's
+            # environment away from the sandboxed command; construct a new
+            # one here, the way seunshare does.
+            pw = pwd.getpwuid(os.getuid())
+            env = {"HOME": pw.pw_dir,
+                   "SHELL": pw.pw_shell,
+                   "USER": pw.pw_name,
+                   "LOGNAME": pw.pw_name,
+                   "PATH": "/usr/bin:/bin"}
+            if "LANG" in os.environ:
+                env["LANG"] = os.environ["LANG"]
+
             pid = os.fork()
             if pid == 0:
                 rc = os.setsid()
                 if rc:
                     return rc
                 selinux.setexeccon(self.__execcon)
-                os.execv(self.__cmds[0], self.__cmds)
+                os.execve(self.__cmds[0], self.__cmds, env)
             rc = os.waitpid(pid, 0)
             return os.WEXITSTATUS(rc[1])
 
-- 
2.56.1

