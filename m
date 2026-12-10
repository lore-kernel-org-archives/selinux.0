Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.160.173
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796933604;
	b=qbxpqNcs1HY1+x/VsvM5UYYe6vSlCKqFjMhB2D5HGY1g1R7j/HbjvVoU+QVpQq0i6Xgl
	 Bf8XdUQhThrbPwbNkwlRJfcIV+o59rvMdp/eSS4bBqRtOI0LiLaIX2TsYGqKeCitOlXJR
	 +xiUJPZ/Ca+avg+dubJ+kTiVa6neppr0uot8WCKegBcvXHd9e8+LldycGjpu4Imeh1WBz
	 F+/W9Of/siR0f+QXd/BdT1xvdB9txYhIQQGsl4iRO5O2LNCxs61R2qjXIZxv9Q3yUGL3b
	 r9h9IeI/tYQjfDWNxyLmSjy89LnG0ip3UUqi/Bn1dWuzi8rceIZUejtxEkMXGWWzISA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796933604;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=hZOVl8Cw2mC+0Ra47Gfm+AIv5MEVronbVVkB5xOXOqw=;
	b=f21U8reUu3I9gd5dsYNhPPQF2USs6fAjdX50B9gji4vW/6wmSmQ6q4XxnjcB8mZ8CC1g
	 P9Vq41F6s22kXv5uHnIOEBZty1Ve4UqkQmpgedx+kEu5EeVhxKtiQEAgwS9NLVvxgx8f3
	 2ZpxivNV+GrCw1bH6YVFVmMpCnqoRfTTsg78tRVjNYUlMf3LVpFYxAunK4kE8w8Ba4TiB
	 V6SPkv7wHOXZVKGu+6RgT0yW0ZZk6z4vVFwlT6PiQbPCUBBoYiqzLH/iS1NNZ+B/M2Ia/
	 9RbNv/R4lehC9gjs4+PwMyt6SQh+h4ww68gQEiXohqureoY/+w2Z5IqMBA8Wo63Ol0Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Cw5sjvWu;
	arc=none smtp.remote-ip=209.85.160.173
Received: from mail-qt1-f173.google.com (mail-qt1-f173.google.com [209.85.160.173])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F3707606A330
	for <selinux@vger.kernel.org>; Thu, 10 Dec 2026 20:13:23 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F3707606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Cw5sjvWu
Received: by mail-qt1-f173.google.com with SMTP id d75a77b69052e-55e5a699464so1234101cf.3
        for <selinux@vger.kernel.org>; Thu, 10 Dec 2026 12:13:23 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796933603; x=1797538403; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=hZOVl8Cw2mC+0Ra47Gfm+AIv5MEVronbVVkB5xOXOqw=;
        b=Cw5sjvWuLZZU47Y9aOUUwYuIebH09T4yDiphAFgAilb6hoMSodmuwLTerliuN5zmb8
         igeXxJGgrW+4EuM2feEsp8od08w05u4w78hvKmUOIgNLEsrpJ0bF6CXIQ5udG8YiokYQ
         G+Hj/C6NPG2qiYbc+JDN6fDVo4mP22OtnJ//mqWfbEa2QRvV27+3ilbudM02c3hEfS+V
         w4yltaxWwmKoX+cwtz+Z7XNAlUaKXk0loYT7pMMy8TIhN22rzLQoBjHCkWXmfM0svT2i
         v0gg2Kx4o6o8NM8/I1Zsbn2pTswzKBR1h+ojq65NfB8uBv7jvfi50op36PozmhIGJOjn
         nffw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796933603; x=1797538403;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=hZOVl8Cw2mC+0Ra47Gfm+AIv5MEVronbVVkB5xOXOqw=;
        b=ruT4pXKJWw5envB4tsq3R0UFI0JzUrEE1RI6UxRhYInU5wBWk5fK9SV0b5hpOzr3TY
         76Qm6jEOLGycYWu1TXb3o2KqpTjrSNBMvrQjZiZnRLZ8OgIsAT+cZA/Qpp/4ubqHWHhh
         X6ZCJNtoSU+ElWJYUMvLpeKYOXuo4jMTbyQwDsgp6SleJWo4jUn/3zx01KWhmN2jkUfI
         gqkoOlmZ8/MzdksSjhpLpaGS7FXTqKFfFaBFdq1jnyEZDI5Z4svOkEfJZ5jQegR8celT
         BmsQkWCEji3VLRC1ynJmW9gapPzSJ5qZRD7PrXb9ppomr2Dl/sarcS/c2qXTQerVpYmD
         E3uA==
