Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.160.180
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796920790;
	b=xyS+lEAuAoIiVxURzOrXiIQuh7p0r2eyEWFuIOLv9LyQGAt/r1l55W5k80sT9tLKX+yW
	 iwSb9hG7C3Mx3PyZx5ZZX/qyj79Eot3z0iHCmetiJFmz6Yq6xq4eRUUBTFX8XKKsVw1z8
	 94lSZAanNctwbFtZQz43Xr3U2tqkBvzG71qkTJ1bHsxmvb+rSvlU+yQvie3dXzU50shCJ
	 NuRx5bi7fzWXZhDYgxGKLD5nywkdIwa1LXv6aWItDbS6CCWAvRKocThYjZpPPa4On5yBy
	 sRLJS2Tzu1e91osoXLBLJuxeOciwhB6EenSGkTQ88WRk1wrBFVzwEhJnKlY/ENBL2rQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796920790;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=+yr0N/LSabJK/IOC7wDJ/2SK5E/JW7mjo3qK+ikYVoM=;
	b=fnwdSoTqD7uOfrF18DoYTVqCrj6pI53kp2rAF0EPTWyaRT0cbprZDFfhDOXq+IAfh41e
	 BfDcA2C9miMMg4BgQKEG4sM1luPpIb0wIijY63NZfGEKf8PBjMLG4x9Q58JxPIQpfYJD1
	 WtDb576Y1i5F9lgGYWe3sq4HHvN190TuZinYS0JAhd2hIXD2LyjuTdfAafzPh89lj4oMJ
	 pFoQW1nHPECN3x5FdI1YBTsK9+LhhYJ+tGy/eXUfRRUxClTmYLDJCpnjivSUGe5UWEgNU
	 Sot0k0q6u232xUrwsqNosLa6c49hNCgaa4cLlb/80OXopob2rjupGTmDSslSSKyomYw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Szj0FPEV;
	arc=none smtp.remote-ip=209.85.160.180
Received: from mail-qt1-f180.google.com (mail-qt1-f180.google.com [209.85.160.180])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4BF5E606A68C
	for <selinux@vger.kernel.org>; Thu, 10 Dec 2026 16:39:50 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4BF5E606A68C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Szj0FPEV
Received: by mail-qt1-f180.google.com with SMTP id d75a77b69052e-55d846e884eso5507141cf.2
        for <selinux@vger.kernel.org>; Thu, 10 Dec 2026 08:39:50 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796920789; x=1797525589; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=+yr0N/LSabJK/IOC7wDJ/2SK5E/JW7mjo3qK+ikYVoM=;
        b=Szj0FPEVRhH2zAdKh/lal2eGG8TDfPeHrM3XxUBAsiRUwadXbv1JwKmNGnG1EsVzmX
         UNw5VMbJbIDKNgWTH57EE9f19jmyOIF99PITfKcmJfo7cDM1gSBLBD3YfhhED6iGk5/w
         sSAU6cmAJckcB0bXltpBTn7AuVEUGuNJhOOOmR1swLGKqn1URCBWq9EMOTBWPdRcM3Cz
         /KhLUPuxrliP9LFt2JbER4inYBEWpDwgqQZPiCJffO6UM9d3pQgtpdgMd3mGlrkJlfiA
         QiC6InpzMX5k/MLU9gLAQUstE6aVZzsWv9+1pecf2ogGJvm5UoxsBxzjtAEJHnbZaI9k
         kmWw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796920789; x=1797525589;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=+yr0N/LSabJK/IOC7wDJ/2SK5E/JW7mjo3qK+ikYVoM=;
        b=k2E+z7N4U1XIWhdvC/Tkjp8YjLehVPadNHACUDBWMR81pSelXvdF8ku4BUO0fDS4Gq
         XEqsYYQBAZRWE4PQZ6v7A6F2kBJ54GzBgt+gDZxCk48mUyk55hkT+qa3KXnVqui0zALv
         Px6Fe09rprzU6LwSBHpHCnj7dJqBCOadBtGhWnnLU9EDANKZyjEG77SH/CwUFSrgrA1x
         saxWAKfjECBZPGvbKODCT6OW0U5ueFvks/XLa5i7xgMoOftrdGvpA+k/pulZteF7hoB1
         f07ihnnJvW7nNwZz3ik5H+F9EV0HNakokwYvUfVlFebbfcrJ49auJBgbYejhf5C9h3O9
         QrhQ==
