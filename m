Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.222.176
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798492116;
	b=XCK7c3SuYw3nFo1wHHCOzL/tNcLYSdI3rYO53v46npTOTlrNT32pNVQ73+UbK4cu0DKS
	 ZUrp383QC67YZ3vxaxdS4CS+ly672YpyzU2CdFn7jDY2MHmpIB3vc515W7mRXQPBt7auM
	 hNGbXV/0Y4hRZn9kOXL6707UlFPhF1I6N+630lmlt99z/w1k69wNw5B2RvzG7r928dqt8
	 CY0AXh6k51ktdQAcBYz6GWUehPbxc2Qfb5yKNmzu4Y2oR4/SuMyQGpDZ2f0Yry72LlK0B
	 y52X0YuGZtB39FV86A55d4LBoC9fiBzKOGlSXikDd65cyxIzfl5AWa/xxaV5e6Q4ffg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798492116;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=4JfixmNeiLJ4K4sdQtzYyycscYFzn8lPAwkLqb9+zc4=;
	b=4Z9ZyluDzIKFATQbjMCaY/7ow8h7OvCLzDXH8yZvYgqlVQVL/8hCqf4FElSYCupVG1p4
	 aaE7LlbPFXzp/LGEqlqTWi3ask8RpGb3aFxbCQqNQCuopq1zC0WF94C0vvRd1KScKtzyR
	 lgGGTS8+NSlbVrurjzz9VBqkdSGWZntBfOa2z+A2B02RMtpxX+DSw8Lw/MF3h51DGwOrP
	 mywETOFUIZt4nbLjEfhd62LjuvT+Z7AL1s7Gx3CLSC87/qWIQtUKKcwb4jfFRs0h6BEep
	 ELLDdsCkiFY674bMZP/+2byi4BXlxnTrrTYTJOkMoLN63na2yaaznyQ03WiDz95VfcQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=NVxeiLGX;
	arc=none smtp.remote-ip=209.85.222.176
Received: from mail-qk1-f176.google.com (mail-qk1-f176.google.com [209.85.222.176])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 99048606A684
	for <selinux@vger.kernel.org>; Mon, 28 Dec 2026 21:08:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 99048606A684
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=NVxeiLGX
Received: by mail-qk1-f176.google.com with SMTP id af79cd13be357-9545d18b1bdso622577785a.0
        for <selinux@vger.kernel.org>; Mon, 28 Dec 2026 13:08:35 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798492114; x=1799096914; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=4JfixmNeiLJ4K4sdQtzYyycscYFzn8lPAwkLqb9+zc4=;
        b=NVxeiLGXq6wJSC8RtgZXp8bvfR/N+1kVymd66YJ03S92xtrk5Oscm4uI5+CXnT4Jev
         Au0y8pZQMJ6NfUUGTetbQNgYYsedFX+SFoJrKVl+CNOMJlDUYT/xh/vSk13vXp07+9jY
         ZJuMFnsOVrL59opxbndScNX/SPgro9pA0+/WbrurWcpnpQgfqfnSeigm0B1JCxv6xP2A
         JUwrMJ3xR3Ko0lYl8sCP5av/aI7AGLXrF719ffeg/6t556Qi7cumZqvJHzGrow21zKJX
         kHnO0CrrRw0dbhJ5ft89Sxr1afC2goGtEPb9Hf/m8OijBJHlpI6Y0fcMAUflELSIavrr
         UHZA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798492114; x=1799096914;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=4JfixmNeiLJ4K4sdQtzYyycscYFzn8lPAwkLqb9+zc4=;
        b=iTIzcxb1qaPwli26x8EQTtNYgMth3BjZbTnONg5LUFC8UwdjAfK2cYhgmkMhW9LxPs
         XdJBY9tFt+L8VATb5gsFpnVPJQJBSKSdzHdzH69IGu4ARffv+IyVNNnpe2ddG8WEWib8
         lGsPtWzUMJIVfwE+HiIfJqgMnyjY9FYwhfO32/McAjZPClqpptqH1HX/EVxbaCx7dcEP
         cCcxNelxkkVXsJCyMh1FRj5k+Ry1F5pK5araprxEuLIXs4CP2SimFx3+Rzm9jrbVw4JO
         pmBGJhyiKdHvdZv4hzgcLmJksSWHvNpa0ZnDauuQFV6sManrNuqwPAG2KMFmwAIEF1tB
         qAKw==
