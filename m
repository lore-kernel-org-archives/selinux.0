Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.222.176
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798492159;
	b=RGrEPAuC083aG+aPiiZFDVJru9DhYbUd2gqDzQLIzbcx3lUcOgx/Rghuw61F4AMkZ2wJ
	 TSBRWfS/XECT02zUODmnQNUikRxPyZFTIt0cc4D/vM27lPNW/y2/eyL5+uNXHrEI9Ye3A
	 dOxLm6MH+bqXvbS4MHaWlcFSH7tSp6kCZm9Kejh72TN0l3tQqKztyU/KYFeGT68GzAVt1
	 4RenNjwT/7qp5ryZCa1ot7ErQ1HD3OT7i6sMUQevOVOpVLbeJ8PvL5mlSlo6U3OAQ8oZ/
	 z11X9bdA9h9403dcjqt8wwPsSZI3nsVm4cK1/NSIWpRSdJoc2l42GiOpTEr7VceCPrA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798492159;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=ImfCMb5qed94jhg08jT54JFKGJYFFXopUNKgShxz/ds=;
	b=lDw5gYJSSEniA1RinApTTCEZRCyLhmws2RiQg9YtKIN5Pz5RgGsZUxvoAp1v4dUgyQ77
	 bDIlBw++uKY9hNYvVREhoqEWujItzHS0XcO+qSTarkVY8EXLq3roH05dtIxoYowjv2KJg
	 Uyq5nkrn7Vod+wh7fHsEVqkeUBZbFAJD3/qoYCI5uKzIk8yjIk7NW8eQHVj41ducgF1Uz
	 PhitmgxnSo4HSK0YaPBZcWQLfpsxvgNx3TMDfVvSrvSZj8fQ5+Z6JIAORJaFRnKaDmDwB
	 YLDCwz3qSRIimf86OjDJRd4WoGvOvUBScT2sFd633W3PEwj5eh9z3bbft8OYFMVlcPg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=nYhjxtRg;
	arc=none smtp.remote-ip=209.85.222.176
Received: from mail-qk1-f176.google.com (mail-qk1-f176.google.com [209.85.222.176])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4CEC4606A68F
	for <selinux@vger.kernel.org>; Mon, 28 Dec 2026 21:09:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4CEC4606A68F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=nYhjxtRg
Received: by mail-qk1-f176.google.com with SMTP id af79cd13be357-94c3441515fso736713185a.0
        for <selinux@vger.kernel.org>; Mon, 28 Dec 2026 13:09:18 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798492157; x=1799096957; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ImfCMb5qed94jhg08jT54JFKGJYFFXopUNKgShxz/ds=;
        b=nYhjxtRgFDY4Fn1R22EO8ZabacwV7Se++lUBmWyAWIOdczG11lm1iQKSTcLDO2spYm
         N5Cf9VJrLKu7daU6FpvU2F0y3HqEK6RNCl6KsEC/Pf+MW19b6Aj5yW7jbLWaTHGfW/yH
         KFrBjTfHHOqJPf/imuDhnhfdhpl5ofQUczE1FXs/hK9SdTM+iCPK14USIHEvnqhGb2pl
         eV2HpucR2B1Zd8paQPLmQl0ciuqeag/ml2CMcG+Yg7kqyZJXIgvcziTVe9FOLXOjdvYt
         CLKlLXL6H+4hi78f2h6weURMUXz+eox2oDeJHdtB5C5gt4H/GgnPcdNQNHC6TJePCc2c
         v8eA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798492157; x=1799096957;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=ImfCMb5qed94jhg08jT54JFKGJYFFXopUNKgShxz/ds=;
        b=ONgCQoeIoz1o6M80UBkAySfWid5rJHRytGq6u1xJqWt4CT9NiMzrbxzdTqMZXJtp/T
         x/FPzDKTbsUSbN2i1y/e/X1gGwLuEC6D6xWhZ871WvqYd2zFMWj7i3ibYQ3rgrKWdZWJ
         VKv0ceZN93D4/JKNKW3z4mpXGVA9VJn7QG9gwcGKJAmdKBwhpt/n3VO9oklQs7wgNKF3
         DgO5CzGpYyUc3/ceFdim4GBw2IFmArMr8nbSftSspfarjcALb+kVafXs8RXNBCGlEMUK
         njY5otyLU9XXB3/eMITsdMa8bNJ/rLwMkUlDJJgti8dPHCR9E0/HyWC6z20DKqa8rLxZ
         URlQ==
X-Gm-Message-State: AB4q+uGJS2kV4kcyQobXsMoo/bzWEBNk0+8pZkGHu2jyeLGvOfCiDBKv
	HUlSo1wWbjE2//lxV8rDb1/L9EJJoJdG4gtD+X0dqNqBUc0hMdZdt+GII4c5uhLm
X-Gm-Gg: AZFdTZe6N/uH/GlrbG6wRfJfTi5sO+YmGI6w6PtLwrRR3ZtNASA36nN40OVPol/wAY4
	r6gQyACg2TLHtancdIP91855nluT5+FYYDxvmPtCt7dwQutvjgF8xoNB9oPP2et6jbcQhYTSTTM
	NcDUwbi6u5y0OptRM1CROVwbIm+3TqJv1nx92IRUWQoF8YNewVbwd3GoMP/UeNb1dvQu4TYOjxg
	+z5EtfDUMz9leSGC76PVBbHcszEPxJpaoEgGc1rkYNLHDzTDgJzsKaiqddmZ9t4F2pdVI0j+xf5
	hBV2R2yxDXxr8gh1NPkHPlHaNHp34OpxNgMFBtDsgSpnJqEwvlfGOq1V7/W8RLSAW3nqUqOW21f
	FGWAD7gdIIkhM0qZnpWRJ1A32s/no6XEXANrCpHFlzs/P6VlqxkQCuEPEmz5j48DoVLGhgRJwx4
	BznTCnS9HDGzlqCLIdTquggkLTi3/4sDBl0kodNe8CAzX7oKuvWAVuD8ZkaoodlyT0YJGClVOPL
	CB42Shrs1IWylHrJsng0BNW7SOmTWrpHLKuEqdVMhEWxdCFayQllLoHswYLa18p/Q21AdXEgQgd
	HF4UXvMw5RliujmSm/g48rC7IegOlgXIoDByoQQbrhQ87hJA22MtTDoeqnYVj5ZYr3eYZUfuyGF
	J52G6eJCbU0yyunOaylgVDl15AymYRyEsBgLfQzMxkksjJyu0dOTvukFMM0eqfanQGeNmMnT0/P
	SbwLW0qf0qBOlnAGZMP4vT0b6t2sQd1lmmsPKn7+V8udfgCH/oiLBbaKHKY/qcqsnp0Sa4
X-Received: by 2002:a05:620a:471e:b0:953:d442:5efb with SMTP id af79cd13be357-9562bf08162mr3931470285a.25.1798492156635;
        Mon, 28 Dec 2026 13:09:16 -0800 (PST)
Received: from fedora (ec2-52-70-167-183.compute-1.amazonaws.com. [52.70.167.183])
        by smtp.gmail.com with ESMTPSA id af79cd13be357-951df9f7de6sm2206175685a.26.2026.12.28.13.09.16
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 28 Dec 2026 13:09:16 -0800 (PST)
From: Stephen Smalley <stephen.smalley.work@gmail.com>
To: selinux@vger.kernel.org
Cc: plautrba@redhat.com,
	omosnacek@gmail.com,
	jason@perfinion.com,
	jwcart2@gmail.com,
	cathy.hu@suse.com,
	Stephen Smalley <stephen.smalley.work@gmail.com>
Subject: [PATCH 213/423] libsemanage: put the installed files back when a commit fails
Date: Mon, 28 Dec 2026 16:02:44 -0500
Message-ID: <20261228210648.3758819-213-stephen.smalley.work@gmail.com>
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

When semanage_commit() fails while it installs its files under
/etc/selinux/<store>, or because load_policy fails after that, it
returns -1 and moves the previous module store back into place: the
modules and the local records are those of before.  The installed
files are not.  policy.N, file_contexts, file_contexts.local, their
compiled files and seusers stay as the failed transaction wrote them,
and load_policy is run a second time on that policy.  So the file
contexts and the login mappings that restorecon and the login programs
read are not those of the store, the rejected policy is the one that
is there to be loaded at the next boot, and it is loaded at once when
load_policy fails only the first time.  When one of the files cannot
be copied, the files before it are the new ones and the rest are the
old ones.

To undo the install, semanage_commit_sandbox() calls
semanage_install_final_tmp() again once the store is back.  That call
dates from the time when the files were copied from the store, where
it found the previous ones again.  Since commit e37fa2f63be8
("libsemanage: split final files into /var/lib/selinux/tmp") they are
copied from the final directory under the store root, which holds the
files of the transaction and is not moved back.

Before the store is replaced, keep the installed version of every file
that the commit is going to install, in a directory of its own beside
them, /etc/selinux/<store>/.semanage-prev: a link to the file, so that
it is the file itself with its mode, owner, group, ACL and label, and
a symbolic link stays one.  A file that the commit does not install is
not touched then or later.  A record is written there last, by a
rename: the commit number of the store of before, the one that the
store gets with the commit, and the name of every file that is kept or
that was not there.  A commit that cannot keep the files fails before
it changes anything.

