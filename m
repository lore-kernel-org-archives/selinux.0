Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=94.130.186.121
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797616946;
	b=JZEP5vqsLrC1LfW0viLBTCOVlaIek3RSolg2lXNJm0udk2cT4o4hb2P38O6qRSxDRO/Z
	 G9H+QR/4k7A2+wCF3X+bwOLQsGxDj99xhzkmcg0Um0aG3RdRoeY8c9DlCML68A5ZL6yCJ
	 FEeG39aCDiVblXT/b28QjlRd5IqWtoTabT5UcUn69sn3ZfqeXOhM8o8fR7TPlKarTlxTo
	 2mEIDfcD7DObtq4WxFRMNgkGit9paXYnzd/BFRnhaPlgYa78/DQfjmMlczV4JNNrArhMI
	 cImgofP2byyvHItlBeVloHY3QS3+M+2LZWftpBknTQQj8oWI1gSsVwU99g6wu8Y6AAA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797616946;
	h=DMARC-Filter:Received:DKIM-Signature:DKIM-Signature:Received:
	 Received:From:To:Cc:Subject:Date:Message-ID:In-Reply-To:References:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=UuYetEeSmKU6WhD54/gSahcYJhzz0UwyvTN6cw586Eo=;
	b=gT3CSTLVSZB8J/OyjHoQa4aIVDK8EmyH+4XGV2ywcRk8ZgO6UPfIqmXsxryxisL0tn+s
	 7Bd/89bE+ltlaVbzp781tM6KDr3d1nG6OKrB632J+uoMNondn4M2G3RCcVHzwfeb0x06W
	 99FFnVjOinHx9N0s07M85coun3gnmt2QfGVGnnnEDpt/C6xWVZ9KZ8OHaiE3rOrFShdYm
	 tt1CZ3wYv3IRJcGyLr4UADHuWSFLUuVqesVIPe36q7EedDHqxzfbsgNn1V4gEIDV58QU8
	 PsitKgdFGuC8ZBSdlB95OLeN8Q7Xa/k9JSNwVhzQMsEnrtJnUx6rF3cYSkXUrVTnUPQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=hardeman.nu;
	spf=pass smtp.mailfrom=hardeman.nu;
	arc=none smtp.remote-ip=94.130.186.121
Received: from thor.hardeman.nu (thor.hardeman.nu [94.130.186.121])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 59857606A33F
	for <selinux@vger.kernel.org>; Fri, 18 Dec 2026 18:02:26 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 59857606A33F
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=hardeman.nu
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=hardeman.nu
Received: from thor.hardeman.nu (thor.hardeman.nu [IPv6:fd27:2a41:8fcb:2::f])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (2048 bits) server-digest SHA256
	 client-signature ECDSA (secp384r1) client-digest SHA384)
	(Client CN "thor.hardeman.nu", Issuer "Hardeman Internal Mail Relay CA" (verified OK))
	(Authenticated sender: nullmailer@mil.hardeman.nu)
	by thor.hardeman.nu (Postfix) with ESMTPSA id 4jrb8b1gnkzFqwK;
	Fri, 18 Dec 2026 19:02:23 +0100 (CET)
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=hardeman.nu;
	s=202611-ed25519; t=1797616943;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=UuYetEeSmKU6WhD54/gSahcYJhzz0UwyvTN6cw586Eo=;
	b=3nqJ0DMEXqnO9ARBnD2vvDU4fM/Za9jbFok+Sbrk8bb7O2R+B3S3iQPwM7+dCOxzH4R1gd
	LwMvnUWfPWW2FkCg==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=hardeman.nu; s=202611-rsa;
	t=1797616943;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=UuYetEeSmKU6WhD54/gSahcYJhzz0UwyvTN6cw586Eo=;
	b=OFsj5R15HHdHGYpjCyX0HTLmyFw88NW1xeKqCTZ1Conwk6nnMJ7AxGa+JlIw25s2DkYUwa
	n1It4b/Rys3qZlpm0rRsqaO1PpeTuxo/p9Q2TnhSH1fYbr6JswGi4ZjmeDVd0xrTi3XCGW
	hEGLjGNUKA5VUt4yzk3APR48zTHT/ctniYXhp7swZ0VYF0u0Ca+Hr8VLHYBeBAc0K4PvNs
	upwXNjdvaOQhnRSyBlJVyhoI/xFbz+0Jra7F0EjUlJbI5hKQIu9pRe3SJqUbh3BfbZTJ+8
	rdznkYTxx13SFG9Timd5JXFFy9CWE99DwCNF60qx9HBdWcZTZ8hZmiZufzQLiA==
