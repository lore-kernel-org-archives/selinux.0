Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.160.171
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797437733;
	b=5f6KlH/mxwjxPuxSsuREh8GRzdsFe13reqAMAIKborNFD8mTl+324ZTDDFR667cqEhTk
	 y7gTsYv+NZGwkjB6XDRZkbSG7FpwkEbc8SvgMET5es1kWVx5m0oElyctCSDYdod94l428
	 o1vEyx1Tbi3aiTL71VvsBMXiQk9LKqyS+4ifKsIUylJr+nPjdrQDDZO34AviPSMrya9m4
	 Iu4H5q3sD3bQozbWOf5Lj8HxYFxOyHsc9aXTofQO6UduIvGb3CCVvt5+47HoEhEt2ia7r
	 oMai7RIS5ob0LWcbf2NoiBMS/ABsiqZjVYAu5KkjfVqXXhXFPtNLFLl+J8FgYGpee0w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797437733;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=/R7l35/++GRKdrY9APxIlpn66TvcNCjtk2i/IqQ5IfY=;
	b=Bp85I6EH1AMmZ9+waLi8LadYcD1f8zcOxJPP59O+xpBMYfWSW2kgfWD1hRS7yJTInm6g
	 K+Zw1+ZY3GjMseQQORoc3Qj9G6E8LR6zO3xgwfuUqkdOimlxBvCuW6cVWZqpSCuFAHPu+
	 Sb0d3Xy85WAy4dO3K566JEkGlpVGCwbSH3MM3jknb0yqdwEs5Zn8+Fr7/sbZrrUQqwTJd
	 DWkf+hRL2DGodSqj1xV1BF7CZPC0vWJCawjfVBP8MgOByNbYjh8eVTHvIwfNtSf/Zcyzv
	 cEm82SweZkY3FxFsL0WMBlXOLUhq1DR6xs2SWu1QztOI9VAO57K04e4rP+QJc0uYHXA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=L+5DOee7;
	arc=none smtp.remote-ip=209.85.160.171
Received: from mail-qt1-f171.google.com (mail-qt1-f171.google.com [209.85.160.171])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5377F606A321
	for <selinux@vger.kernel.org>; Wed, 16 Dec 2026 16:15:33 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5377F606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=L+5DOee7
Received: by mail-qt1-f171.google.com with SMTP id d75a77b69052e-5569551d19dso2003361cf.0
        for <selinux@vger.kernel.org>; Wed, 16 Dec 2026 08:15:33 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797437732; x=1798042532; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=/R7l35/++GRKdrY9APxIlpn66TvcNCjtk2i/IqQ5IfY=;
        b=L+5DOee73mfj5msBTc7kM3q4WR0lh98tux6A8Uz8M9DpzIQ063GMLBcqNdruXYUXXq
         B//7NL2rbSU8cfhk+bDjuJr9jP6JGzqOrUvZ0V7UW/oepDS/zMV7KZPMe+LsLp0QgyiM
         1e4BG4TF2TrD0r8SEVHicTyJl2xrnHIGLVVmyDtjba13RutWGQo+WSpOX21rdP7CXhEE
         8LoiuGTQ2Iu+ut+W92xs7AfJLnTYt5N4teSeuI184nrE1YbQPJdeeYJUGvc/KqP4Ats1
         FSd3nZO9mUHbMdOgrZ85AP2b6CHQpkYFYDmbPHkLef3Tgtf98lkTU5wqMrni+j5B1aGq
         X6Rg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797437732; x=1798042532;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=/R7l35/++GRKdrY9APxIlpn66TvcNCjtk2i/IqQ5IfY=;
        b=FMg5N4qH9WYq8ohMR+XuTeA8cyHIyekr8CCezcpFmPWL9ac86JgE1gWbLYw/mRd+43
         cTFn8USR1kH70fYEEvP9MKV/x4o0ZtKXzlykt2TiXZdb/3vDk64kIPF3p/KqAKWdc8zH
         01c2Io8MY6w5OusuvGX+mpdSxoLmxA0gCF2Y38gPN+3zouhSzhNMM0PFNbqpGS1qQGKz
         9WdXSLNrg5m4biFAqPZKs3xOWtQIVw88YwyJD7feMMEPuAMXDH2xwj/BhbV/Lw7d2dKl
         RdbQJmDdKTiznoClScQbL41w5+HFklvfYnwxbp5yKRPrCrzIr+FmzfP7LgQxG8HjyBu4
         clag==
