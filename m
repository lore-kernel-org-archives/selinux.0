Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.222.170
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796217977;
	b=BC2woJ5aoQQhO0s1FY5iT85NCtwrlHccM9I9Pd9FRTmUjyg5EtVwCfFa7zFgZd5PCbTl
	 +aDVO2BB39rqiTJut3QIj3WcC6aI18H4KcYHApV6UKB2nwJB/RCcTk4m/txC4BQi+DQoJ
	 72/LxpUwmLlcRvkvQupTZmb0uzDg04JAnw7BRZ4RCziJ0fnO8IlRAhTwBDSVyg+kO87CV
	 3HJIyWYSlLAhOsAri0o/ffaAGULjTix0SDYBOYbKHPXZgO7tg+64ba2SfDr4vrS6TBNdl
	 r09jZPoAqAui56pmFgvLtfPAHlzAQ3144KkdDkpZytgHzxxVkONWxRYvKMm5drxUpVA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796217977;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=i9gXmVzbYVibEFo8FQHW02Sj5dvYswxKLBpwlb78F18=;
	b=yfoo4HCpYTL9SaUD709USsi7ltJyT2+Ty94MVOLg9PQEvhiZxEfKVpmI0RJZNRbhnwJi
	 FXT8l+arR9k+pXIo/yfMqm7hjBqufUt5AaX4OE9Z8bQVZwHvpkyseMv5qQq936ks9j/W8
	 D+mGg3AA0pPn0FqyWwymrCCAVhEAcqHQT9l+j3Y4TC0f3ghwDqmkwpBif5vN2eMQRMbq2
	 IY/ev8Le5MVRLRjE8gm2/r5XOeIhxKCChOVdflUYtBIS5R8gJoNOWsEvUht2qo5YmD+6v
	 Zf5WvyhqM0SlbBi9jlaxIJWKfs0pH+q07sBd5ziP808VHMN+aO1n3kV+tI3GWSiJI5A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=IPVizLKG;
	arc=none smtp.remote-ip=209.85.222.170
Received: from mail-qk1-f170.google.com (mail-qk1-f170.google.com [209.85.222.170])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E22F0606A31A
	for <selinux@vger.kernel.org>; Wed,  2 Dec 2026 13:26:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E22F0606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=IPVizLKG
Received: by mail-qk1-f170.google.com with SMTP id af79cd13be357-9496317b730so1453533485a.1
        for <selinux@vger.kernel.org>; Wed, 02 Dec 2026 05:26:16 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796217976; x=1796822776; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=i9gXmVzbYVibEFo8FQHW02Sj5dvYswxKLBpwlb78F18=;
        b=IPVizLKGPAKpruezh6Oro41gK5TVmhHX3f6L5exWf664iPyj8PmB9HwlDCR5LmkVEA
         j20YEs6SuzShObC7VGMa/X2BveNV5mtplv/MGgPZswU+OTGvprAftmADzxHHMkvOns69
         uysNslj/6UtCS1UDs4RHYwX+JVXERe2B1WCOI4T4EyWI/AT4xo5oY3oflp8U/W6FGUes
         Z4LC1zYAd9BVwsu47KL2Qyy9sfd250c5+6ODC7mIayLSkTyTkKxiHhX0cFFB0g9nOsYy
         QwtNj3RfhxbHsn7quS9nOmCio5xETon93yV0xLsEgP95Eji3CN2ZPkGxvq1F125ml4dM
         1cdA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796217976; x=1796822776;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=i9gXmVzbYVibEFo8FQHW02Sj5dvYswxKLBpwlb78F18=;
        b=B7IkAc9ZHhxo8rYyDCzPVVJHc9+njun5yw5yH6P8FJTt7vLlCfCvkcsHiO0zHh9GSe
         MgNBzEI+IUORD+LHeRv2BO4qaO5eIPYNtQ8dYYWTkdfDxNvsO6d7a8dy6NXeMbnPRGgY
         XuXue4rqk5z5OpZCsIk1qHzMCvlByMUivsLFp3rLreUMA/8bZgp0Fi5Oaq4pqnldqPad
         9cEn33WXRNpU/Vl3ICYJVUL7Ngp6UejQBHXIDeIc4Pj7dREzXJ/Fa2uJ6D0B83TXTHpw
         w4q/E3p27jtRinx1sIy86VsKYFyUVwoINpauGPzymqNPOG1GnKTmBLVVQaaYMsZen0CR
         RWcQ==
