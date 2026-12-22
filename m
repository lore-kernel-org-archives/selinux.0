Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=94.130.186.121
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797967188;
	b=aBifYNyFnyiMi41G/9IN+FJ5zuW30TRiWRKK/ZBEyvZBh4nTAkbQjd4Hkm9+l1KXz9Fs
	 xFcvygUcxlG/ts8Ig7lET6XLgcXQJ8wJoNjjFex4kuGz1nE0XCf+pjiNCl3FqwbiH0/TY
	 jIsl38rMZN5WGvZohOHahGFm01XZgTo7OsCHSQsbGZby3guw7+MAZ87INXFUI4qGK1RQU
	 55zdyazTC73zOdD4UQ4t4uavloKlOm5qkKlp3JZYrY0CAAc4V30MWjOWGqmK6tEM+x1x4
	 CbyB+4Kgjuv07teK3ZAdwS0JrLov/83vREfbLjeIT851PLpvHJEHzmdCDv6Ydb95d1w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797967188;
	h=DMARC-Filter:Received:DKIM-Signature:DKIM-Signature:Received:
	 Received:From:To:Cc:Subject:Date:Message-ID:In-Reply-To:References:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=8VAk8lRRcHIOr9Oz2hQfU1wz73jOvs01plAVMIHmnb0=;
	b=mp/KyecRZAnC5aiHZm+HgotLjAPJCk/Y/R40eCakNAwhx7cnzzqi+arLxJVDKXmd8DDa
	 vBbhpLa+UQrJSwn+61vrUnUx70jRiNHosUd6WgchErI0eAMYYkzpUNXEMBgQTEy2ljxXF
	 zcr3vGn8YMc01xQ3FsGTWmllFZHUhUpcZEomLQkzFA7QrfqIhHwKNKs96b2mfwnyD+Mes
	 XcAELlcsWUAcQf+qf5SfJyyPRD8Q+eoXFsAaA29Q9O0Uh0PzbMrjcKb/NtW7gOUsiGHj5
	 S7PSi3jSYdAcc/f2LFMXo+OGrpbCrTfDBianZASoN0oT30Y+ccVYZNHgRuJWy78E9Tg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=hardeman.nu;
	spf=pass smtp.mailfrom=hardeman.nu;
	arc=none smtp.remote-ip=94.130.186.121
Received: from thor.hardeman.nu (thor.hardeman.nu [94.130.186.121])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E44C7606A336
	for <selinux@vger.kernel.org>; Tue, 22 Dec 2026 19:19:45 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E44C7606A336
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=hardeman.nu
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=hardeman.nu
Received: from thor.hardeman.nu (thor.hardeman.nu [IPv6:fd27:2a41:8fcb:2::f])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (2048 bits) server-digest SHA256
	 client-signature ECDSA (secp384r1) client-digest SHA384)
	(Client CN "thor.hardeman.nu", Issuer "Hardeman Internal Mail Relay CA" (verified OK))
	(Authenticated sender: nullmailer@mil.hardeman.nu)
	by thor.hardeman.nu (Postfix) with ESMTPSA id 4jv4gs00kzzFpgP;
	Tue, 22 Dec 2026 20:19:36 +0100 (CET)
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=hardeman.nu;
	s=202611-ed25519; t=1797967177;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=8VAk8lRRcHIOr9Oz2hQfU1wz73jOvs01plAVMIHmnb0=;
	b=+hktQLmW1sO/EnxM1Z1+rA/zmwUZH6PTHO9Ztdn8TMSItCDeWEBfkqnD+rh5FB9+lwDhbe
	YsAQUugYQfzMuqCA==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=hardeman.nu; s=202611-rsa;
	t=1797967177;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=8VAk8lRRcHIOr9Oz2hQfU1wz73jOvs01plAVMIHmnb0=;
	b=Bmw+dvx84l7kh1TBUHR4M7k6mOzaRteTokcruJi+c6IBXCezYaxMXz+Z3ktdb/adAaDmCh
	vYUZfaGB25zBvI7I381v/66hk37Vpg397iSICHP7XJmg2pbcksJl/qpx8tHoQY7FQoTHFX
	Y/7BEsyp+TZwVr4I24Bx6p/8kGRzXMpGlLphYA+5LOjji7RaxJuLICNG968L9T8j4OQ5qp
	XutsucWu3Mz+ssoEA/MlobVh0n5qfXZstz2SZulUZVVudiR4zlNJO37H/nYJW53gwyX1RF
	EFE4dFQpW9zeRwnyW0TK0drZjBsfRYYjuavSuM022VOdtcrrG8/AqWcTQZaUUg==
