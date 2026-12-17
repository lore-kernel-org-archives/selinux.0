Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.219.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797522147;
	b=2sEyCE7N/QZh1W+57ndDzSW+Sg4CoAtjknZwSVOuWXQjB5k2nGwOB7lktfLAvU9WjjXT
	 hm7I1ShiVgLuL6Ipml1ypMznykk6jScDhSad+NdqDR60JM4FfOBEMhCTTnmSHIYxIwuq1
	 kigDCkntYwg1VR/mkN0Jv8yM/SOE46AzotTTispzLzG/aeK5lTDG0ehQStG8fmaE2fKJl
	 CYFhQm/CDudjIOtoWD9UFxvM0mHJ0VnH5Bj66PGlpND2NWQv4M8E8dsXcZtJk2Wd38eAR
	 3zy99Lf2wAolw8xloZ80FvwT5pckD50xpYU7VG8vp6N0EaNMFe1sAyKaCmEzQn//Ejg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797522147;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=U+cI8kUIxMMAZcWfaoPTgQz/EY/7OJ+LRFQpB0dvl6U=;
	b=rQQV0OCwOsj7xtk8VAs3hiZu6d8LraQn+iZLK1Lxca/CnRCapesqqDWyTnESJyF/L2EH
	 gEA9AgNjmg5KM09j87BiiWpI6VvEXSXEFmI4ujQlqoi6Xc9/al93zP4wn3dR34BCwajX1
	 VXXJ7FPjDJY9HEDwm+rTWBtlHSPLuT/VtdqAVsYJskty6KG/dx0Wtw852e6SzTyN0Roa5
	 Ew3/vV9lYkvv63e7Xkpx8X1hO9fLlrYC8e5GfHj0sb2EuSorq2hMS98sD05W6BWZg8QN9
	 1EaQIvzf8Bq8TnN/mn7dqs8a1CKULC0al2hkI0ZpDz1PghpKZ4a8MNMcrqbbc783daQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=kX3eSLN4;
	arc=none smtp.remote-ip=209.85.219.48
