Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.222.178
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796826388;
	b=GI959MLnl22U+LsC72GuG4qQI4Fi4K/aCDxswChPUR0SNDpnjDzxn/CL0WCH9Fq1Rn+m
	 jLXf5bws8BNYZ8N3bpEFW8ydXHXB5lgVanLEZERlA66yjBU8+4H72eNP9mbXc+Vjy6kwW
	 zHQrT8ya1XlMMWNuAHcw6HAcEY66Onqh4no4Hka+9CzEvc+EoMWudPawxdojcnToPdsi7
	 VjqWtpDNu+WEyPAjPj/oeJCtJLvOYziL6ue3Xiynv+3iUooVacDijc6d7rLMEViyCtEaQ
	 A/72dVm7DaxQ6blb4IterqaL3QM8QoRkgGcY8SbZhdh0J0Vf+bWugLxvAVm0ayi2y0w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796826388;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=2Kcp/ROT1rA0uPHcVwMi5G8Hzw3MtLunFzxUc0aXKlw=;
	b=twoLshNS5v8Xa4t0Y3rGZfZ7Zi5NvKtq1Nc5m4IAwnyM3viU/D+RQ2AQdF1cu6OYzNaY
	 nVBoT4CozovMMAcZz8mAr5stctHrXLlA2yFROhHRB2H+crrGgp0p/y0pGu5fV7QqjuFKg
	 bcBIWR+cRB2EVbaaM2PxTczgNyJsXuZMj+PsNk6ZjULGCHnF/zxHCCilJAnraORYIq0xT
	 QfV5YhT2vUB6NbBn0q7a641lX27OO5rm0WfQhliTGsynxojheC0rS44IWaigxPKgnUKE8
	 ucAdyj3BASYuv1otJNHMjpUX4g9wxU5QRKX3rPUYOd6q+WaM7CSCGm27YvmmI3CkWyw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=TfFcw+KG;
	arc=none smtp.remote-ip=209.85.222.178
Received: from mail-qk1-f178.google.com (mail-qk1-f178.google.com [209.85.222.178])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BF1C4606A31D
	for <selinux@vger.kernel.org>; Wed,  9 Dec 2026 14:26:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BF1C4606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=TfFcw+KG
Received: by mail-qk1-f178.google.com with SMTP id af79cd13be357-93f3c616c84so85282385a.1
        for <selinux@vger.kernel.org>; Wed, 09 Dec 2026 06:26:27 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796826387; x=1797431187; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=2Kcp/ROT1rA0uPHcVwMi5G8Hzw3MtLunFzxUc0aXKlw=;
        b=TfFcw+KGFBJNlTgCnz3glwptqit2kT1BV8zGVD2ETrHynLHljdP5M9TfBL2t+0+4o2
         oKw8qkS+OQaIqvDOoGD4yfrUlC9MthEqn4mpru/YKz0jqf+eD20vTf1g6V8Pi+ADToiM
         zL06QCeWmhNPdlIfk7mISf9EFLvlv8x0XH43Iu+HF/hk14HaLE2dYLstVV+ctMRBDvpf
         pVg5h/Z/FVCzf5fL3atxuCqmdUOb+MOQ7uDth5aEywfZR5BFusHu8DW6D0DGtIR3c/IC
         V5AqUZh0A9U9xZaqrUP18ug+zWcm6dcioRZTm/1LfrWamd7Yfn6oSgDLBj83bdfUtKfu
         dAvQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796826387; x=1797431187;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=2Kcp/ROT1rA0uPHcVwMi5G8Hzw3MtLunFzxUc0aXKlw=;
        b=IzlTm6JvGuyUFnkcQULY961SBkM1XiXD7ZueacmOHtSlbtSulB0wGbpieP8Mmovzs3
         Z2J5M/sATKP1Np09bJ/Wc2keMaTDY++FJrf+q3f+OrV+SVcx+ygzCiTmbdypitSUtMyj
         UV57fYsHnoWBw/ouk8UkO1ot+MBUAhmp55NN8fGbyzF5734W/ZHKPyOIbt6/pEkZrdmO
         ZTIhg6hdhT8BWBBWINlL2xumoVrr8n+9s0UG1ZRceThYwvVRZmQJgw7DsFTHe6rHtJ4u
         wINtHNNoYi2I/8mXIoC1LLeDTZXcyR8SCb/0dwt9Xp7AebbapKQ4A/nfL8AoKOkiaLcm
         mTiw==