X-Gm-Message-State: AB4q+uGzE3cnWwGXZ4Ay0nznCpryn1Hu1CmRp5Prqwey9BaFG2fcCALW
	Oqe8tNdpDmPneTlZGiZm7Q3mKGiIt4ExleaX+3/jBbu3bGzdq1+1/Oo/x6x8p5gs
X-Gm-Gg: AZFdTZcrZLzNnN7cy6aUmcwOhvgZiz1fXe60iduDqyO5/sE46s+LWJHy9Cv2D110F/i
	xXwbZHtkq5Yxv8/Rn/Kv3SSMGtGDkbmmTG5/fdAzFBX2bJSVo/ABm9Au5BIoZZilr7N6xJjO84e
	IvHUULYfXKwfTpq/yNl7AhEe16LdwajFIJFU9tBj0QDLfp7SdKvpKiXJz2XhyUA6y0ejr/ejw7c
	dKHLKhPhuwZNT3YniO+f+zlkZ7422JlrwhemhYNjsFTTCoY6+4LZtnkRFXjN5m5Rj+tWepuhU2M
	nSSPVermtaSHrf7lz7WANWFznW+36R1F3/+1dmJrlgu8xyggSKUSq79yO0PMkKe1+3yBr3X8Etl
	5oGhF6ZvKeptlsNdBEF/1Df6msK/Z3rBWuk8eS5N2TiCt+dAWzU2bv8JsKajkHLSXxoMDpuPyMw
	dvpuERhOb2MxE41jSzJE1/jPK1np85bv3APom5TpESS8s6rpa+wPi5y3tRupkF6moKrdv7Vzzp6
	cc+exXtMdOM/qnhE/H36/Q3lS572n6eKrS5IqlussLVNRJff7xLn1wuM7UDq3n6cS/LFJWyOpJe
	1eV15nA1FVfuA4Op+4Z9BXBkIv44MwGE3gY6DouDvPZcgIl0/NCdyZNEciIiv3LuHUlS1dsKzRH
	NVjTjc3S57jwc1kYMfvBjUK8NCJz36qCMmXxuw7ke9b5AGlDnU+HPoXbxFZ81J85cU9U9zBGV7J
	ZtSNG4jcwmXPYhxmYMpik1rc2plH45TrYFhiXeBeHj1hZrMr+O9hdNg5p0R9Sgb+24Uksx
X-Received: by 2002:a05:622a:e447:10b0:560:23dc:6065 with SMTP id d75a77b69052e-56048d8f6f4mr6545431cf.25.1797437732122;
        Wed, 16 Dec 2026 08:15:32 -0800 (PST)
Received: from fedora (ec2-52-70-167-183.compute-1.amazonaws.com. [52.70.167.183])
        by smtp.gmail.com with ESMTPSA id 6a1803df08f44-924358474acsm21417566d6.35.2026.12.16.08.15.31
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 08:15:31 -0800 (PST)
From: Stephen Smalley <stephen.smalley.work@gmail.com>
To: selinux@vger.kernel.org
Cc: plautrba@redhat.com,
	omosnacek@gmail.com,
	jason@perfinion.com,
	jwcart2@gmail.com,
	cathy.hu@suse.com,
	Stephen Smalley <stephen.smalley.work@gmail.com>
Subject: [PATCH v4 07/34] libselinux: stop sharing PCRE2 contexts between threads
Date: Wed, 16 Dec 2026 11:14:42 -0500
Message-ID: <20261216161510.920406-7-stephen.smalley.work@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261216161510.920406-1-stephen.smalley.work@gmail.com>
References: <20261216161510.920406-1-stephen.smalley.work@gmail.com>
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

