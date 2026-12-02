Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.222.178
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796217979;
	b=wFoLedqKEBFCngmxU49zK5+vcUFFQQ32HAdkPjg0ym8hoqoyiSYdRMKjlqqm3iLbDtXu
	 cFG3+I333nOLpRZdAa5CKjq5fdlOAL8JUheH2tkAczl0UJ5oP343OT+EOIvepnfMcMcEZ
	 NyG9YNBmI3B0e656ObDc2bXIW+5VV+5a171DvoFN9aQgPcslkdp5NN4dyKBbkYr9B/Yvw
	 tnlsKi4Wk9g8bted7VC0udIpZKeN3zaQTSIwDXLTbFPnfegkCb+1VikVgE+7TINAziWzh
	 RdhJ60GP+/Qk4ROV7G31Zb8iTaH1QPuCkGlLJW35FBb3CesgrEykZN8MuKJcyPNwlLA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796217979;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=HLrT2b/3jBdcPr+QRDSh51ZIqJIAmlsaduL5sBXVCEk=;
	b=T5YW79m52VTgn3hp7aaxztBJ0+uGHwlc6vnV8nY5isFDPN8lgZV3WOc9lf9LKwilS+aI
	 zS1OJVw+qZ9oIK4XXOrVR2je/TnQKAz0WQpTK98MMowga6KaHfWVanlyKREGlemz+crf7
	 FpqUH3PftyxfqM2f4mLgTA6OYDevj2l2BFNz0yHqczqOE3ifOpR+BDraLdIWNeF/8Gzq3
	 e3xvD3ngrFgCQlf1tOJ6nwaGQGQ6Lbp4faD9xmglK9KvmsNATSaJs0CF3jBovBKzkSvv+
	 YNMsdDHPJMVjycCqhN+YS6E+DEbG3ydHLMLWvhBQ8IrZhmMPj6w2aps8yKUL1yn+eJA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=XUp9VAre;
	arc=none smtp.remote-ip=209.85.222.178
Received: from mail-qk1-f178.google.com (mail-qk1-f178.google.com [209.85.222.178])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5427E606A323
	for <selinux@vger.kernel.org>; Wed,  2 Dec 2026 13:26:19 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5427E606A323
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=XUp9VAre
Received: by mail-qk1-f178.google.com with SMTP id af79cd13be357-93f269e335eso1479886085a.3
        for <selinux@vger.kernel.org>; Wed, 02 Dec 2026 05:26:19 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796217978; x=1796822778; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=HLrT2b/3jBdcPr+QRDSh51ZIqJIAmlsaduL5sBXVCEk=;
        b=XUp9VAreWfHyFZ2vABHQpaXywf3fKBNposCgnHH5HTEFRGCUmd6M6g6QdG4kRb6csE
         5HJsmUc8hI9AbwIuUhGz776pN0FKXurgSAoO4YxyC5rmctgh+Bg4DnDT2RtZ04mUIoMf
         hd++HDS0R/QnwoJ0PBiHa0zWWw8v8RMKbFiNfJrAlw0bIwQRb9nOWvgzhCj3qnfyIdVo
         a0HIQ5nqhxzTxpyJ9ACu46mpQDjchv4J5gB6Yohm4qMuixhhCDNMRkmagaZUxRMi0Xgq
         I5oJ1fwe7AjSMcdr6ui1k3E6HkhFukaURlLUVtdiklwxPZmMx7UDo4mb6V/s1eUPE0zL
         /V/Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796217978; x=1796822778;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=HLrT2b/3jBdcPr+QRDSh51ZIqJIAmlsaduL5sBXVCEk=;
        b=Vw70nopBWNYG65Y3UkYDPPz0dQibdnb/8BSl85XESdMI+r8a9hupQumBdCshjigtYh
         lZwyIvY38zU5LFnlsiPtQ5SyJPQblRh5II0WUTVkLG1PEAFkTyROs6xQoRwWWrZIE5nx
         rnI3UxEOWDH2IaQ9//xNVsenCkRJphYWqJYWLOm/qZsr5YRwqig/2TJk0j4pC4v36bml
         EHmcrVS1GGfqRjdPHBZnbhm0Q1rOwwcw3l5RRTXJEKrwaeHGzmoNDvJChi6G5QSh3Ajw
         i1w1VZJ3AHpLZb86R70O7JbqPjELURUOlCXp0dks1eYpqmkGEKsZmNfvtQQv0/5Pp/In
         yZSQ==
