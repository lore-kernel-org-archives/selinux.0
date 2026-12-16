Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.160.176
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797452779;
	b=T0aPdYdFYjcvplpJz/x5UdOxZJB204Mw/6YSNMho6AMEjhOsVv1GW11pBJwxqQJvuLCd
	 xK3kHB46mL9uJmv13ezJ2z/LjfkOg3eJYo6+w6ZvXp8+qDXGHX7kOy/oavWUyqEmAI+GR
	 ZP9gTqiWiq2AQ4coAJ9i81EF7pKMo2PIu1WGislRlfX0uABq6vzS3urrzhdZTepq+rx+f
	 ZdJfAKjAmpKuE+4TBNjgEGSSeyqB0JjIlY3HVHXvjQSnzQAlPS6Rqj/b9Ua5c9hLgdwsZ
	 AW4Tx3lo+veU8iMto4KGE8NBkE+UeXKlEZl1151wAjfN2ust+xm5VKmnl+tmWFpdpjA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797452779;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=9UozJFLTZkoVxnSgRXTCPdgfPp6B714YC1fPOtdP6pM=;
	b=G77SiCBYbpnZRgaoVP48V8Yg4phwyWYoyll8AI4t3TRG7mPJfPpgOzp5S+C7r1XEUYz6
	 KujYZvLHQ60OvCLMH4555yNPQrmkkBqnIUMQ5QsUjHLftPRaatV/a8fPP7r8ugM48r6L1
	 d5czJcvsmfVzvLKmEJ62Oz/BbrO7d6ebgQI9VCgydd/rrIw1pjO699Oz0Ol/pqc4dR7aW
	 phm4WHycbc+53e91ZK4NJhfzBOqz6rYu3cKSwYlY8rH4KHPDn6Cw8KKK7cfX6HBHMPpBv
	 d77EUx7xYHGIvUkIMCUTEQB6gzEWUT2jz51VbvmlOSo+Y7XuuCMxWaAgGdYZKjdtRrQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=zF6rUGLp;
	arc=none smtp.remote-ip=209.85.160.176
Received: from mail-qt1-f176.google.com (mail-qt1-f176.google.com [209.85.160.176])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 92CCE606A68D
	for <selinux@vger.kernel.org>; Wed, 16 Dec 2026 20:26:15 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 92CCE606A68D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=zF6rUGLp
Received: by mail-qt1-f176.google.com with SMTP id d75a77b69052e-55f5dd35dd8so618121cf.2
        for <selinux@vger.kernel.org>; Wed, 16 Dec 2026 12:26:15 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797452774; x=1798057574; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=9UozJFLTZkoVxnSgRXTCPdgfPp6B714YC1fPOtdP6pM=;
        b=zF6rUGLp32029BbKkLjkJBgTNJ4JZYtLIyNvovbhWfpaZwTI+qhrS1F8J+QQtu4y+8
         Qe68xDn7s6voQr1FVPggCSdoI6O7so89s0dqamqQTGPUZxhEfFwAQ2lthFThS60kpT9N
         D2ml/uZ3DSEysDqsNUv26+F6iiXZvKgnUfJE5WNSlmKrLOl28eBVxCwUcVYZizWd2zlm
         qdAm9l6DtB6Sf85ZFAcwC+oPhCqjXhVQg2Wb3dYLD2OZDSqEQx8kCA0e/ub4ghvQLdGF
         cqBEojJCdIit/R+eVuJGpLveIJdOZumFt0K459TtqxWW3fLjw9D0/rOf4GJiVMXAOGDy
         KYHA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797452774; x=1798057574;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=9UozJFLTZkoVxnSgRXTCPdgfPp6B714YC1fPOtdP6pM=;
        b=m+tTu0HF2Fr6KedUanA05ZfJh0+4+fJFaSq+8XVLg5kbZ5pZutAfsyikuGoTsvap+W
         whuFHix8JKRX/i9WOCvZCMkFb9SnWvc4nAbKKTV8Ba5aur5DTcsLrfpYdWG9VFD46UC8
         VeQA+vJRP3v7K+yiu6iX2E96vHyI+y+fzzZvSYkJxPQW1o5K63Z+wccjfteVXn4bbHCD
         VCAKVlB17a9cHQpuxxnXJH3DjJO2FvtBjM4S4eHZAmGnduyimnkLyRsyVBXmRra2qb3k
         E3Zta6+0b2BZuFA49ES8a4PMlcOcg3fW4CxEcSAhZt3zz4SFqemgs09uDjg3xK4hb3xl
         FCRw==
