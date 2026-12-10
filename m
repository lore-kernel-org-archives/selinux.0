Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.160.178
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796933605;
	b=0gzCg//bxXVchkto98n4QcFAQPgk3JXijvsECTNvr9Q6iZT/FcxNGg85rs7DOhWZTbnP
	 nk+lAvMWgVi982HxmIuW7O4fGzRjUE30maEsj0CKS2ds+8WjjAhmWs3lz/vtfregaCVs/
	 xBCgGslBp88E7GxSzisH6yvU3wCet2ZJxSa9sUHyaAyxK3ZT3O6LwtlIchB9m+VnBcIzm
	 XBO5iFYH2MAPIALJxbqEBp4Q/OfcW0kKzmLpVieQTcp9EZe3pTIlEyZLskFeF+oWdL6Rt
	 eMGNNwFo312UkhR51S3BDI/qYSmGsFp6Lsh/rU1M3b9UBSWgJpCATGh0IyC9sPKlzrg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796933605;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=Mg8LA33LUd14mVqCbLGhpLH7vTMHYU7IEbUtdvnc8ig=;
	b=EV9Z9VxBBH+dUqbGeXNlcyqwNvzOBMfGCkz/qMl7ivnd/iNMRDaG8tCoPgnBX2f2VTPO
	 C0q5FxHqLVfC2VTXLkTYn7rVXBE8BH9m8SW6iW3XJCpNfUfrOlnN4dEdvHRo/kbtp/ibS
	 QmwjuwbnJ2+nVKzpkZFZkR6sO54TtTpPzWy+IgS5rQM1bmt9ocPePivd4Y1WZSLmdsLl2
	 rdbZtnbpBJ9QE5dluwMDmJS+BZyL8fidBjRBe/pGmc8aPt88FMjB5mViZ41tMih/o64cO
	 qmLOV24oBO3zOSvqhnRF2rZ8M5umiZh1MXaRfbJ7H+f2UiDEiDTbFvGFXz2okzRNoCw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=p9huO83L;
	arc=none smtp.remote-ip=209.85.160.178
Received: from mail-qt1-f178.google.com (mail-qt1-f178.google.com [209.85.160.178])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A1F2C606A32F
	for <selinux@vger.kernel.org>; Thu, 10 Dec 2026 20:13:24 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A1F2C606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=p9huO83L
Received: by mail-qt1-f178.google.com with SMTP id d75a77b69052e-55bd96affd2so16129221cf.1
        for <selinux@vger.kernel.org>; Thu, 10 Dec 2026 12:13:24 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796933603; x=1797538403; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Mg8LA33LUd14mVqCbLGhpLH7vTMHYU7IEbUtdvnc8ig=;
        b=p9huO83LCSxPh2YEDDV4VgXwuMjIjPLspKEmAiOfhpKP58AHfuAn3LQdxW/dvo5+yj
         pp9sRM1QiNwsdZR2EcNdFO8iQwjwNyQvIQDL0SsL/GMdyHpxAMSKAVUDkdJGL+u4Y30Q
         rwKDwrneBZ//Pf9qMS3SENhCHddjRaBSgdJCwZdV2syAJ5GgjqJbT4H4Cgqc1ftNPkXb
         SPeUXEjES3uj3+HdyriCtr7A75gvrco8pbA2Jejp0b//L3pvqVG28jDipJ7PsrhMeE2V
         v6YnN5Yl9MDoiS/uyXRTESirvYsr2fEKstBzAyjk3QQMAWo8Un9P9d2x7tt3oZR46JSb
         unxw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796933603; x=1797538403;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=Mg8LA33LUd14mVqCbLGhpLH7vTMHYU7IEbUtdvnc8ig=;
        b=ZXKX/85SFILPsxi6rEAxeecF/MSZvQj7kl3UKVbCAG1ne0eh94x/y5QTvS/7flMcnz
         Z/1cmgdjN1NQoF7QIWy/aAF3+3fy+6SJIbo+/s+QSTBIp36fvaZNqlBRJOihuC0S91bV
         YoKkjomwMgaHbW6o73wgc20d0Ur0s6ys+O3BklNS+dhnAEZbi0XXQCZL2nmFsLfUywF3
         T5OsQ8DUaV9E7lvNuXPiuJv1Hu+vCHJ39NxnSWiYl1kR69kwrlXPSmqJMf+siStrDdEN
         nfxGBFeAP74RqPfh2OCjutZp8MkbqZ+zQWJj2jT/OMDp0hTutcrdG/P7W+LZYOAWOONu
         Bviw==
