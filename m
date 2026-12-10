Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.219.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796933308;
	b=fshJ2Rs89njWLZSy2+q0p3SiPuKC6DlUlxZgxjFglyycxbsH/92yS1t+v29CnU30DX+v
	 pUjUvCl1q2XKu0vFJBGRmT+grqHXF1ODFTOSMR2PGRcJ79VoDqHu8NPCAuONcbyU8ftx8
	 viIykCu0tagAOdLsU/5tpccCFfbU+Vn0NNiu00mEwBPZjtQOayakAZebPcm3tWw435xO7
	 I6CmodVzrGBujlwui2NOeRmoWQGFSTu5x874iwn6D/CzJPn2rY2J7Zydr58uTcuqaeLER
	 QO+RBSmWdEmkDNst7voisEbjeC2r3IxkIMlSvSzY0YGGojH2RFacF4J9azo/CWDueAg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796933308;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=ks7WP0EX5FaoseNz9ZKFjdk1r6b0mkmZ/PCF+RFgcfg=;
	b=JGpLf7XTcA/r4C+RjEDydjLAfXJGwJt5WRl+nginLpPEmH303zRNF28n5NDLOZQnhK0m
	 3YkKGv6zzfjdX3Ov3qG1OFwQRx2cGdbFK5nFwQ/8l8MabkN90s0usOupf96zwIxZLvGCR
	 MVA6yJcoj0snAhfnfwuULCKlygE0njK0zX60RDSLJaIC086TFwtt4W7CmJUHqG7RhAbLz
	 1d/6jc5okg5u0XGrdK4tlS/+yc1CaRHctAQ/2wLnHYHGZZbJBSYpIUAYRTdXpTh+g4+6m
	 W0W5zIpqOIwbJpyyKfjOZQNpSOQFGo6AK5xzpHcOi2grM8Fum4GGnesnVtN11lo0LVg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=rwPJHF7I;
	arc=none smtp.remote-ip=209.85.219.53
