Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.222.180
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796826389;
	b=mfY0OP/n69/tpSnsM0SZ8suf90dTwToPkSw9IUOFHpci6DY6dwXXwQ9wx3iGR+t31tow
	 re8RBd+SDFX6Or5D5zAY+nhukdKiQLKUgWDx6I/Am6HAFDvRemGvBeqr7a79WevPpgenJ
	 s5ThYGuPtMX+sCj1yl1veSpfg4x+M1veESVYQ/vISm7FlsVZGp+rZ0CVUsFtOzzc75zCm
	 7I7cmvcWRdJG2L2iIUgDygVVTTTes99U3Jrg6/woVD3qj7W2/6k6GTvmkpdjAL2zmF1+8
	 ZJvwmhumIqlPwDalPJgI6sRuadoPY2khyxzMjzQ0eNA6D5M7oX1/UUZoVhtRAcu2+Ag==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796826389;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=pOQxsrsZ5cHFV+PoRS3djRZg/CyU0GlNPzG3WDukZk8=;
	b=R8JflQewva1Mw55rN3MlCCjy3REreCrrNnxdJx121rWkxltGtucsRfm70UmeSK3uIJD0
	 AsrUz9h8W63kZb3Xd24L+8d0qOaIdzpZJfrSzGxbedac+BqesIp4+e/lCWWpaPQ/kJ2Yi
	 QdNc6GITHud/4nhezK4QMy5VUT3UrrI7S7bl+0jwtYJmkYlUupkFLUuOgzE8KuxK/fMtO
	 syHVg4elIrvo/ifw6w/jMIFatCTEdOrmvjX+249Vr0ps9lPSJJwy7gwcc/a+46InLiuBp
	 tHIbbHKgapI+Leu+VJ/HfXDTZjToXlyF0BNflMfdy5fTkeS4q+yOnEEtGcp0B9Y75gw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=SVqxOst6;
	arc=none smtp.remote-ip=209.85.222.180
Received: from mail-qk1-f180.google.com (mail-qk1-f180.google.com [209.85.222.180])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E0B24606A335
	for <selinux@vger.kernel.org>; Wed,  9 Dec 2026 14:26:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E0B24606A335
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=SVqxOst6
Received: by mail-qk1-f180.google.com with SMTP id af79cd13be357-949664ee41cso124401685a.3
        for <selinux@vger.kernel.org>; Wed, 09 Dec 2026 06:26:28 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796826388; x=1797431188; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=pOQxsrsZ5cHFV+PoRS3djRZg/CyU0GlNPzG3WDukZk8=;
        b=SVqxOst69WM0cw2DWccVqioGXfr5Q2r/we/d55hogwSCd0UWPG1yC0VCg8f+dfV2NG
         wJ6sslBPOKfZr5q0eznBJw32NeyvTOdXoBJrk655a3wulwE2/VfCa6bDVveqy0YyaHOz
         d5hn5vcirXcoYhrgpyDdXCrT61zb9Tkx0t0hfB76m+QUe04wU8p1PotC/GnLjFzE4pHI
         Vd54c+yEaoXSoN2UodmMJH+b4SJxbIUiAqnsCXx84JPTmqYEvtFoij4+1H7N3UrFeuOU
         53jUEy19FftYJOffZqwlHBOfE8B8SkzRdWoEzHuWoiv5tceMLeLTnC8WJ9gQJyEowKWP
         iYBA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796826388; x=1797431188;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=pOQxsrsZ5cHFV+PoRS3djRZg/CyU0GlNPzG3WDukZk8=;
        b=s5oi0JxUbU5h0g5ShVJ8cIBFK1igA37y3rvayvoDZzPJr+BHOdu0EY3Dx1kKW4rhm4
         REm7hNuajc8lMUlsXd/bwkrKMHrGsFzoY6gXC8r6FlsdaejyKjJ4/lauklaqnibWKNKQ
         kCF8Nq4tn9ntbgDuNqhGfmiU89e3T3x48ZaISSVbZBpuRxCvZpU5zo1QZalQHrAfeh76
         yJOjpMGGL8BM4nbDiavspS4ssOHL2iSMEqK8tT/EL6N2NA/bVXEqPq6yoHGqTAGMn/1x
         Rb+Ksa/JizdyqHuJwn8tfwWst8RMWtMkhCOAno+EXXpcXf5yqxR7bO0yYCbqwQQTEdQ/
         T8Ow==
