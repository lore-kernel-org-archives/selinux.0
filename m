Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.160.173
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798660229;
	b=A17yg5TUwa/YJli1Ap/335NmA5tv/qeesbPKVXTLHE2cwmC40qH5QnT7LdrB8FI6C1mX
	 a2boFL4JBT9Ko8/yJqwnxgLjYMNhAyYgYUolvfLf9hlsjm5nOrzY3+ppCHm2UyeGVtv7t
	 Pr8Vl1CJB+Ep5RYx0yHesOBhwkuguc1VqME5yq7uX48pEnvx4Ez8R7DEu65SnLDSLurm+
	 blHi+wYTP3VF+oGgjjwhW/QKe7WyUjjFvQie8s9wJ+oHcRqcT7z3wzdqiW4vLt3YXJj2f
	 hqSWFpQ2IW/mIC2WnAEpsZQfD6tw3U9Youx6gtK4kwv+9MwSTZs3YIAl7zUvOmK5KBA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798660229;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=J1QV1di1O6q3NPhZa3OyCU7AEE+NExjZggXArUL2B3g=;
	b=1ZLQOh9pUku8ep0rfRblCgreG44F0FW05bpy67O47jcVaLe702KzSWToaffe+0MI4H4C
	 n9LQgQcG6fybf4OEnPlksReLhJ/p5d/wx/e9Phem6cjgBxuYKeUVCsfddjLBMP08nvMNz
	 lzqO2uzkKUlWbRvQnaRcsK4WvONoxCG/ft2mDzuYynJEeKYrgpAM6+Ty/RgEmSkTFNh1h
	 xWsNmGBTX2uaZp91PKPS8a2EVZ9NGC4t+1gNr6LJd6qqq9okKyxFOyqCA6YwMPGouV51T
	 xRn3XT8M6sD63+stdCp8ZS1PexH3SHhIg2YLvZ72ifeLe/o+WEcYDI27sqP+FaA2VFw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=MdN4YIQP;
	arc=none smtp.remote-ip=209.85.160.173
Received: from mail-qt1-f173.google.com (mail-qt1-f173.google.com [209.85.160.173])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EA264606A68B
	for <selinux@vger.kernel.org>; Wed, 30 Dec 2026 19:50:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EA264606A68B
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=MdN4YIQP
Received: by mail-qt1-f173.google.com with SMTP id d75a77b69052e-5602618c178so89301451cf.1
        for <selinux@vger.kernel.org>; Wed, 30 Dec 2026 11:50:28 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798660228; x=1799265028; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=J1QV1di1O6q3NPhZa3OyCU7AEE+NExjZggXArUL2B3g=;
        b=MdN4YIQPanIkdHVcZMo99cQnwyc1sku/GueYLx5ppi/hRugLVGaFTZqcjpomC4qIw2
         oQfMd/DDf1BUP0naIiMMZeTPi7c4jAGStNDCgsptIZmsye8vE/ZQB1ew3L2XPKUzSFqP
         nNt2rjX3OQSEFXMW1pySxyxpAwcbCnAyvWUy5rt3G0vVVPB7RLTnGfTIJxkAZWdGWihw
         jPP0pdVT8iz2/JX9nbBZzuCUP5sxs6munj1KfqG1qdITrdlN+M9bvhgTYZ50D0ryTjfZ
         i37yU/kK4SmMRQ+hiK0N5ovL6VkZCXFUucBwF3JDyxvqtUmt6G0DAenYE9EkJfRp2bkK
         r8lg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798660228; x=1799265028;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=J1QV1di1O6q3NPhZa3OyCU7AEE+NExjZggXArUL2B3g=;
        b=BXzh4SA8q2eXH+PfkWEhb5h4Tw/keKZU6vUKuQ5Ru55ZwD7GeKiwCQTOaK7H2B7K9o
         uFyESm9O0JnDyemR7Dt2gKfr5YuXwmCfdhXKykLF6cM7m+yXWste50Azeuz4o96XLlkd
         ItmpUVqf02A1Z/v/KO9150VTfIBH0tBdtlpgSUz3AUUy+aZSfLmP85rpUgyeVzTIWG6U
         O/laNam1wyKW4qcjTMrWm9WJcNEvRitcQGJOrgpqn2oRXDAfNbHYodyu2s5khlCmsCc7
         N0c/fpC/xUuomDJ3+amg1CWky5EyWuRUTNeqSEC9j2vYVQaS20EfG9BADeF1B441tuuF
         9GPw==