X-Gm-Message-State: AB4q+uG4UVffG9SEWnVxN7fogQ7lG95gTju1WCzDxIrk97+uijXWKpop
	teUbLxr032GumWk9S2H4UHEQmAX5bYlt0vFB7e7E93RTxiN4VM2nM2hkR7XpcCr9
X-Gm-Gg: AZFdTZdanzJgAu9m+hE8pLBR0PQGtjtisCM5HFfa6vB1E2cPmZotl5EZKhA+eMhzFLP
	Bs4DwFsH6u+lBTmY8JI3xrl5dy5xB+xiTAkm6hfcwGFXxnrK/Hai7jFsb635l3tZdIz53yxh5zy
	zuJ3YgO2V/pdyQjAEeBGCYi7brA7sj4ejqecLqqE+PLGpClxRUZFxNM2b6mcU82/ysg3k+LUeln
	ZR2mZAsPCXKzm3Cfrt3VsoeTcSlczRVDdBBrvanwM7DwNv9UNzrI6eXQveZcQQoic/hNKKn9OXw
	70fcr+oBQ20vA9S43HhIhdNcRolZF7i9BXfGXw/9aEUyJetOwogy0F1jgfnA3I/arC1pOnCwIAe
	JbWbglxNFDrr21FYRul88tWqOdrtI2h4FB+QYgPd9banemCo4UHjQBFHNudgq2WkzcaPqrmpcAJ
	QkxDXHsTNy0kOty5MokmKss0WfWmEf3BTCtadbVcubQuJjCkcYeitfK/p5yVfPbylw3tt1fc1di
	6zRaci4otop/9hBfyqL7xZrdechRT5Ou/eDU0U0WSwEqDt5K4Epybg1TA1xQrbmg/HjDkN4dPhW
	DXzljX9SbT1cc0CIsDZXsX2oitHKIg+2bnMUtjFcAx9jyGeQIm0n6akcGdzCZwwCgwiQTGkpeVU
	TSmx+2pfAUCBkRSXJbEFvqYekGYvTxJdeOxSLKsxFHekdnCQqWAZSloY8Bqr075Lsvs6G3Ey3fg
	xelQSy0uKApcPbypuqZ2wTw0kvJ/2D97eshLiU9q4TYbiUc/cQgqrBosTT+ENEKT4G3LMZ
X-Received: by 2002:a05:620a:2699:b0:93f:309a:ba5 with SMTP id af79cd13be357-9562b364884mr3683699285a.47.1798492114557;
        Mon, 28 Dec 2026 13:08:34 -0800 (PST)
Received: from fedora (ec2-52-70-167-183.compute-1.amazonaws.com. [52.70.167.183])
        by smtp.gmail.com with ESMTPSA id af79cd13be357-951df9f7de6sm2206175685a.26.2026.12.28.13.08.34
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 28 Dec 2026 13:08:34 -0800 (PST)
From: Stephen Smalley <stephen.smalley.work@gmail.com>
To: selinux@vger.kernel.org
Cc: plautrba@redhat.com,
	omosnacek@gmail.com,
	jason@perfinion.com,
	jwcart2@gmail.com,
	cathy.hu@suse.com,
	Stephen Smalley <stephen.smalley.work@gmail.com>
Subject: [PATCH 141/423] libselinux: matchpathcon -V: verify against the file given with -f
Date: Mon, 28 Dec 2026 16:01:32 -0500
Message-ID: <20261228210648.3758819-141-stephen.smalley.work@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261228210648.3758819-1-stephen.smalley.work@gmail.com>
References: <20261228210648.3758819-1-stephen.smalley.work@gmail.com>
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

