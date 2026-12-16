Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.160.171
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797438215;
	b=hOmWts4Ei/DyL6aru/QXnc2jPwCSxorOzb3GBl/NE4aYZpBP3U3/7PecqUwca+BCIRwV
	 5wI02WVgeuUWqu7cSQg01Me15142l9wTrgoDTvDwi7gnXdesNMWoRHUmp/ZIVHZT9nEAZ
	 Q8tUAxORWP0k46EdGZ8CrUra2AjDnBb7EiN4f12D4DmbJSPDsKv+6X2i5aCbZzZauJ+iV
	 +P75XWlcvg+BLjntxy+8kDHIkUW7cKZty24JKm51CABYRep0FN5L8W3Um+Z+6h0szEQda
	 LXmLiHPy1VISdKv43bkJiBvcfv7rQlum1GrRwRwCMvyiHCRPXkI/0aNKyW4PbkjjFXQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797438215;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=MmTw4JJCapoaa+Ho4+vOFbzUz39Kn2u8IISg0CbJZI8=;
	b=Z0DLe0Mop0Y8hnM1Rn8tOYeEsmFBlEQT6qU/6hWPi53kXLjUjPZbMU23jtM9ZRHGYw63
	 eYG+ct+mfOZtpUuHl2MyvjzAOG5qgvd76qEme8NBjHLgfBc99zvMCPALzB8mJyGxxqbQG
	 nl2S4TvChajAaFeFVqXkSFWvn87x7jFKHPuqQzc4I+C8aIIVfwCEmVxruXVeCiWjNFNYS
	 d14eBkX5aGJqczaeASNx/BvU9tbHffAqiBh9bYjYVLVpGwVCuj0pg6IkfQctfO5d94jE1
	 27uGsOUj93nVm6gMwRKTJ4T0Snh/IvWnbbQtza9Zj+BsWlPVuQnLCzOCwNzGOCObsDg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=wAZLrerq;
	arc=none smtp.remote-ip=209.85.160.171
Received: from mail-qt1-f171.google.com (mail-qt1-f171.google.com [209.85.160.171])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 736DB606A320
	for <selinux@vger.kernel.org>; Wed, 16 Dec 2026 16:23:34 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 736DB606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=wAZLrerq
Received: by mail-qt1-f171.google.com with SMTP id d75a77b69052e-5604077255bso8585091cf.0
        for <selinux@vger.kernel.org>; Wed, 16 Dec 2026 08:23:34 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797438213; x=1798043013; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=MmTw4JJCapoaa+Ho4+vOFbzUz39Kn2u8IISg0CbJZI8=;
        b=wAZLrerqrwyj6acUK9A9HdXgg+ek/U8+9r+a374vc3V+PxMdJDmwNDIWOHVSWRAXHD
         ujc+zH53kffFVS3ZlQmUAY0xNNsHpyvoOpxuccMa50fBuSs4md+V3dU6T2CM5g+qjTPg
         VFrHTADqfHxdSZECKxqeNwhZX91BpBOIiKLsBHpOyjI+L4Ohd7BCP39x8TPG2KL0XxMW
         aj+luJVpx7YnP8YQ4ULpuqY7RptFKtMCeW7D7JTYbhaTDPYo8mRin3r+EkQSx7PFncsP
         PeMUNgGd7GKon2zM2+wNQmRDZkZ9tslpxPWN1vOEshv5vBp/YK6z7dkQHRgjoW+5jOsY
         3BQQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797438213; x=1798043013;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=MmTw4JJCapoaa+Ho4+vOFbzUz39Kn2u8IISg0CbJZI8=;
        b=F0QlohC9YCbvBv/xKuuIRcXLEmZj5Rvb8PtphRX7c6I71XzANauYsf+M7NTAUAmTue
         2/Iz4DDpNvYUZUDOh/0BW9ZqWol0v8D2gtsDR4I/xuNGOTQFO2OaZiOelo7jMs9cWBwy
         LOz3WL1LrsDh7Z95s2U8eXrFe1grHRFCdCvov2oFnQ723HSre/qlHuR3JiUhNhPj0N8U
         MtMhQ15x4VrhyJ+Uljy0K9y1LOQvHLwmRLH5qFISCXU4MwMBl36xCGlzKbYxW872JH1W
         gDITDnDGItRMSGycQRsoRPJYuhhyhKh2R6S5wO/Y8d2x4YBfcmQTrJpu5BD02tT8ZPTX
         DDIw==
