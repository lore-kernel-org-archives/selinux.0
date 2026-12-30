Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.219.43
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798660240;
	b=tunQUMlnObsvmJCWhMy2qzdXmT8tlZ9q+yB93NE4pJxCWSct16ib8Gl22v3edEI3PEeK
	 LwjCF/LIqQKZfzAcn3KWxs3MGj4OZ2nie2qKrCwssz6J6g42ZC9qwxTCArvir8FGZPwp7
	 grMIZNWrZ8iUfTbuSJty8iKgsBGaFLT/1QeOhkCZamwEPjP8Djw1Qb/bf0Mb43sP3W5Gu
	 Zk2AxIGDDBXsKCkxPWwWJ4aqREFooOf5SxLkXhNUW8MevMPqwCE7JPBlFqIRsMPV/EYYs
	 9SvNrD+JTzbuVkpE307YMKVOtLnPHKQ4wZu4p4Y185SYJg+xOL9vD9Xla14emRHqlgA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798660240;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=G/HoVzl7Fxr5uKntAMNcczvQjg2LY/FJoQnmQUrTieA=;
	b=zVtpmj00VxhUA/A+Ues7yn78XKI1FlCS+ApoXUkPJnEzKrb0VXTNV2wu77Z8SGd9emBF
	 RjjerKF0adPSfykB6pC9JOIrUGybOu3mN3xM3URIrcrj9oLgeXb4Tm9sLm4fkZQ8gq+lY
	 EcmYTIEStiD6vzPtDHeU+v6Z5KCk+fMmw0sDupbBSN9QIuacu/9hQ4IvOWeqRqg26LRaB
	 EDToFY5fBehSFjWyZIVQeQI3rhavdy0SqNGQ3c6CyWZnx3LyIRNmrHSWVVdis77hVfNdn
	 TxK6s+wwG9sPm1x4c4k7RVBvUR1D/OxudD6CGwbjVLJhC6Uj2Ln6Bq95Xt6LFBi8x9w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=TMzdonaI;
	arc=none smtp.remote-ip=209.85.219.43
