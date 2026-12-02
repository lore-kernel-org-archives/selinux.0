Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.219.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796226087;
	b=upn3u9+8G841RzLiaSFOrejxaJuomH39xENADzyh/QJOKtbRfOaNmBHOPLIyU/6Wts75
	 RfAL+VDd7Z64oy1BAxVkIAVlx/njYphI5F3fMcaMbHkdIqexZvewVuyEILlIpZYU3Dwr/
	 UKd7KNC7jN2xrUzB9cJswBD0t6NwhC0baG1ZQwMyyBBwb6ILLyUS9Vhuff+QzfIggkdmN
	 26p4FLfYbY3Sf+7hv5qitx9T3CP8b9Vzn31/ahiWQBN2/evwlCu21FT1dZKOrJTdIfycf
	 cN5ryTk4X7yhEDcYHZZfNfE9OzzAUYx8lCLbMqRSui2YijgCEPCXySuFBDiYBQ1PtSA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796226087;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=qSeNJ4RcF5tTsXO2OU5KF3rJ/GrGRI9N+Wu2A9IwJvk=;
	b=SO2NB2QXr9TwumK8pVPArOZ6GWfaNEG4XpT48Xto82qkF+GWbsgKgi1BfNXdh3BQE1Mv
	 we1rFPdV/yWpWl3/wni0otWOhhDishknC/gt85+fLIR7uQ9eTZb6+Uk+fFGWms7C43BV6
	 rqUXlnM6JYhVY3JBBguDukUt4LjkzanNa/WV7n+MjB4WeqqbsN2olj5mEEB7rImBXSFGL
	 yqj5Ymb6JXMXS2usAe59X8ytNRnB2q6SJ/PUmz9Ts5kRvuC0uQ/qWqPuQjs+BfcrXBZdi
	 KXnh5xJAY+0VjWt5OlHYakOKUkQEiI+YDohroqNIGEFXxYgOR+LYZCLVpHzVgEXbR9Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="Dw3LT0/e";
	arc=none smtp.remote-ip=209.85.219.46
