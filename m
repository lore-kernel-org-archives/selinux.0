Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.160.177
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797275868;
	b=2cNiG2iOr8GTZXhpn50oDryhinwIPObdcj5pkYZKzTEI5/qcgrawGIe8Gl1ST6WYcbuH
	 MD5HA1BHW3NT7i659TpuEQPxSSKPyEPEu7JgFDH+2BlG1MDp+usb4MRZHPkGK8n8zVLce
	 ZANs13CErG5OAIPWrdGlqDQ5iWb0SsEjWmbWa6rN8XMQ7rSDxSXNXBN11eO2bxcsoH7v3
	 FIxwxMY2If9+z1ss3A1DC4Ss7gxw1FqgoFHrD1essvcKDymNsqvW5DwzK9b+79ZgquCHD
	 aV1LiZYkcErTjT79pB3fVlOUhrakKt/C0oao1+gJiPv4pR7hNfDfixsktnvoAlhhSbA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797275868;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=IubnRUy+A9oUmmedl1d+PP+p7Vdg9HZcwt3iZxFJIuk=;
	b=TU99YOIffdYFi+SYAgh+KGEr8W1Fe7X1b6T3uWUzGHwN7s1CxN6hRQiix6gAdchVrftD
	 lKOt0eDPqXSQZvVOBfR5jfQf741jaDYEOpw4b66y2/cJ67x8zyTEj7LdsPGpdbCjYjfST
	 iX2y8YXmMrG3w4H505U6haV4EFcikUOj7j9DxnijVz3RVEuxLcZ5zKsPGJsU1zzeJpSk0
	 4AJ+nc9/GjuzQYdtMOvtir3hrvOS6C8SCkOr6MBdFDs2O0+4NEUgFgHJOnQXhKDu7tmiE
	 DHOcv+LbRq/7bJpfVX/HsYlem60sz72EVXIh+zfykddjUHi/b89ygcqF/dIQ37+4rpg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Nl+VZdAy;
	arc=none smtp.remote-ip=209.85.160.177
Received: from mail-qt1-f177.google.com (mail-qt1-f177.google.com [209.85.160.177])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EBB02606A324
	for <selinux@vger.kernel.org>; Mon, 14 Dec 2026 19:17:47 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EBB02606A324
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Nl+VZdAy
Received: by mail-qt1-f177.google.com with SMTP id d75a77b69052e-53634b8328eso32960871cf.0
        for <selinux@vger.kernel.org>; Mon, 14 Dec 2026 11:17:47 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797275867; x=1797880667; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=IubnRUy+A9oUmmedl1d+PP+p7Vdg9HZcwt3iZxFJIuk=;
        b=Nl+VZdAySF7bALWzhFyosgzcm1LQxGpq+jV57PsI+KbkSyf5OzOIaVLVnqdFSx75w2
         Wc12LsUjR/ByNdTbK/1SSSvkdmXEwcahe2yx1isqJPnrFzEfED1ZNDq3pASwPs/u792S
         NRNF309pT22PFW8nUXO4ILYrzfg74Lr1DZ1/srHo1J61L+ihKdQ1ihObg9LL3uz5+n3K
         9vGQfHFXU7RmlGEHPgOPgj5saGcfajdb2wgcih0afYPjXjyLEb8VNu1fvJfLhlDmpxoe
         XGiU+vhqtPz59xGhmE39EE9YYJehaeMxSfJsZkiBOIfufuU2gdlyBAEMZvGRw9DI1zrz
         pc+A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797275867; x=1797880667;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=IubnRUy+A9oUmmedl1d+PP+p7Vdg9HZcwt3iZxFJIuk=;
        b=cBJWb1+ixC/MFU+fdHtGiHXlBonY+t/Xlmfzd7c7F8EP1zuR3DOLPQ5ILC/4ukLnTJ
         0RhY+2lK7v97GytSBmVlnOUd7mFxCcIyyzOLYgBdslWNrmfiCCE2t97ywnxRgSBbmvKr
         77u3xjTUjZbnP2MCHM0MLWljQnrC2Q+4o2v5rLRgadhDIbpkZ5i3dvTfRYTlGCCbYEf3
         g7yK7XcyYxc6GXeIFxKL7llxm8kXS5DJBbuM6gGJBTYYvevtQhLeXXaW56hfe9nebfrM
         ZemZU29QlaRiszZTzuadduJ8NnUBDhK6KB/xPXMB/uP1VpZECs6h+G4g+OzNDSnIguRd
         h8TQ==