X-Gm-Message-State: APuU4Z8bCoZC9MYb4BvDNHoukx21YzbGHv1BLyXzsVTj4HNpBj4957bt
	XnppEoXCoLRzLspVqXYDqTla/iKyMtHVOinGh28CC44O7HTssZKRjD9eTC1iOTVF
X-Gm-Gg: AZFdTZdpKmYMs4VzV8NhjXHTyyTDQrVJ1ViNXAfkMy+KeueMdLzTsHtQ4NipMjueNPj
	PJ/QQLQ5/z6JpjUuqgnGtij4wet3gyrDNOOY9lU5x8xPTlUal+ElVAZXqO8Njsr2E24lTWq0QIX
	GUFO0oO5BFnaWZ7K/KKXoaQI74Mgjc+R43TRppKPvAs5176x1Gn0iowaNZT7YAVAUMJ1wLkytJK
	g0HUgzVxb1MoWUMFCQ49q/Cnc8vgzcGuNoVIyyVCXlvfcrxtDq+yLIzDV8qUqta9meS5sHf08Oz
	ZIfpo3UCgLDr5Nj72x3yiX8q2pwoJQyqssnp7TrKwJcWW6VdHrMbjAYSbW2OlIOIC3gmwS5cY2u
	zfmSZk9aevEcbMN62sXbpKKUZAYd302LTnRpv5aF/opR/vBtvAXlJQgAEwoHPUG0AGnUdq6rB0l
	3IrunWv3hLrptkEEPA4dHOdfAgkIbO2L5AiPsjpmqy1ZGNkUYriVa9pcgIoh1LadhmKxlE67EzD
	GerKMgrOGvnlCYmDjZjKShw9mvaHqnSQ0jPwuYbXgwMzrGrppt82cRU4t2pRegjXTqBlnGrC0vX
	V1h2tiMxVgzGgK0c61drMw6Zph7wfFEz0toSNV8B9nTwo3qfHB7EwRZO8eag5ZuJVaPpPDb4ibe
	UgO9a+lDzi0+sdjeWt1g/mMqa0nO5HcomkYwkkT9lLga7UJTD9gBbQZc0vVyWu9QMQkTlr6oqO8
	BZQZjqhuja2YpWuVp9SkM421zdDCH1UwZcP2DNZ55+bU4ObA==
X-Received: by 2002:ac8:5d56:0:b0:55d:33e9:59c with SMTP id d75a77b69052e-55e9908fb8cmr3239491cf.15.1796920784413;
        Thu, 10 Dec 2026 08:39:44 -0800 (PST)
Received: from fedora (ec2-52-70-167-183.compute-1.amazonaws.com. [52.70.167.183])
        by smtp.gmail.com with ESMTPSA id 6a1803df08f44-923c318a79dsm45013926d6.39.2026.12.10.08.39.44
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 08:39:44 -0800 (PST)
From: Stephen Smalley <stephen.smalley.work@gmail.com>
To: selinux@vger.kernel.org
Cc: Stephen Smalley <stephen.smalley.work@gmail.com>
Subject: [RFC PATCH 15/35] libsemanage: distinguish incomplete writable HLL modules from caches
Date: Thu, 10 Dec 2026 11:38:59 -0500
Message-ID: <20261210163920.26034-15-stephen.smalley.work@gmail.com>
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

When listing a layered store, check writable module contents before
ignoring an orphan CIL cache. Report inconsistent local HLL metadata
instead of skipping the module or inheriting a vendor language.

Reference: ANT-2026-87ASFN4F
---
 libsemanage/src/direct_api.c | 66 +++++++++++++++++++++++++++++-------
 1 file changed, 53 insertions(+), 13 deletions(-)

