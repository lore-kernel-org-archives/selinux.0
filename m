Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.222.175
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798660237;
	b=i1QxOPZRtOLh51SfTg/OdN8IWw7JjM7cExoyoyiAtsT9Ho/9eGNuoSmGexFEDdyxRvEk
	 iaHJCOOlFFvvcQkBdrtAnpdM1wEepHOou5ZUn+DZaFgBLOekegUQl5xEbHQPk0Z930kS/
	 LHZV+T5fwFDHe2GyK56yhRC4aMHXNmSigh4NaZCNE5/Sw7vo9UkOCZEy4MJvboUhUhJYr
	 YNkJgDdwMYJz5G2EafJXoqufmaDASjUeE5orF7VXlvrF/11ZE/+B6qUdTKV6A/YUJikv6
	 yXoMtw/2YQFdomxsMVfwCuuPIryLOtgYP5PhmvoJmR5ynjbC672XU3xzr2COyUnltgQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798660237;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=h253EtBo4thS9DkHSw4AI2u0xYZhrF209ovTdEu3laM=;
	b=0o4muXCkn96EzyGtcO0YwyR41qO1hj0onkv9IeIFuLeg3pZhs4bt20VMyeQs6DOxfCab
	 /gTgxT7nadEUS0K7sOyXmlB5R3KWll5OFupETOUGL6tDRkp17OXLHe8mUtUJbcdIobm7M
	 XPs+Up163s4ZUVhm84V3pcvQ6J0o7UdrmlxagBYjLktgZKd8jhs5vvd9lUbwbXYXKTR6o
	 mxz6rT5YNIURL7GFGd7IiU79aAPYNxTYEJYv7Y6wyA9dgXdC//Uksc7D9xnlfKQAh/OjS
	 dbVa6b1UAHqWSNVmNamCDo6QbPNroNN4m69MvYYTQ3Ub7m2xHSEDDglo3uQ4dLtLx0A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="nYjupVi/";
	arc=none smtp.remote-ip=209.85.222.175
Received: from mail-qk1-f175.google.com (mail-qk1-f175.google.com [209.85.222.175])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5D5D3606A68B
	for <selinux@vger.kernel.org>; Wed, 30 Dec 2026 19:50:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5D5D3606A68B
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=nYjupVi/
Received: by mail-qk1-f175.google.com with SMTP id af79cd13be357-94c9138f7edso943884585a.1
        for <selinux@vger.kernel.org>; Wed, 30 Dec 2026 11:50:37 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798660236; x=1799265036; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=h253EtBo4thS9DkHSw4AI2u0xYZhrF209ovTdEu3laM=;
        b=nYjupVi/E7fnuI6BEaWgH2jrqUQ/2DvAt4x/D15UbVnUsdn1utwyyiyTbFCKPOSyaj
         /ZLPBsCxrIyekoKfElYZwqdhR+yb400cFKuE8i1p5aelnh6OfkCXKHn8PLI9K/XeKASG
         adi6gGzS61Ee2NHfZ/fEv6d1/TXfvGiFRWWcUTJ+IbAqcBpv97ntSswhXkfDdQ0cNHi7
         Hmr2L4jKYsUBjytjvF0kOeWFUFZBezxvTHxekBpw6ga/iJZMRAhgWLbeZd+JdGlSuAaZ
         RF2dvWf2KfWroMSaFf7S3mjzonEKmwhuf0CzmDLQHIWQNxE4+wOFwx4vAV9IGDil+1gm
         WO+w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798660236; x=1799265036;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=h253EtBo4thS9DkHSw4AI2u0xYZhrF209ovTdEu3laM=;
        b=kNgJfgdqtt2YEJ0W8IqbflVzXjB9UOgFT62iTUvtMfUiHts0ojPVFQ+x04zv4yPulY
         K4ngLkl5BZoYptqdq+vKaschPdZrBSjL2FbVPLFqfGWm0FAO/r8ZSLuzZRGNoH1T044a
         5z2kzUAfNEsqwS1mzb6E1SdQxDqyz2njmGDx3r2k5N1aS2RgvLeKq3rRKU+ppI0ACg1E
         iBNo4fI2yaV7tAEUqRWdYnG8yKNvHsOmtu+yFJ3EIa+v+4MKWnIute5qaCBZqadj2/mz
         Zarl6T+MfG/4z5nA7Doo73s6zgpHGF3vXy4L3V0k76aZlun5reIp9eNr3Ah0p5eY+SPf
         VlfQ==
