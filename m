Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.160.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797275865;
	b=WriD3tBU55o9EJrtpqpV0uz87VVhwC5BRJ328/YEni2urSe5tyZ/2WsXEv3eIxs4NHLO
	 VnD+GRWR7KQZupQc7Md5Yp21pb0IEckxQI8gf6xa0ZllSn3AkXcNXDmbyFAvZ5+2OCq4T
	 SxMe/5msDI0SCU63mzmN7aaZq29TCoiw/9iONvvPL/YotqmqEtQzT/wZATPgRdOhilhtp
	 DnMo6qfI5ismMGqe8RpWTpU8jKfrlC9ECGKYJuATsfCtK+RZF+OYv3VcMJJi1LPfBY7yg
	 oowZMqH/qq1tC2DlRMbpqpzL5GUYMFv2DnlUKhbogzUoRZQ1jjJC2kpARKqAscSebcQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797275865;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=nflCjTc//RXyPssqrNE0ub/ZAHHvj+FSsGaijbmwLaw=;
	b=x9Apm8cI33Z1McaTLDB7Puk+8gtuQIvj94iQcejmtEuiXpYwC64ACQ6fZp63xiPG4PcH
	 gdEDKZD4nVzA7eGzAYzquIdf/Tj464gse8wOwSwXj+yt+cB2w5TztvvvPaNZfsQJlzvoF
	 s7c6ePVDA0Qot87RUpekdHt0ajI4IGmJHAuBvksl/0yQHOQgXcnVxSL1pcVoRsEmZaVKn
	 ZIwy1Y5FDKstAS3O1bsPylq2mSMVVFjv2Ur5Ul/ctjygQWRsJ6QamRsJx5oAbfmzZ0JYd
	 hnc/EP+ZGFgSaSE+6/mBnRXpJxlxY+szaMMdRa4tjbFUKQE+Z71oABsdWw1PPs8j8Eg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=gMLQTH4f;
	arc=none smtp.remote-ip=209.85.160.172
Received: from mail-qt1-f172.google.com (mail-qt1-f172.google.com [209.85.160.172])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F1965606A321
	for <selinux@vger.kernel.org>; Mon, 14 Dec 2026 19:17:44 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F1965606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=gMLQTH4f
Received: by mail-qt1-f172.google.com with SMTP id d75a77b69052e-55f5dd35dd8so16889561cf.2
        for <selinux@vger.kernel.org>; Mon, 14 Dec 2026 11:17:44 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797275864; x=1797880664; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=nflCjTc//RXyPssqrNE0ub/ZAHHvj+FSsGaijbmwLaw=;
        b=gMLQTH4fKeCoCDPzfUUmMBwaVPDz1h+QVXBxhuyolm/feMJLcR4u6Y+8a5jySsRrx9
         SO53RqzHwM7TyNCwbxmAgRmVAcbz1KFXme2IybxhU0kqpaeFRbGKsddcud91Su0vlI3X
         vu2NsyKzefL+Y0zVxOq7V2B/Qaa6JGxMKIVo1l2q925vtp6S1PtTcXkiO1xsQKG/aJ2R
         /72Mv/rZ/r6zRJVwticvGXIecmxWPRBQFBysk4lH9mzhfLOws3JV36iJFjPxb74uqvlv
         JrScuh737bX0AF9o1kg40G7FkZkLyrHdCV7pvWHAZ3DMJ9aZYLydBKV72hSBfQkYLXTU
         Em0g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797275864; x=1797880664;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=nflCjTc//RXyPssqrNE0ub/ZAHHvj+FSsGaijbmwLaw=;
        b=zjbIqCyLjIYZOdfHOWdgA1Q6dJkqpJF8iiEQwOYJ4LJczYe7rERu/7QgYgAMtF2G50
         he64lZ3fp3S6NNUxqCqKaOSVw+cDs9aqX9xjd3MwijD8zbyKjceKjTC1UIxX9iPxWOwW
         rcFZxgazmSOxaL6DdDMegfiRmKsONyq8poAXC/9NL3hj1yvXM0Y5E2L2NJF8BXxPEi9A
         QGppqXpNJnQgyUbwE1UpoFVeBBJmFnMHcn8ggpZQwDuh6rpx0n/xlzI4DDOzcgae4IOJ
         UpoK0NG2RKBULrZg0WSHWiE/D3t2Xqt+hAVRAXfpn8comvOSb215NZ6VagNcflyqx5PW
         bicA==