matchpathcon -V -f FILE prints the context that FILE has for a path,
but decides between "verified" and "has context ..., should be ..."
by the installed file contexts:

    $ matchpathcon -V -f draft_contexts /srv/app
    /srv/app has context system_u:object_r:draft_t:s0, should be
    system_u:object_r:draft_t:s0

and fails with "No such file or directory" when no file contexts are
installed.

Since the utility looks paths up with selabel_lookup(), -f and -p
only configure its own handle.  The verdict comes from
selinux_file_context_verify(), which uses the handle of the
matchpathcon interface, and that is opened on the default files.
Open it with the same file and prefix before verifying.

Fixes: d23342a9de2c ("libselinux: convert matchpathcon to selabel_lookup()")
Reference: ANT-2026-RT16TOZ3
Signed-off-by: Stephen Smalley <stephen.smalley.work@gmail.com>
---
 libselinux/tests/.gitignore                 |   1 +
 libselinux/tests/Makefile                   |   6 +
 libselinux/tests/test_matchpathcon_verify.c | 171 ++++++++++++++++++++
 libselinux/utils/matchpathcon.c             |  10 ++
 4 files changed, 188 insertions(+)
 create mode 100644 libselinux/tests/test_matchpathcon_verify.c

diff --git a/libselinux/tests/.gitignore b/libselinux/tests/.gitignore
index afc5e81ee145..a04f45e3f5bc 100644
--- a/libselinux/tests/.gitignore
+++ b/libselinux/tests/.gitignore
@@ -49,3 +49,4 @@ test-restorecon-digest
 /test-label-init-failure
 /test-compare-order
 /test-validate-lifetime
+/test-matchpathcon-verify
diff --git a/libselinux/tests/Makefile b/libselinux/tests/Makefile
index b0ffab6db300..f470e608b90a 100644
--- a/libselinux/tests/Makefile
+++ b/libselinux/tests/Makefile
@@ -79,6 +79,7 @@ test: test-restorecon-digest test-restorecon-errors test-restorecon-errno test-r
 	./test-label-init-failure
 	./test-compare-order ../utils/sefcontext_compile
 	./test-validate-lifetime
+	./test-matchpathcon-verify
 
 clean:
 	rm -f test-avc-open-setenforce
@@ -120,6 +121,7 @@ clean:
 	rm -f test-restorecon-foreign-proc
 	rm -f test-compare-order
 	rm -f test-validate-lifetime
+	rm -f test-matchpathcon-verify
 	rm -f test-label-init-failure
 
 test-restorecon-exclude: test_restorecon_exclude.c ../src/libselinux.a
@@ -275,3 +277,7 @@ test-compare-order: test_compare_order.c ../src/libselinux.a
 test: test-validate-lifetime
 test-validate-lifetime: test_validate_lifetime.c ../src/libselinux.a
 	$(CC) $(CPPFLAGS) $(CFLAGS) $(LDFLAGS) -o $@ $^ $(PCRE_LDLIBS) -ldl -pthread