Commit cdaaf20491d3 ("libselinux: free shared regex contexts on library
unload") frees the process-wide PCRE2 compile and match contexts in the
library destructor. That destructor also runs from exit(), while other
threads may still be inside selabel_lookup(). They then pass the freed
contexts to pcre2_compile() or pcre2_match(), and the process crashes
on its way out: pcre2_compile() calls through the context's malloc
pointer, which free() has overwritten. This is a regression in
3.12-rc1.

Stop sharing the contexts, so the destructor frees nothing that
another thread can be using. regex_prepare_data() creates and frees
its own compile context on every call. The match context becomes a
thread-local variable, created on first use and freed with the
thread's match data by the existing TLS key destructor. The library
destructor now releases only the calling thread's state before
deleting the key. Unloading the library stays leak-free, which was the
point of cdaaf20491d3.

Two behaviour changes: a failed compile context allocation now fails
that one compilation instead of being retried once. And a thread that
unloads the library after its own lookups no longer leaks its match
data.

Add test_regex_context_exit.c, which calls exit() while another thread
is compiling or matching; it crashes without this fix. Update the
allocation counts in test_regex_context_lifetime.c and add a case for
lookups made by the unloading thread.

Fixes: cdaaf20491d3 ("libselinux: free shared regex contexts on library unload")
Reference: ANT-2026-EPT62IY8
Signed-off-by: Stephen Smalley <stephen.smalley.work@gmail.com>
---
 libselinux/src/regex.c                        |  96 ++++++-----
 libselinux/tests/.gitignore                   |   1 +
 libselinux/tests/Makefile                     |   7 +-
 libselinux/tests/test_regex_context_exit.c    | 162 ++++++++++++++++++
 .../tests/test_regex_context_lifetime.c       |  36 +++-
 5 files changed, 248 insertions(+), 54 deletions(-)
 create mode 100644 libselinux/tests/test_regex_context_exit.c

diff --git a/libselinux/src/regex.c b/libselinux/src/regex.c
index 3891610a0e5a..8fbce202403a 100644
--- a/libselinux/src/regex.c
+++ b/libselinux/src/regex.c
@@ -41,9 +41,12 @@ static pthread_once_t match_data_key_once = PTHREAD_ONCE_INIT;
 static int match_data_key_alloc_failed = 0;
 static int match_data_key_created = 0;
 static pthread_once_t once = PTHREAD_ONCE_INIT;
-static pthread_once_t compile_context_once = PTHREAD_ONCE_INIT;
-static pcre2_match_context *match_context;
-static pcre2_compile_context *compile_context;
+/*
+ * Owned by the thread and freed together with its match data. The library
+ * destructor also runs from exit(), while other threads may still be matching,
+ * so it must not free a context that other threads use.
+ */
+static __thread pcre2_match_context *match_context;
 static char arch_string_buffer[32];
 
 /*
@@ -88,40 +91,23 @@ struct regex_data {
 	pcre2_code *regex; /* compiled regular expression */
 };
 
