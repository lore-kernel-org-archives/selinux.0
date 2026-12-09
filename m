Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.219.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796832848;
	b=S6XwvJDwBZ7yI904qauj+M//cHC5zMqEmYMmPOLVQhKGKsHE/28jRe5pCRVmjmgdsm3z
	 Ps3neRmNHhr7GEOpwh/8kCx4EMPf3Kae++1+Qh1F0/EJCM0FehUCgLsO8Jmi4YSBiB5bD
	 OuxCsrBgm45Lt+E9nDPMrhkgmFUaswyuKY+yVU+4899n0e+eA/JObubS35iVXtBdofV2F
	 VrOPxbZBqR34EgT3HwI/8vhyfLIAYYq3QTLlbrx0E3yk4CnTLHqy/PhFtJimhOARye8Ih
	 +KjXRdo4tieg4ytpU6bfdwvz61g7KyGBNoN30iiag+3xQnspeQbPnEcaSGqYcdbxGiQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796832848;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=rLZikGbtzwjTCyq8ZwkmRcyEqmcRuXbkxU8Nqi6Mhis=;
	b=reSKkfRSL/+PGU8aMoXQ194Q0eoY/FraeWVZ1Wu7Q8zxo4Jc9lXIQrNFEZVSzdK9Z2wV
	 yz2QqPUOpjsBvQX4VNbOwM/TBd709o81UUc2RQbrtpA/uUGtvvliOYCZm+4INOAN4Q7RQ
	 eQylvu9aYTM4cysdHJpy0AxZfcFFpks7t3KkP4TQUgDt1yUf850zk0qXEFqMq9GsChKiT
	 YUcm6TJhj92wK504VJBMuFTdCwLj2NHFCu7gOhhamWsj90Hm2JptZKmhzIKQZQk4Ba6yG
	 G3VM1CJxam42bDpXBHysrVwVrC/p3PikfodTlE7p/m2kAG4ZBn5XIjp/qRiUefswq+g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=EyYlrx4E;
	arc=none smtp.remote-ip=209.85.219.42
