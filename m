Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.160.176
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796830157;
	b=p53W6yU4H9RVpI6MDFWRGm9qFv4QmjJQiLZ3LDUw8EDRlHmW4x7giRZNV7QVi+3SjD2j
	 8RvDzZnD8XoszNNk2mg4TRb/kImqeUr0AvDu8NXoKqLmAlWJAje1X6dSt0BCpO7wm6+cE
	 4gjSWa0FRRXkDL1XThYM+CAwpG9a9HJk5PVBhJbe30v+Kkk9t5E06rq4poj0pcIVTmXXD
	 m8pFQI/jZzlAWLyG364xNKCnRgJ4nlAC83hkmSe974iHIpT8NTQC/UtgeDVmtq01dXqmD
	 tC+QzrpXRzo1A/00CG1A5A7cjz05u/nABWXxJoD3NvPPnv2XWfcbDTkFTybjf+mie/A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796830157;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=2Kcp/ROT1rA0uPHcVwMi5G8Hzw3MtLunFzxUc0aXKlw=;
	b=QyRZuRal2q0HSYmWbEtjyei/k4R8ALC8jc/xS6Z2oeEKI7jk3yuVU+a/nxVdYaCUggKK
	 wftjgGXta7ROL+UAk5CCBD0OPi+ZEhhx55dtgx2lMVlJ8t6pm4aSIa1lWsSrjPqlytzaZ
	 3RVeGxphdzwHFE0JWJj25d/3dju41zxEOrRYBmipmqO6fuz+KhBSkyCMEfGrLTBCuDtNb
	 MMP1eNgYW9T6IV6ZhSqWB7ac/sB+RCpjV0me6ElmoiAZBHg5UDKSAX7jEgRzIzneX1tbh
	 9VoSDg4xb76llqyqETWv4mbkq+r78NbFGDkhLEpOOzQ31K5rRJGtFj0v7HA9MKUTBpw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=FLuJsr5A;
	arc=none smtp.remote-ip=209.85.160.176
Received: from mail-qt1-f176.google.com (mail-qt1-f176.google.com [209.85.160.176])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 30A11606A688
	for <selinux@vger.kernel.org>; Wed,  9 Dec 2026 15:29:15 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 30A11606A688
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=FLuJsr5A
Received: by mail-qt1-f176.google.com with SMTP id d75a77b69052e-537548b811aso7701341cf.3
        for <selinux@vger.kernel.org>; Wed, 09 Dec 2026 07:29:15 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796830155; x=1797434955; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=2Kcp/ROT1rA0uPHcVwMi5G8Hzw3MtLunFzxUc0aXKlw=;
        b=FLuJsr5A8zslihs1LBDgY8H2pmjTS72eEfBCpkzoqigKz/QRPgdvmt57eLHuirCu3q
         YvGTEyqvpKazfcjbCI/yd1PJYqrUgfSGEHPSG9TusZf9t72AHFiOjDnrTWAH0pJ3y8tu
         YNyoZmeNwTavJ9SpagCYlPBQ76qrt1JtWaXmWn0VMB5Jy40abq4dzk6HwEbsAdAeVlvi
         47hxlIoqj8nK2+sm/8jZlgpb9Kj8HVq/YDtGWxyUu7duV3zJKVWk/W9zcMk4yRLvEop0
         qHtbVqUXSVunF42nm/43CdAApwi4cucCuoNs9/wkjEQPvs1P4VEkRjxJZCUZIG63wGoL
         Rn4g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796830155; x=1797434955;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=2Kcp/ROT1rA0uPHcVwMi5G8Hzw3MtLunFzxUc0aXKlw=;
        b=eyk+oDt2TB+1D0xS63MZHLJwWu9E+BPctONrcfE2jU0pdQQFMkvm+kd6SuVFa73wQq
         qr5+66eQrA5ysJVq5iZbkO+NDhokrpQWeRubImRK+WJa45zqXUX3XsJclSM4ZwdbvJbf
         WMPTZo9ON18ajH9YFImrwcw1u8iuMqg8Nq3OQ3s+WfQj5icYFEmgPHTlLw6e/1eyPOaN
         XK2vg9pzF9eS7OWF+1qtBk/RoVpPr2x9UjImLA+T+jGxAUVW+9T3tIMs9MQNXGX8FBqG
         wpdEkecmVzvihGVXR1iEIHdVs4kgFXX1QJ4x5cg6fJ0jp3VozUnE6ONsCWNPuCbj4MOb
         FW4A==