X-Gm-Message-State: APuU4Z/7hnQlzdo5g07hQQBBi2IcQ6ieLzBPizICRUXFHtrXp1f9oTAs
	JM4ka+YQuynpjGpM7/amxXZp6xOcik16o3T4MiR7LCnvzOYQAHcRnVH9HqgJYdRe
X-Gm-Gg: AZFdTZcMjRDvxqGSf1bwF/MCHOIjIGEiUSpVDBmeSScAm0LWjTnLCo9RskbwRjuDY1F
	G72SWe+7oocUHJzWmm4slPsTM5tgufAOAbnaWjrIMavDPq1CiBb3Cw+r9JTAWAThVHTS2q+gmqV
	9YM5WOkGZlfLa7h6cvcho6DgxsXXVMp2P0VN1p5eWXNeB1OF9isR62Pb4eCk9bJsmA7iozlrTef
	chj0d0XLSQMBWGa9lO3T6tIC7K6ijmp/fC9Y1iM19U8fVvifC81nPLEfCXzXjIeIDtgw0mAnZaK
	9kT0oZQovzwnV0vfAVAUPCPJ5jLkkTan9rx8Y/jIoLa59/+UYASgXoyI6cLyigD1ZLnuyEPe12U
	Eeyd8+HCyLn/lNho/nck/rECc+b2lwR6pV1u2gXOCDxy+3BP/kMTB3ZnTLg3A5U4nw/jbur1FJi
	Bn/7+VsKyM8F8Zup3HK5Eontyp1vHeS4sLMV3qk22RQSaT+xTdQQiW6kznvheaD6co4IV3Y+9Z6
	r+38zJ4lh+e3kMMgM1epNtZr4sk55e8QhFgi3QAu7HYInSK+dOldaWa95T/TTJ7bAZj6zqXACGe
	Lbv4Lq426NhTIT8F+Fw+ml6fbRr3uOLMXUeTyf7qdzUrrvnnK6BpqfMVvpJpC5vkAyIUHI2l9Bq
	oa4WgbUBmuirahhl3n9vNcU/YS7a1FO4TECBysyuFL949J5awkeDwLxn69AfbyqQLXLxgn2tntt
	5Gz2odE+qTyNtdrEjB3EfupgiuqCFBm5aJXzJK3i2f0vG5lw==
X-Received: by 2002:a05:622a:411:b0:54a:9f87:4a57 with SMTP id d75a77b69052e-55e98fa98acmr15293841cf.3.1796933602875;
        Thu, 10 Dec 2026 12:13:22 -0800 (PST)
Received: from fedora (ec2-52-70-167-183.compute-1.amazonaws.com. [52.70.167.183])
        by smtp.gmail.com with ESMTPSA id d75a77b69052e-55e9a78f1b2sm1545971cf.23.2026.12.10.12.13.22
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 12:13:22 -0800 (PST)
From: Stephen Smalley <stephen.smalley.work@gmail.com>
To: selinux@vger.kernel.org
Cc: plautrba@redhat.com,
	omosnacek@gmail.com,
	jason@perfinion.com,
	jwcart2@gmail.com,
	cathy.hu@suse.com,
	Stephen Smalley <stephen.smalley.work@gmail.com>
Subject: [PATCH 1/9] libsemanage: tell the CIL cache of a read-only module from a local module
Date: Thu, 10 Dec 2026 15:13:00 -0500
Message-ID: <20261210201308.28330-1-stephen.smalley.work@gmail.com>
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

Tell the CIL cache of a read-only store module from a local module by
lang_ext when removing, listing and looking up CIL

Reference: ANT-2026-87ASFN4F
Signed-off-by: Stephen Smalley <stephen.smalley.work@gmail.com>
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

