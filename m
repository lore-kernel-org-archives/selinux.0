Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.219.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798660229;
	b=CnM2CIehTRJu3uCtiLmNZi9+VE7dStHN0Mi1HmYuPAmwOz2oRBpQxtdc36KqmPu9ZzZ0
	 wnVMcdLslAcXAN4Sol1qbjhyppQPrRVxex7jksd94A4vDmTsPLgNBBZH6HVA+t7NxQUYV
	 xbnmwrkbUjew1yAKygPIYVjzYSMQC3++yUk2RVRqBYF1PtFEh3dbt2Gk0HQIZGrIQuB97
	 wMn00qGJ76K0zKYLl5ecuU/y6Gs5o48Z2eYzwi9Gbxssa/QgbqEPes7r5pCL38bjL4Yd3
	 AodaVAT5ZzM61y8ZuZxmpYlbvbO+091Uivl3wQ1MYUcaxfoUboHvLPK8wiQsGlaFk6g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798660229;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=uh+DcsVtA13U8j/QmwE6ckjcDoOcp6IFv5u0A1k9Xno=;
	b=wkXxoQ48NDePddaqUpUOPUlb5bbeE0IBknKn2IGwpmxeU0w9gtQkfXX7YYGNRUPtThbR
	 W5UAvZHGTjHi1ADevI+sXI8nMX/A7o631B2jMQ+B+rT3oD14QabTcHHjaiIYjlZjI7QCZ
	 mi9BV+RVn3+ZFdDj2GhReEcC800vZYGcRQ28/aEZDGNuPG1hr42pQXewoliAs4swBv7np
	 d0q7JhT9wlZqsYKq5+Lxdv4bVFGp+11/CkZGR+EpcWkwhYhGY3xdB1zkhqLPoCJUf9F1T
	 6YHCJBDP951vU7FgynCjSXSPgAVc99kIIm0f6SCGfQNhhLpDDT9x8IPJtCvbkC1av3g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=GY1MU+z+;
	arc=none smtp.remote-ip=209.85.219.49