X-Gm-Message-State: AB4q+uHuu7QNNopyDg2d5hMeToutaKueKPEoJeDM7Tl9Vnf9ttfXTIpK
	Izyo0z9XSTt48x5O8B7e+WigHBQd0x4GpFP70v4+84NO5vrEZi7QEaqGMZv/p6fc
X-Gm-Gg: AZFdTZdsZVUnB2nmcVdTBZxTtP4UibYGMR5fYdYzND/wCa03jVAYd0UYETjYh+iWrKq
	xrkKjS2qmL12MbuZQvRF+aHAJl+C+UnoEZzZF21+ew8QZNzuUPXqp1eqA6A0F8dp4SzxINSvr7v
	M9QFdkH4u7OaaeCc5XZID3Q8l4GByOapNvDVh0FYKBY2kMjaPL2EP97NaasClX9X/IaSo8PO42S
	CJvEeMESiZv5MHG0Gcez25Gjw5LLK8ojHjwfhfyopeKwHtuGq1Ru61DHuEXCiFfhrhHkqkofQ6t
	hoFoLsMRL/8DFH5D6Kb55Zdk4NqRl2UNgK3Pq3V61ph6vw+hwg/i0QiJoPZGlUiW7ik9nyiC+Dh
	PKlvZr3t2PgakYdyDRmhkyqfOCmFsdt9i+X8DlhmD1P5ZG70ycL4ZiPodz7w4VmQcnZVdrMRA4f
	HtfKN9Un9lz9pT745S22MpC2pOLrUTfRAEnjuInq8nL2Sb8xFYZ/rhGK4cQ2n/Up1sv2rh26zZY
	WDYEQ9CWaK2+jC/dFbivro2QI4NNp2GXuReNY69aDGgn1jq2f0SP73tSkLFWAhhGogJXzn3HNDh
	OoI7S3lbMagIPjiz3j/32xSKlQyrKPcPwS6cQ71wLrfyfV/2y2ufygeohUY1iMIhTNkTzkJAImg
	c2aBPW2TGwBR0ifyTFNRHds/maalQYlLVA5zmlHmYIEzEbMK4QBxWxQpWbPSkSNCksMK9KgMhFU
	uX/TTbwSOHD8/L3u/T0aXa28jPCMTacV2yJOIHkhxETSMxi7xvGapuD9XMr1kMwhgJr70M
X-Received: by 2002:a05:622a:4f0e:b0:536:97a0:cce1 with SMTP id d75a77b69052e-56040008248mr36432661cf.52.1797438213121;
        Wed, 16 Dec 2026 08:23:33 -0800 (PST)
Received: from fedora (ec2-52-70-167-183.compute-1.amazonaws.com. [52.70.167.183])
        by smtp.gmail.com with ESMTPSA id d75a77b69052e-5603e086ad4sm22638641cf.8.2026.12.16.08.23.32
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 08:23:32 -0800 (PST)
From: Stephen Smalley <stephen.smalley.work@gmail.com>
To: selinux@vger.kernel.org
Cc: plautrba@redhat.com,
	omosnacek@gmail.com,
	jason@perfinion.com,
	jwcart2@gmail.com,
	cathy.hu@suse.com,
	Stephen Smalley <stephen.smalley.work@gmail.com>
Subject: [PATCH v4 2/9] libselinux: ignore optional file_contexts files that cannot be read
Date: Wed, 16 Dec 2026 11:23:09 -0500
Message-ID: <20261216162317.923345-2-stephen.smalley.work@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261216162317.923345-1-stephen.smalley.work@gmail.com>
References: <20261216162317.923345-1-stephen.smalley.work@gmail.com>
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

process_file() now returns whether the file is missing, unreadable or
bad, instead of leaving that to errno, which could be a stale ENOENT when
the content of the file was bad.

Add test_optional_files, adjust test_readable_fallback, which expected
the failure, and document the behavior in selabel_file(5).

Signed-off-by: Stephen Smalley <stephen.smalley.work@gmail.com>
---
 libselinux/man/man5/selabel_file.5        |   2 +
 libselinux/src/label_file.c               | 125 ++++++++++---
 libselinux/tests/.gitignore               |   1 +
 libselinux/tests/Makefile                 |   6 +
 libselinux/tests/test_optional_files.c    | 213 ++++++++++++++++++++++
 libselinux/tests/test_readable_fallback.c |  20 +-
 6 files changed, 342 insertions(+), 25 deletions(-)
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
index 76b925191090..ebd5d12f7028 100644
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
@@ -1611,6 +1669,16 @@ static int selabel_subs_init(const char *path, struct selabel_digest *digest,
 		dst_cpy = NULL;
 	}
 
