Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.160.176
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798660239;
	b=rfa0h84kCI51+/T1P3hm0+Ii/qb/DUbz7gmWO5qlnM21KWmXCtL8iwvbJfhQB5g98J9+
	 bXrmoaY42mtJTuX6tnl7+yI9tmeiefVLVGqTLD9cNaxERupQZCSjFE2tFncjdqwoLGrgE
	 aj3SpfRLvCZaYN4m97EKhrcnkhNn2vW/kSCVCNvRqKkmr9g+nXx5lGtR8m8v9gb6ZqjTe
	 v40a09gJTZjG4yzGjnHdojBGSZmhx2U0ZRBnWJWNLLuRQfNGDyYnLNDoIurB9fP5zgi+y
	 nfbaxmH6y8yHwfjtAN2AIwypEN65EQolckd112WyRLR70sW2YUFo5zBqT/PRu1S4lGg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798660239;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=S79zkJfcA46m3yj7g/r/kqzb8Z4lhbneSzZdJPTqOh0=;
	b=WrIv/sO4bKbycFT9v2piwVQVPNFK7wRe5NA6QynxmkavJVo7HZRmFoA9krGCF9a3hwZ2
	 hdUSE8f4UCgbFFPH6dfpc3qx8b4MrUzmHaCAvpwmR31p1clTbHNaI/CT0xZ1I0jKt2c91
	 DEGAwBTs075CwKvNmp69OKQAnny3wtl+WZ5LY5d2hnuCX0NFmA4GjyKoP/0Mj7QucCAhh
	 +QOv/4p8ts8NhRp8GI4f8G06QcuwwqWicg7kHvtipERiEAoejTb8II5WHruX9EqOuasZR
	 jDff5grTAu7EVWXxaVS6UtyC470Tg7thanGc7OWWpPjnRgcJFMdBID25jujNg2Y+CaA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=WBiwthSc;
	arc=none smtp.remote-ip=209.85.160.176
Received: from mail-qt1-f176.google.com (mail-qt1-f176.google.com [209.85.160.176])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A7716606A684
	for <selinux@vger.kernel.org>; Wed, 30 Dec 2026 19:50:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A7716606A684
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=WBiwthSc
Received: by mail-qt1-f176.google.com with SMTP id d75a77b69052e-5624bc0023fso22150501cf.2
        for <selinux@vger.kernel.org>; Wed, 30 Dec 2026 11:50:38 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798660237; x=1799265037; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=S79zkJfcA46m3yj7g/r/kqzb8Z4lhbneSzZdJPTqOh0=;
        b=WBiwthSckYeXJXEi5lDcgG8wAGonEMHalYOaJ9K3Fx9NnGMXPE/z1Astxr/bGdqXwR
         yyS/AcrJfFrNGqjWbxGNAFvkjysIQV7MhyTijwW2uiBNj57GOcIKY71OxRvxQhH57Zoj
         roUDtevLYFAJy7xSNiDi5wQp08NjCUCadnY13O0bnx5crYBM1YVM0kelLWtiHGoThVvv
         d1P+EwRDNuPIdrC/26WTojqcAQgnAbGsWx7owQ9dT64t61u2a1gVPV2nw4EA909nCeEs
         B4PbarYu3F9YV3WlFnpO8pSVI4/Zy/W3qL/CgUbWDqX4+AopYlH1hPYbAeUCWZPWqjWD
         TdrQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798660237; x=1799265037;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=S79zkJfcA46m3yj7g/r/kqzb8Z4lhbneSzZdJPTqOh0=;
        b=KlPdLxRom7d5+cCarsT4463D3UtsY51rAc8lw1X3mHAd0Nm1wgV5GPkDBmjGUhxqdr
         z98pVQVqBVRLCy1c2PR2zPpz3tWZ/ojEmBXSJejL1GF4lny7J5+KL8mx8FQ5RVZpR1Ji
         1uZeJ+kKA3YAPNgdgVMNQmh/A7qnqkQswiAe+np8/qrlRY/Ob75NZV18v4b49QFKIoY1
         +U5lVLLcpASwLirZsJh1SxHq7nUKNEtF4MJbwYVsNHGwLe0mRg9YUW/o8JvcvOSpKQ9Z
         MDsRUeATQW2YBS3mviBIHYGQ/stjV+KnK+J3wmiri63atC6Quu8wpIYLWbdZo22cFOh2
         A8SA==