Received: from mail-qv1-f49.google.com (mail-qv1-f49.google.com [209.85.219.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 85707606A31F
	for <selinux@vger.kernel.org>; Wed, 30 Dec 2026 19:50:29 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 85707606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=GY1MU+z+
Received: by mail-qv1-f49.google.com with SMTP id 6a1803df08f44-926613a5cf9so26886426d6.2
        for <selinux@vger.kernel.org>; Wed, 30 Dec 2026 11:50:29 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798660228; x=1799265028; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=uh+DcsVtA13U8j/QmwE6ckjcDoOcp6IFv5u0A1k9Xno=;
        b=GY1MU+z+NtI29GtI/CZvsobKj9ZIyXNyQVZ/XtJBp10nYXIJecb8f+Ak3N7mXf7OKV
         5pk9xsSSk3fVmzynRVX6vUq4ux4htfhGxo0MXp87So4Kd55KqpVlC5/gYHnSDM15OM/I
         9vFvMlUTfW4tAOdMlORmn6HuYVkUU3L+iZ9NIiFB8ed8dhamVE1x7EFP/n3TzSiW8kOj
         f96OCe/CEom8NyYQtvyz6dEKisjmFF5ysiqmogGw1Pf8WQjxLbbjLgXRWMvd7xk0WgW+
         ump4bykBXb51BwrQKCiTld45vulFncEK0lMAxbFr7PYSKap1KhInur9w2LuugrKtjMKV
         ZYEA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798660228; x=1799265028;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=uh+DcsVtA13U8j/QmwE6ckjcDoOcp6IFv5u0A1k9Xno=;
        b=k1SW4uatgwv2yZeAVRTZjpCVint/fRi1hUVZIO8Rlmk8Stav90zyzs3sTvLYklSFun
         vniu5o1gHy7jicBBr/IoeviHygW0ArEv7bqlwRcp4ZXldtOcE4c+TTvWmKGfBuijGsxB
         SL/Z4oj1dbmpPm8Dta/SOkdHB5K4L1TVkS+IdnpkLQvzv7mVfhkMk4wzo0833MAs65JK
         SIOzNoWzJD2JTe/T+Xcj3QllnE4VjaMfdyzu/uZSEsL5IQVWnFYLPCdOu5s+x1KiK/mC
         Uz19f01Vx9JCD1UjJ0zZCWozD7RHWSw3icTwqZuYUoBi9zYVoJxtTvE20Q00QE2KJsqb
         2+EQ==
X-Gm-Message-State: AB4q+uFGWq3M+yZo1NpCfWeLB1qJ+/7A3n7T6DLvN/rW2YeJZRlXiJsH
	QXxIqjOEONFJDcx2l+9OJ5r+y0Kamo1p3IrufymjNWaYYkLfc9x7NVcvPtcSHUWA
X-Gm-Gg: AZFdTZc8+ZqD15bnpWjvHRzC1T6DRCGZHqFIpxxi7LF6v9+PwIzf82Hrsv1QqpuzNLy
	XfRq9HpUXSRLZQCFjBanVvYhnmoIRf4ysGHkEYYn3TLYePl8aOXl/DaJirCvy2ByKgjiHKaRozf
	X3sJKY8M8EtUT3q+DogKtQrjhPM9UlQWG0OGRQb78gU7R5vhyuzuYC5Z7hKeTqJB4I+dNBRIvpr
	vtIgtONo/utz4IJAe9qBnkVoB9s4WpL/9KSxu70L0s/IgSBQy0ig51BKUDYhAbYX86H8eDF0hk8
	eI80hmYL9638YETPBGwmeH1aAqtYbLkP9wCl7LlxwnLL084GmK1llbSpuULnI0H6exSRF8K69sW
	wET51SMA95QVx8ySp8kYYnpyZCIx43SAHmL4p/RBKpgdd/NZc5fTKsE0VFHEKUphtsC3lODgfwr
	zoBZkTHUzcs58mP7qvkxZCDWfWxh6qDhLWfhK57DE5Tygj92WRqq5g8cXajPBmAa4aMZM4rvQOV
	rJYIFYkb6Fl1NkVl9TvAwBGS1KdLXgjKDH1oD8AyFwUCzWCdH+wrhJ48aaJjlOeVVCKa3PQn3U3
	ENCZBuyWjcTWFlWVAvXLbjrGJfjAMvl5CItZ4p2VLrjtEn0DKcuWygw8iCCNrWW1a5bQCwYoGHo
	6s7g9B9F1x12gKq7daL+AlspmeUHLxZn4c8XyqEcCXM5JjQUZHhf2vmvrkmiAc2QxUo9tDsUW1n
	Pi1rGfUj8MaXLvCaZxl2LWIVafY152iJZa/FRT57IxtAt16gKhSkBRyoTmMh/QdEHg2+jkSgdMK
	cOe6Nlhtx9WbNERTw==
X-Received: by 2002:ad4:5ece:0:b0:924:9032:1b4d with SMTP id 6a1803df08f44-9249fe48284mr494090226d6.28.1798660228466;
        Wed, 30 Dec 2026 11:50:28 -0800 (PST)
Received: from fedora (ec2-52-70-167-183.compute-1.amazonaws.com. [52.70.167.183])
        by smtp.gmail.com with ESMTPSA id 6a1803df08f44-9248314a9basm269284746d6.21.2026.12.30.11.50.28
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 30 Dec 2026 11:50:28 -0800 (PST)
From: Stephen Smalley <stephen.smalley.work@gmail.com>
To: selinux@vger.kernel.org
Cc: plautrba@redhat.com,
	omosnacek@gmail.com,
	jason@perfinion.com,
	jwcart2@gmail.com,
	cathy.hu@suse.com,
	Stephen Smalley <stephen.smalley.work@gmail.com>
Subject: [PATCH 12/37] libsemanage: do not fail a commit that is made for what it leaves behind
Date: Wed, 30 Dec 2026 14:47:42 -0500
Message-ID: <20261230194807.4107545-13-stephen.smalley.work@gmail.com>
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

semanage_commit() returned -1 in two cases in which the commit was
made, with its store active, its files installed, its policy loaded
and its commit number: when the store of before could not be deleted
(without save-previous), and when the sandbox or the directory that
the files are installed from could not be removed at the end.

The caller takes that for a transaction that failed and may run it
again or undo something of its own.  Since commit 78c43e679964
("libsemanage: send login mapping audit records at commit") the audit
records of the login mappings also go by the result: they said
res=failed for mappings that are in force.

Return the commit number in both cases, and report what could not be
removed as a warning that says that the commit is made.  The next
commit removes a store of before that is still there before it
changes anything, and the next transaction removes the other two when
it begins, or reports that and does not begin.

The return value in these two cases is older than the commit named
below, which is the one that made more depend on it.

The test for stale kernel policies makes the removal of each of the
two directories fail for a commit, which succeeds, and makes two more
commits afterwards.

Fixes: 78c43e679964 ("libsemanage: send login mapping audit records at commit")
Signed-off-by: Stephen Smalley <stephen.smalley.work@gmail.com>
---
 libsemanage/src/direct_api.c                  |  7 ++--
 libsemanage/src/semanage_store.c              | 14 ++++----
 .../regression/test_stale_kernel_policy.c     | 34 +++++++++++++++++++
 3 files changed, 47 insertions(+), 8 deletions(-)

diff --git a/libsemanage/src/direct_api.c b/libsemanage/src/direct_api.c
index f7aba7aa89bf..6436173e4647 100644
--- a/libsemanage/src/direct_api.c
+++ b/libsemanage/src/direct_api.c
@@ -2080,8 +2080,11 @@ cleanup:
 			sh->dbase[i].dtable->drop_cache(sh->dbase[i].dbase);
 	}
 
-	if (semanage_remove_tmps(sh) != 0)
-		retval = -1;
+	/* A commit that was made is not one that failed because of what it
+	 * has left behind: the next transaction removes that when it
+	 * begins, or does not begin. */
+	if (semanage_remove_tmps(sh) != 0 && retval >= 0)
+		WARN(sh, "The commit is made all the same.");
 
 	semanage_release_trans_lock(sh);
 	umask(mask);
diff --git a/libsemanage/src/semanage_store.c b/libsemanage/src/semanage_store.c
index c4ab4a33c25c..f0bee39bf88d 100644
--- a/libsemanage/src/semanage_store.c
+++ b/libsemanage/src/semanage_store.c
@@ -3448,14 +3448,16 @@ static int semanage_commit_sandbox(semanage_handle_t *sh)
 	/* the kept files are of no use any more */
 	(void)semanage_forget_final(sh);
 
+	/* The commit is made: the store, the installed files and the policy
+	 * that is loaded are those of the transaction.  What is left of the
+	 * store of before does not make it fail, and the next commit
+	 * removes that before it changes anything. */
 	if (!sh->conf->save_previous) {
 		int errsv = errno;
-		if (semanage_remove_directory(backup) != 0) {
-			ERR(sh, "Could not delete previous directory %s.",
-			    backup);
-			retval = -1;
-			goto cleanup;
-		}
+		if (semanage_remove_directory(backup) != 0)
+			WARN(sh,
+			     "Could not delete previous directory %s.  The commit is made all the same.",
+			     backup);
 		errno = errsv;
 	}
 
diff --git a/libsemanage/tests/regression/test_stale_kernel_policy.c b/libsemanage/tests/regression/test_stale_kernel_policy.c
index 1feb10eb9a3a..8f00b5da1a7b 100644
--- a/libsemanage/tests/regression/test_stale_kernel_policy.c
+++ b/libsemanage/tests/regression/test_stale_kernel_policy.c
@@ -43,6 +43,8 @@ static FILE *test_fopen(const char *path, const char *mode);
 static int test_linkat(int olddirfd, const char *oldpath, int newdirfd,
 		       const char *newpath, int flags);
 static int test_unlink(const char *path);
+static int test_rmdir(const char *path);
+#define rmdir test_rmdir
 #define readdir test_readdir
 #define fopen test_fopen
 #define linkat test_linkat
@@ -52,6 +54,7 @@ static int test_unlink(const char *path);
 #undef fopen
 #undef linkat
 #undef unlink
+#undef rmdir
 
 #define STORE "test"
 #define POLICY_DIR "etc/selinux/" STORE "/policy"
@@ -246,6 +249,7 @@ static int fail_unlink; /* nor can this one be removed once it is kept */
 static int fail_record; /* an error at this removal of the record, once */
 static bool fail_record_on; /* and at each one after it */
 static int fail_link; /* nor can this one be put back */
+static const char *fail_rmdir; /* this directory cannot be removed */
 
 static bool is_policy_dir(int fd)
 {
@@ -326,6 +330,17 @@ static int test_unlink(const char *path)
 	return unlink(path);
 }
 
+static int test_rmdir(const char *path)
+{
+	size_t len = strlen(path), flen = fail_rmdir ? strlen(fail_rmdir) : 0;
+
+	if (flen && len >= flen && !strcmp(path + len - flen, fail_rmdir)) {
+		errno = EBUSY;
+		return -1;
+	}
+	return rmdir(path);
+}
+
 /* Whether a message with this text was written. */
 static bool has_message(const char *text)
 {
@@ -745,6 +760,25 @@ int main(void)
 	assert(run(root, 0, -1, BOOLEAN_ON));
 	assert(same_file(LOADED, policy_vers(max)));
 
+	/*
+	 * What a commit leaves behind when it is made cannot be removed: the
+	 * store of before, or the directory that the files were installed
+	 * from.  The commit is made all the same, and says so.
+	 */
+	assert(unlink(MESSAGES) == 0);
+	fail_rmdir = "/var/lib/selinux/" STORE "/previous";
+	assert(run(root, 0, -1, BOOLEAN_OFF));
+	assert(has_message("The commit is made all the same."));
+	assert(unlink(MESSAGES) == 0);
+	fail_rmdir = "/var/lib/selinux/final/" STORE;
+	assert(run(root, 0, -1, BOOLEAN_ON));
+	assert(has_message("The commit is made all the same."));
+	fail_rmdir = NULL;
+	assert(!exists(SAVED));
+	assert(same_file(LOADED, policy_vers(max)));
+	assert(run(root, 0, -1, BOOLEAN_OFF));
+	assert(run(root, 0, -1, BOOLEAN_ON));
+
 	/*
 	 * A process keeps the paths of its first handle, so a second handle
 	 * with a lower policy-version installs a policy of that version
-- 
2.56.1

