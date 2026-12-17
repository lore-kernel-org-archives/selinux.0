Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.219.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797522152;
	b=DVzNp6D6FjfHv+tEZuAvVjYo1o9cuNoLkJ32zo2kwfOFJRvOsQuppTz5q1PtOwqSNNBz
	 Woo4fUiaRF/2uWIrcX5sFkrg1Gzltn10qmZp639cVLAwu/PleGgpOuXtvg6g4IZqhMnoz
	 bcyvOMwnGvT4ZXZOrb+be2t7ybjZwXc8rnQvwMtjnB7delQU0O/Qln356217z0dkELOBQ
	 AaLJFgPKU7k8NFcenlW+rYHIInBaWlV6FLuT89WQMk9NfOP+FyibwHwFMKQ7yiiAa3kVl
	 yUQdwH3e26a0HLwjXfofufqssfmrDsGM0m72Uh7zx4JfySbaXnnrFBzGVbyIGG9Hf9w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797522152;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=qkdahTlUGU58DNasLEyWeUONYNTOzeI4sG1SMQbIN84=;
	b=yj3nswtU8hPJUKEANWoQbprpMBEeQRVGK81H5JcjG6hlcCX0kJeeshBsPDa/eEbQWUGd
	 QELX23YS+ejf29N/PMyZWjAbghbwkwsLD/MO3LOWwWyST2KwlG2mBpOyLm5fCGH3yOelv
	 H36fiyyj5fBbROa5K59+fCz1G5A+XzTaoZBnBw6Fr6dnDYudvNL089ilGKenyaYDU7XQO
	 GWIo+XoZntJIX74bhEDYL9TodLNJn6BLB5qigb+DsEjb2e7YFzVbnkS/S2RJqxfgaSN37
	 Vlyen8OBC35tB3mD5rEl5zjfm1/tHWPZz9cb1C0Dx9pb/z90can1WwXkWz2r3Fe0qPg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=coQMeVS2;
	arc=none smtp.remote-ip=209.85.219.54
