Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.222.178
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796217979;
	b=dPLlk0zOObk4v6fe0pp6Gh6SUcoVNc0F/pDipociUt7G+Xh48/5JCJpIzh57bW4RRetY
	 HGnhrWgc+FbWrhIRo0lvJoK5LEQW/d79pijmkk5FI1saCN2iif7yOb4ARrB0qKz2SLleq
	 bfKvbg1CBSR70MomJ26/Vjzb9hZyxv5QkRbtiJw3Vdw5nsdufj5DDQGBCNBs3jFlHWJqp
	 MqV6+aSrCBBNe53pPOG9ILVki17j7r/07EByCYzaesKV/OFEuhH5sg/OfFFsba0OqvkVU
	 Wbn6msbVODrzso4sERa7eEHlYO+qrjx+9FMON9i74PKaxHz90EGQ2ioQjKgRbzzCLtA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796217979;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=MRnlJjmNhHcSsBAAS5QWliHYRUCRw+7TCCX6RdsrUIE=;
	b=2UpdYRiaaJ+UDcPkh4rIYTTFY3zNTRxxiTtqjeQQ/cfD6qPHjpvk4f5Z5b+sXeO9NtoR
	 iChUc8Ta5b+RLHN95Vn37/A+YTYpOKGwOnhzQ/VR8v5aSZkBOGcw1VSJXsHeAi/lizM56
	 Xnux/v+hMRhQ2UuWvwfZEkxLoFfpIApf0XafjTlnyS0Mc5Jptw9s3FNH50sZKmurMeONI
	 HHX+6QQnmyRAOE+hRoCGMjNw8u1FDUuZJjoyyn3PKvKwGcsOOlyK2OFqXK7j2m5Yw9+k/
	 Lk8YHByBA/wqraC/qB7vkIlQ325BxTwycX+xymUG6P2l5GnkKo4nFOHbIjCgJOHIMHg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=VjgqZM3I;
	arc=none smtp.remote-ip=209.85.222.178
Received: from mail-qk1-f178.google.com (mail-qk1-f178.google.com [209.85.222.178])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A9FDE606A31A
	for <selinux@vger.kernel.org>; Wed,  2 Dec 2026 13:26:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A9FDE606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=VjgqZM3I
Received: by mail-qk1-f178.google.com with SMTP id af79cd13be357-94999a08973so1190868385a.0
        for <selinux@vger.kernel.org>; Wed, 02 Dec 2026 05:26:18 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796217978; x=1796822778; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=MRnlJjmNhHcSsBAAS5QWliHYRUCRw+7TCCX6RdsrUIE=;
        b=VjgqZM3IDtsxg6uqQP9GHBB4tB132JnNQ/EBdzcR3SYoo/nvwiVQiw34x+x82b3Z/F
         utQiox5AXoQmLTvuJOuIsYPjJtXTeWktNymN3/dpJj1u/rOhWdVO1VW1Ro+tb0siB3L6
         PkH/DtkCmR9Mp5QieJfPgvoyP7decLBtVugbDT9ql/xuI0RlEwEw02InDSze5zSDzch5
         rxkK3dSOFfFuupyzq2j0fBqvtHXxy6TSEiXqqtlq+zpoxm21HTPGpUuU2JHZMKB1EW/6
         dYtmEERoggRMXtVfCIkZ0BT5bwLWuCVQe5I0FgskYcEyFnt1ylV9jWc/r84nBzjPM2Zy
         z+Cg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796217978; x=1796822778;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=MRnlJjmNhHcSsBAAS5QWliHYRUCRw+7TCCX6RdsrUIE=;
        b=QBGaIVnu6FBXZ9miNnR4Hdr3cAmHOuf3hwslXyGyRNqbMf9TQWTweE2sTLkBla1dDR
         uu4e7oy6Bxr9KZYIO4de/CepKn4lnMR0MYMZpRBeCNho8+hIOCLqG2/5SU9vccS+Ph1Z
         oWf+7A3ZgMb11fmhFBxkklTkmIQCRGAblF3HH+bEtT4sEuVb+qfjB07ujSn9Tw0FAa14
         my9lykXQQdOmCtazr6XXWkzPPfroD/V+qfTBwK8wiaN2XAPh+5CDVoyLYLqq2kYHuJYU
         8WEnq8255jCBXpkn5dbO9TPxkJ+lKWMXa9S5fV+tyo4IRlqmnV8IyDhFMm2J+o4h6I9P
         p0KA==
X-Gm-Message-State: APuU4Z/NGeG2euHyrcN7+I+HuFJ1unBCEpOVSMNBMzSB2GN+itM3AFHT
	zdb4bqok4HjzvGM1wN+zJ1GFguCFh4cSYudjF0UIuBSllDFZ+AQ2koAK0pMbNstB
