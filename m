Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.160.174
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797452784;
	b=XSpfMJa8Mx/FnovXncmqfV73tmVbtxmMOv4EzzI7++bBmwZEjHpICvoB2a1NkVlJYp7F
	 3IdXuEFHymnybhfK79OyIKHTPMplgXK6OFHd5JCYrdXjBNHMEEGCNzypuziTVsLzknFYK
	 Unh/lBVWCvFuNrep/9RuQM18NgIf1Zwf0K842nhFpOPZCQR+ZG5d+SMlxfRfvJNuCJoDC
	 10qUndXuJ51LmxcW/l4mQxgkfryne8vV7t6AUEctkQiJzQjy+p2my7lmsTlW7bD+x4PFw
	 8CPQoiOZgpH6zXqoOo9dSBCHzcbe4O+FdehwReMUAgYEbTpMIBSOk2gqg/ymk7vhfow==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797452784;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=OJyOjTsLPP6+a7oPxhD+c+vTRgOvauDfJoHWOC3M2bw=;
	b=vsdva6F3PhQPHF2ANlB9iZUZZqYHIYFIpWR/f7BJtUJatvrIESEy9gs2SZ2nwJWy8Du3
	 9sdYI+f8TTqggYHve2dhJFj7Wp90v/M6/8aumQ9AiouRjnQEzbdFizO12SPGWU+k9/X75
	 jlMHEZ5fbXoMT7wJMoN0fP4dbh3cSBA/ANd52ByUSL12rUnIOoxvEjINTlI0oRNnLorYA
	 quxV2KH75rI+kDmKvPbwdF9UMFKmWg4knfYrhimnavaNdA20OoY1ePFLgF8g6JtSnaLDX
	 ftxJGkblRmOGbAS06RGzEYBP8X4c7Xqz5zzqPq/tOkfZiksuYjkPw/ZqdMI4B9hgr1w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Kfvz0PCc;
	arc=none smtp.remote-ip=209.85.160.174
Received: from mail-qt1-f174.google.com (mail-qt1-f174.google.com [209.85.160.174])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CCA22606A6BB
	for <selinux@vger.kernel.org>; Wed, 16 Dec 2026 20:26:20 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CCA22606A6BB
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Kfvz0PCc
Received: by mail-qt1-f174.google.com with SMTP id d75a77b69052e-56026665960so602961cf.2
        for <selinux@vger.kernel.org>; Wed, 16 Dec 2026 12:26:20 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797452780; x=1798057580; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=OJyOjTsLPP6+a7oPxhD+c+vTRgOvauDfJoHWOC3M2bw=;
        b=Kfvz0PCceuNMo2RBfiF8Uh7X2YWy3KW1wkue53jEPEVZtGVzZX+0A0+RE4ybWE+iEi
         9p6VMBGKDq0QE3rxdixswdl/KCJj13V/OyFgPJUBqNwbTqjvQDjrjWx08hdzoklE+UV5
         YhOaFn1hdLiZko7jTUYOfqwGM3lOqBLqRJz1xJJN4gYGMM5UmWzM0MdGk2EogBBUeDTj
         XchabSbrX3wOW/vPadsgnSPlAcDl0x09ET2ABqmmus/lKJ8P8pSg2TIxK59sMTkFwpLx
         cDN3M1EYCHtw2H2X8rLjvDju94njYvY9EsDla8VUGFG6zjo9WNbsFFbnHpSQAXRMbsrL
         2UGQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797452780; x=1798057580;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=OJyOjTsLPP6+a7oPxhD+c+vTRgOvauDfJoHWOC3M2bw=;
        b=CNloJj/Slh4H6QpjN5UDSeCOmDX9iC+4/vR3UA3uzujmXNvoIaIwKGtPHMoz74Gg0W
         7WHgJcdxAhT8qN1ljisWmbnvW30hApOXPPpBQkFtfUERs0BYInZ34f9heh7YiU0vCKxu
         AN+5f04t0qtKjZVTxuM1bJuWH0UnvPdiZ63BpOdNVNa/QsfK6F7Mt47Kg6rYxw1bLo+E
         qhrhWjFXmqm43murNU7TBMm6qt0x66BJow7j6Du9w7+5qJxxGLLh3jMS5+fsPA0qPvvk
         1La6M16mXc42O77GOl1Qr72UF98eKzg8+TL8EOAPtrTlHvh1gcf6KkXz3bE1hblC9ggy
         +aFQ==
