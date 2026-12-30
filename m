Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.160.178
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798660227;
	b=rI/zU5uSXOgFFqp7eLR3Es0mSm4ANEewKSLvRyRbwjJhpbotXa8+cFZBq+8cnZzT8Muv
	 bG2aQuK1Aa3akY7odGTSQq+0/Dk9ThJR0uL9MMw/B+JkEbZrZbJod28q/QkORl4jGaq8E
	 gsX2W2eSUjGUlYRXmwfBOF+2aAVKSIc+PMwSMYecfbNBHescoOo7O16ErTS/JagJ9P9j7
	 H1P9GhXlqFi5GPMdA7jJBd1W4TWEFjcq2ofccPj5L5UciD0jw4qgBUUJtSR4J4Hqwt9pd
	 //ntQBr46xe6FW7T7HU0WzmLaClaj3DFBuI2onkq8LOptGT4QpeNcEOu8nzaOJAkIGQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798660227;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=utWRYPeucpM32w9wMGVeDb3xfLUOzkqCDfQCjlfbpAE=;
	b=d6glwzrn6F557EFA+sELtYM7H+4btE8poSY392AHspW6iY+9ZPrIo3I6MW1Nd5varPqJ
	 R1gCxRsrdZH6y5aaJJvN2Grcd8LHVsZ6Pho31N6TQiySu0/qzvyd6gu0xMlgiS2qszBN4
	 GAV0TAqVT79UYze11NQx5vOL4S7HedrwIIoqwyK/MLCzuzmk0bAmKu37LyAq1oWbLu8i7
	 drxdWBw4fO2KGFYDqT2I9fWX/4sVBUks97R2Kha+LpkHf6/2jXvQyhE4yoz8WbAPWlT1Y
	 d7wW6XxJvA7J86Hrw1Y6I7LAHZuZveo3cdYmneGs3sjDXycZGr35XBQ9JywgJYXFRaA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=D47nTI38;
	arc=none smtp.remote-ip=209.85.160.178
Received: from mail-qt1-f178.google.com (mail-qt1-f178.google.com [209.85.160.178])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8894B606A68F
	for <selinux@vger.kernel.org>; Wed, 30 Dec 2026 19:50:26 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8894B606A68F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=D47nTI38
Received: by mail-qt1-f178.google.com with SMTP id d75a77b69052e-5603d476bc8so84746231cf.1
        for <selinux@vger.kernel.org>; Wed, 30 Dec 2026 11:50:26 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798660225; x=1799265025; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=utWRYPeucpM32w9wMGVeDb3xfLUOzkqCDfQCjlfbpAE=;
        b=D47nTI38FIUw1cLTf2xkvjLnbiwTsJC1yhwOUMyQiF9F/OeyYk9gA3sr6nwVGGJykN
         0sPlXL1ZmyNyR3hFlToOxf4VK5TnvIECzpPJL7W9RSR6oZTdAdZRiRkRh7QspxJhfaN2
         fvkvGlzBFOoqjrHyANCoy20/MyR6l9qAG3gXzKyqMD8EfNGSfrvkBySm4Arl4y0w4u0+
         va13DcJIQV5uU554GrS+Poa9vAfSQ6fwOA7k3WMOEwiz8K4uHm6FGkXtR4m3lJcAARep
         kVklIKEJZBXRxHqlDUseIbKOWwGUxjy+wTkzCTa0wRuIPRasdAUQgkR4Niv+Y7/h8pM3
         egHg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798660225; x=1799265025;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=utWRYPeucpM32w9wMGVeDb3xfLUOzkqCDfQCjlfbpAE=;
        b=s8QSDwNntUDeS+EkEAmQHhUD3EmvAMST4BSHGc2IQGwzTW7ihE2nb60X1JCzshXljy
         8CtxPKXwq5wMrmiPlrXYyI02t/sntq6dQ7wz5K1Kb5SZDDS6lovXRyqCpvMpq3WiUjjV
         aIWo9Uonc3dcAqvig1UQSnjuC+GpPn+rw7wG6B+WQe21llXRn627dbbk4bf/lLSpCRB8
         KVFu1ju4CnPN+tZTHHrqHCdWoMLlA/Lz1EFs9g5oeEZD5dori0ZlxHHMNa3OD8f45LsR
         eP+YQZN3TecgxEmhUQ3m84hGVyygtOqiHZXK4djRzPBgTCdL/m5tzeb7vLx5SNOoTL8j
         QT6A==
