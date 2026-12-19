Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=94.130.186.121
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797688298;
	b=cLgyAqvk1hnOlJp0ppySu8CnqgSLEqqQ3lYUg1aTOgmmXHhKUIUPSq4+XmoXltCTX8xs
	 VkaQ1nvBRbyhWTwsMlhdc7qfp66HJYzPTnVJ60K4zP5ydeNBoDiHxVty/Vsc88zGV094s
	 gv6wWhDKMrelsQsgBkG178EqkjBgq6ncGQ3vM0tKXaDzvwux2UwAoU9nEpoMyCvkNBD/7
	 0saQDgJksoc90OYPfGKA1xdVDcvbT81VnhrTLz6hWxtxBH/pe5I7ZXmpt7zgeX1DmG1Rx
	 SrSyi6r2fhHK2j/doZkMMF/UJN1Is449jygre3x4+pNhnsczctVq9O2oGflsadpaE4Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797688298;
	h=DMARC-Filter:Received:DKIM-Signature:DKIM-Signature:Received:
	 Received:From:To:Cc:Subject:Date:Message-ID:In-Reply-To:References:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=vFA8h3EEW+HLJhsH4z+4plqz1YUOqcENkg4KB7GZokM=;
	b=BWl4KrXt6+UngJ3NfVSKAk6gMdncKUQe2hpBoFNhII4BJ3jTds5tR2evJylelbEqxGo9
	 MESACb8wDlNRwD7QZfsrEo+oArx+KQFd9MQBKSD3/dogdVZL0YbMevhvgEGk8m5jRQXh4
	 lre5aHyuFW9W9hd9FVHT5agajfpvSiLBdbMQ3sfltDSw7ezG9CcHRciPkdrPfsD+Ir+Ko
	 Ok8fDZ61VT9xzy5PdoT2iF35UNxk8y5bPLnRpTCEkd6+y0wkNAI+sQrdYOTHnjGdrcKsa
	 CXckcbqcki+xuvB8NV8XpoHt5l9kUhikRUh6sdvz7FmDqxNVPpKkq16r7k0kudz28Zg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=hardeman.nu;
	spf=pass smtp.mailfrom=hardeman.nu;
	arc=none smtp.remote-ip=94.130.186.121
Received: from thor.hardeman.nu (thor.hardeman.nu [94.130.186.121])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 43278606A32F
	for <selinux@vger.kernel.org>; Sat, 19 Dec 2026 13:51:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 43278606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=hardeman.nu
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=hardeman.nu
Received: from thor.hardeman.nu (thor.hardeman.nu [IPv6:fd27:2a41:8fcb:2::f])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (2048 bits) server-digest SHA256
	 client-signature ECDSA (secp384r1) client-digest SHA384)
	(Client CN "thor.hardeman.nu", Issuer "Hardeman Internal Mail Relay CA" (verified OK))
	(Authenticated sender: nullmailer@mil.hardeman.nu)
	by thor.hardeman.nu (Postfix) with ESMTPSA id 4js5Xk3VKHzFpm0;
	Sat, 19 Dec 2026 14:51:34 +0100 (CET)
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=hardeman.nu;
	s=202611-ed25519; t=1797688294;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=vFA8h3EEW+HLJhsH4z+4plqz1YUOqcENkg4KB7GZokM=;
	b=lQRyOG/qWCiBHgP20tSuN9q7CsqySNy8X3q617nPLJxI+6fRnnguLDG6HQfu3sYwaAsqc/
	4eQwwj4PKNQT0ABg==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=hardeman.nu; s=202611-rsa;
	t=1797688294;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=vFA8h3EEW+HLJhsH4z+4plqz1YUOqcENkg4KB7GZokM=;
	b=MCx+ddjG/Bgu7/zId1yQJ3EAZOaTcv/sgOKY4z6X2YPUAAq4WFGde/X8Kfm+VlWdOMGf/N
	E/6rQRpWG+zdSnJw11DlqvA26OvooWNgbH3Jgf8RuDFTLLO+PrFjd2Oxs90hwMHVx5Jk2e
	1oFYgi5Y72TNr8Zv3PIh93wJD3jjpG08pHMUe6ddFkI8c3/GaGOS3E6/asnSwDeiBFUOKT
	E+QxXW90uJPwwfkamAt5nAPjE4keLCoGowDXOl1xls+FXl1R6/sG16jaqD+HJ4V5UeaBGH
	ExbpXbPlJftH4l/oAw8aZVUKk/nQmzgz/qc1mIVS0UCGhcq7VIs2uq9utDRqvw==
Received: from mil.hardeman.nu ([fd27:2a41:8fcb:2::f])
	by thor.hardeman.nu with ESMTPSA
	id U0pGG+aLJmuJVTYAWTs42w
	(envelope-from <david@mil.hardeman.nu>); Sat, 19 Dec 2026 14:51:34 +0100
Received: (nullmailer pid 46138 invoked by uid 2002000001);
	Sat, 19 Dec 2026 13:51:33 -0000
From: =?UTF-8?q?David=20H=C3=A4rdeman?= <david@hardeman.nu>
To: selinux@vger.kernel.org
Cc: stephen.smalley.work@gmail.com, =?UTF-8?q?David=20H=C3=A4rdeman?= <david@hardeman.nu>
Subject: [PATCH v2 2/2] fixfiles: show which file system is being relabeled with -M
Date: Sat, 19 Dec 2026 14:51:30 +0100
Message-ID: <20261219135130.46115-3-david@hardeman.nu>
In-Reply-To: <20261219135130.46115-1-david@hardeman.nu>
References: <20261219135130.46115-1-david@hardeman.nu>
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

With -M, fixfiles relabels each file system in turn through a bind
mount, and setfiles -p shows the progress of the current one only. Print
the mount point and its position before each file system when there is
more than one, e.g. "Relabeling /home (2/3)", in the same form as the
existing "Relabeling <mount points>" line.

Signed-off-by: David Härdeman <david@hardeman.nu>
---
v2:
- no code change; commit message example corrected ("Relabeling", as
  printed by fixfiles)

 policycoreutils/scripts/fixfiles | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/policycoreutils/scripts/fixfiles b/policycoreutils/scripts/fixfiles
index 3333567f..936c251d 100755
--- a/policycoreutils/scripts/fixfiles
+++ b/policycoreutils/scripts/fixfiles
@@ -394,7 +394,12 @@ case "$RESTORE_MODE" in
 	    else
 	        # we bind mount so we can fix the labels of files that have already been
 	        # mounted over
+	        local -i fs_index=0
 	        for m in "${FILESYSTEMS_TO_RELABEL[@]}"; do
+	            fs_index+=1
+	            if [ ${#FILESYSTEMS_TO_RELABEL[@]} -gt 1 ]; then
+	                echo "${OPTION}ing ${m} (${fs_index}/${#FILESYSTEMS_TO_RELABEL[@]})"
+	            fi
 	            TMP_MOUNT="$(mktemp -p /run -d fixfiles.XXXXXXXXXX)"
 	            export SETFILES VERBOSE FORCEFLAG DIGESTFLAG THREADS FC TMP_MOUNT m
 	            if type unshare &> /dev/null; then
-- 
2.47.3