X-Gm-Message-State: AB4q+uFKOTkh4jOO/NwgTEUEjuqhNyNzWtOFa1k3oJa38kT4aaAPn3oW
	qDPTYx/RClbraKAymyBK/TxrbN2bM38VSf5qdd+BOn11UBShrO/fREZAfcyi3xTq
X-Gm-Gg: AZFdTZdfQiMMKgSE/k8h/JN8A2sfgvt0xy5C+01rDYDol2h7xboMAf9OYkIl6D/BCsg
	+R9no2JAnqDRi5KqSZkkF9rwOZ77qpb4Qf8vBmcwtiWFQHBxFCJfOpDf+lpRsGEceRFg109ms3K
	03NZ6tdvXRFr5cx7W5TXJEcgFrWNdw0k92x/Y6ja02isdKz2eeytFRAguKBzogiM7mN2zhOEGbT
	DUG20fAr8PgJ0VLioqFAuTMjE/jFqzuSuKgoTlkdcj/KjhlQ0FznlOXqznwEHR2LYJCAVA0cz1C
	piIe+aLHlVBkbPrFPRas7OUZIjA2Oz3nVyxCr5H3bAj9yCb8GJbrkfcXW0RLiZP5RNLUROnOiwo
	sYZY9U38JBPJNlq9txZmqgR8JD6GSnYHT6bQMj3zzYUB8AvwPRw4GtWsFeHiCM0qSpwSTXgp9qf
	ONm5zERx1YQoguJQ4lnxqBBojrTXdXSY04OCFlNDi7I7H2TKARmZkyGbXLUa9FAhcTk+US6jvHh
	ct7CNBXuRpCgijng8MMPxfc/RMq7j5uyE5w+LP0HAgWb7u641y5YIWA6FPuOyMRh+IVRbT73oOa
	vfBj+g+mo8HSl3a9+J1TQz8mEcNHt8+3yFH1UCwhCUW07Tsli85OV0n+Bw8cn0A+HssHXbLKU6L
	gktKeuiVTq0mAwDYdvfExXBtFa54ADUabzmYTOE4+zIPXEKUBY0//C4quhpLibg4P6u80hcz3pJ
	gmHl+mirHb07YyjFLJfDMUzlxsiIUYhk4Y2IKlJMx/k7twe/+wt0etJo1oYhWOUOJwXe4e
X-Received: by 2002:ac8:5f46:0:b0:560:2b42:6527 with SMTP id d75a77b69052e-5608f4fc6ddmr447047991cf.36.1798660227836;
        Wed, 30 Dec 2026 11:50:27 -0800 (PST)
Received: from fedora (ec2-52-70-167-183.compute-1.amazonaws.com. [52.70.167.183])
        by smtp.gmail.com with ESMTPSA id 6a1803df08f44-9248314a9basm269284746d6.21.2026.12.30.11.50.27
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 30 Dec 2026 11:50:27 -0800 (PST)
From: Stephen Smalley <stephen.smalley.work@gmail.com>
To: selinux@vger.kernel.org
Cc: plautrba@redhat.com,
	omosnacek@gmail.com,
	jason@perfinion.com,
	jwcart2@gmail.com,
	cathy.hu@suse.com,
	Stephen Smalley <stephen.smalley.work@gmail.com>
Subject: [PATCH 11/37] libsemanage: say when the policy of a failed first commit stays loaded
Date: Wed, 30 Dec 2026 14:47:41 -0500
Message-ID: <20261230194807.4107545-12-stephen.smalley.work@gmail.com>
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

A commit is made when the record of the files that it has replaced is
removed.  If that fails after the files are installed and the policy
is loaded, the commit fails: the store and the files of before are put
back, and the policy of before is loaded again.  The first commit of a
store has no policy of before, so the files are removed and the policy
of the commit goes on running, with nothing installed that it could be
told from.  The commit reported that the record could not be removed,
and nothing else.

Report that the policy of the commit may still be loaded.  Nothing
else changes: there is no policy to load in its place.