X-Gm-Message-State: APuU4Z/KEphd5JW1Z8vrgiWelGjW4GqXTEbq81ReQ9+mGRMjR/VC6lNl
	W7qp0mmgUQjcXucc0B/9TkLr0yYiFmnOA0ZvkyQT7X70umiAAHI8ePCyclWFNkjR
X-Gm-Gg: AZFdTZfD7JVWgxrpT8iaS9bUyTJWWl86a4IdFO0VNUsJofysMOr+DWxfYxuAjfOog6d
	YqVxTPlwD/danzWFrCeRXuv3P8XGZgYwQtq24zAEfI0hCt50B0n8WXr34JZaZ5zEeRGmhlNO5Lf
	LqIb1ISscUW+SxMa/IIG8Mc7TJghClI+xgBEMM3hvQoE1QPV/g5KOMT4+RwE9vj67xIiud88e3y
	zOSEZepmsy3TbFd5wh5efJBM3a1Ipo2fEdS3TvAxtvJyhHnjalakxP9VOKn5f9KcGgZ4CqLZuWM
	mV/aLJ/e6CLliICliD4LcJCp4X6+AuQ/CmyxdfSHF4+/Zt3TXY7djK+BlNVI/aJRuRo5Uij3BEh
	ndGnDFwP6HnT9adhocn6XD7tzcGh5C1jktotakV42W69rjeflVOHIBoDSYKS2G0trry0Scv+hiq
	UHQwDj7ISglZIlswT8TQsmO5a36ypV+XagadAfTxNwA65hW0BkGNIwTHbuiAv88UCyLyvvZe0X2
	xehquCjvVMTe3uRD57Ow1j4QNz+EMz+UllF30kB8urEBTWpWUgmE5bYN9shpn3BNer2qHWzxJGK
	K9moUYbxIRHXbWmPxQ011hSkhsZidnA36EwRoXq9jqPT3L6jmm+O/aTflA4z/bB7guchQpjBEiu
	lbKdI3bBpGkLz55wBnl+lkaaP+wbHN80cDzgYtjITQELHdGedmASXgpgaHp4KK9878O5eL2TTrZ
	T4Zl8SkyGDRk87O1MLsnaemcE+hqI9dpE7SpGqHiGpDsdgK7w=
X-Received: by 2002:a05:620a:4446:b0:949:81fb:c7d7 with SMTP id af79cd13be357-94ac2e8fee3mr476230385a.83.1796826387759;
        Wed, 09 Dec 2026 06:26:27 -0800 (PST)
Received: from fedora (ec2-52-70-167-183.compute-1.amazonaws.com. [52.70.167.183])
        by smtp.gmail.com with ESMTPSA id af79cd13be357-94ac44289eesm189947085a.20.2026.12.09.06.26.27
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 06:26:27 -0800 (PST)
From: Stephen Smalley <stephen.smalley.work@gmail.com>
To: selinux@vger.kernel.org
Cc: plautrba@redhat.com,
	omosnacek@gmail.com,
	jason@perfinion.com,
	jwcart2@gmail.com,
	cahu@suse.de,
	Stephen Smalley <stephen.smalley.work@gmail.com>
Subject: [PATCH 03/13] libselinux: load customizable_types before the restorecon walk and fail the relabel instead of resetting the label when the list cannot be read
Date: Wed,  9 Dec 2026 09:26:01 -0500
Message-ID: <20261209142611.127630-3-stephen.smalley.work@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261209142611.127630-1-stephen.smalley.work@gmail.com>
References: <20261209142611.127630-1-stephen.smalley.work@gmail.com>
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

Reference: ANT-2026-NYZBT40P
Signed-off-by: Stephen Smalley <stephen.smalley.work@gmail.com>
---
 libselinux/man/man3/is_context_customizable.3 |  6 ++++-
 libselinux/src/is_customizable_type.c         | 18 +++++++++++---
 libselinux/src/selinux_restorecon.c           | 24 +++++++++++++++++--
 3 files changed, 42 insertions(+), 6 deletions(-)