-static void compile_context_init(void)
-{
-	pcre2_compile_context *cctx;
-
-	cctx = pcre2_compile_context_create(NULL);
-	if (cctx) {
-		pcre2_set_compile_extra_options(cctx, PCRE2_EXTRA_MATCH_LINE);
-		compile_context = cctx;
-	}
-}
-
 int regex_prepare_data(struct regex_data **regex, char const *pattern_string,
 		       struct regex_error_data *errordata, bool jit)
 {
-	pcre2_compile_context *cctx, *tmp_cctx = NULL;
+	pcre2_compile_context *cctx;
 
 	memset(errordata, 0, sizeof(struct regex_error_data));
 	*regex = NULL;
 
-	__selinux_once(compile_context_once, compile_context_init);
-	cctx = compile_context;
-	if (!cctx) {
-		/*
-		 * One-time init failed (OOM); retry per call so a
-		 * long-running process is not left permanently unable to
-		 * compile file context entries.
-		 */
-		tmp_cctx = pcre2_compile_context_create(NULL);
-		if (!tmp_cctx)
-			return -1;
-		pcre2_set_compile_extra_options(tmp_cctx,
-						PCRE2_EXTRA_MATCH_LINE);
-		cctx = tmp_cctx;
-	}
+	/*
+	 * The compile context is owned by this call. A shared one could only
+	 * be freed by the library destructor, which also runs from exit()
+	 * while other threads may still be compiling.
+	 */
+	cctx = pcre2_compile_context_create(NULL);
+	if (!cctx)
+		return -1;
+	pcre2_set_compile_extra_options(cctx, PCRE2_EXTRA_MATCH_LINE);
 
 	*regex = regex_data_create();
 	if (!(*regex))
@@ -152,11 +138,11 @@ int regex_prepare_data(struct regex_data **regex, char const *pattern_string,
 	if (jit)
 		(void)pcre2_jit_compile((*regex)->regex, PCRE2_JIT_COMPLETE);
 
-	pcre2_compile_context_free(tmp_cctx);
+	pcre2_compile_context_free(cctx);
 	return 0;
 
 err:
-	pcre2_compile_context_free(tmp_cctx);
+	pcre2_compile_context_free(cctx);
 	regex_data_free(*regex);
 	*regex = NULL;
 	return -1;
@@ -272,29 +258,34 @@ out:
 static void match_data_thread_free(void *ptr)
 {
 	pcre2_match_data_free(ptr);
+	pcre2_match_context_free(match_context);
+	match_context = NULL;
 }
 
 static void match_data_key_init(void)
 {
-	pcre2_match_context *mctx;
-
 	if (__selinux_key_create(&match_data_key, match_data_thread_free) == 0)
 		match_data_key_created = 1;
 	else
 		match_data_key_alloc_failed = 1;
-
-	mctx = pcre2_match_context_create(NULL);
-	if (mctx) {
-		pcre2_set_match_limit(mctx, REGEX_MATCH_LIMIT);
-		match_context = mctx;
-	}
 }
 
 static void __attribute__((destructor)) match_data_key_destroy(void)
 {
-	pcre2_compile_context_free(compile_context);
-	pcre2_match_context_free(match_context);
+	void *match_data;
+
 	if (match_data_key_created) {
+		/*
+		 * Deleting the key does not run its destructor. Release what
+		 * the calling thread owns, so that a thread which unloads the
+		 * library after its own lookups leaks nothing; what any other
+		 * thread owns may still be in use and is left alone.
+		 */
+		match_data = __selinux_getspecific(match_data_key);
+		if (match_data) {
+			match_data_thread_free(match_data);
+			(void)__selinux_setspecific(match_data_key, NULL);
+		}
 		__selinux_key_delete(match_data_key);
 		match_data_key_created = 0;
 	}
@@ -314,6 +305,7 @@ int regex_match(struct regex_data *regex, char const *subject, int partial)
 	int rc;
 	bool temporary = false;
 	pcre2_match_data *match_data = NULL;
+	pcre2_match_context *mctx;
 
 	__selinux_once(match_data_key_once, match_data_key_init);
 
@@ -337,17 +329,33 @@ int regex_match(struct regex_data *regex, char const *subject, int partial)
 		temporary = true;
 	}
 
+	/*
+	 * Keep the match context for the thread only if the thread-specific
+	 * match data will have it freed at thread exit. Without a context the
+	 * match proceeds with the default limits.
+	 */
+	mctx = match_context;
+	if (!mctx) {
+		mctx = pcre2_match_context_create(NULL);
+		if (mctx) {
+			pcre2_set_match_limit(mctx, REGEX_MATCH_LIMIT);
+			if (!temporary)
+				match_context = mctx;
+		}
+	}
+
 	/* Use pcre2_match() rather than pcre2_jit_match(): pcre2_match()
 	 * automatically uses the JIT when the code has been compiled with
 	 * pcre2_jit_compile(), while pcre2_jit_match() is known to produce
 	 * incorrect results on some platforms (e.g. aarch64). */
 	rc = pcre2_match(regex->regex, (PCRE2_SPTR)subject,
 			 PCRE2_ZERO_TERMINATED, 0,
-			 partial ? PCRE2_PARTIAL_SOFT : 0, match_data,
-			 match_context);
+			 partial ? PCRE2_PARTIAL_SOFT : 0, match_data, mctx);
 
 	if (temporary)
 		pcre2_match_data_free(match_data);
+	if (mctx != match_context)
+		pcre2_match_context_free(mctx);
 
 	if (rc >= 0)
 		return REGEX_MATCH;
diff --git a/libselinux/tests/.gitignore b/libselinux/tests/.gitignore
index ae6f10bdd4af..e294bb85782e 100644
--- a/libselinux/tests/.gitignore
+++ b/libselinux/tests/.gitignore
@@ -19,6 +19,7 @@ test-restorecon-digest
 /test-avc-lock-failure
 /test-descendant-oom
 /test-regex-context-lifetime
+/test-regex-context-exit
 /test-context-level
 /test-label-fallback
 /test-avc-stale-locks
diff --git a/libselinux/tests/Makefile b/libselinux/tests/Makefile
index 110db0bf9274..7aff89fc5c0b 100644
--- a/libselinux/tests/Makefile
+++ b/libselinux/tests/Makefile
@@ -26,7 +26,7 @@ test: test-context-level
 test-context-level: test_context_level.c ../src/libselinux.a
 	$(CC) $(CPPFLAGS) $(CFLAGS) $(LDFLAGS) -o $@ $^ -Wl,--wrap=getcon,--wrap=security_check_context,--wrap=context_new,--wrap=context_range_set,--wrap=context_to_str $(PCRE_LDLIBS) -ldl -pthread
 
-test: test-restorecon-digest test-restorecon-errors test-restorecon-errno test-restorecon-exclude test-restorecon-xdev test-label-init-oom test-label-merge test-substitution-hash test-substitution-restorecon test-readable-fallback test-digest-inputs test-load-policy-version test-auxiliary-duplicates test-android-specfiles test-regex-tls test-policy-root-boundary test-match-limit test-avc-lock-failure test-descendant-oom test-regex-context-lifetime test-avc-stale-locks test-check-access-unknown
+test: test-restorecon-digest test-restorecon-errors test-restorecon-errno test-restorecon-exclude test-restorecon-xdev test-label-init-oom test-label-merge test-substitution-hash test-substitution-restorecon test-readable-fallback test-digest-inputs test-load-policy-version test-auxiliary-duplicates test-android-specfiles test-regex-tls test-policy-root-boundary test-match-limit test-avc-lock-failure test-descendant-oom test-regex-context-lifetime test-avc-stale-locks test-check-access-unknown test-regex-context-exit
 	./test-restorecon-digest
 	./test-restorecon-errors
 	./test-restorecon-errno
@@ -49,6 +49,7 @@ test: test-restorecon-digest test-restorecon-errors test-restorecon-errno test-r
 	./test-avc-lock-failure
 	./test-descendant-oom
 	./test-regex-context-lifetime ../src/libselinux.so.1
+	./test-regex-context-exit
 	./test-context-level
 	./test-avc-stale-locks
 	./test-check-access-unknown
@@ -68,6 +69,7 @@ clean:
 	rm -f test-regex-context-lifetime
 	rm -f test-avc-stale-locks
 	rm -f test-check-access-unknown
+	rm -f test-regex-context-exit
 
 test-restorecon-exclude: test_restorecon_exclude.c ../src/libselinux.a
 	$(CC) $(CPPFLAGS) $(CFLAGS) $(LDFLAGS) -o $@ $^ $(addprefix -Wl$(COMMA)--wrap=,$(EXCLUDE_WRAPS)) $(PCRE_LDLIBS) -ldl -pthread
@@ -131,3 +133,6 @@ test-descendant-oom: test_descendant_oom.c ../src/libselinux.a
 
 test-regex-context-lifetime: test_regex_context_lifetime.c
 	$(CC) $(CPPFLAGS) $(CFLAGS) $(LDFLAGS) -o $@ $< -Wl,--export-dynamic,--no-as-needed $(PCRE_LDLIBS) -ldl -pthread
+
+test-regex-context-exit: test_regex_context_exit.c ../src/libselinux.a
+	$(CC) $(CPPFLAGS) $(CFLAGS) $(LDFLAGS) -o $@ $^ -Wl,--wrap=pcre2_compile_8,--wrap=pcre2_match_8,--wrap=pcre2_compile_context_free_8,--wrap=pcre2_match_context_free_8 $(PCRE_LDLIBS) -ldl -pthread
diff --git a/libselinux/tests/test_regex_context_exit.c b/libselinux/tests/test_regex_context_exit.c
new file mode 100644
index 000000000000..c06f46137b02
--- /dev/null
+++ b/libselinux/tests/test_regex_context_exit.c
@@ -0,0 +1,162 @@
+#define _GNU_SOURCE
+#define PCRE2_CODE_UNIT_WIDTH 8
+#include <assert.h>
+#include <pcre2.h>
+#include <pthread.h>
+#include <selinux/label.h>
+#include <selinux/selinux.h>
+#include <semaphore.h>
+#include <stdio.h>
+#include <stdlib.h>
+#include <string.h>
+#include <sys/wait.h>
+#include <unistd.h>
+
+/*
+ * Library destructors also run from exit(), which does not wait for other
+ * threads. Park a worker inside pcre2_compile() or pcre2_match(), let the
+ * main thread exit, and fail if the context the worker was handed is freed.
+ */
+
+enum { PARK_NOWHERE, PARK_IN_COMPILE, PARK_IN_MATCH };
+
+static unsigned park_in, jit;
+static const void *in_use;
+static sem_t parked;
+static struct selabel_handle *handle;
+static char path[] = "/tmp/selinux-regex-context-exit-XXXXXX";
+
+pcre2_code *__wrap_pcre2_compile_8(PCRE2_SPTR pattern, PCRE2_SIZE length,
+				   uint32_t options, int *errorcode,
+				   PCRE2_SIZE *erroroffset,
+				   pcre2_compile_context *context);
+int __wrap_pcre2_match_8(const pcre2_code *code, PCRE2_SPTR subject,
+			 PCRE2_SIZE length, PCRE2_SIZE start, uint32_t options,
+			 pcre2_match_data *data, pcre2_match_context *context);
+void __wrap_pcre2_compile_context_free_8(pcre2_compile_context *context);
+void __wrap_pcre2_match_context_free_8(pcre2_match_context *context);
+
+static void __attribute__((noreturn)) park(const void *context)
+{
+	assert(context);
+	in_use = context;
+	assert(sem_post(&parked) == 0);
+	for (;;)
+		pause();
+}
+
+static void check_not_in_use(const void *context, const char *kind)
+{
+	if (context && context == in_use) {
+		dprintf(STDERR_FILENO,
+			"regex-context-exit: %s context freed while in use\n",
+			kind);
+		_exit(1);
+	}
+}
+
+pcre2_code *__real_pcre2_compile_8(PCRE2_SPTR, PCRE2_SIZE, uint32_t, int *,
+				   PCRE2_SIZE *, pcre2_compile_context *);
+pcre2_code *__wrap_pcre2_compile_8(PCRE2_SPTR pattern, PCRE2_SIZE length,
+				   uint32_t options, int *errorcode,
+				   PCRE2_SIZE *erroroffset,
+				   pcre2_compile_context *context)
+{
+	if (park_in == PARK_IN_COMPILE)
+		park(context);
+	return __real_pcre2_compile_8(pattern, length, options, errorcode,
+				      erroroffset, context);
+}
+
+int __real_pcre2_match_8(const pcre2_code *, PCRE2_SPTR, PCRE2_SIZE, PCRE2_SIZE,
+			 uint32_t, pcre2_match_data *, pcre2_match_context *);
+int __wrap_pcre2_match_8(const pcre2_code *code, PCRE2_SPTR subject,
+			 PCRE2_SIZE length, PCRE2_SIZE start, uint32_t options,
+			 pcre2_match_data *data, pcre2_match_context *context)
+{
+	if (park_in == PARK_IN_MATCH)
+		park(context);
+	return __real_pcre2_match_8(code, subject, length, start, options, data,
+				    context);
+}
+
+void __real_pcre2_compile_context_free_8(pcre2_compile_context *);
+void __wrap_pcre2_compile_context_free_8(pcre2_compile_context *context)
+{
+	check_not_in_use(context, "compile");
+	__real_pcre2_compile_context_free_8(context);
+}
+
+void __real_pcre2_match_context_free_8(pcre2_match_context *);
+void __wrap_pcre2_match_context_free_8(pcre2_match_context *context)
+{
+	check_not_in_use(context, "match");
+	__real_pcre2_match_context_free_8(context);
+}
+
+static void lookup(void)
+{
+	char *context = NULL;
+
+	assert(selabel_lookup_raw(handle, &context, "/test/file", 0) == 0);
+	assert(!strcmp(context, "system_u:object_r:test_t:s0"));
+	freecon(context);
+}
+
+static void *worker(void *unused)
+{
+	(void)unused;
+	lookup();
+	return NULL;
+}
+
+static void __attribute__((noreturn)) exit_with_parked_worker(unsigned where)
+{
+	struct selinux_opt opts[] = {
+		{ SELABEL_OPT_PATH, path },
+		{ SELABEL_OPT_BASEONLY, "1" },
+		{ SELABEL_OPT_JIT, jit ? "1" : NULL },
+	};
+	pthread_t thread;
+
+	/* Do not hang if the worker never reaches the parking call. */
+	alarm(60);
+	assert(sem_init(&parked, 0, 0) == 0);
+	handle = selabel_open(SELABEL_CTX_FILE, opts, 3);
+	assert(handle);
+	/* The regex is compiled by the first lookup that needs it. */
+	if (where == PARK_IN_MATCH)
+		lookup();
+	park_in = where;
+	assert(pthread_create(&thread, NULL, worker, NULL) == 0);
+	assert(sem_wait(&parked) == 0);
+	exit(0);
+}
+
+int main(void)
+{
+	unsigned where, cases = 0;
+	int fd, status;
+	pid_t pid;
+	FILE *fp;
+
+	fd = mkstemp(path);
+	assert(fd >= 0);
+	fp = fdopen(fd, "we");
+	assert(fp && fputs("/test/.* system_u:object_r:test_t:s0\n", fp) >= 0 &&
+	       fclose(fp) == 0);
+	for (jit = 0; jit < 2; jit++) {
+		for (where = PARK_IN_COMPILE; where <= PARK_IN_MATCH; where++) {
+			pid = fork();
+			assert(pid >= 0);
+			if (!pid)
+				exit_with_parked_worker(where);
+			assert(waitpid(pid, &status, 0) == pid);
+			assert(WIFEXITED(status) && WEXITSTATUS(status) == 0);
+			cases++;
+		}
+	}
+	assert(unlink(path) == 0);
+	printf("regex-context-exit: %u scenarios passed\n", cases);
+	return 0;
+}
diff --git a/libselinux/tests/test_regex_context_lifetime.c b/libselinux/tests/test_regex_context_lifetime.c
index 71a0bf8703e1..4aedda55f253 100644
--- a/libselinux/tests/test_regex_context_lifetime.c
+++ b/libselinux/tests/test_regex_context_lifetime.c
@@ -116,8 +116,14 @@ static void *worker(void *unused)
 	};
 	struct selabel_handle *h = openfn(SELABEL_CTX_FILE, opts, 3);
 	assert(h);
