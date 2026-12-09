Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.160.175
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796830158;
	b=499nVBaVqO09HkN5F8UFsYcO6dpgmQdZIhIxAUGiYt897aLS/9AES84zZ2/WityqrDg6
	 iEPmGP7ClBvPAQwXwqUKjUiF9jP/DjFOsxV2tGByCdzlX0GRuRE2+ejAuSoBMPeg+yUGN
	 12KtX9yKjgyS6ifTOTKih94JQIdsfSWBfTyyTcc4A9wZ+TucXqAdaO8QKbsMu3Ya9613g
	 LBlt+FSE3arTUFrkaX8be3dOsZcSsEJZC/9hEF8c9v29r+5CjQfYQqF4GRrUeyngojyaP
	 JArT/9H5pIT+p2UvzuTCzfC+rwSpKVWiujlHrVcf3hmTh56GXMrI4ilCoBzGqnsICkw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796830158;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=KV0lNu+XqnDzwFRb+YwHBgb0LoedvnFH0LXAcuhQCag=;
	b=G4PVhJ1HqiXoDHH3Dwhigxlt7ppJrqAQr5Hemv5VWu2uOVGoulpxMuPD9h+GEyxZ2RkP
	 aZNUeM4IvrsTGy1O2JWD4VTe5HI6tt6irjPUmT2ZY5kqUSIl23FenXqQliMAPCCoo07q4
	 J3/MB74Je7cGBTaHhyfo1aThRMdPCAtCYEoWw39zdAR+wdFtJ4PLWOM7ly2T25Pq53IUX
	 BvJ/6UK1F66HXMcFJwgyIcwnZCXK+u7Vqwwu+omDsKJEO3rhc7cIwqIbBmNVCqg6g/j8t
	 KoeiIlP480Oxp5Uu8tFgOpliTol5VU0NJXxcyPrHupt49zYem+tqu14aGIgOTybyKPg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="R/I3khay";
	arc=none smtp.remote-ip=209.85.160.175
Received: from mail-qt1-f175.google.com (mail-qt1-f175.google.com [209.85.160.175])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5C17D606A68E
	for <selinux@vger.kernel.org>; Wed,  9 Dec 2026 15:29:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5C17D606A68E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=R/I3khay
Received: by mail-qt1-f175.google.com with SMTP id d75a77b69052e-53664b4860bso9854381cf.1
        for <selinux@vger.kernel.org>; Wed, 09 Dec 2026 07:29:18 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796830157; x=1797434957; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=KV0lNu+XqnDzwFRb+YwHBgb0LoedvnFH0LXAcuhQCag=;
        b=R/I3khayyAjIpHmIZ5RciBeN7yd/lN+3vB+q7A16lakMjYVEADWiGkq/MwFoBDgFYI
         OuAIyb0G7sg+F/SgwwtLzs44cg5y9pC9RMuA3pUy/ri/4d5UNQCn1f9/Rs/yB5wJF+a3
         iKOUoT/xnEPvf0g/KRr2ol7mIIG4TW6sY9cgjHFWzhuTJbFlrfx5qPdTxpDDMSmhsu5n
         YEUkNC3wo9TJ2/jbgk27Y0RdkKGILf0j1w8KOPC91sAqPrzvWl93VUPi3GMpIIhfJpiG
         I0U5f97w/L7SltXri8I4pLpd5KNNY88xcBKXaehQRJG1xDFCHe2EaG+UDPx+beGWnYph
         Vkvw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796830157; x=1797434957;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=KV0lNu+XqnDzwFRb+YwHBgb0LoedvnFH0LXAcuhQCag=;
        b=arGAjg6Ne1sQwHKVPIqNm5BV8jpDxbbAGcQijkiMyXM/KxklUTqnFFvSXFP2AvJ0yG
         Gn6k3+XyTQagrhnVYHfNMjSlkWcAgQSgEpZF5tt36gUvnnfV6EmlmdE70yu9Sn+V0s57
         cFDlbO8BlPwsfTRUckW0KP3nOOXEG/aJHNStBnqTI6/cg16vZ9ICira8kZToswywCXf7
         13Z/gf1VaySPKcXvble19XY/EmuROVXWd6UhjimgIhIWiUeCNOxOy95zASotVbQie6Lt
         vQHrHWta+CoodSqH/lcq0acwaxuKo2M5FWCQxz0nL+Gx79vFZT01GCZy6Ceb1lQinIYd
         friA==