Received: from mail-qv1-f48.google.com (mail-qv1-f48.google.com [209.85.219.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C933E606A695
	for <selinux@vger.kernel.org>; Thu, 17 Dec 2026 15:42:26 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C933E606A695
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=kX3eSLN4
Received: by mail-qv1-f48.google.com with SMTP id 6a1803df08f44-9243f3dfa76so6339666d6.1
        for <selinux@vger.kernel.org>; Thu, 17 Dec 2026 07:42:26 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797522146; x=1798126946; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=U+cI8kUIxMMAZcWfaoPTgQz/EY/7OJ+LRFQpB0dvl6U=;
        b=kX3eSLN4y+4slLndzzP6ePRObUnDa83/7b2pXOFlYJG9AOTRfREGMuu3s7+a1tHqZ+
         lkxWfC8xMNfFyYp/DDeIdI4hvKnZg2Jhglw9l8IxU7cZdjXYvm7SK8jge8g7o1X1vq5Q
         Brw86Y8vCkpdqeHhPk/1lIpfrBODyYg5P+eXgE1Zj+h+1dIseNr8k2vkaA5ywCS9oOk7
         7hoiVPB3lAgfbOpRZkYJlXaF/5+re6ytj1RtA2YGYaNiiT+q5YMWRKruUrHAkUoH7ENv
         TkymlcqVyzm8GY1fc6KRvjtc0lkWYlza51oQR7+CFUVtZeh796VJme6bbKJoIaweqpu3
         dp8Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797522146; x=1798126946;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=U+cI8kUIxMMAZcWfaoPTgQz/EY/7OJ+LRFQpB0dvl6U=;
        b=g6UAsqn9OPF6gSQX0pePTb0vFQ570Kw6F4kYDH/KCPfpckhmOP1kYyLMpAqntjmv6I
         bCpLiH2Hs5cQLvoW6kyKloB+65Ixip2t0e9SETPtTvUIUGptqxM5JnIdA4KdE0aKqIMl
         8VraYMMeo3EDBIoaA+akjiqwYHA9+cBKO0Oqt/a//UqullmQWbHu9aHPN69yvdKCSlIU
         YwjEWKZRien65YyIzqmGId1jieEaZfYOLLC/17ro5/1tr17MulY0GquJOqjXbnk/lSbc
         8GDAOEUIo/kELpc0SJc1iKbksqcmr49UkxFxG5njYmFMeegCIhze5FxA3VXt1g8XWHgW
         h5pw==
X-Gm-Message-State: AB4q+uF7bd7VeMtyvMTO1yasN9WXPvsret3/qtql0LuqVC/vvVZDY0vM
	+/FftrNFJ/U+vB8R4NFnrZ1A5IZPWaXX+yLZg6xjdkHNdoS32COB32xsOKeH/3+Y
X-Gm-Gg: AZFdTZdyOaLNXGFW+T+aZxla5NhyLqHDlyuMgGFRcTweQDwMAg4WW6roxRMILfpS6hM
	44heQNfiL44iL+Hme7vM5TyCH8dWYAM3jpK/DZBXHHRoUajNVgbVq5wkxTmrUk8HUE9lW2pZKAU
	AbbgqDSQC9l9wNQgoor5ZUZ2sEaXwCTM3dW3+9OjApB90cdq8RB3SRRxc+AZoLpSngNTaZISIqX
	qgVoLr/BnPACsRS5F/4qwTY5kw7ML9nsdsfAPt/d5O0TcagNSuHeQlQ/KEn5tFSFBpBOTRRRbPP
	qWcWGtaVa4sJ+dEEWKMHufzqB94j2kcBNWkDpNBHuUfP/5H2S6SY+By53860yddL9XssV9xmosy
	YmCrQzd7cs6vw43uauqARxvK7hf6UxYftv+W8w9BLWFR3RmMGFYCbXNW0XKCRZzdOK+daHCCxhM
	KULvYdc3XzpOei0qNBNm3Ril8ov9crpnYOdJeyvvynmCWOFFr5qNrOxqz1RljVE9nPGdTS900T2
	bvEPVCqy/BmZ2OmzVQ/UrcHH8IVdDBKJ5ZYX2nirYG8IFzRtpfH+APJp1ag3z0/fBtAyVggYle5
	uM/az68T6+dxVvOCUX+XID5HsaLRnVBvhUlYH9MqY5AL1WpAf4v8zQ1TfG7R0vw/GcCCZSUOy9w
	uA4tlG9sgYgC4d7JwzmByiciXYTxcw7WCXP/f/sJrPC0QrNC02YZOqtwX1EULFByFcDFuEEgk9B
	ZAcTWbI9VaUrFKMp3FUS+FeACMx7hBTaBL+AYKw4W5uobL0yMngG0P5gsxYtcQBP3SgJCP
X-Received: by 2002:a05:6214:21e6:b0:923:e373:ce89 with SMTP id 6a1803df08f44-924533d901amr39294856d6.51.1797522145287;
        Thu, 17 Dec 2026 07:42:25 -0800 (PST)
Received: from fedora (ec2-52-70-167-183.compute-1.amazonaws.com. [52.70.167.183])
        by smtp.gmail.com with ESMTPSA id 6a1803df08f44-9243586fee6sm46795566d6.42.2026.12.17.07.42.24
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 07:42:24 -0800 (PST)
From: Stephen Smalley <stephen.smalley.work@gmail.com>
To: selinux@vger.kernel.org
Cc: plautrba@redhat.com,
	omosnacek@gmail.com,
	jason@perfinion.com,
	jwcart2@gmail.com,
	cathy.hu@suse.com,
	Stephen Smalley <stephen.smalley.work@gmail.com>
Subject: [PATCH v6 04/12] libselinux: ignore optional file_contexts files that cannot be read
Date: Thu, 17 Dec 2026 10:41:59 -0500
Message-ID: <20261217154207.1621860-4-stephen.smalley.work@gmail.com>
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

selabel_open() looks by itself for the .homedirs, .local, .subs and
.subs_dist files that belong to a file_contexts file. They are optional,
but only a file that does not exist is ignored: if one of them cannot be
opened, e.g. because the caller may not read it, selabel_open() fails,
and the caller is left without any label, although the file_contexts file
itself is fine.

Log a warning and go on without the file if it cannot be opened, read or
mapped. Keep failing if memory runs out, and if the file can be read but
has a malformed entry or, for a handle that validates its entries, an
invalid one: that is an error to be fixed in the file, and tools like
setfiles should not relabel without the entries after it. Any error of
the default file_contexts file or of a file given with SELABEL_OPT_PATH
is still fatal.

Memory can run out in the middle of reading a file as well. Tell that by
errno, not by ferror(): glibc 2.43 and later set the error indicator of
the stream also when getline() cannot allocate memory, so that a file
with a long line would be ignored.

With SELABEL_OPT_DIGEST, which the default handle of selinux_restorecon()
sets, each file is read a second time for the digest. Ignore an optional
file as well if that fails, or if it finds less than the file had before,
which is an end of file and not an error of the stream. Set errno in that
case, where nothing has failed that would set it. Running out of memory for
the digest, or an overflow of its size, is still fatal.

open_file() reports a file as missing if stat(2) fails with anything other
than EACCES, so that the file would be ignored without a warning, even if
memory ran out. Keep the error if there is no other file to use.

process_file() now returns whether the file is missing, unreadable or
bad, instead of leaving that to errno, which could be a stale ENOENT when
the content of the file was bad.

Add test_optional_files, adjust test_readable_fallback, which expected
the failure, and document the behavior in selabel_file(5).

Reference: ANT-2026-E9UWFB5J
Signed-off-by: Stephen Smalley <stephen.smalley.work@gmail.com>
---
 libselinux/man/man5/selabel_file.5        |   2 +
 libselinux/src/label_file.c               | 173 +++++++---
 libselinux/src/label_support.c            |   6 +-
 libselinux/tests/.gitignore               |   1 +
 libselinux/tests/Makefile                 |   6 +
 libselinux/tests/test_optional_files.c    | 368 ++++++++++++++++++++++
 libselinux/tests/test_readable_fallback.c |  20 +-
 7 files changed, 537 insertions(+), 39 deletions(-)
 create mode 100644 libselinux/tests/test_optional_files.c

diff --git a/libselinux/man/man5/selabel_file.5 b/libselinux/man/man5/selabel_file.5
index 976cb930092b..636a939b1b9b 100644
--- a/libselinux/man/man5/selabel_file.5
+++ b/libselinux/man/man5/selabel_file.5
@@ -107,6 +107,8 @@ The default file context series of files are:
 Where \fI{SELINUXTYPE}\fR is the entry from the selinux configuration file \fIconfig\fR (see \fBselinux_config\fR(5)).
 .sp
 Only the \fIfile_contexts\fR file is mandatory, the remainder are optional.
+An optional file that exists but cannot be opened or read is reported through the \fBSELINUX_CB_LOG\fR callback (see \fBselinux_set_callback\fR(3)) and ignored.
+An optional file that can be read but has a malformed or invalid entry still makes \fBselabel_open\fR(3) fail, as does any error with a file given with \fBSELABEL_OPT_PATH\fR.
 .sp
 The entries within the file contexts series of files are shown in the \fBFILE FORMAT\fR section.
 .
diff --git a/libselinux/src/label_file.c b/libselinux/src/label_file.c
index 76b925191090..c9c1882fdec6 100644
--- a/libselinux/src/label_file.c
+++ b/libselinux/src/label_file.c
@@ -212,6 +212,35 @@ static int nodups_spec_node(const struct selabel_handle *rec,
 	return rc;
 }
 
+/* Results of processing a file_contexts file, see process_file() */
+enum file_result {
+	/* The file could not be opened or read. */
+	FILE_UNREADABLE = -2,
+	/* The file is malformed or invalid, or memory ran out. */
+	FILE_ERROR = -1,
+	FILE_OK = 0,
+	FILE_MISSING = 1,
+};
+
+/*
+ * The result for a file that cannot be opened or read, from errno. It does not
+ * depend on ferror(3): glibc 2.43 and later set the error indicator as well if
+ * getline(3) runs out of memory.
+ */
+static int read_failure(void)
+{
+	return errno == ENOMEM ? FILE_ERROR : FILE_UNREADABLE;
+}
+
+/*
+ * The result if digest_add_specfile() fails, from errno. Unless memory ran out
+ * or the digest input is too large, the file could not be read again in full.
+ */
+static int digest_failure(void)
+{
+	return errno == EOVERFLOW ? FILE_ERROR : read_failure();
+}
+
 FUZZ_EXTERN int process_text_file(FILE *fp, const char *prefix,
 				  struct selabel_handle *rec, const char *path,
 				  uint8_t inputno)
@@ -913,7 +942,7 @@ FUZZ_EXTERN int load_mmap(FILE *fp, const size_t len,
 	struct saved_data *data = rec->data;
 	struct spec_node *root = NULL;
 	struct context_array ctx_array = {};
-	int rc;
+	int rc, status = FILE_ERROR;
 	char *addr = NULL, *str_buf = NULL;
 	struct mmap_area *mmap_area = NULL;
 	uint64_t data_u64, num_specs;
@@ -926,8 +955,10 @@ FUZZ_EXTERN int load_mmap(FILE *fp, const size_t len,
 		goto err;
 
 	addr = mmap(NULL, len, PROT_READ, MAP_PRIVATE, fileno(fp), 0);
-	if (addr == MAP_FAILED)
+	if (addr == MAP_FAILED) {
+		status = read_failure();
 		goto err;
+	}
 
 	rc = madvise(addr, len, MADV_WILLNEED);
 	if (rc == -1)
@@ -1121,7 +1152,7 @@ err:
 		munmap(addr, len);
 	if (errno == 0)
 		errno = EINVAL;
-	return -1;
+	return status;
 }
 
 struct file_details {
@@ -1198,7 +1229,7 @@ static FILE *open_file(const char *path, const char *suffix, char *save_path,
 	int rc;
 	char stack_path[len];
 	struct file_details *found = NULL;
-	bool unreadable = false;
+	int error = ENOENT;
 
 	/*
 	 * Rolling append of suffix. Try to open with path.suffix then the
@@ -1224,14 +1255,20 @@ static FILE *open_file(const char *path, const char *suffix, char *save_path,
 
 		rc = stat(path, &fdetails[i].sb);
 		if (rc) {
-			unreadable |= errno == EACCES;
+			/*
+			 * Remember why a file that may exist cannot be used,
+			 * above all that memory ran out.
+			 */
+			if (error == ENOENT || errno == ENOMEM)
+				error = errno;
 			continue;
 		}
 
 		/* Choose by mtime only among siblings this caller can read. */
 		if (faccessat(AT_FDCWD, path, R_OK, AT_EACCESS) < 0 &&
 		    errno == EACCES) {
-			unreadable = true;
+			if (error == ENOENT)
+				error = EACCES;
 			continue;
 		}
 
@@ -1262,7 +1299,7 @@ static FILE *open_file(const char *path, const char *suffix, char *save_path,
 	}
 
 	if (!found) {
-		errno = unreadable ? EACCES : ENOENT;
+		errno = error;
 		return NULL;
 	}
 
@@ -1346,6 +1383,11 @@ static int publish_staged(struct saved_data *data, struct saved_data *staged)
 	return rc;
 }
 
+/*
+ * Load path.suffix or its .bin. Returns a file_result, with errno set unless
+ * it is FILE_OK. An error in the content of either file takes precedence over
+ * the other one being missing or unreadable.
+ */
 static int process_file(const char *path, const char *suffix,
 			struct selabel_handle *rec, const char *prefix,
 			struct selabel_digest *digest, uint8_t inputno)
@@ -1356,33 +1398,41 @@ static int process_file(const char *path, const char *suffix,
 	FILE *fp = NULL;
 	char found_path[PATH_MAX];
 	struct saved_data *data = rec->data;
+	int result = FILE_OK, error = 0;
 
 	/*
 	 * On the first pass open the newest modified file. If it fails to
 	 * process, then the second pass shall open the oldest file. If both
-	 * passes fail, then it's a fatal error. Each pass loads into an empty
+	 * passes fail, then so does the file. Each pass loads into an empty
 	 * tree of its own, so that a file that fails to process leaves no
 	 * entries behind.
 	 */
 	for (i = 0; i < 2; i++) {
 		struct saved_data staged = {};
 
+		errno = 0;
 		fp = open_file(path, suffix, found_path, sizeof(found_path),
 			       &sb, i > 0);
-		if (fp == NULL)
-			return -1;
-
-		rc = fcontext_is_binary(fp);
-		if (rc < 0) {
-			fclose_errno_safe(fp);
-			return -1;
+		if (fp == NULL) {
+			if (errno == ENOENT)
+				rc = FILE_MISSING;
+			else
+				rc = read_failure();
+			goto failed;
 		}
 
 		staged.root = calloc(1, sizeof(*staged.root));
 		if (!staged.root) {
-			fclose_errno_safe(fp);
-			return -1;
+			rc = FILE_ERROR;
+			goto failed;
 		}
+
+		rc = fcontext_is_binary(fp);
+		if (rc < 0) {
+			rc = read_failure();
+			goto failed;
+		}
+
 		rec->data = &staged;
 
 		if (rc == 2) {
@@ -1391,6 +1441,7 @@ static int process_file(const char *path, const char *suffix,
 				"%s:  Old compiled fcontext format, skipping\n",
 				found_path);
 			errno = EINVAL;
+			rc = FILE_ERROR;
 		} else if (rc == 1) {
 			rc = load_mmap(fp, sb.st_size, rec, found_path,
 				       inputno);
@@ -1401,18 +1452,34 @@ static int process_file(const char *path, const char *suffix,
 
 		rec->data = data;
 
-		if (!rc)
-			rc = digest_add_specfile(digest, fp, NULL, sb.st_size,
-						 found_path);
-
-		fclose_errno_safe(fp);
+		if (rc) {
+			if (ferror(fp))
+				rc = read_failure();
+			goto failed;
+		}
 
-		if (!rc)
-			return publish_staged(data, &staged);
+		/* This reads the file again if a digest is wanted. */
+		rc = digest_add_specfile(digest, fp, NULL, sb.st_size,
+					 found_path);
+		if (!rc) {
+			fclose_errno_safe(fp);
+			return publish_staged(data, &staged) ? FILE_ERROR :
+							       FILE_OK;
+		}
 
+		rc = digest_failure();
+failed:
+		if (result == FILE_OK || rc == FILE_ERROR) {
+			result = rc;
+			error = errno;
+		}
+		if (fp)
+			fclose_errno_safe(fp);
 		discard_staged(&staged);
 	}
-	return -1;
+
+	errno = error ? error : EINVAL;
+	return result;
 }
 
 static void selabel_subs_fini(struct selabel_sub *subs, uint32_t num)
@@ -1515,8 +1582,17 @@ static int selabel_subs_init(const char *path, struct selabel_digest *digest,
 
 	cfg = fopen(path, "re");
 	if (!cfg) {
-		/* If the file does not exist, it is not fatal */
-		return (errno == ENOENT) ? 0 : -1;
+		/*
+		 * The file is optional: it is not fatal if it does not exist
+		 * or cannot be opened.
+		 */
+		if (errno == ENOMEM)
+			return -1;
+		if (errno != ENOENT)
+			selinux_log(SELINUX_WARNING,
+				    "%s:  cannot be read, ignoring it:  %m\n",
+				    path);
+		return 0;
 	}
 
 	while (fgets_unlocked(buf, sizeof(buf), cfg)) {
@@ -1611,12 +1687,19 @@ static int selabel_subs_init(const char *path, struct selabel_digest *digest,
 		dst_cpy = NULL;
 	}
 
-	rc = fstat(fileno(cfg), &sb);
-	if (rc < 0)
-		goto err;
+	/* Do not use a part of the substitutions. */
+	if (ferror(cfg))
+		goto unreadable;
 
-	if (digest_add_specfile(digest, cfg, NULL, sb.st_size, path) < 0)
-		goto err;
+	if (fstat(fileno(cfg), &sb) < 0)
+		goto unreadable;
+
+	/* This reads the file again if a digest is wanted. */
+	if (digest_add_specfile(digest, cfg, NULL, sb.st_size, path) < 0) {
+		if (digest_failure() == FILE_ERROR)
+			goto err;
+		goto unreadable;
+	}
 
 	/* LIFO order for backward compatibility */
 	for (uint32_t i = 0; i < tmp_num / 2; i++) {
@@ -1635,7 +1718,16 @@ static int selabel_subs_init(const char *path, struct selabel_digest *digest,
 
 	return 0;
 
+unreadable:
+	if (read_failure() == FILE_UNREADABLE) {
+		selinux_log(SELINUX_WARNING,
+			    "%s:  cannot be read, ignoring it:  %m\n", path);
+		rc = 0;
+		goto out;
+	}
 err:
+	rc = -1;
+out:
 	free(dst_cpy);
 	free(src_cpy);
 	for (uint32_t i = 0; i < tmp_num; i++) {
@@ -1644,7 +1736,7 @@ err:
 	}
 	free(tmp);
 	fclose_errno_safe(cfg);
-	return -1;
+	return rc;
 }
 #endif
 
@@ -1924,8 +2016,10 @@ static int init(struct selabel_handle *rec, const struct selinux_opt *opts,
 	for (i = 0; i < num_required_paths; i++) {
 		status = process_file(rec->spec_files[i], NULL, rec, prefix,
 				      rec->digest, i);
-		if (status)
+		if (status) {
+			status = -1;
 			goto finish;
+		}
 	}
 
 	/*
@@ -1943,10 +2037,15 @@ static int init(struct selabel_handle *rec, const struct selinux_opt *opts,
 	 * Process each optional input file.
 	 */
 	for (i = 0; i < num_optional_paths; i++) {
-		status = process_file(rec->spec_files[num_required_paths + i],
-				      NULL, rec, prefix, rec->digest,
+		const char *path = rec->spec_files[num_required_paths + i];
+
+		status = process_file(path, NULL, rec, prefix, rec->digest,
 				      num_required_paths + i);
-		if (status && errno != ENOENT)
+		if (status == FILE_UNREADABLE)
+			COMPAT_LOG(SELINUX_WARNING,
+				   "%s:  cannot be read, ignoring it:  %m\n",
+				   path);
+		else if (status == FILE_ERROR)
 			goto finish;
 	}
 
diff --git a/libselinux/src/label_support.c b/libselinux/src/label_support.c
index c712afcc72c9..050a96aec7d6 100644
--- a/libselinux/src/label_support.c
+++ b/libselinux/src/label_support.c
@@ -306,8 +306,12 @@ int digest_add_specfile(struct selabel_digest *digest, FILE *fp,
 			goto err;
 
 		if (fread(digest->hashbuf + digest->hashbuf_size, 1, buf_len,
-			  fp) != buf_len)
+			  fp) != buf_len) {
+			/* The file was truncated after buf_len was taken. */
+			if (!ferror(fp))
+				errno = EIO;
 			goto err;
+		}
 
 	} else if (from_addr)
 		memcpy(digest->hashbuf + digest->hashbuf_size, from_addr,
diff --git a/libselinux/tests/.gitignore b/libselinux/tests/.gitignore
index d76bb30a901c..1cecf66df764 100644
--- a/libselinux/tests/.gitignore
+++ b/libselinux/tests/.gitignore
@@ -23,6 +23,7 @@ test-restorecon-digest
 /test-precompiled-regex-anchoring
 /test-context-level
 /test-label-fallback
+/test-optional-files
 /test-avc-stale-locks
 /test-check-access-unknown
 /test-class-lookup-failure
diff --git a/libselinux/tests/Makefile b/libselinux/tests/Makefile
index 5a0ca10a0674..764b96065451 100644
--- a/libselinux/tests/Makefile
+++ b/libselinux/tests/Makefile
@@ -35,6 +35,7 @@ test: test-restorecon-digest test-restorecon-errors test-restorecon-errno test-r
 	./test-label-init-oom
 	./test-label-merge ../utils/sefcontext_compile
 	./test-label-fallback ../utils/sefcontext_compile
+	LD_LIBRARY_PATH=../src ./test-optional-files ../utils/sefcontext_compile
 	./test-substitution-hash
 	./test-substitution-restorecon
 	LD_LIBRARY_PATH=../src ./test-readable-fallback ../utils/sefcontext_compile
@@ -64,6 +65,7 @@ clean:
 	rm -f test-context-level
 	rm -f test-restorecon-digest test-restorecon-errors test-restorecon-errno test-restorecon-exclude test-restorecon-xdev test-label-init-oom test-label-merge test-substitution-hash test-substitution-restorecon test-readable-fallback test-digest-inputs
 	rm -f test-label-fallback
+	rm -f test-optional-files
 	rm -f test-load-policy-version
 	rm -f test-auxiliary-duplicates
 	rm -f test-android-specfiles android-label.o android-backend.o
@@ -96,6 +98,10 @@ test: test-label-fallback
 test-label-fallback: test_label_fallback.c ../src/libselinux.a
 	$(CC) $(CPPFLAGS) $(CFLAGS) $(LDFLAGS) -o $@ $^ $(PCRE_LDLIBS) -ldl -pthread
 
+test: test-optional-files
+test-optional-files: test_optional_files.c ../src/libselinux.a
+	$(CC) $(CPPFLAGS) $(CFLAGS) $(LDFLAGS) -o $@ $^ -Wl,--wrap=mmap,--wrap=mmap64,--wrap=fread,--wrap=__fread_chk,--wrap=realloc,--wrap=digest_add_specfile,--wrap=stat,--wrap=stat64,--wrap=__stat64_time64 $(PCRE_LDLIBS) -ldl -pthread
+
 test-substitution-hash: test_substitution_hash.c ../src/libselinux.a
 	$(CC) $(CPPFLAGS) $(CFLAGS) $(LDFLAGS) -o $@ $^ $(PCRE_LDLIBS) -pthread
 test-substitution-restorecon: test_substitution_restorecon.c ../src/libselinux.a
diff --git a/libselinux/tests/test_optional_files.c b/libselinux/tests/test_optional_files.c
new file mode 100644
index 000000000000..3ffd5e641c34
--- /dev/null
+++ b/libselinux/tests/test_optional_files.c
@@ -0,0 +1,368 @@
+/* SPDX-License-Identifier: CC0-1.0 */
+#define _GNU_SOURCE
+#undef NDEBUG
+#include <assert.h>
+#include <errno.h>
+#include <fcntl.h>
+#include <stdbool.h>
+#include <stdio.h>
+#include <stdio_ext.h>
+#include <stdlib.h>
+#include <string.h>
+#include <sys/mman.h>
+#include <sys/stat.h>
+#include <sys/wait.h>
+#include <unistd.h>
+#include <selinux/label.h>
+#include <selinux/selinux.h>
+
+/*
+ * The .homedirs, .local, .subs and .subs_dist files that selabel_open()
+ * looks for by itself are optional: one that cannot be opened or read is
+ * reported and ignored.  A malformed or invalid entry in one of them is an
+ * error, and so is any failure of a file given with SELABEL_OPT_PATH.
+ *
+ * With SELABEL_OPT_DIGEST, which the default handle of selinux_restorecon()
+ * sets, each file is read a second time, which can fail after it was parsed.
+ */
+
+#define BASE "system_u:object_r:base_t:s0"
+#define LOCAL "system_u:object_r:local_t:s0"
+#define INVALID "system_u:object_r:invalid_t:s0"
+
+static int mmap_error;
+static unsigned int faults, warnings;
+static const char *compiler;
+
+void *__real_mmap(void *addr, size_t len, int prot, int flags, int fd,
+		  off_t offset);
+void *__wrap_mmap(void *addr, size_t len, int prot, int flags, int fd,
+		  off_t offset);
+void *__wrap_mmap64(void *addr, size_t len, int prot, int flags, int fd,
+		    off_t offset);
+
+void *__wrap_mmap(void *addr, size_t len, int prot, int flags, int fd,
+		  off_t offset)
+{
+	if (mmap_error) {
+		faults++;
+		errno = mmap_error;
+		return MAP_FAILED;
+	}
+	return __real_mmap(addr, len, prot, flags, fd, offset);
+}
+
+void *__wrap_mmap64(void *addr, size_t len, int prot, int flags, int fd,
+		    off_t offset)
+{
+	return __wrap_mmap(addr, len, prot, flags, fd, offset);
+}
+
+static enum { REREAD_OK, REREAD_FAILS, REREAD_SHORT } reread;
+static const char *reread_path;
+static size_t oom_size;
+static bool overflow;
+
+size_t __real_fread(void *ptr, size_t size, size_t n, FILE *fp);
+size_t __wrap_fread(void *ptr, size_t size, size_t n, FILE *fp);
+size_t __wrap___fread_chk(void *ptr, size_t len, size_t size, size_t n,
+			  FILE *fp);
+void *__real_realloc(void *ptr, size_t size);
+void *__wrap_realloc(void *ptr, size_t size);
+
+/* Only digest_add_specfile() reads items of one byte. */
+size_t __wrap_fread(void *ptr, size_t size, size_t n, FILE *fp)
+{
+	struct stat file, stream;
+	int fd;
+
+	if (reread != REREAD_OK && size == 1 && stat(reread_path, &file) == 0 &&
+	    fstat(fileno(fp), &stream) == 0 && file.st_dev == stream.st_dev &&
+	    file.st_ino == stream.st_ino) {
+		faults++;
+		__fpurge(fp);
+		if (reread == REREAD_SHORT) {
+			/* End of file is not an error, and sets no errno. */
+			assert(fseek(fp, 0, SEEK_END) == 0);
+			errno = 0;
+		} else {
+			fd = open("/", O_RDONLY | O_DIRECTORY | O_CLOEXEC);
+			assert(fd >= 0 && dup2(fd, fileno(fp)) >= 0);
+			assert(close(fd) == 0);
+		}
+	}
+	return __real_fread(ptr, size, n, fp);
+}
+
+size_t __wrap___fread_chk(void *ptr, size_t len, size_t size, size_t n,
+			  FILE *fp)
+{
+	(void)len;
+	return __wrap_fread(ptr, size, n, fp);
+}
+
+struct selabel_digest;
+int __real_digest_add_specfile(struct selabel_digest *digest, FILE *fp,
+			       const char *from_addr, size_t buf_len,
+			       const char *path);
+int __wrap_digest_add_specfile(struct selabel_digest *digest, FILE *fp,
+			       const char *from_addr, size_t buf_len,
+			       const char *path);
+
+int __wrap_digest_add_specfile(struct selabel_digest *digest, FILE *fp,
+			       const char *from_addr, size_t buf_len,
+			       const char *path)
+{
+	if (overflow && !strcmp(path, reread_path)) {
+		faults++;
+		errno = EOVERFLOW;
+		return -1;
+	}
+	return __real_digest_add_specfile(digest, fp, from_addr, buf_len, path);
+}
+
+void *__wrap_realloc(void *ptr, size_t size)
+{
+	if (oom_size && size == oom_size) {
+		faults++;
+		errno = ENOMEM;
+		return NULL;
+	}
+	return __real_realloc(ptr, size);
+}
+
+static const char *stat_path;
+static int stat_error;
+
+/* stat(2) may be redirected, depending on the size of off_t and time_t. */
+#define WRAP_STAT(name)                                       \
+	int __real_##name(const char *path, struct stat *sb); \
+	int __wrap_##name(const char *path, struct stat *sb); \
+	int __wrap_##name(const char *path, struct stat *sb)  \
+	{                                                     \
+		if (stat_error && !strcmp(path, stat_path)) { \
+			faults++;                             \
+			errno = stat_error;                   \
+			return -1;                            \
+		}                                             \
+		return __real_##name(path, sb);               \
+	}
+WRAP_STAT(stat)
+#ifdef __GLIBC__
+WRAP_STAT(stat64)
+#if defined(__USE_TIME64_REDIRECTS) ||                        \
+	(defined(__USE_TIME_BITS64) && defined(__TIMESIZE) && \
+	 __TIMESIZE == 32)
+WRAP_STAT(__stat64_time64)
+#endif
+#endif
+
+static int validate(char **context)
+{
+	if (strcmp(*context, INVALID) != 0)
+		return 0;
+	errno = EINVAL;
+	return -1;
+}
+
+static int __attribute__((format(printf, 2, 3)))
+log_callback(int type, const char *fmt, ...)
+{
+	(void)fmt;
+	if (type == SELINUX_WARNING)
+		warnings++;
+	return 0;
+}
+
+static void put(const char *path, const char *text)
+{
+	FILE *fp = fopen(path, "we");
+
+	assert(fp && fputs(text, fp) >= 0 && fclose(fp) == 0);
+}
+
+/* Replace path by path.bin. */
+static void compile(const char *path)
+{
+	pid_t pid = fork();
+	int status;
+
+	assert(pid >= 0);
+	if (!pid) {
+		execl(compiler, compiler, path, (char *)NULL);
+		_exit(127);
+	}
+	assert(waitpid(pid, &status, 0) == pid);
+	assert(WIFEXITED(status) && WEXITSTATUS(status) == 0);
+	assert(unlink(path) == 0);
+}
+
+enum problem {
+	NONE,
+	MODE, /* no permission to open the file */
+	STAT, /* the file cannot be looked up */
+	STAT_OOM, /* ... because memory ran out */
+	STAT_BIN, /* ... but there is a .bin */
+	MAP, /* a .bin that cannot be mapped */
+	MAP_OOM, /* ... because memory ran out */
+	MALFORMED,
+	BAD_CONTEXT,
+	REREAD, /* a read error when the file is read for the digest */
+	REREAD_TRUNCATED, /* ... or it has become shorter */
+	REREAD_OOM, /* ... or there is no memory for that */
+	REREAD_OVERFLOW, /* ... or there is too much to digest */
+};
+
+/*
+ * Open fc, with a problem in the file fc.suffix. That file is given with
+ * SELABEL_OPT_PATH as well if explicit.
+ */
+static void run_case(const char *suffix, enum problem problem, bool explicit,
+		     bool validating, int expected_errno)
+{
+	char dir[] = "/tmp/optional-files-XXXXXX";
+	char fc[64], file[96], bin[112];
+	const char *const base = "/probe\t" BASE "\n/other\t" LOCAL "\n";
+	const bool subs = !strncmp(suffix, "subs", 4);
+	const bool digest = problem >= REREAD;
+	bool ignored = problem == MODE || problem == STAT || problem == MAP ||
+		       problem == REREAD || problem == REREAD_TRUNCATED;
+	unsigned char *digest_value;
+	size_t digest_len, files;
+	char **names;
+	struct selinux_opt opts[] = {
+		{ SELABEL_OPT_PATH, fc },
+		{ SELABEL_OPT_PATH, explicit ? file : NULL },
+		{ SELABEL_OPT_VALIDATE, validating ? "1" : NULL },
+		{ SELABEL_OPT_DIGEST, digest ? "1" : NULL },
+	};
+	struct selabel_handle *handle;
+	char *context = NULL;
+	const char *text;
+
+	assert(mkdtemp(dir));
+	assert(snprintf(fc, sizeof(fc), "%s/fc", dir) > 0);
+	assert(snprintf(file, sizeof(file), "%s.%s", fc, suffix) > 0);
+	assert(snprintf(bin, sizeof(bin), "%s.bin", file) > 0);
+	put(fc, base);
+
+	if (subs)
+		text = problem == MALFORMED ? "/probe /other\n/a*b /c\n" :
+					      "/probe /other\n";
+	else if (problem == MALFORMED)
+		text = "/probe\t" LOCAL "\n/malformed\n";
+	else if (problem == BAD_CONTEXT)
+		text = "/probe\t" LOCAL "\n/x\t" INVALID "\n";
+	else
+		text = "/probe\t" LOCAL "\n";
+	put(file, text);
+	if (problem == MODE)
+		assert(chmod(file, 0) == 0);
+	if (problem == MAP || problem == MAP_OOM) {
+		compile(file);
+		mmap_error = problem == MAP ? EACCES : ENOMEM;
+	}
+
+	if (problem == STAT_BIN)
+		compile(file);
+	stat_path = file;
+	if (problem == STAT || problem == STAT_BIN)
+		stat_error = EIO;
+	if (problem == STAT_OOM)
+		stat_error = ENOMEM;
+
+	reread_path = file;
+	if (problem == REREAD)
+		reread = REREAD_FAILS;
+	if (problem == REREAD_TRUNCATED)
+		reread = REREAD_SHORT;
+	/* The substitutions are added to the digest first, the others last. */
+	if (problem == REREAD_OOM)
+		oom_size = strlen(text) + (subs ? 0 : strlen(base));
+	overflow = problem == REREAD_OVERFLOW;
+
+	faults = warnings = 0;
+	errno = 0;
+	handle = selabel_open(SELABEL_CTX_FILE, opts, 4);
+	assert((!mmap_error && !stat_error && !digest) || faults > 0);
+	mmap_error = stat_error = 0;
+	reread = REREAD_OK;
+	oom_size = 0;
+	overflow = false;
+	if (expected_errno) {
+		assert(!handle && errno == expected_errno);
+	} else {
+		assert(handle);
+		assert(warnings == (ignored ? 1 : 0));
+		assert(selabel_lookup_raw(handle, &context, "/probe",
+					  S_IFREG) == 0);
+		assert(!strcmp(context, ignored ? BASE : LOCAL));
+		freecon(context);
+		/* A file that is ignored is not in the digest either. */
+		if (digest) {
+			assert(selabel_digest(handle, &digest_value,
+					      &digest_len, &names,
+					      &files) == 0);
+			assert(files == 1 && !strcmp(names[0], fc));
+		}
+		selabel_close(handle);
+	}
+
+	assert(unlink(file) == 0 || errno == ENOENT);
+	assert(unlink(bin) == 0 || errno == ENOENT);
+	assert(unlink(fc) == 0 && rmdir(dir) == 0);
+}
+
+int main(int argc, char **argv)
+{
+	static const char *const suffixes[] = { "homedirs", "local", "subs",
+						"subs_dist" };
+	unsigned int cases = 0;
+
+	assert(argc == 2);
+	compiler = argv[1];
+	/* The permission cases need a caller that permissions apply to. */
+	if (geteuid() == 0)
+		assert(setuid(65534) == 0);
+	selinux_set_callback(SELINUX_CB_LOG, (union selinux_callback){
+						     .func_log = log_callback,
+					     });
+	selinux_set_callback(SELINUX_CB_VALIDATE,
+			     (union selinux_callback){
+				     .func_validate = validate,
+			     });
+
+	for (unsigned int v = 0; v < 2; v++) {
+		for (unsigned int i = 0; i < 4; i++) {
+			run_case(suffixes[i], NONE, false, v, 0);
+			run_case(suffixes[i], MODE, false, v, 0);
+			run_case(suffixes[i], MALFORMED, false, v, EINVAL);
+			run_case(suffixes[i], REREAD, false, v, 0);
+			run_case(suffixes[i], REREAD_OOM, false, v, ENOMEM);
+			run_case(suffixes[i], REREAD_TRUNCATED, false, v, 0);
+			run_case(suffixes[i], REREAD_OVERFLOW, false, v,
+				 EOVERFLOW);
+			cases += 7;
+			/* There is no .bin for the substitutions. */
+			if (i >= 2)
+				continue;
+			run_case(suffixes[i], MAP, false, v, 0);
+			run_case(suffixes[i], MAP_OOM, false, v, ENOMEM);
+			run_case(suffixes[i], STAT, false, v, 0);
+			run_case(suffixes[i], STAT_OOM, false, v, ENOMEM);
+			run_case(suffixes[i], STAT_BIN, false, v, 0);
+			run_case(suffixes[i], STAT, true, v, EIO);
+			run_case(suffixes[i], MODE, true, v, EACCES);
+			run_case(suffixes[i], MAP, true, v, EACCES);
+			cases += 8;
+		}
+	}
+	/* Only a handle that validates its entries looks at the contexts. */
+	run_case("homedirs", BAD_CONTEXT, false, true, EINVAL);
+	run_case("local", BAD_CONTEXT, false, true, EINVAL);
+	run_case("local", BAD_CONTEXT, false, false, 0);
+	cases += 3;
+
+	printf("Optional label files: %u cases passed.\n", cases);
+	return 0;
+}
diff --git a/libselinux/tests/test_readable_fallback.c b/libselinux/tests/test_readable_fallback.c
index 753806fb21e1..4a0e2c21fd86 100644
--- a/libselinux/tests/test_readable_fallback.c
+++ b/libselinux/tests/test_readable_fallback.c
@@ -11,6 +11,16 @@
 static const char *suffixes[] = { "",	   ".local",	 ".homedirs",
 				  ".subs", ".subs_dist", ".bin" };
 static const char *compiler;
+static unsigned int warnings;
+
+static int __attribute__((format(printf, 2, 3)))
+log_callback(int type, const char *fmt, ...)
+{
+	(void)fmt;
+	if (type == SELINUX_WARNING)
+		warnings++;
+	return 0;
+}
 
 static void put(const char *path, const char *text, bool readable)
 {
@@ -109,8 +119,13 @@ static void run(unsigned input, unsigned mode)
 		assert(utimensat(AT_FDCWD, path, times, 0) == 0);
 	}
 	errno = 0;
+	warnings = 0;
 	struct selabel_handle *h = selabel_open(SELABEL_CTX_FILE, NULL, 0);
-	if (mode == 3 || mode == 4) {
+	bool denied = mode == 3 || mode == 4;
+	bool optional = input != 0 && input != 5;
+	/* An optional file that cannot be read is reported and ignored. */
+	assert(warnings == (denied && optional ? 1 : 0));
+	if (denied && !optional) {
 		assert(h == NULL && errno == EACCES);
 	} else {
 		char *context = NULL;
@@ -134,6 +149,9 @@ int main(int argc, char **argv)
 	if (geteuid() == 0)
 		assert(setuid(65534) == 0);
 	(void)selinux_policy_root();
+	selinux_set_callback(SELINUX_CB_LOG, (union selinux_callback){
+						     .func_log = log_callback,
+					     });
 	unsigned cases = 0;
 	for (unsigned input = 0; input < 6; input++) {
 		for (unsigned mode = 0; mode < (input == 5 ? 7U : 5U); mode++) {
-- 
2.56.1