X-Gm-Message-State: AB4q+uHFu+hcYCImuLT2Wp8zn/EYh4E94R8+o2h9dUZizcHEzeZSd8pq
	huTL/bVddqA69Oms0jY5nmieJN8xV36wlOm+zVRu+k/dSJOMdy2T5uZcA5eJ2dV/
X-Gm-Gg: AZFdTZdGacnw9V9cD79fGuzPbL8CJ+udzo1h0a2EgZ8PFyinfg7hkmOgQXgSZUKH5m4
	87BoATo8sY4DG54/lxAy34JVjT8rf60vtceCKfJpS9XpnYz1rA4xIA/BlAcS8oEHkpgQ7Zf9XB0
	+2W4CamXkeO44AExjy2wtl5WZ1aoMSoxdJSUxu8OcPekJtDXWEPDfVcNL72mwgJH2LwY45AZ7dQ
	1ICH2egWPWFIjtvPoFSJXZy+Sf/G0ZVOuunwHtje8t1HEVElbMlhMYyo0B2sANgdMplQMIpEVjV
	vUcrH7SEfrwpMHiNeKdb/U1gGOoo6ozZfgdiGoKPa+jFfcSIhGBnlTGbpCYIF3EK/EUPOmCV7tb
	s3UNdwcU/WeqrvmKvLA93NmMpS1UU5WWT1uwWnW2uwmOeUPMjJq6OC4PUkdRrRquWoULddtCWav
	0Nv/zBQCK6q47Gudrub/e12RHHGWgEdb7WdKqJw/A3ZnNuSCPvbzln7Au+c9F0ZC8iK5il1WskT
	xijg2otuqEoBVDK/ksBs5YSgsX2n84DTnzVqJElj55S0QnhakqJo4NId0vMrhBDtFM3aytkfud9
	Sg9CrhSSxTLictX7D4tCw1589G+mG300c6bSCSmmcG1fG4y1QgiO0UiCPp/z+lYE1YKxNMnGqrW
	jzDvSczQ1lgm6nEwaIenGL4WdSh/1t9iFQ45dBFoNj1dQOvmRtnrLeeN4T9Y2i/SAQqVYU9ZzwS
	RdJF1kir9xXSNNDvj7/dXquNiV+cp9ATir2DCHI6AknVn7lYGm54ag7vKI0tHz3iC3bdyWdYCV+
	XBtKLksGP5ooDOJuQ==
X-Received: by 2002:a05:620a:408b:b0:94c:e893:69e3 with SMTP id af79cd13be357-9562c4d974bmr4951085085a.66.1798660236236;
        Wed, 30 Dec 2026 11:50:36 -0800 (PST)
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
Subject: [PATCH 25/37] libsemanage: report when only reloading the previous policy failed
Date: Wed, 30 Dec 2026 14:47:55 -0500
Message-ID: <20261230194807.4107545-26-stephen.smalley.work@gmail.com>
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

When a commit fails after its files have been installed, libsemanage
restores the previous store and files and reloads the previous
policy.  If any of that fails, the kept files and their record
remain, and the next transaction tries again when it begins.  The
commit and that transaction each have one message for this:

    Could not put back the store and load all the files that were
    installed in /etc/selinux/<store> before.  The next transaction
    tries again.

    A commit has failed, and the store or the files that were
    installed in /etc/selinux/<store> before it could not be put
    back.  The files are kept in /etc/selinux/<store>/.semanage-prev.