X-Gm-Gg: AZFdTZcBCTaiGgLxJ6l7eeKUSGwKPheS26P/yRBeaKjuKt1qNt4Mn9P/OuofmsxiQzc
	AiD/TbAlGs2cb23JlObpmO/tH+Y59JhlTPrU1wBVrj+fIYFF0DtWh8fxLdUAsv/HcDDyvBrYrmu
	3Wn7rEWGErjnWEeD2Wc/dw4NNpSkgjAPS2hb02cs/z5k/gIXmqChbp8xvAPIt2hux/+rldkqlcz
	ik6UAnc5bsMxd4X6F2/DGpjEuD37upGZJqsq0WULPnITOIrO0yr/ZSTomRD+CZV0qtRqa1zu1Yg
	IyP2IrE98mGEKqVeMvDcw2+dOWlP0/OaMmPQdJo5z7wsRQz+lsBlHNhdG49ERpOzWKvG7Rz16PU
	0OQsD4cFXvKjtZuafJdbBmUX30JgYf9Zl09oC+qfE9uJyG8idKa21SIfcw4Ls628VcLCf4tyvbC
	/tKvjf4uuJTGfKzsAldqL1rs+kzff3BAslrpGb24gMnNc6vlitgrJvz2Pw3ZFxEN3McvTyQb4OT
	Zja24xy9x/ggkiw9EODAkIauyWDT8Q/dwMGzZ8Hjv7xOd6/nYuwOWEq4Kp5iZ74VE5jfsOZ/8WJ
	i9bEHQ7CbZh/NafwzmZm0qrEU2HJLgT0TLfc+Guw3z32lMtdCJ+UTP9ex1+GFNuxt2SjKzet0Hn
	qOaGOvHbrdFIxubFqkxY7zF3o71kVJjGHAbdSoVInP8rR5eUiAFKOfaNrSpGiDSdsd6tcW9mLRC
	l8bBtQ4Zh59hy49CZGQTk+Kt9RjwKaOQVjeqMTlKa1JRdmOg==
X-Received: by 2002:a05:620a:4481:b0:949:7502:69f with SMTP id af79cd13be357-949bab34948mr7300898185a.78.1796217977798;
        Wed, 02 Dec 2026 05:26:17 -0800 (PST)
Received: from fedora (ec2-52-70-167-183.compute-1.amazonaws.com. [52.70.167.183])
        by smtp.gmail.com with ESMTPSA id af79cd13be357-94a0175c67fsm2073026985a.31.2026.12.02.05.26.17
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 02 Dec 2026 05:26:17 -0800 (PST)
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
Subject: [PATCH 08/19] sandbox: create files exclusively
Date: Wed,  2 Dec 2026 08:25:37 -0500
Message-ID: <20261202132549.117317-8-stephen.smalley.work@gmail.com>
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

Create files exclusively.

Reference: ANT-2026-I2JZURRB
Signed-off-by: Stephen Smalley <stephen.smalley.work@gmail.com>
---
 sandbox/sandbox | 14 +++++++++++---
 1 file changed, 11 insertions(+), 3 deletions(-)

diff --git a/sandbox/sandbox b/sandbox/sandbox
index e3cc054a..d2b24c8f 100644
--- a/sandbox/sandbox
+++ b/sandbox/sandbox
@@ -142,6 +142,14 @@ def copyfile(file, srcdir, dest):
         SAVE_FILES[file] = (dest, mtime)
 
 
+def create_file(path):
+    try:
+        os.unlink(path)
+    except FileNotFoundError:
+        pass
+    return open(path, "x")
+
+
 def savefile(new, orig, X_ind):
     copy = False
     if X_ind:
@@ -301,7 +309,7 @@ class Sandbox:
 
     def __setup_sandboxrc(self, wm="/usr/bin/openbox"):
         execfile = self.__homedir + "/.sandboxrc"
-        fd = open(execfile, "w+")
+        fd = create_file(execfile)
         if self.__options.session:
             fd.write("""#!/bin/sh
 #TITLE: /etc/gdm/Xsession
@@ -321,8 +329,8 @@ else
     dbus-launch --exit-with-session %s
 fi
 """ % (title, command, command))
+        os.fchmod(fd.fileno(), 0o700)
         fd.close()
-        os.chmod(execfile, 0o700)
 
     def usage(self, message=""):
         error_exit("%s\n%s" % (self.__parser.usage, message))
@@ -522,7 +530,7 @@ sandbox [-h] [-l level ] [-[X|M] [-H homedir] [-T tempdir]] [-I includefile ] [-
                         cmds += ["-W", os.environ["WAYLAND_DISPLAY"]]
 
                     xmodmapfile = self.__homedir + "/.xmodmap"
-                    xd = open(xmodmapfile, "w")
+                    xd = create_file(xmodmapfile)
                     try:
                         subprocess.Popen(["/usr/bin/xmodmap", "-pke"], stdout=xd).wait()
                     except:
-- 
2.56.1

