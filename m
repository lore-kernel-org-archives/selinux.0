Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.222.169
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798492047;
	b=2kqO18vFaHTesjNfci1vOX/WO+dwqodSStj+dvdqNH3+dzZDPDMarKAMn9gF1AKyRUF0
	 Ciup59jrS/EA/2DitlSrxpDdrwiDTddGtxF/4w2VBz60/x9LmgKLxRp0UvP3c6z35CGJi
	 r3NhD7vcuq8fyJB6U8PEvXB0A162Yvnmz0GcnADg/PU9IVImYkeZIaJYSUBKMcegzBKcP
	 gDP77kR7juo17rYG8wGYZGbAS6P0NXDX0d8R7EUgR0p9FzXpl/rT1P2F7rn+AhuKHSws4
	 vkch3Fm0H4MTo9AhB4V3cs13Pi2rDjCJO4bv811bTwmOEOpqjg2ImE95MaCNNG9lyVA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798492047;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=QnjtLfjnyjdYuRfVkQAQlVitgyVO4Br2kz0bzbz8z6E=;
	b=h4SJeR22Hp1M6MOobCsVSP/0aJjSOIV6+o09pfQyxAJA3KV8LOGIfMwzTvt1v1doWoS1
	 rblBpoJJzoOp37V8D+ovohHr3OlPayfeLpVVTpkOd2hOD/szY0qwTtmplcCAG86VVGQ22
	 43Q1Vk1Mlx8hxOice9DzB6LavkqA2Th/aCGxW4bLX9hnAhmNEwZv9ZvO/dSvnQ2EdI/tI
	 NqfctoiKjTLQj21lBU9ZJMEecUwEmkHb8J3QmMUdOlrLN1StJ7TmO3VZ0R4OHfjrOvgZj
	 y/1S/fza1/o/6AchtBsO5thkBBt0Wnpeoyqhc2SpOuLiqjI5SphxBLbOxZurLlBNl/Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=VHQwkzRJ;
	arc=none smtp.remote-ip=209.85.222.169
Received: from mail-qk1-f169.google.com (mail-qk1-f169.google.com [209.85.222.169])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4572B606A687
	for <selinux@vger.kernel.org>; Mon, 28 Dec 2026 21:07:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4572B606A687
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=VHQwkzRJ
Received: by mail-qk1-f169.google.com with SMTP id af79cd13be357-954596b8e8cso609872985a.0
        for <selinux@vger.kernel.org>; Mon, 28 Dec 2026 13:07:27 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798492046; x=1799096846; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=QnjtLfjnyjdYuRfVkQAQlVitgyVO4Br2kz0bzbz8z6E=;
        b=VHQwkzRJ3PQkG0Dn2X/49RqG1zE4Tsb7XrboMWsh0DHmYmZkq/uA2G6xex7pBqL9su
         C1hYHTZA8Bdk14/AN1IaL3tkVmInRcbrUYIqP4EVC3/nK05krBeRg32Q2EAx/amK2sJU
         4zDbINeEA9x7vA0xY7nJvKG85kdxyidvV3opsTv3lObzur/NURbP9Y21/w5YCFZEg2PE
         2gAf4mTxf4foBaHGy/mNXfThvJld9lf4HGM8no2WF7yHj3iUwm/EWyStMM8CByZBckXy
         RwU5gpBb531eYkGx9oxdqmOx9dq/U/His3z6mOkzmmbTVwd16PuTo5Evbwrd4h3D8A81
         Uoww==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798492046; x=1799096846;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=QnjtLfjnyjdYuRfVkQAQlVitgyVO4Br2kz0bzbz8z6E=;
        b=WBky6QBbzS2IMGNMs2OxDruClpifrSPE9Zxg9y3ejiO7VK+G4Mlowt6up2Kfu0aBg4
         kVkbq13uiide6aKiJcz3joBY5l0zcOyqRWXwHfGCTWgEJV/nIPk+4h7iCuIUMvrODT4t
         BqkVi7s6EmhHQ4Hn1xAh8wr6SIBtzTAxD2cZb2vvhhyr6QmFehHihwJjg1TKOJeM9AYp
         IgnhLNzMT4V1PrQpRsJh4r4hgfP3IFq4fx2qFja/0gZba3uJ/WEbTR83rt5Hp7my6cl5
         2w6mPeLHEHY9eMcfdPyqwE1T1RWBMcI4n2yf4LHr1/cnDYnS/pTgmXB9eh5hDNwsehEh
         v46w==
