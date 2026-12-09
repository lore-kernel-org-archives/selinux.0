Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.222.170
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796826391;
	b=sg0y290xmY5q9AdKbH8Q7cFOWR+8mwpKWVSjOtbTm+IThRTWpNwjMJsqMzsByzjvIz6J
	 GD3DJWdLWHOEUu4vd/g6LR5AuKnYNbcitvx2mMLwVak/Fq1LbCfgf9hugpYaK2PTIY3HY
	 /smjKYepxHv7gVdjCi71otKrStvY0wOrrEU9lt3PfRYeZEYVCcOHzbTdm6Jq3JGt6zUGq
	 YyeBshZKeI3h4PqDL+INWgoSPh4ubsL8mnBE0dpQFkP3BjAn14WpFIoeXf4l/BIWcoN1Z
	 PGkrZCXzFPuiaqp1pSm+VBbr/PoyQlpzcYO2e7H5NvArzy+GSlG0s6r2KkAXU0I0mEQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796826391;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=KV0lNu+XqnDzwFRb+YwHBgb0LoedvnFH0LXAcuhQCag=;
	b=X7ZLl1faepAdQu0NkoHum7flAD8Sz23eK63dpKTJZkHhr+kd0Q6jT6TNmtjBJhPZprvS
	 iGmHDjZ8Ad5cE8YZr8wQikbvCDkK5+4jfshkgqFfPgVlYo1RZ9c1ULWKc80/vJXr6ExD7
	 oq2uHNQD1McteFNy+Igefg6fQHHDe38j6GTwGKZsPmYp8kSvEAfYgh3rv1SSYLr6q42s1
	 FCTaGC7HAGxv7N9gkYroZbINKbauC/YAotKgQLyzftPi+qmqBcxRAWl8hp/5HJSPmU1fF
	 RG14YSzsMR5vbNqBA+cxD3GPANPh2yzcoxwn16mKXuuwVs63MTq0K8AGlZO5ai5qV3A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Y3m+stiP;
	arc=none smtp.remote-ip=209.85.222.170
Received: from mail-qk1-f170.google.com (mail-qk1-f170.google.com [209.85.222.170])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2D50B606A32F
	for <selinux@vger.kernel.org>; Wed,  9 Dec 2026 14:26:30 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2D50B606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Y3m+stiP
Received: by mail-qk1-f170.google.com with SMTP id af79cd13be357-93f2049ea7aso76674585a.2
        for <selinux@vger.kernel.org>; Wed, 09 Dec 2026 06:26:30 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796826390; x=1797431190; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=KV0lNu+XqnDzwFRb+YwHBgb0LoedvnFH0LXAcuhQCag=;
        b=Y3m+stiPG2HSXSJ8qLwubUxNKgM+ZSfsanyMwhF7YMX25qXwwI20S7poRGfh47n3QD
         bG3Ss8JR/zre0sURgVy45Gvt21CirlegYIiRyQClIfVpznD46Q5mQ9lKxWoZV0pTKRyL
         MOx4zxqXmubm7Z74vp67RGaVOrm4PkLfPZtOWsTldtZNOiWbwxgYTGjyxZVzmdFh9QSg
         djCGgpofH/uWninFkxNIWCJnShNrwl0FdvXmj62tdn70zVZomqkmtNjc7KGg5Gv6hFxl
         l5NJSFrUSP0Md6ENSxPhCJQaqJPld/kGTgBsy8LBNykpq7r4mrCNkHj/PtngcH1XdA6s
         IacA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796826390; x=1797431190;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=KV0lNu+XqnDzwFRb+YwHBgb0LoedvnFH0LXAcuhQCag=;
        b=EyGeMDoeHG8kQdi0ZVbgs1L5epv6L8yXSUqFIT3qiP9oJ86rKl+IuXJsnh20GSscdQ
         w7oq/qSF65HPjWOflly6BVbbA1MwQMjCk/O6W+ruCiAl6gBGmk/PhO0qoDdLg/R7baUs
         zg0SgeovWJkr1Vkq9KhfzPa07ZlDZnSKKMtIL++ZTDJJgBoAA8mj+2iOgmYmwmVZSNN+
         kAZ3pvd/8/hPkt6XWdHk3iZXKqozdp2ffkhR5Uy9trg8qAvARFu7IJrliE44YqxWIXuo
         OdhquXFbvCI41W7qhnHq5M2wVdMPmMXzXqeBWzZcsHW662hRbqV7YXWHLESfloigY3wy
         3ozw==
