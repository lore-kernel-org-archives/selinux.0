Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.222.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796920785;
	b=1CoBVdtbpWHMV3v9OLjLXrU24KJ5/FD52z+pKh9dWszxd/RosYDBbFZNHaF2B3XcRuwB
	 kKy1GF2RrBSKHfE56YuRju/hO2zskqyWM5LK5Z7sQQDVELZDDbDOBeA0+nQSWlpx0jb6M
	 ZYn+VtEwWNN/xUTZ2DWMaICxwoiBfMZatyzDD4EBjUYY8sX0bHT8K3RnkWYvWMRlxI6Nu
	 51CjQljnVEmcmsWHggKYBO8Mb3dJziOhQDBfCVwsQkSUbQlt+AiFcxdBNSKdN8efoZ/U8
	 h4rg5Jt8PV9mA/H9kbcRkNbC/OqKcwPG2g0ph9trCyc+E+xBpzrrVmQU8ETCnA68kug==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796920785;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=ix5OabicAZLD9MtOsHXw+Xb0Y3L92isiFDTyfnZa7gI=;
	b=NjQJytNuLklBcCQn/ES8PoYNk9vCa5/OHkUpp82HN7nyvLDNC2oXsqFB80BdWt+UC9fr
	 0FsYlcfGQayv5m1s/Qkr/6MsrL9t1v7p13jV+zC2P1YFWGCYAANK7GDIz2ms5zHpivpel
	 OHSFItehn2aaig38rglw1V5FvRxe/IloaP9xtevoDO1MAipkIDZe8yIPTCABodA3HtbNZ
	 QFjHYzdxw5+G49NTKTxL4UUstmoxPxE1Jo+vmW4XcrEEm/BG7la8W5hoaFvLqP1/P6/qP
	 mdQ2TmRDk+bCnS8c9YU1SPb00GgOZBZrM6+Wwe9NPO+Qxc6k9k6PG5NOZWpxy5Ykm7w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=V19EVK5y;
	arc=none smtp.remote-ip=209.85.222.172
Received: from mail-qk1-f172.google.com (mail-qk1-f172.google.com [209.85.222.172])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 18496606A33C
	for <selinux@vger.kernel.org>; Thu, 10 Dec 2026 16:39:45 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 18496606A33C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=V19EVK5y
Received: by mail-qk1-f172.google.com with SMTP id af79cd13be357-949b0d32315so68947285a.1
        for <selinux@vger.kernel.org>; Thu, 10 Dec 2026 08:39:44 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796920784; x=1797525584; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ix5OabicAZLD9MtOsHXw+Xb0Y3L92isiFDTyfnZa7gI=;
        b=V19EVK5yh2P+QqhVXnU5ELddG1mDz/6Qr6EQfDdF1uCjo9VZKAZkVRv0qY8j195Vkj
         io1FZe98vp6XR00rrUJH1f1n4mYn4mCx+GzhInfDiHxrQkQ4usww6FcYwwBkTU0uKY2/
         IbSc9z0Ju581Z/cc6esHzBoZ+ekviK+puvrYDFbogU/Rhc4UMIEFiueJDNE77Tad/9zB
         7QMXMDPMqBA12zbdoFauED0UW3qcoj/kNcuZXNtGi35R8+FHWd+8co3xrKM7hIdkf/9n
         WnzlHKyMyTDiKeSPd1gkJc9M+Zh+UZZ7wSBuovSdi/Izsp9lh3yPkfI1rauoYR7cR7OX
         w2TA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796920784; x=1797525584;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=ix5OabicAZLD9MtOsHXw+Xb0Y3L92isiFDTyfnZa7gI=;
        b=iPvbdwi+mOFIYbxueyxj+1ONOhz/mrlhQWvV19j0GJmd6GjxWeDm/YxP6z7A6nDllt
         iwmGcH2gL4MTDpAPOKxTM3D56+Z5gUguhswF7jhuIDwUKHG1TNB68/CLzw/iaUGZ4iJu
         ZMfs/wb+nR1hCy8p20VUO3P/asErlpX7Jxnu2TGvnvvyxmDyWVPz9/Ejym/XHpUDznqS
         JOhwjZydW2wVVHPiHJUG2Sa45RQ/Fmz/7tv65fUNBPj8vmbxU5A3xi+MFMFsFwck/itu
         Lawn4tM3iqIEOpeeCDQWOuitwWZ1uo6tB4RnquUfOGGrVDjl+nWDwFRpnvp4ksj4eQr0
         wL1Q==
