Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.178
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798194701;
	b=nLaAAsnqhfCThw3DNC+91+ulbV0n3+a/HUpSasJq4uvh8qFUE7l8AK7E4P+Mzh1ZBqMS
	 acr5NXJ6YF2yaIe0PQZ0JW2zaLWjgvDX5OqKWUSpLPQp2PsNG+hsL1sYkxdduT8H0jBox
	 jeQF5Vby9CER39WjPsqwtsrXyj1/1VdFuvC47yQ55OODYowRdoUiDeIAOdt7n2PcJZRsl
	 T02Zu3aFGNXavvjSfEyvPnSuq0TzCmsjbafF0Rv2seCafa+FFxWnm/yiF9aECmcdAGrhH
	 zL7QdCLfArRzoPsoII/lOrcduvxswxe4x5+XfL4mGm59hKP4T0nWdS1hIYrZBRWJomA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798194701;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=bln+Bv4k028sfV5/tTgT9zUYnp7/nOrorv8cX1moV58=;
	b=D0J93AjBvFjo5TgI9jjV1uji6zlYJ2tmUQLUdCyby7j28zmuglZFrI/DsrptZNmllm5m
	 0QIWSyt0rS86qSVFwYWS3qMVRuxZeeV2bxF405JYjkZmTOFWQE6KqtlcDX0ImD+tr18WE
	 ELODWVBjAHHL7f5BKl+pBiDL4LlCDPsxT7Z+UZTdwDyDABI1ZZW+ocIrHGWi0ciC7Nq9d
	 fBjybcjurJjgsegNGn0QtUsff3p6EGqTarxdOYAS/8vSh438G7J66Xb/UEvuwypH/rNpo
	 w1kMPJELBNjKQlJHF+zyJcBcyoZRdycGOpkqYYTel6rphgZvHpjehSzSJTOSak00zDg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Yk0XASMx;
	arc=none smtp.remote-ip=209.85.210.178
Received: from mail-pf1-f178.google.com (mail-pf1-f178.google.com [209.85.210.178])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F3633606A32A
	for <selinux@vger.kernel.org>; Fri, 25 Dec 2026 10:31:40 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F3633606A32A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Yk0XASMx
Received: by mail-pf1-f178.google.com with SMTP id d2e1a72fcca58-8b4c8b51b58so2282722b3a.1
        for <selinux@vger.kernel.org>; Fri, 25 Dec 2026 02:31:40 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798194700; x=1798799500; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=bln+Bv4k028sfV5/tTgT9zUYnp7/nOrorv8cX1moV58=;
        b=Yk0XASMxDgSb/aye3pluiKS8gGFvlkfzSzl0hP3EB7XErYXFGH9MHewbhh8NYMHdF3
         PMZ/pz6rBSF443bhQrql+UuGhVjJU/m6coiy02F4xDa2CmCGIbHfG8yXOlAFFu/l+zJM
         DSUgO3FVPUvvjtxJdmTOiFK6134wu256oYMY2hc8R+j375oMnuW14ZjogC/xeGKmyVFe
         2a9SIYYWv8RzA/Rad6W4trof38zDT49Lqob0Q+nxJHbBlCcfqq/LYm87rtmlAUuEFB46
         h+fkcovO8SMONw6xdinqYFbx/AgENtNKHwGAageefcrN6USx3tEXrF6IAn5fdN6DqzNr
         wIXg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798194700; x=1798799500;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=bln+Bv4k028sfV5/tTgT9zUYnp7/nOrorv8cX1moV58=;
        b=azTkcwCaFQ1nypD6Qbpq63ywyAYga/VjQyzZV9tqPgt5Gup8qQT59AbHVXLSG7JjZf
         UUuB/Jph2mgJH8nMUrSd6hqqkwis9RO0QZEnXsfkGI1QBGrsUrQSBYvfv+LYf4xVsCfB
         2XIGp4F8i4QTbnvyUdOseNnH9gsIUXbJ/H0Pkb3VVI20sryRe4s6BFu88jJOL0a0tV5z
         wo50Y+KByH6fY82llsNaAceihw67n+IKNLrdllKKZmaVqIU8p/1zydTarGtmhuFsUsk8
         x5tiXIpfxvApp/u24VAAhQQ5G423PHT3X8vnU9v1dypX2ZivyK1M3oZaoDpnHsZp6iN1
         SZdA==
X-Gm-Message-State: AB4q+uFCpAr/OznChxCa27aJtI21NWWvUXfimQIZjMZFP+p8Two9OKRb
	VzuEOl6+UKGbvfDgCMNwgjEhtDehxJmLaoEltb/sIoeI9BBO/X9r4jIZCCO6lodlr08=