X-Gm-Message-State: APuU4Z9SUEbEr36KHg5lm0ZshHqixfZNnSKiM/uOR14/tKAkzEicUUsN
	JbI+QlCf7XU6FX+UQFofVVi0bNXD+wkQBUArQz3xl3+BbF9yIPgBA6djEYQBWvCv
X-Gm-Gg: AZFdTZfSFlx/+Co8J3gmQzyZ/l6cUd/CFjWBSXKyAZKKL9/s/ovW2MJxzh7yunFBoaV
	ys2RB3ZUSaRIM7dWqujzCooZT8yC437XqohPFkzwRuyaFpqdSVvL0wxe76NhLZM7/EIbgu2fqmh
	ySnYCOqRSsOkBirjC/NGTbRmVAPTsC9eMoIiotqbmNd6wjxDuKwdGKJwxa35z/NgFdNZwAySv2O
	ppqrQcXcrXOPBsjx9rqrIXeNNgUeMd3ar+35TrSuH3ntWR2mh6h93Z+YMeU8kJAwjFB1jNeRrcn
	7JuqxV+6fpjsPY3UP2ip83Lq/QoXrvSSQg5WXH1RCklQ3aEP9Ak+LwerYioaldgvLes4A+1lsnR
	vZGAF/6qFuFuvbgEa4scfAljxUNoTSrPR4BiLNSfHmOBf7BNyoQ4IVAUnCHgAwK6YGmTU8C0ixY
	cHkVX2R2Z2GM4PStIFaFa3EOOWdi4PyripXkkT7OdjzS/FS50khIGTRFanLKhXRCNYQ5IR63U54
	/L8y+FRPoCisllVZqJkrDuruP3ESKXjpD9Q9ha3KWMX7wfdvR+VlHkjh40hLVGYyaIM8juX+3Wo
	jyZyngGtUsx6/Z9kHWuYo2HBXIT3URE2epR78GN3YPb/pZcWFRpA1LoUmZT1pHG6ZiCUw3qIraA
	wi8vfodz0Wr7/Xqo+N8NzIzs57xzqhH74wHupMQRfYkeZGHBXk7H3Ht0FTfPDqQahxbr+7VCAf/
	ZofK9ZqB56zMzMMD53x1MVagBjbd3MQQGvjlfthiUz8afD1A==
X-Received: by 2002:a05:620a:460b:b0:93e:d364:c9fe with SMTP id af79cd13be357-949ba9e35a5mr7683974185a.40.1796217975905;
        Wed, 02 Dec 2026 05:26:15 -0800 (PST)
Received: from fedora (ec2-52-70-167-183.compute-1.amazonaws.com. [52.70.167.183])
        by smtp.gmail.com with ESMTPSA id af79cd13be357-94a0175c67fsm2073026985a.31.2026.12.02.05.26.15
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 02 Dec 2026 05:26:15 -0800 (PST)
From: Stephen Smalley <stephen.smalley.work@gmail.com>
To: selinux@vger.kernel.org
Cc: plautrba@redhat.com,
	omosnacek@gmail.com,
	jason@perfinion.com,
	jwcart2@gmail.com,
	cahu@suse.de,
	jsegitz@suse.de,
	tweek@google.com,
	Stephen Smalley <stephen.smalley.work@gmail.com>
Subject: [PATCH 05/19] sandbox/seunshare: list the validated -t directory instead of using glob()
Date: Wed,  2 Dec 2026 08:25:34 -0500
Message-ID: <20261202132549.117317-5-stephen.smalley.work@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261202132549.117317-1-stephen.smalley.work@gmail.com>
References: <20261202132549.117317-1-stephen.smalley.work@gmail.com>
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

Rather than using glob(), just list the validated -t directory and use
its listing for the rsync command.

Reference: ANT-2026-SQFUUFKA
Signed-off-by: Stephen Smalley <stephen.smalley.work@gmail.com>
---
 sandbox/seunshare.c | 97 ++++++++++++++++++++-------------------------
 1 file changed, 44 insertions(+), 53 deletions(-)

diff --git a/sandbox/seunshare.c b/sandbox/seunshare.c
index 528eefd4..f51441c1 100644
--- a/sandbox/seunshare.c
+++ b/sandbox/seunshare.c
@@ -17,7 +17,6 @@
 #ifdef __NR_openat2
 #include <linux/openat2.h>
 #endif
-#include <glob.h>
 #include <pwd.h>
 #include <sched.h>
 #include <string.h>
@@ -382,33 +381,6 @@ out:
 	return rc;
 }
 