Received: from mail-qv1-f46.google.com (mail-qv1-f46.google.com [209.85.219.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B2193606A322
	for <selinux@vger.kernel.org>; Wed,  2 Dec 2026 15:41:26 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B2193606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Dw3LT0/e
Received: by mail-qv1-f46.google.com with SMTP id 6a1803df08f44-9215934a14cso112683936d6.0
        for <selinux@vger.kernel.org>; Wed, 02 Dec 2026 07:41:26 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796226085; x=1796830885; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=qSeNJ4RcF5tTsXO2OU5KF3rJ/GrGRI9N+Wu2A9IwJvk=;
        b=Dw3LT0/eVqcjqdeV7M5TJa7+V0MdDpfHbP29jorxI1ZGzeDKFKeBTEWx+ewzh7boxC
         PTiVRFAYbFmOfwinULSQs3OpLgkwResONeRIrNNq68b7Ggoy8fW8UtADOUBOzJpGfUAU
         Tzu3wt+Gh/abTUuH8Qr4glrFhmHDeq8Sr6e5F3TFAej3Eqr9gjb69IfWXHfqqZU0UYvB
         APv2lzC3ISDVdHgDBD7ndypqbhDJEJa3F3Gjquss75Pff0UUghSzM6dQGf2u1NY/KImg
         KKb2WOuif0dBnZUzfP6xDSzEx8lRpaIV3bOwko4VwRbpR3CtbStqozwAdEnw+AiCaucU
         Gz8w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796226086; x=1796830886;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=qSeNJ4RcF5tTsXO2OU5KF3rJ/GrGRI9N+Wu2A9IwJvk=;
        b=IURkX8DKLDTvJfnn7Og0SBYAp5NhBO7+fBTLUSKfMMP9aiA4lu3JsCckpHnMWQGhe2
         VnwUnRjdennjzk6AYQUTXJ3rj5GGnfYSIhyN3/YhaDG4NeJBl21lIPhX0MU2JJqbEI0n
         bqFgvI7m/l8kSThOLMDLTCnhyNL7Cb0IWg94agMpJaf7UxjYIE+AWrulXNncd3XMmo7C
         U/vFmAd3pwDBYeJlZgqut2JscUV+qoGwGu+4+tGXfdowVNIk1fT47Q8YbKatbAVqlY0P
         jct9ptvbq2eWxkNItR3uA6yLWcOOHf/TctJP1M09ofnazcNp2ide29nUotrAkJtBcJLo
         /xNA==
X-Gm-Message-State: APuU4Z99OEcFTanlc64KP6eNnH16zG0qb+HDOW8Ux91W+nbUoOxm1f5M
	/c1qoxrhLD1114GSSsi1Il/XqWp5DE0mtBBobKXissoJXswI1Wf5WIay9pFC9v9f
X-Gm-Gg: AZFdTZeyFiGkrhmbK2ewYhB502KeoxTBjjB+okgOgfKv+HYRdxIMK1v0WNX54rnhOxh
	m+unKOYuD60zf6/R2alX68b1FpgZvQeyL/roLS5aT5MDlLzxVLlHALxeON3g+amYwnvyFvivL/Q
	l7eyzzkpx8LT5mnHJ6l+RFaoJxShJOTPE+qYofaUHpIJH/IbwXEuydJ/NJ2JALEEa3e+N1VuuqU
	eycZewcqRbcBeY6ebWCpGnJI/wlqTxHo9jLH1yt5g9iYnZBVY5Q3lLzwHcpD2AGEM2+FqIPO3ZM
	MM6jhFHsGMplOex3VVWhAOhYlrZeWuW15jmTtChG0ihEar+obl/MqyScu3CTKky9QSlYIcDdkB+
	wt3UjF7jtm4qKf3UoZk9mL+1Plkp44+s8+pIpHBzoiL+dwibE0+xy+FmLIGPeh+aJlEV018qFdm
	n/iA4pm07ZmUBvpZrmitf5qrr2ahXoA5sdkHD/aaEaZNX8JucS2yCpkorEbx9WZYk9tQ5n10m3w
	FQ+I7X7ur15rxXa1lxUSCAJUapmhqVOywwuF6sJ7Oc0C0Ppyoj7gsIxLpcdar1TpXJopkwtXQ4c
	jo/N79w1gaiClclA1WafG07x1LeqLM4S4aCdzK8911q9LU70sV0jEu0bBeUfhKeywB8wkbAG4TS
	2gMD0iRWbuMgFrG8U/KJSDqkEdUnzKxc5jaD2kVS5/9sD+WudTdylOlK+KBOHBGFSPQb2hmXtz+
	PpowN79fxG+zI6S0WV6Q8o7AgINzx2tbvgapF3xaT2Q/6uHw==
X-Received: by 2002:a0c:f012:0:b0:91c:988c:6df6 with SMTP id 6a1803df08f44-92134afdf51mr665297906d6.56.1796226085361;
        Wed, 02 Dec 2026 07:41:25 -0800 (PST)
Received: from fedora (ec2-52-70-167-183.compute-1.amazonaws.com. [52.70.167.183])
        by smtp.gmail.com with ESMTPSA id 6a1803df08f44-921349b50besm350037526d6.9.2026.12.02.07.41.24
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 02 Dec 2026 07:41:25 -0800 (PST)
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
Subject: [PATCH] sandbox: fix flake8 warnings
Date: Wed,  2 Dec 2026 10:41:14 -0500
Message-ID: <20261202154114.2237-1-stephen.smalley.work@gmail.com>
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

No need for trailing semicolons in Python; it's the C programmer in
me.

Signed-off-by: Stephen Smalley <stephen.smalley.work@gmail.com>
---
 sandbox/sandbox | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/sandbox/sandbox b/sandbox/sandbox
index 94fa91fa..680c3dc8 100644
--- a/sandbox/sandbox
+++ b/sandbox/sandbox
@@ -632,11 +632,11 @@ sandbox [-h] [-l level ] [-[X|M] [-H homedir] [-T tempdir]] [-I includefile ] [-
                 except FileNotFoundError as e:
                     # the program removed its copy: nothing to save
                     sys.stderr.write(_("Could not save changes to '%s': %s\n") % (i, e))
-                    continue;
+                    continue
                 except OSError as e:
                     sys.stderr.write(_("Could not save changes to '%s': %s; the edited copy is kept at '%s'\n") % (i, e, dest))
                     save_failed = True
-                    continue;
+                    continue
                 try:
                     try:
                         st = os.fstat(fd)
@@ -646,7 +646,7 @@ sandbox [-h] [-l level ] [-[X|M] [-H homedir] [-T tempdir]] [-I includefile ] [-
                         os.close(fd)
                 except OSError as e:
                     sys.stderr.write(_("Could not save changes to '%s': %s; the edited copy is kept at '%s'\n") % (i, e, dest))
-                    save_failed = True;
+                    save_failed = True
 
             if save_failed:
                 # Keep the directories: they hold the only edited copy.
-- 
2.56.1