X-Gm-Message-State: APuU4Z8bZE5Rq1Cqpt9nBGHvPUFuCR+KYxCidJlk1pFC+7vGhkQwhT3j
	g9+sgeh6A+BM2U7xnfqA47lWveeAaW/33Oc+yf8Sbhg/WcMcoCo/Tk94vhtUebJn
X-Gm-Gg: AZFdTZd//NO/k1T0NQS+MzKv+juVqQVzosNe6CyPo+04CoHE1/bAomakba4KsZCge2B
	XXfiCZoL/CQPVra2mCBgx8I2Ur884kx2nNgJTy+FALRXRD3Lk1TfOzJ0VgCjGBD81HeQVbRNFRP
	Glc/WL8YLNO1UN+Uhxs9weaZYFgOGci6XjP/NT7sWjXKmsIy4koRug+1Q7JGOwNM4I4nPPDH24D
	Fe+XLOJH1zOKJZdtjEX/7bZeqsdrHVwCnBStOXKbKNFqAK2dDLHY+GVDlNotJoWqTK4ATgJ53Hf
	jXrGprt52Jtp+sqFI5SOcMSHfKBvjN4NDNGepGOwEQi0q1DIVe9snGvCOAHS4LlzlkI5Svd8NMe
	8beUlJHryvCeZJc3ivcK4Kdvt3trOgllOJBQqHxalTFbrEKKQ6onI8eEwqCE7CzygACLPixZm1l
	JhcvT4iSPm+0MJ88Crx7VmC/02z0XOWSunhggq/X7W3+8MjYho84DVZjx1XplI5hLvjG+NnvLkz
	W/IsVCgrVCHOnWoppRoZfEz0sl0NxyE6WFbdITJzYwATOKs0LDIUmxxAOtXJaXULVSpQvyHuXmX
	KNKfGh1A1lKvzLxv9VBIwYpw9qaK42E8IFhwZ7bWhvxZcce/yyNhvuux4NEKmrbDa5sA/4ehacV
	IzhIjdoqOHgAnmucPqjhKKq6nIigmnAGiIuRWIakR0uCoCLdkjZRkaWcP1i0P3uDc3fTd4N7Alc
	QTUfDv8gr5V7iIkJKFeZ9BQiwe5YFTLjf+y7CTHdrUjldVog==
X-Received: by 2002:a05:622a:1cc8:b0:55d:3648:a107 with SMTP id d75a77b69052e-55e7da59fffmr39071101cf.38.1796830157197;
        Wed, 09 Dec 2026 07:29:17 -0800 (PST)
Received: from fedora (ec2-52-70-167-183.compute-1.amazonaws.com. [52.70.167.183])
        by smtp.gmail.com with ESMTPSA id d75a77b69052e-55e7c45bee0sm23557121cf.15.2026.12.09.07.29.16
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 07:29:16 -0800 (PST)
From: Stephen Smalley <stephen.smalley.work@gmail.com>
To: selinux@vger.kernel.org
Cc: plautrba@redhat.com,
	omosnacek@gmail.com,
	jason@perfinion.com,
	jwcart2@gmail.com,
	cahu@suse.de,
	Stephen Smalley <stephen.smalley.work@gmail.com>
Subject: [PATCH v2 05/11] libselinux: make selinux_check_access() name lookups atomic
Date: Wed,  9 Dec 2026 10:28:43 -0500
Message-ID: <20261209152850.17653-5-stephen.smalley.work@gmail.com>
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

Look up the permission in the same cached class entry used for the
class value. Retry class discovery when a cache flush removes the entry
before the permission lookup.

Fixes: b891ad6d0cf1 ("libselinux: stringrep: serialize access to the discover_class_cache")
Reference: ANT-2026-HA3EHYEI
Signed-off-by: Stephen Smalley <stephen.smalley.work@gmail.com>
---
 libselinux/src/checkAccess.c      |  3 +-
 libselinux/src/selinux_internal.h |  5 +++
 libselinux/src/stringrep.c        | 56 +++++++++++++++++++++++++++++++
 3 files changed, 62 insertions(+), 2 deletions(-)

