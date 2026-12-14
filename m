Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.160.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797276837;
	b=Vn3nou3mut+Bfq9vUYrakOexkOcbDoAzdY3rs9kH+WmaPM8bD5tHiQpqbNYC7Kw8fJv3
	 JqHY/M0iH7+vukb53agkb/4kiaYGVjZtRrs4jypmMKQpTLP/AwQ6gb9+itw9ii+B9cddn
	 GGEMtuUmvpf94wrfHmzoGQBmdptrQEFvag5a52JMREPC5Y0vP/4AjsTVRLI+F40LNQEMA
	 m0jlT75hllcrjOwqn/WhZbH/DcYSjYOKRvvNB4u8XY2nTEAHRwlC2+4pQr40HvKqpvVa4
	 dbdgN2YvbmrcynmiqX7nuy/dWZQ1LYNvXY6xjHdDnEOfcHdCPwt8vyka0Ah4C4xTWZw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797276837;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=sMnyzaLj7K9qTChvSR1tOmg3fbugm1m7u/jnz5Aj8+g=;
	b=q+Z3XncjPJWMGCy1TbwPvQB9x7CsAw8bf87NecnO3rzuLPqm+zsQcEVMYdM4Q6vMfP0S
	 ITcdbsx5Zx6Odq34SgXz4sj2YKjVokihUw7O8j4z6otkBmzj++byZUsr2BPfpSZypHS6I
	 26Y4gwINv/ZQH1SDa8C8n2fcnahqLLCikSotoyR7up61LvnyloP1tzkM8AqPwhWh9/coq
	 RY4Cw3P0jIcG4hwxOSSiMTmojj+F+r8VUJtZ+DxSifZobpaqwop9NsoIIULRdaTez68WR
	 qZrjvNMA5JCGKQ0eYpogaVQVoAcUzZ17+aiqGyuqeHUn3y+c6pU4YP4efvwI76EkWrQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=FjZ7vVCg;
	arc=none smtp.remote-ip=209.85.160.172
Received: from mail-qt1-f172.google.com (mail-qt1-f172.google.com [209.85.160.172])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D8661606A334
	for <selinux@vger.kernel.org>; Mon, 14 Dec 2026 19:33:56 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D8661606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=FjZ7vVCg
Received: by mail-qt1-f172.google.com with SMTP id d75a77b69052e-55f19d45cf4so20211461cf.0
        for <selinux@vger.kernel.org>; Mon, 14 Dec 2026 11:33:56 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797276836; x=1797881636; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=sMnyzaLj7K9qTChvSR1tOmg3fbugm1m7u/jnz5Aj8+g=;
        b=FjZ7vVCgRFkSU6/in+yAmgb+X40ufBApIGY2q06gPxdFLQZN43j+JcHeEueVLL3GTp
         60/7+RagBvGv2Koi+UvwOXyHtYRyUdbSX9/l+LF7O0fAC8IBt8k5B9jR4w0AlvTOrjuM
         5irCyR61JTDDybj90LzYAnHRP1Bnh5m8RIYUVWD5SphSx03+EUy/BG4L2mUGgBfX7L1v
         f0Oaz18naL/uhI9CWbBVajKjUtLwVWMz0hv2ZC+rjldi6snEBd3gy3fT5p95VGJmqJaB
         zBiKYgPEZ5Iyx9axBzKKs1zSu8VM4ztDg37mEkTSi74z5xpAudt4sdcH0w+A555aS8N7
         7oxw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797276836; x=1797881636;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=sMnyzaLj7K9qTChvSR1tOmg3fbugm1m7u/jnz5Aj8+g=;
        b=ucyrM5H66QLGa6jli3BcGfoWsGdE88Tu9n8SLCdc+xy8j53lniPT8rOyBSQuIp2uNN
         vPqFQjP6VwaKOrVNuOGKiNpg66X96KNsrQQlCwHuaOzSbKWuoIzITKBafjPsQ5assEgK
         /iD6hnzyiPG3iZdcW7z3QivltcZHNDBXrieGakPYkmKd+PZ0+8pCGksa25xNUi7KGjUh
         IrcK5T0zn6U6V89bJNGbTwGm1tKVFqhzaMOY2hMpapAtFMc98N1E4siiQuHT9IcXCzgo
         XFtG6mS0zCNM/uTV0zit6Mk+JbVs8ut219baoG/DqEdH/6NsUgZvlkYVh1gw21zvY/90
         MCQg==