That does not depend on how far the undo gets.  When the record can
be removed neither by the commit nor after the files are put back, the
next transaction only removes it and loads nothing, so the commit says
it then as well.  Whether there is a policy to load again is noted
when the files of before are kept, before the record is read again
for the undo.

The test for stale kernel policies makes the removal fail for the
first commit of its store, once and each time, and now keeps the
messages of the library to look for this one.

Fixes: aa12739daa16 ("libsemanage: put the installed files back when a commit fails")
Signed-off-by: Stephen Smalley <stephen.smalley.work@gmail.com>
---
 libsemanage/src/semanage_store.c              | 20 ++++-
 .../regression/test_stale_kernel_policy.c     | 78 ++++++++++++++++++-
 2 files changed, 93 insertions(+), 5 deletions(-)

diff --git a/libsemanage/src/semanage_store.c b/libsemanage/src/semanage_store.c
index 187c332bf2fc..c4ab4a33c25c 100644
--- a/libsemanage/src/semanage_store.c
+++ b/libsemanage/src/semanage_store.c
@@ -3292,7 +3292,7 @@ static int semanage_commit_sandbox(semanage_handle_t *sh)
 	struct stat buf;
 	struct selabel_handle *sehandle;
 	struct semanage_prev prev;
-	bool undo = false;
+	bool undo = false, installed, no_policy;
 	bool final_exists[SEMANAGE_FINAL_PATH_NUM] = { false };
 
 	/* look at the final files before anything is changed: an error
@@ -3364,6 +3364,10 @@ static int semanage_commit_sandbox(semanage_handle_t *sh)
 				&prev) < 0) {
 		return -1;
 	}
+	/* Whether there is no policy to load again once the one of this
+	 * commit is loaded.  It is noted here: the record is read again
+	 * when the commit fails, and that need not work. */
+	no_policy = prev.file[SEMANAGE_KERNEL] != PREV_KEPT && !prev.num_higher;
 	if (semanage_get_active_lock(sh) < 0) {
 		(void)semanage_forget_final(sh);
 		return -1;
@@ -3409,8 +3413,8 @@ static int semanage_commit_sandbox(semanage_handle_t *sh)
 	/* The commit is made when the record of the kept files is removed,
 	 * and not before: until then the store of before and its files are
 	 * to be put back, here or by the next transaction. */
-	if (semanage_install_final_tmp(sh, final_exists, &prev) != 0 ||
-	    semanage_prev_discard(sh) != 0) {
+	installed = semanage_install_final_tmp(sh, final_exists, &prev) == 0;
+	if (!installed || semanage_prev_discard(sh) != 0) {
 		int errsv = errno;
 		if (semanage_rename(sh, active, sandbox) < 0)
 			ERR(sh, "Error while renaming %s back to %s.", active,
@@ -3426,6 +3430,16 @@ static int semanage_commit_sandbox(semanage_handle_t *sh)
 			    "Could not put back the store and load all the files that were installed in %s before.  The next transaction tries again.",
 			    semanage_final_path(SEMANAGE_FINAL_SELINUX,
 						SEMANAGE_FINAL_TOPLEVEL));
+		/* The policy of the commit was loaded and there is none to
+		 * load in its place, now or in the next transaction: the
+		 * one that is running is not the one that is installed, if
+		 * one is.  That is so whether or not the files could be
+		 * put back. */
+		if (installed && sh->do_reload && no_policy)
+			ERR(sh,
+			    "The policy of the commit that failed may still be loaded: there was no policy in %s before it to load again.",
+			    semanage_final_path(SEMANAGE_FINAL_SELINUX,
+						SEMANAGE_FINAL_TOPLEVEL));
 		errno = errsv;
 		retval = -1;
 		goto cleanup;
diff --git a/libsemanage/tests/regression/test_stale_kernel_policy.c b/libsemanage/tests/regression/test_stale_kernel_policy.c
index 48a368e0306c..1feb10eb9a3a 100644
--- a/libsemanage/tests/regression/test_stale_kernel_policy.c
+++ b/libsemanage/tests/regression/test_stale_kernel_policy.c
@@ -26,6 +26,7 @@
 #include <errno.h>
 #include <ftw.h>
 #include <limits.h>
+#include <stdarg.h>
 #include <stdbool.h>
 #include <stdio.h>
 #include <stdlib.h>
@@ -111,11 +112,23 @@ static char base[] =
 
 static char extra[] = "(allow kernel_t self (file (write)))\n";
 
-static void mute(void *arg, semanage_handle_t *sh, const char *fmt, ...)
+#define MESSAGES "messages"
+
+/* The messages are not shown, but kept for the test to look at. */
+__attribute__((format(printf, 3, 4))) static void
+mute(void *arg, semanage_handle_t *sh, const char *fmt, ...)
 {
+	FILE *fp = fopen(MESSAGES, "ae");
+	va_list ap;
+
 	(void)arg;
 	(void)sh;
-	(void)fmt;
+	assert(fp);
+	va_start(ap, fmt);
+	vfprintf(fp, fmt, ap);
+	va_end(ap);
+	fputc('\n', fp);
+	assert(fclose(fp) == 0);
 }
 
 static int remove_entry(const char *path, const struct stat *sb, int type,
@@ -230,6 +243,8 @@ static int fail_scan; /* an error at this call of readdir(), once */
 static bool fail_header; /* a policy to install that cannot be read, once */
 static int fail_keep; /* the policy of this version cannot be kept */
 static int fail_unlink; /* nor can this one be removed once it is kept */
+static int fail_record; /* an error at this removal of the record, once */
+static bool fail_record_on; /* and at each one after it */
 static int fail_link; /* nor can this one be put back */
 
 static bool is_policy_dir(int fd)
@@ -292,13 +307,36 @@ static int test_linkat(int olddirfd, const char *oldpath, int newdirfd,
 
 static int test_unlink(const char *path)
 {
+	size_t len = strlen(path);
+
 	if (names_policy(path, fail_unlink, "")) {
 		errno = EPERM;
 		return -1;
 	}
+	if (fail_record && len >= sizeof(RECORD) &&
+	    !strcmp(path + len - (sizeof(RECORD) - 1), RECORD)) {
+		if (fail_record == 1) {
+			if (!fail_record_on)
+				fail_record = 0;
+			errno = EPERM;
+			return -1;
+		}
+		fail_record--;
+	}
 	return unlink(path);
 }
 
+/* Whether a message with this text was written. */
+static bool has_message(const char *text)
+{
+	size_t len = 0;
+	char *data = read_file(MESSAGES, &len);
+	bool found = data && memmem(data, len, text, strlen(text));
+
+	free(data);
+	return found;
+}
+
 /* How often load_policy was run. */
 static unsigned int runs(void)
 {
@@ -476,8 +514,44 @@ int main(void)
 	assert(mkdir("var/lib/selinux", 0700) == 0);
 	write_file("load.sh", loader);
 
+	/*
+	 * The first policy of a store is loaded, and then the commit cannot
+	 * be completed: the record of the files of before, which it looks
+	 * for when it begins, cannot be removed when it is through.  Nothing
+	 * of it stays installed, and there is no policy of before to load in
+	 * its place: the commit says that the policy which is running may
+	 * not be the installed one.
+	 */
+	fail_record = 2;
+	assert(!run(root, 0, -1, BASE));
+	fail_record = 0;
+	assert(runs() == 1);
+	assert(!exists(policy_vers(max)));
+	assert(!exists(SAVED));
+	assert(has_message("may still be loaded"));
+	assert(!has_message("The next transaction tries again."));
+
+	/*
+	 * The same when the record cannot be removed at all.  The commit
+	 * cannot say then that nothing of it stays installed, which the next
+	 * transaction looks at, but it still says what it knows of the
+	 * policy that is running.
+	 */
+	assert(unlink(MESSAGES) == 0);
+	fail_record = 2;
+	fail_record_on = true;
+	assert(!run(root, 0, -1, BASE));
+	fail_record = 0;
+	fail_record_on = false;
+	assert(runs() == 2);
+	assert(!exists(policy_vers(max)));
+	assert(exists(RECORD));
+	assert(has_message("The next transaction tries again."));
+	assert(has_message("may still be loaded"));
+
 	/* The default policy-version installs the highest version. */
 	assert(run(root, 0, -1, BASE));
+	assert(!exists(SAVED));
 	assert(image_vers(policy_vers(max)) == (unsigned int)max);
 	assert(same_file(LOADED, policy_vers(max)));
 
-- 
2.56.1