X-Gm-Message-State: AB4q+uFQSRE/wiHqacv6TS0zG1/ObRdyGB8n7ddT8v1UGXE6JJ8G3Dzu
	JyA5/ZUI/0x1USP9P8wq2Od1FIoZMoayGQ/SLipBR0VkLJEhCNAqB0Js2XATWclC
X-Gm-Gg: AZFdTZfzCl58RXFcAiyLRzB/OY3Av8pY5aV+GFc2Z6+gpKvfWu6oCPfN5HR35UPmy4b
	oSFxBRZxFQ3wvjcefQc0hO8zgwXjFM5a3p3dh1HHVUPU0PLf7BRa8+RwQLuvE4Q9vIELXdrHrE8
	MJs5gA8KJMbLgkrnGp4kottUKzYQcTFFO7rGuH31ZJ+/AhzxSNG/mV1t1B2L4Ufoz7iKXC5qTw9
	H1BX127ZJ2CeFju51zRqoaUEpAHynA1GxF6HqA7BKJ+Tg4D8QLr9giHDtVhLF64VqRuGAoxEZrg
	z3a//vjzB5h6I6B4PFwjHe/3X23b2cgGp8Gynh3TI9uwZebmsShJQvpFfKtkj3g6zGWrt+j9EDu
	BpBB369+S687x4Ir+Y1Atz/RttKKCRb9M9SVdEO0cy6JxATw2z5Faoz2OWnNGrFEpPTdTAZBDxG
	+B0B03uCabG40At6eAU0dkTWnEqIp12pmx3M2LVX1hv2oM52j9pO295HREIUfmw2v4vD96HbBMR
	9EcI4zplhF9Buixb39f4swF1zpM6j7mxIq4o1oKgrW6HRS5hb9DiR0Z4fWWWOGQKIZqziQ7QGtj
	o6yh/vP/msHH6EdoVb7h/DXUfDdPsr6dgifWO48UFl2BZh3s+TmYyzIdS0I9611fZWEiyZkh2j1
	+M/Z0EJT47e7T/jxka45CrByWFGS+48nCD79Z6n9fo3CTthxZS7baEcDKvSveUMlglRdhSdrbC1
	kUve8M/T0uHTkpCRANH69GmBaDpgYZbOTvia2q+YwqyhXIwL4X9IU+v4sw8SOnyegU7rk5Zo9lK
	GBtgQG7FVp3hIucvg==
X-Received: by 2002:ac8:478c:0:b0:537:f05d:abef with SMTP id d75a77b69052e-5603dd3aac5mr55210431cf.54.1797452774371;
        Wed, 16 Dec 2026 12:26:14 -0800 (PST)
Received: from fedora (ec2-52-70-167-183.compute-1.amazonaws.com. [52.70.167.183])
        by smtp.gmail.com with ESMTPSA id d75a77b69052e-5603e0b1e4dsm26717041cf.19.2026.12.16.12.26.13
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 12:26:14 -0800 (PST)
From: Stephen Smalley <stephen.smalley.work@gmail.com>
To: selinux@vger.kernel.org
Cc: plautrba@redhat.com,
	omosnacek@gmail.com,
	jason@perfinion.com,
	jwcart2@gmail.com,
	cathy.hu@suse.com,
	Stephen Smalley <stephen.smalley.work@gmail.com>
Subject: [PATCH v5 03/11] libselinux: ignore optional file_contexts files that cannot be read
Date: Wed, 16 Dec 2026 15:25:46 -0500
Message-ID: <20261216202554.1160380-3-stephen.smalley.work@gmail.com>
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
sets, each file is read a second time for the digest. Ignore a .subs or
.subs_dist file as well if that fails, or if it finds less than the file
had before. process_file() already handles this for the others. Set errno
in the latter case, where nothing has failed that would set it.