The second one is followed by the instructions for fixing things by
hand.

When the kernel refuses every policy load, as with
secure_mode_policyload, every commit ends with the first message and
every later transaction with the second: the commit's policy is
refused, and so is the previous one.  In that case the store and the
files have been restored, nothing needs to be done by hand, and the
way to get a transaction through is not to reload the policy.

semanage_restore_final() reloads the policy only once every file has
been restored.  Make it return 1 when that reload is the only thing
that failed, and report that instead:

    The store and the installed files in /etc/selinux/<store> have
    been restored to their state before this commit, but the previous
    policy could not be reloaded.  The next transaction will try
    again.

    An earlier commit failed.  The store and the installed files in
    /etc/selinux/<store> have been restored to their state before
    that commit, but the previous policy could not be reloaded.  Run
    a transaction that does not reload the policy, such as semodule
    -n -B, to complete the recovery; the installed policy is then
    loaded by load_policy or at the next boot.

Neither message ends with the load program's error in parentheses,
which is unrelated to what the message says.

The by-hand instructions are no longer printed in this case, so the
sentence about a transaction that does not reload the policy is
removed from them.  Their last step still mentions semodule -n -B,
for a store that is fixed by hand while the policy cannot be loaded.

Nothing else changes: the kept files and the record remain, and a
transaction that reloads the policy does not begin.

The test with a load_policy that refuses every load checks for the
new messages from the commit and from the next transaction, and that
none of the others appear.

Fixes: aa12739daa16 ("libsemanage: put the installed files back when a commit fails")
Signed-off-by: Stephen Smalley <stephen.smalley.work@gmail.com>
---
 libsemanage/src/semanage_store.c              | 73 ++++++++++++-------
 .../tests/regression/test_failed_install.c    | 14 +++-
 2 files changed, 60 insertions(+), 27 deletions(-)

diff --git a/libsemanage/src/semanage_store.c b/libsemanage/src/semanage_store.c
index ee36c4eaa14a..63de9393b8ec 100644
--- a/libsemanage/src/semanage_store.c
+++ b/libsemanage/src/semanage_store.c
@@ -2984,10 +2984,12 @@ static int semanage_put_back_final(semanage_handle_t *sh, const char *suffix)
  *
  * Return 0 if the installed files are those of before the commit, the
  * policy was loaded as before, and the kept files and their record were
- * removed.  Return -1 otherwise.  The kept files and the record stay then,
- * and no file is put back at all if one that the record names is missing
- * or is neither a file nor a symbolic link: whether a file that has its
- * name is the one of before cannot be told without it.
+ * removed.  Return 1 if the installed files are those of before and only
+ * the policy could not be loaded, and -1 otherwise.  The kept files and
+ * the record stay in both cases, and no file is put back at all if one that
+ * the record names is missing or is neither a file nor a symbolic link:
+ * whether a file that has its name is the one of before cannot be told
+ * without it.
  */
 static int semanage_restore_final(semanage_handle_t *sh,
 				  const struct semanage_prev *prev)
@@ -3045,11 +3047,13 @@ static int semanage_restore_final(semanage_handle_t *sh,
 			status = -1;
 	}
 
-	/* one of the policies with a higher version is the one to load */
+	/* One of the policies with a higher version is the one to load.
+	 * Every file is back when it is loaded: that it cannot be loaded is
+	 * then all that is left, and the caller says so. */
 	if (status == 0 && sh->do_reload &&
 	    (prev->file[SEMANAGE_KERNEL] == PREV_KEPT || prev->num_higher) &&
 	    semanage_load_final(sh) != 0)
-		status = -1;
+		return 1;
 
 	if (status == 0 && semanage_forget_final(sh) < 0)
 		status = -1;
