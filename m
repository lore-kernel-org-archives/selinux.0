Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=94.130.186.121
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797616947;
	b=Aq3baADGtaJmjaG8ErKjVTQSpoYyMiLCmW89G5SxYC3lEfaZRfDJtvxoAymjxjHyX4ec
	 CoG+65eP5ALYnyQsv7WkDQjqsxrYFvWj2B/QJjsaJesis/cwKbec/rNolnoxtDyc7TWAD
	 SYZP56QcQygbZ2h78UNkMYMF/+jKd8TKCq9Buix8hwheLD3QFd/ThrdUzrbsFEBp5p2vE
	 8Kyrde7FdQXVNs3PyE+b9PE58uIHJn2sKXUAyXePB1z+o908rOtqyR3L3GQBhEWMArLIK
	 kVcZEHa0NgCWIM8nZ6zsAx8sqPWtT+sKsOCDEsnPTl0kHaXZjEPExFB1ACwhFw3uzOg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797616947;
	h=DMARC-Filter:Received:DKIM-Signature:DKIM-Signature:Received:
	 Received:From:To:Cc:Subject:Date:Message-ID:In-Reply-To:References:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=iKQxQU1unbk7gh6Pu6yG82tJHYpcyMrna0nKJ6Jq8D8=;
	b=E9BHUlAJpeEhHQrrkdVsJv+chIv1N3f0Sao2C3b3R5dXg3rnKmQLOI3VfOZUvbzD0UXT
	 NdHmJiU7UGJ4gpUn1iV7F8Qwl/HWUcOHMPUev+HMiVk8ZT2TcQjp1jGA+pbzW/Be8JDmP
	 yKtAHyST7gmhXCHBRXrHsl3IbENIMXj5IAer5Ia2qDXNWIwtgXy86TUZgYZo9qOAwR55o
	 L3aJT9NUmLuvqxSYvU7gBAE5B8zSP0UOSG/+NGRaqKKeJ2KcBvXzMzpS2ggfvc6z9fHFu
	 rRF8hsk+0GUcmY9cpZgZkcTNzbGRi+wWhTWTawXe2MZSKmeNAxlDENggGsvBeHWXILA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=hardeman.nu;
	spf=pass smtp.mailfrom=hardeman.nu;
	arc=none smtp.remote-ip=94.130.186.121
Received: from thor.hardeman.nu (thor.hardeman.nu [94.130.186.121])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C95C2606A339
	for <selinux@vger.kernel.org>; Fri, 18 Dec 2026 18:02:26 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C95C2606A339
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=hardeman.nu
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=hardeman.nu
Received: from thor.hardeman.nu (thor.hardeman.nu [IPv6:fd27:2a41:8fcb:2::f])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (2048 bits) server-digest SHA256
	 client-signature ECDSA (secp384r1) client-digest SHA384)
	(Client CN "thor.hardeman.nu", Issuer "Hardeman Internal Mail Relay CA" (verified OK))
	(Authenticated sender: nullmailer@mil.hardeman.nu)
	by thor.hardeman.nu (Postfix) with ESMTPSA id 4jrb8d0tZGzFpbm;
	Fri, 18 Dec 2026 19:02:25 +0100 (CET)
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=hardeman.nu;
	s=202611-ed25519; t=1797616945;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=iKQxQU1unbk7gh6Pu6yG82tJHYpcyMrna0nKJ6Jq8D8=;
	b=xVhTi4d84gdSFz9FiaX+Bzwy20YQJXWIulX59ln9QbYJ4JfN0PvrESfxRnHGIV8kLHqWT6
	/FYWSwoYqL1RVKCw==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=hardeman.nu; s=202611-rsa;
	t=1797616945;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=iKQxQU1unbk7gh6Pu6yG82tJHYpcyMrna0nKJ6Jq8D8=;
	b=Vb9UyV75Mjh+XE+x4E1CB0OaYhSTt6T98SmGnuJaBp4WGEZN2LLCX5gz1Byihm+m5Y6QwU
	4eJdguM6LXi77FwRD5a2xPkq+8IQ7PWkVILBlPmEvUMVI017SYtEHI9lXne54IOXmDPXpL
	Y5TMCayVQACnbrbqbVroQdxkOqofyC4ANY0yzLClYz/vk/rB+CFZ//IkCRS+JZ4tNhmLfJ
	UBiX2oPXjq6OPaylQeJaFaC3YCLc8Sbe8N17REa7lf32njU12JyK3iPtoAoHrCTrGieoIS
	P+exCzmRXszMnpZq8V8SYRaFNurmrG5if04AuX+D8qG4yCrpyY/BBQK9iFQKdA==
Received: from mil.hardeman.nu ([fd27:2a41:8fcb:2::f])
	by thor.hardeman.nu with ESMTPSA
	id UGIRBTF1JWtc9DUAWTs42w
	(envelope-from <david@mil.hardeman.nu>); Fri, 18 Dec 2026 19:02:25 +0100
Received: (nullmailer pid 37085 invoked by uid 2002000001);
	Fri, 18 Dec 2026 18:02:23 -0000
From: =?UTF-8?q?David=20H=C3=A4rdeman?= <david@hardeman.nu>
To: selinux@vger.kernel.org
Cc: =?UTF-8?q?David=20H=C3=A4rdeman?= <david@hardeman.nu>
Subject: [PATCH 2/2] fixfiles: show which file system is being relabeled with -M
Date: Fri, 18 Dec 2026 19:02:12 +0100
Message-ID: <20261218180213.37061-3-david@hardeman.nu>
In-Reply-To: <20261218180213.37061-1-david@hardeman.nu>
References: <20261218180213.37061-1-david@hardeman.nu>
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
more than one, e.g. "relabeling /home (2/3)", in the same form as the
existing "<command>ing <mount points>" line.

Signed-off-by: David Härdeman <david@hardeman.nu>
---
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

