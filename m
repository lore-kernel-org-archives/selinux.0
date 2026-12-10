Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.160.170
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796913198;
	b=N2PdfvvPO1tXLVbj4Mi0tMZA3h9VwYcOWUMihb67r6DxKTi5oQouhqnmj92JqzEeaoUa
	 u+w2f4zSOliVTWVZOAe0GNX14prjKnU4/jF7LwxlZBmazcyxyf2t8nA1mv5H+rClEX9o7
	 ZX89gJZR79bIP9Cl2hNsDTY7MPAqbFiY6+qN4VpM72fIQiD67qjw4x9ciJ7PfIJJIxf0x
	 szBZmD7yn5O9PMW+w7cY5PfMYkOljcIYOqCbwf/YSa1gPwWvUSxADKKvdrslw2Rhrpa7Z
	 KJIHg8D8gx8R0lDIqrTQ1QVMemjL78+NyHZPM9TK4ZUpZOqlekCe9UuLEnoW3KvDDbg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796913198;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=V1yzWYcwWMQb93ngBOK0hMZ+v/ZZzPs4tKLozKvzNt8=;
	b=LB2lpq4OhepD55K4gkTIwervFVgAcf/EyPnfKgWGtxB+N7lFic0HWQ+Rtji5aU/WsSmW
	 ZXIU0pyUxDK9Ya/0d8IEI17d0oad35IIjqZEXsfJIj1t4buEDQ0cnp8PTbp0/L9B/x7W2
	 AsO46HOz2au2lH1vZR9f6t/UFG5JYbxSzxxp3x0QCYLyXoHmVIyeU9Fouvd6ya3FZgXte
	 5z6S4A8ECiE96e1uWlf3C0ApjkkSJhbmyov0xcc0qMpggjOXWTSUHdFa7pwyR3nUfkofI
	 DUqTEdkRFWp0ds8mOPvDyWH4ZC1ugO78c/SoDzp0pRYIVZk3/xXaqVzW9Ism4wPmQWQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="kP9w3C/I";
	arc=none smtp.remote-ip=209.85.160.170
Received: from mail-qt1-f170.google.com (mail-qt1-f170.google.com [209.85.160.170])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9D1C2606A325
	for <selinux@vger.kernel.org>; Thu, 10 Dec 2026 14:33:17 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9D1C2606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=kP9w3C/I
Received: by mail-qt1-f170.google.com with SMTP id d75a77b69052e-55b8cd4e2abso22435281cf.1
        for <selinux@vger.kernel.org>; Thu, 10 Dec 2026 06:33:17 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796913196; x=1797517996; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=V1yzWYcwWMQb93ngBOK0hMZ+v/ZZzPs4tKLozKvzNt8=;
        b=kP9w3C/ISx6c01Z9iSe1yytvxlro/mfeBLbd5lYsQh9+swlmNDn0i0NciQ1Jn0QJ+j
         u96s+RMeU1LAHCm9BzcfS18M8cZPsDVJR5lIQt3gSI8nFVeHbirkC9TP9NpSoNvGwkdH
         YcSbkqhJ88eLnsiLFPT2XyEd8doYsPs8Qqm/UzUrnBqmGi6D6pRvTSJ9SFWdTUuNugW+
         Gj8C2zw4690xF68Y6X8jD+gIpfniMlCH5v45N41URqrJldRXk8XhcuKT4FSPwJOfLZQv
         jXt6D+BNUvbpDAz4Rgi1C8YDaplDy3qWQA+Bt8gVItNMDwLxi35/s8dJr42k+oLJF/tK
         +KeQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796913196; x=1797517996;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=V1yzWYcwWMQb93ngBOK0hMZ+v/ZZzPs4tKLozKvzNt8=;
        b=i0E9Od7g1EH1S8WvgoU8tWsdMHQIQJW1/lbHKhDPR8/aekFbPIeGwqSRfiWGVoOHKB
         MNYc6W01/nH05EIsuzLqjB3C7t7JmaLUNYX0tg+vrUQn3WbVodO88A3c9L0gN/15W4zq
         qAFJbja5/gxMhjEmWIQnAYB9vROLkmw0QutDw8Nsq1/3m47k8Uy1XPhF/h3P3E4e+5ne
         7c4Y3tgTboyA5Y7MPz0ZcU8LSgF+5hd2YJjK2mENi6vpvJX1eMNB8reDsksW/wMQDvZY
         awjQaDvQSmX6KQVzPueqCm96pNo0nIAhTugDQK5c77UeG7cbcGnO1cpCInm6HACBIor9
         vx1w==