+
+test: test-matchpathcon-verify
+test-matchpathcon-verify: test_matchpathcon_verify.c ../utils/matchpathcon.c ../src/libselinux.a
+	$(CC) $(CPPFLAGS) $(CFLAGS) $(LDFLAGS) -o $@ $< ../src/libselinux.a -Wl,--wrap=lgetxattr,--wrap=security_canonicalize_context_raw $(PCRE_LDLIBS) -ldl -pthread
diff --git a/libselinux/tests/test_matchpathcon_verify.c b/libselinux/tests/test_matchpathcon_verify.c
new file mode 100644
index 000000000000..1d93d7c6b6f1
--- /dev/null
+++ b/libselinux/tests/test_matchpathcon_verify.c
@@ -0,0 +1,171 @@
+/*
+ * With -V, matchpathcon has to judge a label by the file contexts that -f and
+ * -p select, the same ones it quotes after "should be", not the installed ones.
+ */
+#define _GNU_SOURCE
+#undef NDEBUG
+#include <assert.h>
+#include <sys/wait.h>
+
+int matchpathcon_main(int argc, char **argv);
+#define main matchpathcon_main
+#include "../utils/matchpathcon.c"
+#undef main
+
+#define DRAFT "system_u:object_r:draft_t:s0"
+#define INSTALLED "system_u:object_r:installed_t:s0"
+
+static char arg0[] = "matchpathcon", opt_P[] = "-P", opt_f[] = "-f",
+	    opt_p[] = "-p", opt_V[] = "-NV", opt_Vq[] = "-Vq";
+static unsigned cases;
+
+ssize_t __wrap_lgetxattr(const char *path, const char *name, void *value,
+			 size_t size);
+int __wrap_security_canonicalize_context_raw(const char *con, char **canoncon);
+
+/* A file called "draft" carries the draft label, any other the installed. */
+ssize_t __wrap_lgetxattr(const char *path, const char *name, void *value,
+			 size_t size)
+{
+	const char *base = strrchr(path, '/');
+	const char *con = strcmp(base, "/draft") ? INSTALLED : DRAFT;
+
+	assert(!strcmp(name, "security.selinux") && size > strlen(con));
+	strcpy(value, con);
+	return strlen(con) + 1;
+}
+
+/* No policy knows these contexts, so do not ask the kernel about them. */
+int __wrap_security_canonicalize_context_raw(const char *con, char **canoncon)
+{
+	*canoncon = strdup(con);
+	return *canoncon ? 0 : -1;
+}
+
+static void put(const char *path, const char *text)
+{
+	FILE *fp = fopen(path, "we");
+
+	assert(fp);
+	assert(fputs(text, fp) >= 0 && fclose(fp) == 0);
+}
+
+/* Run in a child: the handle inside the library outlives a call of main. */
+static void check(char **argv, int expected_status, const char *expected)
+{
+	char out[4 * PATH_MAX];
+	size_t len = 0;
+	ssize_t n;
+	int argc, fds[2], status;
+	pid_t pid;
+
+	for (argc = 0; argv[argc]; argc++) {
+	}
+	assert(pipe(fds) == 0);
+	pid = fork();
+	assert(pid >= 0);
+	if (!pid) {
+		assert(dup2(fds[1], STDOUT_FILENO) == STDOUT_FILENO);
+		exit(matchpathcon_main(argc, argv));
+	}
+	close(fds[1]);
+	while ((n = read(fds[0], out + len, sizeof(out) - 1 - len)) > 0)
+		len += n;
+	assert(n == 0);
+	out[len] = '\0';
+	close(fds[0]);
+	assert(waitpid(pid, &status, 0) == pid && WIFEXITED(status));
+	if (WEXITSTATUS(status) != expected_status || strcmp(out, expected)) {
+		fprintf(stderr, "case %u: status %d, output:\n%s", cases + 1,
+			WEXITSTATUS(status), out);
+		abort();
+	}
+	cases++;
+}
+
+int main(void)
+{
+	char template[] = "/tmp/selinux-matchpathcon-verify-XXXXXX";
+	char other[] = "/selinux-matchpathcon-other", rules[PATH_MAX];
+	char *tmp, *contexts, *files, *installed_fc, *draft_fc, *draft;
+	char *installed, *top, *expected;
+
+	assert(mkdtemp(template));
+	/* The verdict is looked up under the path with symlinks resolved. */
+	tmp = realpath(template, NULL);
+	assert(tmp);
+	top = strndup(tmp, strchr(tmp + 1, '/') - tmp);
+	assert(top);
+	assert(asprintf(&contexts, "%s/contexts", tmp) > 0);
+	assert(asprintf(&files, "%s/files", contexts) > 0);
+	assert(asprintf(&installed_fc, "%s/file_contexts", files) > 0);
+	assert(asprintf(&draft_fc, "%s/draft_file_contexts", tmp) > 0);
+	assert(asprintf(&draft, "%s/draft", tmp) > 0);
+	assert(asprintf(&installed, "%s/installed", tmp) > 0);
+	assert(mkdir(contexts, 0700) == 0 && mkdir(files, 0700) == 0);
+	snprintf(rules, sizeof(rules), "%s/.*\t" INSTALLED "\n", top);
+	put(installed_fc, rules);
+	snprintf(rules, sizeof(rules), "%s/.*\t" DRAFT "\n", top);
+	put(draft_fc, rules);
+	put(draft, "");
+	put(installed, "");
+
+	/* no -f: the file contexts of the policy root give the verdict */
+	assert(asprintf(&expected,
+			"%s has context " DRAFT ", should be " INSTALLED "\n"
+			"%s verified.\n",
+			draft, installed) > 0);
+	check((char *[]){ arg0, opt_P, tmp, opt_V, draft, installed, NULL }, 1,
+	      expected);
+	free(expected);
+
+	/* -f: the named file gives the verdict, wherever the option stands */
+	assert(asprintf(&expected,
+			"%s verified.\n"
+			"%s has context " INSTALLED ", should be " DRAFT "\n",
+			draft, installed) > 0);
+	check((char *[]){ arg0, opt_P, tmp, opt_f, draft_fc, opt_V, draft,
+			  installed, NULL },
+	      1, expected);
+	check((char *[]){ arg0, opt_V, opt_f, draft_fc, opt_P, tmp, draft,
+			  installed, NULL },
+	      1, expected);
+	check((char *[]){ arg0, opt_P, tmp, opt_f, draft_fc, opt_p, top, opt_V,
+			  draft, installed, NULL },
+	      1, expected);
+	check((char *[]){ arg0, opt_P, tmp, opt_f, draft_fc, opt_Vq, draft,
+			  NULL },
+	      0, "");
+	check((char *[]){ arg0, opt_P, tmp, opt_f, draft_fc, opt_Vq, installed,
+			  NULL },
+	      1, "");
+
+	/* -p: an entry that lies outside the prefix gives no verdict either */
+	check((char *[]){ arg0, opt_P, tmp, opt_p, top, opt_Vq, installed,
+			  NULL },
+	      0, "");
+	check((char *[]){ arg0, opt_P, tmp, opt_p, other, opt_Vq, installed,
+			  NULL },
+	      1, "");
+
+	/* -f: the policy root does not have to hold file contexts at all */
+	assert(unlink(installed_fc) == 0);
+	check((char *[]){ arg0, opt_P, tmp, opt_f, draft_fc, opt_V, draft,
+			  installed, NULL },
+	      1, expected);
+	free(expected);
+
+	assert(unlink(draft_fc) == 0 && unlink(draft) == 0 &&
+	       unlink(installed) == 0);
+	assert(rmdir(files) == 0 && rmdir(contexts) == 0 && rmdir(tmp) == 0);
+	free(installed);
+	free(draft);
+	free(draft_fc);
+	free(installed_fc);
+	free(files);
+	free(contexts);
+	free(top);
+	free(tmp);
+	printf("matchpathcon -V: %u cases passed\n", cases);
+	return 0;
+}
diff --git a/libselinux/utils/matchpathcon.c b/libselinux/utils/matchpathcon.c
index ebf3c94d11d6..0539b2d764f5 100644
--- a/libselinux/utils/matchpathcon.c
+++ b/libselinux/utils/matchpathcon.c
@@ -138,6 +138,16 @@ int main(int argc, char **argv)
 			strerror(errno));
 		return -1;
 	}
+	/* The -V verdict is given by the handle the library keeps itself. */
+	if (verify &&
+	    matchpathcon_init_prefix(options[SELABEL_OPT_PATH].value,
+				     options[SELABEL_OPT_SUBSET].value) < 0) {
+		fprintf(stderr,
+			"Error while opening file contexts database: %s\n",
+			strerror(errno));
+		selabel_close(hnd);
+		return -1;
+	}
 	for (i = optind; i < argc; i++) {
 		int rc, mode = 0;
 		struct stat buf;
-- 
2.56.1