X-Gm-Message-State: AB4q+uEaYydWhmPfM/nCS51+LG4M57avSrBo8u88KBRBSMYEiul6twbg
	0lYaeZr6XEmy1aW9JLbCnTkSLDvM8f48biQKU/uLFGcKTREWXPtN/GLQM4zm4POX
X-Gm-Gg: AZFdTZfkIi3lW6rNjU4gohnz1vXkntJo6tl8qm86uMR52aSlyp4JX2+ki+8EAFzFShl
	cYlpHpjKImlECbrQLngCD4lRdffXQDmxYhZJT3hI8NHLdxEMV9L5NU9pt4g9D7suPmhgIVzScs8
	53rYOW1n/rskk9UK4/OwyloQEpPtrVYhXhINLk48v5TA0nsoBSU6vRWIl21lDOlCQwj+c/3NiGg
	ToeGguObICyDZzP6+AFWI3ati+ar1j6aHviWvC3CkYMP91dCauUKmsNGz7rPOAdCwAe7tAtsDrr
	OOl5yH5hcQSzn94pFcBznf7sfzvna8z+X2zffMiMBxCI3WuqXFlXo6wdq+t1HOlDRA0dZH49hML
	FGUCGvgcoGE5MDA0W/4WDXLLtFmk/7lsCnSbGdbCfPU47qVynIWcFVeA/cUOClWOpTXePx594AX
	dZ3BnM/ObnHqu9YjcOsY09Rq6PPYRAdD3L32+HYQSpQgN+qEAayE+FXRVcwqHtIOq9s3NDQSiny
	pPrA8kt4PTpWFd/gGImHxXjO85QpjhwcQ68ftqHNeWhnXsdJdDc1FZoPLMD+mFPHlLiThYIHF+T
	nfAbMaUVRvRZaFF4B+W0G+pO8+nnYCajDWWiiWhr33bwhG8nfGkJcRmCOBX83U3mDj5sLmLdB76
	k0ENBblUhwSjnPkSmm7eOfREsfO7ybpD4h1izDIdCWPZEZPDBt0PDYL7b2tVlGc6a2iriicekai
	c0uOgmTbpQ3S0bQanQ9WC9qwoTgx4oH3DteLaFne0Gx5OYp3SKfG8/ovXL4DWtAxdTxVaQ
X-Received: by 2002:a05:622a:413:b0:560:6fef:a014 with SMTP id d75a77b69052e-5608f4a1af3mr473255361cf.60.1798660225376;
        Wed, 30 Dec 2026 11:50:25 -0800 (PST)
Received: from fedora (ec2-52-70-167-183.compute-1.amazonaws.com. [52.70.167.183])
        by smtp.gmail.com with ESMTPSA id 6a1803df08f44-9248314a9basm269284746d6.21.2026.12.30.11.50.24
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 30 Dec 2026 11:50:25 -0800 (PST)
From: Stephen Smalley <stephen.smalley.work@gmail.com>
To: selinux@vger.kernel.org
Cc: plautrba@redhat.com,
	omosnacek@gmail.com,
	jason@perfinion.com,
	jwcart2@gmail.com,
	cathy.hu@suse.com,
	Stephen Smalley <stephen.smalley.work@gmail.com>
