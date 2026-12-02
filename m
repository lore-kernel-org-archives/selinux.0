Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.222.174
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796217983;
	b=Hjk0Tp1cLpwnmy/EBN+XZ1uLDHRBYINjuIEIsleQW2cKfW0EPAhvQ79265twHaR+9kjD
	 oxOIlQaHxO4j16l1EgmloqbtY7fsqvsHnPWb/qx1+FCsXYnf6CzwwPaefwZfK0bEneUkp
	 Zu+5qcV9xOyJdt+vfQ/e1CREjR/huwFYoF7K6kiSD4uk0DlXAK/BMeD+bv0InTneLhrgs
	 lQ5+BAFKdDkoh0yUnsFk2YW5I7cYHQBXHVmp/hWn0cvNP/GLBjwfXF8CNGqD6CUaJ2YQ2
	 veNBA5yyjwpzAocKQtikXaoftNHCAcah0+Gb4J/ENFVpWHFhwmG69wX7+tSH8xIq8Jg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796217983;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=pRA7iGwVOa+eY6l2iUqhNiAVFPwjRPkHhC5xxrX51MU=;
	b=WEdPVnQURB97Q4JIpEQ64Myo55becUH0sv+W84LyS2pOIaswAGlQTHt23Ybrgo5pxlVL
	 Vb0lvfCgJy9hnCAn9eVx5o0RFXR1mmI5c/2s6QlsnnSnYhH5QZWfn2dZ6qi51pw07+xEw
	 yxVIOSj0C5PQxipQujCyra7rKUIcbjxotZqSjV5mcyUTOtn0ZT/m9M4ombEUrp2G8pzTp
	 dDVovDJGod6wCjwjlMftrYSHDipfOiDt9iNBYCfKz6H96ZlyqgyunzyCoTN9HJdKP5yF2
	 /QRY1UI07UUUOIugEsjeXTXJDt4Cnh82yTYZwvzZKkYo3g+7/3y+nubmsy7WPqJWETg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=UPyEux6N;
	arc=none smtp.remote-ip=209.85.222.174
Received: from mail-qk1-f174.google.com (mail-qk1-f174.google.com [209.85.222.174])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 83340606A322
	for <selinux@vger.kernel.org>; Wed,  2 Dec 2026 13:26:23 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 83340606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=UPyEux6N
Received: by mail-qk1-f174.google.com with SMTP id af79cd13be357-9495d543b91so791226785a.0
        for <selinux@vger.kernel.org>; Wed, 02 Dec 2026 05:26:23 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796217982; x=1796822782; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=pRA7iGwVOa+eY6l2iUqhNiAVFPwjRPkHhC5xxrX51MU=;
        b=UPyEux6N05tFU0799ip4ku0v2/gv2DKacZWFWX9CBugHOGiiC2GpCVRp67J4nNSRvp
         bGXQBOB5+5q1Wx3YkaB2AhyCLZM5jrToR0mw28WF2MUuuGp5O9/XTDtq2RSbdh3NGEsN
         39hp+5iVphszGhUb+BJ4pNklbsrFr94yHqFQkqnRk0qAHBv0IVxV6lXylTzInNgYwRMS
         vnz1RItD+q1feeQ6IG723YKKOhkqh258Jq3f+gwhRUaNgH514enTjlw2PAXKO+gMLG+h
         i/JFTyqg1RrMDBo5kU37LlF+cat+8+GJgXSa4toYrcNphTVsvJIDcwXZmpqlu9hCyWea
         R6NQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796217982; x=1796822782;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=pRA7iGwVOa+eY6l2iUqhNiAVFPwjRPkHhC5xxrX51MU=;
        b=Va4rxgBN87m5SrOR7w//FUQzBT42lSuml21GzBiRco0kQ4kiJFc5xmX6eI8/f6/oRx
         7b/jlTMjtxwemGT1XOaEwyz3bCAY2zLnUMdjW764yxwwSLGqvItQ+MeTknUIvX+ZqyL/
         sHtMIJHncFaEwkI1oGMiBrBDENtXZgYItkcJ+glAOmZB59og5Pd9tWCkxUoMhPa44BVj
         0lnZ7o/IgdUrEZrB2qaINJlqgb7gq6qtimnXVigmRbLYqHLOuOnmwdVXvIVo7KlzBf5e
         RCm6ZhjjNMZcLpnobpvw5C/kwOumjH5R3cnLe5E1ERK7J3pdkuR7OPu0RiGVsMAlm8GB
         lmxA==
X-Gm-Message-State: APuU4Z82zvn45DTHiPo88DFNauREpKQL0TQWfr7kC4BIvTPcFq0fa7ig
	6nNMrEV2uMqzdthx/Jd8mMWMcwHnPi1r/lENBu9r67S7qjeLTqfvmETsq1GcypG8