X-Gm-Message-State: APuU4Z/fN2B1FTs7Wplms6WuDs3/gTXuqrWwmpc0NGsLQ1R6NHaHCdlY
	TS97FJNF2TkqsjFf5gLik26y+HghEq17YggK3JhTYLP8MCO2vv6uHXsiHC6BM3VB
X-Gm-Gg: AZFdTZfkPQ/BPXE+cmpZPDcDyuqV48pjnU/Ow82So+hVSSxMculDisioshneKH0ehFE
	IKaIcYYuK5bCQRSJdpFAkcitby8pek7DxLbonyekC8VZqUULMs6MUAcR2riw6W9adngEXn4eW0r
	dqto3ynfgiK/1idYM16pS/ZN3ykFzPfz+fVxu7bN53phlmSK2qY7P2iVwmZ5s1auJteF6aQgd6N
	meZeV1QjIKo4fypD7UY1y+oPKy76TpM8QUlVSSdkqbYFxXGb2MOyrIrAd1zuu6MJbrqrE+8OUOZ
	GISWY9PDbFWOS07Og6CXg+Bug0T2uSqnAI+XTFk/1f827WokpMtT7GLXE4uSZ31NH5PnlZFLbrw
	B8HTMHX2d40DI7cgIS2QmHQkACcd5zUBef3Vv9IiZur9gSeQe5VPtlwRuNMA+k1akK0ZD2xDrbC
	s3G7mpvwHn2culbfB+tsIUDIiBZmITxcd0Ai/uES2uUDhIVudARJpgDerNpPCZS+r14WA21IfXk
	FTjCTTubzqdXqVmVZcMkVh9vxsd7lXPM8RklRR8tcDgxjSaW3J7RUS+zm4/0247AFvrV2AYnY35
	K+Ja1FTgJXEBl5NA5l5OVcDoaOcRUl/1vPW5sU6HjSC0LU6y1/Yozja+9y9yA6U8wA4PneQZMKI
	16BkDeLKgxo5pgLLqswHDYfxDANd0mYlTKcBIw8W6NVTYHkc3i647puhXWaI42VtMa38OnlmFHr
	pLGMRz63iGdlYfrF1ul/ZXwN3CYZdrLnFx0fjCA/no99rnYvSJFq/xEQhN2USsRy/lS53n
X-Received: by 2002:a05:622a:1a82:b0:536:97a0:cce1 with SMTP id d75a77b69052e-55eab5d22d7mr133549771cf.52.1797275866621;
        Mon, 14 Dec 2026 11:17:46 -0800 (PST)
Received: from fedora (ec2-52-70-167-183.compute-1.amazonaws.com. [52.70.167.183])
        by smtp.gmail.com with ESMTPSA id d75a77b69052e-55f2fd49a91sm47384401cf.13.2026.12.14.11.17.46
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 11:17:46 -0800 (PST)
From: Stephen Smalley <stephen.smalley.work@gmail.com>
To: selinux@vger.kernel.org
Cc: Stephen Smalley <stephen.smalley.work@gmail.com>
Subject: [RFC PATCH 14/33] libselinux: do not treat a failed class lookup as an unknown class
Date: Mon, 14 Dec 2026 14:16:42 -0500
Message-ID: <20261214191702.217800-14-stephen.smalley.work@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261214191702.217800-1-stephen.smalley.work@gmail.com>
References: <20261214191702.217800-1-stephen.smalley.work@gmail.com>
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

