Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.219.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798660235;
	b=D90m3cX3UNeAMhyrgrkyPot221BbLemrDi4CNKKkp6EKKLnlZMUC5yWNp0wt8vIrBxMV
	 Bc02MMp5QvEW4i0t4oqIQ3c2CAc7sSGbQXK39UCvGf9hl6RjMgzKkH0i5LRp47ZSlphUc
	 KSuMJovOzqmApi9ZjGbUeBSRxnceRic+6CBwK3X2++nvvQfANBmmzMyL5oAHfYlBzcnui
	 HlCBhWW+gNAtt57cjqTlPdRpHSa8MLvr5c1zu6iridF9Y36bFjCjOMmakOwDtOf1sW3y2
	 6oVIfR5E7UHEV905zE/NL4Hy6s/zhhiVzv0j8YwIu1hTRkkYE1YlXGYH00CrBB5fdwQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798660235;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=Ybx24TqzDZtAXQ2WPhxmhRibh58593VgrRG4vrn8KDk=;
	b=gdmSA2/mctLMK6yPGHKTJkfBwe1cBT3YZBZkp8n0I3PxH9l6/Z0nUC2Ee3gtsvPgTO8e
	 3pZCPze53eYLjMCDvuRgbbt38pSgEX2Kep/M0YS67s7sw99bisxF3OVBLnzLI1z1PtI1f
	 OydUBqW+SZmIfFP6yE7ySUcowZVAnyzjEmLWUQjI7AlT1JNw7glYciGGWo4eocMK5oOxf
	 /gyy0XR4v+/x4zcTBWuS0FMiy0E+XiLrCb9vxwwaAuMhwT9+MLJgvZ5/jW9Nj8tIT+8qy
	 vmu76Dw1w/0ReMg5HVfq22kwnPJ0ODYaa7twOVj6crRh7bsRezUs3KGaC20AFsnHQUg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=fK4Xg8Xu;
	arc=none smtp.remote-ip=209.85.219.51
