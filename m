Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.222.173
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798660238;
	b=BET+xVqZe8Qyea1V3LivF23nQPz0xI8pbFuaWB6XJl9BHXwGVFMZqe0zv7Mwb5ACMJ6g
	 VsYlS50blHry8CjR9hpaqyRuI1fGRrWNiKkOUvFx1TAIebGlFZqUEFwkq4+7MHqRPPnOK
	 wOmgTQ584tOZ6PGF9Gq6heSQ8rgEoGcjCms2MdfsD5kdkdGFeJ+TcKEstwf8N4CdwukMn
	 Ng4ifiT3gDPGDszfHvxMI+LPrLVzh+Py3foUOsGIvBUwW4lCXz0LhbESwlkmatEMwt9bc
	 5u/mz/uYQ+1g41JogHrQ10e82j2S7/2k7hhugSWdgS+A/+r8U0oPquzQjeLHy5nYxog==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798660238;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=9TrfvK6eX+SEBNtZtHGCsIcJ4taxwKWAHVVG0W+uI4g=;
	b=C8JkHSlPtji/E3ZLKhSXYFaZK0fpgQoAhVoG0KKa0UeLk5jUXDK+Rqpj0K5Z5pQ87v64
	 BMAOI4xuEIU+6Eas9DeSZbctWAxLR/ZersSMiVtLwq1Qv73FhYYIffY/8PoK47qZp579P
	 b71Kk/OFhn/cusXZKphMGnX8OvOAoWa1GUX/pfJrN6xkh1trzfX9HVkdulfwj49Nf9cmH
	 jv2D7O4UGlz7Gm8xm+j5JkaTYCgL/oTKsY7VUPmse9peBI5Thw8fE44I549pmFa5d8AIm
	 2v2eZys3i1MsOEWw2CTxx0OtQWzFnOFJtoAPJ5Rr6e24RpKyttkTt7nNL3spHIEDcUw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=PWP716WY;
	arc=none smtp.remote-ip=209.85.222.173
Received: from mail-qk1-f173.google.com (mail-qk1-f173.google.com [209.85.222.173])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1248E606A690
	for <selinux@vger.kernel.org>; Wed, 30 Dec 2026 19:50:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1248E606A690
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=PWP716WY
Received: by mail-qk1-f173.google.com with SMTP id af79cd13be357-94c91e29ebaso1002038985a.0
        for <selinux@vger.kernel.org>; Wed, 30 Dec 2026 11:50:37 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798660237; x=1799265037; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=9TrfvK6eX+SEBNtZtHGCsIcJ4taxwKWAHVVG0W+uI4g=;
        b=PWP716WYL1uGIKzKRRaHvB4haWJuOXGPdC1CfiHxVOW1MI6i01ePcI2P8DfExx5Bcx
         udo8uE121oebk03yPjS+VOHQ6U3/hyzqJUrezAZyH6sP0jlbMjKle8MzignjQBdbBnag
         HEok1eHs6euK4jITsE+7oP3vZqbGC9tnIhWqvY//5P+frdaMEeeRSTzFF2JkntfrsoQQ
         XB1eyBhyKUfQwyFEPSUg3+lZfHNTXlZWGFuKCrEVanyAhfYfCUsM//z/yzjpGDOXA75q
         KYoDqEeARnqlRI567aH3N25G7qElIe6sUeZ6FEWw+gCVCw7N5T5lTOa96dAMWCo3/oeT
         gYUQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798660237; x=1799265037;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=9TrfvK6eX+SEBNtZtHGCsIcJ4taxwKWAHVVG0W+uI4g=;
        b=ec0NdTAvCoO5OWEu8pO0lzNLh7fumIIDnCddPNT245SxZsbH/AN8MY9fbsd8wsWxzp
         59R81Qp/i30JJktWhn5lQsOrvJd8OeIKXhrYY7x2NDOFIreRMCAL3+p53HuFkMXMFPJK
         0rm6luUF2QEBHX7r5jmDuYlCGBlA2mxuKvipqE7yemF+jvRwb2xMYDQdgPu0//56Lran
         SB5a58XnxBjLnVmmN4gkkKpMiW5LoWrQCMAWJwEWbaAVPBZrn94u3I9qvWN3XgCSGGG1
         KLDlYBeBxNKaHr8n6DTv/R89C8CgvCLO9IoLrBbd83+8rfnO/msuqVGzsSFmDkxv4Aki
         wILQ==