X-Gm-Message-State: AB4q+uFJH0992QvISdfLPQMgOCj2di+CgvfT6DmzXXH08Yas53HzVYw4
	6KDC/XVpT12QXHNS1tueuStPVAytWqPPQG66A9VuVnSjRf1gQ6h8WZvkIM76SQ1L
X-Gm-Gg: AZFdTZeCqjb1Ih0BLka75lZn24v5gItajzoPycYIlLdf64BjUIjyCFXirx2Mw6YFqiA
	GfRWGEyzYkdTKzRJMyKQwhzhrBfUjqsuBWhhC6++vTlmhnSmsJrnRCPscKXXBVpZNI/Z+884cz1
	s01+0b+mASC6i++sv+U9Q0gez/P+p911qZ9jZPrU3ubPyHOvnzAP2V30becqfxBgLGJlJjazsG0
	altPWNNcaN157S+17cO7cEpsj7oEoe6VdP4lI0PFDQcjGbryoaMNK7hoZgR15s0FJRSR06e6g3A
	F1ojIYpaFwSaJAvcAJ7AVHxnT28uMhDsYTP3hfjv7MVzCPdy6Fn0/1tLShvFpmFHI1D6kS+rtK1
	o9Jp+UC0sKn29PVeef3aaqqQuPBX7ZJ6uhcGH0vmz7Rf4kOW3lnJI3hZddkOdTNCQ6YniSZX4qm
	OU2ybKao7SJC8ZRQVxH1IZPfu4fgpbN9UowX/znftvXtEOhavT7CNd8vHNZjcp1uCSOgvYoJecb
	qUCJqBYuYFXmnPtp8mrTaKaacG8Ig/kxjqfqz6gFgrCGj0LiCmXKd3tLdBJ6cloVFQndzoIRNdb
	jka7jMkEVht3q5AHewd9OGu4SL6iTlCNeS9D+GB0ouWUo5XsgjG+yXeS7MQQrFVXFfw2/eLGTQx
	8vcbKINLNycv2mD6um4ICIJAl6CL0hj9/5ZOn/XQtVWMyejQw3+Uj2uQ/VYkt6zjPKUd/oCPEUm
	j1NRow1+TXKr2sRC+RNZa7/bYkLixuDt3IWAfwmwX2/RMMlqR3OYILXe7yasAmgK7erGK/
X-Received: by 2002:a05:620a:460b:b0:94c:913a:457a with SMTP id af79cd13be357-9562cab5254mr3956210185a.55.1798492046214;
        Mon, 28 Dec 2026 13:07:26 -0800 (PST)
Received: from fedora (ec2-52-70-167-183.compute-1.amazonaws.com. [52.70.167.183])
        by smtp.gmail.com with ESMTPSA id af79cd13be357-951df9f7de6sm2206175685a.26.2026.12.28.13.07.25
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 28 Dec 2026 13:07:25 -0800 (PST)
From: Stephen Smalley <stephen.smalley.work@gmail.com>
To: selinux@vger.kernel.org
Cc: plautrba@redhat.com,
	omosnacek@gmail.com,
	jason@perfinion.com,
	jwcart2@gmail.com,
	cathy.hu@suse.com,
	Stephen Smalley <stephen.smalley.work@gmail.com>
Subject: [PATCH 027/423] libselinux: name the file_contexts file that cannot be loaded
Date: Mon, 28 Dec 2026 15:59:38 -0500
Message-ID: <20261228210648.3758819-27-stephen.smalley.work@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261228210648.3758819-1-stephen.smalley.work@gmail.com>
References: <20261228210648.3758819-1-stephen.smalley.work@gmail.com>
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

If selabel_open() fails because one of the file_contexts files cannot
be looked up, opened, mapped or read again for the digest, or because
the data of a .bin is damaged, nothing is logged: the caller only gets
errno. The file may be file_contexts, its .bin, or one of the .homedirs,
.local, .subs and .subs_dist files that selabel_open() looks for by
itself, which the caller may not know about. Since every error of these
files but their absence makes selabel_open() fail, a message has to tell
which file to look at.