Subject: [PATCH 07/37] libsemanage: do not use the number of a commit that failed again
Date: Wed, 30 Dec 2026 14:47:37 -0500
Message-ID: <20261230194807.4107545-8-stephen.smalley.work@gmail.com>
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

A commit that fails when its store is the active one already, and
that cannot move that store out of the way again, leaves it there with
its commit number N.  The next transaction puts the store of before
back when it begins.  Until then the lock that keeps the readers out
is free, and a connection that lists or queries records reads the
store that was not committed, and has its records under N.

The store that is put back has N - 1, so the next commit is N again,
and a connection keeps its records as long as the number of the
store is the one that it has them under.  Such a connection goes on
returning the records of the commit that failed in the place of those
of the commit that was made.  If it then makes a transaction itself,
the sandbox has N as well: the records that it has are changed and
written, and those of the commit that was made are gone.  With local
file contexts:

    N - 1   /prior
    N       /prior /local     fails, stays the active store, is read
    N       /prior /good      another connection
    N + 1   /prior /local /mine    the connection that has read

Give the store that is put back the number N + 1 where the active
store had N, so that no store has N again and the next commit is
N + 2.  The number is written to the store of before while that is
still the previous one, and the store is moved then; a store that has
N + 1 already, as the previous or as the active one, is the one that
an earlier try has got that far with.  Where the commit has moved the
store back itself, or the active store is missing, nothing could read
the other one and the numbers are as before.

An active directory without a commit number is not always the store
of before a first commit: semanage_create_store() makes an empty one
where there is no active store.  That is the case when the store of
before was not moved back to its place.  The first commit of a store
fails when its policy is loaded and stays the active store, a
connection reads its records, the next transaction numbers the store
of before 2 and moves the other one away, and the rename that puts the
store of before back fails once.  The next connection makes an empty
directory, and a transaction that took it for the store of before
would give its commit the number 1 again.  Take such a directory for
the store of before only if there is no store where the commit moves
that one.  Otherwise it was made since, and it is replaced by the
store of before, as it already is when that store has a number.

The connection that made the commit is not concerned: it drops its
records when the commit fails.

The test has two connections read the store of a commit that failed
and stayed, makes a commit with a third, and checks what the first
lists afterwards and what a commit of the second writes.  It does the
same for the first commit of a store, with the rename that puts the
store of before back failing once.

Fixes: aa12739daa16 ("libsemanage: put the installed files back when a commit fails")
Signed-off-by: Stephen Smalley <stephen.smalley.work@gmail.com>
---
 libsemanage/src/semanage_store.c              | 100 ++++++--
 libsemanage/tests/Makefile                    |   2 +-
 .../tests/regression/test_failed_install.c    | 218 ++++++++++++++++--
 3 files changed, 288 insertions(+), 32 deletions(-)

diff --git a/libsemanage/src/semanage_store.c b/libsemanage/src/semanage_store.c
index 0ec0e1d64c0f..df0953471883 100644
--- a/libsemanage/src/semanage_store.c
+++ b/libsemanage/src/semanage_store.c
@@ -3036,11 +3036,61 @@ static int semanage_store_serial(semanage_handle_t *sh,
 	return 0;
 }
 
