Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.222.177
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797455710;
	b=07g/FXOURh2mPllRg2zKUEqbhK704y9UWsOgV6v5pHkeY0upH2VMfzqtFWja3nVPcGGV
	 a3Cd86FL+EFJhYKLb5Hzh06EL0teOi2LtEcOhhsGH2Mt4rq9be9IbEr30h583/sr3BmNV
	 IN39hTY24Wal/Wd6KmMTDUuuj/zs7fxT+0nvMMimjmz6A32MUKalg8PafGM43ZhSno5aj
	 iPf++K4Ttsxfu9imdcTH9iA+f/ylksS/0MlqOMfZIdkcVXpzcrZeJJ/MXHTPJtqJj4igl
	 Chb0fSKoTvJrnPdZ3Vt85EIc6equq4agiokGyYI2a3YYulCLyoAH3rNrsFTK09Gbkag==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797455710;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=y7G1VAzkY29cTgATlZqd41R0+m6f6k4+sros1OFljzg=;
	b=DNMDl/SqTGaVcBE7D2b0dE27I1MS4vl430Uh8qW1HKsqEjTq9H2n+ZV5GhMYDUMqN7d6
	 JBxSIL9tsexHCZMXL6MhsoTl7hffgXezopiAlQPhihYYNUTT2xiiYMIiecEmFQXNgVHQ1
	 NBfVy93lLUmGNSyJutSoXiFeZ7P0ySYqUhMM4eT3WIrgRx42n0JdSoRUfTi0XtZqXmSHi
	 ZFSV5EjKoJnzuUGf0PFP8caBdBlbcs+SEG2toSqzcQvSOtlptFbVAPCMZMkNoLU5fricd
	 epE7AKiLs+o2MCUM2MXvNPpDB5uiqtvJ6p30C1zJsD3XZJZPVLTGpxFLyj5N7sOdTWg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=QtN0FdOV;
	arc=none smtp.remote-ip=209.85.222.177
Received: from mail-qk1-f177.google.com (mail-qk1-f177.google.com [209.85.222.177])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 91CCF606A329
	for <selinux@vger.kernel.org>; Wed, 16 Dec 2026 21:15:04 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 91CCF606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=QtN0FdOV
Received: by mail-qk1-f177.google.com with SMTP id af79cd13be357-94c649bfeb0so9731085a.3
        for <selinux@vger.kernel.org>; Wed, 16 Dec 2026 13:15:04 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797455703; x=1798060503; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=y7G1VAzkY29cTgATlZqd41R0+m6f6k4+sros1OFljzg=;
        b=QtN0FdOVuojtTMtISLhOYADF8gd0OIn4XM36iMFDvCBcPxx/SGHIBZPVoZh00yo8JJ
         3X3pZxo2U+r4+0Y6u5U29B/kkKuaGDbpnG0LgQGufQWvuN4K2GIUa7uvMxd+hipoO67Q
         hTaFXMAwqFje3q+OswtdUBv8LYAqbbYlWhLYZZxynJLl+QDU1GBK3ejSFDj1cPkcQjG3
         3WhCE7WTWxT6wMd6SrmJqGSAzKUeaZQ0HgGGgVx78QbU/bdeYZpqHuQtYH3vjbfinRVJ
         Be+LkpyCXo/IymnmUc7wwYXCKzVe9AhHru7wTq3tdkqb8GmAENQb4G1Svvnv+L4MftlV
         Jy1A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797455703; x=1798060503;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=y7G1VAzkY29cTgATlZqd41R0+m6f6k4+sros1OFljzg=;
        b=wkfeSOLhnvGaQQQEF2yX9FIDaJUaGQ3tye0EFz3eHJnahg018jWne28Mi4j7V8bUnr
         fcr7k28qpafexf66e9BcIlBoE4oODb3yzA/SWS7Iprsd3t5HbIZLouOP1OROYLm2LHWe
         rn3CGUi1uyz/GSee5BNQEp4I+/p3Tn264ajoPWrk2KYz/sF3NdK6CtG1kw89V8dURnCA
         d1zIB+6gsGPjgtAO3Gir7o3u2w59fsVts9L/YTzzzuxdVk7XzBzuC0ap8vpgztOMKjYR
         WenReIdSla5BprChp/ic63jSJvUAy9KXBbQbyQBIK5kaHfOF/TuPjBPbW0T/HE4tUH8x
         7t7Q==
