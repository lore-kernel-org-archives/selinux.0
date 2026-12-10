Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.222.181
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796920786;
	b=UXHPQYTbvqcNaPzedw0TF0ZsID9Op01awPLZ9YwpLHTI+l3kR4E7B8UZxKdcYgG1saaf
	 ekgoq0JD5nG8hQcJt4NyeWtdwtjCYxUN8JI4fAGJUMgwo2UlMAAOAUJZY7NaIIF/36ra8
	 fciCbq2+YMmwCTHxVs7kiLE2yXLJYMQX5x2PPYuNE8iKZjQTO5uU4UppquFHcdBkYQVqZ
	 OvQRrKnMOOYmbS25UeWHyq/aynFD4Hh6nla1JxbKRnCWXGfs7PWmRkdMrX1vdMNg108fw
	 ZKgtwEAEOISV/PcobLXvKLtGU39o9ZqDHkJ9qhuHd8d5ro231HKfepLlVpzrR7upyZA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796920786;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=p/hY6tqqYi/H6A4QkXskLNu1iTOlVvRRdom0Y/ZXE8Q=;
	b=nQU3a+MFru1BOs3eUjxl/o0L1NvKeKEn0NnqMeGt0KKGCytGGDqfK0fgFOZBJUiJFozo
	 R+OZ7BLAbDFrUzQ87i1ifSXl5hMUD51wVgHyscvHcc/9X4Ajf2v/6V0jATLxkTyAln48F
	 Z17pxZ9HXtDojvdNV/JeBem23hcy/qOW5FsFE+ZbRo0NtRAlMl2uG6U/VI4ZX8J4vJCUP
	 osu+sARhewVgi8dwnZt3Ra/u46RY4FRdfl58FizrMCoKLFEJIuNGHJXysX0YcYLnfZTJr
	 GOq4Q90AK1CeBG+p6i+YC3lmORQbn2uOcIMT47gk6Rh07yrLCW4/9LPav2ODwkhAEPg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=CBEhhBlo;
	arc=none smtp.remote-ip=209.85.222.181
Received: from mail-qk1-f181.google.com (mail-qk1-f181.google.com [209.85.222.181])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 134D4606A325
	for <selinux@vger.kernel.org>; Thu, 10 Dec 2026 16:39:45 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 134D4606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=CBEhhBlo
Received: by mail-qk1-f181.google.com with SMTP id af79cd13be357-93f22a8515eso196428585a.2
        for <selinux@vger.kernel.org>; Thu, 10 Dec 2026 08:39:45 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796920785; x=1797525585; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=p/hY6tqqYi/H6A4QkXskLNu1iTOlVvRRdom0Y/ZXE8Q=;
        b=CBEhhBlowKjcCBvqrdTQBKfG1e7vENYgJ9xCmk0INnWBTd0noQfJy0hAaskUDQIw8q
         rnPdqTWOK9k4tmMrJ/v/YBGhUMpGb5vRjh6sXWHSkQKgompF/3HmG4N2TMc38/GuIDlo
         leUsS3zF3Kv/WUrqj5EuwcLH+uk/apiBv9zeBsgP8Rp+/JvGM1B9uwkzlaVG/XbhgYO8
         uBlSvuxGb2mObORL2BKAWCz9DtuW5rv0JEPcgOExcwBx9hd0GzWXfifX70eKi0EkvP2t
         8djeFzldT68GT6qdp7WoDB2atRvqL/IR/WiH0bKcjFw+tBx3yJLA0q2LzcOt0kfcV7h3
         0Lrg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796920785; x=1797525585;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=p/hY6tqqYi/H6A4QkXskLNu1iTOlVvRRdom0Y/ZXE8Q=;
        b=GQO+8uSMORvwpot0VQBJ6DfyVMSLMQMriaXsFf7Uk98+XMR+pW0ig8jJh07APYLfVI
         +VPac8llQNKye+aZ6RDu632pQtBPZfrWUP/sBlXv/Hk1W6fgu/4BvskHVwB9qG56wiQp
         VZmUYp2DSGCNeU5zTsZiGef6dBxefiXHij9Qh8nu4nhC5VbrEs+nx1rwKzjUklMO5F8u
         5N9/xBk6nN2q9JOY56I7LtVbhoHYYakR0DBSc/tdqQz4l5aFhdCnMPm98ksxBX1AyJnb
         KuwjOTAQgn/wmPXsQwKcIRfL533pjZIg4B7GMy3tqk+VOiEQQ5f/1l71KrvsTHZBAzQ1
         rebw==
X-Gm-Message-State: APuU4Z8pZSsw10Pyc7cD1deixJ5jNd7LKiXaquWuJOwxJ6StI2EJx0Hm
	XZ2clCkLB9FoRi1SlLXhyWQfmWuYpmkLbJulAez5DIjGNBQ4lHdOXvIfg8XxvMFP