X-Gm-Message-State: APuU4Z+Qd6inBlw8rYZ/tzrZtZ3fvOBlFZP++qCV9kwLHdsmbBOBxCAw
	5isayJK79knI2bb6dFtLxVcp41LuHfX21tx59VI/eVQHuG91Omf9BDespQO5U8vl
X-Gm-Gg: AZFdTZedZwAIoJpNPkQS2gXabfN/EAtdpsdxqhOsbN9V/XpMzx8KSFikjFoKWGGSy+9
	ITV4Zms9uqWiIhb84WsYkWrasxtZpg8ALppaGNQZMwtClWjIJmKWAnOaUrZ+XcrFlFogFBZeHvM
	bXbbms1D+WmukNs8DaGAJdUHnmQpwLZw62oytp6HCq5eOgYeCzCzf4cH/Rx5O1ITq8w09+5GLdy
	VwkV1waiTyuUnUkGgdwAQ18b8vB14rrS4ovGhi4MoQSYiHGD6JbHI7CgnZtTg2NETWglc+9PheW
	xBy9NZPOwretRn9/XN1sU6oMHa/Hqr478UnmdIkjcVg2d3wWCKluPWRhol4tfOA1yTp3PJKPBtv
	DXptTtzIw685A6osTRIPRnnT05lXPIi7HEEbh/n6QgPk+0QFc8Tj2PTy37U/cy9ahrOKVZoiFuq
	91ILqy/b5YPC3wVWnd2vRFTSw8TlHpWNejtvwcj+armx5vGlk/0paQbndQR91s79tlO6Oijb7MG
	hy+fgxkv/xPje+IXNx5XeVfAR9gqzJGOFr0TUjF7JH0d/iNmV0gYzZqKtu57Mz5G+KegK/lKsGC
	KdFV9epYXDPjoleL+/LO3/PzYuVok/Mi1/aAkQ5HwYuG5M3V2vxMc0UCrO1uKHZ0PVEGEsqIukg
	toBfjTOJg7YEk7c2pM/j+ppkP1fZ8FevRvgWO7zQqtqhZJG3fvJGyqTspegRz6BlYx7GJ2+XRPd
	4JInZDx98x6ZletOLslC12lPVHpAQe2ZEIz0YjjTRsv4GcgA==
X-Received: by 2002:a05:620a:a8ca:20b0:946:c55c:dcfd with SMTP id af79cd13be357-94ac2f589d8mr350074285a.14.1796826386658;
        Wed, 09 Dec 2026 06:26:26 -0800 (PST)
Received: from fedora (ec2-52-70-167-183.compute-1.amazonaws.com. [52.70.167.183])
        by smtp.gmail.com with ESMTPSA id af79cd13be357-94ac44289eesm189947085a.20.2026.12.09.06.26.26
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 06:26:26 -0800 (PST)
From: Stephen Smalley <stephen.smalley.work@gmail.com>
To: selinux@vger.kernel.org
Cc: plautrba@redhat.com,
	omosnacek@gmail.com,
	jason@perfinion.com,
	jwcart2@gmail.com,
	cahu@suse.de,
	Stephen Smalley <stephen.smalley.work@gmail.com>
Subject: [PATCH 01/13] restorecond: rescan the watch list on IN_Q_OVERFLOW in watch(), and make watch_list_add() watch a directory before scanning it
Date: Wed,  9 Dec 2026 09:25:59 -0500
Message-ID: <20261209142611.127630-1-stephen.smalley.work@gmail.com>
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

Reference: ANT-2026-HGLTPOD7
Signed-off-by: Stephen Smalley <stephen.smalley.work@gmail.com>
---
 restorecond/utmpwatcher.c |  1 +
 restorecond/watch.c       | 83 +++++++++++++++++++++++----------------
 2 files changed, 51 insertions(+), 33 deletions(-)

diff --git a/restorecond/utmpwatcher.c b/restorecond/utmpwatcher.c
index e0cb48d6..159a5ebf 100644
--- a/restorecond/utmpwatcher.c
+++ b/restorecond/utmpwatcher.c
@@ -112,6 +112,7 @@ void utmpwatcher_free(void)
 {
 	if (utmp_ptr)
 		strings_list_free(utmp_ptr);
+	utmp_ptr = NULL;
 }
 
 #ifdef TEST