X-Gm-Message-State: APuU4Z+2+chAqLmjtEsplwV4I62bg11zT9T2ZU6GCPIeL5TxK86xBIJk
	yckf/21GuiHTzox8Axx6/9VxhxlN6O+n2GTpGZJMVjzdi9HvK+Rl7if3HrHqnIz2
X-Gm-Gg: AZFdTZcczTR1zW2baRE4XEWo0fN2QpuO+5q6ei3r8zBMvgG6uqOv1hCQpGc0EuLGz3O
	Dm/4yMxUgPK+5kWv7jnA7ERnzD88gh45qpsd0lAZymV4dfQNwt1gdaqnhWAoQpw5RpY5c0kHz4L
	XdNSdXnpEYj1pGWl/khOi3JKqTkrMPu5U2qSZmfrw9UPPq3UI36JDffhPcOveBpAsiGCn9LtfyH
	YfYhrs2bh7DDWoj6EIMaJy+xPjM2FhMQ5cYDLza/DQRqPG/qgsdVZ/J5BOceucFMWfQsgG7OPWw
	b9wSMxv2IfWQDvNlZzNDt4xKE1tL27xuoWgZrKfLpit7D5rLFzMoK56GnJSie2tWv/zOW5Om4yS
	HYwdb7bNbxb5DPEgM0hsI9I884TXEWZyLojWHQpe2JNe2m1gh0Q0wSF2WIz+d4Ga0A9w4u0SYB7
	ziBIen+HKAfHBSWNJ90dPJUdZFJgJvZcgMLmbUrJezeSQiUCnddhWy0Lr9Tf6GXBlDRC/Givnj9
	HMxBarpZu9x3r9xa2wznMDqhL1xRlFk4YJAMYsvwnVH5y1j8dbsuEzeMnXzEESsARI3z1teRoAM
	V/gt7Yo/6I59p1olHcWsv14ffOKZlCKPs8Ff7S0ggHe7xOQvrfxGV8Ca10y25PxqnwIOY4NmmW5
	Zx77N33XQOVd6r3RC9FvyZv1TUlGlVF5Et5gUU18qX7JGgDym8LVxM0WgsIp8u26Hpn8oWTTk3t
	WdhFX5+1Cwqeet8JMUxRCD/8cGNM3GznBDLWwSBgo98TpMOw==
X-Received: by 2002:a05:620a:19a7:b0:949:90a3:3ccb with SMTP id af79cd13be357-94ac2e9c651mr1194699185a.61.1796920783880;
        Thu, 10 Dec 2026 08:39:43 -0800 (PST)
Received: from fedora (ec2-52-70-167-183.compute-1.amazonaws.com. [52.70.167.183])
        by smtp.gmail.com with ESMTPSA id 6a1803df08f44-923c318a79dsm45013926d6.39.2026.12.10.08.39.43
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 08:39:43 -0800 (PST)
From: Stephen Smalley <stephen.smalley.work@gmail.com>
To: selinux@vger.kernel.org
Cc: Stephen Smalley <stephen.smalley.work@gmail.com>
Subject: [RFC PATCH 14/35] libsemanage: tell the CIL cache of a read-only store module from a local module by lang_ext when removing, listing and looking up CIL
Date: Thu, 10 Dec 2026 11:38:58 -0500
Message-ID: <20261210163920.26034-14-stephen.smalley.work@gmail.com>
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

Reference: ANT-2026-87ASFN4F
---
 libsemanage/src/direct_api.c | 34 ++++++++++++++++++++++++++++++----
 libsemanage/src/modules.c    | 19 +++++++++++++++++--
 2 files changed, 47 insertions(+), 6 deletions(-)