Received: from mil.hardeman.nu ([fd27:2a41:8fcb:2::f])
	by thor.hardeman.nu with ESMTPSA
	id UKwgOUjNKmsNSzcAWTs42w
	(envelope-from <david@mil.hardeman.nu>); Tue, 22 Dec 2026 20:19:36 +0100
Received: (nullmailer pid 120174 invoked by uid 2002000001);
	Tue, 22 Dec 2026 19:19:35 -0000
From: =?UTF-8?q?David=20H=C3=A4rdeman?= <david@hardeman.nu>
To: selinux@vger.kernel.org
Cc: Stephen Smalley <stephen.smalley.work@gmail.com>, =?UTF-8?q?David=20H=C3=A4rdeman?= <david@hardeman.nu>
Subject: [PATCH v3 3/3] libselinux: count each file system on its own in a mass relabel
Date: Tue, 22 Dec 2026 20:19:30 +0100
Message-ID: <20261222191930.120121-4-david@hardeman.nu>
In-Reply-To: <20261222191930.120121-1-david@hardeman.nu>
References: <20261222191930.120121-1-david@hardeman.nu>
X-Mailing-List: selinux@vger.kernel.org
List-Id: <selinux.vger.kernel.org>
List-Post: <mailto:selinux@vger.kernel.org>
List-Help: <mailto:selinux+help@vger.kernel.org>
List-Subscribe: <mailto:selinux+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:selinux+unsubscribe@vger.kernel.org>
List-Owner: <mailto:selinux+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

setfiles sets SELINUX_RESTORECON_MASS_RELABEL for all pathnames if one of
them is "/", so in "setfiles -p spec / /boot /home", which fixfiles runs
without -M, the progress of each file system is compared with the total of
all of them, and the percentage of each ends far below 100%.

With SELINUX_RESTORECON_XDEV the walk doesn't leave the file system, so
prefer the number of used inodes of that file system if pathname is the
root of a mount. The total of all file systems is still used without
SELINUX_RESTORECON_XDEV (e.g. "restorecon -R /"), and for file systems
that do not report inode counts.

Suggested-by: Stephen Smalley <stephen.smalley.work@gmail.com>
Signed-off-by: David Härdeman <david@hardeman.nu>
---
v3:
- new patch

Tested with "setfiles -n -p spec / /mnt/a /mnt/b" (ext4). The last
percentage printed before the final 100.0% line:

            before   after
  /          75.1%   98.5%
  /mnt/a      6.8%   94.3%
  /mnt/b      5.7%  100.0% (each file hard linked twice)

 libselinux/src/selinux_restorecon.c | 26 +++++++++++++-------------
 1 file changed, 13 insertions(+), 13 deletions(-)

diff --git a/libselinux/src/selinux_restorecon.c b/libselinux/src/selinux_restorecon.c
index 733976d4..633d06cd 100644
--- a/libselinux/src/selinux_restorecon.c
+++ b/libselinux/src/selinux_restorecon.c
@@ -1826,24 +1826,24 @@ static int selinux_restorecon_common(const char *pathname_orig,
 	}
 
 	/*
-	 * Show a percentage for a mass relabel, and also when the walk starts
-	 * at the root of a mount and stays on that file system (e.g. fixfiles
-	 * -M, which relabels each file system through a bind mount). The
-	 * total is then the number of used inodes of the file system. That is
+	 * Show a percentage when the walk starts at the root of a mount and
+	 * stays on that file system (e.g. setfiles, also when fixfiles -M runs
+	 * it on a bind mount), and for a mass relabel. In the first case, the
+	 * total is the number of used inodes of the file system. That is
 	 * only an estimate: too high if the mount is a subtree of the file
-	 * system or if files are skipped, too low with many hard links. File
-	 * systems that do not report inode counts keep showing the number of
-	 * files processed.
+	 * system or if files are skipped, too low with many hard links.
+	 * Otherwise, a mass relabel uses the total of all file systems, and
+	 * anything else keeps showing the number of files processed.
 	 */
 	if (state.flags.progress) {
-		if (state.flags.mass_relabel)
-			progress_total = efile_count;
-		else if (state.flags.set_xdev && S_ISDIR(sb.st_mode) &&
-			 state.sfsb.f_files > 0 &&
-			 state.sfsb.f_files >= state.sfsb.f_ffree &&
-			 is_mount_root(top_fd, &sb))
+		if (state.flags.set_xdev && S_ISDIR(sb.st_mode) &&
+		    state.sfsb.f_files > 0 &&
+		    state.sfsb.f_files >= state.sfsb.f_ffree &&
+		    is_mount_root(top_fd, &sb))
 			progress_total =
 				state.sfsb.f_files - state.sfsb.f_ffree;
+		else if (state.flags.mass_relabel)
+			progress_total = efile_count;
 	}
 
 	/* Skip digest on in-memory filesystems and /sys */
-- 
2.47.3