X-Gm-Message-State: AB4q+uH9DHtiSHX5M+CjgY5G0puhDhJSjzK6ARbEkiJ4a0pwjqwBzOya
	QhrEyyI2l8ZSwCebSi6xODxA03cOyj6E0RPnvXNa7LYaK5x5zgdYwLetQ0uM4haJ
X-Gm-Gg: AZFdTZfNfkkzGP8fwW0NPAiTqa0ursutnYPGBzR8IwiDXPWDWvmvJQ8BVdu2oK51tID
	Dewe8QFMKExfX8AY41buN4QpxVrjkdb5WNnNwlfWtZj5IjNcY2gJoFxkC2cXXq+S4kHO2CX+Zvu
	QcK1q6w8xhxLAi/zidmo4Vfdo2qRWXFW5aasMECFJMSXN9CLHANAsRFk9dBuZ00TVC2O367W9iB
	JI8JFLsKhA/eT7wKCb7mY5kSK9xF7Z4bij748kfs/yXxB0RGiRjyfztUEAAUTz2WwdQUuD4jSwx
	BxkVcicf4YQcAXldaYi18ReEexTfQlUA1LrkrSK1siSx3Mpy9Byri24Z9N2ffq911xqQU3xVxeW
	anJ+OvyVSxK++CScf+Ar0NgX764xZ6yxgn+oeXrmxc77mrjEXWTYaSaNQikY7M/VhdEeR3mmjL2
	GhXJG0BKJnR7f/Q5q/sE+zM9Vcghoay4N/wbFsmguA8S+js0iwkENXBbxC18ai/r4ual3+lVpq3
	UMlTjbdJ8287N2TBBpnJoZJ831Hv+mDeCzmys0WXR4MRnnp+d1cH5TxkRCaFis44ELXliwNEosd
	ogTewGXtvpBMDPWhTWOtW/YL4GZd9YigGdvD76KtPrdj1EbiV0jZwOYKc36klhTgEX4UXNlHVzz
	KzFdE3Q6ktvEkl3ylQSPnm+bqSXcG3fG6+JR3UKYHQ3HKwYwuRMRl2F4Ry6Ny/GyabbCnh8L3EK
	kYYqKPAKALTV3vQVHavjalRq3W89c0LUrwWpaEknpS/g10ZQ==
X-Received: by 2002:a05:622a:4d1:b0:55e:636e:cd20 with SMTP id d75a77b69052e-55e7da22effmr45152841cf.32.1796830154864;
        Wed, 09 Dec 2026 07:29:14 -0800 (PST)
Received: from fedora (ec2-52-70-167-183.compute-1.amazonaws.com. [52.70.167.183])
        by smtp.gmail.com with ESMTPSA id d75a77b69052e-55e7c45bee0sm23557121cf.15.2026.12.09.07.29.13
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 07:29:14 -0800 (PST)
From: Stephen Smalley <stephen.smalley.work@gmail.com>
To: selinux@vger.kernel.org
Cc: plautrba@redhat.com,
	omosnacek@gmail.com,
	jason@perfinion.com,
	jwcart2@gmail.com,
	cahu@suse.de,
	Stephen Smalley <stephen.smalley.work@gmail.com>
Subject: [PATCH v2 01/11] restorecond: rescan the watch list on IN_Q_OVERFLOW in watch(), and make watch_list_add() watch a directory before scanning it
Date: Wed,  9 Dec 2026 10:28:39 -0500
Message-ID: <20261209152850.17653-1-stephen.smalley.work@gmail.com>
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

