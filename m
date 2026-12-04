Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.160.171
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796410957;
	b=evR1U75VEm9KEdIhBzs8zlpLZOT8YVh3/PzxpqSaZ1QzNwtx6CpRInUZc1mh5L/Qw/wz
	 Ag3s5lXNvySzk/0LQbwiIp5/0tKAjBF3JToX/6S3g7EN0wHQry6JLfokJ2+h9eUb7ntr3
	 61+aa1PUCqQvPzJpyCN6FxzZ0+MONmH0jqalbz0Kt/BMXC+51SlMLq5psewjRXwaKUdnU
	 HVRSeRp/Rmmsv4I797augPwFjsljBKDFjqhT7u9KLESOtFm4mGtLiXwMjRqXbbNq+5rbD
	 OftU2ajVOCJuTGrNWsft7Q7H58yukTrJG2VQOanEIZM4KvzHdXCMpAdUDayxI3rLseQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796410957;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=ZDW7eKZIX3lVZa/Dmf/8/EM6MG/oHj+klrGfLhV560s=;
	b=hCltstRbhvyZMBdg7Yit2nL+DGoMzuvRYoY95JhVhwf1M+vgVOhr1Er6hNQbYy8Q2t80
	 WT1c8scaKBp3ex9nmdD9K6KxSuEwKm8cDOnIA3uZAV+rkmsZkNV+NVsI/W+EFsbynUkaA
	 I4KRd5/u+ikDQHg6Zkq9V/kRWAxzPo9Evu+xhGa/KGLD15sY9SayubjmW5CcQkSL0CQB3
	 6c8ha28AwZq0wnS0PPRVMRAs+Z62VCeqM+v4XCZnRxGPBR2pZDV4fSNMW/16whROaWbsV
	 ZQvhyWcjwhSL3K41AxfU5ibH6IFoD1LQhp3PUn8aRXqRWWrBujlXFYz1lVouhwx5Ppg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=eUuURD6M;
	arc=none smtp.remote-ip=209.85.160.171
Received: from mail-qt1-f171.google.com (mail-qt1-f171.google.com [209.85.160.171])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 338A5606A32F
	for <selinux@vger.kernel.org>; Fri,  4 Dec 2026 19:02:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 338A5606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=eUuURD6M
Received: by mail-qt1-f171.google.com with SMTP id d75a77b69052e-5365d725440so11081881cf.0
        for <selinux@vger.kernel.org>; Fri, 04 Dec 2026 11:02:36 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796410955; x=1797015755; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ZDW7eKZIX3lVZa/Dmf/8/EM6MG/oHj+klrGfLhV560s=;
        b=eUuURD6Mp/WgPSW9FaoUpfNzTbd0X7AWjrlksfYaHA6+LS6VEJBOtQORyp0Gy1gZnK
         PeqV24sVPilnT4xgooTVbIIL9C7MewkThk7YzeH3JkWqfxAZC2jNvjwSDzhW7wTx8zUs
         n7bQ3aOWAKkJ6/mgNGhBVZPyqxglEPD6g/YvInyK6jDKMNbExKieidCDKCCv3AcpAxNG
         VlUvwTC0kTdmUDVMso7zeTkfRU/EJ5zhLRrw0R4O3lLdyNtnNlK93+5f51kMxUuae9Rr
         TryvF+G0m+nn8hKG9hy+LgcJGS/s1JgRBnehh7LvK/oW8bThF+dgoMJHERLH8g2lcT8B
         lQAA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796410955; x=1797015755;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=ZDW7eKZIX3lVZa/Dmf/8/EM6MG/oHj+klrGfLhV560s=;
        b=hMM85hAxkJCKa/RQpMb+67ETTuB2GaXQvh/aJrubmEn6PzgQ9e+8CCQ56OfV8+iilb
         zoN6eaOtN8DAQVbhGCv+o488a+AVNQ9wCtlo+E/7iyd0kzWDo0/G07QM7zfOBmWdq/hr
         birDZY+1pPodPGbV3TWlUY/Md0Qpfk57u1DJRe86ZPMjPsYIWXgy1j/H5yTpbm0oPzLe
         o7CWjuh7NIS9Cru/4zQf1PWt5EoePpM0KcCpy1IaiDEJ4BCrVSKSKdN2YIAUw22BBlzE
         ZSfYpf3m4BnY0PrQlpOsQUDuPFSeU4O+jJNo/7xIr3rDj/jmleL9sS98IhMQWraLec1x
         N09g==
X-Gm-Message-State: APuU4Z/WBgCFVAJ7Y5c+DucHnFJhBZ7Q0GVyZMWqSfpRHAFgHpeNnip/
	y8gL1wbkugxBhKnHkxoyekKfM/zWXcyejt971J7XHAOWzybQZg0qXsOzUO6KRxh3