+	/* Do not use a part of the substitutions. */
+	if (ferror(cfg)) {
+		if (errno == ENOMEM)
+			goto err;
+		selinux_log(SELINUX_WARNING,
+			    "%s:  cannot be read, ignoring it:  %m\n", path);
+		rc = 0;
+		goto out;
+	}
+
 	rc = fstat(fileno(cfg), &sb);
 	if (rc < 0)
 		goto err;
@@ -1636,6 +1704,8 @@ static int selabel_subs_init(const char *path, struct selabel_digest *digest,
 	return 0;
 
 err:
+	rc = -1;
+out:
 	free(dst_cpy);
 	free(src_cpy);
 	for (uint32_t i = 0; i < tmp_num; i++) {
@@ -1644,7 +1714,7 @@ err:
 	}
 	free(tmp);
 	fclose_errno_safe(cfg);
-	return -1;
+	return rc;
 }
 #endif
 
@@ -1924,8 +1994,10 @@ static int init(struct selabel_handle *rec, const struct selinux_opt *opts,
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
@@ -1943,10 +2015,15 @@ static int init(struct selabel_handle *rec, const struct selinux_opt *opts,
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
index 03f3bb23efce..d743bfa200ba 100644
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
+	$(CC) $(CPPFLAGS) $(CFLAGS) $(LDFLAGS) -o $@ $^ -Wl,--wrap=mmap,--wrap=mmap64 $(PCRE_LDLIBS) -ldl -pthread
+
 test-substitution-hash: test_substitution_hash.c ../src/libselinux.a
 	$(CC) $(CPPFLAGS) $(CFLAGS) $(LDFLAGS) -o $@ $^ $(PCRE_LDLIBS) -pthread
 test-substitution-restorecon: test_substitution_restorecon.c ../src/libselinux.a
diff --git a/libselinux/tests/test_optional_files.c b/libselinux/tests/test_optional_files.c
new file mode 100644
index 000000000000..f82430d946f9
--- /dev/null
+++ b/libselinux/tests/test_optional_files.c
@@ -0,0 +1,213 @@
+/* SPDX-License-Identifier: CC0-1.0 */
+#define _GNU_SOURCE
+#undef NDEBUG
+#include <assert.h>
+#include <errno.h>
+#include <stdbool.h>
+#include <stdio.h>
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
+};
+
+/*
+ * Open fc, with a problem in the file fc.suffix. That file is given with
+ * SELABEL_OPT_PATH as well if explicit..
+ */
+static void run_case(const char *suffix, enum problem problem, bool explicit,
+		     bool validating, int expected_errno)
+{
+	char dir[] = "/tmp/optional-files-XXXXXX";
+	char fc[64], file[96], bin[112];
+	const bool subs = !strncmp(suffix, "subs", 4);
+	struct selinux_opt opts[] = {
+		{ SELABEL_OPT_PATH, fc },
+		{ SELABEL_OPT_PATH, explicit ? file : NULL },
+		{ SELABEL_OPT_VALIDATE, validating ? "1" : NULL },
+	};
+	struct selabel_handle *handle;
+	char *context = NULL;
+	const char *text;
+
+	assert(mkdtemp(dir));
+	assert(snprintf(fc, sizeof(fc), "%s/fc", dir) > 0);
+	assert(snprintf(file, sizeof(file), "%s.%s", fc, suffix) > 0);
+	assert(snprintf(bin, sizeof(bin), "%s.bin", file) > 0);
+	put(fc, "/probe\t" BASE "\n/other\t" LOCAL "\n");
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
+	faults = warnings = 0;
+	errno = 0;
+	handle = selabel_open(SELABEL_CTX_FILE, opts, 3);
+	assert(!mmap_error || faults > 0);
+	mmap_error = 0;
+	if (expected_errno) {
+		assert(!handle && errno == expected_errno);
+	} else {
+		assert(handle);
+		assert(warnings == (problem == MODE || problem == MAP ? 1 : 0));
+		assert(selabel_lookup_raw(handle, &context, "/probe",
+					  S_IFREG) == 0);
+		assert(!strcmp(context, problem == MODE || problem == MAP ?
+						BASE :
+						LOCAL));
+		freecon(context);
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
+			cases += 3;
+			if (i >= 2)
+				continue;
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

