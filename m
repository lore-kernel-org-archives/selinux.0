Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.219.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796920795;
	b=FZ7jKpBLOHonv03RzJ9jjkASvVn8voszSxmAZjZiBLCk5b1OI8ra6ubl308eQEeksES2
	 UFnNaDruehajdJilozo+zyFSg/FcqDc4DUNTDH1ZN71eVKQBrQoUJNyZOFlTKyrW16A9K
	 VeDVYAUVKX0m1wvKdyNCENTNxae3xNhvsWyS7XMz1sqm34aO7NhhTCJZI6xk1uobKGeof
	 KO37pOfYxsRguZY+/W+/kpLjQqo1fDaQtuGPNpe8/KONOaNUi7C9mMThmAgDVuUI12VeT
	 qXE3ut90IXEAPYj+s7p5lk4zfQRjQsYCRiZb+9AZCOAKz6Am+dnMKGvHzrU4TCLKa2A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796920795;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=g9VBF28brHrvDA0vCem0PumfmX7RBWfpoNfl1rRgojE=;
	b=URSnvdkzQvcE66pNqYWWYKakrgilorDDIWK0a1+c2HQOUMmb8UapRO53OcBRtZqwg/o2
	 /2CVWaC0qqpPoYmDZXxOScNnF9tTTMyyotH2PnKbdCNFUUTtsw+MFJZwm2xxnwcciH8yS
	 ZzVu4TO8GiMaiAIJnTJHYqDNrAlYJVamrklczMkOI2t+hGKgwVVu248WJ5d2tB7OIgsPL
	 heV68KQDPBZXnrHq7LhlvBrjDyRWcBfkrfAxMGSv9NJc+OTG4u/kkmu0hIq2E2Gkkb4Ey
	 cmUEf8vp99AWFe5abyY53UQTXOsS2zlKZEpAh+9f1j8WWJVCq8ZJs8UuL1+ZhcqNm1w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=azhO0P+x;
	arc=none smtp.remote-ip=209.85.219.45