+/* Write @serial as the commit number of a store directory, by a rename.
+ * Return 0 on success, -1 on error.
+ */
+static int semanage_store_set_serial(semanage_handle_t *sh,
+				     enum semanage_store_defs store, int serial)
+{
+	const char *name = semanage_path(store, SEMANAGE_COMMIT_NUM_FILE);
+	char tmp[PATH_MAX];
+	char buf[32];
+	int fd, n;
+
+	n = snprintf(tmp, sizeof(tmp), "%s.tmp", name);
+	if (n < 0 || (size_t)n >= sizeof(tmp)) {
+		errno = ENAMETOOLONG;
+		ERR(sh, "Could not write commit number file %s.", name);
+		return -1;
+	}
+	/* as semanage_commit_sandbox() writes it */
+	memset(buf, 0, sizeof(buf));
+	snprintf(buf, sizeof(buf), "%d", serial);
+	fd = open(tmp, O_WRONLY | O_CREAT | O_TRUNC | O_CLOEXEC,
+		  S_IRUSR | S_IWUSR);
+	if (fd < 0) {
+		ERR(sh, "Could not write commit number file %s.", name);
+		return -1;
+	}
+	if (write_full(fd, buf, sizeof(buf)) < 0 || fsync(fd) < 0) {
+		ERR(sh, "Could not write commit number file %s.", name);
+		close(fd);
+		(void)unlink(tmp);
+		return -1;
+	}
+	if (close(fd) < 0 || rename(tmp, name) < 0) {
+		ERR(sh, "Could not write commit number file %s.", name);
+		(void)unlink(tmp);
+		return -1;
+	}
+	return 0;
+}
+
 /* Make the store of before a commit that failed the active one again, if
  * the commit could not do that: the active store is then the one that was
  * not installed, or there is none but an empty one that was made since, and
- * the one of before is still where the commit has moved it.  Return 0 if the active store is the one that the
- * kept files belong to, -1 if it is not or if that cannot be told.
+ * the one of before is still where the commit has moved it.
+ *
+ * A store that was not installed has been the active one without the lock
+ * that keeps the readers out, with the number of the commit.  A connection
+ * that has read it then has its records under that number, and takes them
+ * for current as long as the active store has it.  No store gets that
+ * number again: the store of before is put back with the number after it,
+ * which it is given before it is moved, so that this can be done again
+ * from where it stopped.  The next commit counts from there.
+ *
+ * Return 0 if the active store is the one that the kept files belong to,
+ * -1 if it is not or if that cannot be told.
  */
 static int semanage_recover_store(semanage_handle_t *sh,
 				  const struct semanage_prev *prev)