diff --git a/libselinux/src/checkAccess.c b/libselinux/src/checkAccess.c
index 3cdd2413..ea5bb20c 100644
--- a/libselinux/src/checkAccess.c
+++ b/libselinux/src/checkAccess.c
@@ -47,7 +47,7 @@ int selinux_check_access(const char *scon, const char *tcon, const char *class,
 
 	(void)selinux_status_updated();
 
-	sclass = string_to_security_class(class);
+	selinux_string_to_class_perm(class, perm, &sclass, &av);
 	if (sclass == 0) {
 		rc = errno;
 		avc_log(SELINUX_ERROR, "Unknown class %s", class);
@@ -57,7 +57,6 @@ int selinux_check_access(const char *scon, const char *tcon, const char *class,
 		return -1;
 	}
 
-	av = string_to_av_perm(sclass, perm);
 	if (av == 0) {
 		rc = errno;
 		avc_log(SELINUX_ERROR, "Unknown permission %s for class %s",
diff --git a/libselinux/src/selinux_internal.h b/libselinux/src/selinux_internal.h
index 0d47f40f..717a578d 100644
--- a/libselinux/src/selinux_internal.h
+++ b/libselinux/src/selinux_internal.h
@@ -9,6 +9,11 @@
 extern int require_seusers;
 extern size_t selinux_page_size;
 
+/* Look up a class and one of its permissions in a single class cache entry. */
+extern void selinux_string_to_class_perm(const char *class, const char *perm,
+					 security_class_t *tclass,
+					 access_vector_t *av);
+
 /* Make pthread_once optional */
 #pragma weak pthread_once
 #pragma weak pthread_key_create
diff --git a/libselinux/src/stringrep.c b/libselinux/src/stringrep.c
index 6a59f1c0..558bea1d 100644
--- a/libselinux/src/stringrep.c
+++ b/libselinux/src/stringrep.c
@@ -297,6 +297,62 @@ access_vector_t string_to_av_perm(security_class_t tclass, const char *s)
 	return 0;
 }
 
+/*
+ * Translate a class name and one of its permission names using a
+ * single class cache entry. Separate string_to_security_class() and
+ * string_to_av_perm() calls drop discover_class_lock in between; if
+ * another thread flushes the cache for a policy reload at that point,
+ * string_to_av_perm() cannot rediscover the class from its value and
+ * reports a permission that the policy defines as unknown.
+ *
+ * *tclass is 0 if the class is unknown and *av is 0 if the class or
+ * the permission is unknown, with errno set.
+ */
+void selinux_string_to_class_perm(const char *class, const char *perm,
+				  security_class_t *tclass, access_vector_t *av)
+{
+	struct discover_class_node *node;
+	security_class_t kclass;
+	access_vector_t kperm = 0;
+	size_t i;
+
+	*av = 0;
+
+	for (;;) {
+		/* Discovers the class if it is not in the cache */
+		*tclass = string_to_security_class(class);
+		if (*tclass == 0)
+			return;
+
+		__pthread_mutex_lock(&discover_class_lock);
+		node = get_class_cache_entry_name(class);
+		if (node != NULL)
+			break;
+		/* Flushed since it was discovered; discover it again */
+		__pthread_mutex_unlock(&discover_class_lock);
+	}
+
+	kclass = node->value;
+	for (i = 0; i < MAXVECTORS && node->perms[i] != NULL; i++)
+		if (strcmp(node->perms[i], perm) == 0) {
+			kperm = UINT32_C(1) << i;
+			break;
+		}
+	__pthread_mutex_unlock(&discover_class_lock);
+
+	/* The class may have been rediscovered with another value */
+	*tclass = map_class(kclass);
+	if (*tclass == 0)
+		return;
+
+	if (kperm == 0) {
+		errno = EINVAL;
+		return;
+	}
+
+	*av = map_perm(*tclass, kperm);
+}
+
 const char *security_class_to_string(security_class_t tclass)
 {
 	struct discover_class_node *node;
-- 
2.56.1

