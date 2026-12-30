Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.219.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798660243;
	b=pZNciVxIL8zQdUN+uwt13BZOgXbmBza6qZ3SRFeU+AiGdmEFHzk4btMscHfSYQj1BdGE
	 h0dyE2ECb+9ZQ/bgsJ4pJTtJMJNioW/87TlEEND53v7caxe2odJ+tInlrJB8ImNLGtxIh
	 Qq7q+W1vqECWkGeqQ7hY1NVsyZEh2eRqCDl2xV3tiUlOVa9Uzl2wDftZJ5o7si2mgoZpd
	 GhurbrxYIYTF7Loe6ZIJCMq69BG/QSDXXmy2/Bleoh/+rdCTMuqrSVknHBtpy2Yjwc0/9
	 s1bOXgi+Gv8O+SghofqI7gOyGXqrPxmJTpraDOydCZAOZc7EFgADBoglnRsg1Xn2AbQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798660243;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=Dbc8bm/OU3SAS5RpOCYmkVlsz3wLCUqebRsYnnyZXOg=;
	b=oe92I5hh4KNSChSySOyj2PSfKIdKCCZ837MAxcDRlYjfNYbDj7bRbjMhcql/PwDLNlXN
	 p5Z5vpc+s/EDBYx2g+Z00yNCx1ue95dDUBQdYULGRRZ1kxheTV7awU4OeXpuyuiY4X8Gq
	 i0k51E4gxMHZXAgfRwgP1WxoVBvvt90lDnJ1fVxCKBobiYO1WyuTrw4/GdjcSg5ZzE93k
	 9cHs22UcBnm2i76iozC6VWC6nP/712CZwDOyqivrh6ETymv/wQ5odv7YTvW4ze/gYIf0J
	 cs1h9LMItOjF+QX2QdL4/ypZKBK+NNn/2B8/S+FYyrhnj8jC+JlFytEgzBdIamT3Miw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=OJ1rbfyP;
	arc=none smtp.remote-ip=209.85.219.41