X-Gm-Message-State: AB4q+uH8FZV9ShuBDr3K1z3uOL9A2o6cRm9yW9qn924E35qSvjI+odJ9
	dCJxwG8uNt0HRjZ36n4cbx6OMpL/xGfc8XBnUce1Oge4bDr5T4k9K71d53YpumKk
X-Gm-Gg: AZFdTZcdpn9wlWgZe3oRiW3vKDb1RnSjrn7ha0tIm8w8fuc5pkWxRYsxIRL6rSgqjNF
	+K+wL30rq+IFf7kIUGXVXXgOQP7YVwXuq8xoU/Jvx+8jCKN+1WPvPn9qn8XQ9u5hJWmxgS15eYj
	7ZqcOCltWe/Ht62TGfSeoaXe2vz9dtOWVwc97gZaH2QI7g0LlmdVY83wDdEU2TyKC2R/qlGrS6Z
	rqBIkUhTSqMiJnQWtgFX1BIswFxOtbJmgMOguFmSdY/El4q1uduAkR/Gaa47WSbWdC6t/oYq0h2
	+gs6VMcn/tuCwa/2UCKrSx81jmiUq/eiLc5kD6h6/ymEVfOc9qxX001uXUkqn4M4tWEGWRcMSHp
	AlnGRyTCZ/TuBhdRdkhDTe7f/7FjMIkRd0RTggyuPQPsmIH/lrc9t3OYh7OgJmyifm46ns4idye
	G1WLT7rpVWTNVdp5A7tL+rqRdYsNg5uhOggLwIr85JYpjGTPj3HGNd373LupmxaKIwSHpOXtSWo
	sNjaaBnF5d1aHMCIwOSTdD/jcmd2e5g50S13PJ183pXIRrUx2D4n28dmNMAcYlxZWMoviIVDH0y
	E2q+GbPCQ07CxnMwL0VdrK8IA0NC7Sts2Q4V91RtSjl0RWyk3h59xJjsJVAjsk4BoG6QOLpfoK7
	lsK5bsWu3VkdpZMWkS00cPGtqtfB+VroiJL4pvDpikKXVZnqynilMN80yXW6ZD7Fv2iernQLnDL
	yfLjH4bUMLlOoGa+FJTJZ1YSdhmJ78NHDWP4a9M6VbtpXG+6pB5kyKEoCRLTI8rx76EFkrqXkuU
	7JiMJ8rccM+53+N4w==
X-Received: by 2002:a05:622a:14ce:b0:55b:d100:efcf with SMTP id d75a77b69052e-5608f42f2dfmr462092881cf.9.1798660237437;
        Wed, 30 Dec 2026 11:50:37 -0800 (PST)
Received: from fedora (ec2-52-70-167-183.compute-1.amazonaws.com. [52.70.167.183])
        by smtp.gmail.com with ESMTPSA id 6a1803df08f44-9248314a9basm269284746d6.21.2026.12.30.11.50.36
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 30 Dec 2026 11:50:37 -0800 (PST)
From: Stephen Smalley <stephen.smalley.work@gmail.com>
To: selinux@vger.kernel.org
Cc: plautrba@redhat.com,
	omosnacek@gmail.com,
	jason@perfinion.com,
	jwcart2@gmail.com,
	cathy.hu@suse.com,
	Stephen Smalley <stephen.smalley.work@gmail.com>
Subject: [PATCH 27/37] libsemanage: say when a recovery leaves out the reload of the policy
Date: Wed, 30 Dec 2026 14:47:57 -0500
Message-ID: <20261230194807.4107545-28-stephen.smalley.work@gmail.com>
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