+	/* A compile context that cannot be allocated fails that lookup only. */
+	unsigned failing = fail_compile;
 	for (unsigned i = 0; i < 3; i++) {
 		char *ctx = NULL;
+		if (i < failing) {
+			assert(lookupfn(h, &ctx, "/test/leaf", 0) < 0 && !ctx);
+			continue;
+		}
 		assert(lookupfn(h, &ctx, "/test/leaf", 0) == 0);
 		assert(!strcmp(ctx, "system_u:object_r:test_t:s0"));
 		free(ctx);
@@ -138,7 +144,7 @@ int main(int argc, char **argv)
 	file = path;
 	unsigned cases = 0;
 	for (jit = 0; jit < 2; jit++) {
-		for (unsigned mode = 0; mode < 5; mode++) {
+		for (unsigned mode = 0; mode < 6; mode++) {
 			for (unsigned cycle = 0; cycle < 3; cycle++) {
 				memset(allocated, 0, sizeof(allocated));
 				memset(freed, 0, sizeof(freed));
@@ -151,7 +157,16 @@ int main(int argc, char **argv)
 					fprintf(stderr, "%s\n", dlerror());
 					abort();
 				}
-				if (mode) {
+				if (mode == 5) {
+					/*
+					 * The unloading thread is still alive:
+					 * the library frees what it owns.
+					 */
+					worker(NULL);
+					assert(allocated[0] == 1U &&
+					       allocated[0] == freed[0]);
+					assert(allocated[1] == 1U && !freed[1]);
+				} else if (mode) {
 					for (unsigned repeat = 0; repeat < 3;
 					     repeat++) {
 						pthread_t thread;
@@ -166,13 +181,16 @@ int main(int argc, char **argv)
 					       (mode == 2 || mode == 4));
 					assert(failures[1] ==
 					       (mode == 3 || mode == 4));
-					assert(allocated[0] ==
-					       (failures[0] ? 3U : 1U));
-					assert(allocated[1] == !failures[1]);
-					assert(allocated[0] - freed[0] ==
-					       !failures[0]);
-					assert(allocated[1] - freed[1] ==
-					       !failures[1]);
+					/*
+					 * One compile context per compiled
+					 * regex, freed by the call, and one
+					 * match context per thread, freed when
+					 * the thread exits.
+					 */
+					assert(allocated[0] == 3U &&
+					       allocated[0] == freed[0]);
+					assert(allocated[1] == 3U &&
+					       allocated[1] == freed[1]);
 				} else {
 					assert(!allocated[0] && !allocated[1]);
 				}
-- 
2.56.1

