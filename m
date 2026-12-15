Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.160.170
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797365401;
	b=q5noHvKWBSk+PoDLel/DUh5fi3cTt6lNGGaDncBqMwZTUTJsYx+xI1QCvvIu9o8H2KOP
	 uvd9wtmTdhjP/LUUCDFx/GnJFr/Fy4Tf50B4COcKObNvLZKyeiB0iccfBAKOUAmougjj4
	 GozQ+jBO6b/qTvq8vcqLgjK6Y9RLkM5eFnuMQ8vB8vZquX7rdayYxdPZCosrf0z4ozxX3
	 MOT9CHTXRRHBX+rP0+xbO9psUGyVb+ZP0p2VeSFozIcZrOycC9MEISx7v0GeD/cHgRSUa
	 HA54fQtpBTQ8iWChQMb6zjjWimltSkC0rj2cpXycj9odTm1gZT/sVnK6mxeHom5UMOA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797365401;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=n7Pi98UEk0B3hsF3/jH+yCKbdcprwzs4KP+8bg+zYV8=;
	b=cH4tSrWKYZGcdV8CkVr8eYDs4TaBf6mK4uKT3JjNe5xkKP99CPqHqE4880WJymdANK19
	 Gy/dwd0D1BsGx3uNC9KndQd5lJ+zXfc3FNRFa7Bmx1Mc50drhdaiHDdb0mxSFHCEEyo1B
	 mvpya7lk0wsQb7Levbssmf6LVYqhpqE8jbL8G2HE2909bnxVOclR587fsqP+JMMSc2FDl
	 Ba19zknZGq0B57XtMDnXAn0bhE6xVqIzoum5xuQOB/7HRBQOoR6J1lwSI60lsLNZX5lWU
	 1vPF4Sbr91Z42DdI3r2CmctJ0WgYqLwfFd0olpMX0wWwwVLKbgc6o3lBO/OsJjoGTUw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=dhqGzZlN;
	arc=none smtp.remote-ip=209.85.160.170
Received: from mail-qt1-f170.google.com (mail-qt1-f170.google.com [209.85.160.170])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4C31D606A31D
	for <selinux@vger.kernel.org>; Tue, 15 Dec 2026 20:10:01 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4C31D606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=dhqGzZlN
Received: by mail-qt1-f170.google.com with SMTP id d75a77b69052e-5365f9a04c5so11923041cf.1
        for <selinux@vger.kernel.org>; Tue, 15 Dec 2026 12:10:01 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797365400; x=1797970200; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=n7Pi98UEk0B3hsF3/jH+yCKbdcprwzs4KP+8bg+zYV8=;
        b=dhqGzZlNtKe2GJlCiI4jEg1k0gOQch+jqNf45c8n7nxkLF8dM/Ln5GfzqMJtmQunNs
         zc/7eC2tX1gLcveP4SKgOaPTF10A7UQzVqrs1YhmTMKL11DLGoCbB6heNX7yFd8/2mNq
         tWCR9nqj1fe2noM2UwurT6yaliwMrgi3UiTz05eydzESNJpFIPMg6DIIY+QOHL2199yV
         IGRtE5zkQdB9kiCMAzoP1XIRuKrhOWT4GgrkmklQnGtuVpJZpjxjucZErsc23qgHd7yO
         3s4/BHobTFvPSjmv1G1XEeRoCEJreuDHqkBTOsf0T5zpxyF/CDBVZ8qa1uYcO7jSMAJK
         4JWA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797365400; x=1797970200;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=n7Pi98UEk0B3hsF3/jH+yCKbdcprwzs4KP+8bg+zYV8=;
        b=F0B0kGD+AcxtTu94j1+tlknuOcAqDJOC5bc/A50tzlWoa4y3qs84tcvJ2K8aJaXI1F
         JR6RVhyO5zFJo0nH8ZAAPAzMZ03nml7gBczdWvRsL3Mqb90h1TK6VeNPoWWas7459kDD
         kqfD0yq0Xbee6odPtLu9hhOq1JkdoIQG9HTpCOVqpj2kdKgJY4U+o28ojj9TfF/Bbg7q
         kH/jLz4W2GtZODCZwaX1qiuvpXCFsUq7AQVKJQw0+/16MniDeCMeORe6x2grxuN7EOOC
         LRWBZ334puG3bfcnoMppuYFLPP9uzGxqvQJ5b1lqz7+BR2MCcZHhoM+NERT9e84ILmQ2
         9ojQ==
X-Gm-Message-State: AB4q+uGyZ1SBh7ZDsPIceltxLzjzzB5FOeqQS2DL1KNgQYj/Otbf/Fyp
	jh7OHo6mrFIstGqb+k9IylFSqnq1YggZmli0OXrR9fPssGjNlv/ZmS79eNAe1T8M