@@ -3050,29 +3100,51 @@ static int semanage_recover_store(semanage_handle_t *sh,
 		semanage_path(SEMANAGE_PREVIOUS, SEMANAGE_TOPLEVEL);
 	const char *sandbox = semanage_path(SEMANAGE_TMP, SEMANAGE_TOPLEVEL);
 	struct stat sb;
-	int rc, serial = 0, previous = 0;
+	int rc, prc, serial = 0, previous = 0;
+	/* the number of a store that was put back as above */
+	int after = prev->new < INT_MAX ? prev->new + 1 : -1;
 
 	rc = semanage_store_serial(sh, SEMANAGE_ACTIVE, &serial);
 	if (rc < 0)
 		return -1;
-	if (rc == 0 && serial == prev->old)
-		return 0;
-	/* A directory without a commit number is no store that was ever
-	 * committed: semanage_create_store() makes one where none is. */
-	if (rc == 0 && serial != prev->new && (serial != 0 || prev->old == 0)) {
-		ERR(sh,
-		    "%s has commit number %d, which is neither the one of before the commit that failed nor its own.",
-		    active, serial);
-		return -1;
+	if (rc == 0 && serial != 0) {
+		if (serial == prev->old || serial == after)
+			return 0;
+		if (serial != prev->new) {
+			ERR(sh,
+			    "%s has commit number %d, which is neither the one of before the commit that failed nor its own.",
+			    active, serial);
+			return -1;
+		}
 	}
 
-	if (semanage_store_serial(sh, SEMANAGE_PREVIOUS, &previous) != 0 ||
-	    previous != prev->old) {
+	/* The active store is the one of the commit, or there is none, or it
+	 * is a directory without a commit number.  Such a directory is the
+	 * store of before a first commit, in its place, only if there is no
+	 * other: semanage_create_store() makes an empty one where none is,
+	 * and the store of before, with or without its new number, is then
+	 * still where the commit has moved it. */
+	prc = semanage_store_serial(sh, SEMANAGE_PREVIOUS, &previous);
+	if (prc < 0)
+		return -1;
+	if (prc > 0 && rc == 0 && serial == 0 && prev->old == 0)
+		return 0;
+	if (prc != 0 || (previous != prev->old && previous != after)) {
 		ERR(sh,
 		    "The store of before the commit that failed is neither %s nor %s.",
 		    active, backup);
 		return -1;
 	}
+	if (rc == 0 && serial == prev->new && previous != after) {
+		if (after < 0) {
+			errno = EOVERFLOW;
+			ERR(sh, "There is no commit number after %d.",
+			    prev->new);
+			return -1;
+		}
+		if (semanage_store_set_serial(sh, SEMANAGE_PREVIOUS, after) < 0)
+			return -1;
+	}
 	if (rc == 0) {
 		/* out of the way with the store that was not installed */
 		if (lstat(sandbox, &sb) == 0) {
diff --git a/libsemanage/tests/Makefile b/libsemanage/tests/Makefile
index 51007978fd42..ef586c9819a8 100644
--- a/libsemanage/tests/Makefile
+++ b/libsemanage/tests/Makefile
@@ -165,7 +165,7 @@ SLASHES_WRAPS = semanage_findval semanage_findval_last sepol_context_check getpw
 test-genhomedircon-slashes: regression/test_genhomedircon_slashes.c ../src/genhomedircon.c ../src/path_subs.c ../src/libsemanage.a
 	$(CC) $(CPPFLAGS) $(CFLAGS) -D_GNU_SOURCE -ffunction-sections -fdata-sections $(LDFLAGS) -Wl,--gc-sections -o $@ $< ../src/path_subs.c ../src/libsemanage.a $(addprefix -Wl$(COMMA)--wrap=,$(SLASHES_WRAPS)) $(LDLIBS)
 test-failed-install: regression/test_failed_install.c ../src/libsemanage.a
-	$(CC) $(CFLAGS) $(LDFLAGS) -o $@ $^ $(LDLIBS)
+	$(CC) $(CFLAGS) $(LDFLAGS) -Wl,--wrap=rename -o $@ $^ $(LDLIBS)
 
 PARENT_WRAPS = semanage_findval semanage_findval_last sepol_context_check getpwent setpwent endpwent fopen stat semanage_fcontext_iterate asprintf
 COMMA := ,
diff --git a/libsemanage/tests/regression/test_failed_install.c b/libsemanage/tests/regression/test_failed_install.c
index 753bd171dae3..f8efac643ce9 100644
--- a/libsemanage/tests/regression/test_failed_install.c
+++ b/libsemanage/tests/regression/test_failed_install.c
@@ -36,6 +36,11 @@
  * by a record that it cannot read.  The same holds for the store of before
  * the commit, where that could not be made the active one again.
  *
+ * While the store of a commit that failed is the active one, a connection
+ * can read it.  The store that is put back gets a commit number that is
+ * higher than the one of the commit, so that no later commit has the number
+ * under which such a connection has the records that were not committed.
+ *
  * With a read-only store, the first commit to the writable one continues
  * from the commit number of the read-only store, which the writable store
  * of before does not have: it is found again all the same.
@@ -129,6 +134,8 @@ enum failure {
 	UNREADABLE, /* as BLOCKED, then the record cannot be read */
 	STORE_STAYS, /* load_policy fails, the store cannot be moved back */
 	NO_STORE, /* load_policy fails, the store of before is not there */
+	READER, /* as STORE_STAYS, and a connection reads that store */
+	FIRST_READER, /* as READER, for the first commit of the store */
 	VENDOR, /* as BLOCKED, for the first commit after a read-only store */
 	VENDOR_STORE, /* as STORE_STAYS, for that commit */
 	SUBS_ONLY, /* the path substitutions without another change */
@@ -143,6 +150,8 @@ static const char *const names[] = {
 	"the record of the files of before cannot be read",
 	"load_policy fails and the store of the commit stays",
 	"load_policy fails and the store of before is not put back",
+	"the store of the commit stays and is read",
+	"the store of the first commit stays and is read",
 	"the files are not put back after the first commit to a writable store",
 	"the store of the first commit to a writable store stays",
 	"only the path substitutions are set",
@@ -403,14 +412,47 @@ static void install(semanage_handle_t *sh, const char *name, const char *cil)
 				       "cil") >= 0);
 }
 
+static void add_fcontext(semanage_handle_t *sh, const char *expr)
+{
+	semanage_fcontext_key_t *fkey;
+	semanage_fcontext_t *fcontext;
+	semanage_context_t *con;
+
+	assert(semanage_fcontext_key_create(sh, expr, SEMANAGE_FCONTEXT_ALL,
+					    &fkey) >= 0);
+	assert(semanage_fcontext_create(sh, &fcontext) >= 0);
+	assert(semanage_fcontext_set_expr(sh, fcontext, expr) >= 0);
+	semanage_fcontext_set_type(fcontext, SEMANAGE_FCONTEXT_ALL);
+	assert(semanage_context_from_string(sh, CONTEXT, &con) >= 0);
+	assert(semanage_fcontext_set_con(sh, fcontext, con) >= 0);
+	assert(semanage_fcontext_modify_local(sh, fkey, fcontext) >= 0);
+	semanage_context_free(con);
+	semanage_fcontext_free(fcontext);
+	semanage_fcontext_key_free(fkey);
+}
+
+/* Whether a connection finds a local file context. */
+static bool has_fcontext(semanage_handle_t *sh, const char *expr)
+{
+	semanage_fcontext_t **list = NULL;
+	unsigned int i, count = 0;
+	bool found = false;
+
+	assert(semanage_fcontext_list_local(sh, &list, &count) >= 0);
+	for (i = 0; i < count; i++) {
+		if (!strcmp(semanage_fcontext_get_expr(list[i]), expr))
+			found = true;
+		semanage_fcontext_free(list[i]);
+	}
+	free(list);
+	return found;
+}
+
 /* A login and a file context: seusers and a new file_contexts.local. */
 static void add_records(semanage_handle_t *sh)
 {
 	semanage_seuser_key_t *skey;
 	semanage_seuser_t *seuser;
-	semanage_fcontext_key_t *fkey;
-	semanage_fcontext_t *fcontext;
-	semanage_context_t *con;
 
 	assert(semanage_seuser_key_create(sh, "rejected", &skey) >= 0);
 	assert(semanage_seuser_create(sh, &seuser) >= 0);
@@ -421,17 +463,7 @@ static void add_records(semanage_handle_t *sh)
 	semanage_seuser_free(seuser);
 	semanage_seuser_key_free(skey);
 
-	assert(semanage_fcontext_key_create(sh, "/local", SEMANAGE_FCONTEXT_ALL,
-					    &fkey) >= 0);
-	assert(semanage_fcontext_create(sh, &fcontext) >= 0);
-	assert(semanage_fcontext_set_expr(sh, fcontext, "/local") >= 0);
-	semanage_fcontext_set_type(fcontext, SEMANAGE_FCONTEXT_ALL);
-	assert(semanage_context_from_string(sh, CONTEXT, &con) >= 0);
-	assert(semanage_fcontext_set_con(sh, fcontext, con) >= 0);
-	assert(semanage_fcontext_modify_local(sh, fkey, fcontext) >= 0);
-	semanage_context_free(con);
-	semanage_fcontext_free(fcontext);
-	semanage_fcontext_key_free(fkey);
+	add_fcontext(sh, "/local");
 }
 
 /* The number of modules in the store. */
@@ -876,6 +908,10 @@ static void test_store(enum failure how)
 	/* The next transaction puts the store and the files back before it
 	 * does anything else. */
 	assert(rename(STORES "/away", STORES "/previous") == 0);
+	/* One that was stopped when it had given the store of before its
+	 * new number is done again from there. */
+	if (how == STORE_STAYS)
+		write_file(STORES "/previous/commit_num", "3");
 	sh = begin();
 	check_installed();
 	check_loaded();
@@ -886,12 +922,156 @@ static void test_store(enum failure how)
 	check(commit(sh) >= 0, "the next commit: ", "fails");
 	check(count_modules() == 2,
 	      "the next commit: ", "is not made on the store of before");
-	check(serial() == 2, "the next commit: ", "has another number");
+	/* The number of the commit that failed is not used again where its
+	 * store could be read. */
+	check(serial() == (how == STORE_STAYS ? 4 : 2),
+	      "the next commit: ", "has another number");
 	check(access(FC_LOCAL, F_OK) != 0 && errno == ENOENT,
 	      "left from the commit that failed: ", FC_LOCAL);
 	check_loaded();
 }
 
+/* The store of the commit that failed is the active one until the next
+ * transaction begins, and connections read it. */
+static void test_reader(void)
+{
+	semanage_handle_t *sh, *reader, *writer;
+
+	sh = begin();
+	install(sh, "base", base);
+	add_fcontext(sh, "/prior");
+	assert(commit(sh) >= 0);
+	assert(serial() == 1);
+
+	write_file("load.sh.refuse", "\n");
+	write_file(HOOK, "mkdir -p " STORES "/tmp/taken\n");
+	rejected_commit();
+	assert(unlink(HOOK) == 0);
+	assert(unlink("load.sh.refuse") == 0);
+	assert(serial() == 2);
+
+	/* What they find there is the store of that commit. */
+	reader = connect_store();
+	writer = connect_store();
+	assert(has_fcontext(reader, "/local"));
+	assert(has_fcontext(writer, "/local"));
+
+	/* The next transaction is made on the store of before. */
+	sh = begin();
+	add_fcontext(sh, "/good");
+	check(commit(sh) >= 0, "the next commit: ", "fails");
+	check(serial() == 4, "the next commit: ", "has another number");
+
+	/* A connection that has read the other store finds its records. */
+	check(has_fcontext(reader, "/good") && has_fcontext(reader, "/prior"),
+	      "a connection that has read the commit that failed: ",
+	      "does not find the records of the next commit");
+	check(!has_fcontext(reader, "/local"),
+	      "a connection that has read the commit that failed: ",
+	      "still finds its records");
+	assert(semanage_disconnect(reader) >= 0);
+	semanage_handle_destroy(reader);
+
+	/* Nor does a transaction of such a connection write what it has
+	 * read then, in the place of what was committed since. */
+	assert(semanage_begin_transaction(writer) >= 0);
+	add_fcontext(writer, "/mine");
+	check(commit(writer) >= 0, "the commit of that connection: ", "fails");
+	reader = connect_store();
+	check(has_fcontext(reader, "/prior") && has_fcontext(reader, "/mine"),
+	      "the commit of that connection: ", "loses its records");
+	check(has_fcontext(reader, "/good"), "the commit of that connection: ",
+	      "loses the records of the commit before it");
+	check(!has_fcontext(reader, "/local"),
+	      "the commit of that connection: ",
+	      "writes the records of the commit that failed");
+	assert(semanage_disconnect(reader) >= 0);
+	semanage_handle_destroy(reader);
+}
+
+/* Fail the next move of the store of before to its place, once. */
+static bool fail_back;
+
+int __real_rename(const char *from, const char *to);
+int __wrap_rename(const char *from, const char *to);
+int __wrap_rename(const char *from, const char *to)
+{
+	size_t len = strlen(from), suffix = strlen("/previous");
+
+	if (fail_back && len > suffix &&
+	    !strcmp(from + len - suffix, "/previous")) {
+		fail_back = false;
+		errno = EIO;
+		return -1;
+	}
+	return __real_rename(from, to);
+}
+
+/* The first commit of a store is the one that fails and stays, and the store
+ * of before it has no commit number.  The transaction that puts it back is
+ * stopped when it has given that store its new number and has moved the
+ * store of the commit away. */
+static void test_first_reader(void)
+{
+	semanage_handle_t *sh, *reader, *writer;
+
+	write_file("load.sh.refuse", "\n");
+	write_file(HOOK, "mkdir -p " STORES "/tmp/taken\n");
+	sh = begin();
+	install(sh, "base", base);
+	add_fcontext(sh, "/local");
+	assert(commit(sh) < 0);
+	assert(unlink(HOOK) == 0);
+	assert(unlink("load.sh.refuse") == 0);
+	assert(serial() == 1);
+
+	reader = connect_store();
+	writer = connect_store();
+	assert(has_fcontext(reader, "/local"));
+	assert(has_fcontext(writer, "/local"));
+
+	fail_back = true;
+	check(!can_begin(),
+	      "a transaction begins: ", "the store of before is not put back");
+	assert(!fail_back);
+	check(access(STORES "/previous", F_OK) == 0,
+	      "the store of before: ", "is gone");
+
+	/* The next one takes that store, and not the empty one that is
+	 * made where there is no active store. */
+	sh = begin();
+	install(sh, "base", base);
+	add_fcontext(sh, "/good");
+	check(commit(sh) >= 0, "the next commit: ", "fails");
+	check(serial() == 3,
+	      "the next commit: ", "has the number of the one that failed");
+	check(access(STORES "/previous", F_OK) != 0 && errno == ENOENT,
+	      "the store of before: ", "is left where it was moved");
+
+	check(has_fcontext(reader, "/good"),
+	      "a connection that has read the commit that failed: ",
+	      "does not find the records of the next commit");
+	check(!has_fcontext(reader, "/local"),
+	      "a connection that has read the commit that failed: ",
+	      "still finds its records");
+	assert(semanage_disconnect(reader) >= 0);
+	semanage_handle_destroy(reader);
+
+	assert(semanage_begin_transaction(writer) >= 0);
+	add_fcontext(writer, "/mine");
+	check(commit(writer) >= 0, "the commit of that connection: ", "fails");
+	reader = connect_store();
+	check(has_fcontext(reader, "/mine"),
+	      "the commit of that connection: ", "loses its records");
+	check(has_fcontext(reader, "/good"), "the commit of that connection: ",
+	      "loses the records of the commit before it");
+	check(!has_fcontext(reader, "/local"),
+	      "the commit of that connection: ",
+	      "writes the records of the commit that failed");
+	assert(semanage_disconnect(reader) >= 0);
+	semanage_handle_destroy(reader);
+}
+
 /* The vendor: one commit to the store that becomes the read-only one.  The
  * paths of a store are set once in a process, so this is one of its own. */
 static void commit_vendor_store(void)
@@ -966,8 +1146,8 @@ static void test_vendor(enum failure how)
 	install(sh, "other", "(type other_t)");
 	check(commit(sh) >= 0, "the next commit: ", "fails");
 	check(count_modules() == 2, "the next commit: ", "stores no module");
-	check(serial() > 1,
-	      "the next commit: ", "has a number of the read-only store");
+	check(serial() == (how == VENDOR_STORE ? 4 : 2),
+	      "the next commit: ", "has another number");
 	check(access(FC_LOCAL, F_OK) != 0 && errno == ENOENT,
 	      "left from the commit that failed: ", FC_LOCAL);
 	check_loaded();
@@ -1017,6 +1197,10 @@ int main(void)
 				test_subs();
 			else if (i >= VENDOR)
 				test_vendor(i);
+			else if (i == READER)
+				test_reader();
+			else if (i == FIRST_READER)
+				test_first_reader();
 			else if (i >= STORE_STAYS)
 				test_store(i);
 			else if (i >= LOST)
-- 
2.56.1