X-Gm-Gg: AZFdTZd9drCLde49waJcqjemVEQlsThAs/mkukfZ3oOLayJ217ErlyOQVIMeKVJnmn2
	KRzJ+c3hL8KblrkjIZ+RATxBqFZ94IfdM/spAnHS/KuJAdbweKzF1Cv2nxn0lWZZnuIxyzqd97v
	OMcA+yCIBeRKo45EOJJsK1IXEvRHL7lhjZSQarRlhF3YRqbhJuLElMitjSZUBHgqcM9D7ojJsih
	7oB7GYjkb5he0kZcrucEtvHR/l4vXz0hYLvD0gEm9WmbOVMS78q2zfPJmYgxvYEi33/v2R8zuuw
	vl26pDFwo1zFB+2S7Xh1re3cLEHkDK2iDJIXcjUVe3paboVobTW+PMel4tCQYoFMqf5kWDrubt4
	GZV0MgT+AnH0GtGfgQxBxpFS+NFzTO42m8tqwng6pdlwcmYgjS+5yTn4m6ZoC9LVIi2F67evwMf
	d4C18kycRGqnUf6BuNCL+m7Xgzey+U80Y7rj7BAlQT1ZYhSmt/KeskADRB5XfsXZMkCyK1MTbu2
	paxLJEFDWwMcvSWv9T1tJygXihFVouYvMSRMZA7umNkQ8y8gi8pt5si7MAJJLncGRqD7ip6Exl1
	W5sK5OJAtnVn3aNFI0CHZ/Ox10IsMxV7AQWpq+HYR+ddCqDmgk0zuAR6hVBA5UbwzU6liAvMEO/
	BhzXOIkk=
X-Received: by 2002:a17:90a:d00d:b0:3bb:96bb:d149 with SMTP id 98e67ed59e1d1-3bbbb7c653dmr10161155a91.37.1798194700334;
        Fri, 25 Dec 2026 02:31:40 -0800 (PST)
Received: from DESKTOP-2P7I3B9 ([125.166.116.70])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3bb7c841951sm26533420a91.14.2026.12.25.02.31.37
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 25 Dec 2026 02:31:39 -0800 (PST)
From: gofur triad <gofursp@gmail.com>
To: selinux@vger.kernel.org
Cc: paul@paul-moore.com,
	stephen.smalley.work@gmail.com,
	gofur triad <gofursp@gmail.com>
Subject: [PATCH] selinux: revalidate permissive-opened files after enabling enforcing mode
Date: Fri, 25 Dec 2026 17:31:18 +0700
Message-ID: <20261225103118.27624-1-gofursp@gmail.com>
X-Mailer: git-send-email 2.53.0.windows.2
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

selinux_file_permission() skips revalidation when SID/isid/pseqno match open time. Toggling permissive to enforcing does not change policy seqno, so a file opened in permissive despite policy denial keeps passing read/write after setenforce 1. Record whether the file was allocated while permissive and only take the fast path while still permissive. This patch was prepared with AI assistance and reviewed/tested by the submitter.

Signed-off-by: gofur triad <gofursp@gmail.com>
---
 security/selinux/hooks.c          | 10 +++++++++-
 security/selinux/include/objsec.h |  1 +
 2 files changed, 10 insertions(+), 1 deletion(-)

diff --git a/security/selinux/hooks.c b/security/selinux/hooks.c
index 54bec0ff7..a0c1a76c5 100644
--- a/security/selinux/hooks.c
+++ b/security/selinux/hooks.c
@@ -3913,7 +3913,8 @@ static int selinux_file_permission(struct file *file, int mask)
 
 	isec = inode_security(inode);
 	if (sid == fsec->sid && fsec->isid == isec->sid &&
-	    fsec->pseqno == avc_policy_seqno())
+	    fsec->pseqno == avc_policy_seqno() &&
+	    (!fsec->permissive || !enforcing_enabled()))
 		/* No change since file_open check. */
 		return 0;
 
@@ -3927,6 +3928,13 @@ static int selinux_file_alloc_security(struct file *file)
 
 	fsec->sid = sid;
 	fsec->fown_sid = sid;
+	/*
+	 * Record permissive mode before the open-time permission
+	 * check so that a grant made in permissive mode is
+	 * revalidated once enforcing mode is enabled; toggling
+	 * enforcing mode does not change the policy seqno.
+	 */
+	fsec->permissive = !enforcing_enabled();
 
 	return 0;
 }
diff --git a/security/selinux/include/objsec.h b/security/selinux/include/objsec.h
index f195e1aea..d7692ca66 100644
--- a/security/selinux/include/objsec.h
+++ b/security/selinux/include/objsec.h
@@ -85,6 +85,7 @@ struct file_security_struct {
 	u32 fown_sid; /* SID of file owner (for SIGIO) */
 	u32 isid; /* SID of inode at the time of file open */
 	u32 pseqno; /* Policy seqno at the time of file open */
+	bool permissive; /* File opened while in permissive mode */
 };
 
 struct backing_file_security_layer {
-- 
2.53.0.windows.2

