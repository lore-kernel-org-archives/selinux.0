Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.219.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798660226;
	b=Oo5o2iUsKO3TXa/VdvmiTkA8GxVm8wSoFGiD2wLAHJKAhJAzOfAKPFcU/keK8er2/Mgo
	 PjadDYmvY6AYDNg83fB1kXyP5DnYKHERAqNw5NOfcwUwa8JFZsTlgRZ2/mSx8Ve1uTXhM
	 fTCtlGVFefMKIDWTyfP3W2VMJGdEJTtRUFuFJ7MKF8CtDdKpZwBdDTwba0EoSjm/ClHnx
	 AjwY3+WHtCOH3A9JkN1N9VMpyPF6vRyUOr0zAwGcIRD4/tFb/GaRzXX97CSuHXGQ4C6Ac
	 71Io94uS6k4RmoNKsjHf7Ull6XkitDrux/UGOftmtGQVLMF4hZqo9Ae1ozZx0M+s7aw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798660226;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=Odl17R+BISwysGTZduE71YeeNxc1375MMWi0/5oII2g=;
	b=u0tLQv8zyEW4Uceq/okbjAh/cekR+zShDYhG+RfJbVkJINYkROzXHq6GjMdroiE3lE3V
	 UjdC1+YcKItkbbklld+CKBiPzvNSFlWJh1nfWStPnB1NIGS3zDFmk0+1BI4WRQuBL5f4z
	 zIHkogeBLXR5KNUPcB3Rkl72Ic6/XFV1a5vnM99pzm2ZiiMsdcxLVga+Nn6YonirBe86D
	 ne4YtFCj0q+VC2CGJd6xr6NMHFs1vbljveGj8XHZ82QQH9WkZPtKoFyhQnkVuwFf0EE7e
	 iIdcvsAQcgK8XqC/8fVPAZyZpdahWY11rVw5UtvKyV1w6OO3dd7q5h6smVe2Plpdcrg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=sMzhGGeC;
	arc=none smtp.remote-ip=209.85.219.48
