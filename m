Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.222.174
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796410895;
	b=aE8H5zaby07KNUQDf3lKvUWuIae5FnctMr3xEj3pt7tqhFoQUDYWJAhQVAP08b1kudXi
	 ojA0R/5Bki4mUlyqhzSCwUlB4q4YpSF156T6cVZTWqHGpezR6RmS6AXxFCEROUWsLXO5D
	 eguzSE5Ei8UWMhnD2r/1FbmNvppiO5jBoSXWaSWjC/X7ybIIJcPzGeZjscFTbiXzyHHxt
	 7rn4c3jPPjtrARwIn0Ohqo3RPVR2C00IuOs3ObABAjQIwO/hmfSix1h8eM67uAOoZNKvK
	 dvFlFP4LetWXQIoMuwxC3xnVZYaQy0ikRJZGSQeX0mJyBvILIdIqqtkSksJkfT2wAUw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796410895;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=4eSZHW5ZPu1xqMSDn84axl1rHDjCnAdqcKHERkh9Nw4=;
	b=H+GdRRGeqIS0ePi8Ees85Fq8RX0pY32PSY9m7bYgPUS8JQ1YsszeorMUU8TPEBkln8mT
	 x/fkXVlNEAPt+qXFKFD3t48HKJY9CYlwwX7fW0AuSedtDGN093Wf1SY/M4JFZZUoijMGs
	 RmSl+xXXoH/KXlR5oChQNjJ0cfpA6iJz6kNAGmnHc/Vgp83o+UUYo38NAUkNTcxCGw0B9
	 OIbH3dHajw8ONIl8UEgoNibOOSLDic596GksPblvO2YP+E+2jwQIU+rszyKbiH0FbNuZG
	 3cZjR/e5veh1B5Cc2cDqp1Lrm6X6rgZkLltI/eOxY4xSr1HhvT+J6yAHVl+gqlR+1aA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=srjQWQD5;
	arc=none smtp.remote-ip=209.85.222.174
Received: from mail-qk1-f174.google.com (mail-qk1-f174.google.com [209.85.222.174])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 853C1606A322
	for <selinux@vger.kernel.org>; Fri,  4 Dec 2026 19:01:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 853C1606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=srjQWQD5
Received: by mail-qk1-f174.google.com with SMTP id af79cd13be357-949680e6d82so133507485a.2
        for <selinux@vger.kernel.org>; Fri, 04 Dec 2026 11:01:35 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796410894; x=1797015694; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=4eSZHW5ZPu1xqMSDn84axl1rHDjCnAdqcKHERkh9Nw4=;
        b=srjQWQD5cF44mFUBO7INz+dR2vKTocOhbyCzCtvFy9O4Tyg+SgWazUGqwFzkdJC1BF
         WMPbP0C92o5ycIyxJvcVTB95Q1W6Dc+km/h2cUbyawZifl51ycyv+vsKiGUuQL3eZkDH
         hZShn6pH5aelLhkrOYuxoGrBERKmCADyalalJUOwWiuOOiLyEXPnCd9rs3w8xcBCPU5w
         Pj8GAf6hxpEx+wFIuZozIgiLnSzdAMOG5K86/hKNQ8YRanpq4VnkKwxfhgrkGmzdqg1o
         u5rsynLqYx3OXcBWZ7RKKWae/xXTQaR5EZjZiefo3wK0DQJvP+/bl+kkpAX/gqyuNvB4
         Gwew==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796410894; x=1797015694;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=4eSZHW5ZPu1xqMSDn84axl1rHDjCnAdqcKHERkh9Nw4=;
        b=MQm66Qp/lIm/kKUbhXVa5GXtOCUkrKBSWZgpLMJHuqV5Pa8HqO8XOzYQrYrh5KxQTg
         VQX4GkIdJUYv7EbMqHCQLl0W6b22WsVEVEJJ1ZgQlp7KnYlRXNNvdoYT3TrtiwkqiU9R
         Fxia+EEReusPTe5SAy5xHygpt2WEVhT34NrnjNl6WPJtvZWsfFGnMrG8G3GfPl1bIT8q
         KL+3+AGUFavkTrBBGJV6r/WQ0eJqv085mG01qmD3k9p8n3QxFai35VPyAABzqHBxTJMt
         qFdRZ1pRu4Kv0duljQM2ZkPLI3m69yCci0iMKWyLi6NUg8sPxBj8JEzyYRs4f2cNE9vU
         HtyA==
X-Gm-Message-State: APuU4Z+ekfPfmoMuul1jEb05dSNa+2d0O9swLey0QFVnYBdrSUT1ZRC6
	Yz7gtg3UA2JASL20OEq9xuMhrPYpbCebYbznFu0pCT6AAxssakJ/z1EvjSAJuzaR
X-Gm-Gg: AZFdTZdpKAhpLfYhgcUniNr4T/wgmSOIeDAInudh+D1IaG1jBOaGIkL9Y3sihGgJiRA
	+OUI4a1mTFhXojchVMKWRDHXFXxODk+P9jI42jKLrHnqk1QE1J14CsgsL7C41luL4yTiEtwneg2
	hE0SCDukT4BgZNt8igFl3oAKmKNVr0crHQ0UNKNEZHFpxM1hLOuFbXjiq+R4DsU+X8K78r9nKr1
	JpIYS7jFyQFSRhFkL36KKOuOZ611guc0C0gmjtpLLQ9UDVahi4+ruiLV8gSerY3nPPtNEzf3gtb
	06wcRheyHa6UXCErT1nBDC9Bk5pN6vF1HPWTV4mPniFp0omIGCCIHWg/H+2aaT7/Ga1GBLeI0mT
	pzXJdD02VOZG7anfIyY5fy++IBpspXcPOdcyOiWImVEXCNgahQnY70LefDYMR+mwqZuy/IeQVuY
	jRrc9MpwDGqA3Qa91NBPyKPjewsiWsd6k5EcCVKibBfLhYLrLtjLeGAWU0GtD5qS0/GvWJzbTAk
	+jGfnt2qzqPFQCA29trt8UdGOtn2e9S64iXp5bMvtkY4zVzY65k3V37c/rjJP+KwlCVbGh9ArnI
	UwjtydBete2dwdGihbGzdVEmRADaB1qP3sDV6Di4T4dScDBKGkMDmm+IdpZh6sNiAcG3gPwtFvN
	KavLk68EJIz5O7A5bqkL8R5a6FInZgNyIpB1QyvLp+yjuW0w0QixhZkN+unGelbKOjclriA5ckl
	+ywyT2KPho8l9N0EB7mbwbXjj7L+dOahi2lgR+n2y9zvXfYg==