X-Gm-Gg: AZFdTZdLVuiPtBmNeGKw62lDAYEzsjQ71g7ZyWOEFTOArW20+WPAyT2ImR1h9Kidl6h
	ZvYvuXg4Bfdw4kZellw28Df4Pv5dwgYhO/IoNaN7Qv2qUeLXzz46Y7wtRLeIICiN/HUmEf4Qru0
	Web46J823/YiKX+N46X5OzWmf4cyOOEUrHyGFVJ6OqL8A/36i/rAf7Mket9NA/G754ne0CnnVc2
	D/0S4o8bHR1b6a//RtyrT7zxOfYJuLdEUNbV31WpODb/5acip+ihrN+HNPFH9ouKZm8ipBMo0qs
	FvKZNw4cd/0LVa3YoomYNkN0JTN1Df9+ex8CC6pKHiA/swTOdSxYUvaCWIOvUHQXDcIYeuUQNZ3
	xaFLgm2f3O7faI7fdXgZyp2h1KaLHGRR0B7Qt90w4KY0iwyoz8KoetsEoJWeXSdgAg02NuwOm1h
	dCjZh67TfbZmswz5iCTYIuJLe5VXJVFp5bJm1EFSnqokmJWwhEpnDvVPtw66UgvnuQJlScqkZd1
	O2/0qroPIxW779sOwMi4meb4j+uETcz8ZzcwoWk6B81UnrOnmAKT+2EOCJP0Z5bhHXhyG/GDEgi
	BEa6SDQDqQ3ea/QFKmc3uVDXA6s+LiW9gs16Ja8XhoXosZyHp9wvoWGfMZxbhqyIZ8HGlbkE/9m
	7NMi4wVCZy2g2kqsckvjOPELVW/7O4/CeSX2HRORTGwjkhoECx9nHlLFiZsCXPkanMRRbofn0s4
	7yhcaoj3LecH4V2b/8uFAnIyGmhSPDppdn3oTFFNFuMXFz
X-Received: by 2002:a05:620a:410f:b0:949:6e15:e1d4 with SMTP id af79cd13be357-94ac2f55c76mr1217309985a.56.1796920780235;
        Thu, 10 Dec 2026 08:39:40 -0800 (PST)
Received: from fedora (ec2-52-70-167-183.compute-1.amazonaws.com. [52.70.167.183])
        by smtp.gmail.com with ESMTPSA id 6a1803df08f44-923c318a79dsm45013926d6.39.2026.12.10.08.39.39
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 08:39:40 -0800 (PST)
From: Stephen Smalley <stephen.smalley.work@gmail.com>
To: selinux@vger.kernel.org
Cc: Stephen Smalley <stephen.smalley.work@gmail.com>
Subject: [RFC PATCH 07/35] libselinux: preserve open status on AVC initialization failure
Date: Thu, 10 Dec 2026 11:38:51 -0500
Message-ID: <20261210163920.26034-7-stephen.smalley.work@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261210163920.26034-1-stephen.smalley.work@gmail.com>
References: <20261210163920.26034-1-stephen.smalley.work@gmail.com>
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

Record whether status was already open before initializing the AVC.
On failure, close it only if this initialization opened it. Leave the
enforcing-mode read and normal AVC teardown unchanged.

Reference: ANT-2026-BLBWCMP2
---
 libselinux/src/avc.c          | 5 ++++-
 libselinux/src/avc_internal.h | 1 +
 libselinux/src/sestatus.c     | 5 +++++
 3 files changed, 10 insertions(+), 1 deletion(-)

diff --git a/libselinux/src/avc.c b/libselinux/src/avc.c
index 25925b6a1b29..c9009bb17f1d 100644
--- a/libselinux/src/avc.c
+++ b/libselinux/src/avc.c
@@ -151,6 +151,7 @@ static int avc_init_internal(const char *prefix,
 {
 	struct avc_node *new;
 	int i, rc = 0, enforcing;
+	int status_was_open;
 
 	if (avc_running)
 		return 0;
@@ -212,6 +213,7 @@ static int avc_init_internal(const char *prefix,
 	 * a setenforce after the mode was read is always reported by
 	 * selinux_status_updated().
 	 */
+	status_was_open = avc_status_is_open();
 	rc = selinux_status_open(0);
 	if (rc < 0) {
 		avc_log(SELINUX_ERROR,
@@ -235,7 +237,8 @@ static int avc_init_internal(const char *prefix,
 	return rc;
 
 err_status:
-	selinux_status_close();
+	if (!status_was_open)
+		selinux_status_close();
 err_audit_buf:
 	while (avc_node_freelist) {
 		new = avc_node_freelist;
diff --git a/libselinux/src/avc_internal.h b/libselinux/src/avc_internal.h
index 3c21ffef1500..a187ad171fe9 100644
--- a/libselinux/src/avc_internal.h
+++ b/libselinux/src/avc_internal.h
@@ -35,6 +35,7 @@ extern void (*avc_func_release_lock)(void *);
 extern void (*avc_func_free_lock)(void *);
 
 /* selinux status processing for netlink and sestatus */
+extern int avc_status_is_open(void);
 extern int avc_process_setenforce(int enforcing);
 extern int avc_process_policyload(uint32_t seqno);
 
diff --git a/libselinux/src/sestatus.c b/libselinux/src/sestatus.c
index 7c2d2cc3035a..6a320cb65dc1 100644
--- a/libselinux/src/sestatus.c
+++ b/libselinux/src/sestatus.c
@@ -46,6 +46,11 @@ static int fallback_policyload;
 
 static void *fallback_netlink_thread = NULL;
 
+int avc_status_is_open(void)
+{
+	return selinux_status != NULL;
+}
+
 /*
  * read_sequence
  *
-- 
2.56.1

