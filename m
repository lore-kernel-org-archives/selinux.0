Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.219.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798660237;
	b=I+m4/WGVhNrKxuVYoUrwQ+w9CLBxvzX748gfRAh3UwJKOh7TfNJRWVsDZGns+Pvxdw00
	 9XQUfFb5y2YJCKm/gL4cKfdPGZByqETanhtBfv7St+FajW5b7cjhFz9u9lzyirjoxnDVX
	 Gp1DvLfBj0alc8QnH1hmu+IdPU60IsJ/NkmA4w2dQ5/WGQJKkWqWrusOjgz2MrxoE3FPi
	 N3GnNpa2ZH5NkG8BWtKnfhPRqvyNU1Zd3k1aGJs80qbw7/iQNG0fL5PBJf4Acqk2WNx5z
	 YMQNrQr9jXVexARX8UpGgECe+Tg/cqfarQF5cOnlvF2+wgaL2o/gP+d4g7QXjvS4g3A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798660237;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=sF9XqrS3Lwx13WozlLtkxEQhgQ+ntuHYgpRjkvdFgco=;
	b=e34QIAiWPNG6hsTsP2/UZZCmJtxhJx8zwSllL7jWAZhakf+LMIydIHI0IP9Av4lJk9hc
	 h7dVmEJKxuLIhqwANSWICYD8kEdozOiw31OiaCtWlK2fqCVVVCIzAKtIrMtBUe6lw4HKz
	 due91IC7OLNhBkdrocSeyCprfWoyyyrIRWpT/nEVtLsTNXt1ghenc2VjNAL2c3ZcBjE7R
	 Eici8xkGVVDxQG1IIFu+5FlTmvyYOCt5qByp0qO7nTcKcJqim+CZPauyC8pVlhlNPZ/Xb
	 VIvmtnleiMNhE49FKM8GJ4CZXAbGMNF1AG8OwM3U3SkC8Jp4UMeeD0vKq91n0MQdxkg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="zYm9T3q/";
	arc=none smtp.remote-ip=209.85.219.50