X-Gm-Message-State: AB4q+uEft4TJ7cHZXkhanBVYtj1x7NyWZ03uQdWrJ27W7ei1R9GDWPPk
	/Wqc9MlA8ijCaWrlV6HkiYw6L9ZTlwoD632h7hpH+P1FMuk6PkHAOtLboKN+vJgj
X-Gm-Gg: AZFdTZckzsnQoAf20iwsrQ8gkCD5yWmJDXcxAuCqQGmU/ioRSTZJDBAuHmG5VAx/1nY
	EOZk4puvoIGhK7EAzdI6EXQGiGIaTM1l2a0EFoIrJkfCBxPqsYlNkFcGigJysdXb6qg82RcUiFR
	Wn4ZFpKtFVf/NmUSRDv860z1iDrD0TuYFANeX/vpA6V0qsnNGG301ZuwWNmMu/+eImKrubLawgS
	esaf7lBw8NumwWuJsFgxI2OXMQ30DOYI+FybFBmX2Q0HJzodgT7MjMmztXW7lmHzfA8Y1RtmA5s
	VM8YJCVWgatmjWsXIYL/oWvtbkOPxN9vi/8qPFRHg9l2nX4A9jDzNCeWvLA/AFdfMMQKKV0Vf+e
	CQtRLfcS6qVFkEAhT6/ADdaMg1cQcXWHxX+/qQhdNBtWbK78JJ6WT3a8gGZJnYAhqAEVVXwySPz
	m8W3hU7AJLR3n4qPkWSbQPR0FAbFbMksp6BoFmw6VUVQULHUDf2Q9WcmeZRnBupHWa9D1WrGOI6
	H/C04mxtBrE2lbO+WoZpyXJGImqg5cwsoV59qoJqEMIxU1A0InB7NgsYfvx/nTkaMgHR7pNWIDt
	6Ukg7nnRHVQV2tXP3FRVZ5XET1plPwnUjULgA8OLgnSx2IWidcdTl1E2tbOLJLnL1W0Bft7eX4g
	9OyngbveYSbzRkwd7QNpNruMm2jLQXnwG6+qt+CWox5N2yv8UPXN0NjjI8g23WxH0mHwY46WGzy
	iCiYOInYNwr4/7u+MJPRYYZsk+B/2moUeCCKFgyTuc3Pec27Zrr7/WaCtfHB3aedLseWRo
X-Received: by 2002:a05:620a:400d:b0:94e:550a:f98 with SMTP id af79cd13be357-9562c5d0624mr4820445085a.60.1798660236812;
        Wed, 30 Dec 2026 11:50:36 -0800 (PST)
Received: from fedora (ec2-52-70-167-183.compute-1.amazonaws.com. [52.70.167.183])
        by smtp.gmail.com with ESMTPSA id 6a1803df08f44-9248314a9basm269284746d6.21.2026.12.30.11.50.36
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 30 Dec 2026 11:50:36 -0800 (PST)
From: Stephen Smalley <stephen.smalley.work@gmail.com>
To: selinux@vger.kernel.org
Cc: plautrba@redhat.com,
	omosnacek@gmail.com,
	jason@perfinion.com,
	jwcart2@gmail.com,
	cathy.hu@suse.com,
	Stephen Smalley <stephen.smalley.work@gmail.com>
Subject: [PATCH 26/37] libsemanage: begin a transaction even if the previous policy cannot be reloaded
Date: Wed, 30 Dec 2026 14:47:56 -0500
Message-ID: <20261230194807.4107545-27-stephen.smalley.work@gmail.com>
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