@@ -3310,9 +3314,10 @@ static int semanage_recover_store(semanage_handle_t *sh,
  * could not undo itself.  The record of the kept files says that there was
  * one, see semanage_save_final(): its store is not the active one any
  * more, and the files that it has installed go.  Return 0 if the store and
- * the installed files are those of the last commit that was made, -1 if
- * they are not or if that cannot be told: the transaction must not begin
- * then.
+ * the installed files are those of the last commit that was made, and the
+ * policy of that commit is loaded if this handle loads one.  Return -1 if
+ * they are not, if that cannot be told, or if only that policy could not
+ * be loaded: the transaction must not begin then.
  */
 int semanage_recover_final(semanage_handle_t *sh)
 {
@@ -3333,26 +3338,33 @@ int semanage_recover_final(semanage_handle_t *sh)
 			semanage_release_active_lock(sh);
 		}
 	}
+	if (status > 0) {
+		/* The store and the files are back and only the policy of
+		 * before is not loaded, as when the kernel refuses every
+		 * load.  A transaction that does not load the policy
+		 * completes this, and one that loads it never begins. */
+		errsv = errno;
+		errno = 0;
+		ERR(sh,
+		    "An earlier commit failed.  The store and the installed files in %s have been restored to their state before that commit, but the previous policy could not be reloaded.  Run a transaction that does not reload the policy, such as semodule -n -B, to complete the recovery; the installed policy is then loaded by load_policy or at the next boot.",
+		    top);
+		errno = errsv;
+		return -1;
+	}
 	if (status < 0) {
 		ERR(sh,
 		    "A commit has failed, and the store or the files that were installed in %s before it could not be put back.  The files are kept in %s%s.",
 		    top, top, SEMANAGE_FINAL_PREV);
-		/* What is left to do when that stays so.  Where the store and
-		 * the files are back and only the policy of before is not
-		 * loaded, as when the kernel refuses every load, a
-		 * transaction that does not load the policy completes this,
-		 * and one that loads it never begins.
-		 *
-		 * Otherwise the installed files can still be those of the
-		 * commit that failed, and building the policy again makes
-		 * only the ones that the store has: the path substitutions
-		 * are not in it, and a file that the store of before does not
-		 * have is left as it is.  To go on with that store, its files
-		 * are put back as well. */
+		/* What is left to do when that stays so.  The installed files
+		 * can still be those of the commit that failed, and building
+		 * the policy again makes only the ones that the store has:
+		 * the path substitutions are not in it, and a file that the
+		 * store of before does not have is left as it is.  To go on
+		 * with that store, its files are put back as well. */
 		errsv = errno;
 		errno = 0;
 		ERR(sh,
-		    "If the next transaction fails in the same way and the only problem is that the previous policy cannot be reloaded, run a transaction that does not reload the policy, such as semodule -n -B; the installed policy is then loaded by load_policy or at the next boot.  Otherwise this can be fixed by hand.  The store to continue with must be the directory %s: if another directory is there, move it away first, then move the store to continue with there.  If you continue with the store from before the failed commit, restore its installed files as well: %s%s%s lists them by their paths relative to %s.  Move the files on its \"kept\" and \"higher\" lines there from %s%s (if mv says that they are the same file, that file is already restored), and remove the files on its \"absent\" lines.  Then remove %s%s and rebuild the policy with semodule -B, or with semodule -n -B if the policy cannot be loaded.",
+		    "If the next transaction fails in the same way, this can be fixed by hand.  The store to continue with must be the directory %s: if another directory is there, move it away first, then move the store to continue with there.  If you continue with the store from before the failed commit, restore its installed files as well: %s%s%s lists them by their paths relative to %s.  Move the files on its \"kept\" and \"higher\" lines there from %s%s (if mv says that they are the same file, that file is already restored), and remove the files on its \"absent\" lines.  Then remove %s%s and rebuild the policy with semodule -B, or with semodule -n -B if the policy cannot be loaded.",
 		    semanage_path(SEMANAGE_ACTIVE, SEMANAGE_TOPLEVEL), top,
 		    SEMANAGE_FINAL_PREV, SEMANAGE_FINAL_PREV_RECORD, top, top,
 		    SEMANAGE_FINAL_PREV, top, SEMANAGE_FINAL_PREV);
@@ -3503,17 +3515,26 @@ static int semanage_commit_sandbox(semanage_handle_t *sh)
 	 * to be put back, here or by the next transaction. */
 	installed = semanage_install_final_tmp(sh, final_exists, &prev) == 0;
 	if (!installed || semanage_prev_discard(sh) != 0) {
-		int errsv = errno;
+		int errsv = errno, back = -1;
 		if (semanage_rename(sh, active, sandbox) < 0)
 			ERR(sh, "Error while renaming %s back to %s.", active,
 			    sandbox);
 		else if (semanage_rename(sh, backup, active) < 0)
 			ERR(sh, "Error while renaming %s back to %s.", backup,
 			    active);
-		else if (semanage_prev_read(sh, &prev) == 1 &&
-			 semanage_restore_final(sh, &prev) == 0)
+		else if (semanage_prev_read(sh, &prev) == 1)
+			back = semanage_restore_final(sh, &prev);
+		if (back == 0)
 			undo = false;
-		if (undo)
+		else if (back > 0) {
+			/* as when the kernel refuses every load: the error
+			 * of the load is not what this message is about */
+			errno = 0;
+			ERR(sh,
+			    "The store and the installed files in %s have been restored to their state before this commit, but the previous policy could not be reloaded.  The next transaction will try again.",
+			    semanage_final_path(SEMANAGE_FINAL_SELINUX,
+						SEMANAGE_FINAL_TOPLEVEL));
+		} else
 			ERR(sh,
 			    "Could not put back the store and load all the files that were installed in %s before.  The next transaction tries again.",
 			    semanage_final_path(SEMANAGE_FINAL_SELINUX,
diff --git a/libsemanage/tests/regression/test_failed_install.c b/libsemanage/tests/regression/test_failed_install.c
index d467dc17dff6..7fa3d9c36f80 100644
--- a/libsemanage/tests/regression/test_failed_install.c
+++ b/libsemanage/tests/regression/test_failed_install.c
@@ -1248,7 +1248,9 @@ static void test_by_hand(bool stays)
  * secure_mode_policyload is set.  The commit fails, the store and the files
  * of before are back, and the policy of before cannot be loaded again: that
  * is all that is left, and no transaction that loads the policy begins.
- * The messages name the one that does, and it is made. */
+ * The commit and the next transaction say so, and nothing of what is done
+ * by hand where the files are not back.  They name the transaction that
+ * begins, and it is made. */
 static void test_refused(void)
 {
 	semanage_handle_t *sh;
@@ -1262,7 +1264,13 @@ static void test_refused(void)
 	save_installed();
 
 	write_file("load.sh.refuse", "\n");
+	told[0] = '\0';
+	listening = true;
 	rejected_commit();
+	listening = false;
+	check(strstr(told, "but the previous policy could not be reloaded") &&
+		      !strstr(told, "Could not put back"),
+	      "the commit: ", "does not say that only the policy is left");
 	check(count_modules() == 1, "the store: ", "its modules changed");
 	check_installed();
 
@@ -1272,6 +1280,10 @@ static void test_refused(void)
 	listening = false;
 	check(!begins,
 	      "a transaction begins: ", "the policy of before is not loaded");
+	check(strstr(told, "but the previous policy could not be reloaded") &&
+		      !strstr(told, "could not be put back") &&
+		      !strstr(told, "by hand"),
+	      "the messages: ", "do not say that only the policy is left");
 	check(strstr(told, "does not reload the policy") &&
 		      strstr(told, "semodule -n -B"),
 	      "the messages: ", "do not name a transaction without a load");
-- 
2.56.1