Received: from mail-qv1-f51.google.com (mail-qv1-f51.google.com [209.85.219.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2ADC6606A683
	for <selinux@vger.kernel.org>; Wed, 30 Dec 2026 19:50:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2ADC6606A683
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=fK4Xg8Xu
Received: by mail-qv1-f51.google.com with SMTP id 6a1803df08f44-9247e3a4c23so53889336d6.0
        for <selinux@vger.kernel.org>; Wed, 30 Dec 2026 11:50:35 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798660234; x=1799265034; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Ybx24TqzDZtAXQ2WPhxmhRibh58593VgrRG4vrn8KDk=;
        b=fK4Xg8Xuk77Sxhv15jBY07mtDlWy6/aRPqG/DzF5Ceq3CY4bMkoD3LrnwqWvkFl3Ji
         soGz2/zMxaO5L1WpR4Wi4l1o4wTm2fkFJqRMyR07SQJ3goD3cxBcIa8VlIGcIRUr0U1A
         nTZ5gOJBs4aFuwQEHM5+gIkp5hc6mksQn/B4rfnVrahBxvjLBoQ6Tsb3DAzJ9UXoys4C
         u39ejpo9D+yy0blglrwzNqcHFpv4pRgsgFSIXVR8+GNKpwKSqj+g4MpR7HzaW40ucjGl
         De+nUQAywHEjB7Fbu3wbYCERVKeCxlvKEQaMjDyNKGYg/efyvRvcPD1kxgCFXevnS6KR
         lvEg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798660234; x=1799265034;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=Ybx24TqzDZtAXQ2WPhxmhRibh58593VgrRG4vrn8KDk=;
        b=RHl2ID2kEdOe1B5cN9jxEADadvOv0HcKZXVryTSQ4hFCKbEnFW8RUvfunxIj3h1o5w
         HSWjSZfPV5tl7xvCLvCCUBZ9MmgRxtFnxuGiwHiuUL2Ql6TIB1jsbROoQ+L13vs6lEfq
         fvLK8xGIff2kRKdc16bOxD/r1NBU58BzuMrhtO0NVmBuKSJJUWp3ZX14x53PCtpaC4hi
         13K4rggHGCzObZi/KUBtEi5PHMJwo8RUwa5ZuXykYs73t1mFu7lKF5AK2yxQvnRs+UmX
         fsx5mjjJe1JQP2lYm1BXHUk0a1qx22yeLXI5t5Ea+V1NmMgrgfc7Bxe8zhGxsHwDtSqy
         Ep6w==
X-Gm-Message-State: AB4q+uG1ydyx+3s60jfHfyBTyZwsFnUb2cAHpr27CG2klljmRHpzgA46
	dJetPoKOZSOKl91dLVGegg4gyxbvDap7uIHEUOXAFhaBU5yWR+94Yz4TPPFEpECA
X-Gm-Gg: AZFdTZe48jyHy5eg+XRClzYKCLpiuKaJrZWLEx5M5bBgN3KnEzD8MJErg8cWhWQgflj
	5Yyc2fjPCfejhxedKtVb+qBRqclKJekPyIXJQagLBa7CoiUW3xwT0yDH3U1DZULrIyVNq/1NS1I
	7GaAqK7NoQMm1R9wNj3lI3crt27vOlLACQzXhm/t4nC1y/ha46moIq+0RMftfxnkNkyIEiehUmh
	oViQZLJCFwIPmOhXuEPjznmJZRN//duUMwi7Rdbi6zrzRtqpY4TmOvRBcn1azQoFhgVYBKdWnAD
	AY6YyfcSn2FsZf1YPNs/xC/RjN2MPo7RiN4/QSE40wRbQCIrTomvFHJe40s+pXu0quG8ul24NqV
	VtjoEQnTH/xjnB1PPgN1wduUlZHeArNXrQjFZHIhaQIeZLXU+MIkVLMykP3RlmEpgVVi7D/ol/J
	wvHWrs8plimkJObvGlsXyf/I+MasbdviiN6N/KSDPTEDUipUcpck2jotn0xQeSG6TPidA7fEc9H
	qJv4BGCZYyB5Big4iUNKxgl1ejOldKrT8+UUN3K7y9LDN7p8oLiG9uz3laic9jVMJE7W/eJAL7E
	MDdpZT3LgExLtNYbL/wMo7VbRiLVP6sphtCXDgaCDIaDzavQWJFkToAIcI2FuznLt8CFpTYbh9T
	R4RPCxefIJSpE1W4JqNNcfSM8GOQLzxuobzHIs+FSc23Ps5fqIPf0/nRWPCB6dPrt21Dkp21WxN
	UeDeJfV/D+4HajOmWvg5wDC+U61jC26Dy/2AWcjY5rthELyJG1KAN/tEc8fhA28Pt/CxNV
X-Received: by 2002:a05:6214:628c:b0:925:7315:d706 with SMTP id 6a1803df08f44-9257315d8b4mr312738956d6.11.1798660233872;
        Wed, 30 Dec 2026 11:50:33 -0800 (PST)
Received: from fedora (ec2-52-70-167-183.compute-1.amazonaws.com. [52.70.167.183])
        by smtp.gmail.com with ESMTPSA id 6a1803df08f44-9248314a9basm269284746d6.21.2026.12.30.11.50.33
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 30 Dec 2026 11:50:33 -0800 (PST)
From: Stephen Smalley <stephen.smalley.work@gmail.com>
To: selinux@vger.kernel.org
Cc: plautrba@redhat.com,
	omosnacek@gmail.com,
	jason@perfinion.com,
	jwcart2@gmail.com,
	cathy.hu@suse.com,
	Stephen Smalley <stephen.smalley.work@gmail.com>
Subject: [PATCH 21/37] libsemanage: take back a store that a failed commit of 3.12.2 has left
Date: Wed, 30 Dec 2026 14:47:51 -0500
Message-ID: <20261230194807.4107545-22-stephen.smalley.work@gmail.com>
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

With ro-store-root, the first commit to the writable store counts
from the commit number of the read-only store, and the writable store
of before has no number.  If that commit fails and cannot put
everything back, 3.12.2 leaves a record that names the store of
before by the number that the commit counted from, "commit 1 2" where
the read-only store has 1.  The next transaction looks for a store
with that number, finds none, and does not begin, neither with 3.12.2
nor since the record has the number of the store itself:

    The store of before the commit that failed is neither
    <root>/active nor <root>/previous.

Read such a record as what it is.  The commit was that first one if
the only store that can be the one of before has no commit number,
and the record has the number that the first read-only store has.
The store is then taken for the one of before, and it and the
installed files are put back as for any other commit.

If the read-only store has another number by now, that cannot be
told, and no transaction begins, as before.  The message now has what
the record says and what the two directories are, and a second one
says what is left to do by hand:

    The commit that failed was to replace the store with commit
    number 1 by the one with number 2.  <root>/active has no commit
    number and <root>/previous is not there: neither is known to be
    the store of before.

    If the next transaction fails in the same way, this can be put
    right by hand: move the directory of the store to go on with to
    <root>/active if it is not there, remove
    /etc/selinux/<store>/.semanage-prev, and build the policy again
    with semodule -B.

The second message is given whenever the store or the files could not
be put back.

The test repeats its two cases for the first commit to a writable
store with the record as 3.12.2 writes it, and has a third one in
which the read-only store has got another number: it looks for both
messages, removes the kept files and builds the policy again.

Fixes: aa12739daa16 ("libsemanage: put the installed files back when a commit fails")
Signed-off-by: Stephen Smalley <stephen.smalley.work@gmail.com>
---
 libsemanage/src/semanage_store.c              | 122 ++++++++++++++---
 .../tests/regression/test_failed_install.c    | 125 ++++++++++++++++--
 2 files changed, 212 insertions(+), 35 deletions(-)

diff --git a/libsemanage/src/semanage_store.c b/libsemanage/src/semanage_store.c
index ff227b9cfb17..a37c902f5530 100644
--- a/libsemanage/src/semanage_store.c
+++ b/libsemanage/src/semanage_store.c
@@ -3056,31 +3056,22 @@ static int semanage_restore_final(semanage_handle_t *sh,
 	return status;
 }
 
-/* Read the commit number of a store directory into @serial.  Return 0 on
- * success, 1 if the directory is not there, and -1 on error.
+/* Read the commit number in the file @name into @serial, 0 if it has none,
+ * as semanage_direct_get_serial() has it.  Return 0 on success, 1 if the
+ * file is not there, and -1 on error.
  */
-static int semanage_store_serial(semanage_handle_t *sh,
-				 enum semanage_store_defs store, int *serial)
+static int semanage_read_serial(semanage_handle_t *sh, const char *name,
+				int *serial)
 {
-	const char *dir = semanage_path(store, SEMANAGE_TOPLEVEL);
-	const char *name = semanage_path(store, SEMANAGE_COMMIT_NUM_FILE);
-	struct stat sb;
 	char buf[32];
 	ssize_t len;
 	int fd;
 
-	if (stat(dir, &sb) < 0) {
-		if (errno == ENOENT)
-			return 1;
-		ERR(sh, "Could not stat directory %s.", dir);
-		return -1;
-	}
 	*serial = 0;
 	fd = open(name, O_RDONLY | O_CLOEXEC);
 	if (fd < 0) {
-		/* as semanage_direct_get_serial() has it */
 		if (errno == ENOENT)
-			return 0;
+			return 1;
 		ERR(sh, "Could not open commit number file %s.", name);
 		return -1;
 	}
@@ -3102,6 +3093,63 @@ static int semanage_store_serial(semanage_handle_t *sh,
 	return 0;
 }
 
+/* Read the commit number of a store directory into @serial.  Return 0 on
+ * success, 1 if the directory is not there, and -1 on error.
+ */
+static int semanage_store_serial(semanage_handle_t *sh,
+				 enum semanage_store_defs store, int *serial)
+{
+	const char *dir = semanage_path(store, SEMANAGE_TOPLEVEL);
+	struct stat sb;
+
+	if (stat(dir, &sb) < 0) {
+		if (errno == ENOENT)
+			return 1;
+		ERR(sh, "Could not stat directory %s.", dir);
+		return -1;
+	}
+	/* a store without the file has no commit number */
+	return semanage_read_serial(
+		       sh, semanage_path(store, SEMANAGE_COMMIT_NUM_FILE),
+		       serial) < 0 ?
+		       -1 :
+		       0;
+}
+
+/* Read into @serial the commit number that the first commit to the writable
+ * store counts from, see semanage_direct_get_serial(): the one of the first
+ * read-only store that has one.  Return 0 on success, 1 if there is none,
+ * and -1 on error.
+ */
+static int semanage_ro_serial(semanage_handle_t *sh, int *serial)
+{
+	unsigned int i;
+	int rc;
+
+	for (i = 0; i < semanage_n_ro_roots; i++) {
+		const char *name =
+			semanage_ro_active_path(i, SEMANAGE_COMMIT_NUM_FILE);
+
+		if (!name)
+			continue;
+		rc = semanage_read_serial(sh, name, serial);
+		if (rc <= 0)
+			return rc;
+	}
+	return 1;
+}
+
+/* Say in @text what is known of a store directory, for a message. */
+static void semanage_describe_store(char *text, size_t size, int rc, int serial)
+{
+	if (rc > 0)
+		snprintf(text, size, "is not there");
+	else if (serial == 0)
+		snprintf(text, size, "has no commit number");
+	else
+		snprintf(text, size, "has commit number %d", serial);
+}
+
 /* Write @serial as the commit number of a store directory, by a rename.
  * Return 0 on success, -1 on error.
  */
@@ -3166,7 +3214,10 @@ static int semanage_recover_store(semanage_handle_t *sh,
 		semanage_path(SEMANAGE_PREVIOUS, SEMANAGE_TOPLEVEL);
 	const char *sandbox = semanage_path(SEMANAGE_TMP, SEMANAGE_TOPLEVEL);
 	struct stat sb;
-	int rc, prc, serial = 0, previous = 0;
+	char has[2][64];
+	int rc, prc, rorc, serial = 0, previous = 0, ro = 0;
+	/* the number that the store of before has in its directory */
+	int old = prev->old;
 	/* the number of a store that was put back as above */
 	int after = prev->new < INT_MAX ? prev->new + 1 : -1;
 
@@ -3193,12 +3244,31 @@ static int semanage_recover_store(semanage_handle_t *sh,
 	prc = semanage_store_serial(sh, SEMANAGE_PREVIOUS, &previous);
 	if (prc < 0)
 		return -1;
-	if (prc > 0 && rc == 0 && serial == 0 && prev->old == 0)
+	/* The record of 3.12.2 has the number that the commit counted from
+	 * in the place of the one of the store.  They differ for the first
+	 * commit to a writable store, which counts from the number of a
+	 * read-only store while the writable store of before has none.  The
+	 * commit that the record is of was that one if the store of before
+	 * can only be one without a number, and the record has the number
+	 * of the read-only store. */
+	if (old != 0 && old < INT_MAX && prev->new == old + 1 &&
+	    (prc > 0 ? rc == 0 && serial == 0 : previous == 0)) {
+		rorc = semanage_ro_serial(sh, &ro);
+		if (rorc < 0)
+			return -1;
+		if (rorc == 0 && ro == old)
+			old = 0;
+	}
+	if (prc > 0 && rc == 0 && serial == 0 && old == 0)
 		return 0;
-	if (prc != 0 || (previous != prev->old && previous != after)) {
+	if (prc != 0 || (previous != old && previous != after)) {
+		semanage_describe_store(has[0], sizeof(has[0]), rc, serial);
+		semanage_describe_store(has[1], sizeof(has[1]), prc, previous);
+		/* nothing has failed: what was found is not what was expected */
+		errno = 0;
 		ERR(sh,
-		    "The store of before the commit that failed is neither %s nor %s.",
-		    active, backup);
+		    "The commit that failed was to replace the store with commit number %d by the one with number %d.  %s %s and %s %s: neither is known to be the store of before.",
+		    prev->old, prev->new, active, has[0], backup, has[1]);
 		return -1;
 	}
 	if (rc == 0 && serial == prev->new && previous != after) {
@@ -3247,7 +3317,7 @@ static int semanage_recover_store(semanage_handle_t *sh,
 int semanage_recover_final(semanage_handle_t *sh)
 {
 	struct semanage_prev prev;
-	int status;
+	int status, errsv;
 
 	status = semanage_prev_read(sh, &prev);
 	if (status == 0)
@@ -3269,6 +3339,16 @@ int semanage_recover_final(semanage_handle_t *sh)
 		    semanage_final_path(SEMANAGE_FINAL_SELINUX,
 					SEMANAGE_FINAL_TOPLEVEL),
 		    SEMANAGE_FINAL_PREV);
+		/* what is left to do when that stays so */
+		errsv = errno;
+		errno = 0;
+		ERR(sh,
+		    "If the next transaction fails in the same way, this can be put right by hand: move the directory of the store to go on with to %s if it is not there, remove %s%s, and build the policy again with semodule -B.",
+		    semanage_path(SEMANAGE_ACTIVE, SEMANAGE_TOPLEVEL),
+		    semanage_final_path(SEMANAGE_FINAL_SELINUX,
+					SEMANAGE_FINAL_TOPLEVEL),
+		    SEMANAGE_FINAL_PREV);
+		errno = errsv;
 		return -1;
 	}
 	return 0;
diff --git a/libsemanage/tests/regression/test_failed_install.c b/libsemanage/tests/regression/test_failed_install.c
index 14e2c17df4f1..119b76ed366d 100644
--- a/libsemanage/tests/regression/test_failed_install.c
+++ b/libsemanage/tests/regression/test_failed_install.c
@@ -6,6 +6,7 @@
 #include <ftw.h>
 #include <glob.h>
 #include <signal.h>
+#include <stdarg.h>
 #include <stdbool.h>
 #include <stdio.h>
 #include <stdlib.h>
@@ -139,6 +140,9 @@ enum failure {
 	FIRST_READER, /* as READER, for the first commit of the store */
 	VENDOR, /* as BLOCKED, for the first commit after a read-only store */
 	VENDOR_STORE, /* as STORE_STAYS, for that commit */
+	VENDOR_OLD, /* as VENDOR, with the record that 3.12.2 has written */
+	VENDOR_STORE_OLD, /* as VENDOR_STORE, with that record */
+	VENDOR_CHANGED, /* as VENDOR_OLD, the read-only store has changed */
 	SUBS_ONLY, /* the path substitutions without another change */
 };
 
@@ -155,6 +159,9 @@ static const char *const names[] = {
 	"the store of the first commit stays and is read",
 	"the files are not put back after the first commit to a writable store",
 	"the store of the first commit to a writable store stays",
+	"the files are not put back and the record is one of 3.12.2",
+	"the store stays and the record is one of 3.12.2",
+	"the record is one of 3.12.2 for another read-only store",
 	"only the path substitutions are set",
 };
 
@@ -333,13 +340,34 @@ static void check_loaded(void)
 	free(installed);
 }
 
+/* The messages of the library while the test wants to look at them. */
+static char told[4096];
+static bool listening;
+
+__attribute__((format(printf, 3, 4))) static void
+listen(void *arg, semanage_handle_t *sh, const char *fmt, ...)
+{
+	size_t len = strlen(told);
+	va_list ap;
+
+	(void)arg;
+	(void)sh;
+	va_start(ap, fmt);
+	vsnprintf(told + len, sizeof(told) - len, fmt, ap);
+	va_end(ap);
+	len = strlen(told);
+	snprintf(told + len, sizeof(told) - len, "\n");
+}
+
 static semanage_handle_t *connect_store(void)
 {
 	semanage_handle_t *sh = semanage_handle_create();
 
 	assert(sh);
 	/* The commits that fail report it; the test says what it finds. */
-	if (!getenv("VERBOSE"))
+	if (listening)
+		semanage_msg_set_callback(sh, listen, NULL);
+	else if (!getenv("VERBOSE"))
 		semanage_msg_set_callback(sh, NULL, NULL);
 	semanage_select_store(sh, STORE, SEMANAGE_CON_DIRECT);
 	if (store_root)
@@ -1098,6 +1126,71 @@ static void commit_vendor_store(void)
 	assert(WIFEXITED(status) && WEXITSTATUS(status) == 0);
 }
 
+/* Make the record of a commit that failed the one that 3.12.2 has written
+ * for it: the store of before is named by the number of the read-only store,
+ * which the commit has counted from, and has none itself. */
+static void write_old_record(void)
+{
+	size_t len;
+	char *data = read_file(RECORD, &len);
+	FILE *fp;
+
+	assert(data && !strncmp(data, "commit 0 2\n", 11));
+	data[7] = '1';
+	fp = fopen(RECORD, "w");
+	assert(fp);
+	assert(fwrite(data, 1, len, fp) == len);
+	assert(fclose(fp) == 0);
+	free(data);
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
+/* The record names a store that is not found, and the library cannot tell
+ * that it is one of 3.12.2: no transaction begins, the messages say what
+ * is there and what to do, and doing that works. */
+static void test_by_hand(void)
+{
+	semanage_handle_t *sh;
+	bool begins;
+
+	told[0] = '\0';
+	listening = true;
+	begins = can_begin();
+	listening = false;
+	check(!begins,
+	      "a transaction begins: ", "the store of before is not known");
+	check(strstr(told, "commit number 1 by the one with number 2") &&
+		      strstr(told, STORES "/active has no commit number") &&
+		      strstr(told, STORES "/previous is not there"),
+	      "the messages: ", "do not say what the stores are");
+	check(strstr(told, "by hand") && strstr(told, SAVED) &&
+		      strstr(told, STORES "/active if it is not there") &&
+		      strstr(told, "semodule -B"),
+	      "the messages: ", "do not say what to do");
+	check(access(RECORD, F_OK) == 0,
+	      "the record of the files of before: ", "removed");
+	if (failures)
+		return;
+
+	/* The active store is the one to go on with. */
+	assert(nftw(SAVED, remove_entry, 16, FTW_DEPTH | FTW_PHYS) == 0);
+	sh = begin();
+	semanage_set_rebuild(sh, 1);
+	check(commit(sh) >= 0,
+	      "the commit that builds the policy again: ", "fails");
+	check(serial() == 6, "that commit: ", "has another number");
+	check(count_modules() == 1, "the store: ", "its modules changed");
+	check_loaded();
+}
+
 /* The first commit to the writable store, where the policy is that of a
  * read-only store, has the number after the one of that store.  The
  * writable store of before the commit has none. */
@@ -1106,6 +1199,7 @@ static void test_vendor(enum failure how)
 	semanage_handle_t *sh;
 	unsigned int before;
 	char text[sizeof(conf) + sizeof(vendor_conf)];
+	bool stays = how == VENDOR_STORE || how == VENDOR_STORE_OLD;
 
 	commit_vendor_store();
 	snprintf(text, sizeof(text), "%s%s", conf, vendor_conf);
@@ -1120,20 +1214,32 @@ static void test_vendor(enum failure how)
 	 * so the files of before stay where they are kept; or the store of
 	 * the commit cannot be moved out of the way again. */
 	write_file("load.sh.refuse", "\n");
-	if (how == VENDOR_STORE)
+	if (stays)
 		write_file(HOOK, "mkdir -p " STORES "/tmp/taken\n");
 	rejected_commit();
-	if (how == VENDOR_STORE)
+	if (stays)
 		assert(unlink(HOOK) == 0);
 	assert(unlink("load.sh.refuse") == 0);
 	check(access(RECORD, F_OK) == 0,
 	      "the record of the files of before: ", "removed");
-	if (how == VENDOR_STORE)
+	if (stays)
 		check(serial() == 2, "the active store: ",
 		      "is not the one of the commit that failed");
 	else
 		check(serial() == -1 && runs() == before + 2,
 		      "the active store: ", "is not the one of before");
+	if (failures)
+		return;
+
+	/* The record of 3.12.2 is known by the number of the read-only
+	 * store, unless that store has another one by now. */
+	if (how >= VENDOR_OLD)
+		write_old_record();
+	if (how == VENDOR_CHANGED) {
+		write_file("usr/lib/selinux/" STORE "/active/commit_num", "5");
+		test_by_hand();
+		return;
+	}
 
 	/* The next transaction puts the store and the files back. */
 	check(can_begin(), "no transaction begins: ",
@@ -1149,22 +1255,13 @@ static void test_vendor(enum failure how)
 	install(sh, "other", "(type other_t)");
 	check(commit(sh) >= 0, "the next commit: ", "fails");
 	check(count_modules() == 2, "the next commit: ", "stores no module");
-	check(serial() == (how == VENDOR_STORE ? 4 : 2),
+	check(serial() == (stays ? 4 : 2),
 	      "the next commit: ", "has another number");
 	check(access(FC_LOCAL, F_OK) != 0 && errno == ENOENT,
 	      "left from the commit that failed: ", FC_LOCAL);
 	check_loaded();
 }
 
-static int remove_entry(const char *name, const struct stat *sb, int flag,
-			struct FTW *ftw)
-{
-	(void)sb;
-	(void)flag;
-	(void)ftw;
-	return remove(name);
-}
-
 int main(void)
 {
 	unsigned int i;
-- 
2.56.1