Received: from mail-qv1-f53.google.com (mail-qv1-f53.google.com [209.85.219.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E05AF606A698
	for <selinux@vger.kernel.org>; Thu, 10 Dec 2026 20:08:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E05AF606A698
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=rwPJHF7I
Received: by mail-qv1-f53.google.com with SMTP id 6a1803df08f44-921d4d38913so2491736d6.1
        for <selinux@vger.kernel.org>; Thu, 10 Dec 2026 12:08:27 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796933307; x=1797538107; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=ks7WP0EX5FaoseNz9ZKFjdk1r6b0mkmZ/PCF+RFgcfg=;
        b=rwPJHF7I9ZU7vZFDAo5rM5RjjpQ3ioBl+J4yQuMsW6ah5Nzq4B/Gy/tY34BgRxCCoH
         a+nv/ncUtbGm2kDwmwA1+mf0N9MHS63LvpbXa9K6BxB+wK4tMikmeL3Rtv/qfQnchrRZ
         YQI404RZKTjTtQzo0HVEhkyLh0J1iwSffdfSQ35kNnZCrF0bO61vcRWNFJ1DJtKv+LmI
         1xJU37CRgymgnFMDheT9F2qaPFl2DrgAiwABGtrxy6ekJ8t7KovHb/gNp7OvjpK7pvq9
         XQSXUny5a32b1a5yPuYJeGuUlg24HbcrCSdchQ/qHBmK1VMM8OKpToFPvwy/jP6CyMlA
         WIlg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796933307; x=1797538107;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ks7WP0EX5FaoseNz9ZKFjdk1r6b0mkmZ/PCF+RFgcfg=;
        b=CRCXAuh5Rkv08dskWigwNAeH0qkTrj3Lf2yUtIHI6Mav/7xD6VXaJRmxeC6+VExTyR
         qOmworXBtHILlsfkXcUatWmikPOS2hNZVxBXruu60HBA/2dL3+JNbE9Fxi9YDAfxWrKi
         raHyOds3kdKNRXNtawLpQBzqhAahtb4VVujxHr00l+QClHaZdfZFNMpXJ+lrAle+lgdz
         8qC6LHvEUTmDzMEZttedAJqoWmdwYsoaR2fDsadGOBGCnAbcdyQjNpXaIE+bjbLZR+aZ
         bVq5yjbH2XYV9GObY9T2qjmNZsHAuDbkcJgS536rAeiZKhCIXu2csq52BbkAFL4I9Lbw
         F+1A==
X-Gm-Message-State: AB4q+uH8Lj4ghTCH/FeoH44ASif4Tz9JRKpVX1u5mZ/TyPfsnEb02zDY
	1BHN2d8j37SRVIRcI5jDNl7TwilJ4ZXcVJnxkB0kd8agNPBd+NQxugH4imWcHylU
X-Gm-Gg: AZFdTZdGGx3Dk9XB5e4rDhtmpnQWhQHyDMtQe6DfsbjRICM3OCy+ONK7xUUaMd2ah6W
	N2N6gnBE+QtdpwiQIW1naUUe3rzHbM58M+F0V+WiPj76JLd7zmL1YXH5yt1JzIYR8ki2tUZeP7I
	DxkPecaqtgwTBHXZZ4CymkGhbU4Mzswa70fBDIfdv3oW8eNy1jeMLGJbrS6Tp3VEXYomwEE5KKZ
	oBhcIwZnkzr9F1uhPn5eosNC39mL3Ud2tBKfTF3mtuyMQWilCHTlg2hvX2eYB45BL4CR9W80SFq
	aFcmO0XGsVSOj1bJzt7mKal02dOICLL9Ivyr96ZNDT2yo4cY+tSBVkMhrd109McwOi/1Z+FCMef
	owjXe55zqx9g6mFgM/ylV9AMiPDE4HI/+5mJLulIcJRcsJ8FvRbrdNipDiZ06Py1lMbOo1XPWlq
	ENbaiyTChWVRTKMSUqz7wKPNQr8rBYQhIGzRsf87TK9I5HEO6+AfKfGiM8p4ns09j0YWLqEPp0r
	dF0crbMgfaIRWfIjZ+oMkFzwJY5Kl02OM51tMFnKvCplyhGc8ImeMap/pCSaIeUXLAwWXyTy5ub
	62pkk7MeFV+4Xicbkyr/UpXYu6TazPNrA0UdNQY+/YNOlOXEB5AKvM4wey+uLkgLRrbdXHzhDQi
	owRuTfUJnt5/EXXapOWXexiDtUV1bJN6yaR4Zv1GzftT8qksaLAxGi+SGCGwwjinX5lA6uw9/mC
	Ebjw3qK6cEYJaNxvLgJ9UkU4A0eWT6/qIdr/1w6PaLy24BPg==
X-Received: by 2002:a05:6214:570a:b0:921:5577:a429 with SMTP id 6a1803df08f44-923e49d5056mr3494786d6.6.1796933306587;
        Thu, 10 Dec 2026 12:08:26 -0800 (PST)
Received: from fedora (ec2-52-70-167-183.compute-1.amazonaws.com. [52.70.167.183])
        by smtp.gmail.com with ESMTPSA id 6a1803df08f44-923e3eaf8b2sm2990156d6.18.2026.12.10.12.08.26
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 12:08:26 -0800 (PST)
From: Stephen Smalley <stephen.smalley.work@gmail.com>
To: selinux@vger.kernel.org
Cc: plautrba@redhat.com,
	omosnacek@gmail.com,
	jason@perfinion.com,
	jwcart2@gmail.com,
	cathy.hu@suse.com,
	Stephen Smalley <stephen.smalley.work@gmail.com>
Subject: [PATCH] restorecond: read whole inotify events in the user instance
Date: Thu, 10 Dec 2026 15:08:10 -0500
Message-ID: <20261210200811.28074-1-stephen.smalley.work@gmail.com>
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

Reference: ANT-2026-46QWN4RT
Signed-off-by: Stephen Smalley <stephen.smalley.work@gmail.com>
---
 restorecond/user.c | 22 +++++++++++++++-------
 1 file changed, 15 insertions(+), 7 deletions(-)

diff --git a/restorecond/user.c b/restorecond/user.c
index 5be9e2d7fbf5..b84f1c504827 100644
--- a/restorecond/user.c
+++ b/restorecond/user.c
@@ -109,15 +109,23 @@ static gboolean io_channel_callback(GIOChannel *source, GIOCondition condition,
 				    gpointer data __attribute__((__unused__)))
 {
 	char buffer[BUF_LEN + 1];
-	gsize bytes_read;
-	unsigned int i = 0;
+	ssize_t bytes_read;
+	ssize_t i = 0;
 
 	if (condition & G_IO_IN) {
-		/* Data is available. */
-		g_io_channel_read_chars(source, buffer, sizeof(buffer),
-					&bytes_read, NULL);
-
-		if (!bytes_read) {
+		/*
+		 * Data is available. Read it from the inotify descriptor
+		 * itself, as watch() does: read(2) only returns whole events,
+		 * whereas the buffered channel hands out exactly the number
+		 * of bytes asked for and so cuts an event in two as soon as
+		 * more than that is pending.
+		 */
+		bytes_read = read(g_io_channel_unix_get_fd(source), buffer,
+				  sizeof(buffer));
+		if (bytes_read < 0 && (errno == EAGAIN || errno == EINTR))
+			return TRUE;
+
+		if (bytes_read <= 0) {
 			/* Session/Terminal Ended */
 			exit(0);
 		}
-- 
2.56.1