X-Gm-Message-State: AB4q+uGTOXCkzaxFJMeAfOYp1l7qWGQA10O4GE3AjR5Z62I8l7U4L2SR
	+aQXESgS6ozd5URFs3NbTzqGuZ2jf3BuS6wumF3JoDGsRKYwliX5pNldQdegrW3d
X-Gm-Gg: AZFdTZfJwXzXBcSlkp4Nvlsg6I2H/f1yoEFviFIi8jAYfn8hnkeLDAWyU3xpFqMl29h
	Ia+kEIWqEUPbarGCn58HvhMHmajQt6TFKzINSGfciKtwTFFwd3O3Q/D3MFztQemwlOgYbEwL+QD
	6I5zWCiDIwRKUZyCJ5FXpDu9iKIc0/ECVTYnKJCQmhVVhfdWQt9aMkOw+ySy3fCyewDjG77ZKI5
	cV+y4mCh2WevdwnDgWM4R9wHbVAn6XvqnfGi3BQvE0wnY6msxt3UDfkDnVGOuPrWKKVEYWKkyM4
	TzmqJKqmdpEyeZgqPoD324090JPZK87cxlO01m2EGoQHHAf4wFEpdWsvHCvhwQ3AnkNwtFH+3V6
	Tu9cLy15zqc2Nli84S2iyhSDAuz/2HmkAaUvULGYbUSNHRyAwXNrS/QPj/05ke35tqWba5lfQYN
	d8T8yzjDjwsyZ8LUWuIMbvTaLJYIWgv2nwzjID7eCGhkxO4KWYw06NnF7kX9FCCkXVyBFAV5xPB
	iCq49kSchqVjgoCcoCw+dau8wzxHwxBbQo5OQc1Al4enp4+Yrl6ayysxEVxYRAUHqqXASFr8M6F
	QL5lPL2Z4+U+epCruCg2u1cTSn10sTf/5KrnHHtNCdY7O/NWUNadey7EcyjT8yUaLlVpFkDiB2I
	WA9u0pC2laXQifHBJSRYlCbSWF6+SFUVTVSPmgEvtpgky9fpyCzS2o/EDLUNT6FJQdgCT7UGBZ6
	4nhdDRysrwwWVvAyFd3bauWYq/YjpJnm8jhCb6cWAIIBaIPiaHDMwqnqtoQS1S7Ndy8Dzw
X-Received: by 2002:a05:622a:c03:b0:560:234b:a7ec with SMTP id d75a77b69052e-5603fe4cf09mr54415341cf.45.1797452779661;
        Wed, 16 Dec 2026 12:26:19 -0800 (PST)
Received: from fedora (ec2-52-70-167-183.compute-1.amazonaws.com. [52.70.167.183])
        by smtp.gmail.com with ESMTPSA id d75a77b69052e-5603e0b1e4dsm26717041cf.19.2026.12.16.12.26.19
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 12:26:19 -0800 (PST)
From: Stephen Smalley <stephen.smalley.work@gmail.com>
To: selinux@vger.kernel.org
Cc: plautrba@redhat.com,
	omosnacek@gmail.com,
	jason@perfinion.com,
	jwcart2@gmail.com,
	cathy.hu@suse.com,
	Stephen Smalley <stephen.smalley.work@gmail.com>
Subject: [PATCH v5 11/11] libselinux: fail getseuser() when logins/<user> cannot be read
Date: Wed, 16 Dec 2026 15:25:54 -0500
Message-ID: <20261216202554.1160380-11-stephen.smalley.work@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261216202554.1160380-1-stephen.smalley.work@gmail.com>
References: <20261216202554.1160380-1-stephen.smalley.work@gmail.com>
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

getseuser() takes every failure to open or read logins/<user> for a
missing entry. If the file cannot be opened, e.g. with EMFILE, or if a
read fails before the entry for the service, it succeeds with the "*"
entry of the file or with the mapping from seusers, either of which may be
less restricted than the one that is meant. If a read fails in the middle
of a line, getline() returns the part before the error like a complete
line, and getseuser() can succeed with an SELinux user or a level that is
cut short. Running out of memory while an entry is copied leads to the
mapping from seusers as well, and can leave a pointer that has been freed
in *r_seuser if that fails, too.

Fall back to seusers only if logins/<user> does not exist or has no usable
entry, and fail with the error otherwise, like getseuserbyname() does for
seusers. An entry for the service that was read before an error is still
used. Set the results only on success.

This includes EACCES if no configuration root has a copy that can be
opened: a caller that may not read logins/<user> was given the mapping from
seusers until now, although there is another one for the user, and gets an
error instead.

