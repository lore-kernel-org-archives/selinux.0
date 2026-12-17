Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.217.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797539521;
	b=viMBGfAM3kHZ4G1BmlggsQKvJBPvX+KR9lmvGdoHTycKJE/7DtJxqKV7GYNBCg0EJSXR
	 5yY3kPRFozNjVJvYzZMWoZLIpNKi9666pIh/OR6PQurntIbLzvvEhnjBBXPWmASxst7ar
	 5p2j79y+6dThG+lcMvhvn+CtTyaCV4aPqjVE8txkhV4YCfZshLTHTONj8hD0bA1Jovmgk
	 LeUd8JoW8NdbsxHJ/xq6Tj82CKOM0DG2UOsv8HyJZMP47UciJHNdWUpyyC7DK3//rn5rX
	 aFCH+SqtFJXagTSuDDNc6oni6/nF9WUFqTnFMNB44/1zdwedVbG50QHx8yNM6gWBXzw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797539521;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=lSzp8AH/WYqfhRedIIeofqm1rnALqfzwLRPhm8wfZ1I=;
	b=Zq+q31aEcZ4ujCm503Uiwp+X0fQbe4hgvjSumsgkUUc04Vdsb3lzPemQmOe9hlUQtbet
	 5aJ697ZyDG3Dyk+lUNjZdbXgL1HnOplSGua/Hl3VC0eT54MIsnMQKB4BzmYHq8u1wL4jo
	 Ls5hzClWGti+0kvFAXkRSvB7l5iJhmm1E4POVCkf21NLt/q9BzzTIrSyweqzz1NRXDT7h
	 FN+z4O6ufTUO5nHL4UlLPbU0TYU7aMzpZVXSUfd9yNioxKMAMWkEgWZ9cWKLAg/q1sbUz
	 nfysHVysRUlJgp1mU8fYX++E0cyn3NIYXpmPsMC/QzHeBNNIrHav7sISrElDIeGVxOw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=lTtiQzTi;
	arc=none smtp.remote-ip=209.85.217.44
