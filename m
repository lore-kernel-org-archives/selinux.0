Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.222.177
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797365407;
	b=C8iygx0HER75PdshPYHoNQ0AXTJ5J9seO6eF09XyH4iSNvb9vwVpKozwMTS3e8EqNe+3
	 Zv98Zdj1QDtMuputuHJINr/wmYEWRKvlOxGjN8TF2it95rAjdYWBpsux9oOJhV1AH2auY
	 jaNZ5bIQNpAtXgBVaWaFxXx9+NqOIM2x+30aFXYjyakeiEA3FJi5H3rdNcJgaAVKINZiT
	 RQLgsbmQJXQ0LRlTKE1d/hskMii9ku1lAq06qi0CeHhhOni5G3CkIk35f91mY38jIip4x
	 qwcf/1A8N0qwNDh5v3FDJ+PjBRlWNggGBQznjegJ8F3AEyCevJwj2qJ20JcGH5LuvTQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797365407;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=8I2V+CKW8LdL05FMXsVWOkIs8Ex+mq1s6YErJJntE44=;
	b=DJwKlGNZxhVGwCbv7d0Tpk5BVHqzdnIG3w4EI0Mtt9rXxFuzltsl48B5xN40Ba01AHYJ
	 ZZHPoRhG/z6eVp90xIOzQYMdPZkZRRU4kqWCthN8V+cEY29DyPLzfLaUTEGAyUFR/dF2o
	 N7P5T66fhFC2euQA9AWB7nlPCGQ5ZIr3ypYVAPR7Yb4ecKnoe64cCRSsfNsPY/VEmqImB
	 WMZXOIoXEVQBcLEiZlu3A58GwkGwwCUU2/EqlYEmPuC6gZEDGn+br+8Oe52efjQ1oq6FG
	 2ASxDnzS3QtrGS3uaUk4t2zyjpmLf0gOHsL8MiJNn9dePK+OQLGIDbDltBTJueeTTQw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=eiOO6M76;
	arc=none smtp.remote-ip=209.85.222.177
Received: from mail-qk1-f177.google.com (mail-qk1-f177.google.com [209.85.222.177])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D3426606A322
	for <selinux@vger.kernel.org>; Tue, 15 Dec 2026 20:10:06 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D3426606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=eiOO6M76
Received: by mail-qk1-f177.google.com with SMTP id af79cd13be357-93f20b304c0so88123185a.3
        for <selinux@vger.kernel.org>; Tue, 15 Dec 2026 12:10:06 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797365406; x=1797970206; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=8I2V+CKW8LdL05FMXsVWOkIs8Ex+mq1s6YErJJntE44=;
        b=eiOO6M76XfY+HVFhHGT8X3QelH7wwj/xHfKjsP1RAUpsjRa/84jZQxh2qBNw+paThV
         9pLGekl2Sxm32Wj6Qjf/TnaWBv+VgUkq6Zikx1wyoYHOj6QJyZu6y5liQzIZ+nv18B1i
         BtBvIns/Ecf7/v3DoI96lUIJvISjJKf0MFnIaWMMrTWf6jSrThT8kNIkSadIfJNAK+rI
         OcEL21g8dCDDDJ1OegxdBK4cIv/3SKe6b04hdZdDSJnJs3NJn2RKoG1dUXWdeJkJwI4f
         UvHeoYu97sSWPUnnqPYKDZEy+gCTzjXXrFWcBnLF0FzUwhVWQSyenOjCJ/rrHVI5//Ke
         k4qQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797365406; x=1797970206;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=8I2V+CKW8LdL05FMXsVWOkIs8Ex+mq1s6YErJJntE44=;
        b=Y3ut0TewBGp2/KnKPSXGRXwJnFYLsiYoRTuQ6VyeGCCE4LnysDu7eQcvhjNTUUzGEh
         izXHKMAwMLtH8yzj6wcWiRQ3fujToNaTZf0PkL7NzUqXhl4PB7rgRpH6zPdAw95VUFex
         kyh6R2Chgy0qojH6HDylHWafZt00SDtNSodp7USdKKF0Hc5c9813vaKAyohfGSaUrdtP
         kaMVclTsPnHXcptuWLNmQV14ffSnf8XJfJsK7wzsfeGflLsWZmZPw0K0TNCMuC0C73CS
         duIL1wBPR+XyG5jj1nGPNPWz9cbDD8skmP28TBwvCHN5rfDyZl697WKbUHf7sevYs6kt
         WIaA==
X-Gm-Message-State: AB4q+uER7kBzGXzhwsEIqtxpSp8vx7td5w1HkGWPnwJym32DF7YG1s4Y
	SRCkkng485n5kqIenCr9JzkCUM7HivMl2Uy6copzYlHjgqJwx8zLgtiMQZ+5FV2s