Received: from mail-qv1-f54.google.com (mail-qv1-f54.google.com [209.85.219.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A4AD7606A682
	for <selinux@vger.kernel.org>; Thu, 17 Dec 2026 15:42:31 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A4AD7606A682
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=coQMeVS2
Received: by mail-qv1-f54.google.com with SMTP id 6a1803df08f44-92134c4592dso8091866d6.0
        for <selinux@vger.kernel.org>; Thu, 17 Dec 2026 07:42:31 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797522151; x=1798126951; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=qkdahTlUGU58DNasLEyWeUONYNTOzeI4sG1SMQbIN84=;
        b=coQMeVS2wovsV4OXudE9Q48slX8mu76lwGtB046RMQNPrAESh6aNE6X9PGe2AcDIDj
         1R1nZYpJDLjKlogMveSAXiShkIJ++aOwbsr/dFYPhXiokUSRrloGF3AiExHPqVSOQcrE
         7SdcHpV/ERsk7Tw/DsAGRHtNP8LUXLsN35uSnnakrDquIIc1tKknBnoW1JnMMuujYsX1
         Tliw+LKmBNHCvS8Ag++S47SDKMMu8m9If+Inqj1puKUAxvNWC0ZWuk6f/z2k20DgwheJ
         HQfX6Mf7dcwVTRj2v2BfOams1h+UqfRQ7aeAOzNzKG1djv41zsrzNbGC/pknxtCFW4aI
         T4rQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797522151; x=1798126951;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=qkdahTlUGU58DNasLEyWeUONYNTOzeI4sG1SMQbIN84=;
        b=otASR2HHM1NbfqCf5BN6okM0oO0Pt/2E91lhiqpDX1gkdc5ttP4hiRBdNhjejqhNCo
         O+FE6s/QUtYHtbH2WFqMlis/Gb2X24qZp0WVsC5jOrj7mnxa9nVmn/2XRFPpLCeOMUeF
         KThDvap0/sAwaFz/E9Xs6ZCq/iGBccpEPKfMO1OuPyHtr5U9M0cDd6bsagDTHhfP5fKG
         xtcvp/S9ws/wMNXBrNVyggOSV6n5HofW1CoUbYQc5E6pxjyiziiKlIQFxzaHGX59F5tN
         coAVXUKi8rmtl4RzFTpd30TN1VtDE80I+Sg7WuUwARwq4/K/5U4QoeYYBNgxPKNNm9c2
         XV9g==
X-Gm-Message-State: AB4q+uFqKzYbIXDERC4qe3EIZeV9tUoTPdtpcYuovSriNM1FkkLKSa++
	htUR3jENqPgW3gjplt21DKDbbEhX/Nv4J274S+u9D9A121ap03Li+XnvBeERr/HZ
X-Gm-Gg: AZFdTZd7l2BVVkP2nxQhqSDl89on1XBgy7xZC8vykh6Q9EuwJ5QJx/ZxiQrWhuiB2F0
	b8r6cm9J4JaQAg4l0gath3EwVXPTo16gt8ArS3d/lNPDtH9oMYEbjBP2KOaLWdSV0LfEeqhKqiN
	TwVEMbsxpcYu5y6FNu6HaovJVzRFBbDJm8cGvc8UdzXmBPwTmKQFQJzvI88W3e9sUIdr3R1uXxt
	Ik1NrKt/LXG4zJ3K6aDpzoTKcEXMZIXtAzSI3A1WfXWI+FB8TJsetGj6F6K6ilu9OF9cVUe5kT7
	rWcPI4Z0cOl/zwF28OpIBEmgmrxzA9uLx/M7vzrOOhAwcFxsoLype91EMUXKNK5vFPJd30P82f/
	UQDPJyFtB1KXu/F3Wwr5zzxBxChKW0NbUTqAq0M+2oKNjyOGGOjyeKUD2ZCAaW2taSKBbXzq80L
	azEj+0C14Da7SCL6jx55OQmDVvTzgZyCcJzzeeTt8Q9HBTwlNLXrqySXdqfpwwJTPHIVDX71skq
	1dVXHmhXyR60ToKXcohEOcETpvfJxvyDUJH0rWz17q7DAOWH/Gmq2Bct9xmx8GP1dsFXFkwUgA+
	/j6EuGeq6VEFDvSo7BnwFRxGkD5pB3Dh4NxM0JnacXWpEzW5d6ml9sMX+eOh87P2ivLpB8Yoqyi
	lRjfg6jkivy9X8+NCbHqc2p+hKZhxMGp37xXwKbkLMXIjDINGDGOo0Qq4CaUhQq7I2hYC41ZNxI
	W7Ujx46rHIaRBEWb5Ks534S2gpe8BsTvT1Se3n7cm9HE8xhvDDsv3TSGJLQVLinX8c849a
X-Received: by 2002:a05:6214:dc1:b0:924:435e:e2a0 with SMTP id 6a1803df08f44-9245337364amr40977316d6.40.1797522150467;
        Thu, 17 Dec 2026 07:42:30 -0800 (PST)
Received: from fedora (ec2-52-70-167-183.compute-1.amazonaws.com. [52.70.167.183])
        by smtp.gmail.com with ESMTPSA id 6a1803df08f44-9243586fee6sm46795566d6.42.2026.12.17.07.42.29
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 07:42:30 -0800 (PST)
From: Stephen Smalley <stephen.smalley.work@gmail.com>
To: selinux@vger.kernel.org
Cc: plautrba@redhat.com,
	omosnacek@gmail.com,
	jason@perfinion.com,
	jwcart2@gmail.com,
	cathy.hu@suse.com,
	Stephen Smalley <stephen.smalley.work@gmail.com>
Subject: [PATCH v6 12/12] libselinux: fail getseuser() when logins/<user> cannot be read
Date: Thu, 17 Dec 2026 10:42:07 -0500
Message-ID: <20261217154207.1621860-12-stephen.smalley.work@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261217154207.1621860-1-stephen.smalley.work@gmail.com>
References: <20261217154207.1621860-1-stephen.smalley.work@gmail.com>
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
used. Set the results only on success, also in getseuserbyname() if the
Linux user name cannot be copied, which set *r_seuser to NULL.

This includes EACCES if no configuration root has a copy that can be
opened: a caller that may not read logins/<user> was given the mapping from
seusers until now, although there is another one for the user, and gets an
error instead.

An empty user name would name the logins directory itself, which cannot be
read. Look it up in seusers right away, like the other names that cannot
have a file.

Extend test_seuser_group_lookup with these cases, and document the failure in
service_seusers(5).

Fixes: 532bd9a8926b ("Author: Daniel J Walsh Email: dwalsh@redhat.com Subject: This patch add seusers support to SELinux Date: Mon, 18 May 2009 14:20:30 -0400")
Signed-off-by: Stephen Smalley <stephen.smalley.work@gmail.com>
---
 libselinux/man/man5/service_seusers.5       |   2 +
 libselinux/src/seusers.c                    | 104 ++++++++++++--------
 libselinux/tests/test_seuser_group_lookup.c | 103 ++++++++++++++++++-
 3 files changed, 165 insertions(+), 44 deletions(-)

diff --git a/libselinux/man/man5/service_seusers.5 b/libselinux/man/man5/service_seusers.5
index ae60e1f6b213..42cec82ca603 100644
--- a/libselinux/man/man5/service_seusers.5
+++ b/libselinux/man/man5/service_seusers.5
@@ -19,6 +19,8 @@ appended (where \fIusername\fR is a file representing the GNU/Linux user name).
 Where \fI{SELINUXTYPE}\fR is the entry from the selinux configuration file \fIconfig\fR (see \fBselinux_config\fR(5)).
 .sp
 .BR getseuser "(3) reads this file to map services to an SELinux user. "
+If there is no file for the user, or it has no entry for the service and none for \fB*\fR, the mapping is taken from the \fIseusers\fR file (see \fBseusers\fR(5)).
+If the file exists but cannot be opened or read, \fBgetseuser\fR fails instead, unless the entry for the service was read before the error.
 .
 .SH "FILE FORMAT"
 Each line within the \fIusername\fR file is formatted as follows with each component separated by a colon:
diff --git a/libselinux/src/seusers.c b/libselinux/src/seusers.c
index 582d6e8be332..493c7e6033f5 100644
--- a/libselinux/src/seusers.c
+++ b/libselinux/src/seusers.c
@@ -382,9 +382,10 @@ nomatch:
 		return -1;
 
 	/* Fall back to the Linux username and no level. */
-	*r_seuser = strdup(name);
-	if (!(*r_seuser))
+	seuser = strdup(name);
+	if (!seuser)
 		return -1;
+	*r_seuser = seuser;
 	*r_level = NULL;
 	return 0;
 }
@@ -393,6 +394,8 @@ int getseuser(const char *username, const char *service, char **r_seuser,
 	      char **r_level)
 {
 	int ret = -1;
+	int saved_errno;
+	int found = 0;
 	int len = 0;
 	char *seuser = NULL;
 	char *level = NULL;
@@ -406,43 +409,57 @@ int getseuser(const char *username, const char *service, char **r_seuser,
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
@@ -456,27 +473,34 @@ int getseuser(const char *username, const char *service, char **r_seuser,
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
index 478f281c22b4..defdf568329b 100644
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
+	FAULT_COPY_OOM, /* the string oom_text cannot be copied */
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
+static const char *oom_text; /* the copy to fail with FAULT_COPY_OOM */
 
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
+	if (fault == FAULT_COPY_OOM && !strcmp(str, oom_text)) {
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
+		run_case(1, "carol", FAULT_COPY_OOM, NULL, NULL, NULL, ENOMEM,
+			 0);
+	}
+
+	assert(unlink(login) == 0 && rmdir(dir) == 0 && unlink(seusers) == 0);
+}
+
 int main(void)
 {
 	char root[] = "/tmp/selinux-seuser-group-XXXXXX";
@@ -554,11 +644,16 @@ int main(void)
 		/* Without seusers the Linux user name is used. */
 		assert(unlink(seusers) == 0);
 		run_case(api, "alice", FAULT_NONE, NULL, "alice", NULL, 0, 0);
+		oom_text = "alice";
+		run_case(api, "alice", FAULT_COPY_OOM, NULL, NULL, NULL, ENOMEM,
+			 0);
 		/* ... unless the configuration requires seusers. */
 		run_case(api, "alice", FAULT_SEUSERS_REQUIRED, NULL, NULL, NULL,
 			 ENOENT, 0);
 	}
 
+	login_cases(root);
+
 	assert(rmdir(root) == 0);
 	printf("PASS %u seuser group lookup cases\n", cases);
 	return 0;
-- 
2.56.1