X-Gm-Message-State: APuU4Z9DB72+mqmjWsDCP+D0WWKbQwoZn0bPokf2Co3qKLjfzDaYP7ej
	/iSL3xwG7ddhvbPx/Wc7jy4xndPQImztjnU/n2WeXqL2x+2pRjQQ0IGrIKmeIo8j
X-Gm-Gg: AZFdTZdp/7pbkuocEdlxYl4SbPeBPjdVGqrF318m7wEhRgh3oVgre5GxJ7fPrIx6bXn
	gyDmrt6FZ2asY2qYlO0tCOHPATRJKYLFCw98Dg3+64mcXDvAoMTeTBFdwrLV5v6PzSmtUnopJ3i
	uHRbyUZndOSsFcbhOy+vzWhEYCtP2LayEqJgLnOe2M8L/KxrPRV8854gNb2/XB+arzj7nAxjaRZ
	3K4mQfOFC2NbS4+Brmbml3QQDELDVnbItqvg2y6s44pVsCZCa1YSYLxlrlrsTQE5QZrEPhaHJJI
	4uns7ViUzfDCyCzhNAwjMJhdjjEIcLdlz79yg0tHlKHyvorh5OJ0txHjt2iz8rQBmNRTXBP6Llf
	8oOPLo8GyFTekTWuKp2gIVMIHGOYXZNfrWiaZUCkx1S+qRgGdj0AipKeVLE7IuicJ+VdM4cKFLF
	37nkPO084JZowfQuaB0p4/DkdZIxw8Pv9ioTfy2dCcPHU231JbLPI+pLlyiFQz6bx3L7bzDDwRt
	BvAM6QxpH9gaZfc7eYFcWQZJnwD7BCi4mwwlRzv7JbzZ8sK4tGdHu0f5o71G7JBlYKjv1UbzRwq
	lWNGEnCs/a5pSFppAorBx6pBS+VSfN05M9ufL69M20A9oMOrmAn4JI0hLakrICtyGwcJ29k2ED8
	9s9ulf4o3Giv7mvZzlIF4HNdg+0+KiJm9CUr359KKzeCfVbrHrv+AoCd67d2/4WNDmXnX3WqV4Q
	13StjduZ3s6ife/jFIbPegGqpDZQLgHRRj5jH39ZR3P/tB1A==
X-Received: by 2002:a05:622a:5a1a:b0:55d:be45:fc8b with SMTP id d75a77b69052e-55e7d8caaf7mr82166061cf.8.1796913196235;
        Thu, 10 Dec 2026 06:33:16 -0800 (PST)
Received: from fedora (ec2-52-70-167-183.compute-1.amazonaws.com. [52.70.167.183])
        by smtp.gmail.com with ESMTPSA id 6a1803df08f44-923c318bc62sm42473216d6.40.2026.12.10.06.33.15
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 06:33:15 -0800 (PST)
From: Stephen Smalley <stephen.smalley.work@gmail.com>
To: selinux@vger.kernel.org
Cc: plautrba@redhat.com,
	omosnacek@gmail.com,
	jason@perfinion.com,
	jwcart2@gmail.com,
	cathy.hu@suse.com,
	Stephen Smalley <stephen.smalley.work@gmail.com>
Subject: [PATCH] Revert "libselinux: load customizable_types before the restorecon walk and fail the relabel instead of resetting the label when the list cannot be read"
Date: Thu, 10 Dec 2026 09:33:01 -0500
Message-ID: <20261210143301.23609-1-stephen.smalley.work@gmail.com>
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

This reverts commit d7165a88cc812cf88d74c37a0fcb0f4bceca8192. As is,
this change would prevent restorecon from functioning if an error
other than ENOENT occurs on the very first try to load
customizable_types. Will follow up with a subsequent change that
retries on other errors and does not make this fatal.

Reference: ANT-2026-NYZBT40P
Signed-off-by: Stephen Smalley <stephen.smalley.work@gmail.com>
---
 libselinux/man/man3/is_context_customizable.3 |  6 +----
 libselinux/src/is_customizable_type.c         | 18 +++-----------
 libselinux/src/selinux_restorecon.c           | 24 ++-----------------
 3 files changed, 6 insertions(+), 42 deletions(-)