X-Gm-Message-State: AB4q+uEnNT+dI4A6Z9Ol8aOcqSwGFJVtH75RzFy6mZEwrFBRvfpew550
	Ja1Y43/1+iCyajM7sJiNhpD/zSlSa53x4y31QAvZ5J3EkE1dL/tjEx6HpKvUfSgB
X-Gm-Gg: AZFdTZfq61CaRYwyNcFQ+17Ek2KKe9TSvvA0WkeltlL8AJNRs6aAZsVHyAJz8z8Cm+s
	MCe0CbyGA0SjyqhaWyWwAIO2+0xTh3qaFVXwS5RXYiehvd0evjBe7xB+Q31lwOMj/nbXzVdXhdc
	4tz/EmVUMuHxWPBhGjOU/wiUrkrYP8msiXq3oKQpJCisf1Nbhhv6RtX7uleWaynitFrQyz8PK2x
	CXTVtDjO486BHKbbq4Dp99ZYiIDF+wK+QopZ8gfm4szRHpgOH0U7L7B5g/WXSirA1bXLaLpKArT
	NAdq9N/Jv7rFTRQVCccypzQArE8ZBAFLEuBn0cM7fmzv6BWele0wSfwD/HiVAhxwzFIl+uuoXjS
	YeXLkc96QyHeeQg5Tpc1uSwjP3uotYOQd5lGoqLBmTcSiGR1QtfL3WEac6XcZi+Bnzgf6gY6Now
	/D6T6GthVlpb7dOr1TO3JmhE8UxKvWXh2Vs75TBkEHBwo3mHyHeEkPBd0nwvI0CeseK2mJjiqvq
	AdTQVqtttkr76Nk8Y7lIYsTPWhnaCqSdgXl00FAKRTBMs2SSdA2DM5oi0pPNLazKsRq7fkJH6az
	pRMwKDlQM23TqHglXdK2XbMwO0JCkvNaoTbWI/CnZAtALeB7mAne5f8duIjhBhL9sOAuaMQA0iA
	++M+mjr5RzRFzu0hjNRHtB9y+EaGK3Iiony/uaJWccdo6DrZbJewMwd1StaNFtb5/vwZ3TWn88L
	tLYf0SwX/+GgnoylbM1dq0zAV2GVKvnCZ7Er74Te2pYSQ+NDqjL8LLUH3lR6sJy2m3OaQ3IA==
X-Received: by 2002:a05:620a:5389:20b0:949:8d0d:6f66 with SMTP id af79cd13be357-94d80c01986mr463406885a.68.1797455703327;
        Wed, 16 Dec 2026 13:15:03 -0800 (PST)
Received: from fedora (ec2-52-70-167-183.compute-1.amazonaws.com. [52.70.167.183])
        by smtp.gmail.com with ESMTPSA id 6a1803df08f44-924357d38e0sm28046836d6.15.2026.12.16.13.15.02
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 13:15:03 -0800 (PST)
From: Stephen Smalley <stephen.smalley.work@gmail.com>
To: selinux@vger.kernel.org
Cc: plautrba@redhat.com,
	omosnacek@gmail.com,
	jason@perfinion.com,
	jwcart2@gmail.com,
	cathy.hu@suse.com,
	Stephen Smalley <stephen.smalley.work@gmail.com>
Subject: [PATCH] newrole,libselinux: document the purpose of securetty_types
Date: Wed, 16 Dec 2026 16:14:47 -0500
Message-ID: <20261216211447.1219571-1-stephen.smalley.work@gmail.com>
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

newrole -l checks the terminal type against securetty_types because it is
about to relabel the terminal to a different level. The kernel does not
control information flow between a pty and its master, so relabeling only
the pty would allow an uncontrolled flow between the two levels.

The check is not meant to restrict from where a user may change levels,
so skipping it when stdin is not a tty is correct: nothing is relabeled
in that case. Say so in a comment and in the man pages, since the check
has been mistaken for such a restriction. Also advise against listing pty
types if the system uses MLS and this flow is not acceptable.

No functional change.

Reference: ANT-2026-CS7FDNYM
Signed-off-by: Stephen Smalley <stephen.smalley.work@gmail.com>
---
 libselinux/man/man5/securetty_types.5 |  6 +++++-
 policycoreutils/newrole/newrole.1     | 28 +++++++++++++++++++++++++--
 policycoreutils/newrole/newrole.c     | 11 +++++++++++
 3 files changed, 42 insertions(+), 3 deletions(-)

