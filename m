Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.160.176
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796830160;
	b=JARHiJ9f9ovT2DBo3hZAsoNbm4r9vdEBH7Qk/WWppPjTj/I0F1VJlk3UgVx6RSh+NmOg
	 UkTkLAm/9V32QqvGlbxBmLYGjGOCP9mQ20pg3Eo5oQzsRQH0Rl956VcjJiIEoi8oo+CNV
	 1i0VNoVqotzRYe7b0EGZkn/j3m/5i5vuAkFao68vttLgdNSif+nwK2RplntsE+Eld0Gf6
	 mnlQHba3lI+I1Hlg1ywIS4q/sWVYlZutWoxho17fhei6Y9KvQ+YXr7TNfw9SsB4VXgEym
	 iSOhgy2DhkAdTCO4wHfyMzV72V59p0zHavFCN8M93fn5j0maBHHI4a9mQ8rcojh+nkg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796830160;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=pOQxsrsZ5cHFV+PoRS3djRZg/CyU0GlNPzG3WDukZk8=;
	b=Hw+spmZLTZchLwaFbFiSOyVD3yTYaYBfgX6fwvYXfVsbexBoFUimp9a21gWEpdLdn1Nd
	 mmKquTfoaZ6JkdZtF/G2a5oBkWAQW5Ct/8Fik0ZTVXFXADpKbt3fH1idl+lCLyB9ijJCo
	 9fyMwIPjqluh8Rch+pfRJgL8MDehGCx0HJy0/hujrOyQ6y/58X2XHJcWNqVZn28ZDdSIE
	 vDRJu6zYIaPcrKWJFWrP4dHBj38d2VWtfaJwNRtPBpo4/ik5r+AxPK4bXCNrYnnvsY/TE
	 PBbjp5hfOtJ10B5ed2l5nDO/VBIOM9fELYr6DfE/8sMALfIkdj6xWFqyBgGx/L566AA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=m5nEEAac;
	arc=none smtp.remote-ip=209.85.160.176
Received: from mail-qt1-f176.google.com (mail-qt1-f176.google.com [209.85.160.176])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 31DDC606A689
	for <selinux@vger.kernel.org>; Wed,  9 Dec 2026 15:29:17 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 31DDC606A689
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=m5nEEAac
Received: by mail-qt1-f176.google.com with SMTP id d75a77b69052e-53664b4860bso9854141cf.1
        for <selinux@vger.kernel.org>; Wed, 09 Dec 2026 07:29:17 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796830156; x=1797434956; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=pOQxsrsZ5cHFV+PoRS3djRZg/CyU0GlNPzG3WDukZk8=;
        b=m5nEEAacLRMNwo411Tb9CAMjgUOBBD2DfJd1A8h6zQgTagXkDQKF4H7mZFXF/NqInq
         IP4Trwe7Ehku0ZwRg3Ge1z6Q9YBJ4ZTTn/Q/4Fsq78jVIK2/h6CPhV42i9XDvXXHShOP
         gtz9ZWV+5FH77z5Iigu2o1ra8quXz7/nl6N6QCVKrLdc1fGmCvIixq8E5lXQpdWxEM5k
         IjlvICCeCthn82WEtdGrvRqnRjRtdjbLCw3mKzuCbXuJCWe9XWKXTRZfIMjGf0RpGWWw
         7AEXKxfKyzNfJScIsq+b7r2sMf/paKtYK5XeULM49+hWMoKPPWngYqVN6KkItFOIrdpJ
         yMCw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796830156; x=1797434956;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=pOQxsrsZ5cHFV+PoRS3djRZg/CyU0GlNPzG3WDukZk8=;
        b=oFe7xSrMqZoitsb2qTXHXtpGS09YQcHlhNKcKE3569CbifIazjfmvXG/h9ThTiCqdU
         ZSWt8s8E9PqaxjCDvAZ4AjxA+i0Q2E5eX2S2AFMk10daBxFOraAarFM/9gCCG41Jq/Gk
         KjgUsaB80WAIk3rCWGA/LzXTdhG1gPNnaleCNNEJzUUoNuiC6arK5KX6xcDMfwj2A+Fg
         /nGsruuDQFUdOPw6rjZzzE0Dda90lp6u8f4L5/3Bk7FTbu02MYp0k5tZqJMcrRtGPbuN
         90QM0eWPsyki3cgRRZ3tiZKsPm44dCc6G/V6zTfOe3TcJhHcLf++Jiqo40tk/34Vh6ks
         tNvQ==