Log the name of the file and the error when selabel_open() gives up on
a file:

  PATH:  cannot be loaded:  ERROR

It names the .bin if that is the file that failed. A malformed or
invalid entry and a read error are reported where they are found, as
before, and this message follows them. Nothing is logged for a file that
does not exist, as before.

The .bin is also named where it fails before a file is chosen, e.g. one
that may not be read or that is a link to itself, with no text file next
to it: open_file() hands back the path of the file that it cannot use
together with the error, so that the message is not about a text file
that does not exist. The message of the lookup in the configuration
roots, "PATH:  cannot be looked up:  ERROR", gets the path in the same
way: selinux_policy_resolve() returns the path that its error is about,
which may be the .bin, where it returned the path of the text file.

test_optional_files compares the whole message for each of its failures,
with the path of the .bin where that is the file, and expects no error
message otherwise. It has cases for a .bin without a text file that may
not be read or that is a link to itself, and test_default_lookup_error
has them for the files of a configuration root, and compares the message
of each lookup that fails. selabel_file(5) mentions the message.

Signed-off-by: Stephen Smalley <stephen.smalley.work@gmail.com>
---
 libselinux/man/man5/selabel_file.5           |  1 +
 libselinux/src/label_file.c                  | 64 ++++++++++++++----
 libselinux/src/selinux_config.c              |  5 +-
 libselinux/src/selinux_internal.h            |  7 +-
 libselinux/tests/test_default_lookup_error.c | 69 +++++++++++++++++++-
 libselinux/tests/test_optional_files.c       | 51 +++++++++++++--
 6 files changed, 170 insertions(+), 27 deletions(-)

diff --git a/libselinux/man/man5/selabel_file.5 b/libselinux/man/man5/selabel_file.5
index ff5b8bf12d6e..0ade7f1b8485 100644
--- a/libselinux/man/man5/selabel_file.5
+++ b/libselinux/man/man5/selabel_file.5
@@ -110,6 +110,7 @@ Only the \fIfile_contexts\fR file is mandatory, the remainder are optional.
 An optional file is left out only if it does not exist.
 Any failure to open or read an optional file that exists makes \fBselabel_open\fR(3) fail, as for the \fIfile_contexts\fR file, so that no files are relabeled without the entries of that file.
 This includes a file that the caller is not permitted to read.
+The file that cannot be loaded and the error are reported through the \fBSELINUX_CB_LOG\fR callback (see \fBselinux_set_callback\fR(3)).
 The default files are looked up in \fI/etc/selinux\fR and then in \fI/usr/lib/selinux\fR: a file is taken from the second directory only if the first has no such file or has one that the caller is not permitted to read, and any other error of a lookup makes \fBselabel_open\fR(3) fail.
 An optional file that can be read but has a malformed or invalid entry makes \fBselabel_open\fR(3) fail as well, as does any error with a file given with \fBSELABEL_OPT_PATH\fR.
 .sp
diff --git a/libselinux/src/label_file.c b/libselinux/src/label_file.c
index 3d9723e14267..a7d227da516d 100644
--- a/libselinux/src/label_file.c
+++ b/libselinux/src/label_file.c
@@ -226,6 +226,19 @@ enum file_result {
 	FILE_MISSING = 1,
 };
 
+/*
+ * Name the file that makes selabel_open() fail, and the error: the caller
+ * only knows the file_contexts file that it asked for, if any, not which of
+ * the files that belong to it is to blame. Keeps errno.
+ */
+static void log_load_failure(const char *path)
+{
+	const int error = errno;
+
+	COMPAT_LOG(SELINUX_ERROR, "%s:  cannot be loaded:  %m\n", path);
+	errno = error;
+}
+
 FUZZ_EXTERN int process_text_file(FILE *fp, const char *prefix,
 				  struct selabel_handle *rec, const char *path,
 				  uint8_t inputno)
@@ -1223,6 +1236,14 @@ static int fcontext_is_binary(FILE *fp)
 
 #define ARRAY_SIZE(x) (sizeof(x) / sizeof((x)[0]))
 