X-Gm-Message-State: APuU4Z9QAVm0VkCvaDntsxkVJWgIkpgAnsMuHbO4PUgbkxEPuvb38Ig4
	WME4HtvJSRHDiAHRC8xO9QxaDKauN1G+ErbRnxNeCD5m2k8S7pqBCptUaBF2vIvs
X-Gm-Gg: AZFdTZenbnliNlWaBexuT7amniK6KX3wZuRcoHaXIpFBjWeBbg1h/1NXGHSGeLrORAb
	2bqAMJOSmH6isU5X2fvE2tlrA25RI5+qI/zzpQ3wWssNSHnGm4Zr+KpAUZPwHbGiuWRE/JoW3cI
	uyjQgd0oYFGXg2tw7b+EyODfR6ArlIbh10UuwQUF00ai3wgHo3u/mednFqO5iPS6A/YSpOPyEom
	HbVClUViSPdmYfBsLmMSJjqOK4iiRgno08T6LPSWvr+0rookOf+MgMHMIrQsJQMdgW90OtpSf1J
	x8T+U+idpwSHpEcVT8W2NFVQCcymsry99A+oik4fQQuxIvEPjYH5R46tehvOMACpt1DVA3iehf2
	zZQ/GjsSZCATyP9M2eC7cvXDo3Cew14+iCwmVGx+QYH3pUkJGQQMNBQDK74/ULuoK8jpqizsJ6/
	0Jooweu80HcUPtY+S4TnnnPJxrOidS71VMXeeYcfY7eMwzSnn/sP7D/I7af1Ww/robg/TAk5/Q6
	wpfwVsw6e8dybxFltBIBVQ2snVZgaMPOyFqM1zx1R+OaxK7t/SbgwEzxFPFalkyvG3Np96ZRm+R
	i6jLp1My1Ng4WhbPTuOBU6pXLg0de4paZ3P7BYQSKUbSps9JSI3a9t6X+MbbmDwfDbZq1iVTxku
	kS18gLJlKUspYqr+/36Z+GTyDREMr2/ZcrZNmY5jP6xfxOH9kfDTQqaoYkil/iHHPYcv4r0dmTd
	a9tee0WotWJYbCBVvbuxo48j5NSz3Mmbb5xl91J/ve5Qnr/SXtbT5cIIEd2wzH2vbXVhUb
X-Received: by 2002:ac8:5f8d:0:b0:55d:2e60:886c with SMTP id d75a77b69052e-5602fdffa7bmr1043271cf.16.1797276835751;
        Mon, 14 Dec 2026 11:33:55 -0800 (PST)
Received: from fedora (ec2-52-70-167-183.compute-1.amazonaws.com. [52.70.167.183])
        by smtp.gmail.com with ESMTPSA id d75a77b69052e-55f2a4e198esm47996151cf.3.2026.12.14.11.33.55
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 11:33:55 -0800 (PST)
From: Stephen Smalley <stephen.smalley.work@gmail.com>
To: selinux@vger.kernel.org
Cc: Stephen Smalley <stephen.smalley.work@gmail.com>
Subject: [RFC PATCH v2 10/33] libsemanage: canonicalize homes below the default home roots
Date: Mon, 14 Dec 2026 14:32:29 -0500
Message-ID: <20261214193253.234257-10-stephen.smalley.work@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261214193253.234257-1-stephen.smalley.work@gmail.com>
References: <20261214193253.234257-1-stephen.smalley.work@gmail.com>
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

canonicalize_homedir_list() substitutes each default home root (the
useradd HOME= setting, the libuser LU_HOMEDIRECTORY setting, /home and
/export/home) as a path of its own. But a root stands for the home
directories below it too, and a substitution rule need not treat the
two alike: one whose source ends in a wildcard, such as "/srv/* /home",
rewrites the paths below /srv/team but not /srv/team itself. With
HOME=/srv/team, semodule -B then writes file_contexts.homedirs entries
only for /srv/team/[^/]+, while libselinux looks those homes up under
/home. Home files fall through to the catch-all label and lose their
type, SELinux user and MLS level.

Also canonicalize ROOT/%{USERNAME}, the home of any user without a rule
of their own, for each root, and add the parent of the result to the
list, with the same relative and root-level guards that f92613ac1bae
applies to passwd homes. The root itself stays in the list, because the
directory is still looked up by that path. The output is unchanged when
no rule applies, or when a literal rule rewrites the root and the homes
alike.