Received: from mail-qv1-f41.google.com (mail-qv1-f41.google.com [209.85.219.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E675F606A683
	for <selinux@vger.kernel.org>; Wed, 30 Dec 2026 19:50:42 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E675F606A683
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=OJ1rbfyP
Received: by mail-qv1-f41.google.com with SMTP id 6a1803df08f44-92661384fa1so57867696d6.0
        for <selinux@vger.kernel.org>; Wed, 30 Dec 2026 11:50:42 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798660242; x=1799265042; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Dbc8bm/OU3SAS5RpOCYmkVlsz3wLCUqebRsYnnyZXOg=;
        b=OJ1rbfyPY37gFYBd9IGbeZA1CxLd3MbLTgZr/HeSePoRVI7av8V90RIMsDzUPFPJCR
         693xTb8jseRDTkJoefUo6ZlzQGCAl3QDz690LcDAyHes41gcFdPdem5+lkWLL7iCN5dE
         q6AOUEh98Vwr3tkZi1FKMN5X0Vgwf8JqJl30uQD8WzpBRZmukIXIfwHvGu5+bmmrRlk8
         gK6cuCF0CXP3O4CQOfx14wsZMR4fh2A8cv/0QfVQRdr4gJNuY+8CnEjAJ2KymAAf2kXS
         7OC4+f/S9vgHOfGx971NOdV7Gi2ZZvxH0mbWG6OJzgBQj7y87mPWu9ukYOhu9Cw6It6M
         WMpA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798660242; x=1799265042;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=Dbc8bm/OU3SAS5RpOCYmkVlsz3wLCUqebRsYnnyZXOg=;
        b=fOqv0t6xbyclFTg9LPeGGWjJDnXLdrlpFEOugRWDC/hUEvBu/Ds5KwF7+QOwXMvZrq
         3R3Llf1CDxUgGXeL4TIAMVQowqOzSxfVJuMISwV4oKlDi2H4uDEKBfobmwwDbibZVr9v
         OxFjXhnTybDCAIJISZg/bYOgr7IVd+OFzAnDS5byaMdeZcYdXTRZ6tpHydB2fVNeHVv+
         qHpVbuqndj2426E+cIu43M3LpeRvW+z+/U3sSpCITZhiyv4qA7od+WP5+zbXm2PgWR3S
         xdh9u7PznUeYOBerHxHXvCxvfGk6toL2nhDx/vnO1O6saEyTxcVtZBk+ZxXqCMFLJ79Y
         Gbmw==
X-Gm-Message-State: AB4q+uESgct2XfpWUwkSnMhgG8euO6iTM0Gn74H+FmGU9xr92HVtTgiJ
	Hv5bnzsBV9H9MiGV9WF56L/CmFWz9DXMyyLw93eU6EAI5pJI/BpjhkGpwBfdvLgA
X-Gm-Gg: AZFdTZejpB9Uvf+6mdUobBPZefA3R5QkzgstjASb+yS4Kh6WBJChMFPDNqkfj+vIWHt
	wAIQ0RJyLp8uCS4LD/gwI8i5pId8C4pLSXMqE8l9XMHuwNb/rsQSkb0TMmTXv1nIziChk5Krjy8
	G15X0Xvv736neIR/XnBGabZQiKNsOIgHD0F4zumk2g+MuUNt/KHydYl4S9VDVzafBskV0GS8eVS
	GBr4U8APgpJ4TAmxGLrtsRkEo2vQDC2vg3npaGqbu6Gy1np8MbzBN+dHm0iUPwvkAfjKniGEDkf
	VM8HPsk3zLUz8oHqAYm8YfZt+ayQNHq89hxf4ROQZnN/n4TIJdvAMH4hRJyLvocr2p5xupkIPIU
	yKWByLOSWAz21R1/X1X0PXa5FviOMH1Lb1SnGP68thbq8ZDHhJv7OMmvpMAIhMTR5slz9Xav2ak
	MrSc3VufJdUXy3bFNyjTuGiMLXC1qimxoDIUBbcTcLZZ53UsVLWmf+eg+8dA0rEEm/QWh4erCgc
	jAmpWYdY8vpKeVtV7AJxMenhPNHU/Xc/9tvSMWJStx+inBSgwrpbpFgfEI3YkpZGWbwBGGPmK8J
	aFFTzOXuWf7b4+40vcBYv66IwGpCh6oQFwjdqJsoao+jL77elVSzed9oQXPMG9+gF/QdVSWVMV8
	zM+QE4ZwAKouYKKJtRSoWWgFqPQmDbQDIcQuvASerkfxg3njg9cky8jZK+UZYHt2FwqDsRKM8zo
	Q4/XYgQOk1RkZIzUPas+1w+siUgA6ivCcsqm+0TPYMbpBSdpRvjIWWRGwbTNn9Ip43IVtl
X-Received: by 2002:a05:6214:d6d:b0:924:84c7:3ba4 with SMTP id 6a1803df08f44-9249d00f361mr494518836d6.14.1798660241796;
        Wed, 30 Dec 2026 11:50:41 -0800 (PST)
Received: from fedora (ec2-52-70-167-183.compute-1.amazonaws.com. [52.70.167.183])
        by smtp.gmail.com with ESMTPSA id 6a1803df08f44-9248314a9basm269284746d6.21.2026.12.30.11.50.41
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 30 Dec 2026 11:50:41 -0800 (PST)
From: Stephen Smalley <stephen.smalley.work@gmail.com>
To: selinux@vger.kernel.org
Cc: plautrba@redhat.com,
	omosnacek@gmail.com,
	jason@perfinion.com,
	jwcart2@gmail.com,
	cathy.hu@suse.com,
	Stephen Smalley <stephen.smalley.work@gmail.com>
Subject: [PATCH 34/37] libsemanage: keep a policy load that is left apart from the kept files
Date: Wed, 30 Dec 2026 14:48:04 -0500
Message-ID: <20261230194807.4107545-35-stephen.smalley.work@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261230194807.4107545-2-stephen.smalley.work@gmail.com>
References: <20261230194807.4107545-2-stephen.smalley.work@gmail.com>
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

When a failed commit is undone and only the previous policy cannot be
loaded again, the record of the kept files stays, and is all that
says that a load is still to be made: the next transaction begins,
tries the load again, and the commit of that transaction takes the
record away before it keeps files of its own and writes its record.

The load is forgotten when that commit does not make it:

  - A commit that only sets the path substitutions installs no policy
    and loads none.  It is made, and the policy of the failed commit
    stays loaded with nothing left to say so.

  - A commit that fails between the two records, e.g. because a file
    cannot be kept or the record cannot be written, or whose process
    ends there, changes nothing.  The next transaction finds no record
    and loads nothing.

Note the load in a file of its own, .semanage-reload in the directory
of the installed files, before the record goes.  The note is removed
when a policy is loaded.  A transaction that finds it without a record
loads the installed policy when it begins: if that fails, it says so
and begins all the same, as it does with the record, and the note
stays.

A caller that does not load the policy leaves the load out for good,
as before: the note is not written when a commit is made without a
load, and it is removed when a transaction begins without one, with
the warning that the previous policy was not reloaded.  The commit of
the path substitutions turns the load off by itself, so the commit is
told what its caller has set.

The test has every load refused and a commit fail, and then has the
record taken by a commit of the path substitutions, and by a commit
whose record cannot be written: the load is made by the first
transaction once loads work again, and only once.  It is not made
after a transaction or a commit that loads no policy.

Fixes: 46819b457dd9 ("libsemanage: begin a transaction even if the previous policy cannot be reloaded")
Signed-off-by: Stephen Smalley <stephen.smalley.work@gmail.com>
---
 libsemanage/src/direct_api.c                  |   8 +-
 libsemanage/src/semanage_store.c              | 157 ++++++++++++--
 libsemanage/src/semanage_store.h              |   2 +-
 .../tests/regression/test_failed_install.c    | 196 +++++++++++++++++-
 4 files changed, 338 insertions(+), 25 deletions(-)

diff --git a/libsemanage/src/direct_api.c b/libsemanage/src/direct_api.c
index 6436173e4647..799eeb245c39 100644
--- a/libsemanage/src/direct_api.c
+++ b/libsemanage/src/direct_api.c
@@ -2025,12 +2025,14 @@ static int semanage_direct_commit(semanage_handle_t *sh)
 	out = NULL;
 
 	if (do_install) {
-		retval = semanage_install_sandbox(sh);
+		retval = semanage_install_sandbox(sh, sh->do_reload);
 	} else if (fc_subs_modified) {
-		/* the policy is the one that is loaded */
+		/* The policy is the one that is loaded, unless a load is
+		 * still to be made: this commit does not make it, and
+		 * leaves it for the next transaction. */
 		do_reload = sh->do_reload;
 		sh->do_reload = 0;
-		retval = semanage_install_sandbox(sh);
+		retval = semanage_install_sandbox(sh, do_reload);
 		sh->do_reload = do_reload;
 	}
 
diff --git a/libsemanage/src/semanage_store.c b/libsemanage/src/semanage_store.c
index 90ceabcd7e37..35bfa9afb177 100644
--- a/libsemanage/src/semanage_store.c
+++ b/libsemanage/src/semanage_store.c
@@ -2180,9 +2180,89 @@ struct semanage_prev;
 static int semanage_remove_higher_policies(semanage_handle_t *sh,
 					   const struct semanage_prev *prev);
 
-/* Load the installed policy, unless the store is not the one that the
- * system uses.  Return 0 on success, -1 on error.
+/* A load of the installed policy that is still to be made is noted by this
+ * file in the directory of the installed files.  The record of the files
+ * that a failed commit has kept says the same as long as it is there, see
+ * semanage_restore_final(), but it goes when the next commit begins to keep
+ * files of its own, and that commit need not load a policy, or get that
+ * far.  The note stays until a policy is loaded, or until a caller that
+ * does not load the policy has a transaction begin or installs a policy.
  */
+#define SEMANAGE_FINAL_RELOAD "/.semanage-reload"
+
+static int semanage_reload_path(semanage_handle_t *sh, char *path, size_t size)
+{
+	int ret = snprintf(path, size, "%s" SEMANAGE_FINAL_RELOAD,
+			   semanage_final_path(SEMANAGE_FINAL_SELINUX,
+					       SEMANAGE_FINAL_TOPLEVEL));
+
+	if (ret < 0 || (size_t)ret >= size) {
+		errno = ENAMETOOLONG;
+		ERR(sh, "Unable to compose the final paths.");
+		return -1;
+	}
+	return 0;
+}
+
+/* Tell whether a load of the installed policy is noted as still to be made.
+ * Return 1 if it is, 0 if it is not, and -1 on error.
+ */
+static int semanage_reload_pending(semanage_handle_t *sh)
+{
+	char path[PATH_MAX];
+	struct stat sb;
+
+	if (semanage_reload_path(sh, path, sizeof(path)) < 0)
+		return -1;
+	if (lstat(path, &sb) == 0)
+		return 1;
+	if (errno != ENOENT) {
+		ERR(sh, "Could not stat %s.", path);
+		return -1;
+	}
+	return 0;
+}
+
+/* Note that a load of the installed policy is still to be made.  Return 0
+ * on success, -1 on error.
+ */
+static int semanage_reload_note(semanage_handle_t *sh)
+{
+	char path[PATH_MAX];
+	int fd;
+
+	if (semanage_reload_path(sh, path, sizeof(path)) < 0)
+		return -1;
+	fd = open(path, O_WRONLY | O_CREAT | O_NOFOLLOW | O_CLOEXEC,
+		  S_IRUSR | S_IWUSR);
+	if (fd < 0 || fsync(fd) < 0) {
+		ERR(sh, "Could not create %s.", path);
+		if (fd >= 0)
+			close(fd);
+		return -1;
+	}
+	close(fd);
+	return 0;
+}
+
+/* Remove the note of a load that is still to be made.  Return 0 on success
+ * or if there is none, -1 on error.  errno is left as it is on success.
+ */
+static int semanage_reload_done(semanage_handle_t *sh)
+{
+	char path[PATH_MAX];
+	int errsv = errno;
+
+	if (semanage_reload_path(sh, path, sizeof(path)) < 0)
+		return -1;
+	if (unlink(path) < 0 && errno != ENOENT) {
+		ERR(sh, "Could not remove %s.", path);
+		return -1;
+	}
+	errno = errsv;
+	return 0;
+}
+
 /* Tell whether the store of the handle is the one whose policy is the loaded
  * one.  Return 1 if it is, 0 if it is not, and -1 on error.
  */
@@ -2219,15 +2299,18 @@ static int semanage_final_is_loaded(semanage_handle_t *sh)
 }
 
 /* Load the installed policy, if the store is the one whose policy is the
- * loaded one.  Return 0 on success, -1 on error.
+ * loaded one.  No load is left to be made after that.  Return 0 on success,
+ * -1 on error.
  */
 static int semanage_load_final(semanage_handle_t *sh)
 {
 	int loaded = semanage_final_is_loaded(sh);
 
-	if (loaded <= 0)
-		return loaded;
-	return semanage_reload_policy(sh) ? -1 : 0;
+	if (loaded < 0 || (loaded > 0 && semanage_reload_policy(sh)))
+		return -1;
+	/* a note that stays has the next transaction load once more */
+	(void)semanage_reload_done(sh);
+	return 0;
 }
 
 /* Note in @exists, for each file of the final tmp, whether it is there.
@@ -2851,10 +2934,13 @@ static int semanage_restore_final(semanage_handle_t *sh,
  * tells which files the commit has, see semanage_scan_final_tmp().  @old is
  * the commit number of the store before this commit, and @new the one that
  * the store gets with it.  What is kept is noted in @prev, and in the
- * record before anything is changed.  Return 0 on success, -1 on error.
+ * record before anything is changed.  @loads tells whether the caller has
+ * the policy loaded, see semanage_install_sandbox().  Return 0 on success,
+ * -1 on error.
  */
 static int semanage_save_final(semanage_handle_t *sh, const bool *exists,
-			       int old, int new, struct semanage_prev *prev)
+			       int old, int new, bool loads,
+			       struct semanage_prev *prev)
 {
 	const char *toplevel = semanage_final_path(SEMANAGE_FINAL_SELINUX,
 						   SEMANAGE_FINAL_TOPLEVEL);
@@ -2864,17 +2950,27 @@ static int semanage_save_final(semanage_handle_t *sh, const bool *exists,
 	char suffix[PATH_MAX];
 	unsigned int j;
 	int i, n;
-
 	/* semanage_recover_final() has put back what a commit had left when
 	 * the transaction began, or the transaction did not begin.  If only
 	 * reloading the previous policy failed, the files have been restored
 	 * and their record is still there: this commit continues from them,
 	 * and the policy that it installs is the next one to load.  Check
-	 * the files once more, without reloading. */
+	 * the files once more, without reloading.
+	 *
+	 * The record goes with that, and with it the only word of the load
+	 * that is still to be made.  This commit need not make it: it may
+	 * have no policy to load, or fail before it has a record of its
+	 * own.  Note the load before the record goes, unless the caller
+	 * has turned it off: no load is left to be made then. */
 	switch (semanage_prev_read(sh, prev)) {
 	case 0:
 		break;
 	case 1:
+		if (loads &&
+		    (prev->file[SEMANAGE_KERNEL] == PREV_KEPT ||
+		     prev->num_higher) &&
+		    semanage_reload_note(sh) < 0)
+			return -1;
 		if (semanage_restore_final(sh, prev, false) == 0)
 			break;
 		errno = EBUSY;
@@ -2884,6 +2980,8 @@ static int semanage_save_final(semanage_handle_t *sh, const bool *exists,
 	default:
 		return -1;
 	}
+	if (!loads && semanage_reload_done(sh) < 0)
+		return -1;
 	if (semanage_forget_final(sh) < 0)
 		return -1;
 
@@ -3367,12 +3465,10 @@ int semanage_recover_final(semanage_handle_t *sh)
 	const char *top = semanage_final_path(SEMANAGE_FINAL_SELINUX,
 					      SEMANAGE_FINAL_TOPLEVEL);
 	struct semanage_prev prev;
-	int status, errsv;
+	int status, pending, errsv;
 	bool skipped = false;
 
 	status = semanage_prev_read(sh, &prev);
-	if (status == 0)
-		return 0;
 	if (status < 0) {
 		/* Nothing was put back, and what is to be done by hand goes
 		 * by the lines of the record: that is not said for a record
@@ -3408,6 +3504,29 @@ int semanage_recover_final(semanage_handle_t *sh)
 			errno = errsv;
 		}
 	}
+	if (status == 0) {
+		/* No commit is left to be undone.  A load may still be: one
+		 * that could not be made when the files were put back, and
+		 * that the commit which took their record has not made
+		 * either.  As with the record, a handle that does not load
+		 * the policy leaves it out for good, and is told so. */
+		pending = semanage_reload_pending(sh);
+		if (pending < 0)
+			return -1;
+		if (pending > 0 && sh->do_reload) {
+			if (semanage_load_final(sh) != 0)
+				status = 1;
+		} else if (pending > 0) {
+			if (!skipped) {
+				errsv = errno;
+				skipped = is_selinux_enabled() > 0 &&
+					  semanage_final_is_loaded(sh) > 0;
+				errno = errsv;
+			}
+			if (semanage_reload_done(sh) < 0)
+				return -1;
+		}
+	}
 	if (skipped) {
 		/* The commit that failed may have loaded its policy before
 		 * it failed: the record does not tell. */
@@ -3457,7 +3576,7 @@ int semanage_recover_final(semanage_handle_t *sh)
  * current active directory.  Then copy the sandbox to the active
  * directory.  Return the new commit number on success, negative
  * values on error. */
-static int semanage_commit_sandbox(semanage_handle_t *sh)
+static int semanage_commit_sandbox(semanage_handle_t *sh, bool loads)
 {
 	int commit_number, fd, retval, before = 0;
 	char write_buf[32];
@@ -3539,7 +3658,7 @@ static int semanage_commit_sandbox(semanage_handle_t *sh)
 	}
 
 	/* keep the installed files, to put them back if the install fails */
-	if (semanage_save_final(sh, final_exists, before, commit_number,
+	if (semanage_save_final(sh, final_exists, before, commit_number, loads,
 				&prev) < 0) {
 		return -1;
 	}
@@ -3668,9 +3787,11 @@ cleanup:
  * directory, copy it to the binary policy path, then load it.	Upon
  * error move the active directory back to the sandbox.	 This function
  * should be placed within a mutex lock to ensure that it runs
- * atomically.	Returns commit number on success, -1 on error.
+ * atomically.  @loads tells whether the caller of the commit has the
+ * policy loaded: the handle may say otherwise for a commit that has no
+ * policy to load.  Returns commit number on success, -1 on error.
  */
-int semanage_install_sandbox(semanage_handle_t *sh)
+int semanage_install_sandbox(semanage_handle_t *sh, bool loads)
 {
 	int retval = -1, commit_num = -1;
 
@@ -3693,7 +3814,7 @@ int semanage_install_sandbox(semanage_handle_t *sh)
 	if (semanage_validate_and_compile_fcontexts(sh) < 0)
 		goto cleanup;
 
-	if ((commit_num = semanage_commit_sandbox(sh)) < 0) {
+	if ((commit_num = semanage_commit_sandbox(sh, loads)) < 0) {
 		retval = commit_num;
 		goto cleanup;
 	}
diff --git a/libsemanage/src/semanage_store.h b/libsemanage/src/semanage_store.h
index 11599b11599f..f86cd28b66e8 100644
--- a/libsemanage/src/semanage_store.h
+++ b/libsemanage/src/semanage_store.h
@@ -158,7 +158,7 @@ int semanage_read_policydb(semanage_handle_t *sh, sepol_policydb_t *policydb,
 int semanage_write_policydb(semanage_handle_t *sh, sepol_policydb_t *policydb,
 			    enum semanage_sandbox_defs file);
 
-int semanage_install_sandbox(semanage_handle_t *sh);
+int semanage_install_sandbox(semanage_handle_t *sh, bool loads);
 
 int semanage_verify_modules(semanage_handle_t *sh, char **module_filenames,
 			    int num_modules);
diff --git a/libsemanage/tests/regression/test_failed_install.c b/libsemanage/tests/regression/test_failed_install.c
index d8e0657bba44..01b04dddde4e 100644
--- a/libsemanage/tests/regression/test_failed_install.c
+++ b/libsemanage/tests/regression/test_failed_install.c
@@ -64,6 +64,7 @@
 #define SAVED INSTALLED "/.semanage-prev"
 #define RECORD SAVED "/record"
 #define LINK SAVED "/link.tmp"
+#define RELOAD INSTALLED "/.semanage-reload"
 #define STORES "var/lib/selinux/" STORE
 #define ACL "system.posix_acl_access"
 #define SUBS INSTALLED "/contexts/files/file_contexts.subs"
@@ -148,6 +149,7 @@ enum failure {
 	SUBS_ONLY, /* the path substitutions without another change */
 	REFUSED, /* every load fails, also that of the policy of before */
 	SIGNAL, /* the caller handles a signal while the policy is loaded */
+	PENDING, /* as REFUSED, then a commit takes the record and loads none */
 };
 
 static const char *const names[] = {
@@ -170,6 +172,7 @@ static const char *const names[] = {
 	"only the path substitutions are set",
 	"load_policy refuses every load",
 	"a signal arrives while load_policy runs",
+	"a load is left when the record of the files of before is gone",
 };
 
 /* A file under etc/selinux before the commit that fails. */
@@ -258,8 +261,9 @@ static int visit(const char *name, const struct stat *sb, int flag,
 	(void)ftw;
 	if (flag != FTW_F && flag != FTW_SL)
 		return 0;
-	/* what a commit keeps until the policy of before is loaded again */
-	if (!strncmp(name, SAVED "/", sizeof(SAVED)))
+	/* what a commit keeps until the policy of before is loaded again,
+	 * and the note of a load that is still to be made */
+	if (!strncmp(name, SAVED "/", sizeof(SAVED)) || !strcmp(name, RELOAD))
 		return 0;
 	data = read_file(name, &len);
 	assert(data);
@@ -296,6 +300,19 @@ static void save_installed(void)
 	assert(nftw(INSTALLED, visit, 16, FTW_PHYS) == 0 || errno == ENOENT);
 }
 
+/* Commits were made since: the files to compare with are the ones now. */
+static void save_installed_again(void)
+{
+	struct file *f;
+
+	for (f = files; f < files + num_files; f++) {
+		free(f->name);
+		free(f->data);
+	}
+	num_files = 0;
+	save_installed();
+}
+
 static void check_installed(void)
 {
 	struct file *f;
@@ -1072,6 +1089,8 @@ int __wrap_is_selinux_enabled(void)
 
 /* Fail the next move of the store of before to its place, once. */
 static bool fail_back;
+/* Fail the next move of a record of kept files to its place, once. */
+static bool fail_record;
 
 int __real_rename(const char *from, const char *to);
 int __wrap_rename(const char *from, const char *to);
@@ -1085,6 +1104,13 @@ int __wrap_rename(const char *from, const char *to)
 		errno = EIO;
 		return -1;
 	}
+	suffix = strlen("/record.tmp");
+	if (fail_record && len > suffix &&
+	    !strcmp(from + len - suffix, "/record.tmp")) {
+		fail_record = false;
+		errno = EIO;
+		return -1;
+	}
 	return __real_rename(from, to);
 }
 
@@ -1368,6 +1394,8 @@ static void test_refused(void)
 	      "the commit without a load, said after it began: ", "loads");
 	check(access(SAVED, F_OK) != 0 && errno == ENOENT,
 	      "that commit: ", "leaves the files of before");
+	check(access(RELOAD, F_OK) != 0 && errno == ENOENT, "that commit: ",
+	      "leaves a load to be made that it has turned off");
 	check(count_modules() == 1, "the store: ", "its modules changed");
 	check_subs(OLD_SUBS);
 	if (failures)
@@ -1436,6 +1464,166 @@ static void test_refused(void)
 	check_loaded();
 }
 
+/* A transaction that begins without a record: what it loads and says. */
+static bool begin_and_listen(bool reload)
+{
+	semanage_handle_t *sh;
+	bool begins;
+
+	told[0] = '\0';
+	listening = true;
+	sh = connect_store();
+	listening = false;
+	semanage_set_reload(sh, reload);
+	begins = semanage_begin_transaction(sh) >= 0;
+	assert(semanage_disconnect(sh) >= 0);
+	semanage_handle_destroy(sh);
+	return begins;
+}
+
+/* The policy of before could not be loaded again when its files were put
+ * back, and the record of these files says so for the next transaction.
+ * The commit of that transaction takes the record before it keeps files of
+ * its own.  The load is still to be made if that commit loads no policy,
+ * or does not get as far as a record of its own: it is made by the first
+ * transaction that can, unless one that loads no policy has begun. */
+static void test_pending(void)
+{
+	semanage_handle_t *sh;
+	unsigned int before;
+
+	sh = begin();
+	install(sh, "base", base);
+	assert(semanage_fcontext_set_subs(sh, OLD_SUBS) >= 0);
+	assert(commit(sh) >= 0);
+	save_installed();
+
+	/* A commit that only sets the path substitutions installs no policy
+	 * and loads none. */
+	write_file("load.sh.refuse", "\n");
+	rejected_commit();
+	check(access(RECORD, F_OK) == 0 && access(RELOAD, F_OK) != 0,
+	      "the commit that failed: ", "does not leave the record alone");
+	before = runs();
+	sh = begin();
+	assert(semanage_fcontext_set_subs(sh, NEW_SUBS) >= 0);
+	check(commit(sh) >= 0,
+	      "the commit of the path substitutions: ", "fails");
+	check(runs() == before + 1,
+	      "the commit of the path substitutions: ", "loads");
+	check(access(SAVED, F_OK) != 0 && errno == ENOENT,
+	      "that commit: ", "leaves the files of before");
+	check(access(RELOAD, F_OK) == 0,
+	      "that commit: ", "forgets the load that is still to be made");
+	check_subs(NEW_SUBS);
+
+	/* while every load is refused it stays, and that is said */
+	before = runs();
+	check(begin_and_listen(true),
+	      "a transaction while the load is left: ", "does not begin");
+	check(runs() == before + 1,
+	      "that transaction: ", "does not try the load once");
+	check(strstr(told, "but the previous policy could not be reloaded") &&
+		      strstr(told, "Continuing with this transaction") &&
+		      !strstr(told, "by hand"),
+	      "the messages: ", "do not say that the policy is not loaded");
+	check(access(RELOAD, F_OK) == 0, "that transaction: ",
+	      "forgets the load that is still to be made");
+
+	/* the first transaction that can load makes it, once */
+	assert(unlink("load.sh.refuse") == 0);
+	before = runs();
+	check(begin_and_listen(true),
+	      "a transaction when loads work again: ", "does not begin");
+	check(runs() == before + 1,
+	      "that transaction: ", "does not load the policy that is left");
+	check(!strstr(told, "An earlier commit failed"),
+	      "that transaction: ", "says that a load is left");
+	check(access(RELOAD, F_OK) != 0 && errno == ENOENT,
+	      "that transaction: ", "leaves the load to be made again");
+	check_loaded();
+	check(begin_and_listen(true) && runs() == before + 1,
+	      "the transaction after it: ", "loads again");
+	if (failures)
+		return;
+
+	/* A commit that fails when it has taken the record, before it has
+	 * one of its own: nothing is changed, and nothing says that a commit
+	 * is to be undone. */
+	sh = begin();
+	assert(semanage_fcontext_set_subs(sh, OLD_SUBS) >= 0);
+	assert(commit(sh) >= 0);
+	save_installed_again();
+	write_file("load.sh.refuse", "\n");
+	rejected_commit();
+	before = runs();
+	sh = begin();
+	install(sh, "other", "(type other_t)");
+	fail_record = true;
+	check(commit(sh) < 0, "the commit without a record: ", "is made");
+	check(!fail_record, "the commit without a record: ",
+	      "does not get as far as its record");
+	check(runs() == before + 1, "the commit without a record: ", "loads");
+	check(count_modules() == 1, "the store: ", "its modules changed");
+	check(access(SAVED, F_OK) != 0 && errno == ENOENT,
+	      "that commit: ", "leaves the files of before");
+	check(access(RELOAD, F_OK) == 0,
+	      "that commit: ", "forgets the load that is still to be made");
+	check_installed();
+	assert(unlink("load.sh.refuse") == 0);
+	before = runs();
+	check(begin_and_listen(true) && runs() == before + 1,
+	      "the transaction after it: ",
+	      "does not load the policy that is left");
+	check(access(RELOAD, F_OK) != 0 && errno == ENOENT,
+	      "that transaction: ", "leaves the load to be made again");
+	check_loaded();
+	if (failures)
+		return;
+
+	/* A transaction that loads no policy leaves the load out for good,
+	 * and says that it does. */
+	write_file("load.sh.refuse", "\n");
+	rejected_commit();
+	sh = begin();
+	assert(semanage_fcontext_set_subs(sh, NEW_SUBS) >= 0);
+	assert(commit(sh) >= 0);
+	assert(access(RELOAD, F_OK) == 0);
+	assert(unlink("load.sh.refuse") == 0);
+	before = runs();
+	check(begin_and_listen(false),
+	      "a transaction without a load: ", "does not begin");
+	check(runs() == before, "that transaction: ", "loads");
+	check(strstr(told, "The previous policy was not reloaded") &&
+		      strstr(told, "load_policy") &&
+		      !strstr(told, "could not be reloaded"),
+	      "the messages: ",
+	      "do not say that the policy of before was not loaded");
+	check(access(RELOAD, F_OK) != 0 && errno == ENOENT,
+	      "that transaction: ", "leaves the load to be made");
+	check(begin_and_listen(true) && runs() == before &&
+		      !strstr(told, "An earlier commit failed"),
+	      "the transaction after it: ",
+	      "loads or says that a load is left");
+
+	/* So does a commit that installs a policy and does not load it. */
+	write_file("load.sh.refuse", "\n");
+	rejected_commit();
+	sh = begin();
+	assert(semanage_fcontext_set_subs(sh, OLD_SUBS) >= 0);
+	assert(commit(sh) >= 0);
+	assert(access(RELOAD, F_OK) == 0);
+	before = runs();
+	sh = begin();
+	semanage_set_reload(sh, 0);
+	semanage_set_rebuild(sh, 1);
+	check(commit(sh) >= 0, "the commit without a load: ", "fails");
+	check(runs() == before + 1, "the commit without a load: ", "loads");
+	check(access(RELOAD, F_OK) != 0 && errno == ENOENT, "that commit: ",
+	      "leaves a load to be made that it has turned off");
+	assert(unlink("load.sh.refuse") == 0);
+}
+
 /* The signals that the test has handled. */
 static volatile sig_atomic_t signals;
 
@@ -1586,7 +1774,9 @@ int main(void)
 			snprintf(path, sizeof(path), "%s/" INSTALLED, root);
 			assert(selinux_set_policy_root(path) == 0);
 
-			if (i == SIGNAL)
+			if (i == PENDING)
+				test_pending();
+			else if (i == SIGNAL)
 				test_signal();
 			else if (i == REFUSED)
 				test_refused();
-- 
2.56.1