X-Gm-Message-State: APuU4Z/Mythx8+KvC0Nbd4t1v60l/RKVadGQGhKpA0fKV9tmH48P4eRr
	rGdResEwOcPInbESHsgW98mbTD+GLcwDpdGkhWDS6ZZOvaAGJUmaww1bXBPPmpDQ
X-Gm-Gg: AZFdTZd1dj7nSEzYUoZLfomZc9H0ZL+HbZFi5CAkP+HIxdHufyjtsecZPG5G3h56t2+
	B8CE+UdkbarEycipQKtgovzAEo0cEUJ08e+uXlB9myckFZqXcd31PjQaW/jxkHPjvKniNmssKY4
	D81o8P7MNhoChC7NF4+tcAasDCf51eMTcPEto3JYzWSkEVYgl5Z/ExWfYROezxfHQjoDonSB7xu
	y0neXVahz1jNwRh6S2M8QSz8S8ZQ+y+vPAhzQLlWa6PEEPEwMAr4xpJB7bz8/yln/RpS/0uoIM4
	TwKC0U8bvUVCipck2YptQskFkiigt3lLS6msjt83MaD3EkmGCtEHoIKcJUcz+KOfEKAlIGtsYmK
	SzhedJyxxtLgkKUCtuw+gkAxmi/FatwHrinpUQUHNkVQZhGdrfCUSlzTLSBVn9nR25su7jZf49r
	cEH5pAilGOO9Bp4iJiTBZhKoQHW571Nyz9jKcQrKsUMV4NqCRedYzsecemAoouMS4Dr0jpguOyB
	fcKYJrwuBudOi4UxNsl71f+yxxQF6n2B9tHuoaYu/zPEvs1mDlM3fGCfhMsIUUYKzOUGiLn6UPL
	Xhxe7CS+qmyXodKOVEKDKgy4Uwv6BJyKwePjVRG8F5Mcv/XOIWR6o21PcOxfdei32dhnwHvmYoW
	VGY7p6OGTAU1fQ39MBsCN75rTlK9LOLvAuo1+yKCXAfdvGX4jQ4pue7afDnf8KtYAyw7PYR7a2o
	aIh+FkStQul+qpVv1VLJXsrr4szzzyxb+mvBgv2LTD8n7LGxyOGsDXH6EvqUfIrZnOpT3m
X-Received: by 2002:a05:622a:352:b0:560:2860:3681 with SMTP id d75a77b69052e-5602fe4992emr196781cf.55.1797275863641;
        Mon, 14 Dec 2026 11:17:43 -0800 (PST)
Received: from fedora (ec2-52-70-167-183.compute-1.amazonaws.com. [52.70.167.183])
        by smtp.gmail.com with ESMTPSA id d75a77b69052e-55f2fd49a91sm47384401cf.13.2026.12.14.11.17.43
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 11:17:43 -0800 (PST)
From: Stephen Smalley <stephen.smalley.work@gmail.com>
To: selinux@vger.kernel.org
Cc: Stephen Smalley <stephen.smalley.work@gmail.com>
Subject: [RFC PATCH 09/33] libsemanage: check substituted home directories in genhomedircon
Date: Mon, 14 Dec 2026 14:16:37 -0500
Message-ID: <20261214191702.217800-9-stephen.smalley.work@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261214191702.217800-1-stephen.smalley.work@gmail.com>
References: <20261214191702.217800-1-stephen.smalley.work@gmail.com>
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

