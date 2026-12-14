Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.160.169
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797276836;
	b=sqzUvvUqcgahGroy4q98Puws3eDQ1BRY6Lbi5s5nCwnbRb2/33igQnj1M8kd8j9nEaOc
	 PhPoSCjUcJ8aIO9AVkHc9lXQ4cquJ/3uh4Cb9FGhP934ie9oagC5VZpNINznlf8yBT0Yb
	 plHXpMVHjOegeZqN3pQH/en85aHw4AR5XLvbqQ3EE1sZ0CVI4+2rxUGrnB2Wxp2KyK5Bp
	 VOR0K997OIKuW+YG2ulDjiJuz/7t94FymN6X/qmPfqFt3jeGvuWxZqg1GDB6PZX9rKBFL
	 vg4mQ2B8T8Rgz6SW7kKPjrFgCMXuDvZUXKwy7QhMZw3zJ2kCaOhpOG4od6qXjwPpOqw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797276836;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=nflCjTc//RXyPssqrNE0ub/ZAHHvj+FSsGaijbmwLaw=;
	b=Bg/1QG3gHjiUjqlbrQeDxVLYgmjXM2tOt0QDBNc0iQpAOKpYspnHXkG/iwshcF6OMT0n
	 DwxI5kk0BksVhqZg4fBw/1A2Ab0qPI8p2yFN8h/0RzaC6F8lAltDRrlDlSDJUEB7yich+
	 Rm1pEv9aEjgIs7YiOCgvc7nuxjeGGwPuq2IMdVdxDvL+qtrRmR4OVZxj2i3A0r++2TXwl
	 DmEpdnyE4xQZtSXNojt7PnvcW5V2CZA20kGcuNj1KwBY8yFlCoS9xhWUtjs5rXGjVfMBf
	 srSrC4czcoWMAIbjeReWiKKix1aVXpuYgkLdrB5t540FsWgqm682rIeOZvSEcjZxtcA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=SbmiqCq8;
	arc=none smtp.remote-ip=209.85.160.169
Received: from mail-qt1-f169.google.com (mail-qt1-f169.google.com [209.85.160.169])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 322DF606A321
	for <selinux@vger.kernel.org>; Mon, 14 Dec 2026 19:33:56 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 322DF606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=SbmiqCq8
Received: by mail-qt1-f169.google.com with SMTP id d75a77b69052e-55b8cd4e2abso35574431cf.1
        for <selinux@vger.kernel.org>; Mon, 14 Dec 2026 11:33:56 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797276835; x=1797881635; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=nflCjTc//RXyPssqrNE0ub/ZAHHvj+FSsGaijbmwLaw=;
        b=SbmiqCq8TQ1cLnjRVPpyXzn3Zv9WlqjS4Ne7I+IdTvm8d8ah89Fur5ZQ7yMLV27aBz
         4daNe1rA3YLzI2T06fLDzpw/Mqy+2TYnRJ07bxS8Dsxa5/HhL+E725oIC8TDmpjLsOme
         smGX29bYfjLEh7XzIVEsTGE1PaajTvn0lXY+Hi6GNZp2sNRsIoltC77uqYbgm+NNZ86/
         mEWO1taw0pxGoj/u6ntP0Rflw5tVY7Z6NKM7TCIMcle7xQOmfBpDha5nGV/bNUiNoYKR
         RdX1k2rjwlqxhcQaZUTH/T/q34etYysZR9KqdytWAnrJhBlmebHNmgomL2jG3PaUhUoC
         bZ0w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797276835; x=1797881635;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=nflCjTc//RXyPssqrNE0ub/ZAHHvj+FSsGaijbmwLaw=;
        b=MEtPavFBMm0BV0fqXDZ2zVYWwFdcbtW/+wk0uDxDKPZB0qZEJp7aKG/EufR5LD3Co4
         PptIB0C8SbsGgtHYAGYoVc3tbLRqY6oTZPMbfvsPBwGfwbQf1gAHjuKr6OFFsiPbWsu5
         sh9sXTb0JLqPbdX0jL48HB245dBMpY9ixmHpinIU5LnXGKM/okRVZLB0qXl/6Jdirucq
         29uNqM5pF4JKIGripdw5YCFuEyo7nbCA9EstEhja4XQoTAJEOHNIrJe5IDu1kod9wzS/
         OhfkIyToEKd3NHXcUY3rRqSmDuL76SkS0hYwPIvt8EjBZq/XofeIXV+pJ9pdlU28WusB
         572w==