diff --git a/libselinux/man/man3/is_context_customizable.3 b/libselinux/man/man3/is_context_customizable.3
index 3c04f377..24810abf 100644
--- a/libselinux/man/man3/is_context_customizable.3
+++ b/libselinux/man/man3/is_context_customizable.3
@@ -15,7 +15,11 @@ administrators set on files, usually to allow certain domains to share the file
 .
 .SH "RETURN VALUE"
 Returns 1 if security context is customizable or 0 if it is not.
-Returns \-1 on error.
+Returns \-1 on error and sets
+.I errno
+appropriately;
+.B ENOENT
+means that the file is missing or empty, so that no type is customizable.
 .
 .SH "FILE"
 .TP
diff --git a/libselinux/src/is_customizable_type.c b/libselinux/src/is_customizable_type.c
index b39539bd..6325e61f 100644
--- a/libselinux/src/is_customizable_type.c
+++ b/libselinux/src/is_customizable_type.c
@@ -10,6 +10,8 @@
 #include "context_internal.h"
 
 static char **customizable_list = NULL;
+/* errno to report while customizable_list is NULL */
+static int customizable_errno;
 static pthread_once_t customizable_once = PTHREAD_ONCE_INIT;
 
 static void customizable_init(void)
@@ -20,11 +22,14 @@ static void customizable_init(void)
 	char **list = NULL;
 
 	fp = selinux_policy_fopen(selinux_customizable_types_path(), "re");
-	if (!fp)
+	if (!fp) {
+		customizable_errno = errno;
 		return;
+	}
 
 	buf = malloc(selinux_page_size);
 	if (!buf) {
+		customizable_errno = ENOMEM;
 		fclose(fp);
 		return;
 	}
@@ -33,6 +38,7 @@ static void customizable_init(void)
 	}
 
 	if (fseek(fp, 0L, SEEK_SET) == -1) {
+		customizable_errno = errno;
 		free(buf);
 		fclose(fp);
 		return;
@@ -61,8 +67,11 @@ static void customizable_init(void)
 	}
 	fclose(fp);
 	free(buf);
-	if (!list)
+	if (!list) {
+		/* An empty file defines no types, like a missing one. */
+		customizable_errno = ctr ? ENOMEM : ENOENT;
 		return;
+	}
 	customizable_list = list;
 }
 
@@ -73,8 +82,10 @@ int is_context_customizable(const char *scontext)
 	context_t c;
 
 	__selinux_once(customizable_once, customizable_init);
-	if (!customizable_list)
+	if (!customizable_list) {
+		errno = customizable_errno;
 		return -1;
+	}
 
 	c = context_new(scontext);
 	if (!c)
@@ -83,6 +94,7 @@ int is_context_customizable(const char *scontext)
 	type = context_type_get(c);
 	if (!type) {
 		context_free(c);
+		errno = EINVAL;
 		return -1;
 	}
 
diff --git a/libselinux/src/selinux_restorecon.c b/libselinux/src/selinux_restorecon.c
index 73f66435..0cb4c878 100644
--- a/libselinux/src/selinux_restorecon.c
+++ b/libselinux/src/selinux_restorecon.c
@@ -811,8 +811,20 @@ static int restorecon_sb(int fd, const char *pathname, const struct stat *sb,
 	}
 
 	if (curcon == NULL || strcmp(curcon, newcon) != 0) {
-		if (!flags->set_specctx && curcon &&
-		    (is_context_customizable(curcon) > 0)) {
+		int customizable = 0;
+
+		if (!flags->set_specctx && curcon) {
+			customizable = is_context_customizable(curcon);
+			/*
+			 * ENOENT: no customizable types are defined. Any
+			 * other error leaves the answer unknown, so do not
+			 * reset the context.
+			 */
+			if (customizable < 0 && errno != ENOENT)
+				goto err;
+		}
+
+		if (customizable > 0) {
 			if (flags->verbose) {
 				selinux_log(
 					SELINUX_INFO,
@@ -1646,6 +1658,14 @@ static int selinux_restorecon_common(const char *pathname_orig,
 	if (!fc_sehandle)
 		return -1;
 
+	/*
+	 * Load the customizable types before the tree walk: the walk keeps
+	 * a descriptor open per directory level, so the owner of a deep
+	 * tree could otherwise make opening the list fail.
+	 */
+	if (!state.flags.set_specctx)
+		(void)is_context_customizable("");
+
 	/*
 	 * If selabel_no_digest = true then no digest has been requested by
 	 * an external selabel_open(3) call.
-- 
2.56.1