When a transaction begins after a commit that failed, it puts the
store and the installed files of before that commit back and loads the
policy of before again.  A handle that does not load the policy does
the first two only and removes the record of the failed commit:
nothing is left for a later transaction to do, and nothing is said.

Since commit 7f3e2c33933a ("semodule, setsebool, semanage: disable the
reload before the transaction begins") semodule -n, setsebool -N and
semanage -N recover in this way.  Before it, their transaction loaded
the previous policy when it began.  If the commit that failed had
loaded its policy before it failed, as when its process is killed
after the load, that policy now stays loaded while the store and the
installed files are those of before, until load_policy is run or the
system is rebooted, also when the transaction with -n fails itself.

Warn in that case:

    An earlier commit failed.  The store and the installed files in
    /etc/selinux/<store> have been restored to their state before
    that commit.  The previous policy was not reloaded, because this
    transaction does not reload the policy: if the failed commit had
    loaded its policy, that policy stays loaded until load_policy is
    run or the system is rebooted.

The record does not tell whether the failed commit had loaded its
policy, so the warning says "if".  It is given only where a reload was
left out because the caller has turned it off: there was a policy
before the failed commit, SELinux is enabled (where it is not, a
handle does not reload the policy unless it is told to), and the store
is the one whose policy is the loaded one.  The check for that store
moves from semanage_load_final() into a function of its own.

The test with a load_policy that refuses every load looks for the
warning in a transaction that has the reload turned off before it
begins, and for none where SELinux is disabled.  The semodule test
looks for it after semodule -n -B.

Fixes: aa12739daa16 ("libsemanage: put the installed files back when a commit fails")
Signed-off-by: Stephen Smalley <stephen.smalley.work@gmail.com>
---
 libsemanage/src/semanage_store.c              | 45 +++++++++++++++++-
 libsemanage/tests/Makefile                    |  2 +-
 .../tests/regression/test_failed_install.c    | 47 ++++++++++++++++++-
 .../tests/test_semodule_noreload.sh           |  3 ++
 4 files changed, 94 insertions(+), 3 deletions(-)

diff --git a/libsemanage/src/semanage_store.c b/libsemanage/src/semanage_store.c
index be773cde8d0c..34c106775e35 100644
--- a/libsemanage/src/semanage_store.c
+++ b/libsemanage/src/semanage_store.c
@@ -2177,7 +2177,10 @@ static int semanage_remove_higher_policies(semanage_handle_t *sh,
 /* Load the installed policy, unless the store is not the one that the
  * system uses.  Return 0 on success, -1 on error.
  */
-static int semanage_load_final(semanage_handle_t *sh)
+/* Tell whether the store of the handle is the one whose policy is the loaded
+ * one.  Return 1 if it is, 0 if it is not, and -1 on error.
+ */
+static int semanage_final_is_loaded(semanage_handle_t *sh)
 {
 	/* This stats what libselinux says the active store is (according to config)
 	 * and what we are installing to, to decide if they are the same store. If
@@ -2206,6 +2209,18 @@ static int semanage_load_final(semanage_handle_t *sh)
 		return 0;
 	}
 
+	return 1;
+}
+
+/* Load the installed policy, if the store is the one whose policy is the
+ * loaded one.  Return 0 on success, -1 on error.
+ */
+static int semanage_load_final(semanage_handle_t *sh)
+{
+	int loaded = semanage_final_is_loaded(sh);
+
+	if (loaded <= 0)
+		return loaded;
 	return semanage_reload_policy(sh) ? -1 : 0;
 }
 
@@ -3335,6 +3350,11 @@ static int semanage_recover_store(semanage_handle_t *sh,
  * semodule -n only say so after the transaction has begun.  The record
  * stays until that commit, see semanage_save_final(), so that the next
  * transaction retries the reload if this one is not committed.
+ *
+ * A handle that does not reload the policy puts the store and the files
+ * back without it, and nothing is left for the next transaction then.  Where
+ * the caller has turned the reload off, as semodule -n does, it is told that
+ * the policy of before was not loaded again.
  */
 int semanage_recover_final(semanage_handle_t *sh)
 {
@@ -3342,6 +3362,7 @@ int semanage_recover_final(semanage_handle_t *sh)
 					      SEMANAGE_FINAL_TOPLEVEL);
 	struct semanage_prev prev;
 	int status, errsv;
+	bool skipped = false;
 
 	status = semanage_prev_read(sh, &prev);
 	if (status == 0)
@@ -3355,6 +3376,28 @@ int semanage_recover_final(semanage_handle_t *sh)
 					semanage_restore_final(sh, &prev, true);
 			semanage_release_active_lock(sh);
 		}
+		/* There was a policy to load again, and it was left out only
+		 * because the caller has turned that off: a handle loads no
+		 * policy by default where SELinux is disabled, and never the
+		 * one of another store. */
+		if (status == 0 && !sh->do_reload &&
+		    (prev.file[SEMANAGE_KERNEL] == PREV_KEPT ||
+		     prev.num_higher)) {
+			errsv = errno;
+			skipped = is_selinux_enabled() > 0 &&
+				  semanage_final_is_loaded(sh) > 0;
+			errno = errsv;
+		}
+	}
+	if (skipped) {
+		/* The commit that failed may have loaded its policy before
+		 * it failed: the record does not tell. */
+		errsv = errno;
+		errno = 0;
+		WARN(sh,
+		     "An earlier commit failed.  The store and the installed files in %s have been restored to their state before that commit.  The previous policy was not reloaded, because this transaction does not reload the policy: if the failed commit had loaded its policy, that policy stays loaded until load_policy is run or the system is rebooted.",
+		     top);
+		errno = errsv;
 	}
 	if (status > 0) {
 		/* The store and the files are back and only the policy of
diff --git a/libsemanage/tests/Makefile b/libsemanage/tests/Makefile
index 29620acd81c9..cccf66c43bec 100644
--- a/libsemanage/tests/Makefile
+++ b/libsemanage/tests/Makefile
@@ -165,7 +165,7 @@ SLASHES_WRAPS = semanage_findval semanage_findval_last sepol_context_check getpw
 test-genhomedircon-slashes: regression/test_genhomedircon_slashes.c ../src/genhomedircon.c ../src/path_subs.c ../src/libsemanage.a
 	$(CC) $(CPPFLAGS) $(CFLAGS) -D_GNU_SOURCE -ffunction-sections -fdata-sections $(LDFLAGS) -Wl,--gc-sections -o $@ $< ../src/path_subs.c ../src/libsemanage.a $(addprefix -Wl$(COMMA)--wrap=,$(SLASHES_WRAPS)) $(LDLIBS)
 test-failed-install: regression/test_failed_install.c ../src/libsemanage.a
-	$(CC) $(CFLAGS) $(LDFLAGS) -Wl,--wrap=rename -o $@ $^ $(LDLIBS)
+	$(CC) $(CFLAGS) $(LDFLAGS) -Wl,--wrap=rename -Wl,--wrap=is_selinux_enabled -o $@ $^ $(LDLIBS)
 
 PARENT_WRAPS = semanage_findval semanage_findval_last sepol_context_check getpwent setpwent endpwent fopen stat semanage_fcontext_iterate asprintf
 COMMA := ,
diff --git a/libsemanage/tests/regression/test_failed_install.c b/libsemanage/tests/regression/test_failed_install.c
index 1e955a4d189c..0e551093e7cc 100644
--- a/libsemanage/tests/regression/test_failed_install.c
+++ b/libsemanage/tests/regression/test_failed_install.c
@@ -1025,6 +1025,16 @@ static void test_reader(void)
 	semanage_handle_destroy(reader);
 }
 
+/* Whether SELinux is enabled, as the library is told: where it is not, a
+ * handle loads no policy unless the caller says so. */
+static int enabled = 1;
+
+int __wrap_is_selinux_enabled(void);
+int __wrap_is_selinux_enabled(void)
+{
+	return enabled;
+}
+
 /* Fail the next move of the store of before to its place, once. */
 static bool fail_back;
 
@@ -1290,6 +1300,7 @@ static void test_refused(void)
 	check(strstr(told, "but the previous policy could not be reloaded") &&
 		      strstr(told, "Continuing with this transaction") &&
 		      !strstr(told, "could not be put back") &&
+		      !strstr(told, "was not reloaded") &&
 		      !strstr(told, "by hand"),
 	      "the messages: ", "do not say that only the policy is left");
 	check(strstr(told, "commit without reloading it") &&
@@ -1328,10 +1339,15 @@ static void test_refused(void)
 		return;
 
 	/* And turned off before it begins: that transaction has nothing to
-	 * load when it begins either. */
+	 * load when it begins either.  Nothing is left for the next one
+	 * then, so it is told that the policy of before was not loaded
+	 * again. */
 	rejected_commit();
 	before = runs();
+	told[0] = '\0';
+	listening = true;
 	sh = connect_store();
+	listening = false;
 	semanage_set_reload(sh, 0);
 	begins = semanage_begin_transaction(sh) >= 0;
 	check(begins, "a transaction without a load: ", "does not begin");
@@ -1342,12 +1358,41 @@ static void test_refused(void)
 	}
 	check(access(SAVED, F_OK) != 0 && errno == ENOENT,
 	      "that transaction: ", "leaves the files of before");
+	check(strstr(told, "The previous policy was not reloaded") &&
+		      strstr(told, "load_policy") &&
+		      !strstr(told, "could not be reloaded") &&
+		      !strstr(told, "by hand"),
+	      "the messages: ",
+	      "do not say that the policy of before was not loaded");
 	semanage_set_rebuild(sh, 1);
 	check(commit(sh) >= 0, "the commit without a load: ", "fails");
 	check(runs() == before, "the commit without a load: ", "loads");
 	check(count_modules() == 1, "the store: ", "its modules changed");
 	check_subs(OLD_SUBS);
 
+	/* Where SELinux is disabled no policy is loaded that could be
+	 * another one than the installed one, and a handle loads none
+	 * unless it is told to: nothing is said then. */
+	rejected_commit();
+	before = runs();
+	enabled = 0;
+	told[0] = '\0';
+	listening = true;
+	sh = connect_store();
+	listening = false;
+	semanage_set_reload(sh, 0);
+	begins = semanage_begin_transaction(sh) >= 0;
+	enabled = 1;
+	check(begins,
+	      "a transaction where SELinux is disabled: ", "does not begin");
+	check(access(SAVED, F_OK) != 0 && errno == ENOENT,
+	      "that transaction: ", "leaves the files of before");
+	check(runs() == before, "that transaction: ", "loads");
+	check(!strstr(told, "was not reloaded"),
+	      "the messages: ", "name a policy where none is loaded");
+	assert(semanage_disconnect(sh) >= 0);
+	semanage_handle_destroy(sh);
+
 	/* Loads work again, as after the next boot. */
 	assert(unlink("load.sh.refuse") == 0);
 	sh = begin();
diff --git a/policycoreutils/tests/test_semodule_noreload.sh b/policycoreutils/tests/test_semodule_noreload.sh
index f1237858733e..609ec43e7ffd 100644
--- a/policycoreutils/tests/test_semodule_noreload.sh
+++ b/policycoreutils/tests/test_semodule_noreload.sh
@@ -92,6 +92,9 @@ run_semodule -n -B ||
 	{ cat "$tmp/err" >&2; fail "semodule -n -B does not go through"; }
 [ "$(runs)" -eq "$before" ] || fail "semodule -n has load_policy run"
 [ ! -e "$record" ] || fail "semodule -n -B leaves the record of the failed commit"
+# Nothing is left for a later transaction to load: that is said.
+grep -q "The previous policy was not reloaded" "$tmp/err" ||
+	{ cat "$tmp/err" >&2; fail "semodule -n -B does not say that the previous policy was not reloaded"; }
 if run_semodule -n -l | grep -q '^refused$'; then
 	fail "the module of the failed commit is in the store"
 fi
-- 
2.56.1

