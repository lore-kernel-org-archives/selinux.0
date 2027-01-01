Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.82.52
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798818848;
	b=Hjxvt3QHE4HGHfeHcZk8xAw6YqzJOwVz8dp1UJnGbXOg54PsGOZa3UBJ8R81q8KFAJtQ
	 CAm4lyHYXxf80EdU+arlf7AXcJKmzig+eg+mO7W5DmkusV/1sIIj7+3pxX09kv3hu3vAk
	 DblkIrBDe8as7qUgHoJ/1XpgMb4JgMwbmKF+II7n343ipm+lyO7bi3M3ePb3DZKNmH3Ir
	 WfHNPciDyauBlWoKGtbSV5r6UPHmJZPY8HcH9iRy6FRJyi5GocfxJxv+FDVqpLpY8MN7R
	 L9Ba0tWjlAi0WVA0l+ue7LEPvijXKtNO9+4i/5h+9xlmdqlVvLNc+0/rAj04qfUeLNA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798818848;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:MIME-Version:From:Date:
	 X-Gm-Features:Message-ID:Subject:To:Content-Type;
	bh=ese1kgVETF+0Y7hWCsuDMEI+DvI0/6G9DdNnM0Kh44c=;
	b=3XC/oi75jC/RnzrtvwBV2+cxxT34LV4OSCl8VYHXBhSVYsXrfdEKH8ABd80/95wop2oh
	 wv6OhltzQM7HDRmUGr2znJeoayOCnvCp2Jll4m3os0QQCG3hbQfb/GTRZtb2xWJOTg6ze
	 PDJjl4cLY2OJ0CcOn4N7b/0ebv2WLg9QRLFXGBYQH8eTAQIQgJ/fyQQaZDhZzrte2XNKr
	 5SPGLEmNGP+CVbjkeQcqLvxpiNjPMdJsuZ6sTB0/m1tGXFb1wvaOf9d8cWRaq8uT1aSs/
	 ziiICzZXy/S2fljATwuQyG1aH7/R98xABFQB1UmRqiku4pkNXURFYvWdxKwhgKz18wQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=NnIe8cmC;
	arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.82.52