diff --git a/libsemanage/src/direct_api.c b/libsemanage/src/direct_api.c
index b989a9db363c..1be50ec73f58 100644
--- a/libsemanage/src/direct_api.c
+++ b/libsemanage/src/direct_api.c
@@ -95,6 +95,49 @@ static int semanage_direct_get_module_info(semanage_handle_t *sh,
 					   const semanage_module_key_t *modkey,
 					   semanage_module_info_t **modinfo);
 
+/* A vendor HLL cache has a regular writable CIL but no writable HLL
+ * or language file. Missing metadata alone does not identify a cache. */
+static int orphan_cil_cache(semanage_handle_t *sh,
+			    const semanage_module_info_t *modinfo)
+{
+	struct stat st;
+	char path[PATH_MAX];
+
+	if (semanage_module_get_path(sh, modinfo, SEMANAGE_MODULE_PATH_LANG_EXT,
+				     path, sizeof(path)) < 0)
+		return -1;
+	if (lstat(path, &st) == 0)
+		return 0;
+	if (errno != ENOENT)
+		return -1;
+
+	if (semanage_module_get_path(sh, modinfo, SEMANAGE_MODULE_PATH_HLL,
+				     path, sizeof(path)) < 0)
+		return -1;
+	if (lstat(path, &st) == 0) {
+		ERR(sh,
+		    "Missing language for writable module %s at priority %u.",
+		    modinfo->name, modinfo->priority);
+		return -1;
+	}
+	if (errno != ENOENT)
+		return -1;
+	if (semanage_module_find_path(sh, modinfo,
+				      SEMANAGE_MODULE_PATH_LANG_EXT, path,
+				      sizeof(path)) < 0)
+		return -1;
+	if (lstat(path, &st) == 0)
+		return 0;
+	if (errno != ENOENT)
+		return -1;
+	if (semanage_module_get_path(sh, modinfo, SEMANAGE_MODULE_PATH_CIL,
+				     path, sizeof(path)) < 0)
+		return -1;
+	if (lstat(path, &st) < 0)
+		return errno == ENOENT ? 0 : -1;
+	return S_ISREG(st.st_mode);
+}
+
 static int semanage_direct_list_all(semanage_handle_t *sh,
 				    semanage_module_info_t **modinfo,
 				    int *num_modules);
@@ -938,8 +981,8 @@ static int semanage_direct_write_langext(semanage_handle_t *sh,
 					 const semanage_module_info_t *modinfo)
 {
 	int ret = -1;
-	char fn[PATH_MAX];
 	FILE *fp = NULL;
+	char fn[PATH_MAX];
 
 	ret = semanage_module_get_path(
 		sh, modinfo, SEMANAGE_MODULE_PATH_LANG_EXT, fn, sizeof(fn));
@@ -2825,7 +2868,6 @@ static int semanage_direct_list_all(semanage_handle_t *sh,
 
 	int i = 0;
 	unsigned int r;
-	char fn[PATH_MAX];
 
 	struct raw_module *raw = NULL;
 	int raw_len = 0;
@@ -2902,17 +2944,15 @@ static int semanage_direct_list_all(semanage_handle_t *sh,
 			goto cleanup;
 		}
 
-		/*
-		 * A writable directory without lang_ext only caches the CIL
-		 * compiled from a read-only HLL module. Once no read-only
-		 * root provides that module any more, it is not a module.
-		 */
-		if (semanage_ro_root_count() > 0 &&
-		    semanage_module_find_path(sh, &modinfo,
-					      SEMANAGE_MODULE_PATH_LANG_EXT, fn,
-					      sizeof(fn)) == 0 &&
-		    access(fn, F_OK) != 0 && errno == ENOENT)
-			continue;
+		if (semanage_ro_root_count() > 0) {
+			ret = orphan_cil_cache(sh, &modinfo);
+			if (ret < 0) {
+				status = -1;
+				goto cleanup;
+			}
+			if (ret)
+				continue;
+		}
 
 		ret = semanage_direct_get_module_info(
 			sh, (const semanage_module_key_t *)(&modinfo),
-- 
2.56.1

