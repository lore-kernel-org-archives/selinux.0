Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.219.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797437737;
	b=SF9rZbz1jD/LR8HPUvdqCJsaLOWm6h1CC9iN2IiuXeGCB8J/tOGr6+Q8G9IprCVhLwLi
	 RkiQk2yqY3PDQf8/+d7QTclSeDkZJtNtvFmaXW1Nal6biPrQFZng3C8iyDdEG5V5K1YaU
	 +go/mwOJ2pyS+HCxIU3wo4QUQsFYSpyh0NgyXAeNsrwVG6wkIDqmZu/x5+TKKshvMX2Gc
	 HemtRg6sfJDUjj3aa9l5b+vqNI4BUJzRlpk2mjQiL+jgyeSl/xdapHh/0U+OgANErNxPn
	 muqJZcqlaYNXUvz4IaHogUJgttSF1jjJl57Bm88TjxyLL5Mo6XxZ1h1snanWmSD0nuA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797437737;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=YjlTN0s8HEexwsxsIBeXrFHcLbyMfmbF1xpyn/V9MpU=;
	b=4G2EO8bsnvh02huxpkeOu9Vx7jO7w0DoCdjGmq4DdWKhrjt7OOFhzrNEk6gsQvt+lW7D
	 GGs2g3W0z6yBR5Nn6B0clNxCeeI4P5PHFjQsad3veczPSu6XItY0vI1RB7E+7enO86AZp
	 IZ5URd0Hfgoe6ycL+RhFOf00EnlHmi75aBuE7yUSad8oZbmfScIr2O1yvjezQXTy7OL4l
	 jNbcwl4X8+xQXU+txtZbBP9V0yOOakaEkGFFEWcwHjdTWZqa9Gc3ZyMrnj+S8L4tiJrXD
	 z5fcS/1c1J/XvieA97IUcVWA3hd/ZRqQXxHz8C3bkxGxApTQMYo6HnLfj5LDzugYUpg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=i8JL9ryY;
	arc=none smtp.remote-ip=209.85.219.47