Remove the trailing slashes that a rule target may leave, before and
after taking the parent, in a helper home_to_root(): with the target
"/canonical/" the homes become /canonical//%{USERNAME}, whose root is
/canonical, and with "//" the root would be "/", which is left out.

Add a standalone regression test that runs the default roots through
literal, wildcard and two-stage rules and targets with trailing
slashes. It fails without this fix. libselinux applies a target with a
trailing slash literally, so /srv/team/alice is looked up as
/canonical//alice and is still not labeled as a home; that is a matter
of the lookup, not of the entries written here.

Fixes: ff54a2d3cdca ("libsemanage/genhomedircon: apply path substitution rules to home directories")
Reference: ANT-2026-7L2QO5JV
Signed-off-by: Stephen Smalley <stephen.smalley.work@gmail.com>
---
 libsemanage/src/genhomedircon.c               |  70 ++++--
 libsemanage/tests/.gitignore                  |   1 +
 libsemanage/tests/Makefile                    |   8 +-
 .../test_genhomedircon_default_root.c         | 235 ++++++++++++++++++
 4 files changed, 298 insertions(+), 16 deletions(-)
 create mode 100644 libsemanage/tests/regression/test_genhomedircon_default_root.c

diff --git a/libsemanage/src/genhomedircon.c b/libsemanage/src/genhomedircon.c
index c53b650d4a1d..c26aaa4fc95e 100644
--- a/libsemanage/src/genhomedircon.c
+++ b/libsemanage/src/genhomedircon.c
@@ -199,32 +199,70 @@ static int ignore(const char *homedir)
 	return 0;
 }
 