Received: from mil.hardeman.nu ([fd27:2a41:8fcb:2::f])
	by thor.hardeman.nu with ESMTPSA
	id Wrc9Cy91JWtZ9DUAWTs42w
	(envelope-from <david@mil.hardeman.nu>); Fri, 18 Dec 2026 19:02:23 +0100
Received: (nullmailer pid 37081 invoked by uid 2002000001);
	Fri, 18 Dec 2026 18:02:23 -0000
From: =?UTF-8?q?David=20H=C3=A4rdeman?= <david@hardeman.nu>
To: selinux@vger.kernel.org
Cc: =?UTF-8?q?David=20H=C3=A4rdeman?= <david@hardeman.nu>
Subject: [PATCH 1/2] libselinux: show progress percentage when relabeling a mount root
Date: Fri, 18 Dec 2026 19:02:11 +0100
Message-ID: <20261218180213.37061-2-david@hardeman.nu>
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

selinux_restorecon() only shows a percentage with
SELINUX_RESTORECON_PROGRESS for a mass relabel of "/"; otherwise it
prints the number of files processed. fixfiles -M relabels each file
system through a bind mount, so it never gets a percentage.

When the walk starts at the root of a mounted file system, estimate the
total from that file system's inode count, as file_system_count()
already does for the mass relabel. Mass relabel handling, including the
audit event, is unchanged.

Signed-off-by: David Härdeman <david@hardeman.nu>
---
 libselinux/src/selinux_restorecon.c | 25 ++++++++++++++++++++++---
 1 file changed, 22 insertions(+), 3 deletions(-)

diff --git a/libselinux/src/selinux_restorecon.c b/libselinux/src/selinux_restorecon.c
index 95b9f17e..59ce77d9 100644
--- a/libselinux/src/selinux_restorecon.c
+++ b/libselinux/src/selinux_restorecon.c
@@ -63,6 +63,7 @@ static int exclude_count = 0;
 static struct edir *exclude_lst = NULL;
 static uint64_t fc_count = 0; /* Number of files processed so far */
 static uint64_t efile_count; /* Estimated total number of files */
+static uint64_t progress_total; /* Total used for the progress percentage */
 static pthread_mutex_t progress_mutex = PTHREAD_MUTEX_INITIALIZER;
 
 /* Store information on directories with xattr's. */
@@ -767,10 +768,10 @@ static int restorecon_sb(int fd, const char *pathname, const struct stat *sb,
 
 		if (fc_count_local % STAR_COUNT == 0) {
 			__pthread_mutex_lock(&progress_mutex);
-			if (flags->mass_relabel && efile_count > 0) {
-				float pc = (fc_count_local < efile_count) ?
+			if (progress_total > 0) {
+				float pc = (fc_count_local < progress_total) ?
 						   (100.0 * fc_count_local /
-						    efile_count) :
+						    progress_total) :
 						   100;
 				fprintf(stdout, "\r%-.1f%%", (double)pc);
 			} else {
@@ -1789,6 +1790,24 @@ static int selinux_restorecon_common(const char *pathname_orig,
 		goto cleanup;
 	}
 
+	/*
+	 * Show a percentage for a mass relabel, and also when the walk starts
+	 * at the root of a mounted file system (e.g. fixfiles -M, which
+	 * relabels each file system through a bind mount), estimated from
+	 * that file system's inode count.
+	 */
+	progress_total = 0;
+	if (state.flags.progress) {
+		struct stat parent_sb;
+
+		if (state.flags.mass_relabel)
+			progress_total = efile_count;
+		else if (fstatat(top_fd, "..", &parent_sb, 0) == 0 &&
+			 (parent_sb.st_dev != sb.st_dev ||
+			  parent_sb.st_ino == sb.st_ino))
+			progress_total = file_system_count(pathname);
+	}
+
 	/* Obtain fs type */
 	memset(&state.sfsb, 0, sizeof(state.sfsb));
 	if (!S_ISLNK(sb.st_mode) && fstatfs(top_fd, &state.sfsb) < 0) {
-- 
2.47.3