-/*
-   If path is empty or ends with  "/." or "/.. return -1 else return 0;
- */
-static int bad_path(const char *path)
-{
-	const char *ptr;
-	ptr = path;
-	while (*ptr)
-		ptr++;
-	if (ptr == path)
-		return -1; // ptr null
-	ptr--;
-	if (ptr != path && *ptr == '.') {
-		ptr--;
-		if (*ptr == '/')
-			return -1; // path ends in /.
-		if (*ptr == '.') {
-			if (ptr != path) {
-				ptr--;
-				if (*ptr == '/')
-					return -1; // path ends in /..
-			}
-		}
-	}
-	return 0;
-}
-
 static void free_args(char **args)
 {
 	char **args_p = args;
@@ -421,35 +393,49 @@ static void free_args(char **args)
 	free(args);
 }
 
-static int rsynccmd(const char *src, const char *dst, char ***cmd)
+/**
+ * Build the rsync command that copies all files in directory @src to @dst.
+ * @src is a name supplied by the user: pin it again, check against @src_st
+ * that it still is the directory that was validated, and list the files
+ * using that fd.
+ */
+static int rsynccmd(const char *src, struct stat *src_st, const char *dst,
+		    char ***cmd)
 {
 	char **args;
-	char *buf = NULL;
-	glob_t fglob;
-	fglob.gl_offs = 0;
-	int flags = GLOB_PERIOD;
-	unsigned int i = 0, index;
-
-	/* match glob for all files in src dir */
-	if (asprintf(&buf, "%s/*", src) == -1) {
-		fprintf(stderr, _("Out of memory\n"));
+	struct dirent *entry;
+	struct stat sb;
+	DIR *dir;
+	int fd;
+	unsigned int count = 0, index;
+
+	fd = pin_dir(src, &sb);
+	if (fd < 0)
+		return -1;
+
+	if (sb.st_dev != src_st->st_dev || sb.st_ino != src_st->st_ino) {
+		fprintf(stderr, _("%s was replaced by a different directory\n"),
+			src);
+		close(fd);
 		return -1;
 	}
 
-	if (glob(buf, flags, NULL, &fglob) != 0) {
-		free(buf);
-		buf = NULL;
+	dir = fdopendir(fd);
+	if (!dir) {
+		fprintf(stderr, _("Failed to open %s: %m\n"), src);
+		close(fd);
 		return -1;
 	}
 
-	free(buf);
-	buf = NULL;
+	while (readdir(dir) != NULL)
+		count++;
+	rewinddir(dir);
 
-	/* rsync -trlHDq -- <glob list> dst NULL */
-	*cmd = calloc(3 + fglob.gl_pathc + 2, sizeof(char *));
+	/* rsync -trlHDq -- <file list> dst NULL */
+	*cmd = calloc(3 + count + 2, sizeof(char *));
 	if (!*cmd) {
 		fprintf(stderr, _("Out of memory\n"));
-		globfree(&fglob);
+		closedir(dir);
 		return -1;
 	}
 
@@ -458,20 +444,25 @@ static int rsynccmd(const char *src, const char *dst, char ***cmd)
 	strdup_or_err(args, 1, "-trlHDq");
 	strdup_or_err(args, 2, "--");
 
-	for (i = 0, index = 3; i < fglob.gl_pathc; i++) {
-		const char *path = fglob.gl_pathv[i];
-		if (bad_path(path))
+	/* files created since the count above are left out */
+	index = 3;
+	while (index < 3 + count && (entry = readdir(dir)) != NULL) {
+		if (strcmp(entry->d_name, ".") == 0 ||
+		    strcmp(entry->d_name, "..") == 0)
 			continue;
-		strdup_or_err(args, index, path);
+		if (asprintf(&args[index], "%s/%s", src, entry->d_name) == -1) {
+			args[index] = NULL;
+			goto err;
+		}
 		index++;
 	}
 	strdup_or_err(args, index, dst);
 	index++;
 	args[index] = NULL;
-	globfree(&fglob);
+	closedir(dir);
 	return 0;
 err:
-	globfree(&fglob);
+	closedir(dir);
 	if (args) {
 		free_args(args);
 		*cmd = NULL;
@@ -761,7 +752,7 @@ static char *create_tmpdir(const char *src, struct stat *src_st,
 	if (setfsuid_checked(0, pwd->pw_uid) < 0)
 		goto err;
 
-	if (rsynccmd(src, tmpdir, &cmd) < 0) {
+	if (rsynccmd(src, src_st, tmpdir, &cmd) < 0) {
 		goto err;
 	}
 
-- 
2.56.1