X-Gm-Message-State: APuU4Z8r1U1gNm/1c9ML3zql6OollTH0MonfhHTXfYOMVIGKzJ08dhiM
	V0P4MR0gYJL+n6jdnzLO6/mg83M5jNpMY0sxy+M1s34X2HLTVmHp10wbYa9XYubE
X-Gm-Gg: AZFdTZfjqSfKlz8GUQso7CfRmiXHev+hmlhUmb/pMVyRDRe5sN57zMkO0jI27O2l9Cu
	RgpDjBGGr79Zv7hRdoVoVzd7FTeZxLLgRGJNzinkvQs4CZdE0sU5DaFNuov5T3SYIcwwq4SGc9d
	GQibzeHzHrGlfXrFQ6NsL+XLOsHN2FW9VyZQA0xnsmLPKA5wocCs1CUnvrEodrAJhBOB8p8m8Zt
	G2pxQzLrcNYhfsA13zRxGem0Rx9NjfAepnUoEspKaMjeqDj0yNYbxe/MS86/gmEDhkaaqUrlyGN
	ZbfE2o42/jJXzdlvP4NuRik6z/t/VMGgXZ3iTTeZME2wTNeyVUkHT1ldcRUrr9ZKh1Ou+PcScBp
	HpcwcwPCm6y6XecGZ+NMcnC/GZ9JPiIXltdxzHf711Ls05ETR1Cl8Of+5PX1fn3wsEisyGFnr4s
	mr33Hw1HBt2ppLFVbh7ZpJKixhVmUuUGJkOAQpR1zRxEuBs7Xz48V9OwuK82RPs7xhNG1g+IaWN
	T4/GbG5YUEHBpIjLJp47JxsdPJkxRpZ3jOZDSfpAkYS6UDoQILf6o+r7AXwhfQ2IQgf/OWkQSHS
	tR+ZWJ8E+ZsPq5weySMob9hxCrpzzr2koMf24YfYcCGEa/8eWzgWhz4iSVm4PZd5yKjG+mWTcC9
	po12oBFCpABQj/i1Y03sonE2mJ+m0ZEHAQyyVRJ2Rg4gJdxrBq22TuAfHLyb+qp/sccSJitb0HW
	aOx1pTz/QJK0WxHx52Q2cOWjme1X4VRqCk5sv78tOibM50Kg==
X-Received: by 2002:a05:620a:2710:b0:949:7bb1:ac62 with SMTP id af79cd13be357-94ac2ea79a1mr454734885a.25.1796826389934;
        Wed, 09 Dec 2026 06:26:29 -0800 (PST)
Received: from fedora (ec2-52-70-167-183.compute-1.amazonaws.com. [52.70.167.183])
        by smtp.gmail.com with ESMTPSA id af79cd13be357-94ac44289eesm189947085a.20.2026.12.09.06.26.29
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 06:26:29 -0800 (PST)
From: Stephen Smalley <stephen.smalley.work@gmail.com>
To: selinux@vger.kernel.org
Cc: plautrba@redhat.com,
	omosnacek@gmail.com,
	jason@perfinion.com,
	jwcart2@gmail.com,
	cahu@suse.de,
	Stephen Smalley <stephen.smalley.work@gmail.com>
Subject: [PATCH 07/13] libselinux: make selinux_check_access() name lookups atomic
Date: Wed,  9 Dec 2026 09:26:05 -0500
Message-ID: <20261209142611.127630-7-stephen.smalley.work@gmail.com>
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

