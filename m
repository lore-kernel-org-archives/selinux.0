Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=94.130.186.121
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797967187;
	b=LuB45pdnUHbyLEjlhDx3j0sV8PwWL9+UJepomuZeTyb9u68kIbJPV0AYgcHxZTeqdD7j
	 NVceSP6cJ+N3bIA9ilsz/4QazJwh+SCrF6QZupqNhD41kphEWKpF5R402+fMJIoBa6IG4
	 VMAAYsdhMgoFoLDe+BMAOS1LE1hbJEbWoKKB4B28IYjntgtpss3zwPOEtRb6VMctx5pc5
	 2MCggeIl4jdoWUfRuN8s1RpcxEw0/gCq0eP6cz/B1jIW0GOOUXnYX+SELPGKuzyaz1PL1
	 YU5OJicCTA2fFJCohtqonyAbBk+VT8QfrsvO3X08SKHhhAm0zteSiKb6WYhVw9FiEKg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797967187;
	h=DMARC-Filter:Received:DKIM-Signature:DKIM-Signature:Received:
	 Received:From:To:Cc:Subject:Date:Message-ID:In-Reply-To:References:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=NWjUOX/lNQVZ5hPsFbkguj0+5XYfDUJAHLrqtdPoKHk=;
	b=ZeiwS15ZTtA06FdYACSo0l0bh2bndzUCSUp80Oqw+n/FjLH2nwkemxJXFaR3v0rFuT4r
	 uXpwNqELIeXwQo2EzWQgav6dYQ/5twTUaQH41PfNn4Hb3IdRn0OqtaPcjWQSNRbFd3Dc/
	 Fr7M7BSNp2mahDx/no5Oz7spE8tu9rMwvPqoCuPkSIlhH+J1N51JAEMCh8ZgNwj+67B1N
	 Bd77jHY3aKi1Tn9R7tascHjgWTYFBaTRwECrEodZQ4NbQY09/bCjhujW4c7Qjvgq7AX5m
	 DJ78+XClobqxk9Gxao+tz1GHwUuHMH6MdI8dJ+1rC4tfMjJeuPGQDdDhs0Ws+20ghKA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=hardeman.nu;
	spf=pass smtp.mailfrom=hardeman.nu;
	arc=none smtp.remote-ip=94.130.186.121
Received: from thor.hardeman.nu (thor.hardeman.nu [94.130.186.121])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E45CD606A337
	for <selinux@vger.kernel.org>; Tue, 22 Dec 2026 19:19:45 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E45CD606A337
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=hardeman.nu
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=hardeman.nu
Received: from thor.hardeman.nu (thor.hardeman.nu [IPv6:fd27:2a41:8fcb:2::f])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (2048 bits) server-digest SHA256
	 client-signature ECDSA (secp384r1) client-digest SHA384)
	(Client CN "thor.hardeman.nu", Issuer "Hardeman Internal Mail Relay CA" (verified OK))
	(Authenticated sender: nullmailer@mil.hardeman.nu)
	by thor.hardeman.nu (Postfix) with ESMTPSA id 4jv4gs3RsCzFpm0;
	Tue, 22 Dec 2026 20:19:37 +0100 (CET)
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=hardeman.nu;
	s=202611-ed25519; t=1797967177;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=NWjUOX/lNQVZ5hPsFbkguj0+5XYfDUJAHLrqtdPoKHk=;
	b=HfuoTN+g89ReuYGiNzomaDy74U9Ng0dyixn2MCjSHubXXhPA1AKkCe9fm/F7ynlUFK6/UZ
	IGpvGoa4YjiaN5Dw==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=hardeman.nu; s=202611-rsa;
	t=1797967177;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=NWjUOX/lNQVZ5hPsFbkguj0+5XYfDUJAHLrqtdPoKHk=;
	b=F7xSxurjseSvH4oqXgGOUjXVfrQhAT5j4Ia7VBZxUlTWXoqliRHqWq6LtIIp95m29Y00E5
	sP4zS/fgxHaar4hX0h3E5bOll44P6DYuk4plh8EP3cBVrGcG54MpqlJBwY1p9iHgCvRjbt
	GhXIt6sbyL9faFK8fSRu6vcy/6H4qUddFKcQvFF4zkQkyRV1SlSFKp7juTl5d2hWhk8ETn
	dAF9Yasvf1qVNOWWiZxGSqQcIOrtsJHbJp1xQMuaKCPeJqixHzGBZeoLtDF/D3Upm+xX5I
	M3itrDF38a7jteJMnVmcxdcwhxBMQkeAQAaSIUjh/jXPc3lgc/phxsYoFzzcgA==
Received: from mil.hardeman.nu ([fd27:2a41:8fcb:2::f])
	by thor.hardeman.nu with ESMTPSA
	id ksiSGknNKmsTSzcAWTs42w
	(envelope-from <david@mil.hardeman.nu>); Tue, 22 Dec 2026 20:19:37 +0100
Received: (nullmailer pid 120168 invoked by uid 2002000001);
	Tue, 22 Dec 2026 19:19:35 -0000
From: =?UTF-8?q?David=20H=C3=A4rdeman?= <david@hardeman.nu>
To: selinux@vger.kernel.org
Cc: Stephen Smalley <stephen.smalley.work@gmail.com>, =?UTF-8?q?David=20H=C3=A4rdeman?= <david@hardeman.nu>
Subject: [PATCH v3 2/3] fixfiles: show which file system is being relabeled with -M
Date: Tue, 22 Dec 2026 20:19:29 +0100
Message-ID: <20261222191930.120121-3-david@hardeman.nu>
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

With -M, fixfiles relabels each file system in turn through a bind
mount, and setfiles -p shows the progress of the current one only. Print
the mount point and its position before each file system when there is
more than one, e.g. "Relabeling /home (2/3)", in the same form as the
existing "Relabeling <mount points>" line.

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