Received: from mail-qv1-f50.google.com (mail-qv1-f50.google.com [209.85.219.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 38ED4606A683
	for <selinux@vger.kernel.org>; Wed, 30 Dec 2026 19:50:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 38ED4606A683
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=zYm9T3q/
Received: by mail-qv1-f50.google.com with SMTP id 6a1803df08f44-92110499585so82606516d6.0
        for <selinux@vger.kernel.org>; Wed, 30 Dec 2026 11:50:36 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798660236; x=1799265036; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=sF9XqrS3Lwx13WozlLtkxEQhgQ+ntuHYgpRjkvdFgco=;
        b=zYm9T3q/1XzDj9gPSqv0926N1cxRSUqf/csTkaMV6onAJsE1RjUta2+/1bdzftncKd
         J3sVlnjQrciGEMuZZd6Rcy/AydGIP6jCT27VdtMH0nOY1omFgn9+pKFiNzji/rOILVs6
         W7+Zyvo5yo/wCrhE/NLm8lKqgSGIDTBkBqimDL/ZcU6y3k3kwUIdxT3c0Ve7C6F3p1Ev
         cV+QxJZeFvUIus6T3FwSJL1CRUh9iwHrrryKH6lwqFsmunHcx9Dw+ZGrs5Qi3/Nl/+yU
         bFg+ue2C5BVcvc4M4uho+nF57mNOJEAzEIuKOcs3SIyGF6wUHDvB66+dt1qndnoQmbRL
         1rbA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798660236; x=1799265036;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=sF9XqrS3Lwx13WozlLtkxEQhgQ+ntuHYgpRjkvdFgco=;
        b=MpmO/wvkeAkpob7GHpbs1O+pmzL8Y6Yb/hY/gn/GrkYicYL103scwYB5T6tDfcyveo
         Hvjn/qgFjb/6A89MLjff0+RIIXTKkDVsSDd/1mE4UjGRWNvMpzbT2OVwfjbNH2CB5D1x
         tBNxXcSY+dWw6w9NaniHyr872DmwmnikbBb42+xUXOWKb9sbYRm8AyekWNt+sgUfeO79
         yOSNqnu37djtaODoedYe0NOTst4X+rqO7b8u017RQGM2NLFdHEJAmlBqAviFnDSATBIJ
         IoPODnxhT/ko+deSIE3s6BZShC3S+9zvDU/dsBE7OjrGDNTZxODH1TaPxs0FNHwoGx54
         Ynnw==
X-Gm-Message-State: AB4q+uG2gflih2mApLmrf8wznWijXfupLZEjweWpfRJBAKxTbH00/QST
	DlieBGx/Zb/XZ48ePfsztyobxe3W7uzWr70zqtL9t10F2A5oBVjRMLVTpN6mdaCa
X-Gm-Gg: AZFdTZcBfoM6nKrCy/h0WodahhNk83brJtpoxC2NWR0qEoCVJfjB4gKOSo59PYkYbN1
	nWBlMubUkLMTWedd7TzmZw3hXB5qz0NYWQ+Bw5y5KsvBppPaCJBD+gmqfcw0s9kJY6tNeTt2tZL
	M503lAmXFEk/8V4fLg+NGBEseF19TAyPmU788zzz27LKsW9yO3MPyQHlKs3kedU/CAAtOAol5bm
	3nmQVRHR/Z4MKdSWjiLGi4m9F7HqgrQnaAC7qX9wSQpWS8Hk4LWR2GnurPaGDdEVpg9pZ4MNlj4
	1msqd5tcnVeGDm9CGN3ZJR/VB1MpF5PyGcah+hjzOmesJTdAr8X577mhmLaYiZaoPWkWXDMdW71
	FzRHicF8HE63cW5opcK3dNmhDADvoDiNgZ1BcJDjmA6GeREajAGVmR+/BxnRYeB7siM9Co98R2j
	hfEkeG51QgCc4AEkgvSfSdShswhT5cNSmKPZ3Vc8SVVHTSFO2AZOpANNcePTG6OXhOBStNLul1p
	7xF0CmmcU3GoESTg6wWcvuFiccZq2sjn6/pGvARdTU4PHR9eKg5yjHE7gSp5XnDTeZClPuZbTQD
	M3BhZkQU9ObMpOeXChhT7cyejG1h15h7HMYusxOSSxL2i/UEWAifhHzp/G6PNDpnPWp3BJzHgsy
	rWQH0IX9xsUeCDM7dQxtbUSx1oyq7aY3Drx0TdBd//lbV2Y4yJcNx08hmaDaeaoPWnehdOwpgaA
	wYFKF+k3p+sxZSuz93PP5MjCgcsHNxIzo5cK6ATDkWXdlI42p0PHREm9hwKrAU+lhLuMrf
X-Received: by 2002:a05:6214:4992:b0:924:880c:7ebc with SMTP id 6a1803df08f44-9249fdd827bmr467357876d6.45.1798660235669;
        Wed, 30 Dec 2026 11:50:35 -0800 (PST)
Received: from fedora (ec2-52-70-167-183.compute-1.amazonaws.com. [52.70.167.183])
        by smtp.gmail.com with ESMTPSA id 6a1803df08f44-9248314a9basm269284746d6.21.2026.12.30.11.50.35
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 30 Dec 2026 11:50:35 -0800 (PST)
From: Stephen Smalley <stephen.smalley.work@gmail.com>
To: selinux@vger.kernel.org
Cc: plautrba@redhat.com,
	omosnacek@gmail.com,
	jason@perfinion.com,
	jwcart2@gmail.com,
	cathy.hu@suse.com,
	Stephen Smalley <stephen.smalley.work@gmail.com>
Subject: [PATCH 24/37] libsemanage: describe how to restore the installed files by hand
Date: Wed, 30 Dec 2026 14:47:54 -0500
Message-ID: <20261230194807.4107545-25-stephen.smalley.work@gmail.com>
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

When a commit fails and the previous store or the previously
installed files cannot be restored, a message tells the admin what
to do by hand: move the store to continue with into place, remove
the kept files, and rebuild the policy.

That is sufficient only if the installed files are already the
previous ones.  They need not be.  If the failed commit's store is
still the active one, or one of the files could not be restored, the
installed files are those of the failed commit, and the only copy of
the previous ones is among the kept files.  Rebuilding the policy
writes only the files that the store contains.  So after moving the
previous store into place and removing the kept files:

  - file_contexts.subs remains that of the failed commit, because
    path substitutions are not kept in the store, and

  - a file that the previous store does not have, such as
    file_contexts.local after the first commit to a writable store,
    also remains, with the failed commit's rules.

Describe how to restore the files.  The record lists them by their
paths relative to the directory of the installed files: files on
"kept" and "higher" lines are moved back from where they are kept,
and files on "absent" lines are removed.  This applies when
continuing with the previous store; when continuing with the failed
commit's store, its files stay.

Following the old message could go wrong in two more ways.  If the
failed commit's store is still the active one, its directory
occupies the place where the store to continue with has to go: mv
then moves the previous store inside that directory, and semodule -B
rebuilds the failed commit's store without any error.  Say to move
the existing directory away first.  Also, mv refuses to move a kept
file onto the installed one when both are the same file, which is
the case when that file has already been restored: say that this is
expected.

There is also a case in which nothing needs to be done by hand, and
in which the last step as previously described cannot work.  When
the kernel refuses every policy load, as with secure_mode_policyload,
the commit fails, the previous store and files are restored, and
reloading the previous policy fails as well.  Nothing else is wrong
then, and it stays that way: a transaction that reloads the policy
does not begin, and semodule -B is such a transaction.  A transaction
that does not reload the policy completes the recovery (see commit
aa12739daa16), and semodule -n now performs one.  Mention it first,
and for the last step.

The message is now:

    If the next transaction fails in the same way and the only
    problem is that the previous policy cannot be reloaded, run a
    transaction that does not reload the policy, such as semodule -n
    -B; the installed policy is then loaded by load_policy or at the
    next boot.  Otherwise this can be fixed by hand.  The store to
    continue with must be the directory <root>/active: if another
    directory is there, move it away first, then move the store to
    continue with there.  If you continue with the store from before
    the failed commit, restore its installed files as well:
    /etc/selinux/<store>/.semanage-prev/record lists them by their
    paths relative to /etc/selinux/<store>.  Move the files on its
    "kept" and "higher" lines there from
    /etc/selinux/<store>/.semanage-prev (if mv says that they are the
    same file, that file is already restored), and remove the files
    on its "absent" lines.  Then remove
    /etc/selinux/<store>/.semanage-prev and rebuild the policy with
    semodule -B, or with semodule -n -B if the policy cannot be
    loaded.

The test follows the message, using the record, including when the
installed files have already been restored.  It also covers the case
in which the failed commit's store remains active: the installed
files are the previous ones (the same files, not copies) before the
policy is rebuilt, and the path substitutions and file_contexts.local
are as they were once it has been rebuilt.

A new test case has load_policy refuse every load: the commit fails
with the previous files installed, no transaction that reloads the
policy begins, the message names the kind that does not, and such a
transaction begins, commits without a reload and leaves nothing
behind.

Fixes: cfc4c2f5d2c5 ("libsemanage: take back a store that a failed commit of 3.12.2 has left")
Signed-off-by: Stephen Smalley <stephen.smalley.work@gmail.com>
---
 libsemanage/src/semanage_store.c              |  30 ++--
 .../tests/regression/test_failed_install.c    | 144 ++++++++++++++++--
 2 files changed, 151 insertions(+), 23 deletions(-)

diff --git a/libsemanage/src/semanage_store.c b/libsemanage/src/semanage_store.c
index a37c902f5530..ee36c4eaa14a 100644
--- a/libsemanage/src/semanage_store.c
+++ b/libsemanage/src/semanage_store.c
@@ -3316,6 +3316,8 @@ static int semanage_recover_store(semanage_handle_t *sh,
  */
 int semanage_recover_final(semanage_handle_t *sh)
 {
+	const char *top = semanage_final_path(SEMANAGE_FINAL_SELINUX,
+					      SEMANAGE_FINAL_TOPLEVEL);
 	struct semanage_prev prev;
 	int status, errsv;
 
@@ -3334,20 +3336,26 @@ int semanage_recover_final(semanage_handle_t *sh)
 	if (status < 0) {
 		ERR(sh,
 		    "A commit has failed, and the store or the files that were installed in %s before it could not be put back.  The files are kept in %s%s.",
-		    semanage_final_path(SEMANAGE_FINAL_SELINUX,
-					SEMANAGE_FINAL_TOPLEVEL),
-		    semanage_final_path(SEMANAGE_FINAL_SELINUX,
-					SEMANAGE_FINAL_TOPLEVEL),
-		    SEMANAGE_FINAL_PREV);
-		/* what is left to do when that stays so */
+		    top, top, SEMANAGE_FINAL_PREV);
+		/* What is left to do when that stays so.  Where the store and
+		 * the files are back and only the policy of before is not
+		 * loaded, as when the kernel refuses every load, a
+		 * transaction that does not load the policy completes this,
+		 * and one that loads it never begins.
+		 *
+		 * Otherwise the installed files can still be those of the
+		 * commit that failed, and building the policy again makes
+		 * only the ones that the store has: the path substitutions
+		 * are not in it, and a file that the store of before does not
+		 * have is left as it is.  To go on with that store, its files
+		 * are put back as well. */
 		errsv = errno;
 		errno = 0;
 		ERR(sh,
-		    "If the next transaction fails in the same way, this can be put right by hand: move the directory of the store to go on with to %s if it is not there, remove %s%s, and build the policy again with semodule -B.",
-		    semanage_path(SEMANAGE_ACTIVE, SEMANAGE_TOPLEVEL),
-		    semanage_final_path(SEMANAGE_FINAL_SELINUX,
-					SEMANAGE_FINAL_TOPLEVEL),
-		    SEMANAGE_FINAL_PREV);
+		    "If the next transaction fails in the same way and the only problem is that the previous policy cannot be reloaded, run a transaction that does not reload the policy, such as semodule -n -B; the installed policy is then loaded by load_policy or at the next boot.  Otherwise this can be fixed by hand.  The store to continue with must be the directory %s: if another directory is there, move it away first, then move the store to continue with there.  If you continue with the store from before the failed commit, restore its installed files as well: %s%s%s lists them by their paths relative to %s.  Move the files on its \"kept\" and \"higher\" lines there from %s%s (if mv says that they are the same file, that file is already restored), and remove the files on its \"absent\" lines.  Then remove %s%s and rebuild the policy with semodule -B, or with semodule -n -B if the policy cannot be loaded.",
+		    semanage_path(SEMANAGE_ACTIVE, SEMANAGE_TOPLEVEL), top,
+		    SEMANAGE_FINAL_PREV, SEMANAGE_FINAL_PREV_RECORD, top, top,
+		    SEMANAGE_FINAL_PREV, top, SEMANAGE_FINAL_PREV);
 		errno = errsv;
 		return -1;
 	}
diff --git a/libsemanage/tests/regression/test_failed_install.c b/libsemanage/tests/regression/test_failed_install.c
index 119b76ed366d..d467dc17dff6 100644
--- a/libsemanage/tests/regression/test_failed_install.c
+++ b/libsemanage/tests/regression/test_failed_install.c
@@ -5,6 +5,7 @@
 #include <errno.h>
 #include <ftw.h>
 #include <glob.h>
+#include <limits.h>
 #include <signal.h>
 #include <stdarg.h>
 #include <stdbool.h>
@@ -143,7 +144,9 @@ enum failure {
 	VENDOR_OLD, /* as VENDOR, with the record that 3.12.2 has written */
 	VENDOR_STORE_OLD, /* as VENDOR_STORE, with that record */
 	VENDOR_CHANGED, /* as VENDOR_OLD, the read-only store has changed */
+	VENDOR_STORE_CHANGED, /* as VENDOR_STORE_OLD, with that change */
 	SUBS_ONLY, /* the path substitutions without another change */
+	REFUSED, /* every load fails, also that of the policy of before */
 };
 
 static const char *const names[] = {
@@ -162,7 +165,9 @@ static const char *const names[] = {
 	"the files are not put back and the record is one of 3.12.2",
 	"the store stays and the record is one of 3.12.2",
 	"the record is one of 3.12.2 for another read-only store",
+	"the store stays and the record is for another read-only store",
 	"only the path substitutions are set",
+	"load_policy refuses every load",
 };
 
 /* A file under etc/selinux before the commit that fails. */
@@ -341,7 +346,7 @@ static void check_loaded(void)
 }
 
 /* The messages of the library while the test wants to look at them. */
-static char told[4096];
+static char told[8192];
 static bool listening;
 
 __attribute__((format(printf, 3, 4))) static void
@@ -1153,10 +1158,38 @@ static int remove_entry(const char *name, const struct stat *sb, int flag,
 	return remove(name);
 }
 
+/* What the message says to do for the installed files, to go on with the
+ * store of before the commit: the record names them. */
+static void put_back_by_hand(void)
+{
+	size_t len;
+	char *data = read_file(RECORD, &len);
+	char *line, *next = NULL;
+	char from[PATH_MAX], to[PATH_MAX];
+
+	assert(data);
+	for (line = strtok_r(data, "\n", &next); line;
+	     line = strtok_r(NULL, "\n", &next)) {
+		if (!strncmp(line, "kept ", 5) ||
+		    !strncmp(line, "higher ", 7)) {
+			line = strchr(line, ' ') + 1;
+			snprintf(from, sizeof(from), SAVED "%s", line);
+			snprintf(to, sizeof(to), INSTALLED "%s", line);
+			assert(rename(from, to) == 0);
+		} else if (!strncmp(line, "absent ", 7)) {
+			snprintf(to, sizeof(to), INSTALLED "%s", line + 7);
+			assert(unlink(to) == 0 || errno == ENOENT);
+		}
+	}
+	free(data);
+}
+
 /* The record names a store that is not found, and the library cannot tell
  * that it is one of 3.12.2: no transaction begins, the messages say what
- * is there and what to do, and doing that works. */
-static void test_by_hand(void)
+ * is there and what to do, and doing that works.  The store of before is
+ * the one to go on with.  With @stays, the store of the commit is still the
+ * active one and its files are the installed ones. */
+static void test_by_hand(bool stays)
 {
 	semanage_handle_t *sh;
 	bool begins;
@@ -1168,26 +1201,110 @@ static void test_by_hand(void)
 	check(!begins,
 	      "a transaction begins: ", "the store of before is not known");
 	check(strstr(told, "commit number 1 by the one with number 2") &&
-		      strstr(told, STORES "/active has no commit number") &&
-		      strstr(told, STORES "/previous is not there"),
+		      strstr(told,
+			     stays ? STORES "/active has commit number 2" :
+				     STORES "/active has no commit number") &&
+		      strstr(told, stays ? STORES
+					   "/previous has no commit number" :
+					   STORES "/previous is not there"),
 	      "the messages: ", "do not say what the stores are");
 	check(strstr(told, "by hand") && strstr(told, SAVED) &&
-		      strstr(told, STORES "/active if it is not there") &&
-		      strstr(told, "semodule -B"),
+		      strstr(told, STORES
+			     "/active: if another directory is there, move it away first") &&
+		      strstr(told, "semodule -B") &&
+		      strstr(told, "semodule -n -B"),
 	      "the messages: ", "do not say what to do");
+	check(strstr(told, RECORD " lists them") && strstr(told, "\"kept\"") &&
+		      strstr(told, "\"higher\"") && strstr(told, "\"absent\""),
+	      "the messages: ", "do not say how to put the files back");
 	check(access(RECORD, F_OK) == 0,
 	      "the record of the files of before: ", "removed");
 	if (failures)
 		return;
 
-	/* The active store is the one to go on with. */
+	/* The store of before is the one to go on with: its files are the
+	 * installed ones again, the files themselves, before anything is
+	 * built. */
+	if (stays) {
+		assert(rename(STORES "/active", STORES "/failed") == 0);
+		assert(rename(STORES "/previous", STORES "/active") == 0);
+	}
+	put_back_by_hand();
 	assert(nftw(SAVED, remove_entry, 16, FTW_DEPTH | FTW_PHYS) == 0);
+	check_installed();
 	sh = begin();
 	semanage_set_rebuild(sh, 1);
 	check(commit(sh) >= 0,
 	      "the commit that builds the policy again: ", "fails");
 	check(serial() == 6, "that commit: ", "has another number");
 	check(count_modules() == 1, "the store: ", "its modules changed");
+	check_subs(OLD_SUBS);
+	check(access(FC_LOCAL, F_OK) != 0 && errno == ENOENT,
+	      "left from the commit that failed: ", FC_LOCAL);
+	check_loaded();
+}
+
+/* load_policy refuses every load, as the kernel does once
+ * secure_mode_policyload is set.  The commit fails, the store and the files
+ * of before are back, and the policy of before cannot be loaded again: that
+ * is all that is left, and no transaction that loads the policy begins.
+ * The messages name the one that does, and it is made. */
+static void test_refused(void)
+{
+	semanage_handle_t *sh;
+	unsigned int before;
+	bool begins;
+
+	sh = begin();
+	install(sh, "base", base);
+	assert(semanage_fcontext_set_subs(sh, OLD_SUBS) >= 0);
+	assert(commit(sh) >= 0);
+	save_installed();
+
+	write_file("load.sh.refuse", "\n");
+	rejected_commit();
+	check(count_modules() == 1, "the store: ", "its modules changed");
+	check_installed();
+
+	told[0] = '\0';
+	listening = true;
+	begins = can_begin();
+	listening = false;
+	check(!begins,
+	      "a transaction begins: ", "the policy of before is not loaded");
+	check(strstr(told, "does not reload the policy") &&
+		      strstr(told, "semodule -n -B"),
+	      "the messages: ", "do not name a transaction without a load");
+	check_installed();
+	if (failures)
+		return;
+
+	/* That transaction: it has nothing to load when it begins, and
+	 * its commit loads nothing either. */
+	before = runs();
+	sh = connect_store();
+	semanage_set_reload(sh, 0);
+	begins = semanage_begin_transaction(sh) >= 0;
+	check(begins, "a transaction without a load: ", "does not begin");
+	if (!begins) {
+		assert(semanage_disconnect(sh) >= 0);
+		semanage_handle_destroy(sh);
+		return;
+	}
+	check(access(SAVED, F_OK) != 0 && errno == ENOENT,
+	      "that transaction: ", "leaves the files of before");
+	check_installed();
+	semanage_set_rebuild(sh, 1);
+	check(commit(sh) >= 0, "the commit without a load: ", "fails");
+	check(runs() == before, "the commit without a load: ", "loads");
+	check(count_modules() == 1, "the store: ", "its modules changed");
+	check_subs(OLD_SUBS);
+
+	/* Loads work again, as after the next boot. */
+	assert(unlink("load.sh.refuse") == 0);
+	sh = begin();
+	semanage_set_rebuild(sh, 1);
+	check(commit(sh) >= 0, "the next commit: ", "fails");
 	check_loaded();
 }
 
@@ -1199,7 +1316,8 @@ static void test_vendor(enum failure how)
 	semanage_handle_t *sh;
 	unsigned int before;
 	char text[sizeof(conf) + sizeof(vendor_conf)];
-	bool stays = how == VENDOR_STORE || how == VENDOR_STORE_OLD;
+	bool stays = how == VENDOR_STORE || how == VENDOR_STORE_OLD ||
+		     how == VENDOR_STORE_CHANGED;
 
 	commit_vendor_store();
 	snprintf(text, sizeof(text), "%s%s", conf, vendor_conf);
@@ -1235,9 +1353,9 @@ static void test_vendor(enum failure how)
 	 * store, unless that store has another one by now. */
 	if (how >= VENDOR_OLD)
 		write_old_record();
-	if (how == VENDOR_CHANGED) {
+	if (how == VENDOR_CHANGED || how == VENDOR_STORE_CHANGED) {
 		write_file("usr/lib/selinux/" STORE "/active/commit_num", "5");
-		test_by_hand();
+		test_by_hand(stays);
 		return;
 	}
 
@@ -1293,7 +1411,9 @@ int main(void)
 			snprintf(path, sizeof(path), "%s/" INSTALLED, root);
 			assert(selinux_set_policy_root(path) == 0);
 
-			if (i == SUBS_ONLY)
+			if (i == REFUSED)
+				test_refused();
+			else if (i == SUBS_ONLY)
 				test_subs();
 			else if (i >= VENDOR)
 				test_vendor(i);
-- 
2.56.1