diff --git a/restorecond/watch.c b/restorecond/watch.c
index 4e3c382f..0324b737 100644
--- a/restorecond/watch.c
+++ b/restorecond/watch.c
@@ -205,39 +205,6 @@ void watch_list_add(int fd, const char *path)
 	ptr = firstDir;
 	int len;
 
-	memset(&globbuf, 0, sizeof(globbuf));
-	globbuf.gl_opendir = nofollow_opendir;
-	globbuf.gl_readdir = nofollow_readdir;
-	globbuf.gl_closedir = nofollow_closedir;
-	globbuf.gl_lstat = nofollow_lstat;
-	globbuf.gl_stat = nofollow_lstat; /* never follow symlinks */
-	if (glob(path, GLOB_TILDE | GLOB_PERIOD | GLOB_ALTDIRFUNC, NULL,
-		 &globbuf) == 0) {
-		for (i = 0; i < globbuf.gl_pathc; i++) {
-			const char *p = globbuf.gl_pathv[i];
-
-			len = strlen(p) - 2;
-			if (len > 0 && strcmp(&p[len--], "/.") == 0)
-				continue;
-			if (len > 0 && strcmp(&p[len], "/..") == 0)
-				continue;
-			if (selinux_restorecon(p, r_opts.restorecon_flags) <
-			    0) {
-				if (errno != ENOENT) {
-					if (!run_as_user)
-						syslog(LOG_ERR,
-						       "Unable to relabel (%s) %s\n",
-						       p, strerror(errno));
-					else
-						fprintf(stderr,
-							"Unable to relabel (%s) %s\n",
-							p, strerror(errno));
-				}
-			}
-		}
-		globfree(&globbuf);
-	}
-
 	while (ptr != NULL) {
 		if (strcmp(dir, ptr->dir) == 0) {
 			strings_list_add(&ptr->files, file);
@@ -290,6 +257,43 @@ void watch_list_add(int fd, const char *path)
 		printf("%d: Dir=%s, File=%s\n", ptr->wd, ptr->dir, file);
 
 end:
+	/*
+	 * Relabel what is there now. The directory is watched by this point,
+	 * so nothing created during the scan is missed.
+	 */
+	memset(&globbuf, 0, sizeof(globbuf));
+	globbuf.gl_opendir = nofollow_opendir;
+	globbuf.gl_readdir = nofollow_readdir;
+	globbuf.gl_closedir = nofollow_closedir;
+	globbuf.gl_lstat = nofollow_lstat;
+	globbuf.gl_stat = nofollow_lstat; /* never follow symlinks */
+	if (glob(path, GLOB_TILDE | GLOB_PERIOD | GLOB_ALTDIRFUNC, NULL,
+		 &globbuf) == 0) {
+		for (i = 0; i < globbuf.gl_pathc; i++) {
+			const char *p = globbuf.gl_pathv[i];
+
+			len = strlen(p) - 2;
+			if (len > 0 && strcmp(&p[len--], "/.") == 0)
+				continue;
+			if (len > 0 && strcmp(&p[len], "/..") == 0)
+				continue;
+			if (selinux_restorecon(p, r_opts.restorecon_flags) <
+			    0) {
+				if (errno != ENOENT) {
+					if (!run_as_user)
+						syslog(LOG_ERR,
+						       "Unable to relabel (%s) %s\n",
+						       p, strerror(errno));
+					else
+						fprintf(stderr,
+							"Unable to relabel (%s) %s\n",
+							p, strerror(errno));
+				}
+			}
+		}
+		globfree(&globbuf);
+	}
+
 	free(xb);
 	free(xd);
 	return;
@@ -392,6 +396,19 @@ int watch(int fd, const char *watch_file)
 		if (debug_mode)
 			printf("wd=%d mask=%u cookie=%u len=%u\n", event->wd,
 			       event->mask, event->cookie, event->len);
+		if (event->mask & IN_Q_OVERFLOW) {
+			/*
+			 * The kernel dropped events, and any of them may have
+			 * been for a watched file, the watch list or utmp.
+			 * Forget the logged in users so that utmp is read
+			 * again and reread the watch list, which relabels
+			 * every file on it. The rest of the buffer was queued
+			 * before that scan.
+			 */
+			utmpwatcher_free();
+			read_config(fd, watch_file);
+			break;
+		}
 		if (event->mask & ~IN_IGNORED) {
 			if (event->wd == master_wd)
 				read_config(fd, watch_file);
-- 
2.56.1