X-Received: by 2002:a05:620a:461f:b0:93e:cd74:33b with SMTP id af79cd13be357-94a827e28c6mr475153885a.27.1796410894184;
        Fri, 04 Dec 2026 11:01:34 -0800 (PST)
Received: from fedora (ec2-52-70-167-183.compute-1.amazonaws.com. [52.70.167.183])
        by smtp.gmail.com with ESMTPSA id af79cd13be357-94a7f4f627esm297476585a.33.2026.12.04.11.01.33
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 04 Dec 2026 11:01:33 -0800 (PST)
From: Stephen Smalley <stephen.smalley.work@gmail.com>
To: selinux@vger.kernel.org
Cc: plautrba@redhat.com,
	omosnacek@gmail.com,
	jason@perfinion.com,
	jwcart2@gmail.com,
	cahu@suse.de,
	Stephen Smalley <stephen.smalley.work@gmail.com>
Subject: [PATCH 1/2] seunshare: abort the rsync file list on a directory read error
Date: Fri,  4 Dec 2026 13:58:48 -0500
Message-ID: <20261204185849.18343-2-stephen.smalley.work@gmail.com>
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

Build the file list in one pass and distinguish a read error from end
of directory before starting rsync.

Fixes: da73a40ff277b ("sandbox/seunshare: list the validated -t directory instead of using glob()")
Signed-off-by: Stephen Smalley <stephen.smalley.work@gmail.com>
---
 sandbox/seunshare.c | 45 ++++++++++++++++++++++++++++++++++++---------
 1 file changed, 36 insertions(+), 9 deletions(-)

diff --git a/sandbox/seunshare.c b/sandbox/seunshare.c
index e518f7e7..0fd4ff2c 100644
--- a/sandbox/seunshare.c
+++ b/sandbox/seunshare.c
@@ -27,6 +27,7 @@
 #include <cap-ng.h>
 #include <getopt.h> /* for getopt_long() form of getopt() */
 #include <limits.h>
+#include <stdint.h>
 #include <stdlib.h>
 #include <errno.h>
 #include <fcntl.h>
@@ -413,7 +414,7 @@ static int rsynccmd(const char *src, struct stat *src_st, const char *dst,
 	struct stat sb;
 	DIR *dir;
 	int fd;
-	unsigned int count = 0, index;
+	size_t capacity, index;
 
 	fd = pin_dir(src, &sb);
 	if (fd < 0)
@@ -433,12 +434,9 @@ static int rsynccmd(const char *src, struct stat *src_st, const char *dst,
 		return -1;
 	}
 
-	while (readdir(dir) != NULL)
-		count++;
-	rewinddir(dir);
-
 	/* rsync -trlHDq -- <file list> dst NULL */
-	*cmd = calloc(3 + count + 2, sizeof(char *));
+	capacity = 16;
+	*cmd = calloc(capacity, sizeof(char *));
 	if (!*cmd) {
 		fprintf(stderr, _("Out of memory\n"));
 		closedir(dir);
@@ -450,17 +448,46 @@ static int rsynccmd(const char *src, struct stat *src_st, const char *dst,
 	strdup_or_err(args, 1, "-trlHDq");
 	strdup_or_err(args, 2, "--");
 
-	/* files created since the count above are left out */
+	/*
+	 * One checked pass: readdir() returns NULL both at the end of the
+	 * directory and on a read error.  An error must abort, or rsync
+	 * runs on a truncated list and the copy back with --delete later
+	 * removes from the original directory what the list missed.
+	 */
 	index = 3;
-	while (index < 3 + count && (entry = readdir(dir)) != NULL) {
+	errno = 0;
+	while ((entry = readdir(dir)) != NULL) {
 		if (strcmp(entry->d_name, ".") == 0 ||
-		    strcmp(entry->d_name, "..") == 0)
+		    strcmp(entry->d_name, "..") == 0) {
+			errno = 0;
 			continue;
+		}
+		if (index + 3 > capacity) { /* room for entry, dst, NULL */
+			char **resized;
+
+			if (capacity > SIZE_MAX / 2 / sizeof(char *))
+				goto err;
+			resized = realloc(args, capacity * 2 * sizeof(char *));
+			if (!resized) {
+				fprintf(stderr, _("Out of memory\n"));
+				goto err;
+			}
+			memset(resized + capacity, 0,
+			       capacity * sizeof(char *));
+			capacity *= 2;
+			args = resized;
+			*cmd = resized;
+		}
 		if (asprintf(&args[index], "%s/%s", src, entry->d_name) == -1) {
 			args[index] = NULL;
 			goto err;
 		}
 		index++;
+		errno = 0;
+	}
+	if (errno != 0) {
+		fprintf(stderr, _("Failed to read %s: %m\n"), src);
+		goto err;
 	}
 	strdup_or_err(args, index, dst);
 	index++;
-- 
2.56.1