Received: from mail-qv1-f45.google.com (mail-qv1-f45.google.com [209.85.219.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 41911606A329
	for <selinux@vger.kernel.org>; Thu, 10 Dec 2026 16:39:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 41911606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=azhO0P+x
Received: by mail-qv1-f45.google.com with SMTP id 6a1803df08f44-923b32790c6so22505456d6.3
        for <selinux@vger.kernel.org>; Thu, 10 Dec 2026 08:39:55 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796920794; x=1797525594; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=g9VBF28brHrvDA0vCem0PumfmX7RBWfpoNfl1rRgojE=;
        b=azhO0P+xDnu4+UXQrjE2rtv2Xchk0zkMRykhSEL2dV6bErHIBEY6KcQ0dhQxsEMwA9
         /ZjmAGEPDzQRM6uoIfIL49ktVAd/ZziWAtBtDsllkRobp4ADEVbhIMRQGTB+YCvxG4eJ
         N7GkrpTwm8/BeMg9k+AtM7FYwTY3ooaPGcSh0sDtksM0mhTI3aIMePd8QCcSPss/xU5M
         z3FY4HrmtqIvkzpMPBQhXrUyEhdp3fT3i57hrxsq33Ziq1A+b9CEelVrt0WcFYx0Q3OS
         AQtFE4dXgd5vvMbtvH51i3sAfKr23TOa9g6cCwXrg2kKPVyAQ0nkg9FEhzs7UT5V+GlQ
         mdug==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796920794; x=1797525594;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=g9VBF28brHrvDA0vCem0PumfmX7RBWfpoNfl1rRgojE=;
        b=oGhtwTZ1vjvsIdP17yRzwBa04ryOF5h7zAubhowqT+Ly34xeh3/qkNiyK99jTHpxJI
         JkTpnnbyE0jNyg0uwCoa1eEi8OzzxHJmZFSf9hNVyBCFj6X6QduO/ilORAjefcLKbO0q
         wtGcBaAdVdYa+XUpqxqNAFqSeypYyX+9fh20Hvu/LPXQVzqILUAjBl79Obvq4PC7fxpr
         k6LuiV7p3qDO7S4urCgeoBf3WHhQ9PF5EY8QEV66ZaerhpCrPwiXxxngFWLBlAMCDQyz
         oXJJ+AOeTCHi2EB1cbDb4qRjs/tjGb4TFYHSyj+Tp8iDOz8JryN/WANigMSqCSEEOPCk
         VWHA==
X-Gm-Message-State: AB4q+uFWDrs34zEUbS17sCIyZ2VuGxxbpjTuwwetQWo0cEzKlx5mKH3u
	WE6XOKOmuDsp4Jv3l8DYwoaP612scN2ha0w9hyuuXni3m7Bw8DOo/VvALaL0AYwE
X-Gm-Gg: AZFdTZfXrL2bDaMTN86ensB7sWR5JGvqc2mxhAEw0ZillhkO99yohosnfROnd952gxe
	p63580YpOZ5nyuAzMMBm6C/vDROI3Re6DPX4U3zn5NmeqUYSoJk1NZ9D+nHs9W8hOkSLed706dA
	TVRuiDzVGLRUIgJFAxMsAcFX4AlxmniUh/Q/foZdfDNmvXczeYVIMrbpZTJDeptoDbfCX2npjG8
	bH8AhC6O+pYZRfLahUxn+TtlovzwxNTtoXiI6gMvti6kTDVIRltP5P1WFn/R4I/ueoEwgw058yT
	B25OnJcVjSSQj4tj8yiiMjoxR9SH3xTJMlOEY5KJ5pMv1piB5VnKPM+6+Ajzcbx/COaMYqFj5tK
	Ir2yTtTkwuzbXND+vAuVjUC5jiyxJ0HJk5Yhhbb5YK9iIvtRrTOUcw0jJscl1lIf7rAawHqx2Hn
	cYdMep7LZxE7iDMrVJU3xz67Se5MRZTv3Bv3CoZI9nhHCTgYLYBPwP/Qk1yF/Qv1XvuBZbnWCAf
	A6e71m9D+ZfRi0LB8wLexB947TxShQYtSsZEqN2WG/eILN/nOeTJ9BwBxL10UUcadUnGy8ByLPl
	DmTws3VAferUwscZe8Eh9uzZRx5Vq5CzhP6ymYUFZU4WJgzL95uVXloMq884RMtjvZuuB4SSkn1
	Syg2g69sE3Vo+5bC04uoQ2bUeedOla5DoQxEHKVGxYjYys32hgXdXbEKVdmLfPiKJszL7dstS2e
	HPv454FamiZyYOKVIqaWqB8xhC34ytqIH6yFFOxK8ySyXY
X-Received: by 2002:a05:6214:29e9:b0:921:8e7:9cef with SMTP id 6a1803df08f44-923c36d4097mr98323546d6.45.1796920788853;
        Thu, 10 Dec 2026 08:39:48 -0800 (PST)
Received: from fedora (ec2-52-70-167-183.compute-1.amazonaws.com. [52.70.167.183])
        by smtp.gmail.com with ESMTPSA id 6a1803df08f44-923c318a79dsm45013926d6.39.2026.12.10.08.39.48
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 08:39:48 -0800 (PST)
From: Stephen Smalley <stephen.smalley.work@gmail.com>
To: selinux@vger.kernel.org
Cc: Stephen Smalley <stephen.smalley.work@gmail.com>
Subject: [RFC PATCH 24/35] newrole: omit the rejected context from the failure audit
Date: Thu, 10 Dec 2026 11:39:08 -0500
Message-ID: <20261210163920.26034-24-stephen.smalley.work@gmail.com>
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

When context validation fails, leave the new context unspecified in
the audit record. Keep reporting the attempted context to the caller.

Reference: ANT-2026-A1B7D9OO
---
 policycoreutils/newrole/newrole.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/policycoreutils/newrole/newrole.c b/policycoreutils/newrole/newrole.c
index b0c7e6bf5f96..5e0aa57fcfc5 100644
--- a/policycoreutils/newrole/newrole.c
+++ b/policycoreutils/newrole/newrole.c
@@ -1043,7 +1043,7 @@ static int parse_command_line_arguments(int argc, char **argv, char *ttyn,
 
 	if (security_check_context(new_con) < 0) {
 		/* As above, audit before writing to the caller's stderr. */
-		send_audit_message(0, old_context, new_con, ttyn);
+		send_audit_message(0, old_context, NULL, ttyn);
 		fprintf(stderr, _("%s is not a valid context\n"), new_con);
 		goto err_free;
 	}
-- 
2.56.1