The record is what says whether the commit was made.  It is removed
when the files are installed and the policy is loaded, and the commit
fails if it cannot be removed.  When the install fails and the store
is back, put each kept file back by a link to it under a temporary
name and a rename, remove the files that were not there before, and
run load_policy on the policy of before if that was one of the files.
The kept files and the record are removed when every file is back and
the policy is loaded.

Otherwise they stay, and the commit reports that.  This is also so
when the store of before could not be made the active one again: the
active store is then that of the failed commit, with its commit
number, or there is none.  semanage_begin_transaction() looks for the
record once it has the transaction lock, before it makes the sandbox
or reads an installed file.  A record means that the last commit was
not made, whatever the number of the active store says.  If the active
store has the number of the failed commit, or is missing or an empty
one that was made since, and the previous store has the number of
before, the active one is moved to the sandbox and the previous one
back.  Then the files are put back as above.  If the store of before
is neither the active nor the previous one, if the record cannot be
opened, read or parsed or does not end with its last line, or if a
kept file is missing or is neither a file nor a symbolic link, the
transaction does not begin, nothing is put back or loaded, and the
record stays: a transaction never starts from, and never keeps, the
store or the files that a failed commit has left.  Only a record that
is not there means that nothing is to be put back.

Two cases complete without load_policy.  A store that had no policy
before its first commit has none to load again, so that a first commit
which fails does not leave every later transaction unable to begin.
And a handle that is not to load the policy, as that of semodule -n,
puts the files back without it, like its own commit installs them:
that is the way to get a transaction through where load_policy keeps
failing on the policy of before.

The kept files are in /etc/selinux/<store> because a link needs the
file system of the installed files, which need not be that of the
store root.  While a failed commit is still to be undone, each of them
is a second name of an installed file or of the one that it replaced.
A commit that fails in this way in a store that has no installed files
yet now leaves none, where it left the rejected ones.

The new test makes a commit fail at load_policy, at the last file to
be installed, and at load_policy for the first policy of a store, and
compares every file under /etc/selinux/<store> with those of before:
its contents, that it is the same file, the mode of one that was
changed, an ACL that denies a user where the file system has ACLs, a
symbolic link in the place of a file that the commit installs and one
in the place of a file that it does not, and the policy that
load_policy was last run on.  It also has load_policy remove a kept
file, or take the name that a file is put back by, before it fails,
and damages the record in several ways: no transaction begins then,
and nothing is installed or loaded meanwhile.  Once that is repaired,
the next transaction puts every file back and loads the policy when it
begins.  Last, load_policy moves the previous store away, with and
without making the sandbox name unusable, so that the active store is
that of the failed commit or is missing: no transaction begins until
the previous store is back, and the next one is then made on the store
and the files of before.

Not changed: the directories that the first commit of a store creates
under /etc/selinux/<store> stay.

Reference: ANT-2026-16EGI75G
Fixes: e37fa2f63be8 ("libsemanage: split final files into /var/lib/selinux/tmp")
Signed-off-by: Stephen Smalley <stephen.smalley.work@gmail.com>
---
 libsemanage/src/direct_api.c                  |   7 +
 libsemanage/src/semanage_store.c              | 647 +++++++++++++-
 libsemanage/src/semanage_store.h              |   2 +
 libsemanage/tests/.gitignore                  |   1 +
 libsemanage/tests/Makefile                    |   6 +
 .../tests/regression/test_failed_install.c    | 790 ++++++++++++++++++
 6 files changed, 1416 insertions(+), 37 deletions(-)
 create mode 100644 libsemanage/tests/regression/test_failed_install.c

diff --git a/libsemanage/src/direct_api.c b/libsemanage/src/direct_api.c
index d5e627dacc96..00de8f31e387 100644
--- a/libsemanage/src/direct_api.c
+++ b/libsemanage/src/direct_api.c
@@ -472,6 +472,13 @@ static int semanage_direct_begintrans(semanage_handle_t *sh)
 	if (semanage_get_trans_lock(sh) < 0) {
 		return -1;
 	}
+	/* A commit that failed may not have been able to put back the store
+	 * and all the files that were installed before it.  Do that now,
+	 * with the lock and before anything of this transaction reads the
+	 * store or an installed file, or do not begin. */
+	if (semanage_recover_final(sh) < 0) {
+		goto err_unlock;
+	}
 	if ((semanage_make_sandbox(sh)) < 0) {
 		goto err_unlock;
 	}
diff --git a/libsemanage/src/semanage_store.c b/libsemanage/src/semanage_store.c
index 4fa4941c58f1..756acf454888 100644
--- a/libsemanage/src/semanage_store.c
+++ b/libsemanage/src/semanage_store.c
@@ -1992,6 +1992,41 @@ cleanup:
 	return status;
 }
 
+/* Load the installed policy, unless the store is not the one that the
+ * system uses.  Return 0 on success, -1 on error.
+ */
+static int semanage_load_final(semanage_handle_t *sh)
+{
+	/* This stats what libselinux says the active store is (according to config)
+	 * and what we are installing to, to decide if they are the same store. If
+	 * they are not then we do not reload policy.
+	 */
+	const char *really_active_store = selinux_policy_root();
+	struct stat astore;
+	struct stat istore;
+	const char *storepath = semanage_final_path(SEMANAGE_FINAL_SELINUX,
+						    SEMANAGE_FINAL_TOPLEVEL);
+
+	if (stat(really_active_store, &astore) == 0) {
+		if (stat(storepath, &istore)) {
+			ERR(sh, "Could not stat store path %s.", storepath);
+			return -1;
+		}
+
+		if (!(astore.st_ino == istore.st_ino &&
+		      astore.st_dev == istore.st_dev)) {
+			/* They are not the same store */
+			return 0;
+		}
+	} else if (errno == ENOENT &&
+		   strcmp(really_active_store, storepath) != 0) {
+		errno = 0;
+		return 0;
+	}
+
+	return semanage_reload_policy(sh) ? -1 : 0;
+}
+
 /* Load the contexts of the final tmp into the final selinux directory.
  * Return 0 on success, -3 on error.
  */
@@ -2040,46 +2075,558 @@ static int semanage_install_final_tmp(semanage_handle_t *sh)
 		}
 	}
 
-	if (!sh->do_reload)
-		goto skip_reload;
+	if (sh->do_reload && semanage_load_final(sh) != 0)
+		goto cleanup;
 
-	/* This stats what libselinux says the active store is (according to config)
-	 * and what we are installing to, to decide if they are the same store. If
-	 * they are not then we do not reload policy.
-	 */
-	const char *really_active_store = selinux_policy_root();
-	struct stat astore;
-	struct stat istore;
-	const char *storepath = semanage_final_path(SEMANAGE_FINAL_SELINUX,
-						    SEMANAGE_FINAL_TOPLEVEL);
+	status = 0;
+cleanup:
+	return status;
+}
 