X-Gm-Gg: AZFdTZedwjB9Bp8iQ1MbvCxbii1GML3ohYpJ5zFL9Z/cx4ww9oLD/4C8noekJ0rhq55
	RKg4NR3RRP5VWckrkGvrMycdqLIVJdCR7SFxP61c2Tr1Pj/alFPsO/u+GJ7CSnB46dFE+HO4+Wl
	E+LCE4FRqObxGNAQyaKByMfkWdS0UMqnIXAddqGC1ug7FXSqlx39QferySUkr3wY+ysb/pkgdiv
	5yLrTUJXj58JdfHj7FIYLJvB3NjDkPYkXZcRWvxHUp4bPjNPb7OPWddi3U60eJFN7y9eITDFpTg
	Rhhn/ulhIpwl/y7P1sMr+s0pDAgHdP6SKauau7qUlxiGhOGUMzu2xCWzmu64dNJfPQ5l1TpU+b0
	I+usOxJ/Ds5Q7Q14LQhkofHycN5fkmJVAVmv/vbs/y8M1kWCeQjRz7WanzQTG7rZYrXPkVBsuYs
	aD15Uls8I/WIWBC6TipO/2oU/0H3pMYugKxCEBll57ngY8M49uw7jS7GUsvvocdocH6o+Zx2yX6
	VOntvQpR7CVnreTdva0Z+9L2F+KYSsRbxeiXCGCKlUv+Ocq7e4tb5w9L2zmDkz5oSU7REkMlfdB
	aSnEuKyxOSkJhXaZbpF+VWiZiy0M/HuHFhj5RWTCNSSX+9YXAbeIQklj3bJAfDvEl5Y1hFOpQQL
	CUJ9ZyDTSr5zxdn0P66dm/shM3kZfM8hwgftxQmJvBB7rop5dgMCizG95tCelEhzEFJP0s8DJCm
	acg6+6cCexGS/zwANLn7LZV276uE6xCnnAjePrHXmODPeosw==
X-Received: by 2002:a05:620a:26a2:b0:949:a139:2f2a with SMTP id af79cd13be357-94a8268dc31mr447907485a.9.1796410955133;
        Fri, 04 Dec 2026 11:02:35 -0800 (PST)
Received: from fedora (ec2-52-70-167-183.compute-1.amazonaws.com. [52.70.167.183])
        by smtp.gmail.com with ESMTPSA id af79cd13be357-94a7f4f627esm297476585a.33.2026.12.04.11.02.34
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 04 Dec 2026 11:02:34 -0800 (PST)
From: Stephen Smalley <stephen.smalley.work@gmail.com>
To: selinux@vger.kernel.org
Cc: plautrba@redhat.com,
	omosnacek@gmail.com,
	jason@perfinion.com,
	jwcart2@gmail.com,
	cahu@suse.de,
	Stephen Smalley <stephen.smalley.work@gmail.com>
Subject: [PATCH 2/2] sandbox.8: document -Y and the -X/-Y combination
Date: Fri,  4 Dec 2026 13:58:50 -0500
Message-ID: <20261204185849.18343-4-stephen.smalley.work@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261204185849.18343-2-stephen.smalley.work@gmail.com>
References: <20261204185849.18343-2-stephen.smalley.work@gmail.com>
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

Fixes: 157c7647e785 ("sandbox: drop wayland app test")
Signed-off-by: Stephen Smalley <stephen.smalley.work@gmail.com>
---
 sandbox/sandbox.8 | 8 +++++++-
 1 file changed, 7 insertions(+), 1 deletion(-)

diff --git a/sandbox/sandbox.8 b/sandbox/sandbox.8
index 095b9e27..70e4c02e 100644
--- a/sandbox/sandbox.8
+++ b/sandbox/sandbox.8
@@ -3,7 +3,7 @@
 sandbox \- Run cmd under an SELinux sandbox
 .SH SYNOPSIS
 .B sandbox
-[\-C] [\-s] [ \-d DPI ] [\-l level ] [[\-M | \-X]  \-H homedir \-T tempdir ] [ \-R runuserdir ] [\-I includefile ] [ \-W windowmanager ] [ \-w windowsize ] [[\-i file ]...] [ \-t type ] cmd
+[\-C] [\-s] [ \-d DPI ] [\-l level ] [[\-M | \-X [\-Y]]  \-H homedir \-T tempdir ] [ \-R runuserdir ] [\-I includefile ] [ \-W windowmanager ] [ \-w windowsize ] [[\-i file ]...] [ \-t type ] cmd
 
 .br
 .B sandbox
@@ -86,6 +86,12 @@ Default to /usr/bin/openbox.
 Create an X based Sandbox for gui apps, temporary files for
 $HOME and /tmp, secondary Xserver, defaults to sandbox_x_t
 .TP
+\fB\-Y\fR
+Run a native Wayland application within the sandbox.  Together with
+\-X, the application is given the Wayland session instead of the
+sandbox X Server.  Without \-Y, applications under \-X get the
+sandbox X Server even if they link against a Wayland library.
+.TP
 \fB\-d\fR \fB\-\-dpi\fR
 Set the DPI value for the sandbox X Server. Defaults to the current X Sever DPI.
 .TP
-- 
2.56.1