+/*
+ * Open path.suffix or its .bin: the newer one of those that can be read, or
+ * the older one if @open_oldest. @save_path receives the path of the file
+ * that was chosen, also if that cannot be opened. If no file can be chosen,
+ * it receives the path of the first one that cannot be used for another
+ * reason than its absence, which errno gives; it is left as it is if
+ * neither file is there (ENOENT).
+ */
 static FILE *open_file(const char *path, const char *suffix, char *save_path,
 		       size_t len, struct stat *sb, bool open_oldest)
 {
@@ -1255,21 +1276,24 @@ static FILE *open_file(const char *path, const char *suffix, char *save_path,
 		}
 
 		rc = stat(path, &fdetails[i].sb);
-		if (rc) {
-			/* Remember why a file that may exist cannot be used. */
-			if (error == ENOENT)
-				error = errno;
-			continue;
-		}
-
 		/*
 		 * Choose by mtime only among siblings this caller can read.
 		 * A refused access check alone does not tell that it cannot,
 		 * no more than in the lookup of the file.
 		 */
-		if (selinux_policy_readable(path) < 0 && errno == EACCES) {
-			if (error == ENOENT)
-				error = EACCES;
+		if (!rc && selinux_policy_readable(path) < 0 && errno == EACCES)
+			rc = -1;
+		if (rc) {
+			/*
+			 * Remember why a file that may exist cannot be used,
+			 * and which of the two that is, for the caller to
+			 * name if there is no other one to open.
+			 */
+			if (error == ENOENT && errno != ENOENT) {
+				error = errno;
+				if (!found)
+					strcpy(save_path, path);
+			}
 			continue;
 		}
 
@@ -1397,7 +1421,7 @@ static int process_file(const char *path, const char *suffix,
 	unsigned int i;
 	struct stat sb;
 	FILE *fp = NULL;
-	char found_path[PATH_MAX];
+	char found_path[PATH_MAX], failed_path[PATH_MAX];
 	struct saved_data *data = rec->data;
 	int result = FILE_OK, error = 0;
 
@@ -1412,6 +1436,7 @@ static int process_file(const char *path, const char *suffix,
 		struct saved_data staged = {};
 
 		errno = 0;
+		found_path[0] = '\0';
 		fp = open_file(path, suffix, found_path, sizeof(found_path),
 			       &sb, i > 0);
 		if (fp == NULL) {
@@ -1460,8 +1485,10 @@ static int process_file(const char *path, const char *suffix,
 					 found_path);
 		if (!rc) {
 			fclose_errno_safe(fp);
-			return publish_staged(data, &staged) ? FILE_ERROR :
-							       FILE_OK;
+			if (!publish_staged(data, &staged))
+				return FILE_OK;
+			log_load_failure(found_path);
+			return FILE_ERROR;
 		}
 
 		rc = FILE_ERROR;
@@ -1469,6 +1496,9 @@ failed:
 		if (result == FILE_OK || rc == FILE_ERROR) {
 			result = rc;
 			error = errno;
+			/* The file that open_file() chose or could not use. */
+			snprintf(failed_path, sizeof(failed_path), "%s",
+				 found_path[0] ? found_path : path);
 		}
 		if (fp)
 			fclose_errno_safe(fp);
@@ -1476,6 +1506,8 @@ failed:
 	}
 
 	errno = error ? error : EINVAL;
+	if (result == FILE_ERROR)
+		log_load_failure(failed_path);
 	return result;
 }
 
@@ -1604,7 +1636,10 @@ static int selabel_subs_init(const char *path, struct selabel_digest *digest,
 	cfg = fopen(path, "re");
 	if (!cfg) {
 		/* If the file does not exist, it is not fatal */
-		return (errno == ENOENT) ? 0 : -1;
+		if (errno == ENOENT)
+			return 0;
+		log_load_failure(path);
+		return -1;
 	}
 
 	while (fgets_unlocked(buf, sizeof(buf), cfg)) {
@@ -1729,6 +1764,7 @@ static int selabel_subs_init(const char *path, struct selabel_digest *digest,
 
 err:
 	rc = -1;
+	log_load_failure(path);
 	free(dst_cpy);
 	free(src_cpy);
 	for (uint32_t i = 0; i < tmp_num; i++) {
diff --git a/libselinux/src/selinux_config.c b/libselinux/src/selinux_config.c
index 001b5935cd20..b01fcf89c9f0 100644
--- a/libselinux/src/selinux_config.c
+++ b/libselinux/src/selinux_config.c
@@ -668,8 +668,11 @@ int selinux_policy_resolve(const char *path, const char *sibling, char *out,
 			if (selinux_policy_readable(probe) == 0)
 				return 0;
 			if (errno != ENOENT && errno != EACCES &&
-			    errno != EPERM)
+			    errno != EPERM) {
+				/* Name the file that the error is about. */
+				strlcpy(out, probe, outlen);
 				return -1;
+			}
 			if (errno != ENOENT && !refused_errno) {
 				refused_errno = errno;
 				strlcpy(refused, out, sizeof(refused));
diff --git a/libselinux/src/selinux_internal.h b/libselinux/src/selinux_internal.h
index 97507c2f6f66..f6cf071f30f4 100644
--- a/libselinux/src/selinux_internal.h
+++ b/libselinux/src/selinux_internal.h
@@ -148,9 +148,10 @@ int selinux_policy_readable(const char *path);
  * filter for faccessat2(2), so the file is opened then, and is refused or
  * not there if open(2) says so. If there is no readable fallback for a
  * refused file, @out receives the first refused base path and -1 is
- * returned with the errno of that refusal. Any other error of a lookup
- * ends the search: @out is the base path of the root that it occurred in,
- * and -1 is returned with that errno. Internal only.
+ * returned with the errno of that refusal: opening that path or its
+ * sibling tells which of them is refused. Any other error of a lookup
+ * ends the search: @out is the path that it occurred for, with @sibling
+ * if that is the one, and -1 is returned with that errno. Internal only.
  */
 int selinux_policy_resolve(const char *path, const char *sibling, char *out,
 			   size_t outlen);
diff --git a/libselinux/tests/test_default_lookup_error.c b/libselinux/tests/test_default_lookup_error.c
index e4f16a1d475d..5843ee45598a 100644
--- a/libselinux/tests/test_default_lookup_error.c
+++ b/libselinux/tests/test_default_lookup_error.c
@@ -16,6 +16,7 @@
 #define _GNU_SOURCE
 #undef NDEBUG
 #include <assert.h>
+#include <stdarg.h>
 #include <stddef.h>
 #include <linux/filter.h>
 #include <linux/seccomp.h>
@@ -45,6 +46,7 @@ static char fail_path[PATH_MAX];
 static int fail_errno;
 static bool fail_all;
 static unsigned int hits, errors;
+static char last_error[PATH_MAX + 128];
 
 int __wrap_faccessat(int dirfd, const char *path, int mode, int flags)
 {
@@ -59,9 +61,14 @@ int __wrap_faccessat(int dirfd, const char *path, int mode, int flags)
 static int __attribute__((format(printf, 2, 3)))
 log_callback(int type, const char *fmt, ...)
 {
-	(void)fmt;
-	if (type == SELINUX_ERROR)
+	va_list ap;
+
+	if (type == SELINUX_ERROR) {
 		errors++;
+		va_start(ap, fmt);
+		vsnprintf(last_error, sizeof(last_error), fmt, ap);
+		va_end(ap);
+	}
 	return 0;
 }
 
@@ -110,6 +117,8 @@ static void root_dir(const char *root, bool create)
 			 "%s/contexts/files/file_contexts%s", root,
 			 suffixes[i]);
 		assert(unlink(path) == 0 || errno == ENOENT);
+		strcat(path, ".bin");
+		assert(unlink(path) == 0 || errno == ENOENT);
 	}
 	snprintf(path, sizeof(path), "%s/contexts/files", root);
 	assert(rmdir(path) == 0);
@@ -194,8 +203,15 @@ static void run(size_t input, enum where where, enum lookup lookup, int error)
 		freecon(context);
 		selabel_close(h);
 	} else {
+		char message[sizeof(last_error)];
+
 		assert(h == NULL && errno == error);
 		assert(hits == 1 && errors == 1);
+		/* The file that the lookup failed for, be it the .bin. */
+		snprintf(message, sizeof(message),
+			 "%s:  cannot be looked up:  %s\n", fail_path,
+			 strerror(error));
+		assert(!strcmp(last_error, message));
 	}
 
 	root_dir(admin, false);
@@ -273,6 +289,48 @@ static void siblings(size_t input, bool bin_newer, enum lookup lookup,
 	assert(rmdir(tmp) == 0);
 }
 
+/*
+ * An input that the admin root only has as a .bin, which is a link to
+ * itself or may not be read, and that the vendor root does not have in the
+ * latter case: the message names the .bin, not the text file next to it
+ * that does not exist.
+ */
+static void blamed(size_t input, bool loop)
+{
+	char tmp[] = "/tmp/selinux-lookup-error-XXXXXX";
+	char admin[256], vendor[256], bin[PATH_MAX];
+	char message[sizeof(last_error)];
+	char suffix[32];
+
+	roots(tmp, admin, vendor, sizeof(admin));
+
+	if (input)
+		put(admin, "", text(0, "base"));
+	snprintf(suffix, sizeof(suffix), "%s.bin", suffixes[input]);
+	snprintf(bin, sizeof(bin), "%s/contexts/files/file_contexts%s", admin,
+		 suffix);
+	if (loop) {
+		put(vendor, suffixes[input], text(input, "vendor"));
+		assert(symlink(bin, bin) == 0);
+	} else {
+		/* Not a compiled file, but it cannot be read anyway. */
+		put(admin, suffix, text(input, "admin"));
+		assert(chmod(bin, 0) == 0);
+	}
+
+	errors = 0;
+	errno = 0;
+	assert(selabel_open(SELABEL_CTX_FILE, NULL, 0) == NULL);
+	assert(errno == (loop ? ELOOP : EACCES) && errors == 1);
+	snprintf(message, sizeof(message), "%s:  cannot be %s:  %s\n", bin,
+		 loop ? "looked up" : "loaded", strerror(errno));
+	assert(!strcmp(last_error, message));
+
+	root_dir(admin, false);
+	root_dir(vendor, false);
+	assert(rmdir(tmp) == 0);
+}
+
 /*
  * What the lookup itself returns if access checks are refused, for a file
  * and its compiled form that the admin root has, has not, or has without
@@ -447,6 +505,13 @@ int main(int argc, char **argv)
 				cases += 2;
 			}
 		}
+		blamed(input, true);
+		cases++;
+		/* A file without permissions can be read by root. */
+		if (geteuid()) {
+			blamed(input, false);
+			cases++;
+		}
 	}
 	cases += filtered(EPERM);
 	cases += filtered(EACCES);
diff --git a/libselinux/tests/test_optional_files.c b/libselinux/tests/test_optional_files.c
index 3ae24fa19705..a383319aa176 100644
--- a/libselinux/tests/test_optional_files.c
+++ b/libselinux/tests/test_optional_files.c
@@ -4,6 +4,7 @@
 #include <assert.h>
 #include <errno.h>
 #include <fcntl.h>
+#include <stdarg.h>
 #include <stdbool.h>
 #include <stdio.h>
 #include <stdio_ext.h>
@@ -34,7 +35,8 @@
 #define INVALID "system_u:object_r:invalid_t:s0"
 
 static int mmap_error;
-static unsigned int faults, warnings;
+static unsigned int faults, warnings, errors;
+static char last_error[512];
 static const char *compiler;
 
 void *__real_mmap(void *addr, size_t len, int prot, int flags, int fd,
@@ -193,9 +195,16 @@ static int validate(char **context)
 static int __attribute__((format(printf, 2, 3)))
 log_callback(int type, const char *fmt, ...)
 {
-	(void)fmt;
+	va_list ap;
+
 	if (type == SELINUX_WARNING)
 		warnings++;
+	if (type == SELINUX_ERROR) {
+		errors++;
+		va_start(ap, fmt);
+		vsnprintf(last_error, sizeof(last_error), fmt, ap);
+		va_end(ap);
+	}
 	return 0;
 }
 
@@ -234,6 +243,8 @@ enum problem {
 	MAP, /* no permission to map a .bin */
 	MAP_ERROR, /* a .bin that cannot be mapped for another reason */
 	MAP_OOM, /* ... because memory ran out */
+	BIN_MODE, /* no permission to open a .bin, without a text file */
+	BIN_LOOP, /* a .bin that is a link to itself, without a text file */
 	MALFORMED,
 	BAD_CONTEXT,
 	REREAD, /* a read error when the file is read for the digest */
@@ -262,7 +273,7 @@ static void run_case(const char *suffix, enum problem problem, bool explicit,
 	};
 	struct selabel_handle *handle;
 	char *context = NULL;
-	const char *text;
+	const char *text, *blamed = file;
 
 	assert(mkdtemp(dir));
 	assert(snprintf(fc, sizeof(fc), "%s/fc", dir) > 0);
@@ -279,7 +290,7 @@ static void run_case(const char *suffix, enum problem problem, bool explicit,
 		text = "/probe\t" LOCAL "\n/x\t" INVALID "\n";
 	else
 		text = "/probe\t" LOCAL "\n";
-	if (problem != MISSING)
+	if (problem != MISSING && problem != BIN_LOOP)
 		put(file, text);
 	if (problem == MODE)
 		assert(chmod(file, 0) == 0);
@@ -289,6 +300,16 @@ static void run_case(const char *suffix, enum problem problem, bool explicit,
 			     problem == MAP_ERROR ? ENODEV :
 						    ENOMEM;
 	}
+	if (problem == BIN_MODE) {
+		compile(file);
+		assert(chmod(bin, 0) == 0);
+	}
+	if (problem == BIN_LOOP)
+		assert(symlink(bin, bin) == 0);
+	/* The file that fails is the .bin, and the last one that is tried. */
+	if (problem == MAP || problem == MAP_ERROR || problem == MAP_OOM ||
+	    problem == BIN_MODE || problem == BIN_LOOP)
+		blamed = bin;
 	open_path = file;
 	if (problem == OPEN)
 		open_error = ENFILE;
@@ -313,7 +334,8 @@ static void run_case(const char *suffix, enum problem problem, bool explicit,
 		oom_size = strlen(text) + (subs ? 0 : strlen(base));
 	overflow = problem == REREAD_OVERFLOW;
 
-	faults = warnings = 0;
+	faults = warnings = errors = 0;
+	last_error[0] = '\0';
 	errno = 0;
 	handle = selabel_open(SELABEL_CTX_FILE, opts, 4);
 	assert((!mmap_error && !stat_error && !open_error && !digest) ||
@@ -323,11 +345,21 @@ static void run_case(const char *suffix, enum problem problem, bool explicit,
 	oom_size = 0;
 	overflow = false;
 	if (expected_errno) {
+		char message[sizeof(last_error)];
+
 		assert(!handle && errno == expected_errno);
+		/*
+		 * The last message names the file that is to blame and its
+		 * error: the .bin and not the text file, or the reverse.
+		 */
+		snprintf(message, sizeof(message),
+			 "%s:  cannot be loaded:  %s\n", blamed,
+			 strerror(expected_errno));
+		assert(errors > 0 && !strcmp(last_error, message));
 	} else {
 		assert(handle);
 		/* Nothing is said about a file that is left out. */
-		assert(warnings == 0);
+		assert(warnings == 0 && errors == 0);
 		assert(selabel_lookup_raw(handle, &context, "/probe",
 					  S_IFREG) == 0);
 		assert(!strcmp(context, problem == MISSING ? BASE : LOCAL));
@@ -379,6 +411,11 @@ int main(int argc, char **argv)
 			run_case(suffixes[i], MAP, false, v, EACCES);
 			run_case(suffixes[i], MAP_ERROR, false, v, ENODEV);
 			run_case(suffixes[i], MAP_OOM, false, v, ENOMEM);
+			/* A .bin that cannot be used, and no text file. */
+			run_case(suffixes[i], BIN_MODE, false, v, EACCES);
+			run_case(suffixes[i], BIN_MODE, true, v, EACCES);
+			run_case(suffixes[i], BIN_LOOP, false, v, ELOOP);
+			run_case(suffixes[i], BIN_LOOP, true, v, ELOOP);
 			run_case(suffixes[i], STAT, false, v, EIO);
 			run_case(suffixes[i], STAT_DENIED, false, v, EACCES);
 			run_case(suffixes[i], STAT_OOM, false, v, ENOMEM);
@@ -388,7 +425,7 @@ int main(int argc, char **argv)
 			run_case(suffixes[i], MODE, true, v, EACCES);
 			run_case(suffixes[i], OPEN, true, v, ENFILE);
 			run_case(suffixes[i], MAP, true, v, EACCES);
-			cases += 12;
+			cases += 16;
 		}
 	}
 	/* Only a handle that validates its entries looks at the contexts. */
-- 
2.56.1