X-Gm-Message-State: APuU4Z+zugdJuOX7Ssls+CnFVULznaLV4UbaJz5ytevX/ZTybEszu4RR
	urqxK4wDEnb3MK/96uPBtIHnO6/kf9EEeJXleRD1oVgRpDHcte8sjzkL+xnknPdC
X-Gm-Gg: AZFdTZc4L//6d6wowsm9dVfRptArzyYA8rk7kOAJbvv3BvtGlkbRixWinSEk6QwnSll
	2fXEr8Lc/Ch5D9u5A+74IEDcBL0qYzrc/Uv5mK1eqU84wYOdgHRKTxTh0JBm3IE+gha2ptEhJ5Z
	+JCh25kjPmQ7Zfgi/4gC6Gu/0aN1nnM3BckGFwbK4lmrBICPy97eRRUlYg8XOhttip5Mw/9NrxQ
	4DurjEAlDY1k7hlM2FhD/KS+GYH+LEkh0m1iKrBWS1bzEkm7OgS6u5gBTSTBbd9b+nYSII5HCjK
	s3440aAkMd7t5F+gJt9W5TPaJIw9gcSLycDtbrE9HR922UGmVjW7Qo35oJTPoabBrCButuRLT+J
	om2yJjrBCnl6DRbxTGrMGiq4PcuF8bLS+3ScQxetP1o9uHH/Rn9bT+fSAIzBahy40it8N7xAIY5
	32TstBGxL5YRLkPYQ+CmjJ6CrrAxgxsJgGj2N5hvig6s86wtBWNu5UZVTPp9brw+TXyJmU8BgHw
	hR1BQpBb5NLPh5kilGqSc0oJkMtsg9Kp0vdUEugv60LIRQYjUvo48JFUCe4G+dWWmsqcUcl1t3I
	Eoe/MnOCt97FzgIAd1a44GX6i5n6+mJdvonkFQSU1E1zGwMcnKqZcoTGRyEbPxcVTTAs+EFr9m6
	JPWzsjnJas5k7E680sncHAahRccEbrUrf4Dkld+EFJ/LRWlxFR3xPYoWiBpFGv34PQwn0qZ4sQo
	AnO1rwKJgLb6AR+uOU0jPpue3yHciKEE64gA28Bm824t5gnA==
X-Received: by 2002:a05:622a:c04:b0:55e:e89:9f32 with SMTP id d75a77b69052e-55e9a9bce3bmr2446191cf.37.1796933603485;
        Thu, 10 Dec 2026 12:13:23 -0800 (PST)
Received: from fedora (ec2-52-70-167-183.compute-1.amazonaws.com. [52.70.167.183])
        by smtp.gmail.com with ESMTPSA id d75a77b69052e-55e9a78f1b2sm1545971cf.23.2026.12.10.12.13.22
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 12:13:23 -0800 (PST)
From: Stephen Smalley <stephen.smalley.work@gmail.com>
To: selinux@vger.kernel.org
Cc: plautrba@redhat.com,
	omosnacek@gmail.com,
	jason@perfinion.com,
	jwcart2@gmail.com,
	cathy.hu@suse.com,
	Stephen Smalley <stephen.smalley.work@gmail.com>
Subject: [PATCH 2/9] libsemanage: distinguish incomplete writable HLL modules from caches
Date: Thu, 10 Dec 2026 15:13:01 -0500
Message-ID: <20261210201308.28330-2-stephen.smalley.work@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261210201308.28330-1-stephen.smalley.work@gmail.com>
References: <20261210201308.28330-1-stephen.smalley.work@gmail.com>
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
Signed-off-by: Stephen Smalley <stephen.smalley.work@gmail.com>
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