X-Gm-Message-State: APuU4Z/1X+zN6zrSYIjUqovPmQVpbVDHlAEUaQc+gXTUY+FKcytaed4d
	YVzN0vAFmcUUQ9+dnOP8M9wfFaYbzTshs5+UG8vJx6UgXcokQNqC6tb48/gAJJOe
X-Gm-Gg: AZFdTZdZKoLmRdNDWLN3/8w57hxSBretNT0LObVbj0iApRByTNsGkXS/sN1jBUWhu2U
	Y8jsw0Gi9hx0khz0x2VZhH1cfZPyPS7cPAQfoceaMYdhL/ofYknkzbOYWg2/MLO3k5lo/v1mr47
	JHH4U5CFHfh6BgRgzuvSTaAHoAbo9v1J9dYayi8G+lPqmeGoq7zoTGzByz+ARJbc3e0teDaW5YG
	MNgKw1NrKlOr4oJ6/ma/ZD5vdRPBuM0PxHcVtFa8qTAXbJgdMZE0sMVjvKGYWEUttQx7CLszRdP
	F4wqMAwrHxh62pkO/KSMunZ860mr+1c43lskNQN3xI50SB0Tw20qfvolulP3G0qde1qzfHy7gCF
	ibtvPmqhrRjMnSUprckP71Fkenpv7/Yrimhno6QXKLcWRwz3LZWDy7TRL/lYKEsiz9UsTKWSHTG
	PKQ46DgYfj6K6xCt9CoOhCq/l3tC+rohHiyu2mMl2l5BU4LtPoIc0xxe9IiCbAeh5gVh4haTtVW
	0ihhoVlOozZqZKqOraCevGoCwaY8W8crGBICkPWYhh9WSBHjPAebPQ+M73h3XAIYLUf8uvPysWO
	iS1jfIg5Ts3wvdoSS3k1Q7nT18BAeMxNwF7EgvX6rdSMZ0/eXI2QkCcj70FIRZ0dyJRbxGDdMiX
	cHEBXapOGs/GGTyUyBK6Sb1REy61a3zyFRmSa/7cOK6AGQk8VNE4wvyj43qshdo6kyteKXa5n3h
	oPVFcGE6M7NWm44q7DmCWlWqP4xImBfhpd2hVHsVUYrh6UoxOqru1fOoOxf0unZrDqgQ46
X-Received: by 2002:a05:622a:3c6:b0:533:3bd5:b6e0 with SMTP id d75a77b69052e-5602fe07be8mr1181701cf.59.1797276835172;
        Mon, 14 Dec 2026 11:33:55 -0800 (PST)
Received: from fedora (ec2-52-70-167-183.compute-1.amazonaws.com. [52.70.167.183])
        by smtp.gmail.com with ESMTPSA id d75a77b69052e-55f2a4e198esm47996151cf.3.2026.12.14.11.33.54
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 11:33:54 -0800 (PST)
From: Stephen Smalley <stephen.smalley.work@gmail.com>
To: selinux@vger.kernel.org
Cc: Stephen Smalley <stephen.smalley.work@gmail.com>
Subject: [RFC PATCH v2 09/33] libsemanage: check substituted home directories in genhomedircon
Date: Mon, 14 Dec 2026 14:32:28 -0500
Message-ID: <20261214193253.234257-9-stephen.smalley.work@gmail.com>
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

add_user() refuses to generate home directory contexts for a mapped
user whose passwd home is relative, "/" or listed in ignoredirs.  It
then applies the path substitution rules and hands the result to
push_user_entry() unchecked, although the substituted path is the one
the HOME_DIR templates are written for.

With the equivalence rule "/srv/chroot /" and a mapped user whose home
is /srv/chroot, file_contexts.homedirs labels "/" as that user's home
directory.  With ignoredirs=/root, root's home at /data/root and the
rule "/data/root /root", /root and everything below it get the user
home types instead of the types the policy assigns to them.

Apply the same checks to the substituted home, after removing trailing
slashes as is done for the passwd entry, and skip the user when they
fail.

get_home_dirs() does check the substituted home, but without removing
trailing slashes first.  A rule whose target ends in a slash, such as
"/home/alice /root/", passes the checks and the following
semanage_rtrim() then turns it into the home root "/root" (or "/" for
the target "//").  Remove trailing slashes there as well.