X-Gm-Message-State: APuU4Z9PQCm9yK8Ic2MPKw56CG4N27k4bkHdiTEYkaeOeevNGHRhPQWZ
	2Hz91UWK9z/f76DzDGERfNGTfW6JSiu9fzTtAjb1Pb9H3drBwbOTAVMA8kKj5COO
X-Gm-Gg: AZFdTZen1QTlXnFN0nBWjF9jDbOaCn/QV5N2fHiMXJMpAOcsNFqWQjS30dHcca5k7OM
	OruN0PXB+eVpS4Yt2VWrjxtsFwKwdhr7zUy5g/IG4SIFHnTdHH0E91WgMYp8++T9GBYeHgKMLoT
	iXnRu46DAP12bijS8a5m+oB9ZdtphhkdlRX53CAIX+Yr6hVZfLoqC7/3aNBFAHGkgy6ZQwkEFwr
	avF3sjY7T2AzapGFAWtASln5ZtE7LVaDF6ipH6yQgnItuoqWUyQOpuk82pgQVVIjln0q5lfmEhM
	jK7ApJKp7krDeQAHC7s7oJ7qnW6RinigEoXDGebq/HYHeE4yS/zZziWNr9mC46pF9vxiEM9TOIA
	B/3+Gf+JIdQIarjS7k5MlL6dq37Id/ZTY1IUKqQebp/ZyVOBe9W3i5SeiXpgYXkOEFROusKhmku
	nGTK/zeynlQklKwHYvUzopTgUaMbF6s8WmedU6CXZW7tbjmr4m59+IfuhJGxWj7Q21HsczpgbGM
	zzPRPKjIJGndTEZGkfL09tw7NhE5LaXxpS2S77qrRfrJAFPy9a8syTjuBMkEfiQ3QYfUCwadFb+
	mJ0dAKFqyqGQPk8MehH0aV0fwF+a6p3/UaDNy+Hoa9jcLI9KEBaNUj7npxnNXIoSHD7zbmAvPKi
	mUhlajzBMcDifbCfa1jBp0tEDbh0/XzazSzm9DbPFBBi3hUi618F3uYL4NOh0/QYxISe7DUuijg
	yFKzwcktZspCv0B4GAQ3nHJi35E3InUBBNd4UHbIOot8P8Cw==
X-Received: by 2002:a05:620a:2548:b0:93f:35a7:cd4 with SMTP id af79cd13be357-949bab3c74bmr7433793985a.67.1796217978384;
        Wed, 02 Dec 2026 05:26:18 -0800 (PST)
Received: from fedora (ec2-52-70-167-183.compute-1.amazonaws.com. [52.70.167.183])
        by smtp.gmail.com with ESMTPSA id af79cd13be357-94a0175c67fsm2073026985a.31.2026.12.02.05.26.17
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 02 Dec 2026 05:26:18 -0800 (PST)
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
Subject: [PATCH 09/19] sandbox: drop wayland app test
Date: Wed,  2 Dec 2026 08:25:38 -0500
Message-ID: <20261202132549.117317-9-stephen.smalley.work@gmail.com>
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

Drop Wayland app test; use -Y when running a Wayland application.

Reference: ANT-2026-3TVPWB98
Signed-off-by: Stephen Smalley <stephen.smalley.work@gmail.com>
---
 sandbox/sandbox | 12 +-----------
 1 file changed, 1 insertion(+), 11 deletions(-)

diff --git a/sandbox/sandbox b/sandbox/sandbox
index d2b24c8f..f62c5b8e 100644
--- a/sandbox/sandbox
+++ b/sandbox/sandbox
@@ -499,16 +499,6 @@ sandbox [-h] [-l level ] [-[X|M] [-H homedir] [-T tempdir]] [-I includefile ] [-
         selinux.chcon(self.__runuserdir, self.__filecon, recursive=True)
         selinux.setfscreatecon(None)
 
-    def __is_wayland_app(self):
-        binary = shutil.which(self.__paths[0])
-        if binary is None:
-            return True
-        output = subprocess.run(['ldd', binary], capture_output=True)
-        for line in str(output.stdout, "utf-8").split('\n'):
-            if line.find("libwayland") != -1:
-                return True
-        return False
-
     def __execute(self):
         try:
             cmds = [SEUNSHARE, "-Z", self.__execcon]
@@ -539,7 +529,7 @@ sandbox [-h] [-l level ] [-[X|M] [-H homedir] [-T tempdir]] [-I includefile ] [-
 
                     self.__setup_sandboxrc(self.__options.wm)
 
-                    if self.__options.Y_ind or self.__is_wayland_app():
+                    if self.__options.Y_ind:
                         WN = "yes"
                     else:
                         WN = "no"
-- 
2.56.1