diff --git a/libselinux/man/man3/is_context_customizable.3 b/libselinux/man/man3/is_context_customizable.3
index 24810abf..3c04f377 100644
--- a/libselinux/man/man3/is_context_customizable.3
+++ b/libselinux/man/man3/is_context_customizable.3
@@ -15,11 +15,7 @@ administrators set on files, usually to allow certain domains to share the file
 .
 .SH "RETURN VALUE"
 Returns 1 if security context is customizable or 0 if it is not.
-Returns \-1 on error and sets
-.I errno
-appropriately;
-.B ENOENT
-means that the file is missing or empty, so that no type is customizable.
+Returns \-1 on error.
 .
 .SH "FILE"
 .TP
diff --git a/libselinux/src/is_customizable_type.c b/libselinux/src/is_customizable_type.c
index 6325e61f..b39539bd 100644
--- a/libselinux/src/is_customizable_type.c
+++ b/libselinux/src/is_customizable_type.c
@@ -10,8 +10,6 @@
 #include "context_internal.h"
 
 static char **customizable_list = NULL;
-/* errno to report while customizable_list is NULL */
-static int customizable_errno;
 static pthread_once_t customizable_once = PTHREAD_ONCE_INIT;
 
 static void customizable_init(void)
@@ -22,14 +20,11 @@ static void customizable_init(void)
 	char **list = NULL;
 
 	fp = selinux_policy_fopen(selinux_customizable_types_path(), "re");
-	if (!fp) {
-		customizable_errno = errno;
+	if (!fp)
 		return;
-	}
 
 	buf = malloc(selinux_page_size);
 	if (!buf) {
-		customizable_errno = ENOMEM;
 		fclose(fp);
 		return;
 	}
@@ -38,7 +33,6 @@ static void customizable_init(void)
 	}
 
 	if (fseek(fp, 0L, SEEK_SET) == -1) {
-		customizable_errno = errno;
 		free(buf);
 		fclose(fp);
 		return;
@@ -67,11 +61,8 @@ static void customizable_init(void)
 	}
 	fclose(fp);
 	free(buf);
-	if (!list) {
-		/* An empty file defines no types, like a missing one. */
-		customizable_errno = ctr ? ENOMEM : ENOENT;
+	if (!list)
 		return;
-	}
 	customizable_list = list;
 }
 
@@ -82,10 +73,8 @@ int is_context_customizable(const char *scontext)
 	context_t c;
 
 	__selinux_once(customizable_once, customizable_init);
-	if (!customizable_list) {
-		errno = customizable_errno;
+	if (!customizable_list)
 		return -1;
-	}
 
 	c = context_new(scontext);
 	if (!c)
@@ -94,7 +83,6 @@ int is_context_customizable(const char *scontext)
 	type = context_type_get(c);
 	if (!type) {
 		context_free(c);
-		errno = EINVAL;
 		return -1;
 	}
 
diff --git a/libselinux/src/selinux_restorecon.c b/libselinux/src/selinux_restorecon.c
index 19184b88..b0745e37 100644
--- a/libselinux/src/selinux_restorecon.c
+++ b/libselinux/src/selinux_restorecon.c
@@ -811,20 +811,8 @@ static int restorecon_sb(int fd, const char *pathname, const struct stat *sb,
 	}
 
 	if (curcon == NULL || strcmp(curcon, newcon) != 0) {
-		int customizable = 0;
-
-		if (!flags->set_specctx && curcon) {
-			customizable = is_context_customizable(curcon);
-			/*
-			 * ENOENT: no customizable types are defined. Any
-			 * other error leaves the answer unknown, so do not
-			 * reset the context.
-			 */
-			if (customizable < 0 && errno != ENOENT)
-				goto err;
-		}
-
-		if (customizable > 0) {
+		if (!flags->set_specctx && curcon &&
+		    (is_context_customizable(curcon) > 0)) {
 			if (flags->verbose) {
 				selinux_log(
 					SELINUX_INFO,
@@ -1658,14 +1646,6 @@ static int selinux_restorecon_common(const char *pathname_orig,
 	if (!fc_sehandle)
 		return -1;
 
-	/*
-	 * Load the customizable types before the tree walk: the walk keeps
-	 * a descriptor open per directory level, so the owner of a deep
-	 * tree could otherwise make opening the list fail.
-	 */
-	if (!state.flags.set_specctx)
-		(void)is_context_customizable("");
-
 	/*
 	 * If selabel_no_digest = true then no digest has been requested by
 	 * an external selabel_open(3) call.
-- 
2.56.1