Received: from mail-vs1-f44.google.com (mail-vs1-f44.google.com [209.85.217.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4CC01606A31D
	for <selinux@vger.kernel.org>; Thu, 17 Dec 2026 20:32:01 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4CC01606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=lTtiQzTi
Received: by mail-vs1-f44.google.com with SMTP id ada2fe7eead31-7d2bf046ceaso581295137.3
        for <selinux@vger.kernel.org>; Thu, 17 Dec 2026 12:32:01 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797539520; x=1798144320; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=lSzp8AH/WYqfhRedIIeofqm1rnALqfzwLRPhm8wfZ1I=;
        b=lTtiQzTiMjM8DAQEkKti5cWWLBXPhhpu5gD5/NLgGv/kg5V+FucjgvSsTvwizUiuYe
         k7a9As9f3jjO8daNTyIKE3kxUib/6oPVAsQ+zfoToJpB9pISQNITwrI+EHZOgvcS50Rr
         ZZ0HHfIjZpLvSidXYUgJtrh5fo5GIF7w+Z8MJoEj6C+U/98mYj8sWyDJ/5YvJIMw4/H5
         +wknR2t2ZrlkUY8mv5IOaYeaZZuaqzXkWATYgip1KipAE5LLDj6QgFQ/BPvvQbYbkNzq
         PkmYV6QB5Kak6Jy6UtUp6mCZ6Z5OPqTKlFSfp0NAhb+WC8HxlvjCwKUe1Dzo87q4Fevj
         ykNw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797539520; x=1798144320;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=lSzp8AH/WYqfhRedIIeofqm1rnALqfzwLRPhm8wfZ1I=;
        b=Lx6e3+y/k93wTgctA38oJu5CAAhGUb+zSRz5nkhWa2mdZaSh0wsR1PeRaFrvYfuBtt
         UAPC4o8o7GXKcDrpoXzbkdvcSqXWmcRE3U+YAYZRCGlNXc424ALUtzslB3/Os1GEMKU4
         Ieslogzz625eywt4kaKsNf6MuceFxEoacjhPQrRO/35D6hY7MReYLMIwDttljOACDCpf
         9zH+Pl2TB9pQL3/qdfIKy7e31dL3tIKKTF9EnxLRm9f+4mOJOmxH8KZ4QanPInTkN4UB
         csphs6EDqSmSogAdbiRbe3m4S9Tu+pL87ulsEhKQM8Tp/faitQXCCBGQadbAnJo/C792
         KAjQ==
X-Gm-Message-State: AB4q+uHAXk6eiqXpfkpfTtgpifAnOtIqOk4g20Q24jlHMCJNGiInW2/U
	D1lBC4kKR/eBb08o5iNPQ1D58JWa6ujT4N2H39DVHK2OvgoC1JEkhQ3cD7pF+QsQ
X-Gm-Gg: AZFdTZfKQ4ZdJETtGWb9bYXtOZIvor1hvZ1CVs1E7KwCg1TU3HHDeP/nS20rjnfvtBk
	njnz6bbXiz+Aynvbi19Ovab3571KrNpJpEfXudJk6Dkk5+1EqDU6Ul7qRxb90o2C0Rc9xh7gIC7
	KIAFoPbA6gvYS/iobR4MpOksTVGnkpgQHgrJDRLAHN6cRVtIVMeydApcvkj9UrtozW7N5A1146T
	Jkf6gqPAK5rFN8NylRZ15fQwvA0Mu53dnDtTEVztXEu8X22xp8vJI9DQUnfKTdbU05Fmb6fkH+H
	ZU5VZ+qM1O1UB5511Fgs+u2KtgzYVqTmvvFrnOoYNPBoU8p42VNaHltqCE6PCoyTobH+QTGpmQb
	Uwx+x2rmx3bMkXjjFkvokbii9VTwMOuPNHiQJWvkKWCd+3L/JtfvK7cRViR0nmIXcpdDs7W6cpU
	jlevBRyhRV+Q8HTo1tjVzk4KyTjbuytQADU3tJ/qBJ1P7zbgsimXVPN1aGcdBv7bxlGkblD4Y2E
	EzA2EnOpyUGbeNtcwXXYDsOYxFPmY6JOpyCWlSBx8T4Gs6SwdmZhTnoLcW19Et8Mh0lmAXw7+L9
	AIDrGt/wvM3Nmstf/vSiTmV95kX50AFAn/esucnVPW2/gjMT4M6mPhOu5MXGuyRTlOrboqSeJFr
	X5BGXw2SxeepuN9FZ2xF41kIz/snlqMwXYhg7ajdstPiHtkE04GohN7pqJnJ/KoC7YLcffATwXP
	IDkSTwApWTK3nms9SPnumHNpU6QYq7zv8YTlj/UPxVkI3fCVD+4WYY4+WehprhsSuaIVI4
X-Received: by 2002:a05:6102:149a:b0:7d2:7266:2c8a with SMTP id ada2fe7eead31-7dd6c50d519mr1856739137.32.1797539520261;
        Thu, 17 Dec 2026 12:32:00 -0800 (PST)
Received: from fedora (ec2-52-70-167-183.compute-1.amazonaws.com. [52.70.167.183])
        by smtp.gmail.com with ESMTPSA id 6a1803df08f44-9243586fc4dsm52058336d6.41.2026.12.17.12.31.59
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 12:31:59 -0800 (PST)
From: Stephen Smalley <stephen.smalley.work@gmail.com>
To: selinux@vger.kernel.org
Cc: plautrba@redhat.com,
	omosnacek@gmail.com,
	jason@perfinion.com,
	jwcart2@gmail.com,
	cathy.hu@suse.com,
	Stephen Smalley <stephen.smalley.work@gmail.com>
Subject: [PATCH] sandbox: document that processes can outlive the default sandbox
Date: Thu, 17 Dec 2026 15:31:45 -0500
Message-ID: <20261217203145.1943468-1-stephen.smalley.work@gmail.com>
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

Without -M or -X, sandbox gives the command the caller's terminal as
stdin, stdout and stderr and returns as soon as that one process has
exited.  A process that the command forked can stay behind with the
terminal still open, and read what the user types there after sandbox
has returned.

The -M and -X paths do not have this problem since commit 717463e8d514
("sandbox/seunshare: run the sandbox in its own PID namespace"), but
creating a PID namespace takes privilege that sandbox does not have in
the default path.  Finding and killing the leftover processes there
would take a lot of code for little gain: the command can already imitate
a shell prompt while it runs, and the policy may not allow the caller to
kill sandbox_t.  Document the behavior in sandbox.8 and recommend -M for
untrusted applications instead.

Reference: ANT-2026-JEIOPY62
Signed-off-by: Stephen Smalley <stephen.smalley.work@gmail.com>
---
 sandbox/sandbox.8 | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/sandbox/sandbox.8 b/sandbox/sandbox.8
index 70e4c02e8bcd..b65efbdca61c 100644
--- a/sandbox/sandbox.8
+++ b/sandbox/sandbox.8
@@ -14,6 +14,8 @@ sandbox \- Run cmd under an SELinux sandbox
 Run the
 .I cmd
 application within a tightly confined SELinux domain.  The default sandbox domain only allows applications the ability to read and write stdin, stdout and any other file descriptors handed to it. It is not allowed to open any other files.  The \-M option will mount an alternate homedir and tmpdir to be used by the sandbox.
+.PP
+Without \-M or \-X, processes started by the application may keep running, and keep using the terminal, after sandbox exits. Use \-M when running untrusted applications from a terminal.
 
 If you have the
 .I policycoreutils-sandbox
-- 
2.56.1