Received: from mail-dl1-f52.google.com (mail-dl1-f52.google.com [74.125.82.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5A115606A31F
	for <selinux@vger.kernel.org>; Fri,  1 Jan 2027 15:54:08 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5A115606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=NnIe8cmC
Received: by mail-dl1-f52.google.com with SMTP id a92af1059eb24-1bd2ee5cfbdso14259300c88.0
        for <selinux@vger.kernel.org>; Fri, 01 Jan 2027 07:54:08 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798818847; cv=none;
        d=google.com; s=arc-20260327;
        b=TqxjyWbQq75LzqrDq5qOT+DnIMGJThEl2QnjzhFCVOrUzQfadlmFhstO2XW3HIj20E
         +7Tgw95CqY4/KwzicK/Z82zueJhlJ59sde9aom7hqXefxoQ77KwgaNNwDEyvD72TcqQw
         HbKLNDSG0oI72r9vaTONHlrKqr0d5Rty9eg8d7TC7BzHMKDMUGG76LedHg7vM3qay6vp
         EtTp8stJK68lLRIjRuRMi7PoQUGdF9f9OQt9vJZgra3V2mUMWHXK2ImiPQzoNvbBxXKp
         3A8HY5Vupakj1N5stklasYyImAZ3Oq1JcKIXmc3KzoNsZJ5UPQqQ2eG3G5jv9sT/Kg4Y
         wN3Q==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=to:subject:message-id:date:from:mime-version:dkim-signature;
        bh=ese1kgVETF+0Y7hWCsuDMEI+DvI0/6G9DdNnM0Kh44c=;
        fh=l2l+BKIhep14i9a5yxIzwDvgNRHYkyJlbYDDp8LiW6o=;
        b=jcNg3Fju5w69vNAUnRuKJb/qm8bzXq8wfpMNEDAEweuVHUccda/C4X4oS+6mTd2yuf
         mkVcca/vYZHdlc/E/kPT5yYJTTjcodACvN1U4rSm9xGrVL0OSBjjBQMW0gGveajYAzHt
         2qfRz0/RuGZsbReswaDGoGwLLv12gJ4oFA3pJYtZrGFt4xVKr8zMxEhL0VuNeUwuE/gs
         EP+IxNkS8sfACQpSrRLAvt1zy5gDDw5SWoTS5x01HKX0+fOARzZdOoN4ClTOKt+Fa5Yn
         X4D3uQdhCdGuQY6HOF5lzUd+fWyhtLI5be8j4ilO6dCxeUZUQ07R7GSLWnrVvsFdEF/4
         yNYg==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798818847; x=1799423647; darn=vger.kernel.org;
        h=content-type:to:subject:message-id:date:from:mime-version:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=ese1kgVETF+0Y7hWCsuDMEI+DvI0/6G9DdNnM0Kh44c=;
        b=NnIe8cmC5o5nJKtr5z8c1mibfYndyvs0uMtSjw9VAlxk81mW6dD5GtQwRtGAS6ADIo
         nzE02eyZbs8sd9LZmOSkHDLfMfVW2G1CT8AYqYBWFp/+M0N69dXjb/GguXtqxGDCHfu/
         Da9+GrYcz+xPRZuUqToL7e+k6enX92NqgqvVPIDrjE5XvjOYQ6ZIgM4VkCnMyELNjkFO
         a0y6o77RZCZNeyAtZcCJLQbY3SAvD32BvThPCfv6vIzPq8R1RQ0pJ3RFILgFwNR8cL7R
         FUZfQ3QK9mQpEMiUjTMc/MUId1LKmVtuL1AFuWKTRTMxgVO7E4pRkqDmEYZHxImJHHG8
         8ruQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798818847; x=1799423647;
        h=content-type:to:subject:message-id:date:from:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=ese1kgVETF+0Y7hWCsuDMEI+DvI0/6G9DdNnM0Kh44c=;
        b=HQYO9mw5MgYOOC4+HcU7j8Z7trifbLwZhndwbqIqjKrFMhxZTP6RozV4QP+Seewh4Y
         Xy9oemgchZiriSfuLFKdnnzgXxXhqkuhojLOKy4vTx+0JO6iiWn3/nNh0T1N/SUyReYH
         gFW3m4j8X0KR0c3qSrOciWXdL0yVc6ihT6najZ735IQuWDzPB4n8F+gz3P+s/h+9nC3g
         cb4odYpPKv/qNLzond4ln+54KIgvrH7JBXVr3jfSYiP+gxg3cn6NRWwQzOaNKd1LAwDM
         0iX94vuXVsyWxt32rGfYCO/0JLnoFUBBkqmBHqZ8rAs9/jz7rCTa6txGVuhAGpmN0fG6
         suBQ==
X-Gm-Message-State: AB4q+uE80oueXSjvYMWLtux7H0jecFE4T4CYxctUkdu+gsCzQ9DUgOIy
	EykOPULPPPGnW8d74tcHvW3CVvtoJdRqGNIbftGRhBOPG3SKk4QfynUyZCIMXfj/E2/Tr4snqgc
	CssEoTS7QHBKFtllqmSoGEXtwIi0fsSvZvyoa2iE=
X-Gm-Gg: AZFdTZeLK7r39fATaP6gyX4R+jbAKKEBOX/GnR3nt+rdwSw7HmDXNO+k7iUziG/wSZW
	XE5GTTyjChtnzzEKF4Q+A96YujmtA5V2zxot3J3u34myHx/oiBtAQzNRwKGC4aEI2v0DwmTylYC
	ZDmouNkzsunkBvgN0GJHgl3UECN7XNl4vU1crew2z1MLO3lnoLiheI2LbanRT7Ek5diAOx+ln/l
	utNEL/j7jP9NWiVOn7jMu6KXGGV+4C6EE3c6VoHRl4sdgrP4fHvIlp+m5wWA3t/TUmx9QHOdUFT
	wAl5jyy03cNzG/IdPEop04qtzfynuUeCPqv75lefkwZW9STgArxGocALyJlZ2xs2XY/tp/1aVBI
	Km1OPe4/bFRoKQN0Joa37uXHgOI6tU4LAAY+mf4haERRzxIY6fVVNZzxpXsNt/egXxmQ3UMBOfT
	GBP/VbD4YIChPlq6wncMKSOlZGPDRYt56qaXP1pDvlpHw=
X-Received: by 2002:a05:701a:8152:10b0:1b7:7bb5:2d6 with SMTP id
 a92af1059eb24-1c9b373473emr36132005c88.3.1798818847388; Fri, 01 Jan 2027
 07:54:07 -0800 (PST)
X-Mailing-List: selinux@vger.kernel.org
List-Id: <selinux.vger.kernel.org>
List-Post: <mailto:selinux@vger.kernel.org>
List-Help: <mailto:selinux+help@vger.kernel.org>
List-Subscribe: <mailto:selinux+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:selinux+unsubscribe@vger.kernel.org>
List-Owner: <mailto:selinux+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
From: Bhavesh Sharma <bhaveshyt.infinity@gmail.com>
Date: Fri, 1 Jan 2027 21:23:54 +0530
X-Gm-Features: Aa3M54oGwSp1kxTLmmdl5tH3I8dXLNdTdQ6oAFAxGUm_Crxg1WJdoUZPAyv6eKE
Message-ID: <CAOxXYB1EHM3HRQhSVjOP+6mgEOwBaU+NTDeJ6Q7D3_Xs=PM9Jw@mail.gmail.com>
Subject: [PATCH] secon: validate --pid arguments instead of unchecked atoi
To: selinux@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

Hi Stephen,

As requested on the GitHub PR, sending the patch inline for review.
GitHub PR: https://github.com/SELinuxProject/selinux/pull/556


The --pid/--pid-exec/--pid-fs/--pid-key options parsed their argument
with atoi() and no validation, so junk became pid 0, trailing
characters were ignored, and negative pids were accepted and used in
/proc/<pid>/attr/... paths. Parse with strtol(), require the whole
argument to be consumed, and require a positive pid.

Signed-off-by: Bhavesh Sharma <bhaveshyt.infinity@gmail.com>
---
 policycoreutils/secon/secon.c | 21 +++++++++++++++++----
 1 file changed, 17 insertions(+), 4 deletions(-)

diff --git a/policycoreutils/secon/secon.c b/policycoreutils/secon/secon.c
index 5cc3d94..0ebc93d 100644
--- a/policycoreutils/secon/secon.c
+++ b/policycoreutils/secon/secon.c
@@ -3,6 +3,7 @@
 #include <stdio.h>
 #include <assert.h>
 #include <errno.h>
+#include <limits.h>
 #include <string.h>

 #define xstreq(x, y) !strcmp(x, y)
@@ -116,6 +117,18 @@ static __attribute__((__noreturn__)) void
usage(const char *name, int exit_code)
        exit(exit_code);
 }

+static pid_t parse_pid(const char *arg)
+{
+       char *end = NULL;
+       long pid;
+
+       errno = 0;
+       pid = strtol(arg, &end, 10);
+       if (errno || end == arg || *end != '\0' || pid <= 0 || pid > INT_MAX)
+               errx(EXIT_FAILURE, "Invalid pid: %s", arg);
+       return (pid_t)pid;
+}
+
 static const char *opt_program_name(const char *argv0, const char *def)
 {
        if (argv0) {
@@ -297,19 +310,19 @@ static void cmd_line(int argc, char *argv[])
                        break;
                case 'p':
                        opts->from_type = OPTS_FROM_PROC;
-                       opts->f.pid = atoi(optarg);
+                       opts->f.pid = parse_pid(optarg);
                        break;
                case 9:
                        opts->from_type = OPTS_FROM_PROCEXE;
-                       opts->f.pid = atoi(optarg);
+                       opts->f.pid = parse_pid(optarg);
                        break;
                case 10:
                        opts->from_type = OPTS_FROM_PROCFS;
-                       opts->f.pid = atoi(optarg);
+                       opts->f.pid = parse_pid(optarg);
                        break;
                case 11:
                        opts->from_type = OPTS_FROM_PROCKEY;
-                       opts->f.pid = atoi(optarg);
+                       opts->f.pid = parse_pid(optarg);
                        break;

                default:
--
2.43.0