X-Gm-Gg: AZFdTZdW6cxr/VfgwQFqm+YMWg5XXifW2KN6g6tGX+/Naca55lJr04mAZE6I1+mNVHv
	6VsbFaKiEBo+CH6x6qI+VSafPEXggtKBZmXAgxnIObb5Ya+V5FhMid7Tj4G75gfW0PfAbiYFrlV
	rigePXzKEA21oA/7wy5JCb4ZfgKWK2vabFUDh26AfReGp5KlhoGkhb9CUoIJiUPtcGzPDKVF4da
	E6b+yYhXeS0gU6lAWGtKghq1Wnwr5NY0sv79LpWn2gqpmVsQGZRkBQXfC6gjJ+/AnxBkVRBe6PZ
	0uNB/hJFloc7jUtgE19fdmCRfASl0lz3QLckdVB3OLrhd6zZWLseqMOlNtESg+TtMHwpqIXoigs
	R5ktnKntJoRag10vvR4MRdZ+ikLBlLmNKEYboJhf+e5k2Y1WLUT31BdJKvWNYjYzCTwHU+c8Fqy
	yLECiEpd7zQu0s2eARDH741jS5dzqVLmXCMdQKY8dQ3BWEmoXr2SoqkDm8ZSlpWQvso83QCS4/2
	HBH2lI7nFwY3vu+bJe47W+oVeitouDhB3MlJFTFOcYdnVy3/CPcScT5PXhovomZuQUaObOsx1Zg
	CALalvvm9JteiCwjlbpZdHTefli3KgBr0jiWjmT7uj1VVtHWaxIUok/4pyt5MQb0/OFtGFuHV+b
	9bBISK9cN6dGN1jj3cA2BgCiJHcWqHoTPpNSWcnEUeW2TmfWEEil/5YHAGN7CZtuFdh22YSNGy3
	HNAq9S3IcTI1PAQI7T5X9nqCZ56TmFe1hK2PLBHrNXhJWk8Miu7d5LbdISUWRjj0+a6jqj
X-Received: by 2002:a05:620a:539c:20b0:93f:34b0:4880 with SMTP id af79cd13be357-94d485aac25mr37521785a.22.1797365405587;
        Tue, 15 Dec 2026 12:10:05 -0800 (PST)
Received: from fedora (ec2-52-70-167-183.compute-1.amazonaws.com. [52.70.167.183])
        by smtp.gmail.com with ESMTPSA id af79cd13be357-94d3f26c51csm23112685a.36.2026.12.15.12.10.05
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 12:10:05 -0800 (PST)
From: Stephen Smalley <stephen.smalley.work@gmail.com>
To: selinux@vger.kernel.org
Cc: plautrba@redhat.com,
	omosnacek@gmail.com,
	jason@perfinion.com,
	jwcart2@gmail.com,
	cathy.hu@suse.com,
	Stephen Smalley <stephen.smalley.work@gmail.com>
Subject: [PATCH v3 19/42] libsemanage: canonicalize homes below the default home roots
Date: Tue, 15 Dec 2026 15:09:14 -0500
Message-ID: <20261215200938.397364-19-stephen.smalley.work@gmail.com>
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
index 0fa05dd1363a..0a94ac45d294 100644
--- a/libsemanage/tests/.gitignore
+++ b/libsemanage/tests/.gitignore
@@ -9,3 +9,4 @@ test-read-lock-release
 /test-ro-store-clear
 /test-stale-linked
 test-genhomedircon-user-home
+test-genhomedircon-default-root
diff --git a/libsemanage/tests/Makefile b/libsemanage/tests/Makefile
index 17dcd2300d5c..d4bcc2a9d833 100644
--- a/libsemanage/tests/Makefile
+++ b/libsemanage/tests/Makefile
@@ -29,8 +29,9 @@ clean distclean:
 	rm -f test-ro-store-clear
 	rm -f test-stale-linked
 	rm -f test-genhomedircon-user-home
+	rm -f test-genhomedircon-default-root
 
-test: all test-genhomedircon-parent test-ro-store-policydb test-read-lock-release test-install-stale-disabled test-ro-store-clear test-genhomedircon-user-home
+test: all test-genhomedircon-parent test-ro-store-policydb test-read-lock-release test-install-stale-disabled test-ro-store-clear test-genhomedircon-user-home test-genhomedircon-default-root
 	./$(EXECUTABLE)
 	./test-config-empty
 	./test-genhomedircon-parent
@@ -41,6 +42,7 @@ test: all test-genhomedircon-parent test-ro-store-policydb test-read-lock-releas
 	./test-ro-store-clear
 	./test-stale-linked
 	./test-genhomedircon-user-home
+	./test-genhomedircon-default-root
 
 test-config-empty: regression/test_config_empty.c ../src/libsemanage.a
 	$(CC) $(CFLAGS) $(LDFLAGS) -o $@ $^ -Wl,--wrap=strdup $(LDLIBS)
@@ -72,6 +74,10 @@ test-stale-linked: regression/test_stale_linked.c ../src/libsemanage.a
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