-	if (stat(really_active_store, &astore) == 0) {
-		if (stat(storepath, &istore)) {
-			ERR(sh, "Could not stat store path %s.", storepath);
-			goto cleanup;
+/* What semanage_save_final() keeps to undo an install that fails is in a
+ * directory of its own in the directory of the installed files, and so in
+ * their file system.  A file that the commit installs is kept there as it
+ * is, by a link to it, while the commit puts its own file in its place:
+ * putting it back gives the file itself, with its mode, owner, group, ACL
+ * and label, and a symbolic link is one again.  A file that the commit does
+ * not install is not touched, and nothing is kept for it.
+ *
+ * The record names the files that are kept and those that were not there,
+ * and has the commit number of the store that they belong to and the one
+ * that the store gets with the commit.  It is written last and by a rename,
+ * and is removed first: the kept files count if and only if it is there,
+ * and the commit is made when it is gone.  The number of the active store
+ * does not tell: it is that of the commit while its files are installed,
+ * and stays that if the store of before cannot be put back.
+ */
+#define SEMANAGE_FINAL_PREV "/.semanage-prev"
+#define SEMANAGE_FINAL_PREV_RECORD "/record"
+
+enum semanage_prev_file {
+	PREV_UNTOUCHED = 0, /* not a file that the commit installs */
+	PREV_KEPT, /* the installed file is kept */
+	PREV_ABSENT, /* there was no installed file */
+};
+
+struct semanage_prev {
+	int old; /* commit number of the store that the kept files are of */
+	int new; /* commit number of the store that replaces it */
+	enum semanage_prev_file file[SEMANAGE_FINAL_PATH_NUM];
+};
+
+/* Compose the name of @name in the directory of the kept files.  Return 0
+ * on success, -1 if it does not fit.
+ */
+static int semanage_prev_path(semanage_handle_t *sh, const char *name,
+			      char *path, size_t size)
+{
+	int ret = snprintf(path, size, "%s%s%s",
+			   semanage_final_path(SEMANAGE_FINAL_SELINUX,
+					       SEMANAGE_FINAL_TOPLEVEL),
+			   SEMANAGE_FINAL_PREV, name);
+
+	if (ret < 0 || (size_t)ret >= size) {
+		errno = ENAMETOOLONG;
+		ERR(sh, "Unable to compose the final paths.");
+		return -1;
+	}
+	return 0;
+}
+
+/* Read the record of the kept files.  Return 1 if there is one, 0 if there
+ * is none, and -1 if that cannot be told or if it cannot be read: a record
+ * that is there and says nothing leaves the kept files as they are.
+ */
+static int semanage_prev_read(semanage_handle_t *sh, struct semanage_prev *prev)
+{
+	char path[PATH_MAX];
+	char *line = NULL;
+	const char *name;
+	size_t size = 0;
+	ssize_t len;
+	FILE *fp;
+	int i, n, status = -1;
+	bool end = false;
+	enum semanage_prev_file what;
+
+	memset(prev, 0, sizeof(*prev));
+	prev->old = -1;
+	if (semanage_prev_path(sh, SEMANAGE_FINAL_PREV_RECORD, path,
+			       sizeof(path)) < 0)
+		return -1;
+	fp = fopen(path, "re");
+	if (!fp) {
+		if (errno == ENOENT)
+			return 0;
+		ERR(sh, "Could not open %s.", path);
+		return -1;
+	}
+	while ((len = getline(&line, &size, fp)) > 0) {
+		if (end || line[len - 1] != '\n' || strlen(line) != (size_t)len)
+			goto invalid;
+		line[len - 1] = '\0';
+		if (prev->old < 0) {
+			n = 0;
+			if (sscanf(line, "commit %d %d%n", &prev->old,
+				   &prev->new, &n) != 2 ||
+			    n == 0 || line[n] != '\0' || prev->old < 0 ||
+			    prev->new < 0) {
+				prev->old = -1;
+				goto invalid;
+			}
+			continue;
+		}
+		if (!strcmp(line, "end")) {
+			end = true;
+			continue;
 		}
+		if (!strncmp(line, "kept ", 5)) {
+			what = PREV_KEPT;
+			name = line + 5;
+		} else if (!strncmp(line, "absent ", 7)) {
+			what = PREV_ABSENT;
+			name = line + 7;
+		} else {
+			goto invalid;
+		}
+		for (i = 1; i < SEMANAGE_FINAL_PATH_NUM; i++)
+			if (!strcmp(name, semanage_final_suffix[i]))
+				break;
+		if (i == SEMANAGE_FINAL_PATH_NUM ||
+		    prev->file[i] != PREV_UNTOUCHED)
+			goto invalid;
+		prev->file[i] = what;
+	}
+	if (ferror(fp)) {
+		ERR(sh, "Could not read %s.", path);
+		goto out;
+	}
+	if (!end)
+		goto invalid;
+	status = 1;
+	goto out;
 
-		if (!(astore.st_ino == istore.st_ino &&
-		      astore.st_dev == istore.st_dev)) {
-			/* They are not the same store */
-			goto skip_reload;
+invalid:
+	errno = EINVAL;
+	ERR(sh, "%s does not say which installed files a commit has kept.",
+	    path);
+out:
+	free(line);
+	fclose(fp);
+	return status;
+}
+
+/* Write the record of the kept files.  Return 0 on success, -1 on error. */
+static int semanage_prev_write(semanage_handle_t *sh,
+			       const struct semanage_prev *prev)
+{
+	char path[PATH_MAX];
+	char tmp[PATH_MAX];
+	FILE *fp;
+	int i, fd;
+
+	if (semanage_prev_path(sh, SEMANAGE_FINAL_PREV_RECORD, path,
+			       sizeof(path)) < 0 ||
+	    semanage_prev_path(sh, SEMANAGE_FINAL_PREV_RECORD ".tmp", tmp,
+			       sizeof(tmp)) < 0)
+		return -1;
+	fd = open(tmp, O_WRONLY | O_CREAT | O_TRUNC | O_CLOEXEC,
+		  S_IRUSR | S_IWUSR);
+	fp = fd < 0 ? NULL : fdopen(fd, "w");
+	if (!fp) {
+		ERR(sh, "Could not create %s.", tmp);
+		if (fd >= 0)
+			close(fd);
+		return -1;
+	}
+	fprintf(fp, "commit %d %d\n", prev->old, prev->new);
+	for (i = 1; i < SEMANAGE_FINAL_PATH_NUM; i++) {
+		if (prev->file[i] != PREV_UNTOUCHED)
+			fprintf(fp, "%s %s\n",
+				prev->file[i] == PREV_KEPT ? "kept" : "absent",
+				semanage_final_suffix[i]);
+	}
+	fprintf(fp, "end\n");
+	if (fflush(fp) != 0 || ferror(fp) || fsync(fd) < 0) {
+		ERR(sh, "Could not write %s.", tmp);
+		fclose(fp);
+		return -1;
+	}
+	if (fclose(fp) != 0 || rename(tmp, path) < 0) {
+		ERR(sh, "Could not write %s.", path);
+		return -1;
+	}
+	return 0;
+}
+
+/* Remove the record of the kept files, which do not count any more then.
+ * Return 0 on success or if there is none, -1 on error.
+ */
+static int semanage_prev_discard(semanage_handle_t *sh)
+{
+	char path[PATH_MAX];
+
+	if (semanage_prev_path(sh, SEMANAGE_FINAL_PREV_RECORD, path,
+			       sizeof(path)) < 0)
+		return -1;
+	if (unlink(path) < 0 && errno != ENOENT) {
+		ERR(sh, "Could not remove %s.", path);
+		return -1;
+	}
+	return 0;
+}
+
+/* Remove the record, the kept files and their directory.  Only what
+ * semanage_save_final() puts there is removed, and no link is followed.
+ * Return 0 on success or if there is nothing, -1 on error.
+ */
+static int semanage_forget_final(semanage_handle_t *sh)
+{
+	char top[PATH_MAX];
+	char path[PATH_MAX];
+	char *dir;
+	int i;
+
+	/* the record goes first: the rest is nothing without it */
+	if (semanage_prev_discard(sh) < 0)
+		return -1;
+	if (semanage_prev_path(sh, "", top, sizeof(top)) < 0 ||
+	    semanage_prev_path(sh, SEMANAGE_FINAL_PREV_RECORD ".tmp", path,
+			       sizeof(path)) < 0)
+		return -1;
+	(void)unlink(path);
+
+	for (i = 1; i < SEMANAGE_FINAL_PATH_NUM; i++) {
+		if (semanage_prev_path(sh, semanage_final_suffix[i], path,
+				       sizeof(path)) < 0)
+			return -1;
+		(void)unlink(path);
+		/* and the directories of the file, as far as they are empty */
+		for (dir = dirname(path); strlen(dir) > strlen(top);
+		     dir = dirname(dir)) {
+			if (rmdir(dir) < 0)
+				break;
 		}
-	} else if (errno == ENOENT &&
-		   strcmp(really_active_store, storepath) != 0) {
-		errno = 0;
-		goto skip_reload;
 	}
+	if (rmdir(top) < 0 && errno != ENOENT) {
+		ERR(sh, "Could not remove %s.", top);
+		return -1;
+	}
+	return 0;
+}
 
-	if (semanage_reload_policy(sh)) {
-		goto cleanup;
+/* Keep the installed version of every file that the commit installs, to
+ * undo an install that fails: a link to the file, or a note that there is
+ * none.  @old is the commit number of the store before this commit, and
+ * @new the one that the store gets with it.  Return 0 on success, -1 on
+ * error.
+ */
+static int semanage_save_final(semanage_handle_t *sh, int old, int new)
+{
+	struct semanage_prev prev;
+	const char *src, *dst;
+	struct stat sb;
+	char path[PATH_MAX];
+	char fn[PATH_MAX];
+	int i;
+
+	/* semanage_recover_final() has put back what a commit had left when
+	 * the transaction began, or the transaction did not begin */
+	switch (semanage_prev_read(sh, &prev)) {
+	case 0:
+		break;
+	case 1:
+		errno = EBUSY;
+		ERR(sh,
+		    "The files that were installed before a commit that failed are still to be put back.");
+		return -1;
+	default:
+		return -1;
 	}
+	if (semanage_forget_final(sh) < 0)
+		return -1;
 
-skip_reload:
-	status = 0;
-cleanup:
+	memset(&prev, 0, sizeof(prev));
+	prev.old = old;
+	prev.new = new;
+	for (i = 1; i < SEMANAGE_FINAL_PATH_NUM; i++) {
+		src = semanage_final_path(SEMANAGE_FINAL_TMP, i);
+		dst = semanage_final_path(SEMANAGE_FINAL_SELINUX, i);
+
+		/* as semanage_install_final_tmp() has it */
+		if (stat(src, &sb) != 0 || (sh->conf->disable_genhomedircon &&
+					    i == SEMANAGE_FC_HOMEDIRS))
+			continue;
+
+		if (lstat(dst, &sb) != 0) {
+			if (errno != ENOENT) {
+				ERR(sh, "Could not stat %s.", dst);
+				goto err;
+			}
+			prev.file[i] = PREV_ABSENT;
+			continue;
+		}
+		if (semanage_prev_path(sh, semanage_final_suffix[i], path,
+				       sizeof(path)) < 0)
+			goto err;
+		strcpy(fn, path);
+		if (semanage_mkpath(sh, dirname(fn)) < 0)
+			goto err;
+		/* the file itself, not what a symbolic link leads to */
+		if (linkat(AT_FDCWD, dst, AT_FDCWD, path, 0) < 0) {
+			ERR(sh, "Could not keep %s as %s.", dst, path);
+			goto err;
+		}
+		prev.file[i] = PREV_KEPT;
+	}
+
+	/* the files count from here on */
+	if (semanage_prev_path(sh, "", path, sizeof(path)) < 0 ||
+	    semanage_mkpath(sh, path) < 0 || semanage_prev_write(sh, &prev) < 0)
+		goto err;
+	return 0;
+
+err:
+	(void)semanage_forget_final(sh);
+	return -1;
+}
+
+/* Put back the installed files that semanage_save_final() has kept for a
+ * commit that failed, and remove those that the commit has added, when the
+ * active store is the one of before the commit again.  A file that the
+ * commit did not install is left alone.  The policy is loaded if it is one
+ * of these files and if every file is the one of before: a handle that
+ * does not load the policy puts the files back without it, which is all
+ * that a commit of its own does.
+ *
+ * Return 0 if the installed files are those of before the commit, the
+ * policy was loaded as before, and the kept files and their record were
+ * removed.  Return -1 otherwise.  The kept files and the record stay then,
+ * and no file is put back at all if one that the record names is missing
+ * or is neither a file nor a symbolic link.
+ */
+static int semanage_restore_final(semanage_handle_t *sh,
+				  const struct semanage_prev *prev)
+{
+	const char *dst;
+	struct stat kept, sb;
+	char path[PATH_MAX];
+	char tmp[PATH_MAX];
+	int i, n, status = 0;
+
+	/* every file has to be known before any of them is touched */
+	for (i = 1; i < SEMANAGE_FINAL_PATH_NUM; i++) {
+		if (prev->file[i] != PREV_KEPT)
+			continue;
+		if (semanage_prev_path(sh, semanage_final_suffix[i], path,
+				       sizeof(path)) < 0)
+			return -1;
+		if (lstat(path, &kept) < 0 ||
+		    (!S_ISREG(kept.st_mode) && !S_ISLNK(kept.st_mode))) {
+			ERR(sh,
+			    "%s is not the file that %s was before the commit that failed.",
+			    path,
+			    semanage_final_path(SEMANAGE_FINAL_SELINUX, i));
+			return -1;
+		}
+	}
+
+	for (i = 1; i < SEMANAGE_FINAL_PATH_NUM; i++) {
+		dst = semanage_final_path(SEMANAGE_FINAL_SELINUX, i);
+
+		if (prev->file[i] == PREV_UNTOUCHED)
+			continue;
+		if (prev->file[i] == PREV_ABSENT) {
+			/* dst didn't exist before the install */
+			if (unlink(dst) < 0 && errno != ENOENT) {
+				ERR(sh, "Could not remove %s.", dst);
+				status = -1;
+			}
+			continue;
+		}
+
+		n = snprintf(tmp, sizeof(tmp), "%s~prev", dst);
+		if (n < 0 || (size_t)n >= sizeof(tmp) ||
+		    semanage_prev_path(sh, semanage_final_suffix[i], path,
+				       sizeof(path)) < 0 ||
+		    lstat(path, &kept) < 0) {
+			ERR(sh, "Could not put %s back.", dst);
+			status = -1;
+			continue;
+		}
+		/* the commit did not get as far as this file */
+		if (lstat(dst, &sb) == 0 && sb.st_dev == kept.st_dev &&
+		    sb.st_ino == kept.st_ino)
+			continue;
+		/* By another link to the kept file, which stays where it is
+		 * until all files are back: this can be done again. */
+		if ((unlink(tmp) < 0 && errno != ENOENT) ||
+		    linkat(AT_FDCWD, path, AT_FDCWD, tmp, 0) < 0) {
+			ERR(sh, "Could not put %s back as %s.", path, dst);
+			status = -1;
+		} else if (rename(tmp, dst) < 0) {
+			ERR(sh, "Could not put %s back as %s.", path, dst);
+			(void)unlink(tmp);
+			status = -1;
+		}
+	}
+
+	if (status == 0 && sh->do_reload &&
+	    prev->file[SEMANAGE_KERNEL] == PREV_KEPT &&
+	    semanage_load_final(sh) != 0)
+		status = -1;
+
+	if (status == 0 && semanage_forget_final(sh) < 0)
+		status = -1;
 	return status;
 }
 
+/* Read the commit number of a store directory into @serial.  Return 0 on
+ * success, 1 if the directory is not there, and -1 on error.
+ */
+static int semanage_store_serial(semanage_handle_t *sh,
+				 enum semanage_store_defs store, int *serial)
+{
+	const char *dir = semanage_path(store, SEMANAGE_TOPLEVEL);
+	const char *name = semanage_path(store, SEMANAGE_COMMIT_NUM_FILE);
+	struct stat sb;
+	char buf[32];
+	ssize_t len;
+	int fd;
+
+	if (stat(dir, &sb) < 0) {
+		if (errno == ENOENT)
+			return 1;
+		ERR(sh, "Could not stat directory %s.", dir);
+		return -1;
+	}
+	*serial = 0;
+	fd = open(name, O_RDONLY | O_CLOEXEC);
+	if (fd < 0) {
+		/* as semanage_direct_get_serial() has it */
+		if (errno == ENOENT)
+			return 0;
+		ERR(sh, "Could not open commit number file %s.", name);
+		return -1;
+	}
+	len = read(fd, buf, sizeof(buf) - 1);
+	close(fd);
+	if (len < 0) {
+		ERR(sh, "Error while reading commit number from %s.", name);
+		return -1;
+	}
+	buf[len] = '\0';
+	if (sscanf(buf, "%d", serial) != 1) {
+		*serial = 0;
+	} else if (*serial < 0) {
+		ERR(sh,
+		    "Commit number file %s is corrupted; it should only contain a non-negative integer.",
+		    name);
+		return -1;
+	}
+	return 0;
+}
+
+/* Make the store of before a commit that failed the active one again, if
+ * the commit could not do that: the active store is then the one that was
+ * not installed, or there is none but an empty one that was made since, and
+ * the one of before is still where the commit has moved it.  Return 0 if the active store is the one that the
+ * kept files belong to, -1 if it is not or if that cannot be told.
+ */
+static int semanage_recover_store(semanage_handle_t *sh,
+				  const struct semanage_prev *prev)
+{
+	const char *active = semanage_path(SEMANAGE_ACTIVE, SEMANAGE_TOPLEVEL);
+	const char *backup =
+		semanage_path(SEMANAGE_PREVIOUS, SEMANAGE_TOPLEVEL);
+	const char *sandbox = semanage_path(SEMANAGE_TMP, SEMANAGE_TOPLEVEL);
+	struct stat sb;
+	int rc, serial = 0, previous = 0;
+
+	rc = semanage_store_serial(sh, SEMANAGE_ACTIVE, &serial);
+	if (rc < 0)
+		return -1;
+	if (rc == 0 && serial == prev->old)
+		return 0;
+	/* A directory without a commit number is no store that was ever
+	 * committed: semanage_create_store() makes one where none is. */
+	if (rc == 0 && serial != prev->new && (serial != 0 || prev->old == 0)) {
+		ERR(sh,
+		    "%s has commit number %d, which is neither the one of before the commit that failed nor its own.",
+		    active, serial);
+		return -1;
+	}
+
+	if (semanage_store_serial(sh, SEMANAGE_PREVIOUS, &previous) != 0 ||
+	    previous != prev->old) {
+		ERR(sh,
+		    "The store of before the commit that failed is neither %s nor %s.",
+		    active, backup);
+		return -1;
+	}
+	if (rc == 0) {
+		/* out of the way with the store that was not installed */
+		if (lstat(sandbox, &sb) == 0) {
+			if (semanage_remove_directory(sandbox) != 0) {
+				ERR(sh, "Could not remove %s.", sandbox);
+				return -1;
+			}
+		} else if (errno != ENOENT) {
+			ERR(sh, "Could not stat directory %s.", sandbox);
+			return -1;
+		}
+		if (semanage_rename(sh, active, sandbox) < 0) {
+			ERR(sh, "Error while renaming %s back to %s.", active,
+			    sandbox);
+			return -1;
+		}
+	}
+	if (semanage_rename(sh, backup, active) < 0) {
+		ERR(sh, "Error while renaming %s back to %s.", backup, active);
+		return -1;
+	}
+	return 0;
+}
+
+/* Called with the transaction lock, before anything of the transaction
+ * reads the store or an installed file: undo what a commit that failed
+ * could not undo itself.  The record of the kept files says that there was
+ * one, see semanage_save_final(): its store is not the active one any
+ * more, and the files that it has installed go.  Return 0 if the store and
+ * the installed files are those of the last commit that was made, -1 if
+ * they are not or if that cannot be told: the transaction must not begin
+ * then.
+ */
+int semanage_recover_final(semanage_handle_t *sh)
+{
+	struct semanage_prev prev;
+	int status;
+
+	status = semanage_prev_read(sh, &prev);
+	if (status == 0)
+		return 0;
+	if (status > 0) {
+		status = semanage_get_active_lock(sh);
+		if (status == 0) {
+			status = semanage_recover_store(sh, &prev);
+			if (status == 0)
+				status = semanage_restore_final(sh, &prev);
+			semanage_release_active_lock(sh);
+		}
+	}
+	if (status < 0) {
+		ERR(sh,
+		    "A commit has failed, and the store or the files that were installed in %s before it could not be put back.  The files are kept in %s%s.",
+		    semanage_final_path(SEMANAGE_FINAL_SELINUX,
+					SEMANAGE_FINAL_TOPLEVEL),
+		    semanage_final_path(SEMANAGE_FINAL_SELINUX,
+					SEMANAGE_FINAL_TOPLEVEL),
+		    SEMANAGE_FINAL_PREV);
+		return -1;
+	}
+	return 0;
+}
+
 /* Prepare the sandbox to be installed by making a backup of the
  * current active directory.  Then copy the sandbox to the active
  * directory.  Return the new commit number on success, negative
@@ -2097,6 +2644,8 @@ static int semanage_commit_sandbox(semanage_handle_t *sh)
 	const char *sandbox = semanage_path(SEMANAGE_TMP, SEMANAGE_TOPLEVEL);
 	struct stat buf;
 	struct selabel_handle *sehandle;
+	struct semanage_prev prev;
+	bool undo = false;
 
 	/* update the commit number */
 	if ((commit_number = semanage_direct_get_serial(sh)) < 0) {
@@ -2140,7 +2689,12 @@ static int semanage_commit_sandbox(semanage_handle_t *sh)
 
 	retval = commit_number;
 
+	/* keep the installed files, to put them back if the install fails */
+	if (semanage_save_final(sh, commit_number - 1, commit_number) < 0) {
+		return -1;
+	}
 	if (semanage_get_active_lock(sh) < 0) {
+		(void)semanage_forget_final(sh);
 		return -1;
 	}
 	/* make the backup of the current active directory */
@@ -2171,16 +2725,21 @@ static int semanage_commit_sandbox(semanage_handle_t *sh)
 		/* note that if an error occurs during the next
 		 * function then the store will be left in an
 		 * inconsistent state */
-		if (semanage_rename(sh, backup, active) < 0)
-			ERR(sh, "Error while renaming %s back to %s.", backup,
-			    active);
+		if (semanage_rename(sh, backup, active) < 0) {
+			ERR(sh,
+			    "Error while renaming %s back to %s.  The next transaction tries again.",
+			    backup, active);
+			undo = true;
+		}
 		retval = -1;
 		goto cleanup;
 	}
-	if (semanage_install_final_tmp(sh) != 0) {
-		/* note that if an error occurs during the next three
-		 * function then the store will be left in an
-		 * inconsistent state */
+	undo = true;
+	/* The commit is made when the record of the kept files is removed,
+	 * and not before: until then the store of before and its files are
+	 * to be put back, here or by the next transaction. */
+	if (semanage_install_final_tmp(sh) != 0 ||
+	    semanage_prev_discard(sh) != 0) {
 		int errsv = errno;
 		if (semanage_rename(sh, active, sandbox) < 0)
 			ERR(sh, "Error while renaming %s back to %s.", active,
@@ -2188,12 +2747,21 @@ static int semanage_commit_sandbox(semanage_handle_t *sh)
 		else if (semanage_rename(sh, backup, active) < 0)
 			ERR(sh, "Error while renaming %s back to %s.", backup,
 			    active);
-		else
-			semanage_install_final_tmp(sh);
+		else if (semanage_prev_read(sh, &prev) == 1 &&
+			 semanage_restore_final(sh, &prev) == 0)
+			undo = false;
+		if (undo)
+			ERR(sh,
+			    "Could not put back the store and load all the files that were installed in %s before.  The next transaction tries again.",
+			    semanage_final_path(SEMANAGE_FINAL_SELINUX,
+						SEMANAGE_FINAL_TOPLEVEL));
 		errno = errsv;
 		retval = -1;
 		goto cleanup;
 	}
+	undo = false;
+	/* the kept files are of no use any more */
+	(void)semanage_forget_final(sh);
 
 	if (!sh->conf->save_previous) {
 		int errsv = errno;
@@ -2207,6 +2775,11 @@ static int semanage_commit_sandbox(semanage_handle_t *sh)
 	}
 
 cleanup:
+	/* Nothing was installed and the store is the one of before: the kept
+	 * files are not needed, and a transaction that found their record
+	 * would take the commit for one to undo. */
+	if (retval < 0 && !undo)
+		(void)semanage_forget_final(sh);
 	semanage_release_active_lock(sh);
 
 	if (sh->conf->relabel_store) {
diff --git a/libsemanage/src/semanage_store.h b/libsemanage/src/semanage_store.h
index 33bf6a6cefab..47d36a6ae9bb 100644
--- a/libsemanage/src/semanage_store.h
+++ b/libsemanage/src/semanage_store.h
@@ -127,6 +127,8 @@ int semanage_make_sandbox(semanage_handle_t *sh);
 
 int semanage_make_final(semanage_handle_t *sh);
 
+int semanage_recover_final(semanage_handle_t *sh);
+
 int semanage_get_cil_paths(semanage_handle_t *sh,
 			   semanage_module_info_t *modinfos, int len,
 			   char ***filenames);
diff --git a/libsemanage/tests/.gitignore b/libsemanage/tests/.gitignore
index 1ad1a4db70f0..6ad5b2a58824 100644
--- a/libsemanage/tests/.gitignore
+++ b/libsemanage/tests/.gitignore
@@ -3,6 +3,7 @@ libsemanage-tests
 test-genhomedircon-parent
 test-install-stale-disabled
 /test-config-empty
+/test-failed-install
 test-ro-store-policydb
 /test-ro-store-cil-cache
 /test-ro-store-records
diff --git a/libsemanage/tests/Makefile b/libsemanage/tests/Makefile
index 4a8d7eb1a1ee..80aa052570fd 100644
--- a/libsemanage/tests/Makefile
+++ b/libsemanage/tests/Makefile
@@ -31,6 +31,7 @@ clean distclean:
 	rm -f test-genhomedircon-user-home
 	rm -f test-genhomedircon-default-root
 	rm -f test-genhomedircon-conflict
+	rm -f test-failed-install
 	rm -f test-ro-store-unreadable
 	rm -f test-ro-store-cil-cache
 	rm -f test-genhomedircon-minuid
@@ -64,6 +65,7 @@ test: all test-genhomedircon-parent test-ro-store-policydb test-read-lock-releas
 	./test-genhomedircon-default-root
 	./test-genhomedircon-conflict
 	./test-pending-user
+	./test-failed-install
 	./test-ro-store-unreadable
 	./test-ro-store-cil-cache
 	./test-genhomedircon-minuid
@@ -94,6 +96,10 @@ test-read-lock-release: regression/test_read_lock_release.c ../src/libsemanage.a
 test-pending-user: regression/test_pending_user.c ../src/libsemanage.a
 	$(CC) $(CFLAGS) $(LDFLAGS) -o $@ $^ $(LDLIBS)
 
+test: test-failed-install
+test-failed-install: regression/test_failed_install.c ../src/libsemanage.a
+	$(CC) $(CFLAGS) $(LDFLAGS) -o $@ $^ $(LDLIBS)
+
 PARENT_WRAPS = semanage_findval sepol_context_check getpwent setpwent endpwent fopen stat semanage_fcontext_iterate asprintf
 COMMA := ,
 test-genhomedircon-parent: regression/test_genhomedircon_parent.c ../src/genhomedircon.c ../src/path_subs.c ../src/libsemanage.a
diff --git a/libsemanage/tests/regression/test_failed_install.c b/libsemanage/tests/regression/test_failed_install.c
new file mode 100644
index 000000000000..c97941f420c3
--- /dev/null
+++ b/libsemanage/tests/regression/test_failed_install.c
@@ -0,0 +1,790 @@
+/* SPDX-License-Identifier: CC0-1.0 */
+#define _GNU_SOURCE
+#undef NDEBUG
+#include <assert.h>
+#include <errno.h>
+#include <ftw.h>
+#include <glob.h>
+#include <stdbool.h>
+#include <stdio.h>
+#include <stdlib.h>
+#include <string.h>
+#include <sys/stat.h>
+#include <sys/wait.h>
+#include <sys/xattr.h>
+#include <unistd.h>
+#include <selinux/selinux.h>
+#include <semanage/semanage.h>
+
+/*
+ * A commit that fails while its files are installed or loaded has to leave
+ * the files under etc/selinux as they were, like the module store.  The
+ * load_policy program used here keeps a copy of the policy that it is asked
+ * to load.  All paths are relative to the root of the test store, which is
+ * the working directory.
+ *
+ * The files are the ones of before, not copies of them: a symbolic link is
+ * one again, and a file has its ACL.  A file that the commit does not
+ * install is not touched.
+ *
+ * Where the files cannot all be put back, the policy is not loaded once
+ * more and the files of before the commit stay where they are kept.  The
+ * next transaction puts them back when it begins, or does not begin: it
+ * does not take a file that is missing for one that was not there, nor go
+ * by a record that it cannot read.  The same holds for the store of before
+ * the commit, where that could not be made the active one again.
+ */
+
+#define STORE "test"
+#define INSTALLED "etc/selinux/" STORE
+#define POLICY INSTALLED "/policy/policy.*"
+#define FC INSTALLED "/contexts/files/file_contexts"
+#define FC_LOCAL INSTALLED "/contexts/files/file_contexts.local"
+#define FC_BIN FC ".bin"
+#define SEUSERS INSTALLED "/seusers"
+#define OTHER INSTALLED "/contexts/netfilter_contexts"
+#define SAVED INSTALLED "/.semanage-prev"
+#define RECORD SAVED "/record"
+#define STORES "var/lib/selinux/" STORE
+#define ACL "system.posix_acl_access"
+#define LOADED "load.sh.loaded"
+#define RUNS "load.sh.runs"
+#define HOOK "load.sh.hook"
+#define CONTEXT "system_u:object_r:test_t:s0"
+
+/* Keep what is to be loaded and count the runs; run load.sh.hook if there
+ * is one; fail while load.sh.refuse exists. */
+static const char loader[] = "PATH=/usr/bin:/bin\n"
+			     "echo run >> \"$0.runs\"\n"
+			     "rm -f \"$0.loaded\"\n"
+			     "cp " POLICY " \"$0.loaded\" 2>/dev/null\n"
+			     "test ! -e \"$0.hook\" || . \"./$0.hook\"\n"
+			     "test ! -e \"$0.refuse\"\n";
+
+/* Have compiled file contexts as well: a copy stands for them. */
+static const char conf[] =
+	"module-store = direct\n"
+	"relabel_store = false\n"
+	"usepasswd = false\n"
+	"[load_policy]\npath = /bin/sh\nargs = load.sh\n[end]\n"
+	"[sefcontext_compile]\npath = /bin/cp\nargs = $@ $@.bin\n[end]\n";
+
+static const char base[] =
+	"(mls true)"
+	"(class file (read write))"
+	"(classorder (file))"
+	"(sid kernel)"
+	"(sidorder (kernel))"
+	"(sensitivity s0)"
+	"(sensitivityorder (s0))"
+	"(level low (s0))"
+	"(levelrange low_range (low low))"
+	"(user system_u)"
+	"(role object_r)"
+	"(role system_r)"
+	"(userrole system_u system_r)"
+	"(userrole system_u object_r)"
+	"(userlevel system_u low)"
+	"(userrange system_u low_range)"
+	"(type kernel_t)"
+	"(type test_t)"
+	"(roletype system_r kernel_t)"
+	"(roletype object_r test_t)"
+	"(sidcontext kernel (system_u system_r kernel_t low_range))"
+	"(allow kernel_t self (file (read)))"
+	"(filecon \"/base\" any (system_u object_r test_t low_range))";
+
+/* The module of the commit that fails. */
+static const char rejected[] =
+	"(allow kernel_t test_t (file (write)))"
+	"(filecon \"/rejected\" any (system_u object_r test_t low_range))";
+
+/* How the commit fails. */
+enum failure {
+	LOAD, /* the files are installed, load_policy fails */
+	COPY, /* the last file cannot be installed */
+	FIRST, /* load_policy fails for the first policy of the store */
+	LOST, /* load_policy fails, a file of before is gone */
+	BLOCKED, /* load_policy fails, a file cannot be put back */
+	UNREADABLE, /* as BLOCKED, then the record cannot be read */
+	STORE_STAYS, /* load_policy fails, the store cannot be moved back */
+	NO_STORE, /* load_policy fails, the store of before is not there */
+};
+
+static const char *const names[] = {
+	"load_policy fails",
+	"a file cannot be installed",
+	"load_policy fails for the first policy",
+	"load_policy fails and a file of before is lost",
+	"load_policy fails and a file cannot be put back",
+	"the record of the files of before cannot be read",
+	"load_policy fails and the store of the commit stays",
+	"load_policy fails and the store of before is not put back",
+};
+
+/* A file under etc/selinux before the commit that fails. */
+struct file {
+	char *name;
+	char *data;
+	size_t len;
+	ino_t ino;
+	bool found;
+};
+
+/* user::rw-, user:12345:---, group::r--, mask::r--, other::r-- */
+static const unsigned char acl[] = {
+	2,    0,    0,	  0,	1,    0,    6,	  0,	0xff, 0xff, 0xff,
+	0xff, 2,    0,	  0,	0,    0x39, 0x30, 0,	0,    4,    0,
+	4,    0,    0xff, 0xff, 0xff, 0xff, 0x10, 0,	4,    0,    0xff,
+	0xff, 0xff, 0xff, 0x20, 0,    4,    0,	  0xff, 0xff, 0xff, 0xff,
+};
+
+static struct file files[16];
+static unsigned int num_files;
+static bool saving;
+static const char *replaced;
+static bool have_acl;
+static int failures;
+
+static void check(bool ok, const char *what, const char *name)
+{
+	if (ok)
+		return;
+	printf("  %s%s\n", what, name);
+	failures++;
+}
+
+static void write_file(const char *name, const char *text)
+{
+	FILE *fp = fopen(name, "w");
+
+	assert(fp);
+	assert(fputs(text, fp) >= 0);
+	assert(fclose(fp) == 0);
+}
+
+/* The contents of a file, or where a symbolic link leads to; NULL if it
+ * does not exist. */
+static char *read_file(const char *name, size_t *len)
+{
+	FILE *fp;
+	struct stat sb;
+	char *data;
+	ssize_t n;
+
+	if (lstat(name, &sb) == 0 && S_ISLNK(sb.st_mode)) {
+		data = malloc(sb.st_size + 1);
+		assert(data);
+		n = readlink(name, data, sb.st_size + 1);
+		assert(n == sb.st_size);
+		data[n] = '\0';
+		*len = n;
+		return data;
+	}
+	fp = fopen(name, "r");
+	if (!fp) {
+		assert(errno == ENOENT);
+		return NULL;
+	}
+	assert(fstat(fileno(fp), &sb) == 0);
+	*len = sb.st_size;
+	data = malloc(*len + 1);
+	assert(data);
+	assert(fread(data, 1, *len, fp) == *len);
+	assert(fclose(fp) == 0);
+	data[*len] = '\0';
+	return data;
+}
+
+/* Save an installed file, or compare it with the one that was saved. */
+static int visit(const char *name, const struct stat *sb, int flag,
+		 struct FTW *ftw)
+{
+	struct file *f;
+	char *data;
+	size_t len;
+
+	(void)ftw;
+	if (flag != FTW_F && flag != FTW_SL)
+		return 0;
+	/* what a commit keeps until the policy of before is loaded again */
+	if (!strncmp(name, SAVED "/", sizeof(SAVED)))
+		return 0;
+	data = read_file(name, &len);
+	assert(data);
+	if (saving) {
+		assert(num_files < sizeof(files) / sizeof(files[0]));
+		f = &files[num_files++];
+		f->name = strdup(name);
+		assert(f->name);
+		f->data = data;
+		f->len = len;
+		f->ino = sb->st_ino;
+		return 0;
+	}
+	for (f = files; f < files + num_files; f++)
+		if (!strcmp(f->name, name))
+			break;
+	if (f == files + num_files) {
+		check(false, "added: ", name);
+	} else {
+		f->found = true;
+		check(f->len == len && !memcmp(f->data, data, len),
+		      "changed: ", name);
+		/* the file itself, unless the test has made another */
+		if (!replaced || strcmp(name, replaced) != 0)
+			check(f->ino == sb->st_ino, "a copy: ", name);
+	}
+	free(data);
+	return 0;
+}
+
+static void save_installed(void)
+{
+	saving = true;
+	assert(nftw(INSTALLED, visit, 16, FTW_PHYS) == 0 || errno == ENOENT);
+}
+
+static void check_installed(void)
+{
+	struct file *f;
+
+	saving = false;
+	for (f = files; f < files + num_files; f++)
+		f->found = false;
+	assert(nftw(INSTALLED, visit, 16, FTW_PHYS) == 0 || errno == ENOENT);
+	for (f = files; f < files + num_files; f++)
+		check(f->found, "removed: ", f->name);
+}
+
+/* How often load_policy was run. */
+static unsigned int runs(void)
+{
+	size_t len;
+	char *data = read_file(RUNS, &len);
+	unsigned int num = 0;
+	size_t i;
+
+	for (i = 0; data && i < len; i++)
+		if (data[i] == '\n')
+			num++;
+	free(data);
+	return num;
+}
+
+/* The policy that load_policy was last run on is the installed one. */
+static void check_loaded(void)
+{
+	char *loaded, *installed = NULL;
+	size_t loaded_len, installed_len;
+	glob_t g;
+	bool ok;
+
+	loaded = read_file(LOADED, &loaded_len);
+	if (glob(POLICY, 0, NULL, &g) == 0) {
+		assert(g.gl_pathc == 1);
+		installed = read_file(g.gl_pathv[0], &installed_len);
+		globfree(&g);
+	}
+	if (!loaded || !installed)
+		ok = !loaded && !installed;
+	else
+		ok = loaded_len == installed_len &&
+		     !memcmp(loaded, installed, loaded_len);
+	check(ok, "loaded: ", "a policy that is not the installed one");
+	free(loaded);
+	free(installed);
+}
+
+static semanage_handle_t *connect_store(void)
+{
+	semanage_handle_t *sh = semanage_handle_create();
+
+	assert(sh);
+	/* The commits that fail report it; the test says what it finds. */
+	if (!getenv("VERBOSE"))
+		semanage_msg_set_callback(sh, NULL, NULL);
+	semanage_select_store(sh, STORE, SEMANAGE_CON_DIRECT);
+	semanage_set_create_store(sh, 1);
+	semanage_set_reload(sh, 1);
+	semanage_set_check_contexts(sh, 0);
+	assert(semanage_connect(sh) >= 0);
+	return sh;
+}
+
+static semanage_handle_t *begin(void)
+{
+	semanage_handle_t *sh = connect_store();
+
+	assert(semanage_begin_transaction(sh) >= 0);
+	return sh;
+}
+
+/* Whether a transaction can begin. */
+static bool can_begin(void)
+{
+	semanage_handle_t *sh = connect_store();
+	bool ok = semanage_begin_transaction(sh) >= 0;
+
+	assert(semanage_disconnect(sh) >= 0);
+	semanage_handle_destroy(sh);
+	return ok;
+}
+
+/* Whether a file has the ACL that the test gives one. */
+static bool acl_of(const char *name)
+{
+	unsigned char value[sizeof(acl) + 1];
+
+	return getxattr(name, ACL, value, sizeof(value)) == sizeof(acl) &&
+	       !memcmp(value, acl, sizeof(acl));
+}
+
+/* The number of the commit that the active store is of. */
+static int serial(void)
+{
+	size_t len;
+	char *data = read_file(STORES "/active/commit_num", &len);
+	int number = data ? atoi(data) : -1;
+
+	free(data);
+	return number;
+}
+
+static mode_t mode_of(const char *name)
+{
+	struct stat sb;
+
+	assert(stat(name, &sb) == 0);
+	return sb.st_mode & 07777;
+}
+
+static int commit(semanage_handle_t *sh)
+{
+	int rc = semanage_commit(sh);
+
+	assert(semanage_disconnect(sh) >= 0);
+	semanage_handle_destroy(sh);
+	return rc;
+}
+
+static void install(semanage_handle_t *sh, const char *name, const char *cil)
+{
+	assert(semanage_module_install(sh, (char *)cil, strlen(cil), name,
+				       "cil") >= 0);
+}
+
+/* A login and a file context: seusers and a new file_contexts.local. */
+static void add_records(semanage_handle_t *sh)
+{
+	semanage_seuser_key_t *skey;
+	semanage_seuser_t *seuser;
+	semanage_fcontext_key_t *fkey;
+	semanage_fcontext_t *fcontext;
+	semanage_context_t *con;
+
+	assert(semanage_seuser_key_create(sh, "rejected", &skey) >= 0);
+	assert(semanage_seuser_create(sh, &seuser) >= 0);
+	assert(semanage_seuser_set_name(sh, seuser, "rejected") >= 0);
+	assert(semanage_seuser_set_sename(sh, seuser, "system_u") >= 0);
+	assert(semanage_seuser_set_mlsrange(sh, seuser, "s0") >= 0);
+	assert(semanage_seuser_modify_local(sh, skey, seuser) >= 0);
+	semanage_seuser_free(seuser);
+	semanage_seuser_key_free(skey);
+
+	assert(semanage_fcontext_key_create(sh, "/local", SEMANAGE_FCONTEXT_ALL,
+					    &fkey) >= 0);
+	assert(semanage_fcontext_create(sh, &fcontext) >= 0);
+	assert(semanage_fcontext_set_expr(sh, fcontext, "/local") >= 0);
+	semanage_fcontext_set_type(fcontext, SEMANAGE_FCONTEXT_ALL);
+	assert(semanage_context_from_string(sh, CONTEXT, &con) >= 0);
+	assert(semanage_fcontext_set_con(sh, fcontext, con) >= 0);
+	assert(semanage_fcontext_modify_local(sh, fkey, fcontext) >= 0);
+	semanage_context_free(con);
+	semanage_fcontext_free(fcontext);
+	semanage_fcontext_key_free(fkey);
+}
+
+/* The number of modules in the store. */
+static int count_modules(void)
+{
+	semanage_handle_t *sh = connect_store();
+	semanage_module_info_t *modules = NULL;
+	int i, num = -1;
+
+	assert(semanage_module_list(sh, &modules, &num) >= 0);
+	for (i = 0; i < num; i++)
+		semanage_module_info_datum_destroy(
+			semanage_module_list_nth(modules, i));
+	free(modules);
+	assert(semanage_disconnect(sh) >= 0);
+	semanage_handle_destroy(sh);
+	return num;
+}
+
+static void test_failed_install(enum failure how)
+{
+	semanage_handle_t *sh;
+	int num = 0;
+
+	if (how != FIRST) {
+		sh = begin();
+		install(sh, "base", base);
+		assert(commit(sh) >= 0);
+		num = 1;
+		/* not the mode that a commit gives the files */
+		assert(chmod(FC, 0600) == 0);
+		/* nor are these what it makes: an ACL that keeps a user out
+		 * where the file system has ACLs, a symbolic link for a
+		 * file that the commit installs, and one for a file that
+		 * it does not install */
+		have_acl = setxattr(FC_BIN, ACL, acl, sizeof(acl), 0) == 0;
+		assert(rename(SEUSERS, SEUSERS ".real") == 0);
+		assert(symlink("seusers.real", SEUSERS) == 0);
+		write_file(OTHER ".real", "# none\n");
+		assert(symlink("netfilter_contexts.real", OTHER) == 0);
+	}
+	save_installed();
+	check_loaded();
+
+	/* The name that the copy of the last file is written to is taken. */
+	if (how == COPY)
+		assert(mkdir(INSTALLED "/seusers.tmp", 0700) == 0);
+	else
+		write_file("load.sh.refuse", "\n");
+
+	sh = begin();
+	if (how == FIRST)
+		install(sh, "base", base);
+	install(sh, "rejected", rejected);
+	add_records(sh);
+	assert(commit(sh) < 0);
+
+	if (how == COPY)
+		assert(rmdir(INSTALLED "/seusers.tmp") == 0);
+	else
+		assert(unlink("load.sh.refuse") == 0);
+
+	/* Nothing of it is in the store, installed or loaded. */
+	check(count_modules() == num, "the store: ", "its modules changed");
+	check_installed();
+	/* A first commit has no policy to load again: nothing is left to
+	 * do for the next transaction, which could not load one either. */
+	if (how == FIRST)
+		check(runs() == 1 && access(SAVED, F_OK) != 0,
+		      "the first commit: ", "has a policy to load again");
+	else
+		check_loaded();
+	if (how != FIRST)
+		check(mode_of(FC) == 0600, "another mode: ", FC);
+	if (have_acl)
+		check(acl_of(FC_BIN), "another ACL: ", FC_BIN);
+
+	/* The same commit goes through without the failure. */
+	sh = begin();
+	if (how == FIRST)
+		install(sh, "base", base);
+	install(sh, "rejected", rejected);
+	add_records(sh);
+	check(commit(sh) >= 0, "the next commit: ", "fails");
+	check(count_modules() == 2, "the next commit: ", "stores no module");
+	check(access(FC_LOCAL, F_OK) == 0,
+	      "the next commit: ", "installs no file");
+	check_loaded();
+	check(access(SAVED, F_OK) != 0 && errno == ENOENT,
+	      "the next commit: ", "leaves the files of before");
+}
+
+/* The commit that fails. */
+static void rejected_commit(void)
+{
+	semanage_handle_t *sh = begin();
+
+	install(sh, "rejected", rejected);
+	add_records(sh);
+	assert(commit(sh) < 0);
+}
+
+/* The files cannot all be put back after the commit has failed. */
+static void test_incomplete(enum failure how)
+{
+	semanage_handle_t *sh;
+	unsigned int before;
+	struct file *f;
+	char *data;
+	size_t len;
+
+	sh = begin();
+	install(sh, "base", base);
+	assert(commit(sh) >= 0);
+	save_installed();
+	check_loaded();
+	before = runs();
+
+	/* load_policy runs when the files are installed: have it remove a
+	 * file of before, or take the name that a file is put back by,
+	 * before it fails. */
+	write_file("load.sh.refuse", "\n");
+	if (how == LOST)
+		write_file(HOOK, "rm " SAVED "/contexts/files/file_contexts\n");
+	else
+		write_file(HOOK, "mkdir " FC "~prev\n");
+	rejected_commit();
+	assert(unlink(HOOK) == 0);
+	assert(unlink("load.sh.refuse") == 0);
+
+	check(count_modules() == 1, "the store: ", "its modules changed");
+	check(runs() == before + 1,
+	      "loaded: ", "a policy, after files could not be put back");
+	check(access(RECORD, F_OK) == 0,
+	      "the record of the files of before: ", "removed");
+	data = read_file(FC, &len);
+	check(data && memmem(data, len, "/rejected", 9),
+	      "put back, with others that were not: ", FC);
+	free(data);
+
+	if (how == LOST) {
+		/* The file is not taken for one that was not there, the
+		 * other files are not put back without it, and nothing is
+		 * loaded. */
+		check(!can_begin(),
+		      "a transaction begins: ", "a file of before is missing");
+		check(runs() == before + 1,
+		      "loaded: ", "a policy, with a file that is not known");
+		check(access(FC_LOCAL, F_OK) == 0,
+		      "put back, with a file that is not known: ", FC_LOCAL);
+
+		/* Nor is something else taken for the file. */
+		assert(mkdir(SAVED "/contexts/files/file_contexts", 0700) == 0);
+		check(!can_begin(), "a transaction begins: ",
+		      "a file of before is a directory");
+		assert(rmdir(SAVED "/contexts/files/file_contexts") == 0);
+		check(access(FC_LOCAL, F_OK) == 0,
+		      "put back, with a file that is none: ", FC_LOCAL);
+
+		/* The administrator has the file from elsewhere. */
+		for (f = files; f < files + num_files; f++)
+			if (!strcmp(f->name, FC))
+				break;
+		assert(f < files + num_files);
+		write_file(SAVED "/contexts/files/file_contexts", f->data);
+		replaced = FC;
+	} else if (how == UNREADABLE) {
+		assert(rmdir(FC "~prev") == 0);
+		data = read_file(RECORD, &len);
+		assert(data);
+
+		/* What cannot be read is not taken for nothing. */
+		write_file(RECORD, "");
+		check(!can_begin(),
+		      "a transaction begins: ", "the record is empty");
+		write_file(RECORD, "commit 1x 2\nend\n");
+		check(!can_begin(), "a transaction begins: ",
+		      "the record has no commit numbers");
+		write_file(RECORD, "commit 1 2\nkept /nothing\nend\n");
+		check(!can_begin(), "a transaction begins: ",
+		      "the record names a file that is not installed");
+		write_file(RECORD, "commit 1 2\n"
+				   "kept /contexts/files/file_contexts\n"
+				   "absent /contexts/files/file_contexts\n"
+				   "end\n");
+		check(!can_begin(), "a transaction begins: ",
+		      "the record names a file twice");
+		/* cut short: the files that it names would be put back
+		 * and the others left as the commit has made them */
+		assert(len > 4 && !strcmp(data + len - 4, "end\n"));
+		data[len - 4] = '\0';
+		write_file(RECORD, data);
+		check(!can_begin(),
+		      "a transaction begins: ", "the record has no end");
+		strcpy(data + len - 4, "end\n");
+		assert(unlink(RECORD) == 0);
+		assert(mkdir(RECORD, 0700) == 0);
+		check(!can_begin(),
+		      "a transaction begins: ", "the record cannot be read");
+		assert(rmdir(RECORD) == 0);
+
+		/* Nor are files that cannot be looked at. */
+		write_file(RECORD, data);
+		free(data);
+		assert(rename(SAVED "/contexts", SAVED "/contexts.away") == 0);
+		write_file(SAVED "/contexts", "");
+		check(!can_begin(), "a transaction begins: ",
+		      "the files of before cannot be looked at");
+		assert(unlink(SAVED "/contexts") == 0);
+		assert(rename(SAVED "/contexts.away", SAVED "/contexts") == 0);
+
+		check(runs() == before + 1, "loaded: ",
+		      "a policy, with a record that cannot be read");
+		data = read_file(FC, &len);
+		check(data && memmem(data, len, "/rejected", 9),
+		      "put back, with a record that cannot be read: ", FC);
+		free(data);
+	} else {
+		assert(rmdir(FC "~prev") == 0);
+	}
+
+	/* The next transaction puts the files back before it does anything
+	 * else, also those that it has no file for itself. */
+	sh = begin();
+	check_installed();
+	check_loaded();
+	check(runs() == before + 2, "not loaded: ", "the policy of before");
+	check(access(SAVED, F_OK) != 0 && errno == ENOENT,
+	      "the next transaction: ", "leaves the files of before");
+	install(sh, "other", "(type other_t)");
+	check(commit(sh) >= 0, "the next commit: ", "fails");
+	check(count_modules() == 2, "the next commit: ", "stores no module");
+	check(access(FC_LOCAL, F_OK) != 0 && errno == ENOENT,
+	      "left from the commit that failed: ", FC_LOCAL);
+	check_loaded();
+
+	/* The same commit goes through without the failure. */
+	sh = begin();
+	install(sh, "rejected", rejected);
+	add_records(sh);
+	check(commit(sh) >= 0, "the same commit: ", "fails");
+	check(count_modules() == 3, "the same commit: ", "stores no module");
+	check_loaded();
+	check(access(SAVED, F_OK) != 0 && errno == ENOENT,
+	      "the same commit: ", "leaves the files of before");
+}
+
+/* The store of before cannot be made the active one again after the commit
+ * has failed: the active one is that of the commit, with its number, or
+ * there is none. */
+static void test_store(enum failure how)
+{
+	semanage_handle_t *sh;
+	unsigned int before;
+	char *data;
+	size_t len;
+
+	sh = begin();
+	install(sh, "base", base);
+	assert(commit(sh) >= 0);
+	save_installed();
+	check_loaded();
+	before = runs();
+	assert(serial() == 1);
+
+	/* load_policy runs when the store of the commit is the active one:
+	 * have it take the store of before away, and where the store of
+	 * the commit is to stay, also take the name that it goes back to. */
+	write_file("load.sh.refuse", "\n");
+	if (how == STORE_STAYS)
+		write_file(HOOK, "mkdir -p " STORES "/tmp/taken\n"
+				 "mv " STORES "/previous " STORES "/away\n");
+	else
+		write_file(HOOK, "mv " STORES "/previous " STORES "/away\n");
+	rejected_commit();
+	assert(unlink(HOOK) == 0);
+	assert(unlink("load.sh.refuse") == 0);
+
+	if (how == STORE_STAYS)
+		check(serial() == 2, "the active store: ",
+		      "is not the one of the commit that failed");
+	else
+		check(access(STORES "/active", F_OK) != 0 && errno == ENOENT,
+		      "the active store: ", "is there");
+	check(access(RECORD, F_OK) == 0,
+	      "the record of the files of before: ", "removed");
+
+	/* The commit was not made, whatever the number of the active store
+	 * says: no transaction begins on it, or on a new store, with the
+	 * files that it has installed. */
+	check(!can_begin(),
+	      "a transaction begins: ", "the store of before is not there");
+	check(runs() == before + 1,
+	      "loaded: ", "a policy, without the store of before");
+	data = read_file(FC, &len);
+	check(data && memmem(data, len, "/rejected", 9),
+	      "put back, without the store of before: ", FC);
+	free(data);
+	check(access(RECORD, F_OK) == 0, "the record of the files of before: ",
+	      "removed by a transaction that did not begin");
+
+	/* The next transaction puts the store and the files back before it
+	 * does anything else. */
+	assert(rename(STORES "/away", STORES "/previous") == 0);
+	sh = begin();
+	check_installed();
+	check_loaded();
+	check(runs() == before + 2, "not loaded: ", "the policy of before");
+	check(access(SAVED, F_OK) != 0 && errno == ENOENT,
+	      "the next transaction: ", "leaves the files of before");
+	install(sh, "other", "(type other_t)");
+	check(commit(sh) >= 0, "the next commit: ", "fails");
+	check(count_modules() == 2,
+	      "the next commit: ", "is not made on the store of before");
+	check(serial() == 2, "the next commit: ", "has another number");
+	check(access(FC_LOCAL, F_OK) != 0 && errno == ENOENT,
+	      "left from the commit that failed: ", FC_LOCAL);
+	check_loaded();
+}
+
+static int remove_entry(const char *name, const struct stat *sb, int flag,
+			struct FTW *ftw)
+{
+	(void)sb;
+	(void)flag;
+	(void)ftw;
+	return remove(name);
+}
+
+int main(void)
+{
+	unsigned int i;
+	int status, failed = 0;
+	pid_t pid;
+
+	setvbuf(stdout, NULL, _IOLBF, 0);
+	for (i = 0; i < sizeof(names) / sizeof(names[0]); i++) {
+		/* Each case in a process and in a store of its own. */
+		fflush(stdout);
+		pid = fork();
+		assert(pid >= 0);
+		if (!pid) {
+			char root[] = "/tmp/semanage-failed-install-XXXXXX";
+			char path[sizeof(root) + sizeof(INSTALLED) + 1];
+
+			printf("Failed install, %s:\n", names[i]);
+			assert(mkdtemp(root));
+			assert(chdir(root) == 0);
+			assert(mkdir("etc", 0700) == 0);
+			assert(mkdir("etc/selinux", 0700) == 0);
+			assert(mkdir("var", 0700) == 0);
+			assert(mkdir("var/lib", 0700) == 0);
+			assert(mkdir("var/lib/selinux", 0700) == 0);
+			write_file("load.sh", loader);
+			write_file("etc/selinux/semanage.conf", conf);
+			assert(semanage_set_root(root) == 0);
+			/* The store is the one whose policy is loaded. */
+			snprintf(path, sizeof(path), "%s/" INSTALLED, root);
+			assert(selinux_set_policy_root(path) == 0);
+
+			if (i >= STORE_STAYS)
+				test_store(i);
+			else if (i >= LOST)
+				test_incomplete(i);
+			else
+				test_failed_install(i);
+
+			assert(chdir("/") == 0);
+			assert(nftw(root, remove_entry, 16,
+				    FTW_DEPTH | FTW_PHYS) == 0);
+			fflush(stdout);
+			_exit(failures ? 1 : 0);
+		}
+		assert(waitpid(pid, &status, 0) == pid);
+		if (!WIFEXITED(status) || WEXITSTATUS(status))
+			failed = 1;
+	}
+
+	if (failed) {
+		printf("Failed install: FAILED.\n");
+		return 1;
+	}
+	printf("Failed install: passed.\n");
+	return 0;
+}
-- 
2.56.1