Add a standalone regression test that calls add_user() with substituted
homes that are ordinary, "/", ignored or relative, and add the two
trailing slash cases to the get_home_dirs() test. Both fail without
this fix.

Fixes: ff54a2d3cdca ("libsemanage/genhomedircon: apply path substitution rules to home directories")
Fixes: f92613ac1bae ("libsemanage: canonicalize NSS homes before deriving their parent")
Reference: ANT-2026-ZWOOPDLC
Signed-off-by: Stephen Smalley <stephen.smalley.work@gmail.com>
---
 libsemanage/src/genhomedircon.c               |  21 +++
 libsemanage/tests/.gitignore                  |   1 +
 libsemanage/tests/Makefile                    |   7 +-
 .../regression/test_genhomedircon_parent.c    |   2 +
 .../regression/test_genhomedircon_user_home.c | 139 ++++++++++++++++++
 5 files changed, 169 insertions(+), 1 deletion(-)
 create mode 100644 libsemanage/tests/regression/test_genhomedircon_user_home.c

diff --git a/libsemanage/src/genhomedircon.c b/libsemanage/src/genhomedircon.c
index 8afffab91bf6..c53b650d4a1d 100644
--- a/libsemanage/src/genhomedircon.c
+++ b/libsemanage/src/genhomedircon.c
@@ -636,6 +636,10 @@ static int get_home_dirs(genhomedircon_settings_t *s, semanage_list_t **out)
 			if (canonical) {
 				free(path);
 				path = canonical;
+				len = strlen(path) - 1;
+				for (; len > 0 && path[len] == '/'; len--) {
+					path[len] = '\0';
+				}
 				if (path[0] != '/' ||
 				    semanage_str_count(path, '/') <= 1 ||
 				    ignore(path)) {
@@ -1363,6 +1367,23 @@ retry:
 		goto cleanup;
 	}
 
+	if (canonical_home) {
+		/* the substituted path is the one that gets labeled, so it
+		 * has to pass the same checks as the passwd entry above */
+		len = strlen(canonical_home) - 1;
+		for (; len > 0 && canonical_home[len] == '/'; len--) {
+			canonical_home[len] = '\0';
+		}
+
+		if (canonical_home[0] != '/' ||
+		    strcmp(canonical_home, "/") == 0 ||
+		    ignore(canonical_home)) {
+			free(canonical_home);
+			retval = STATUS_SUCCESS;
+			goto cleanup;
+		}
+	}
+
 	retval =
 		push_user_entry(head, true, name, uid, gid, sename, prefix,
 				canonical_home ? canonical_home : pwent->pw_dir,
diff --git a/libsemanage/tests/.gitignore b/libsemanage/tests/.gitignore
index dd1a2c8926d5..77596f7b21ec 100644
--- a/libsemanage/tests/.gitignore
+++ b/libsemanage/tests/.gitignore
@@ -7,3 +7,4 @@ test-ro-store-policydb
 /test-ro-store-self
 test-read-lock-release
 /test-ro-store-clear
+test-genhomedircon-user-home
diff --git a/libsemanage/tests/Makefile b/libsemanage/tests/Makefile
index 1f3c03d6d34b..869118b34537 100644
--- a/libsemanage/tests/Makefile
+++ b/libsemanage/tests/Makefile
@@ -27,8 +27,9 @@ clean distclean:
 	rm -f test-read-lock-release
 	rm -f test-install-stale-disabled
 	rm -f test-ro-store-clear
+	rm -f test-genhomedircon-user-home
 
-test: all test-genhomedircon-parent test-ro-store-policydb test-read-lock-release test-install-stale-disabled test-ro-store-clear
+test: all test-genhomedircon-parent test-ro-store-policydb test-read-lock-release test-install-stale-disabled test-ro-store-clear test-genhomedircon-user-home
 	./$(EXECUTABLE)
 	./test-config-empty
 	./test-genhomedircon-parent
@@ -37,6 +38,7 @@ test: all test-genhomedircon-parent test-ro-store-policydb test-read-lock-releas
 	./test-read-lock-release
 	./test-install-stale-disabled
 	./test-ro-store-clear
+	./test-genhomedircon-user-home
 
 test-config-empty: regression/test_config_empty.c ../src/libsemanage.a
 	$(CC) $(CFLAGS) $(LDFLAGS) -o $@ $^ -Wl,--wrap=strdup $(LDLIBS)
@@ -61,6 +63,9 @@ test-install-stale-disabled: regression/test_install_stale_disabled.c ../src/lib
 test-ro-store-clear: regression/test_ro_store_clear.c ../src/libsemanage.a
 	$(CC) $(CFLAGS) $(LDFLAGS) -o $@ $^ $(LDLIBS)
 
+test-genhomedircon-user-home: regression/test_genhomedircon_user_home.c ../src/genhomedircon.c ../src/libsemanage.a
+	$(CC) $(CPPFLAGS) $(CFLAGS) -D_GNU_SOURCE -ffunction-sections -fdata-sections $(LDFLAGS) -Wl,--gc-sections -o $@ $< ../src/libsemanage.a -Wl,--wrap=getpwnam_r $(LDLIBS)
+
 # Requires SWIG, Python development headers and the built shared library.
 PYTHON ?= python3
 .PHONY: test-python-module-buffer
diff --git a/libsemanage/tests/regression/test_genhomedircon_parent.c b/libsemanage/tests/regression/test_genhomedircon_parent.c
index 62312109ff12..ae94bde1e498 100644
--- a/libsemanage/tests/regression/test_genhomedircon_parent.c
+++ b/libsemanage/tests/regression/test_genhomedircon_parent.c
@@ -160,6 +160,8 @@ int main(void)
 		{ "/srv/alice", "", "/srv/alice /\n", NULL },
 		{ "/srv/alice", "", "/srv/alice /alice\n", NULL },
 		{ "/srv/alice", "", "/srv/alice relative\n", NULL },
+		{ "/srv/alice", "", "/srv/alice /alice/\n", NULL },
+		{ "/srv/alice", "", "/srv/alice //\n", NULL },
 		{ "/", "", "", NULL },
 		{ "/alice", "", "", NULL },
 	};
diff --git a/libsemanage/tests/regression/test_genhomedircon_user_home.c b/libsemanage/tests/regression/test_genhomedircon_user_home.c
new file mode 100644
index 000000000000..48d5047ea53f
--- /dev/null
+++ b/libsemanage/tests/regression/test_genhomedircon_user_home.c
@@ -0,0 +1,139 @@
+/* SPDX-License-Identifier: CC0-1.0 */
+#ifndef _GNU_SOURCE
+#define _GNU_SOURCE
+#endif
+#undef NDEBUG
+#include <assert.h>
+#ifndef GENERATOR_SOURCE
+#define GENERATOR_SOURCE "../../src/genhomedircon.c"
+#endif
+#include GENERATOR_SOURCE
+
+static const char *home;
+
+int __wrap_getpwnam_r(const char *name, struct passwd *pwd, char *buf,
+		      size_t buflen, struct passwd **result);
+int __wrap_getpwnam_r(const char *name, struct passwd *pwd, char *buf,
+		      size_t buflen, struct passwd **result)
+{
+	static char shell[] = "/bin/bash";
+	size_t name_len = strlen(name) + 1, home_len = strlen(home) + 1;
+
+	*result = NULL;
+	if (buflen < name_len + home_len)
+		return ERANGE;
+	memset(pwd, 0, sizeof(*pwd));
+	pwd->pw_name = memcpy(buf, name, name_len);
+	pwd->pw_dir = memcpy(buf + name_len, home, home_len);
+	pwd->pw_shell = shell;
+	pwd->pw_uid = 1000;
+	pwd->pw_gid = 1000;
+	*result = pwd;
+	return 0;
+}
+
+static void load(semanage_handle_t *sh, const char *text,
+		 semanage_path_subs_t **rules)
+{
+	FILE *fp = tmpfile();
+	assert(fp && fputs(text, fp) >= 0);
+	rewind(fp);
+	assert(semanage_path_subs_load_file(sh, fp, "subs", rules) == 0);
+	assert(fclose(fp) == 0);
+}
+
+int main(void)
+{
+	/* "labeled" is the home the HOME_DIR templates are written for,
+	 * NULL when the user has to be skipped */
+	const struct {
+		const char *home, *local, *dist, *ignoredirs, *labeled;
+	} scenarios[] = {
+		/* no substitution applies */
+		{ "/home/alice", "", "", "", "/home/alice" },
+		{ "/home/alice/", "", "", "", "/home/alice" },
+		{ "/home/alice", "", "/srv /canonical\n", "", "/home/alice" },
+		{ "/", "", "", "", NULL },
+		{ "alice", "", "", "", NULL },
+		{ "", "", "", "", NULL },
+		{ "/root", "", "", "/root", NULL },
+		{ "/root/", "", "", "/home;/root", NULL },
+		/* the substituted home is an ordinary directory */
+		{ "/srv/alice", "", "/srv /home\n", "", "/home/alice" },
+		{ "/srv/alice", "/srv /home\n", "", "/root", "/home/alice" },
+		{ "/srv/alice", "/srv /middle\n", "/middle /home\n", "",
+		  "/home/alice" },
+		{ "/data/root", "", "/data/root /root\n", "", "/root" },
+		{ "/data/root", "", "/data/root /root/\n", "", "/root" },
+		/* the home is ignored before the substitution */
+		{ "/data/root", "", "/data/root /home/root\n", "/data/root",
+		  NULL },
+		/* the substituted home is the root directory */
+		{ "/srv/chroot", "", "/srv/chroot /\n", "", NULL },
+		{ "/srv/chroot", "/srv/chroot /\n", "", "", NULL },
+		{ "/srv/chroot", "", "/srv/chroot //\n", "", NULL },
+		{ "/srv/chroot", "/srv/chroot /middle\n", "/middle /\n", "",
+		  NULL },
+		/* the substituted home is listed in ignoredirs */
+		{ "/data/root", "", "/data/root /root\n", "/root", NULL },
+		{ "/data/root", "/data/root /root\n", "", "/root", NULL },
+		{ "/data/root", "", "/data/root /root/\n", "/root", NULL },
+		{ "/data/root", "", "/data /\n", "/home;/root", NULL },
+		{ "/data/root", "/data /middle\n", "/middle/root /root\n",
+		  "/root", NULL },
+		/* the substituted home is not an absolute path */
+		{ "/srv/alice", "", "/srv/alice relative\n", "", NULL },
+	};
+	semanage_handle_t sh = { 0 };
+	semanage_user_t *user = NULL;
+	unsigned cases = 0;
+
+	sh.sepolh = sepol_handle_create();
+	assert(sh.sepolh);
+	assert(semanage_user_create(&sh, &user) == 0);
+	assert(semanage_user_set_name(&sh, user, "user_u") == 0);
+	assert(semanage_user_set_prefix(&sh, user, OBJECT_R) == 0);
+
+	for (unsigned i = 0; i < sizeof(scenarios) / sizeof(scenarios[0]);
+	     i++) {
+		/* an explicit login mapping and a %group one */
+		const char *logins[] = { "alice", "%staff" };
+		genhomedircon_settings_t s = { .usepasswd = 1,
+					       .h_semanage = &sh };
+		char ignoredirs[64];
+
+		assert(strlen(scenarios[i].ignoredirs) < sizeof(ignoredirs));
+		strcpy(ignoredirs, scenarios[i].ignoredirs);
+		assert(ignore_setup(ignoredirs) == 0);
+		load(&sh, scenarios[i].local, &s.local_subs);
+		load(&sh, scenarios[i].dist, &s.dist_subs);
+		home = scenarios[i].home;
+
+		for (unsigned j = 0; j < sizeof(logins) / sizeof(logins[0]);
+		     j++) {
+			genhomedircon_user_entry_t *head = NULL;
+
+			assert(add_user(&s, &head, user, "alice", "user_u",
+					logins[j]) == STATUS_SUCCESS);
+			if (scenarios[i].labeled) {
+				assert(head && !head->next);
+				assert(!strcmp(head->name, "alice"));
+				assert(!strcmp(head->login, logins[j]));
+				assert(!strcmp(head->home,
+					       scenarios[i].labeled));
+				pop_user_entry(&head);
+			}
+			assert(!head);
+			cases++;
+		}
+
+		semanage_path_subs_free(&s.local_subs);
+		semanage_path_subs_free(&s.dist_subs);
+		ignore_free();
+	}
+
+	semanage_user_free(user);
+	sepol_handle_destroy(sh.sepolh);
+	printf("genhomedircon user home: %u cases passed\n", cases);
+	return 0;
+}
-- 
2.56.1