Received: from mail-qv1-f42.google.com (mail-qv1-f42.google.com [209.85.219.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E0F87606A687
	for <selinux@vger.kernel.org>; Wed,  9 Dec 2026 16:14:07 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E0F87606A687
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=EyYlrx4E
Received: by mail-qv1-f42.google.com with SMTP id 6a1803df08f44-921e7e4b493so13191606d6.1
        for <selinux@vger.kernel.org>; Wed, 09 Dec 2026 08:14:07 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796832847; x=1797437647; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=rLZikGbtzwjTCyq8ZwkmRcyEqmcRuXbkxU8Nqi6Mhis=;
        b=EyYlrx4EgjW09WXxBaeUy3Nph2sbMINo0QtHZYfeRWPSMc0SU5Lp/4RiovUiV1rX+d
         wWVCozd/3XqAa/1z8V+08LsI/tVxPvpAU8WnrTRzrT7MHatLmQZ7FYWwdLsaBKuN0Qsf
         bTUbqZdeTsI7R/Xsb26YReaJC9YEarZL2MHwZCwPsy/Q1n9H/WGyoIPrSYKvnasYIPS+
         dGBBcLoQC63l5caFI/BhPOhS+aq9S2pD64Tjn2zs/fuEc+eCiRrQy+sVpfBXmEKtkP+C
         co6Uk96/IwoIhj35qjJHXh4TSCQR/IVSpfWUIL4VR7/1HMJpZ4UKna06Rf83dhiXQI4O
         klCA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796832847; x=1797437647;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=rLZikGbtzwjTCyq8ZwkmRcyEqmcRuXbkxU8Nqi6Mhis=;
        b=U0YD6llYVyB/AZfQQRmqiZxWPnQZTV6c/GWzFO38ZTtCxqxryI5mN8FU2Qk78uSttE
         lfiJsqN0MDNG9/2uljyvlnq2eMiFFEeXmp40SDDnm+OXw8N9TvfTla+QHHfWZDfRFRdk
         vr6/BXCOfSArNfFHYQuE7fyzx71+o28TmOXtwRtZZkqa94plUeo5xepTG75yaEL8kGz1
         PHyGsieHOf+5eTuLvLcAFn0vwCJ5EAgc/vMI7nvyroctYXefWaFdup3IxZ5erBKvcXAj
         9HpcZrQQXH56cSBvmJ9KCLpPgG5l2cVyGL3bFrgK+G1tGij9FuhQz+JGqGxRXa6qIIPm
         C/8g==
X-Gm-Message-State: APuU4Z84RtxxnlS05aZWgbuNJcy1i+pO3eOrGSpw/FXeW9wZY25gvnoZ
	SM3zgtYlEy8GtiT3gRl+XOdarK3H6+rExY74LRY/EmNl1mTy9LwTXsrHt/BtnSxP
X-Gm-Gg: AZFdTZc0RJ/5PeBn6xBr8fViJ87tGTlBpw13xx0kDWyGp+7W4XnamA7KMpQ/1wF4faS
	0cCpBUFITJwV7wj9QhKOxI6xLYuSuM8V3SLQv9Xbc8n5qxEcgIeZHkLkmbdLxSGvVS+4h/zUeya
	Gtwd2tygXdAvGpQKcqtDGBXLq9Nr2uAaWme/jxXvAtyOVL6OiCvczZLN6Qvo2AM6fnlA9tPsnOt
	7C+MRIJ/4mGQ2yyBDmdPCVcOkAVV4VoueCiJRxT+aK4y+nnrIX+L4rj5V9G6+iQ+KD/dHs+GLlP
	pwlHCEx3B/SAzP0lWd+HeD/C/WyDGzK6kGx8W5PYjbZlCTPuJsOD4ypRSpG1K5sr+m/pjDwofQu
	CGLJXRMhUwraNQcHhr2PaBfnFbGZFv7wEtMp0ukf0zI4YO+zBKpyxoKJFzaOZtpov5t2r66eeWT
	KciUk9mBsaT1tJaLyBTl7njENmpdIsYFPtnAJVdVFBZuuCg0HDW78qmW40PwL9tmNBSb0kxB9+O
	/Fan1cIP/A0SGEKf6vn0qxmiZb9irF5nqvSFrWi8sBEa3q1IoydwRU7x0fLv0Gid0T6G1VRFY7F
	pTD0EUUiEAu9L15ds+ww59VRo7QA5SruQ9birHDgwZcR+vvVJqlmpOh4JJRzrMJNLnNmXJ24Fka
	LKSDHctIkV8M3G2Ex5kTJdvZcuSwPM/qXqsKMZx2Iu8AoaAxMELeMlm/FJbf/Eaq+DEdGKFguIF
	QVWzRcTs8Qm0CQmko7OMKB6Vuo3kScpFlPT8gDnknpbrecXw==
X-Received: by 2002:a05:620a:1b94:b0:94a:b576:ee1e with SMTP id af79cd13be357-94ac2e80dc8mr570220985a.67.1796832846750;
        Wed, 09 Dec 2026 08:14:06 -0800 (PST)
Received: from fedora (ec2-52-70-167-183.compute-1.amazonaws.com. [52.70.167.183])
        by smtp.gmail.com with ESMTPSA id af79cd13be357-94ac4448cc1sm210863085a.31.2026.12.09.08.14.06
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 08:14:06 -0800 (PST)
From: Stephen Smalley <stephen.smalley.work@gmail.com>
To: selinux@vger.kernel.org
Cc: plautrba@redhat.com,
	omosnacek@gmail.com,
	jason@perfinion.com,
	jwcart2@gmail.com,
	cahu@suse.de,
	Stephen Smalley <stephen.smalley.work@gmail.com>
Subject: [PATCH 1/2] python/audit2allow: open the -i log with newline='\n' so a carriage return inside an audit record no longer starts a new record
Date: Wed,  9 Dec 2026 11:13:46 -0500
Message-ID: <20261209161347.18171-1-stephen.smalley.work@gmail.com>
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

Reference: ANT-2026-DX9YTAHJ
Signed-off-by: Stephen Smalley <stephen.smalley.work@gmail.com>
---
 python/audit2allow/audit2allow | 5 +++--
 1 file changed, 3 insertions(+), 2 deletions(-)

diff --git a/python/audit2allow/audit2allow b/python/audit2allow/audit2allow
index b5927ec1..f5bb6189 100644
--- a/python/audit2allow/audit2allow
+++ b/python/audit2allow/audit2allow
@@ -157,10 +157,11 @@ class AuditToPolicy:
             # This is the default if no input is specified
             f = sys.stdin
 
-        # Get the input
+        # Get the input. Audit records end with a line feed only: a carriage
+        # return can be part of a field value and must not start a new record.
         if filename is not None:
             try:
-                f = open(filename)
+                f = open(filename, newline='\n')
             except IOError as e:
                 sys.stderr.write('could not open file %s - "%s"\n' % (filename, str(e)))
                 sys.exit(1)
-- 
2.56.1