diff --git a/libselinux/man/man5/securetty_types.5 b/libselinux/man/man5/securetty_types.5
index ac33a725b2f1..f90e2768c2be 100644
--- a/libselinux/man/man5/securetty_types.5
+++ b/libselinux/man/man5/securetty_types.5
@@ -18,7 +18,11 @@ Where \fI{SELINUXTYPE}\fR is the entry from the selinux configuration file \fIco
 .BR selinux_check_securetty_context "(3) reads this file to determine if a context is for a secure tty defined in the active policy. "
 .sp
 SELinux-aware applications such as
-.BR newrole "(1) use this information to check the status of a tty. "
+.BR newrole "(1) use this information to check whether a tty may be relabeled to a different level. "
+.sp
+The kernel does not control information flow between a pseudo-terminal and its master, so relabeling a pseudo-terminal to a different level allows an uncontrolled information flow between the two levels. If the system uses MLS and this flow is not acceptable, pseudo-terminal types should not be listed.
+.sp
+This file is not intended to restrict from where a user may change levels; that is determined by the SELinux policy.
 .
 .SH "FILE FORMAT"
 Each line in the file consists of the following entry:
diff --git a/policycoreutils/newrole/newrole.1 b/policycoreutils/newrole/newrole.1
index b1e94c93eacb..a98a2ff2d6ee 100644
--- a/policycoreutils/newrole/newrole.1
+++ b/policycoreutils/newrole/newrole.1
@@ -78,6 +78,29 @@ or
 .B --version
 shows the current version of newrole
 .SH CAVEATS
+If standard input is a terminal,
+.B newrole
+relabels it for the new context.
+With
+.BR \-l ,
+this is only done for terminals whose type is listed in
+.BR securetty_types (5);
+on any other terminal
+.B newrole
+exits with an error.
+The kernel does not control information flow between a pseudo-terminal and
+its master, so relabeling a pseudo-terminal to a different level allows an
+uncontrolled information flow between the two levels.
+If the system uses MLS and this flow is not acceptable, do not list
+pseudo-terminal types in that file.
+.PP
+This check only protects the relabeling of the terminal.
+It is not intended to restrict from where a user may change levels, and it
+does not apply if standard input is not a terminal, since no terminal is
+relabeled in that case.
+Whether the level change itself is allowed is determined by the SELinux
+policy.
+.PP
 If the caller has a controlling terminal, the new shell or command
 shares it.
 On systems that permit the
@@ -144,7 +167,7 @@ overrides the default configuration provided by the vendor in
 .I /etc/selinux/{SELINUXTYPE}/contexts/securetty_types
 .TP
 .I /usr/lib/selinux/{SELINUXTYPE}/contexts/securetty_types
-Contains securetty types authorized for level changes. The file in
+Contains the types of terminals that may be relabeled to a different level. The file in
 .B /etc
 overrides the default configuration provided by the vendor in
 .BR /usr/lib .
@@ -158,7 +181,8 @@ overrides the default configuration provided by the vendor in
 .BR /usr/lib .
 .br
 .SH SEE ALSO
-.BR runcon (1)
+.BR runcon (1),
+.BR securetty_types (5)
 .SH AUTHORS
 .nf
 Anthony Colatrella
diff --git a/policycoreutils/newrole/newrole.c b/policycoreutils/newrole/newrole.c
index 5e0aa57fcfc5..a81c35866734 100644
--- a/policycoreutils/newrole/newrole.c
+++ b/policycoreutils/newrole/newrole.c
@@ -950,6 +950,17 @@ static int parse_command_line_arguments(int argc, char **argv, char *ttyn,
 						  "specified\n"));
 				return -1;
 			}
+			/*
+			 * Only relabel a tty to a new level if its type is
+			 * listed in securetty_types.  The kernel does not
+			 * control information flow between a pty and its
+			 * master, so relabeling only the pty would allow an
+			 * uncontrolled flow between the two levels.  This
+			 * is not intended to restrict where newrole -l may be
+			 * run from: if ttyn is NULL, relabel_tty() relabels
+			 * nothing and there is nothing to check.  Policy
+			 * controls the level change itself.
+			 */
 			if (ttyn) {
 				if (fgetfilecon(STDIN_FILENO, &tty_con) >= 0) {
 					if (selinux_check_securetty_context(
-- 
2.56.1