Since commit aa12739daa16, a transaction begins by recovering from
an earlier failed commit: it restores the previous store and the
previously installed files, and reloads the previous policy.  If any
of that failed, the transaction did not begin.

When the kernel refuses every policy load, as it does once
secure_mode_policyload is set, that reload fails every time.  So
after a single commit had failed because of it, no transaction could
begin until the next boot.  That included the established workaround
for this situation, a commit without a reload such as semodule -n -B:
semodule, setsebool and semanage disabled the reload only just before
the commit, after the transaction had begun, and other callers can
be expected to do the same.  With 3.12.1 and earlier that commit
succeeded.

Let the transaction begin when the store and the files have been
restored and only the reload of the previous policy failed.  Report
it as a warning rather than an error:

    An earlier commit failed.  The store and the installed files in
    /etc/selinux/<store> have been restored to their state before
    that commit, but the previous policy could not be reloaded.
    Continuing with this transaction.  If the policy cannot be loaded
    at all, commit without reloading it, for example with semodule
    -n; the installed policy is then loaded by load_policy or at the
    next boot.

The record of the kept files remains until that transaction commits,
so that the next transaction retries the reload if this one does not
commit.  The commit checks the files once more, without reloading,
and removes the record before it saves the files for its own use:
the policy that it installs is the next one to be loaded, or is not
to be loaded at all.  If that commit fails, it leaves the same state
as any other failed commit.

A transaction still does not begin when the previous store or the
previous files could not be restored.

So, with every load refused, a commit that reloads the policy fails
as the first one did, leaving the previous files installed, and a
commit that does not reload it succeeds, whether the caller disabled
the reload before or after beginning the transaction.  A caller that
disables it before, as the tools now do, does not trigger a reload
attempt at all.

The test with a load_policy that refuses every load covers both
kinds of callers and a transaction that is not committed.  The
semodule -n and semanage -N tests now count the runs of load_policy,
since those transactions begin even without the change to the tools.

Fixes: aa12739daa16 ("libsemanage: put the installed files back when a commit fails")
Signed-off-by: Stephen Smalley <stephen.smalley.work@gmail.com>
---
 libsemanage/src/semanage_store.c              | 49 ++++++++++-----
 .../tests/regression/test_failed_install.c    | 60 +++++++++++++++----
 .../tests/test_semodule_noreload.sh           |  8 +--
 python/semanage/test-import-deletions.py      | 14 ++++-
 4 files changed, 97 insertions(+), 34 deletions(-)

diff --git a/libsemanage/src/semanage_store.c b/libsemanage/src/semanage_store.c
index 63de9393b8ec..be773cde8d0c 100644
--- a/libsemanage/src/semanage_store.c
+++ b/libsemanage/src/semanage_store.c
@@ -2820,6 +2820,9 @@ static int semanage_keep_final(semanage_handle_t *sh, const char *dst,
 	return 0;
 }
 