Received: from mail-qv1-f43.google.com (mail-qv1-f43.google.com [209.85.219.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1346F606A31F
	for <selinux@vger.kernel.org>; Wed, 30 Dec 2026 19:50:39 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1346F606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=TMzdonaI
Received: by mail-qv1-f43.google.com with SMTP id 6a1803df08f44-9264d351a2eso75471946d6.1
        for <selinux@vger.kernel.org>; Wed, 30 Dec 2026 11:50:39 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798660239; x=1799265039; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=G/HoVzl7Fxr5uKntAMNcczvQjg2LY/FJoQnmQUrTieA=;
        b=TMzdonaIWLCnJ1LIXfkuPnU5WXnWG1rg7eOP1qSc5T1CfS+io2TCiwfWUcvr4N9+kq
         5xnJ8AjXAx7swg58fcEZ+lIUSb8aJ+Fhzy6sM4t0/yiMjcs6o3Zbro9e5ypWHhd73LAW
         8APTf7HpW4/Z+5q2LNWdrBo96jDtM2Jsc3x26a1fuoXlhuRITYfgw1pb2schlBoMpCjI
         j1tdb+Q0datOT+ZcxL2SNHcCfXgEl+9XjAvtX/YcQcNl74xRL2uZDDieUGNz3VuqdEkm
         9OCNvD7II9BN6tSQUJI0YA53OLj2/kCDZ9C1tyt9hJPuZu2Zq+k/jjopIRNsFh5a1i6w
         PDyw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798660239; x=1799265039;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=G/HoVzl7Fxr5uKntAMNcczvQjg2LY/FJoQnmQUrTieA=;
        b=BLhhU/hPPMqjMPaxhcYWbtPgVIzab0i+bSHZCqugVytKAKtlJHHpU+DsBXWCLQBIMD
         qVl9dQHTpkt86ZN7QJSmEulpf6t85w8MIrW9y7bhpeitWgt6vo4dAhiYxMRrRhG7R/om
         5Ug3riDiB0ZQtitDhXcdv1/MucV7diRuS+hiVMbK/tf8p5AWd2szSSvODKl6TDnTGsAX
         IygXlYDF8aXb9PsA8uAVDsr78bHN30X1LN7WhM7YxFYQYpwEmz4U0+OgPr658mx02vGS
         xf2u9y6FfAKM1g6UdTLVgIwreSkkixyhJQK3s580Ct70VEBbZatOf0zjL2VhU/MFaSNG
         uS1g==
X-Gm-Message-State: AB4q+uGXXKDOAHk4YihfjyCp4WYK90lfghit8rj6WVda5i62gLQ2SoXO
	9UMw5R4nqoGLrWuQTfG5R3RRhhIOU7GKCaXxnD3rA/jMSKLhxhh4lJZcV6RVvsqE
X-Gm-Gg: AZFdTZfuQ1q2MqmJsnjlbt04ZUquJwhP6dpUmAabBJgjyx9idRbBCRFRIyKGV41X/i6
	NBDC7m8v5Kiu7loaQvLFfIUGJ7FS+ZPDKa+EvWN3sBKnlPAtQZX+He28WAG1R8ude2mlj/6+Rdy
	3CIRI8wJwfZIhDZAip0xbxo4Wpx9A1w22x2f346dDviyfWxunDQKt4CIFluQufH0Tp3C2vQhVHZ
	r3cbKTUuz20T9jP1Sbl+hbHNF7NNeD5zOZrThacsGAwrvqssJUaOiypI1wXucl/bAquPLOw1Zmh
	ebIzM70TfViqCWkVzHa3+bojRukVnBasZkquw2tfx3Z+c+fSZpiJs8NnxjvAOJseJED8YTu9TI7
	vwjs5+WZQl3rtxOkR4NJY4bKmeSh+p8WtP+9M6D5UzVo0m1rJ1xyQJodkRB7jnuWoRbvgbT75wp
	+ZDzTSxTjGu3gA9CdhcBPC3gRhjTZqQcdwYmRF5T86uLfx0Ig77fgn0IVpERane0rAQcRlJ0r/G
	giX8lNzdx70HNc2FVSHkNN6Ln8FTU7lmqAO8n0FIahyIYmtJLfGoAf1t4Xc0svlU0bVFvZ9Qh54
	yi+njEnKd+GF3cXcwlDcunyoW0HMbH0gMftLjw8/o5v1HuyvzL71iB7m9jcBTXYN5eydJy2Xtjq
	EDVE8MD3u/H0soF7QmK2uL6cjqn3S6q4CPRBFnDYoy+KmBqr+A+IUxVWK5NMnS+S8Px4DE6PKrO
	UNOum6R+adEYUSt+9DXf67Gr486yV4kFY/CDiFaqWjS9mxLpSYU4pF30cGMlW43rP5iGk5
X-Received: by 2002:a05:6214:1c44:b0:926:5308:88b2 with SMTP id 6a1803df08f44-926530899bamr416461046d6.31.1798660239019;
        Wed, 30 Dec 2026 11:50:39 -0800 (PST)
Received: from fedora (ec2-52-70-167-183.compute-1.amazonaws.com. [52.70.167.183])
        by smtp.gmail.com with ESMTPSA id 6a1803df08f44-9248314a9basm269284746d6.21.2026.12.30.11.50.38
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 30 Dec 2026 11:50:38 -0800 (PST)
From: Stephen Smalley <stephen.smalley.work@gmail.com>
To: selinux@vger.kernel.org
Cc: plautrba@redhat.com,
	omosnacek@gmail.com,
	jason@perfinion.com,
	jwcart2@gmail.com,
	cathy.hu@suse.com,
	Stephen Smalley <stephen.smalley.work@gmail.com>
Subject: [PATCH 29/37] libsemanage: wait for a program again when a signal has ended the wait
Date: Wed, 30 Dec 2026 14:47:59 -0500
Message-ID: <20261230194807.4107545-30-stephen.smalley.work@gmail.com>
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

semanage_exec_prog() takes any failure of waitpid() for a failure of
the program that it has started.  Where the caller of the library
handles a signal and its handler does not have the call started
again, as the interrupt handler of Python in semanage, a signal for
that process alone ends the wait with EINTR while the program goes
on:

    libsemanage.semanage_exec_prog: Child process /bin/sh did not
    exit cleanly. (Interrupted system call).

For load_policy the commit fails then.  Up to 3.12.1 that left the
store and the installed files of the commit in place, and the program
went on to load their policy.  Since commit aa12739daa16 the commit
puts the store and the files of before back and loads the policy of
before again, with a second load_policy, while the first one can
still be running.  A first one that has read the policy of the commit
and writes it to the kernel last leaves the policy loaded that was
just undone.

Wait again when a signal has ended the wait.  An interrupt from a
terminal goes to the program as well: it ends for that as before, and
so does the commit.

The test handles a signal without SA_RESTART.  Its load_policy sends
the signal to the process that waits for it and goes on for a moment:
the commit is made when that program is done, the program runs once,
and nothing is put back.

Fixes: aa12739daa16 ("libsemanage: put the installed files back when a commit fails")
Signed-off-by: Stephen Smalley <stephen.smalley.work@gmail.com>
---
 libsemanage/src/semanage_store.c              | 12 +++--
 .../tests/regression/test_failed_install.c    | 53 ++++++++++++++++++-
 2 files changed, 61 insertions(+), 4 deletions(-)

diff --git a/libsemanage/src/semanage_store.c b/libsemanage/src/semanage_store.c
index 34c106775e35..114ea70c53b4 100644
--- a/libsemanage/src/semanage_store.c
+++ b/libsemanage/src/semanage_store.c
@@ -1771,7 +1771,7 @@ static int semanage_exec_prog(semanage_handle_t *sh, external_prog_t *e,
 			      const char *new_name, const char *old_name)
 {
 	char **argv;
-	pid_t forkval;
+	pid_t forkval, waited;
 	int status = 0;
 
 	argv = split_args(e->path, e->args, new_name, old_name);
@@ -1797,8 +1797,14 @@ static int semanage_exec_prog(semanage_handle_t *sh, external_prog_t *e,
 		return -1;
 	}
 
-	/* parent process.  wait for child to finish */
-	if (waitpid(forkval, &status, 0) == -1 || !WIFEXITED(status)) {
+	/* parent process.  wait for child to finish.  A signal that the
+	 * caller handles ends the wait and not the child: wait again, the
+	 * child is not done and what it does is not to be undone beside
+	 * it. */
+	do {
+		waited = waitpid(forkval, &status, 0);
+	} while (waited == -1 && errno == EINTR);
+	if (waited == -1 || !WIFEXITED(status)) {
 		ERR(sh, "Child process %s did not exit cleanly.", e->path);
 		return -1;
 	}
diff --git a/libsemanage/tests/regression/test_failed_install.c b/libsemanage/tests/regression/test_failed_install.c
index 0e551093e7cc..2e307b038e4a 100644
--- a/libsemanage/tests/regression/test_failed_install.c
+++ b/libsemanage/tests/regression/test_failed_install.c
@@ -147,6 +147,7 @@ enum failure {
 	VENDOR_STORE_CHANGED, /* as VENDOR_STORE_OLD, with that change */
 	SUBS_ONLY, /* the path substitutions without another change */
 	REFUSED, /* every load fails, also that of the policy of before */
+	SIGNAL, /* the caller handles a signal while the policy is loaded */
 };
 
 static const char *const names[] = {
@@ -168,6 +169,7 @@ static const char *const names[] = {
 	"the store stays and the record is for another read-only store",
 	"only the path substitutions are set",
 	"load_policy refuses every load",
+	"a signal arrives while load_policy runs",
 };
 
 /* A file under etc/selinux before the commit that fails. */
@@ -1401,6 +1403,53 @@ static void test_refused(void)
 	check_loaded();
 }
 
+/* The signals that the test has handled. */
+static volatile sig_atomic_t signals;
+
+static void note_signal(int signum)
+{
+	(void)signum;
+	signals++;
+}
+
+/* The caller of the library handles a signal that arrives while the commit
+ * waits for load_policy, and its handler does not have the wait started
+ * again, as it is with the interrupt handler of Python.  The signal ends
+ * the wait and not the program.  The commit waits for it all the same: it
+ * is made when the program is done, and nothing is put back beside a
+ * program that still loads the policy of the commit. */
+static void test_signal(void)
+{
+	struct sigaction act = { .sa_handler = note_signal };
+	semanage_handle_t *sh;
+	unsigned int before;
+	int made;
+
+	sh = begin();
+	install(sh, "base", base);
+	assert(commit(sh) >= 0);
+
+	assert(sigemptyset(&act.sa_mask) == 0);
+	assert(sigaction(SIGUSR1, &act, NULL) == 0);
+	/* The program is still at work for a while after the signal. */
+	write_file(HOOK, "kill -USR1 $PPID\nsleep 0.3\n: > load.sh.done\n");
+	before = runs();
+	sh = begin();
+	install(sh, "other", "(type other_t)");
+	made = commit(sh);
+	assert(unlink(HOOK) == 0);
+	check(signals == 1, "the signal: ", "is not handled once");
+	check(made >= 0, "the commit: ", "fails for the signal");
+	check(access("load.sh.done", F_OK) == 0,
+	      "the commit: ", "returns before load_policy is done");
+	check(runs() == before + 1, "load_policy: ", "does not run once");
+	check(count_modules() == 2,
+	      "the store: ", "is not the one of the commit");
+	check(access(SAVED, F_OK) != 0 && errno == ENOENT,
+	      "the commit: ", "leaves the files of before");
+	check_loaded();
+}
+
 /* The first commit to the writable store, where the policy is that of a
  * read-only store, has the number after the one of that store.  The
  * writable store of before the commit has none. */
@@ -1504,7 +1553,9 @@ int main(void)
 			snprintf(path, sizeof(path), "%s/" INSTALLED, root);
 			assert(selinux_set_policy_root(path) == 0);
 
-			if (i == REFUSED)
+			if (i == SIGNAL)
+				test_signal();
+			else if (i == REFUSED)
 				test_refused();
 			else if (i == SUBS_ONLY)
 				test_subs();
-- 
2.56.1