Received: from mail-qv1-f48.google.com (mail-qv1-f48.google.com [209.85.219.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DDF16606A68D
	for <selinux@vger.kernel.org>; Wed, 30 Dec 2026 19:50:25 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DDF16606A68D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=sMzhGGeC
Received: by mail-qv1-f48.google.com with SMTP id 6a1803df08f44-924824cbf5eso81303686d6.0
        for <selinux@vger.kernel.org>; Wed, 30 Dec 2026 11:50:25 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798660225; x=1799265025; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Odl17R+BISwysGTZduE71YeeNxc1375MMWi0/5oII2g=;
        b=sMzhGGeCCHLJZL3oIOtIIRN+emGOmA3Qf2Ue7aRypfh0E4Q832Pd+VtoXb/7jGNxA3
         K9IYwuEYhqkEnapJBFo739b8emjvo44XRveBewxJojaBQJpQDXW7FUBx2CoVx8QTs4Hp
         qaS95CxoBze6MQJbsfom4lMiDtubjISL5StaFKZ9e9T3oJ/MD6tpZmTBGVfjPuj0tpxy
         PX7C/9R/EFvE1dVbHM2SXWIkrA33m1UtEeycitefIjVsc8xHSSsT9JdhLUIw26QaYZa9
         0NpnAU52uOn/fUXl+K2wQobh5/e0QKQsIHDt8YKu1E9pQQ2hSl9mAvJD7N7YojPheR90
         3h2Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798660225; x=1799265025;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=Odl17R+BISwysGTZduE71YeeNxc1375MMWi0/5oII2g=;
        b=MhAJFU0e6mj2mxHkonTqCohLW/UNXCrJwtnF4En4Bm8/26ly6/ByBAnDwCYBoYSr0y
         39SwHZbZvROnkVQL+MfunlGlAmzzqLQxwOBR84eUwKXZl+jUxLn7S/8QmBxJGjXwiuwR
         vz4LD08jvQNdDcbgnO23xg3frkcsoRv1DdhszIpxmN0yX/KPzNUY+aMCk89/PiRsm0L8
         3SVAkDUSPCu9x2ozhmN7ToaO5horbdqN851n6DA1znfgLWN4ugJP4VA4TpqOsbTtlhm8
         1xqRCb938U3v2p77HepMsa0RYPieUmD3pZfEMiavLhcY7Fa07wLU+9UZ/KbTW0Ygy/9l
         QGeQ==
X-Gm-Message-State: AB4q+uE4fozlk0EIUJ3Y2QEtrW+Z0Oz6dX8Bmtbb7v2Sklbh10q3nh4+
	xVM6wWd8p3UA/W9cyh+JSsW6FxabvCNdhYpqCbIM2es/hUmupWBDFvSJk7Y7KzEG
X-Gm-Gg: AZFdTZe8d0yzB3J6KpeBxzYOWhGOl/R1M3S+oGZDRWfkmipbQ2IezGLeyLvKde5mwc3
	nsJlvvQ20E+yUByn4Dg5p0K9HeCD2TVcq8pjlTteiBl27qxvttT0aeuIEsVQf62Dvs8Lb3RtHR4
	z+pG+ctRN4t6jtkElPQJmLIZSbAY83qcFsA/Iu9QV7fu6gpOin3naMHz6oLi9v8iKAKF7G8JP6u
	NGXXkcD3pHTKmSd57V6k4/vHsnl7fu74qTMz0nlMPmDJJRkRVnl4a/nyLGb0GQI9QTPpK/gPYAE
	QvCqN8nqipvLbgJPu9uTUKIVvMtB+GoiExHK1hgpag00G6QQoYa9dWsM7ed8jeY6QEYwi3rbdH7
	Dz8BvrSTSUlJX7H+0HQLFJNovs9ldHhfSidwCwrcVQxx1kYhPfahNn8mmL+hsYWl/8qvBkY44Lp
	a7Vn9mwjDvEPugNRbkUs9IeEVdmtuN5F2TldJl5cyvlNEdQKL2T5f8DoQklv2l78WPpjaElI5Tx
	U5GNwX0buIy/g+qQ5vEDNnJ2lfku+3lCV0oxYAJxauWqHvMxG50BrXgz53I7jyAcJEgHgSNVQu8
	+0hiLDVAU4FIAtrDMm13PplaBVskE+mZusdn9CU1n4p4Q1MqWUonuCYSRP//e7XXt9IAku0Lall
	u+o/jDj0ErqVpb0AgDl2NkFCkZh8ie6xFez6JJ3/Jnjwq6STtT8jY0kLGDhB6xdmfIWF8wMjzzK
	1VQBbreML2wHF7z+Mv6WPzKJCWiUS0tcTNIupCy0On3SZXskTfsNFleAiAimAeUuXTPsgE
X-Received: by 2002:a05:6214:20ef:b0:924:7d82:f1a2 with SMTP id 6a1803df08f44-9249fe0246fmr479022796d6.19.1798660224739;
        Wed, 30 Dec 2026 11:50:24 -0800 (PST)
Received: from fedora (ec2-52-70-167-183.compute-1.amazonaws.com. [52.70.167.183])
        by smtp.gmail.com with ESMTPSA id 6a1803df08f44-9248314a9basm269284746d6.21.2026.12.30.11.50.24
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 30 Dec 2026 11:50:24 -0800 (PST)
From: Stephen Smalley <stephen.smalley.work@gmail.com>
To: selinux@vger.kernel.org
Cc: plautrba@redhat.com,
	omosnacek@gmail.com,
	jason@perfinion.com,
	jwcart2@gmail.com,
	cathy.hu@suse.com,
	Stephen Smalley <stephen.smalley.work@gmail.com>
Subject: [PATCH 06/37] libsemanage: find the store of before a first commit after a read-only one
Date: Wed, 30 Dec 2026 14:47:36 -0500
Message-ID: <20261230194807.4107545-7-stephen.smalley.work@gmail.com>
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

With ro-store-root, a commit that fails and cannot put everything back
leaves a store on which no transaction begins any more, if it was the
first commit to the writable store.

A commit keeps a record of the files that it replaces, with the commit
number of the store that they belong to.  The next transaction looks
for the store with that number, as the active store or as the previous
one, to put it back with the files.  The commit took the number that
it counts from for it.  Since commit 6f3f18c123c2 ("libsemanage:
number the first commit after the one of the read-only store") that is
the number of the read-only store for the first commit to the writable
one, and the writable store of before that commit has no number at
all.  With a read-only store that has had one commit, the record says
"commit 1 2", the store of before reads as 0, and
semanage_begin_transaction() fails with "The store of before the
commit that failed is neither ... nor ...", also when the commit
itself has moved that store back and only the installed files are
still to be put back.  Nothing is loaded or put back by a later try.

Record the number that the directory of the active store has when the
commit begins to replace it, which is the one that is looked for.  It
is the number that the commit counts from in every other case.

The test makes the first commit to a writable store fail, with a
read-only store that has commit number 1: once with load_policy
failing for the policy of the commit and for the one of before, so
that the files stay to be put back, and once with the store of the
commit left as the active one.  The next transaction begins, puts the
store and the files back and can be committed.

A record that 3.12.2 has written in this case still names the number
of the read-only store, and is not recognized.

Fixes: aa12739daa16 ("libsemanage: put the installed files back when a commit fails")
Signed-off-by: Stephen Smalley <stephen.smalley.work@gmail.com>
---
 libsemanage/src/semanage_store.c              | 24 +++--
 .../tests/regression/test_failed_install.c    | 97 +++++++++++++++++++
 2 files changed, 115 insertions(+), 6 deletions(-)

diff --git a/libsemanage/src/semanage_store.c b/libsemanage/src/semanage_store.c
index a8d3f6b09b46..0ec0e1d64c0f 100644
--- a/libsemanage/src/semanage_store.c
+++ b/libsemanage/src/semanage_store.c
@@ -2320,8 +2320,8 @@ cleanup:
  * they were: see semanage_find_higher_policies().
  *
  * The record names the files that are kept and those that were not there,
- * and has the commit number of the store that they belong to and the one
- * that the store gets with the commit.  It is written last and by a rename,
+ * and has the commit number of the store that they belong to, as its own
+ * directory has it, and the one that the store gets with the commit.  It is written last and by a rename,
  * and is removed first: the kept files count if and only if it is there,
  * and the commit is made when it is gone.  The number of the active store
  * does not tell: it is that of the commit while its files are installed,
@@ -2338,7 +2338,9 @@ enum semanage_prev_file {
 };
 
 struct semanage_prev {
-	int old; /* commit number of the store that the kept files are of */
+	/* The commit number that the store which the kept files are of has in
+	 * its own directory: 0 if it has none, as before the first commit. */
+	int old;
 	int new; /* commit number of the store that replaces it */
 	enum semanage_prev_file file[SEMANAGE_FINAL_PATH_NUM];
 	/* the versions of the kernel policies with a higher version than the
@@ -3140,7 +3142,7 @@ int semanage_recover_final(semanage_handle_t *sh)
  * values on error. */
 static int semanage_commit_sandbox(semanage_handle_t *sh)
 {
-	int commit_number, fd, retval;
+	int commit_number, fd, retval, before = 0;
 	char write_buf[32];
 	const char *commit_filename =
 		semanage_path(SEMANAGE_TMP, SEMANAGE_COMMIT_NUM_FILE);
@@ -3209,9 +3211,19 @@ static int semanage_commit_sandbox(semanage_handle_t *sh)
 
 	retval = commit_number;
 
+	/* The number that the active store has in its own directory, which
+	 * is what tells it from the store of the commit when one of them
+	 * has to be put back.  It is not always the number that the commit
+	 * counts from: the first commit to a writable store continues from
+	 * the number of a read-only store, see semanage_direct_get_serial(),
+	 * and the writable store of before has none. */
+	if (semanage_store_serial(sh, SEMANAGE_ACTIVE, &before) < 0) {
+		return -1;
+	}
+
 	/* keep the installed files, to put them back if the install fails */
-	if (semanage_save_final(sh, final_exists, commit_number - 1,
-				commit_number, &prev) < 0) {
+	if (semanage_save_final(sh, final_exists, before, commit_number,
+				&prev) < 0) {
 		return -1;
 	}
 	if (semanage_get_active_lock(sh) < 0) {
diff --git a/libsemanage/tests/regression/test_failed_install.c b/libsemanage/tests/regression/test_failed_install.c
index 5eebb1d8b5e9..753bd171dae3 100644
--- a/libsemanage/tests/regression/test_failed_install.c
+++ b/libsemanage/tests/regression/test_failed_install.c
@@ -36,6 +36,10 @@
  * by a record that it cannot read.  The same holds for the store of before
  * the commit, where that could not be made the active one again.
  *
+ * With a read-only store, the first commit to the writable one continues
+ * from the commit number of the read-only store, which the writable store
+ * of before does not have: it is found again all the same.
+ *
  * The path substitutions that a transaction sets are one of these files.
  * A transaction that sets none leaves the installed ones alone, also when
  * its commit fails, and none begins while the files that an earlier one has
@@ -64,6 +68,7 @@
 #define RUNS "load.sh.runs"
 #define HOOK "load.sh.hook"
 #define CONTEXT "system_u:object_r:test_t:s0"
+#define VENDOR_ROOT "/usr/lib/selinux"
 
 /* Keep what is to be loaded and count the runs; run load.sh.hook if there
  * is one; fail while load.sh.refuse exists. */
@@ -82,6 +87,8 @@ static const char conf[] =
 	"[load_policy]\npath = /bin/sh\nargs = load.sh\n[end]\n"
 	"[sefcontext_compile]\npath = /bin/cp\nargs = $@ $@.bin\n[end]\n";
 
+static const char vendor_conf[] = "ro-store-root = " VENDOR_ROOT "\n";
+
 static const char base[] =
 	"(mls true)"
 	"(class file (read write))"
@@ -122,6 +129,8 @@ enum failure {
 	UNREADABLE, /* as BLOCKED, then the record cannot be read */
 	STORE_STAYS, /* load_policy fails, the store cannot be moved back */
 	NO_STORE, /* load_policy fails, the store of before is not there */
+	VENDOR, /* as BLOCKED, for the first commit after a read-only store */
+	VENDOR_STORE, /* as STORE_STAYS, for that commit */
 	SUBS_ONLY, /* the path substitutions without another change */
 };
 
@@ -134,6 +143,8 @@ static const char *const names[] = {
 	"the record of the files of before cannot be read",
 	"load_policy fails and the store of the commit stays",
 	"load_policy fails and the store of before is not put back",
+	"the files are not put back after the first commit to a writable store",
+	"the store of the first commit to a writable store stays",
 	"only the path substitutions are set",
 };
 
@@ -160,6 +171,7 @@ static bool saving;
 static const char *replaced;
 static bool have_acl;
 static int failures;
+static const char *store_root;
 
 static void check(bool ok, const char *what, const char *name)
 {
@@ -320,6 +332,8 @@ static semanage_handle_t *connect_store(void)
 	if (!getenv("VERBOSE"))
 		semanage_msg_set_callback(sh, NULL, NULL);
 	semanage_select_store(sh, STORE, SEMANAGE_CON_DIRECT);
+	if (store_root)
+		semanage_set_store_root(sh, store_root);
 	semanage_set_create_store(sh, 1);
 	semanage_set_reload(sh, 1);
 	semanage_set_check_contexts(sh, 0);
@@ -878,6 +892,87 @@ static void test_store(enum failure how)
 	check_loaded();
 }
 
+/* The vendor: one commit to the store that becomes the read-only one.  The
+ * paths of a store are set once in a process, so this is one of its own. */
+static void commit_vendor_store(void)
+{
+	semanage_handle_t *sh;
+	int status;
+	pid_t pid;
+
+	fflush(stdout);
+	pid = fork();
+	assert(pid >= 0);
+	if (!pid) {
+		store_root = VENDOR_ROOT;
+		sh = begin();
+		install(sh, "base", base);
+		assert(semanage_fcontext_set_subs(sh, OLD_SUBS) >= 0);
+		assert(commit(sh) >= 0);
+		_exit(0);
+	}
+	assert(waitpid(pid, &status, 0) == pid);
+	assert(WIFEXITED(status) && WEXITSTATUS(status) == 0);
+}
+
+/* The first commit to the writable store, where the policy is that of a
+ * read-only store, has the number after the one of that store.  The
+ * writable store of before the commit has none. */
+static void test_vendor(enum failure how)
+{
+	semanage_handle_t *sh;
+	unsigned int before;
+	char text[sizeof(conf) + sizeof(vendor_conf)];
+
+	commit_vendor_store();
+	snprintf(text, sizeof(text), "%s%s", conf, vendor_conf);
+	write_file("etc/selinux/semanage.conf", text);
+	check(count_modules() == 1, "the read-only store: ", "is not read");
+	check(serial() == -1, "the writable store: ", "has a commit number");
+	save_installed();
+	check_loaded();
+	before = runs();
+
+	/* Neither the policy of the commit nor the one of before is loaded,
+	 * so the files of before stay where they are kept; or the store of
+	 * the commit cannot be moved out of the way again. */
+	write_file("load.sh.refuse", "\n");
+	if (how == VENDOR_STORE)
+		write_file(HOOK, "mkdir -p " STORES "/tmp/taken\n");
+	rejected_commit();
+	if (how == VENDOR_STORE)
+		assert(unlink(HOOK) == 0);
+	assert(unlink("load.sh.refuse") == 0);
+	check(access(RECORD, F_OK) == 0,
+	      "the record of the files of before: ", "removed");
+	if (how == VENDOR_STORE)
+		check(serial() == 2, "the active store: ",
+		      "is not the one of the commit that failed");
+	else
+		check(serial() == -1 && runs() == before + 2,
+		      "the active store: ", "is not the one of before");
+
+	/* The next transaction puts the store and the files back. */
+	check(can_begin(), "no transaction begins: ",
+	      "the store of before has no commit number");
+	if (failures)
+		return;
+	check_installed();
+	check_loaded();
+	check(access(SAVED, F_OK) != 0 && errno == ENOENT,
+	      "the next transaction: ", "leaves the files of before");
+	check(count_modules() == 1, "the store: ", "its modules changed");
+	sh = begin();
+	install(sh, "other", "(type other_t)");
+	check(commit(sh) >= 0, "the next commit: ", "fails");
+	check(count_modules() == 2, "the next commit: ", "stores no module");
+	check(serial() > 1,
+	      "the next commit: ", "has a number of the read-only store");
+	check(access(FC_LOCAL, F_OK) != 0 && errno == ENOENT,
+	      "left from the commit that failed: ", FC_LOCAL);
+	check_loaded();
+}
+
 static int remove_entry(const char *name, const struct stat *sb, int flag,
 			struct FTW *ftw)
 {
@@ -920,6 +1015,8 @@ int main(void)
 
 			if (i == SUBS_ONLY)
 				test_subs();
+			else if (i >= VENDOR)
+				test_vendor(i);
 			else if (i >= STORE_STAYS)
 				test_store(i);
 			else if (i >= LOST)
-- 
2.56.1