+static int semanage_restore_final(semanage_handle_t *sh,
+				  const struct semanage_prev *prev, bool load);
+
 /* Keep the installed version of every file that the commit installs, to
  * undo an install that fails: a link to the file, or a note that there is
  * none.  The kernel policies with a higher version than the one that the
@@ -2842,11 +2845,17 @@ static int semanage_save_final(semanage_handle_t *sh, const bool *exists,
 	int i, n;
 
 	/* semanage_recover_final() has put back what a commit had left when
-	 * the transaction began, or the transaction did not begin */
+	 * the transaction began, or the transaction did not begin.  If only
+	 * reloading the previous policy failed, the files have been restored
+	 * and their record is still there: this commit continues from them,
+	 * and the policy that it installs is the next one to load.  Check
+	 * the files once more, without reloading. */
 	switch (semanage_prev_read(sh, prev)) {
 	case 0:
 		break;
 	case 1:
+		if (semanage_restore_final(sh, prev, false) == 0)
+			break;
 		errno = EBUSY;
 		ERR(sh,
 		    "The files that were installed before a commit that failed are still to be put back.");
@@ -2980,7 +2989,8 @@ static int semanage_put_back_final(semanage_handle_t *sh, const char *suffix)
  * version that the commit has removed are put back as well.  The policy is
  * loaded if it is one of these files and if every file is the one of
  * before: a handle that does not load the policy puts the files back
- * without it, which is all that a commit of its own does.
+ * without it, which is all that a commit of its own does.  So does a
+ * caller that has another policy to load, without @load.
  *
  * Return 0 if the installed files are those of before the commit, the
  * policy was loaded as before, and the kept files and their record were
@@ -2992,7 +3002,7 @@ static int semanage_put_back_final(semanage_handle_t *sh, const char *suffix)
  * without it.
  */
 static int semanage_restore_final(semanage_handle_t *sh,
-				  const struct semanage_prev *prev)
+				  const struct semanage_prev *prev, bool load)
 {
 	const char *toplevel = semanage_final_path(SEMANAGE_FINAL_SELINUX,
 						   SEMANAGE_FINAL_TOPLEVEL);
@@ -3050,7 +3060,7 @@ static int semanage_restore_final(semanage_handle_t *sh,
 	/* One of the policies with a higher version is the one to load.
 	 * Every file is back when it is loaded: that it cannot be loaded is
 	 * then all that is left, and the caller says so. */
-	if (status == 0 && sh->do_reload &&
+	if (status == 0 && load && sh->do_reload &&
 	    (prev->file[SEMANAGE_KERNEL] == PREV_KEPT || prev->num_higher) &&
 	    semanage_load_final(sh) != 0)
 		return 1;
@@ -3314,10 +3324,17 @@ static int semanage_recover_store(semanage_handle_t *sh,
  * could not undo itself.  The record of the kept files says that there was
  * one, see semanage_save_final(): its store is not the active one any
  * more, and the files that it has installed go.  Return 0 if the store and
- * the installed files are those of the last commit that was made, and the
- * policy of that commit is loaded if this handle loads one.  Return -1 if
- * they are not, if that cannot be told, or if only that policy could not
- * be loaded: the transaction must not begin then.
+ * the installed files are those of the last commit that was made, and -1
+ * if they are not or if that cannot be told: the transaction must not
+ * begin then.
+ *
+ * The previous policy is reloaded as well, if this handle reloads the
+ * policy.  The transaction begins even if that reload fails, as it does
+ * when the kernel refuses every load: the policy of its own commit is the
+ * next one to load, or is not to be loaded at all, and callers such as
+ * semodule -n only say so after the transaction has begun.  The record
+ * stays until that commit, see semanage_save_final(), so that the next
+ * transaction retries the reload if this one is not committed.
  */
 int semanage_recover_final(semanage_handle_t *sh)
 {
@@ -3334,22 +3351,22 @@ int semanage_recover_final(semanage_handle_t *sh)
 		if (status == 0) {
 			status = semanage_recover_store(sh, &prev);
 			if (status == 0)
-				status = semanage_restore_final(sh, &prev);
+				status =
+					semanage_restore_final(sh, &prev, true);
 			semanage_release_active_lock(sh);
 		}
 	}
 	if (status > 0) {
 		/* The store and the files are back and only the policy of
 		 * before is not loaded, as when the kernel refuses every
-		 * load.  A transaction that does not load the policy
-		 * completes this, and one that loads it never begins. */
+		 * load. */
 		errsv = errno;
 		errno = 0;
-		ERR(sh,
-		    "An earlier commit failed.  The store and the installed files in %s have been restored to their state before that commit, but the previous policy could not be reloaded.  Run a transaction that does not reload the policy, such as semodule -n -B, to complete the recovery; the installed policy is then loaded by load_policy or at the next boot.",
-		    top);
+		WARN(sh,
+		     "An earlier commit failed.  The store and the installed files in %s have been restored to their state before that commit, but the previous policy could not be reloaded.  Continuing with this transaction.  If the policy cannot be loaded at all, commit without reloading it, for example with semodule -n; the installed policy is then loaded by load_policy or at the next boot.",
+		     top);
 		errno = errsv;
-		return -1;
+		return 0;
 	}
 	if (status < 0) {
 		ERR(sh,
@@ -3523,7 +3540,7 @@ static int semanage_commit_sandbox(semanage_handle_t *sh)
 			ERR(sh, "Error while renaming %s back to %s.", backup,
 			    active);
 		else if (semanage_prev_read(sh, &prev) == 1)
-			back = semanage_restore_final(sh, &prev);
+			back = semanage_restore_final(sh, &prev, true);
 		if (back == 0)
 			undo = false;
 		else if (back > 0) {
diff --git a/libsemanage/tests/regression/test_failed_install.c b/libsemanage/tests/regression/test_failed_install.c
index 7fa3d9c36f80..1e955a4d189c 100644
--- a/libsemanage/tests/regression/test_failed_install.c
+++ b/libsemanage/tests/regression/test_failed_install.c
@@ -1247,10 +1247,11 @@ static void test_by_hand(bool stays)
 /* load_policy refuses every load, as the kernel does once
  * secure_mode_policyload is set.  The commit fails, the store and the files
  * of before are back, and the policy of before cannot be loaded again: that
- * is all that is left, and no transaction that loads the policy begins.
- * The commit and the next transaction say so, and nothing of what is done
- * by hand where the files are not back.  They name the transaction that
- * begins, and it is made. */
+ * is all that is left.  The commit and the next transaction say so, and
+ * nothing of what is done by hand where the files are not back.  That
+ * transaction begins all the same.  Its commit fails as the first one if it
+ * loads the policy, and is made if it does not, whether the caller has said
+ * so before the transaction began or only after it. */
 static void test_refused(void)
 {
 	semanage_handle_t *sh;
@@ -1274,25 +1275,61 @@ static void test_refused(void)
 	check(count_modules() == 1, "the store: ", "its modules changed");
 	check_installed();
 
+	/* The next transaction begins all the same, as it did before the
+	 * files were put back: it tries the load again and says what is
+	 * left.  It is not committed, so the record stays for the next one. */
+	before = runs();
 	told[0] = '\0';
 	listening = true;
 	begins = can_begin();
 	listening = false;
-	check(!begins,
-	      "a transaction begins: ", "the policy of before is not loaded");
+	check(begins, "a transaction: ",
+	      "does not begin while only the policy of before is not loaded");
+	check(runs() == before + 1,
+	      "that transaction: ", "does not try the load once");
 	check(strstr(told, "but the previous policy could not be reloaded") &&
+		      strstr(told, "Continuing with this transaction") &&
 		      !strstr(told, "could not be put back") &&
 		      !strstr(told, "by hand"),
 	      "the messages: ", "do not say that only the policy is left");
-	check(strstr(told, "does not reload the policy") &&
-		      strstr(told, "semodule -n -B"),
-	      "the messages: ", "do not name a transaction without a load");
+	check(strstr(told, "commit without reloading it") &&
+		      strstr(told, "semodule -n"),
+	      "the messages: ", "do not name a commit without a load");
+	check(access(RECORD, F_OK) == 0,
+	      "the record of the files of before: ", "removed");
+	check_installed();
+	if (failures)
+		return;
+
+	/* A commit that loads the policy fails as the first one did, and
+	 * the files of before are still the installed ones. */
+	rejected_commit();
+	check(count_modules() == 1, "the store: ", "its modules changed");
+	check(access(RECORD, F_OK) == 0,
+	      "the record of the files of before: ", "removed");
 	check_installed();
+
+	/* The load is turned off when the transaction has begun, as
+	 * semodule -n and others have always done it: the commit is made,
+	 * and it loads nothing. */
+	before = runs();
+	sh = begin();
+	semanage_set_reload(sh, 0);
+	semanage_set_rebuild(sh, 1);
+	check(commit(sh) >= 0,
+	      "the commit without a load, said after it began: ", "fails");
+	check(runs() == before + 1,
+	      "the commit without a load, said after it began: ", "loads");
+	check(access(SAVED, F_OK) != 0 && errno == ENOENT,
+	      "that commit: ", "leaves the files of before");
+	check(count_modules() == 1, "the store: ", "its modules changed");
+	check_subs(OLD_SUBS);
 	if (failures)
 		return;
 
-	/* That transaction: it has nothing to load when it begins, and
-	 * its commit loads nothing either. */
+	/* And turned off before it begins: that transaction has nothing to
+	 * load when it begins either. */
+	rejected_commit();
 	before = runs();
 	sh = connect_store();
 	semanage_set_reload(sh, 0);
@@ -1305,7 +1342,6 @@ static void test_refused(void)
 	}
 	check(access(SAVED, F_OK) != 0 && errno == ENOENT,
 	      "that transaction: ", "leaves the files of before");
-	check_installed();
 	semanage_set_rebuild(sh, 1);
 	check(commit(sh) >= 0, "the commit without a load: ", "fails");
 	check(runs() == before, "the commit without a load: ", "loads");
diff --git a/policycoreutils/tests/test_semodule_noreload.sh b/policycoreutils/tests/test_semodule_noreload.sh
index d050830c8eee..f1237858733e 100644
--- a/policycoreutils/tests/test_semodule_noreload.sh
+++ b/policycoreutils/tests/test_semodule_noreload.sh
@@ -2,10 +2,10 @@
 #
 # semodule -n must not load a policy at any point of the transaction.
 # Beginning a transaction recovers from an earlier failed commit, which
-# reloads the previous policy.  When every load is refused, as happens
-# once secure_mode_policyload is set, a transaction with -n is the one
-# that can still proceed: the libsemanage message says so.  It did not
-# begin, because -n was passed to the library only just before the commit.
+# reloads the previous policy.  With -n no reload must be attempted then
+# either: the option used to be passed to the library only just before
+# the commit.  When every load is refused, as happens once
+# secure_mode_policyload is set, a transaction with -n still succeeds.
 #
 set -eu
 
diff --git a/python/semanage/test-import-deletions.py b/python/semanage/test-import-deletions.py
index 1497234cd286..8fbff12539ff 100755
--- a/python/semanage/test-import-deletions.py
+++ b/python/semanage/test-import-deletions.py
@@ -815,8 +815,8 @@ class ImportDeletionsTests(unittest.TestCase):
         # secure_mode_policyload is set. A commit fails, and the policy of
         # before cannot be loaded again either: libsemanage leaves that to
         # the next transaction, which undoes the commit when it begins. A
-        # transaction of semanage -N loads no policy for that either, and
-        # so it is the one that can still be made.
+        # transaction of semanage -N loads no policy for that either: it
+        # does not try, and it is made.
         loader = os.path.join(self.root, "load.sh")
         with open(loader) as f:
             saved = f.read()
@@ -826,8 +826,16 @@ class ImportDeletionsTests(unittest.TestCase):
                 f.write(saved)
 
         self.addCleanup(put_loader_back)
+        runs = os.path.join(self.root, "runs")
+        self.addCleanup(lambda: os.path.exists(runs) and os.unlink(runs))
         with open(loader, "w") as f:
+            f.write("echo run >> %s\n" % runs)
             f.write("exit 1\n")
+
+        def loads():
+            with open(runs) as f:
+                return len(f.readlines())
+
         selinux = seobject.selinux
         system = selinux.selinux_policy_root()
         if system:
@@ -847,8 +855,10 @@ class ImportDeletionsTests(unittest.TestCase):
         self.assertTrue(os.path.exists(record))
 
         # with -N
+        tried = loads()
         self.assertEqual(self.do_import(OPT, self.specs), [["/opt(/.*)?"]])
         self.assertFalse(os.path.exists(record))
+        self.assertEqual(loads(), tried)
 
     def test_restoring_cannot_start(self):
         # The transaction that puts back cannot begin: the import still
-- 
2.56.1