process_file() now returns whether the file is missing, unreadable or
bad, instead of leaving that to errno, which could be a stale ENOENT when
the content of the file was bad.

Add test_optional_files, adjust test_readable_fallback, which expected
the failure, and document the behavior in selabel_file(5).

Signed-off-by: Stephen Smalley <stephen.smalley.work@gmail.com>
---
 libselinux/man/man5/selabel_file.5        |   2 +
 libselinux/src/label_file.c               | 134 ++++++++--
 libselinux/src/label_support.c            |   6 +-
 libselinux/tests/.gitignore               |   1 +
 libselinux/tests/Makefile                 |   6 +
 libselinux/tests/test_optional_files.c    | 302 ++++++++++++++++++++++
 libselinux/tests/test_readable_fallback.c |  20 +-
 7 files changed, 441 insertions(+), 30 deletions(-)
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
index 76b925191090..c59cc605b9be 100644
--- a/libselinux/src/label_file.c
+++ b/libselinux/src/label_file.c
@@ -212,6 +212,26 @@ static int nodups_spec_node(const struct selabel_handle *rec,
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
 FUZZ_EXTERN int process_text_file(FILE *fp, const char *prefix,
 				  struct selabel_handle *rec, const char *path,
 				  uint8_t inputno)
@@ -913,7 +933,7 @@ FUZZ_EXTERN int load_mmap(FILE *fp, const size_t len,
 	struct saved_data *data = rec->data;
 	struct spec_node *root = NULL;
 	struct context_array ctx_array = {};
-	int rc;
+	int rc, status = FILE_ERROR;
 	char *addr = NULL, *str_buf = NULL;
 	struct mmap_area *mmap_area = NULL;
 	uint64_t data_u64, num_specs;
@@ -926,8 +946,10 @@ FUZZ_EXTERN int load_mmap(FILE *fp, const size_t len,
 		goto err;
 
 	addr = mmap(NULL, len, PROT_READ, MAP_PRIVATE, fileno(fp), 0);
-	if (addr == MAP_FAILED)
+	if (addr == MAP_FAILED) {
+		status = read_failure();
 		goto err;
+	}
 
 	rc = madvise(addr, len, MADV_WILLNEED);
 	if (rc == -1)
@@ -1121,7 +1143,7 @@ err:
 		munmap(addr, len);
 	if (errno == 0)
 		errno = EINVAL;
-	return -1;
+	return status;
 }
 
 struct file_details {
@@ -1346,6 +1368,11 @@ static int publish_staged(struct saved_data *data, struct saved_data *staged)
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
@@ -1356,33 +1383,41 @@ static int process_file(const char *path, const char *suffix,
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
+		}
+
+		rc = fcontext_is_binary(fp);
+		if (rc < 0) {
+			rc = read_failure();
+			goto failed;
 		}
+
 		rec->data = &staged;
 
 		if (rc == 2) {
@@ -1391,6 +1426,7 @@ static int process_file(const char *path, const char *suffix,
 				"%s:  Old compiled fcontext format, skipping\n",
 				found_path);
 			errno = EINVAL;
+			rc = FILE_ERROR;
 		} else if (rc == 1) {
 			rc = load_mmap(fp, sb.st_size, rec, found_path,
 				       inputno);
@@ -1405,14 +1441,27 @@ static int process_file(const char *path, const char *suffix,
 			rc = digest_add_specfile(digest, fp, NULL, sb.st_size,
 						 found_path);
 
-		fclose_errno_safe(fp);
+		if (!rc) {
+			fclose_errno_safe(fp);
+			return publish_staged(data, &staged) ? FILE_ERROR :
+							       FILE_OK;
+		}
 
-		if (!rc)
-			return publish_staged(data, &staged);
+		if (ferror(fp))
+			rc = read_failure();
 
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
@@ -1515,8 +1564,17 @@ static int selabel_subs_init(const char *path, struct selabel_digest *digest,
 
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
@@ -1611,12 +1669,16 @@ static int selabel_subs_init(const char *path, struct selabel_digest *digest,
 		dst_cpy = NULL;
 	}
 
-	rc = fstat(fileno(cfg), &sb);
-	if (rc < 0)
-		goto err;
+	/* Do not use a part of the substitutions. */
+	if (ferror(cfg))
+		goto unreadable;
+
+	if (fstat(fileno(cfg), &sb) < 0)
+		goto unreadable;
 
+	/* This reads the file again if a digest is wanted. */
 	if (digest_add_specfile(digest, cfg, NULL, sb.st_size, path) < 0)
-		goto err;
+		goto unreadable;
 
 	/* LIFO order for backward compatibility */
 	for (uint32_t i = 0; i < tmp_num / 2; i++) {
@@ -1635,7 +1697,16 @@ static int selabel_subs_init(const char *path, struct selabel_digest *digest,
 
 	return 0;
 
+unreadable:
+	if (errno != ENOMEM && errno != EOVERFLOW) {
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
@@ -1644,7 +1715,7 @@ err:
 	}
 	free(tmp);
 	fclose_errno_safe(cfg);
-	return -1;
+	return rc;
 }
 #endif
 
@@ -1924,8 +1995,10 @@ static int init(struct selabel_handle *rec, const struct selinux_opt *opts,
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
@@ -1943,10 +2016,15 @@ static int init(struct selabel_handle *rec, const struct selinux_opt *opts,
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
index 5a0ca10a0674..125171c9ecd9 100644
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
+	$(CC) $(CPPFLAGS) $(CFLAGS) $(LDFLAGS) -o $@ $^ -Wl,--wrap=mmap,--wrap=mmap64,--wrap=fread,--wrap=__fread_chk,--wrap=realloc $(PCRE_LDLIBS) -ldl -pthread
+
 test-substitution-hash: test_substitution_hash.c ../src/libselinux.a
 	$(CC) $(CPPFLAGS) $(CFLAGS) $(LDFLAGS) -o $@ $^ $(PCRE_LDLIBS) -pthread
 test-substitution-restorecon: test_substitution_restorecon.c ../src/libselinux.a
diff --git a/libselinux/tests/test_optional_files.c b/libselinux/tests/test_optional_files.c
new file mode 100644
index 000000000000..a4fcc9826379
--- /dev/null
+++ b/libselinux/tests/test_optional_files.c
@@ -0,0 +1,302 @@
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
+			assert(truncate(reread_path, 0) == 0);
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
+	MAP, /* a .bin that cannot be mapped */
+	MAP_OOM, /* ... because memory ran out */
+	MALFORMED,
+	BAD_CONTEXT,
+	REREAD, /* a read error when the file is read for the digest */
+	REREAD_TRUNCATED, /* ... or it has become shorter */
+	REREAD_OOM, /* ... or there is no memory for that */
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
+	bool ignored = problem == MODE || problem == MAP || problem == REREAD ||
+		       problem == REREAD_TRUNCATED;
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
+	reread_path = file;
+	if (problem == REREAD)
+		reread = REREAD_FAILS;
+	if (problem == REREAD_TRUNCATED)
+		reread = REREAD_SHORT;
+	/* The substitutions are added to the digest first, the others last. */
+	if (problem == REREAD_OOM)
+		oom_size = strlen(text) + (subs ? 0 : strlen(base));
+
+	faults = warnings = 0;
+	errno = 0;
+	handle = selabel_open(SELABEL_CTX_FILE, opts, 4);
+	assert((!mmap_error && !digest) || faults > 0);
+	mmap_error = 0;
+	reread = REREAD_OK;
+	oom_size = 0;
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
+			cases += 5;
+			if (i >= 2) {
+				run_case(suffixes[i], REREAD_TRUNCATED, false,
+					 v, 0);
+				cases++;
+				continue;
+			}
+			run_case(suffixes[i], MAP, false, v, 0);
+			run_case(suffixes[i], MAP_OOM, false, v, ENOMEM);
+			run_case(suffixes[i], MODE, true, v, EACCES);
+			run_case(suffixes[i], MAP, true, v, EACCES);
+			cases += 4;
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