diff --git a/libsemanage/src/direct_api.c b/libsemanage/src/direct_api.c
index 61650f9a66fb..b989a9db363c 100644
--- a/libsemanage/src/direct_api.c
+++ b/libsemanage/src/direct_api.c
@@ -2825,6 +2825,7 @@ static int semanage_direct_list_all(semanage_handle_t *sh,
 
 	int i = 0;
 	unsigned int r;
+	char fn[PATH_MAX];
 
 	struct raw_module *raw = NULL;
 	int raw_len = 0;
@@ -2901,6 +2902,18 @@ static int semanage_direct_list_all(semanage_handle_t *sh,
 			goto cleanup;
 		}
 
+		/*
+		 * A writable directory without lang_ext only caches the CIL
+		 * compiled from a read-only HLL module. Once no read-only
+		 * root provides that module any more, it is not a module.
+		 */
+		if (semanage_ro_root_count() > 0 &&
+		    semanage_module_find_path(sh, &modinfo,
+					      SEMANAGE_MODULE_PATH_LANG_EXT, fn,
+					      sizeof(fn)) == 0 &&
+		    access(fn, F_OK) != 0 && errno == ENOENT)
+			continue;
+
 		ret = semanage_direct_get_module_info(
 			sh, (const semanage_module_key_t *)(&modinfo),
 			&modinfo_tmp);
@@ -3126,19 +3139,32 @@ static int semanage_direct_remove_key(semanage_handle_t *sh,
 	 * remove in the writable one; disabling is the closest equivalent.
 	 * Removing a writable-store copy that shadows a read-only one is
 	 * still allowed and simply un-shadows the vendor module.
+	 * Only lang_ext marks such a copy: a writable directory without it
+	 * merely caches the CIL compiled from a read-only HLL module.
 	 */
-	if (semanage_ro_root_count() > 0 && access(path, F_OK) != 0) {
+	if (semanage_ro_root_count() > 0) {
+		char lang_ext[PATH_MAX];
 		char ro_path[PATH_MAX];
 
-		if (semanage_module_find_path(
+		ret = semanage_module_get_path(
+			sh, (const semanage_module_info_t *)modkey,
+			SEMANAGE_MODULE_PATH_LANG_EXT, lang_ext,
+			sizeof(lang_ext));
+		if (ret != 0) {
+			status = -2;
+			goto cleanup;
+		}
+
+		if (access(lang_ext, F_OK) != 0 &&
+		    semanage_module_find_path(
 			    sh, (const semanage_module_info_t *)modkey,
-			    SEMANAGE_MODULE_PATH_NAME, ro_path,
+			    SEMANAGE_MODULE_PATH_LANG_EXT, ro_path,
 			    sizeof(ro_path)) == 0 &&
 		    access(ro_path, F_OK) == 0) {
 			errno = 0;
 			ERR(sh,
 			    "Module %s at priority %d is provided by the read-only store at %s and cannot be removed; use -d to disable it.",
-			    modkey->name, modkey->priority, ro_path);
+			    modkey->name, modkey->priority, dirname(ro_path));
 			status = -2;
 			goto cleanup;
 		}
diff --git a/libsemanage/src/modules.c b/libsemanage/src/modules.c
index 38096df5e710..8122a613f43e 100644
--- a/libsemanage/src/modules.c
+++ b/libsemanage/src/modules.c
@@ -563,12 +563,27 @@ int semanage_module_find_path(semanage_handle_t *sh,
 			      enum semanage_module_path_type type, char *path,
 			      size_t len)
 {
-	unsigned int i, n = semanage_ro_root_count();
+	unsigned int i = 0, n = semanage_ro_root_count();
 	const char *root;
 	char hll_path[PATH_MAX];
 	int ret;
 
-	for (i = 0;; i++) {
+	/*
+	 * A CIL module of the writable root has lang_ext beside it. Without
+	 * that, the root holds at most the cache compiled from a read-only
+	 * HLL module, which is stale once that module has become a CIL one.
+	 */
+	if (n > 0 && type == SEMANAGE_MODULE_PATH_CIL &&
+	    !strcasecmp(modinfo->lang_ext, "cil")) {
+		ret = semanage_module_get_path(
+			sh, modinfo, SEMANAGE_MODULE_PATH_LANG_EXT, path, len);
+		if (ret != 0)
+			return ret;
+		if (access(path, F_OK) != 0)
+			i = 1;
+	}
+
+	for (;; i++) {
 		root = (i == 0) ?
 			       semanage_module_write_root(sh) :
 			       semanage_ro_active_path(i - 1, SEMANAGE_MODULES);
-- 
2.56.1