-/* Canonicalize every entry of a home directory list in place.  Since
- * canonicalization may make entries collide (e.g. when the useradd and
- * libuser defaults resolve to the same directory), the list is rebuilt
- * without duplicates, preserving its order. */
+/* Turn the canonical home directory of a user, in place, into the home
+ * root that holds it, without trailing slashes, which a rule target may
+ * add.  Returns false if the home is not an absolute path or its root
+ * would be "/". */
+static bool home_to_root(char *home)
+{
+	size_t len = strlen(home);
+
+	while (len > 1 && home[len - 1] == '/')
+		home[--len] = '\0';
+	if (home[0] != '/' || semanage_str_count(home, '/') <= 1)
+		return false;
+	semanage_rtrim(home, '/');
+	len = strlen(home);
+	while (len > 1 && home[len - 1] == '/')
+		home[--len] = '\0';
+	return len > 1;
+}
+
+/* Canonicalize every entry of a home directory list.  An entry stands
+ * for the directory itself and for the home directories below it, and
+ * a substitution rule need not treat the two alike: one whose source
+ * ends in a wildcard rewrites the paths below a directory, but not the
+ * directory.  So a home directory below the entry is canonicalized as
+ * well and its parent is added to the list, as is done for the home
+ * directories of the passwd entries.  Since canonicalization may make
+ * entries collide (e.g. when the useradd and libuser defaults resolve
+ * to the same directory), the list is rebuilt without duplicates,
+ * preserving its order. */
 static int canonicalize_homedir_list(genhomedircon_settings_t *s,
 				     semanage_list_t **list)
 {
 	semanage_list_t *canonical = NULL, *h, *prev = NULL, *next;
+	char *newpath = NULL, *home = NULL;
 
+	/* semanage_list_push() skips duplicates but prepends, so the
+	 * rebuilt list has to be reversed afterwards */
 	for (h = *list; h; h = h->next) {
-		char *newpath = NULL;
-
 		if (semanage_path_subs_canonicalize(s->local_subs, s->dist_subs,
 						    h->data, &newpath) < 0)
 			goto err;
-		if (newpath) {
-			free(h->data);
-			h->data = newpath;
+		if (semanage_list_push(&canonical, newpath ? newpath : h->data))
+			goto err;
+		free(newpath);
+		newpath = NULL;
+
+		/* The user name placeholder of the templates is a single
+		 * path component that no rule names, so this is the home
+		 * directory of any user without a rule of their own. */
+		if (asprintf(&home, "%s/%s", h->data, TEMPLATE_USERNAME) < 0) {
+			home = NULL;
+			goto err;
 		}
-	}
-
-	/* semanage_list_push() skips duplicates but prepends, so the
-	 * rebuilt list has to be reversed afterwards */
-	for (h = *list; h; h = h->next) {
-		if (semanage_list_push(&canonical, h->data))
+		if (semanage_path_subs_canonicalize(s->local_subs, s->dist_subs,
+						    home, &newpath) < 0)
 			goto err;
+		if (newpath && home_to_root(newpath)) {
+			if (semanage_list_push(&canonical, newpath))
+				goto err;
+		}
+		free(newpath);
+		newpath = NULL;
+		free(home);
+		home = NULL;
 	}
 
 	h = canonical;
@@ -241,6 +279,8 @@ static int canonicalize_homedir_list(genhomedircon_settings_t *s,
 	return STATUS_SUCCESS;
 
 err:
+	free(newpath);
+	free(home);
 	semanage_list_destroy(&canonical);
 	return STATUS_ERR;
 }
diff --git a/libsemanage/tests/.gitignore b/libsemanage/tests/.gitignore
index 77596f7b21ec..c4a673974b14 100644
--- a/libsemanage/tests/.gitignore
+++ b/libsemanage/tests/.gitignore
@@ -8,3 +8,4 @@ test-ro-store-policydb
 test-read-lock-release
 /test-ro-store-clear
 test-genhomedircon-user-home
+test-genhomedircon-default-root
diff --git a/libsemanage/tests/Makefile b/libsemanage/tests/Makefile
index 869118b34537..81231b2d0b6d 100644
--- a/libsemanage/tests/Makefile
+++ b/libsemanage/tests/Makefile
@@ -28,8 +28,9 @@ clean distclean:
 	rm -f test-install-stale-disabled
 	rm -f test-ro-store-clear
 	rm -f test-genhomedircon-user-home
+	rm -f test-genhomedircon-default-root
 
-test: all test-genhomedircon-parent test-ro-store-policydb test-read-lock-release test-install-stale-disabled test-ro-store-clear test-genhomedircon-user-home
+test: all test-genhomedircon-parent test-ro-store-policydb test-read-lock-release test-install-stale-disabled test-ro-store-clear test-genhomedircon-user-home test-genhomedircon-default-root
 	./$(EXECUTABLE)
 	./test-config-empty
 	./test-genhomedircon-parent
@@ -39,6 +40,7 @@ test: all test-genhomedircon-parent test-ro-store-policydb test-read-lock-releas
 	./test-install-stale-disabled
 	./test-ro-store-clear
 	./test-genhomedircon-user-home
+	./test-genhomedircon-default-root
 
 test-config-empty: regression/test_config_empty.c ../src/libsemanage.a
 	$(CC) $(CFLAGS) $(LDFLAGS) -o $@ $^ -Wl,--wrap=strdup $(LDLIBS)
@@ -66,6 +68,10 @@ test-ro-store-clear: regression/test_ro_store_clear.c ../src/libsemanage.a
 test-genhomedircon-user-home: regression/test_genhomedircon_user_home.c ../src/genhomedircon.c ../src/libsemanage.a
 	$(CC) $(CPPFLAGS) $(CFLAGS) -D_GNU_SOURCE -ffunction-sections -fdata-sections $(LDFLAGS) -Wl,--gc-sections -o $@ $< ../src/libsemanage.a -Wl,--wrap=getpwnam_r $(LDLIBS)
 
+DEFAULT_ROOT_WRAPS = semanage_findval sepol_context_check stat asprintf
+test-genhomedircon-default-root: regression/test_genhomedircon_default_root.c ../src/genhomedircon.c ../src/path_subs.c ../src/libsemanage.a
+	$(CC) $(CPPFLAGS) $(CFLAGS) -D_GNU_SOURCE -ffunction-sections -fdata-sections $(LDFLAGS) -Wl,--gc-sections -o $@ $< ../src/path_subs.c ../src/libsemanage.a $(addprefix -Wl$(COMMA)--wrap=,$(DEFAULT_ROOT_WRAPS)) $(LDLIBS)
+
 # Requires SWIG, Python development headers and the built shared library.
 PYTHON ?= python3
 .PHONY: test-python-module-buffer
diff --git a/libsemanage/tests/regression/test_genhomedircon_default_root.c b/libsemanage/tests/regression/test_genhomedircon_default_root.c
new file mode 100644
index 000000000000..c6678a8fad4b
--- /dev/null
+++ b/libsemanage/tests/regression/test_genhomedircon_default_root.c
@@ -0,0 +1,235 @@
+/* SPDX-License-Identifier: CC0-1.0 */
+/*
+ * The default home roots (useradd, libuser) stand for the home
+ * directories below them.  A substitution rule may rewrite those without
+ * rewriting the root itself, e.g. one whose source ends in a wildcard.
+ * The generated home root list must then name the directory that
+ * libselinux looks the homes up in.
+ */
+#ifndef _GNU_SOURCE
+#define _GNU_SOURCE
+#endif
+#undef NDEBUG
+#include <assert.h>
+#include <stdarg.h>
+#ifndef GENERATOR_SOURCE
+#define GENERATOR_SOURCE "../../src/genhomedircon.c"
+#endif
+#include GENERATOR_SOURCE
+#include <selinux/label.h>
+
+#define MAX_ROOTS 3
+
+static const char *default_root;
+static unsigned fail_at, asprintf_calls, failures;
+
+char *__wrap_semanage_findval(const char *file, const char *key,
+			      const char *sep);
+char *__wrap_semanage_findval(const char *file, const char *key,
+			      const char *sep)
+{
+	(void)file;
+	(void)sep;
+	return !strcmp(key, "HOME") ? strdup(default_root) : NULL;
+}
+
+int __wrap_stat(const char *path, struct stat *sb);
+int __real_stat(const char *path, struct stat *sb);
+int __wrap_stat(const char *path, struct stat *sb)
+{
+	if (!strcmp(path, PATH_EXPORT_HOME)) {
+		errno = ENOENT;
+		return -1;
+	}
+	return __real_stat(path, sb);
+}
+
+int __wrap_sepol_context_check(sepol_handle_t *sh, const sepol_policydb_t *p,
+			       const sepol_context_t *c);
+int __wrap_sepol_context_check(sepol_handle_t *sh, const sepol_policydb_t *p,
+			       const sepol_context_t *c)
+{
+	(void)sh;
+	(void)p;
+	(void)c;
+	return 0;
+}
+
+int __wrap_asprintf(char **out, const char *fmt, ...)
+	__attribute__((format(printf, 2, 3)));
+int __wrap_asprintf(char **out, const char *fmt, ...)
+{
+	va_list ap;
+	int rc;
+
+	if (++asprintf_calls == fail_at) {
+		failures++;
+		errno = ENOMEM;
+		return -1;
+	}
+	va_start(ap, fmt);
+	rc = vasprintf(out, fmt, ap);
+	va_end(ap);
+	return rc;
+}
+
+static void put(const char *path, const char *text)
+{
+	FILE *fp = fopen(path, "we");
+	assert(fp && fputs(text, fp) >= 0 && fclose(fp) == 0);
+}
+
+/* Write the home root entries for "homes" to "fc" and tell whether
+ * libselinux, with the substitution files next to "fc", finds the
+ * file of a user below the default root among them. */
+static bool user_file_is_labeled(genhomedircon_settings_t *s,
+				 semanage_list_t *homes, const char *fc)
+{
+	char template[] =
+		"HOME_ROOT/[^/]+/ssh_key system_u:object_r:ssh_home_t:s0";
+	semanage_list_t tpl = { .data = template };
+	struct selinux_opt opt = { SELABEL_OPT_PATH, fc };
+	struct selabel_handle *labels;
+	char key[256], *context = NULL;
+	bool labeled;
+	FILE *fp;
+
+	fp = fopen(fc, "we");
+	assert(fp);
+	for (semanage_list_t *h = homes; h; h = h->next)
+		assert(write_home_root_context(s, fp, &tpl, h->data) ==
+		       STATUS_SUCCESS);
+	assert(fclose(fp) == 0);
+
+	labels = selabel_open(SELABEL_CTX_FILE, &opt, 1);
+	assert(labels);
+	snprintf(key, sizeof(key), "%s/alice/ssh_key", default_root);
+	labeled = selabel_lookup_raw(labels, &context, key, S_IFREG) == 0;
+	assert(!labeled || strstr(context, ":ssh_home_t:"));
+	free(context);
+	selabel_close(labels);
+	assert(unlink(fc) == 0);
+	return labeled;
+}
+
+int main(void)
+{
+	const struct {
+		const char *root, *local, *dist, *roots[MAX_ROOTS];
+		bool labeled;
+	} scenarios[] = {
+		/* no rule, and a rule for the root and all below it */
+		{ "/srv/team", "", "", { "/srv/team" }, true },
+		{ "/srv/team",
+		  "",
+		  "/srv/team /canonical\n",
+		  { "/canonical" },
+		  true },
+		/* a rule for what is below the root only */
+		{ "/srv/team",
+		  "",
+		  "/srv/* /canonical\n",
+		  { "/srv/team", "/canonical" },
+		  true },
+		{ "/srv/team",
+		  "/srv/* /canonical\n",
+		  "",
+		  { "/srv/team", "/canonical" },
+		  true },
+		{ "/srv/team",
+		  "/srv/* /middle\n",
+		  "/middle /canonical\n",
+		  { "/srv/team", "/canonical" },
+		  true },
+		/* the last matching rule wins, for each of the two */
+		{ "/srv/team",
+		  "",
+		  "/srv/* /canonical\n/srv/team /special\n",
+		  { "/special" },
+		  true },
+		{ "/srv/team",
+		  "",
+		  "/srv/team /special\n/srv/* /canonical\n",
+		  { "/special", "/canonical" },
+		  true },
+		/* a rule for one user is not one for the homes of the root */
+		{ "/srv/team",
+		  "",
+		  "/srv/team/bob /canonical/bob\n",
+		  { "/srv/team" },
+		  true },
+		/* homes directly below "/" and relative homes are left out */
+		{ "/srv/team", "", "/srv/* /\n", { "/srv/team" }, false },
+		{ "/srv/team", "", "/srv/* relative\n", { "/srv/team" }, false },
+		/* a target with trailing slashes gives the same root as
+		 * without them, and never "/"; libselinux substitutes such
+		 * a target to /canonical//alice, which no entry matches */
+		{ "/srv/team",
+		  "",
+		  "/srv/* /canonical/\n",
+		  { "/srv/team", "/canonical" },
+		  false },
+		{ "/srv/team", "", "/srv/* //\n", { "/srv/team" }, false },
+	};
+	semanage_handle_t sh = { 0 };
+	unsigned cases = 0;
+
+	sh.sepolh = sepol_handle_create();
+	assert(sh.sepolh);
+	for (unsigned i = 0; i < sizeof(scenarios) / sizeof(scenarios[0]);
+	     i++) {
+		char tmp[] = "/tmp/genhomedircon-default-root-XXXXXX";
+		char fc[256], local[256], dist[256];
+		genhomedircon_settings_t s = { .usepasswd = 0,
+					       .h_semanage = &sh };
+
+		assert(mkdtemp(tmp));
+		snprintf(fc, sizeof(fc), "%s/fc", tmp);
+		snprintf(local, sizeof(local), "%s/fc.subs", tmp);
+		snprintf(dist, sizeof(dist), "%s/fc.subs_dist", tmp);
+		put(local, scenarios[i].local);
+		put(dist, scenarios[i].dist);
+		default_root = scenarios[i].root;
+		assert(semanage_path_subs_load(&sh, local, &s.local_subs) == 0);
+		assert(semanage_path_subs_load(&sh, dist, &s.dist_subs) == 0);
+
+		/* First without an allocation failure, then with each
+		 * asprintf() call failing in turn, until none is left. */
+		for (fail_at = 0;; fail_at++) {
+			semanage_list_t *homes = NULL, *h;
+			int rc;
+
+			asprintf_calls = failures = 0;
+			rc = get_home_dirs(&s, &homes);
+			cases++;
+			if (failures) {
+				assert(rc == STATUS_ERR && !homes);
+				continue;
+			}
+			assert(rc == STATUS_SUCCESS && homes);
+			h = homes;
+			for (unsigned n = 0;
+			     n < MAX_ROOTS && scenarios[i].roots[n]; n++) {
+				assert(h &&
+				       !strcmp(h->data, scenarios[i].roots[n]));
+				h = h->next;
+			}
+			assert(!h);
+			if (fail_at == 0)
+				assert(user_file_is_labeled(&s, homes, fc) ==
+				       scenarios[i].labeled);
+			semanage_list_destroy(&homes);
+			if (fail_at)
+				break;
+		}
+		fail_at = 0;
+
+		semanage_path_subs_free(&s.local_subs);
+		semanage_path_subs_free(&s.dist_subs);
+		assert(unlink(local) == 0 && unlink(dist) == 0 &&
+		       rmdir(tmp) == 0);
+	}
+	sepol_handle_destroy(sh.sepolh);
+	printf("genhomedircon default home root: %u cases passed\n", cases);
+	return 0;
+}
-- 
2.56.1