string_to_security_class() returns 0 with errno set to EINVAL for every
failure of discover_class(), so its callers cannot tell a class that the
loaded policy does not define from a lookup that failed, for example
with EMFILE, ENFILE or ENOMEM. selinux_check_access() applies the
handle_unknown setting of the policy to both: with handle_unknown=allow
it returns 0 without asking the policy and without an AVC record.

A process with a single free file descriptor fails the lookup in just
this way. discover_class() reads class/NAME/index, spends the
descriptor on opendir() of class/NAME/perms and gets EMFILE for the
first permission; after closedir() security_deny_unknown() can open its
file again and reads 0. The lookup is repeated whenever the class is not
cached, which is on the first check of a process and after every policy
load, and a failed lookup is not cached. A client that can hold
connections to an object manager open until one descriptor is left is
therefore granted a permission that the policy denies.

Make discover_class() set errno on all of its failure paths, to EINVAL
only when there is no selinuxfs, the name cannot be a class name, or
selinuxfs has no entry for the class, and stop overwriting the value in
string_to_security_class(). The man page already lists ENOMEM for it.
Keep the cleanup of discover_class() from changing errno: free a
partly built node in one place that saves and restores it, and close a
descriptor whose read() failed only after saving errno. Also fail the
lookup when readdir() fails, which ended the walk of the permissions
like the end of the directory and cached the class with some of its
permissions missing, so that they were then unknown as well.