X-Gm-Gg: AZFdTZcMBJfPnGBSXnKwDI2nXUJZntr8LWsQ7E4cke59TP43/3efhG5bONCrV112WY6
	j/nSRdZamP7OTqdc9MOsnCJS7SGsiB71KxcRyB17MbQmzNO3oVEWZRzi3C14YJEdr2nlEEH3dxG
	yGni8gOlagmVNU59Pg9s4w7ISACzAr3Nc+FJIBZeM95MrPLnsUUKqAwVIZOxRVL3W0ICTzmBA7z
	Tg27XoNsItcnEwk2nGX4m6kJTaVJMNeoeWthEC/+96tnNyiLnsq+2aiCFIwecr9R735m/A593J1
	QfhpMHxE2MngWTgXqVF2juVozjQ2oMRvgAKQfNLh81tnvey3pYNyU/AusHi4vjiiBVMamYsISvS
	6igZL1YAwIkcwCh4rbbIZHv+qiJdgQvRALeeKKhEyqxNKKKAP88fbStcoL8CcR7mIjxl0d/hblB
	wMReYFTxEFYsi38dqc9HuHq4SDT4l0YhuvGhAjZ1La1qS8lynM17p6G+8GH872L/Pzla3TwFaGN
	gQGtqfI3AfOy0MTNVDj+7ElwfiSS7pJvvebujb625Q58uEAozE4PDlAf2gNhuT/UMDLzC7ISccb
	qCKYajLi4HjnIjlFB5dXdvudAT6wCCpWm1P0DcOlq3kR9FpqJPHnxNWSZ3wA6DT0plzmefIdHKC
	DsD5F+PaEm9wNJIGNx+uEkfcxDfhpEIKbVIROenGEvEveW73eaXtSbDzEqDNVKFO3znV3ZgT4ry
	sORoGSJnufMjqZ9+3/caeY2E28ZP7Jw3QW1d1pDeeRKAkvFA==
X-Received: by 2002:a05:620a:4453:b0:949:7502:695 with SMTP id af79cd13be357-949bab651bdmr7469738185a.68.1796217982307;
        Wed, 02 Dec 2026 05:26:22 -0800 (PST)
Received: from fedora (ec2-52-70-167-183.compute-1.amazonaws.com. [52.70.167.183])
        by smtp.gmail.com with ESMTPSA id af79cd13be357-94a0175c67fsm2073026985a.31.2026.12.02.05.26.21
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 02 Dec 2026 05:26:22 -0800 (PST)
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
Subject: [PATCH 16/19] sandbox: start the nested X server with -auth and a cookie
Date: Wed,  2 Dec 2026 08:25:45 -0500
Message-ID: <20261202132549.117317-16-stephen.smalley.work@gmail.com>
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

Start the nested X server with -auth and a cookie.

Reference: ANT-2026-1K5EOJ7J
Signed-off-by: Stephen Smalley <stephen.smalley.work@gmail.com>
---
 sandbox/sandboxX.sh | 12 ++++++++++--
 1 file changed, 10 insertions(+), 2 deletions(-)

diff --git a/sandbox/sandboxX.sh b/sandbox/sandboxX.sh
index e733aff3..adc3179f 100644
--- a/sandbox/sandboxX.sh
+++ b/sandbox/sandboxX.sh
@@ -22,16 +22,24 @@ cat > ~/.config/openbox/rc.xml << EOF
 EOF
 
 if [ "$WAYLAND_NATIVE" == "no" ]; then
+    XAUTH=`mktemp ~/.Xauthority.XXXXXX` || exit 1
+    trap 'rm -f "$XAUTH"' EXIT
+    { printf '\377\377\0\0\0\0\0\022MIT-MAGIC-COOKIE-1\0\020' &&
+      head -c 16 /dev/urandom; } > "$XAUTH" || exit 1
     if [ -z "$WAYLAND_DISPLAY" ]; then
-        DISPLAY_COMMAND='/usr/bin/Xephyr -resizeable -title "$TITLE" -terminate -screen $SCREENSIZE -dpi $DPI -nolisten tcp -displayfd 5 5>&1 2>/dev/null'
+        DISPLAY_COMMAND='/usr/bin/Xephyr -resizeable -title "$TITLE" -terminate -screen $SCREENSIZE -dpi $DPI -nolisten tcp -auth "$XAUTH" -displayfd 5 5>&1 2>/dev/null'
     else
-        DISPLAY_COMMAND='/usr/bin/Xwayland -terminate -dpi $DPI -retro -geometry $SCREENSIZE -decorate -displayfd 5 5>&1 2>/dev/null'
+        DISPLAY_COMMAND='/usr/bin/Xwayland -terminate -dpi $DPI -retro -geometry $SCREENSIZE -decorate -auth "$XAUTH" -displayfd 5 5>&1 2>/dev/null'
     fi
     eval $DISPLAY_COMMAND | while read D; do
         export DISPLAY=:$D
+        # Only for the clients of the new server: the server is itself a
+        # client of the user's display and must not present this cookie there.
+        export XAUTHORITY=$XAUTH
         cat > ~/seremote << __EOF
 #!/bin/bash -x
 export DISPLAY=$DISPLAY
+export XAUTHORITY="$XAUTHORITY"
 export WAYLAND_DISPLAY=$WAYLAND_DISPLAY
 "\$@"
 __EOF
-- 
2.56.1