An empty user name would name the logins directory itself, which cannot be
read. Look it up in seusers right away, like the other names that cannot
have a file.

Extend test_seuser_group_lookup with these cases.

Fixes: 532bd9a8926b ("Author: Daniel J Walsh Email: dwalsh@redhat.com Subject: This patch add seusers support to SELinux Date: Mon, 18 May 2009 14:20:30 -0400")
Signed-off-by: Stephen Smalley <stephen.smalley.work@gmail.com>
---
 libselinux/src/seusers.c                    |  99 +++++++++++--------
 libselinux/tests/test_seuser_group_lookup.c | 100 +++++++++++++++++++-
 2 files changed, 157 insertions(+), 42 deletions(-)

diff --git a/libselinux/src/seusers.c b/libselinux/src/seusers.c
index 582d6e8be332..497e2c009176 100644
--- a/libselinux/src/seusers.c
+++ b/libselinux/src/seusers.c
@@ -393,6 +393,8 @@ int getseuser(const char *username, const char *service, char **r_seuser,
 	      char **r_level)
 {
 	int ret = -1;
+	int saved_errno;
+	int found = 0;
 	int len = 0;
 	char *seuser = NULL;
 	char *level = NULL;
@@ -406,43 +408,57 @@ int getseuser(const char *username, const char *service, char **r_seuser,
 	 * Prevent path traversal via crafted username; no valid username
 	 * should be NULL, start with ".", or contain a '/'.
 	 */
-	if (!username || username[0] == '.' || strchr(username, '/'))
-		goto err;
+	if (!username || !username[0] || username[0] == '.' ||
+	    strchr(username, '/'))
+		goto seusers;
 
 	if (asprintf(&path, "%s/logins/%s", selinux_policy_root(), username) <
-	    0)
-		goto err;
+	    0) {
+		errno = ENOMEM;
+		return -1;
+	}
 	fp = selinux_policy_fopen(path, "re");
+	saved_errno = errno;
 	free(path);
-	if (fp == NULL)
-		goto err;
+	if (fp == NULL) {
+		/* Only a missing file means that there is no entry in it. */
+		if (saved_errno == ENOENT)
+			goto seusers;
+		errno = saved_errno;
+		return -1;
+	}
 	__fsetlocking(fp, FSETLOCKING_BYCALLER);
-	while (getline(&buffer, &size, fp) > 0) {
-		if (strncmp(buffer, "*:", 2) == 0) {
-			free(rec);
-			rec = strdup(buffer);
-			if (!rec)
-				goto err;
-			continue;
-		}
-		if (!service)
-			continue;
-		len = strlen(service);
-		if ((strncmp(buffer, service, len) == 0) &&
-		    (buffer[len] == ':')) {
-			free(rec);
-			rec = strdup(buffer);
-			if (!rec)
-				goto err;
+	while (!found && getline(&buffer, &size, fp) > 0) {
+		/* The line may be cut short, see getseuserbyname(). */
+		if (ferror(fp))
 			break;
+		if (strncmp(buffer, "*:", 2) != 0) {
+			if (!service)
+				continue;
+			len = strlen(service);
+			if (strncmp(buffer, service, len) != 0 ||
+			    buffer[len] != ':')
+				continue;
+			found = 1;
 		}
+		free(rec);
+		rec = strdup(buffer);
+		if (!rec)
+			goto out;
+	}
+
+	/* The entry for the service may be in the part that was not read. */
+	if (!found && (ferror(fp) || !feof(fp))) {
+		if (!errno)
+			errno = EIO;
+		goto out;
 	}
 
 	if (!rec)
-		goto err;
+		goto seusers;
 	seuser = strchr(rec, ':');
 	if (!seuser)
-		goto err;
+		goto seusers;
 
 	seuser++;
 	len = strlen(seuser);
@@ -456,27 +472,34 @@ int getseuser(const char *username, const char *service, char **r_seuser,
 		level++;
 	}
 	if (!*seuser)
-		goto err;
-	*r_seuser = strdup(seuser);
-	if (!*r_seuser)
-		goto err;
+		goto seusers;
+	seuser = strdup(seuser);
+	if (!seuser)
+		goto out;
 
 	if (level) {
-		*r_level = strdup(level);
-		if (!*r_level) {
-			free(*r_seuser);
-			goto err;
+		level = strdup(level);
+		if (!level) {
+			free(seuser);
+			goto out;
 		}
-	} else {
-		*r_level = NULL;
 	}
+	*r_seuser = seuser;
+	*r_level = level;
 	ret = 0;
 
-err:
+out:
+	saved_errno = errno;
+	free(buffer);
+	fclose(fp);
+	free(rec);
+	errno = saved_errno;
+	return ret;
+
+seusers:
 	free(buffer);
 	if (fp)
 		fclose(fp);
 	free(rec);
-
-	return (ret ? getseuserbyname(username, r_seuser, r_level) : ret);
+	return getseuserbyname(username, r_seuser, r_level);
 }
diff --git a/libselinux/tests/test_seuser_group_lookup.c b/libselinux/tests/test_seuser_group_lookup.c
index 478f281c22b4..22814bb264a5 100644
--- a/libselinux/tests/test_seuser_group_lookup.c
+++ b/libselinux/tests/test_seuser_group_lookup.c
@@ -17,7 +17,8 @@
 /*
  * getseuserbyname() must not treat a failed user or group lookup as "not
  * a member": only an entry for the user itself may still decide the mapping.
- * Nor may it treat a seusers file that cannot be read as missing or complete.
+ * Nor may it treat a seusers file that cannot be read as missing or complete,
+ * or getseuser() a logins/<user> file.
  * The passwd and group databases are replaced by the fakes below, so the
  * test depends on no host account and changes no host configuration.
  */
@@ -66,6 +67,10 @@ enum fault {
 	FAULT_SEUSERS_CUT, /* reading seusers fails after the text cut */
 	FAULT_SEUSERS_OOM, /* the entry of carol cannot be copied */
 	FAULT_SEUSERS_REQUIRED, /* REQUIRESEUSERS=1, without seusers */
+	FAULT_LOGIN_OPEN, /* no descriptor is left to open the login file */
+	FAULT_LOGIN_PERM, /* the login file must not be read */
+	FAULT_LOGIN_CUT, /* reading the login file fails after the text cut */
+	FAULT_LOGIN_OOM, /* an entry of the login file cannot be copied */
 };
 
 static enum fault fault;
@@ -73,11 +78,12 @@ static const char *fault_group;
 static unsigned int grnam_calls, fault_hits, cases;
 static int fail_malloc, fail_calloc;
 static unsigned int logged;
-static char seusers[256];
+static char seusers[256], login[300];
 /* Set by libselinux from REQUIRESEUSERS in the configuration. */
 extern int require_seusers;
 static const char *cut;
 static int oom_at; /* the copy to fail: line, name, SELinux user, level */
+static const char *oom_text; /* the copy to fail with FAULT_LOGIN_OOM */
 
 static int __attribute__((format(printf, 2, 3)))
 log_callback(int type, const char *fmt, ...)
@@ -271,8 +277,9 @@ static FILE *open_cut(const char *path, const char *mode)
 {
 	static bool done;
 
-	if (fault != FAULT_SEUSERS_CUT || strcmp(path, seusers) ||
-	    mode[0] != 'r')
+	if (mode[0] != 'r' ||
+	    !((fault == FAULT_SEUSERS_CUT && !strcmp(path, seusers)) ||
+	      (fault == FAULT_LOGIN_CUT && !strcmp(path, login))))
 		return NULL;
 	done = false;
 	return fopencookie(&done, "r",
@@ -283,6 +290,11 @@ FILE *__wrap_fopen(const char *path, const char *mode)
 {
 	FILE *fp = open_cut(path, mode);
 
+	if (fault == FAULT_LOGIN_OPEN && !strcmp(path, login)) {
+		fault_hits++;
+		errno = EMFILE;
+		return NULL;
+	}
 	return fp ? fp : __real_fopen(path, mode);
 }
 
@@ -290,6 +302,11 @@ FILE *__wrap_fopen64(const char *path, const char *mode)
 {
 	FILE *fp = open_cut(path, mode);
 
+	if (fault == FAULT_LOGIN_OPEN && !strcmp(path, login)) {
+		fault_hits++;
+		errno = EMFILE;
+		return NULL;
+	}
 	return fp ? fp : __real_fopen64(path, mode);
 }
 
@@ -309,6 +326,11 @@ char *__wrap_strdup(const char *str)
 			return NULL;
 		}
 	}
+	if (fault == FAULT_LOGIN_OOM && !strcmp(str, oom_text)) {
+		fault_hits++;
+		errno = ENOMEM;
+		return NULL;
+	}
 	return __real_strdup(str);
 }
 
@@ -349,6 +371,9 @@ static void run_case(int api, const char *name, enum fault how,
 	} else if (how == FAULT_SEUSERS_PERM) {
 		assert(chmod(seusers, 0) == 0);
 		fault_hits++;
+	} else if (how == FAULT_LOGIN_PERM) {
+		assert(chmod(login, 0) == 0);
+		fault_hits++;
 	}
 	errno = ERANGE;
 	if (api == 0)
@@ -360,6 +385,8 @@ static void run_case(int api, const char *name, enum fault how,
 		assert(setrlimit(RLIMIT_NOFILE, &limit) == 0);
 	else if (how == FAULT_SEUSERS_PERM)
 		assert(chmod(seusers, 0600) == 0);
+	else if (how == FAULT_LOGIN_PERM)
+		assert(chmod(login, 0600) == 0);
 	errno = saved_errno;
 	assert(!fail_malloc && !fail_calloc);
 	assert(grnam_calls == lookups);
@@ -383,6 +410,69 @@ static void run_case(int api, const char *name, enum fault how,
 	cases++;
 }
 
+/* getseuser() looks into logins/<user> before it looks into seusers. */
+static void login_cases(const char *root)
+{
+	/* The error is in the middle of the entry or before it was found. */
+	static const char *const cuts[] = {
+		"*:star_u:s0\nlogin:svc_u:s0-s0:c0",
+		"*:star_u:s0\nlogin:svc",
+		"*:star_u:s0\nlogin",
+		"*:star_u:s0\n",
+		"*:star_u",
+		"sshd:ssh_u:s0\n",
+	};
+	char dir[256];
+
+	assert(snprintf(dir, sizeof(dir), "%s/logins", root) > 0);
+	assert(snprintf(login, sizeof(login), "%s/carol", dir) > 0);
+	assert(mkdir(dir, 0700) == 0);
+	put_file(seusers, "__default__:default_u:s0\ncarol:carol_u:s0\n");
+
+	/* Without the file or an entry in it, seusers decides. */
+	run_case(1, "carol", FAULT_NONE, NULL, "carol_u", "s0", 0, 0);
+	put_file(login, "sshd:ssh_u:s0\n");
+	run_case(1, "carol", FAULT_NONE, NULL, "carol_u", "s0", 0, 0);
+
+	/* An empty name must not lead to the logins directory itself. */
+	run_case(1, "", FAULT_NONE, NULL, "default_u", "s0", 0, 0);
+
+	put_file(login, "*:star_u:s0\n");
+	run_case(1, "carol", FAULT_NONE, NULL, "star_u", "s0", 0, 0);
+	put_file(login, "login:svc_u\n*:star_u:s0\n");
+	run_case(1, "carol", FAULT_NONE, NULL, "svc_u", NULL, 0, 0);
+	put_file(login, "*:star_u:s0\nlogin:svc_u:s0-s0:c0.c9\n");
+	run_case(1, "carol", FAULT_NONE, NULL, "svc_u", "s0-s0:c0.c9", 0, 0);
+
+	run_case(1, "carol", FAULT_LOGIN_OPEN, NULL, NULL, NULL, EMFILE, 0);
+	/* Permissions do not stop root. */
+	if (geteuid() != 0)
+		run_case(1, "carol", FAULT_LOGIN_PERM, NULL, NULL, NULL, EACCES,
+			 0);
+
+	for (size_t i = 0; i < sizeof(cuts) / sizeof(cuts[0]); i++) {
+		cut = cuts[i];
+		run_case(1, "carol", FAULT_LOGIN_CUT, NULL, NULL, NULL, EIO, 0);
+	}
+	/* An entry for the service before the error is final. */
+	cut = "login:svc_u:s0\n*:st";
+	run_case(1, "carol", FAULT_LOGIN_CUT, NULL, "svc_u", "s0", 0, 0);
+
+	static const char *const copies[] = {
+		"*:star_u:s0\n",
+		"login:svc_u:s0-s0:c0.c9\n",
+		"svc_u",
+		"s0-s0:c0.c9",
+	};
+	for (size_t i = 0; i < sizeof(copies) / sizeof(copies[0]); i++) {
+		oom_text = copies[i];
+		run_case(1, "carol", FAULT_LOGIN_OOM, NULL, NULL, NULL, ENOMEM,
+			 0);
+	}
+
+	assert(unlink(login) == 0 && rmdir(dir) == 0 && unlink(seusers) == 0);
+}
+
 int main(void)
 {
 	char root[] = "/tmp/selinux-seuser-group-XXXXXX";
@@ -559,6 +649,8 @@ int main(void)
 			 ENOENT, 0);
 	}
 
+	login_cases(root);
+
 	assert(rmdir(root) == 0);
 	printf("PASS %u seuser group lookup cases\n", cases);
 	return 0;
-- 
2.56.1