X-Gm-Gg: AZFdTZcCV5sQldwOAz2ZfR8pkxLwU5Y0ajHQuzOzi0lXZyVG48NfCCWfwRZq8dQTNf2
	OB5M+OI7C4T+v17We9RJUs8rrHy34WdlvO7PkX7Hch6/QCaD+JXuk3uPXZ3azGZVj8sxDOOivLs
	fVb3TBBLnvlIc0bV2Axk5gTt8UQb6v+F9cSykvYTyUcsOQsObpxB876foquQ68K91wEWuc6iWiJ
	xIsZOr/ZaTBAWvOV4Dv+wV0q4or+/uVKx1S/l2aR8GsF0vto1NlFPizvBALIPQmd+bBgJE/E6oF
	T1BEgIlYSy4trPVQ0cHmRUZD3bA+zsHRV5NHUijoO7UO8DbBjyjo8XGJy8ut80jLIAcwPBW5vit
	hCp5aOSSXIK6lseIxyLkv6kuEFcFT9F3BBA2ZgmwfIhKAzBHxP8TXPRrtYgMXqiofZVZAOuGRG+
	ROHnquwpdF4Zx7ZNHAmAHCv3xgW4tbsdt9FX8/0x2uvf9HGTxoTdfoPqJStkTMlzcK/1N/ksrH1
	uyrcqTTMI6KD4NBlQm02EzkrCLKDK8lAxro+wXrdzyffWzBeM5zduIj7iT+0ezVbo0gAl7mKx/N
	QZUD/UDLWMh8R1fA09NyxYMDCELeb4DcWm6pFeC233AZ7q5rHMqYVa7CP/SgQfiBjYAX23cEzmT
	NwmWQIojaMzdqPFmSdoTN7ShQpqRqRScG8s30L8NyJSelIW3YR6qmRzE6BSSqV6lv+8COB8tZMU
	c9ADmib0ngQln3u1kuROn2DUmrrj7KwIggt9P8AVYZ/VqKAoVu7MLnCP2moO+MEcx/oE/46JnK5
	8AHIRNKR01uo6HawA==
X-Received: by 2002:a05:620a:2993:b0:94c:b757:6255 with SMTP id af79cd13be357-94d47cf956bmr52152785a.53.1797365400053;
        Tue, 15 Dec 2026 12:10:00 -0800 (PST)
Received: from fedora (ec2-52-70-167-183.compute-1.amazonaws.com. [52.70.167.183])
        by smtp.gmail.com with ESMTPSA id af79cd13be357-94d3f26c51csm23112685a.36.2026.12.15.12.09.59
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 12:09:59 -0800 (PST)
From: Stephen Smalley <stephen.smalley.work@gmail.com>
To: selinux@vger.kernel.org
Cc: plautrba@redhat.com,
	omosnacek@gmail.com,
	jason@perfinion.com,
	jwcart2@gmail.com,
	cathy.hu@suse.com,
	Stephen Smalley <stephen.smalley.work@gmail.com>
Subject: [PATCH v3 10/42] libselinux: stop sharing PCRE2 contexts between threads
Date: Tue, 15 Dec 2026 15:09:05 -0500
Message-ID: <20261215200938.397364-10-stephen.smalley.work@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261215200938.397364-1-stephen.smalley.work@gmail.com>
References: <20261215200938.397364-1-stephen.smalley.work@gmail.com>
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
index b26f28178dfa..980f5c31e786 100644
--- a/libselinux/tests/.gitignore
+++ b/libselinux/tests/.gitignore
@@ -19,6 +19,7 @@ test-restorecon-digest
 /test-avc-lock-failure
 /test-descendant-oom
 /test-regex-context-lifetime
+/test-regex-context-exit
 /test-context-level
 /test-label-fallback
 /test-optional-files
diff --git a/libselinux/tests/Makefile b/libselinux/tests/Makefile
index 6a96a5f0bb53..e26fdecdac3a 100644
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
@@ -50,6 +50,7 @@ test: test-restorecon-digest test-restorecon-errors test-restorecon-errno test-r
 	./test-avc-lock-failure
 	./test-descendant-oom
 	./test-regex-context-lifetime ../src/libselinux.so.1
+	./test-regex-context-exit
 	./test-context-level
 	./test-avc-stale-locks
 	./test-check-access-unknown
@@ -70,6 +71,7 @@ clean:
 	rm -f test-regex-context-lifetime
 	rm -f test-avc-stale-locks
 	rm -f test-check-access-unknown
+	rm -f test-regex-context-exit
 
 test-restorecon-exclude: test_restorecon_exclude.c ../src/libselinux.a
 	$(CC) $(CPPFLAGS) $(CFLAGS) $(LDFLAGS) -o $@ $^ $(addprefix -Wl$(COMMA)--wrap=,$(EXCLUDE_WRAPS)) $(PCRE_LDLIBS) -ldl -pthread
@@ -137,3 +139,6 @@ test-descendant-oom: test_descendant_oom.c ../src/libselinux.a
 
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