Received: from mail-qv1-f47.google.com (mail-qv1-f47.google.com [209.85.219.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5A012606A322
	for <selinux@vger.kernel.org>; Wed, 16 Dec 2026 16:15:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5A012606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=i8JL9ryY
Received: by mail-qv1-f47.google.com with SMTP id 6a1803df08f44-91f0274f88cso23911416d6.0
        for <selinux@vger.kernel.org>; Wed, 16 Dec 2026 08:15:36 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797437736; x=1798042536; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=YjlTN0s8HEexwsxsIBeXrFHcLbyMfmbF1xpyn/V9MpU=;
        b=i8JL9ryYzXReGmkd6hFA0A+hexYWmT0+0Ygka2zz5xy+IbvqVFHmxy960NLALSDeM0
         Z+sNhAKZGcBGCvrmqmc+Z7Uf35bvJIB/0MWAuFwCnryLhJ0cgBujsFB8nRCaz2IC5X+I
         RkZcTIwBum8YrUhcWRIl1f9Dt7ncMBt+MGLT22H9MC+udZCHkPzhAXGZohPVtwrUW53C
         fc83nEnLZI7wxBVcua8Aq2SnhYsgtRW5fSM+ucsubAfUVOwEKNYfDiKITcKNY3ZDkVkc
         1NBcgE664lhKF5eXAeqWktJQAdYAggceFCDDhl6iGIUe02kMOWz+qtiZv7WnOWYZi8XE
         lKlw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797437736; x=1798042536;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=YjlTN0s8HEexwsxsIBeXrFHcLbyMfmbF1xpyn/V9MpU=;
        b=2b/v87kGTyps6663BEjbx+vFcGPPk8/hdc1BGsvJdnFcdv2jtzBBg7RhjBuoSfxJC0
         dWaM0QBtQb55KZN3CA6Oucf/GRfBK30ciO1w2aM6M245Vx+TCyW5b+p4p/Deh4G6zElf
         Jzm/CJWLqyWFl3HGj5BBZXYj9O0alZEZgD1eysATcgstC2H2gpYInIjd/FODfpprvjja
         kZEruTJOTDiQUIoVnSXBT9FqNt/DAJLIbAQ0OL5qWBDL5jt2gD5+XqgUpHOKits3Azic
         /RMyGXlRSTQGoazdI35XYWHOpyr78nqBsYJ16neG2Iyp5la1o4tB599+VgcgUQXailKs
         FAbQ==
X-Gm-Message-State: AB4q+uFcnNZSXgl0CTqIR4FTvpdXIp9+hK3LsY9hRXldXLPWdhXpZY2W
	7CUgTe0FEox1DedNxqVG6x3ObxgkAKVwtOqAULIMOzWP3tLkVF5F5fdNxRay1VtT
X-Gm-Gg: AZFdTZcwPl2sBjulI14GNjVepplFlV7LyEbLrd0lW1l5MclHAaayWxnoRsr3WBx5CDH
	roO6DKZgqDfBdNBPflbxK2WagvSLnlZAjh5vss+axGtFFo49aIQUBhcKXL5uLoBn3wuInY6qBfK
	4s97HEWEyfq/AuIKllatdcIOc0BLW8CCx+JlfYLFBpGHl4F0o/TPfljxHtmn0JcvhQrnKSMoofG
	JurvVLx39zIizRbNxLQsS7AYoyLi2WFjptEpQeDmc4WNzdPgyoI90tSKD7NG3qC2wkPk4l7M5Kg
	LQsYiI5mGE7ubKQOnBRM9XNuWaV3L90jXzAKcvAJkUUJqbVE2+YIM7F+PEcP7KbtWzE/3AusYyD
	YbJoUYlMxjgrJ5VYRbD9dsZLxq7+tgaKONmMInAzqXOWwQC3DXd7lr1uIWL4qC+K2wcPK1CWXuN
	L6q3t5dpBB7KSvs4PglBb8Z8md79JnM8fdfydPAw1HRIxKDo26PVBBulHXxBp0cN1jJ637d/uq9
	wARNrhovV+J6f6NZtEyBQbuTXJDNB3Wd5uSsWS2uPuGAxLL+ebYlaFxB2M2nJftDfRhEc3InFCU
	xvHOA7TCjTCUSNxVHAMwcZzW7HsLxINUy/vW01vXzHxYlfK5zdog9fzGKAIyznjO2apg4Of37eb
	gXbvEhxZGMOT+RK36uH+hLsfUmgrM7lU4GDcHhlzRhggG4HQt5rnBKpk2aTJQVGQFvw0UWBHT6w
	V9O+uwASe0mgME4K1Cs/DJ7liKvINLK6Vz+GrRhgcRb3d5R2G/HHM3MFjuH9ZpMQIt8+YD
X-Received: by 2002:a05:6214:268a:b0:91e:a12c:df21 with SMTP id 6a1803df08f44-924486de5cdmr6792806d6.33.1797437735845;
        Wed, 16 Dec 2026 08:15:35 -0800 (PST)
Received: from fedora (ec2-52-70-167-183.compute-1.amazonaws.com. [52.70.167.183])
        by smtp.gmail.com with ESMTPSA id 6a1803df08f44-924358474acsm21417566d6.35.2026.12.16.08.15.35
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 08:15:35 -0800 (PST)
From: Stephen Smalley <stephen.smalley.work@gmail.com>
To: selinux@vger.kernel.org
Cc: plautrba@redhat.com,
	omosnacek@gmail.com,
	jason@perfinion.com,
	jwcart2@gmail.com,
	cathy.hu@suse.com,
	Stephen Smalley <stephen.smalley.work@gmail.com>
Subject: [PATCH v4 13/34] libsemanage: check substituted home directories in genhomedircon
Date: Wed, 16 Dec 2026 11:14:48 -0500
Message-ID: <20261216161510.920406-13-stephen.smalley.work@gmail.com>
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
index 08c54b9cb306..a795feddea03 100644
--- a/libsemanage/tests/.gitignore
+++ b/libsemanage/tests/.gitignore
@@ -7,3 +7,4 @@ test-ro-store-policydb
 test-read-lock-release
 /test-ro-store-clear
 /test-stale-linked
+test-genhomedircon-user-home
diff --git a/libsemanage/tests/Makefile b/libsemanage/tests/Makefile
index 8ca5b1d0468d..4f1d6e02239f 100644
--- a/libsemanage/tests/Makefile
+++ b/libsemanage/tests/Makefile
@@ -27,8 +27,9 @@ clean distclean:
 	rm -f test-read-lock-release
 	rm -f test-ro-store-clear
 	rm -f test-stale-linked
+	rm -f test-genhomedircon-user-home
 
-test: all test-genhomedircon-parent test-ro-store-policydb test-read-lock-release test-ro-store-clear
+test: all test-genhomedircon-parent test-ro-store-policydb test-read-lock-release test-ro-store-clear test-genhomedircon-user-home
 	./$(EXECUTABLE)
 	./test-config-empty
 	./test-genhomedircon-parent
@@ -37,6 +38,7 @@ test: all test-genhomedircon-parent test-ro-store-policydb test-read-lock-releas
 	./test-read-lock-release
 	./test-ro-store-clear
 	./test-stale-linked
+	./test-genhomedircon-user-home
 
 test-config-empty: regression/test_config_empty.c ../src/libsemanage.a
 	$(CC) $(CFLAGS) $(LDFLAGS) -o $@ $^ -Wl,--wrap=strdup $(LDLIBS)
@@ -62,6 +64,9 @@ test: test-stale-linked
 test-stale-linked: regression/test_stale_linked.c ../src/libsemanage.a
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