Let selinux_check_access(), which looks the class up through
selinux_string_to_class_perm() since commit 9f9aad370987 ("libselinux:
make selinux_check_access() name lookups atomic"), and
selinux_check_passwd_access() apply handle_unknown only for EINVAL and
fail for any other error, also in permissive mode, and let
selinux_set_mapping() fail instead of recording the class as not
defined in the policy, which has the same effect for every later check
of that class.

Add a regression test that runs the four functions with one free
descriptor after a class cache flush, with controls for a class that
the policy does not define.

Reference: ANT-2026-X9RBKJK6
Fixes: c7d749efe2fa ("libselinux: take security_deny_unknown into account")
Signed-off-by: Stephen Smalley <stephen.smalley.work@gmail.com>
---
 .../man/man3/security_class_to_string.3       |   8 +
 libselinux/src/checkAccess.c                  |  12 +-
 libselinux/src/mapping.c                      |   3 +
 libselinux/src/stringrep.c                    | 131 +++++++----
 libselinux/tests/.gitignore                   |   1 +
 libselinux/tests/Makefile                     |   7 +-
 libselinux/tests/test_class_lookup_failure.c  | 211 ++++++++++++++++++
 7 files changed, 323 insertions(+), 50 deletions(-)
 create mode 100644 libselinux/tests/test_class_lookup_failure.c

diff --git a/libselinux/man/man3/security_class_to_string.3 b/libselinux/man/man3/security_class_to_string.3
index 02afa093dbe8..05004d9ee08b 100644
--- a/libselinux/man/man3/security_class_to_string.3
+++ b/libselinux/man/man3/security_class_to_string.3
@@ -85,6 +85,14 @@ A class or access vector argument is not recognized by the currently loaded poli
 .TP
 .B ENOMEM
 An attempt to allocate memory failed.
+.PP
+.BR string_to_security_class ()
+can also fail with the error of the selinuxfs access that failed while
+looking up the class, for example
+.BR EMFILE .
+Only
+.B EINVAL
+means that the currently loaded policy does not define the class.
 .
 .SH "THREAD SAFETY"
 These functions share a process-wide class/permission cache that is
diff --git a/libselinux/src/checkAccess.c b/libselinux/src/checkAccess.c
index c598966ab3d9..4cf0f8b522b4 100644
--- a/libselinux/src/checkAccess.c
+++ b/libselinux/src/checkAccess.c
@@ -58,6 +58,13 @@ int selinux_check_access(const char *scon, const char *tcon, const char *class,
 	selinux_string_to_class_perm(class, perm, &sclass, &av);
 	if (sclass == 0) {
 		rc = errno;
+		if (rc != EINVAL) {
+			/* The lookup failed; the class is not unknown. */
+			avc_log(SELINUX_ERROR, "Cannot look up class %s: %m",
+				class);
+			errno = rc;
+			return -1;
+		}
 		avc_log(SELINUX_ERROR, "Unknown class %s", class);
 
 		if (allow_unknown())
@@ -92,8 +99,11 @@ static int selinux_check_passwd_access_internal(access_vector_t requested)
 
 		passwd_class = string_to_security_class("passwd");
 		if (passwd_class == 0) {
+			/* Only EINVAL means the policy lacks the class. */
+			int unknown = (errno == EINVAL);
+
 			freecon(user_context);
-			if (security_deny_unknown() == 0)
+			if (unknown && security_deny_unknown() == 0)
 				return 0;
 			return -1;
 		}
diff --git a/libselinux/src/mapping.c b/libselinux/src/mapping.c
index 1fd1f04d9cc9..bc4d4d3fe0f3 100644
--- a/libselinux/src/mapping.c
+++ b/libselinux/src/mapping.c
@@ -74,6 +74,9 @@ int selinux_set_mapping(const struct security_class_mapping *map)
 
 		p_out->value = string_to_security_class(p_in->name);
 		if (!p_out->value) {
+			/* A failed lookup is not an undefined class. */
+			if (errno != EINVAL)
+				goto err2;
 			selinux_log(
 				SELINUX_INFO,
 				"SELinux: Class %s not defined in policy.\n",
diff --git a/libselinux/src/stringrep.c b/libselinux/src/stringrep.c
index 558bea1dca2c..b8f7a845082b 100644
--- a/libselinux/src/stringrep.c
+++ b/libselinux/src/stringrep.c
@@ -54,122 +54,159 @@ get_class_cache_entry_value(security_class_t c)
 
 static struct discover_class_node *discover_class(const char *s)
 {
-	int fd, ret;
+	int fd, ret, saved_errno;
 	char path[PATH_MAX];
 	char buf[20];
-	DIR *dir;
+	DIR *dir = NULL;
 	struct dirent *dentry;
 	size_t i;
 
 	struct discover_class_node *node;
 
+	/*
+	 * On failure errno is EINVAL only if the loaded policy does not
+	 * define the class. Any other value means that the lookup itself
+	 * failed, and callers must not treat the class as unknown.
+	 */
 	if (!selinux_mnt) {
-		errno = ENOENT;
+		errno = EINVAL;
 		return NULL;
 	}
 
-	if (strchr(s, '/') != NULL)
+	if (strchr(s, '/') != NULL) {
+		errno = EINVAL;
 		return NULL;
+	}
 
 	/* allocate a node */
-	node = malloc(sizeof(struct discover_class_node));
+	node = calloc(1, sizeof(struct discover_class_node));
 	if (node == NULL)
 		return NULL;
 
 	/* allocate array for perms */
 	node->perms = calloc(MAXVECTORS, sizeof(char *));
 	if (node->perms == NULL)
-		goto err1;
+		goto err;
 
 	/* load up the name */
 	node->name = strdup(s);
 	if (node->name == NULL)
-		goto err2;
+		goto err;
 
 	/* load up class index */
 	ret = snprintf(path, sizeof path, "%s/class/%s/index", selinux_mnt, s);
-	if (ret < 0 || (size_t)ret >= sizeof path)
-		goto err3;
+	if (ret < 0 || (size_t)ret >= sizeof path) {
+		errno = ENAMETOOLONG;
+		goto err;
+	}
 
 	fd = open(path, O_RDONLY | O_CLOEXEC);
-	if (fd < 0)
-		goto err3;
+	if (fd < 0) {
+		/* selinuxfs has no entry: the policy lacks the class */
+		if (errno == ENOENT)
+			errno = EINVAL;
+		goto err;
+	}
 
 	memset(buf, 0, sizeof(buf));
 	ret = read(fd, buf, sizeof(buf) - 1);
-	close(fd);
 	if (ret < 0)
-		goto err3;
+		goto err_close;
+	close(fd);
 
-	if (sscanf(buf, "%hu", &node->value) != 1)
-		goto err3;
+	if (sscanf(buf, "%hu", &node->value) != 1) {
+		errno = EIO;
+		goto err;
+	}
 
 	/* load up permission indices */
 	ret = snprintf(path, sizeof path, "%s/class/%s/perms", selinux_mnt, s);
-	if (ret < 0 || (size_t)ret >= sizeof path)
-		goto err3;
+	if (ret < 0 || (size_t)ret >= sizeof path) {
+		errno = ENAMETOOLONG;
+		goto err;
+	}
 
 	dir = opendir(path);
 	if (dir == NULL)
-		goto err3;
+		goto err;
 
-	dentry = readdir(dir);
-	while (dentry != NULL) {
+	for (;;) {
 		unsigned int value;
 		struct stat m;
 
+		/* NULL with errno unchanged is the end of the directory */
+		errno = 0;
+		dentry = readdir(dir);
+		if (dentry == NULL) {
+			/* a short list would make defined permissions unknown */
+			if (errno)
+				goto err;
+			break;
+		}
+
 		ret = snprintf(path, sizeof path, "%s/class/%s/perms/%s",
 			       selinux_mnt, s, dentry->d_name);
-		if (ret < 0 || (size_t)ret >= sizeof path)
-			goto err4;
+		if (ret < 0 || (size_t)ret >= sizeof path) {
+			errno = ENAMETOOLONG;
+			goto err;
+		}
 
 		fd = open(path, O_RDONLY | O_CLOEXEC);
 		if (fd < 0)
-			goto err4;
+			goto err;
 
-		if (fstat(fd, &m) < 0) {
-			close(fd);
-			goto err4;
-		}
+		if (fstat(fd, &m) < 0)
+			goto err_close;
 
 		if (m.st_mode & S_IFDIR) {
 			close(fd);
-			dentry = readdir(dir);
 			continue;
 		}
 
 		memset(buf, 0, sizeof(buf));
 		ret = read(fd, buf, sizeof(buf) - 1);
-		close(fd);
 		if (ret < 0)
-			goto err4;
+			goto err_close;
+		close(fd);
 
-		if (sscanf(buf, "%u", &value) != 1)
-			goto err4;
+		if (sscanf(buf, "%u", &value) != 1) {
+			errno = EIO;
+			goto err;
+		}
 
-		if (value == 0 || value > MAXVECTORS)
-			goto err4;
+		if (value == 0 || value > MAXVECTORS) {
+			errno = EIO;
+			goto err;
+		}
 
 		node->perms[value - 1] = strdup(dentry->d_name);
 		if (node->perms[value - 1] == NULL)
-			goto err4;
-
-		dentry = readdir(dir);
+			goto err;
 	}
 	closedir(dir);
 
 	return node;
 
-err4:
-	closedir(dir);
-	for (i = 0; i < MAXVECTORS; i++)
-		free(node->perms[i]);
-err3:
+err_close:
+	saved_errno = errno;
+	close(fd);
+	errno = saved_errno;
+err:
+	/*
+	 * Callers tell an undefined class (EINVAL) from a failed lookup by
+	 * errno, so keep the cleanup from changing it.
+	 */
+	saved_errno = errno;
+	if (dir)
+		closedir(dir);
+	if (node->perms) {
+		for (i = 0; i < MAXVECTORS; i++)
+			free(node->perms[i]);
+		free(node->perms);
+	}
 	free(node->name);
-err2:
-	free(node->perms);
-err1:
 	free(node);
+	errno = saved_errno;
 	return NULL;
 }
 
@@ -220,10 +257,8 @@ security_class_t string_to_security_class(const char *s)
 
 	/* Discover outside of lock; reads selinuxfs */
 	node = discover_class(s);
-	if (node == NULL) {
-		errno = EINVAL;
+	if (node == NULL)
 		return 0;
-	}
 	value = node->value;
 
 	/*
diff --git a/libselinux/tests/.gitignore b/libselinux/tests/.gitignore
index 407f2d51674a..8051847e5598 100644
--- a/libselinux/tests/.gitignore
+++ b/libselinux/tests/.gitignore
@@ -23,3 +23,4 @@ test-restorecon-digest
 /test-precompiled-regex-anchoring
 /test-context-level
 /test-avc-stale-locks
+/test-class-lookup-failure
diff --git a/libselinux/tests/Makefile b/libselinux/tests/Makefile
index ea2002143837..2b121087b9ca 100644
--- a/libselinux/tests/Makefile
+++ b/libselinux/tests/Makefile
@@ -26,7 +26,7 @@ test: test-context-level
 test-context-level: test_context_level.c ../src/libselinux.a
 	$(CC) $(CPPFLAGS) $(CFLAGS) $(LDFLAGS) -o $@ $^ -Wl,--wrap=getcon,--wrap=security_check_context,--wrap=context_new,--wrap=context_range_set,--wrap=context_to_str $(PCRE_LDLIBS) -ldl -pthread
 
-test: test-restorecon-digest test-restorecon-errors test-restorecon-errno test-restorecon-exclude test-restorecon-xdev test-label-init-oom test-label-merge test-substitution-hash test-substitution-restorecon test-readable-fallback test-digest-inputs test-load-policy-version test-auxiliary-duplicates test-android-specfiles test-regex-tls test-policy-root-boundary test-match-limit test-avc-lock-failure test-descendant-oom test-regex-context-lifetime test-avc-stale-locks test-regex-context-exit test-precompiled-regex-anchoring
+test: test-restorecon-digest test-restorecon-errors test-restorecon-errno test-restorecon-exclude test-restorecon-xdev test-label-init-oom test-label-merge test-substitution-hash test-substitution-restorecon test-readable-fallback test-digest-inputs test-load-policy-version test-auxiliary-duplicates test-android-specfiles test-regex-tls test-policy-root-boundary test-match-limit test-avc-lock-failure test-descendant-oom test-regex-context-lifetime test-avc-stale-locks test-regex-context-exit test-precompiled-regex-anchoring test-class-lookup-failure
 	./test-restorecon-digest
 	./test-restorecon-errors
 	./test-restorecon-errno
@@ -53,6 +53,7 @@ test: test-restorecon-digest test-restorecon-errors test-restorecon-errno test-r
 	./test-precompiled-regex-anchoring
 	./test-context-level
 	./test-avc-stale-locks
+	./test-class-lookup-failure
 
 clean:
 	rm -f test-context-level
@@ -69,6 +70,7 @@ clean:
 	rm -f test-avc-stale-locks
 	rm -f test-regex-context-exit
 	rm -f test-precompiled-regex-anchoring
+	rm -f test-class-lookup-failure
 
 test-restorecon-exclude: test_restorecon_exclude.c ../src/libselinux.a
 	$(CC) $(CPPFLAGS) $(CFLAGS) $(LDFLAGS) -o $@ $^ $(addprefix -Wl$(COMMA)--wrap=,$(EXCLUDE_WRAPS)) $(PCRE_LDLIBS) -ldl -pthread
@@ -131,3 +133,6 @@ test-regex-context-exit: test_regex_context_exit.c ../src/libselinux.a
 
 test-precompiled-regex-anchoring: test_precompiled_regex_anchoring.c ../src/libselinux.a
 	$(CC) $(CPPFLAGS) $(CFLAGS) -DUSE_PCRE2 -DPCRE2_CODE_UNIT_WIDTH=8 $(LDFLAGS) -o $@ $^ $(PCRE_LDLIBS) -ldl -pthread
+
+test-class-lookup-failure: test_class_lookup_failure.c ../src/libselinux.a
+	$(CC) $(CPPFLAGS) $(CFLAGS) $(LDFLAGS) -o $@ $^ -Wl,--wrap=is_selinux_enabled,--wrap=security_getenforce,--wrap=selinux_status_open,--wrap=selinux_status_close,--wrap=selinux_status_updated,--wrap=getprevcon_raw,--wrap=security_compute_av_flags_raw $(PCRE_LDLIBS) -ldl -pthread
diff --git a/libselinux/tests/test_class_lookup_failure.c b/libselinux/tests/test_class_lookup_failure.c
new file mode 100644
index 000000000000..2f8f04fc3e76
--- /dev/null
+++ b/libselinux/tests/test_class_lookup_failure.c
@@ -0,0 +1,211 @@
+#define _GNU_SOURCE
+#undef NDEBUG
+#include <assert.h>
+#include <errno.h>
+#include <fcntl.h>
+#include <ftw.h>
+#include <stdio.h>
+#include <stdlib.h>
+#include <string.h>
+#include <sys/resource.h>
+#include <sys/stat.h>
+#include <unistd.h>
+#include <selinux/avc.h>
+#include <selinux/selinux.h>
+
+#define SCON "user_u:user_r:user_t:s0"
+#define TCON "system_u:object_r:sshd_unit_file_t:s0"
+#define MAX_FDS 32
+
+int __wrap_is_selinux_enabled(void);
+int __wrap_security_getenforce(void);
+int __wrap_selinux_status_open(int fallback);
+void __wrap_selinux_status_close(void);
+int __wrap_selinux_status_updated(void);
+int __wrap_getprevcon_raw(char **con);
+int __wrap_security_compute_av_flags_raw(const char *scon, const char *tcon,
+					 security_class_t tclass,
+					 access_vector_t requested,
+					 struct av_decision *avd);
+
+static char root[] = "/tmp/class-lookup-failure-XXXXXX";
+static int held[MAX_FDS];
+static unsigned nheld, decisions;
+
+int __wrap_is_selinux_enabled(void)
+{
+	return 1;
+}
+
+int __wrap_security_getenforce(void)
+{
+	return 1;
+}
+
+int __wrap_selinux_status_open(int fallback)
+{
+	(void)fallback;
+	return 0;
+}
+
+void __wrap_selinux_status_close(void)
+{
+}
+
+int __wrap_selinux_status_updated(void)
+{
+	return 0;
+}
+
+int __wrap_getprevcon_raw(char **con)
+{
+	*con = strdup(SCON);
+	return *con ? 0 : -1;
+}
+
+/* The policy defines the classes below but allows nothing. */
+int __wrap_security_compute_av_flags_raw(const char *scon, const char *tcon,
+					 security_class_t tclass,
+					 access_vector_t requested,
+					 struct av_decision *avd)
+{
+	(void)scon;
+	(void)tcon;
+	(void)tclass;
+	(void)requested;
+	memset(avd, 0, sizeof(*avd));
+	avd->decided = ~0U;
+	avd->auditdeny = ~0U;
+	decisions++;
+	return 0;
+}
+
+static int quiet(int type, const char *fmt, ...)
+{
+	(void)type;
+	(void)fmt;
+	return 0;
+}
+
+static void put(const char *name, const char *text)
+{
+	char path[128], *slash;
+	FILE *fp;
+
+	snprintf(path, sizeof(path), "%s/%s", root, name);
+	for (slash = path + strlen(root); (slash = strchr(slash + 1, '/'));) {
+		*slash = '\0';
+		assert(mkdir(path, 0700) == 0 || errno == EEXIST);
+		*slash = '/';
+	}
+	fp = fopen(path, "w");
+	assert(fp && fputs(text, fp) >= 0 && fclose(fp) == 0);
+}
+
+static void put_class(const char *name, const char *index)
+{
+	char path[128];
+
+	snprintf(path, sizeof(path), "class/%s/index", name);
+	put(path, index);
+	snprintf(path, sizeof(path), "class/%s/perms/start", name);
+	put(path, "1");
+}
+
+static int rm(const char *path, const struct stat *sb, int flag,
+	      struct FTW *ftw)
+{
+	(void)sb;
+	(void)flag;
+	(void)ftw;
+	return remove(path);
+}
+
+/* Use up the descriptors of the process, except for "spare" of them. */
+static void exhaust_descriptors(unsigned spare)
+{
+	struct rlimit lim;
+	int fd;
+
+	assert(getrlimit(RLIMIT_NOFILE, &lim) == 0);
+	if (lim.rlim_cur > MAX_FDS)
+		lim.rlim_cur = MAX_FDS;
+	assert(setrlimit(RLIMIT_NOFILE, &lim) == 0);
+
+	while ((fd = open("/dev/null", O_RDONLY | O_CLOEXEC)) >= 0) {
+		assert(nheld < MAX_FDS);
+		held[nheld++] = fd;
+	}
+	assert(errno == EMFILE && nheld >= spare);
+	while (spare--)
+		close(held[--nheld]);
+}
+
+static void release_descriptors(void)
+{
+	while (nheld)
+		close(held[--nheld]);
+}
+
+int main(void)
+{
+	const struct security_class_mapping map[] = {
+		{ "service", { "start", NULL } },
+		{ "nosuchclass", { "start", NULL } },
+		{ NULL, { NULL } }
+	};
+
+	/* selinuxfs of an enforcing system with handle_unknown=allow */
+	assert(mkdtemp(root));
+	put("deny_unknown", "0");
+	put("reject_unknown", "0");
+	put_class("service", "2");
+	set_selinuxmnt(root);
+	selinux_set_callback(SELINUX_CB_LOG,
+			     (union selinux_callback){ .func_log = quiet });
+
+	/* Controls: the policy is asked, an unknown class is allowed. */
+	errno = 0;
+	assert(selinux_check_access(SCON, TCON, "service", "start", NULL) ==
+	       -1);
+	assert(errno == EACCES && decisions == 1);
+	assert(selinux_check_access(SCON, TCON, "nosuchclass", "start", NULL) ==
+	       0);
+	assert(string_to_security_class("nosuchclass") == 0);
+	assert(errno == EINVAL);
+	assert(string_to_security_class("no/such/class") == 0);
+	assert(errno == EINVAL);
+	assert(selinux_check_passwd_access(1) == 0);
+	put_class("passwd", "3");
+
+	/*
+	 * A policy load empties the class cache. With one descriptor left
+	 * the next lookup reads the class index but not its permissions.
+	 * That is a failure, not a class that the policy does not define.
+	 */
+	selinux_flush_class_cache();
+	exhaust_descriptors(1);
+	errno = 0;
+	assert(selinux_check_access(SCON, TCON, "service", "start", NULL) ==
+	       -1);
+	assert(errno == EMFILE);
+	errno = 0;
+	assert(string_to_security_class("service") == 0);
+	assert(errno == EMFILE);
+	assert(selinux_check_passwd_access(1) == -1);
+	assert(selinux_set_mapping(map) == -1);
+
+	/* Nothing was cached for the failed lookups. */
+	release_descriptors();
+	errno = 0;
+	assert(selinux_check_access(SCON, TCON, "service", "start", NULL) ==
+	       -1);
+	assert(errno == EACCES);
+	assert(selinux_set_mapping(map) == 0);
+	assert(string_to_security_class("service") == 1);
+	assert(string_to_security_class("nosuchclass") == 0);
+
+	assert(nftw(root, rm, 8, FTW_DEPTH | FTW_PHYS) == 0);
+	puts("class lookup failure: 4 descriptor-exhaustion cases and unknown-class controls passed");
+	return 0;
+}
-- 
2.56.1