X-Gm-Message-State: AB4q+uHVaSD8GMJOyoK9TIlp8PMCT0qSTxlJwoxUrs66mV+rcxegfgL1
	4SDfboNuof1IlZi0ygixVwTN9aWvO7ORqKvG+CH3OgA54VmD4fzUVGrBaifsiEXR
X-Gm-Gg: AZFdTZeKaTRTjwalkfm47CeGksdtzjenGfjE6JfEJPpGLAlN9FPXbT9EkWTRONleYGm
	JizY93PfOJ7v4+gVuiVRLgWl4NyMaygNey71uh6GXB8osRKLHytGy2Lmy7zQrmFw8hAqzlt8uRz
	XcVCv6Ezf99rvOYbx7QJHFTJUfxB+Qc4ceTo7FshdAnYO/YbqAuL0r1eqD6zRCW79PtNUPpiUgn
	vpMgVV8MXdphVJDEzSOVWX+vZNUPMuaPxtIf9wDCCbwUkef9fUZ7AsVLbDwEnlTr0phXFsWyb3m
	av4chhwepHpVCT3oVfIKTHeZW/zBssnXGKKbpfiu89KYPR0UYtnSCdHwpgOuESXgAT627HeFF4f
	HrQWVUyurJ61ezVPUjHNltRE0ad2yCC7raZCNlH4cxsMN+vExU5CVFwjl9kkAMIwekaacucy6oa
	xINq/Be/aQRE2GDgJgL5d8XNJ33++xhqVprp8sHUbw2MZtE4NOGXzoOn1wouCpBuj1PPCIZAWMU
	bUPnJhdQTFCHi9c75Nsv2Q5M0aWS7xklIen1EzEOkbOzGMaIP57h1hU/O+V4pwBCcomNA+TYRLL
	uWDmShB5YfT0jgmX7gRoxNX2X20fii/BxcI//XhSHQv0cGK6o+YZy489dGZpPR+uEKox+FEpvdZ
	k8/2SNIGX019VMVJc4WdVvzY8lKtfOKr828kNhi9dM+RqGNzSc1RowwE2jTq5dPdjGbDXlmOevv
	aHgywvrqxHlwAoJiPriVdItdGalupUQWJCNOp/Y+GlfCtmEg==
X-Received: by 2002:ac8:5d02:0:b0:533:33ed:c39d with SMTP id d75a77b69052e-55e7d9044f5mr39741891cf.7.1796830155997;
        Wed, 09 Dec 2026 07:29:15 -0800 (PST)
Received: from fedora (ec2-52-70-167-183.compute-1.amazonaws.com. [52.70.167.183])
        by smtp.gmail.com with ESMTPSA id d75a77b69052e-55e7c45bee0sm23557121cf.15.2026.12.09.07.29.15
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 07:29:15 -0800 (PST)
From: Stephen Smalley <stephen.smalley.work@gmail.com>
To: selinux@vger.kernel.org
Cc: plautrba@redhat.com,
	omosnacek@gmail.com,
	jason@perfinion.com,
	jwcart2@gmail.com,
	cahu@suse.de,
	Stephen Smalley <stephen.smalley.work@gmail.com>
Subject: [PATCH v2 03/11] libselinux: load customizable_types before the restorecon walk and fail the relabel instead of resetting the label when the list cannot be read
Date: Wed,  9 Dec 2026 10:28:41 -0500
Message-ID: <20261209152850.17653-3-stephen.smalley.work@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261209152850.17653-1-stephen.smalley.work@gmail.com>
References: <20261209152850.17653-1-stephen.smalley.work@gmail.com>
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

