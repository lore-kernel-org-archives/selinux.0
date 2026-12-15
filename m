Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.160.169
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797365406;
	b=sKpuQzfzIl9FcU5dyUltCHwKwZANDPQYbEGMkoUiwt1aeM8cCJNwDOaGi8e1gaUce20W
	 2RFhPE87V8TYrzN9LfR+p7cAj2Cwx7znKXti8WOlSvtNnjLxc6IGoso6npE5AaODzNJbP
	 pl4b62FlGG0CcuG0dH2MDmo+p5MgfWpDl3kTQZ0VpB0I/h93d3VRwb92R/TrbwUaDYiDL
	 xXPi1BJ6whYyNGH9bOvAky+Y7JPt5NPO7ZhTjHewOf15+KAkJhQJWdJIgKb0TETCjunNI
	 yNtzTBAezRjjQT7e/s0Ov5PoHMllIVd/b70Of3jH7KNFoWzVOyNjD97FxtQ42AUthtw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797365406;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=V8qsKs8u/VhcmshcC8zMIMknZ/sgFkC4N4sFfa2/Zeo=;
	b=ZMDl18uyRGvhcrNgBM0GGGRpsMNIzfAUiQ2K7iGnDjTJ8pU4agIgWSqU1upxu1OqPLCg
	 iXcH4vk4z5rx2GOaTkrVozTGd7MOIBpXh0TwTTUqRR4EaVg5j7pYTninMbBb9SDmwZUmv
	 KocnDbnTSkyKOEFsqgHn/xRIyn46WWrYXoSyWo4eOg/7TGYzTFB/cn/ilM3QnJsk6bjO5
	 Hu4hPFJGc/zPvugDzFi1VwmcYV3XQ3C982TC9ppz0uo5ibLs3oxjleoVct0olA09xNwQ6
	 p0dvdhwTCubZrvh1JKKPu1LRO6sPrnh/2QRvFJjTCRkxvyniYoUfDTe+CIWyB3yE06g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=H3eRKf6o;
	arc=none smtp.remote-ip=209.85.160.169
Received: from mail-qt1-f169.google.com (mail-qt1-f169.google.com [209.85.160.169])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 13CA0606A326
	for <selinux@vger.kernel.org>; Tue, 15 Dec 2026 20:10:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 13CA0606A326
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=H3eRKf6o
Received: by mail-qt1-f169.google.com with SMTP id d75a77b69052e-55e717f7c9fso12204681cf.1
        for <selinux@vger.kernel.org>; Tue, 15 Dec 2026 12:10:05 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797365405; x=1797970205; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=V8qsKs8u/VhcmshcC8zMIMknZ/sgFkC4N4sFfa2/Zeo=;
        b=H3eRKf6oakmK+BAbhdKITW6HAcI5PYTw9rdOdnB2UDRc7X6DAC5PwvRwXsS1eFDpCd
         E+e4GWn6A4Ysm4RUWd1gy+NpwxSFMu88jKcnRQytlglpyKKR7bIbPXvrx2goL4wgyoHZ
         5iFPKUr5Qpw9Duji0rjOfB9VRFk3pZHQO1Ba9pUZI46REbApPOcmhXWg8I40bbqpxGiS
         VgTPgk/CP7B4ZfTIoQfwhg74FuqVviXDrg/eQIUKKPUoMHdUYNcuPJN64RTVVesryQ61
         3DfR5/wqsf9C3CmAyykesl7/XIl+c66LBG1ZgQ63dLY3WIykYW/SfUiRhImoqotO92rA
         iyRw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797365405; x=1797970205;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=V8qsKs8u/VhcmshcC8zMIMknZ/sgFkC4N4sFfa2/Zeo=;
        b=v62iZ4VqG8AOBMCAAYFx1OeCE/+y0SVdq8wGVmR6J3YxvUjeEzxDOsnbCFRLMUfYXz
         HBxoSjmvpvVwnlDC5tx5EqWFfDFsxF6q6oLyG42+zr/U5J3IHMqfr2rP3u9aWgMlNfXN
         +U2neaZdampGkCMXsCR0xWwgqzmsm/xqetiwxhX1vQPxOkhlsBhFcLOsFdIHX5/XiTSq
         pQjmE/rJ2zG47rLzmhHXGyUysWUPBRXvP+MirLKnSgnK3aUoDoWwxxsAUjlKz/MBOLVE
         l+sbJb0V9oJMRlYoBLVQ9XXBmhDmv7XhZkIjhkh0dpkKKkikys18MgQYHFu9gNWkCpHg
         K/Kg==
X-Gm-Message-State: AB4q+uHaIUcPddX49NYjk2tfgurxRT9VhKMeuLYEmImGMeKjpoLszgX2
	o0fKwFW9tMhIv0DU2mav31XCuwcfHiZKuKZ//MUOL9dp8yngXzIuJtW0XtmUw7Gr
X-Gm-Gg: AZFdTZf3SiZ9qlC9Q+J7nVRr1s2wkPsq2hGT/Y6qo/t/3uhTF2x0cDa/gz42pckn/uL
	sbFlqwpxGAhzxSlTv3R6dpBn5BAtUclY6HKarmFstluea41s3M85Y6FVzMt1NU0vmTaxE0mSd8s
	dnloUCwhey52moBnDOa3sUEqzzDiBTB5nIExqycy7lJ5g+sVi6WFaIxRPNztCtuYruKCdpuA7JI
	kJD+DtlNbqoSdMkEWT6Ok92hi8GF+NMm274DuDlZKdhMEdjFSoFNgYHLZx9twdHfuhgKIhPTk9L
	inCzvzJZb6rN878JcbQBVda/wst6BxnWaegpplUkmRLQFppCV3BOrNojZteltmC/QmZhEy4YwCb
	2neFbsm49pw6nIoq4ghASS0tUO2A8wSjk0qod3gzn3CYkeTtbZ9wX3hsN0MEPYOMimKuhvAFJLB
	IMeSmyCkM2SgWGFkxTH4wv2ArS7z3hafHoY1zUIpxy1Bc4MANbL41XT5onA2NpD8R+C8NGNk1Gd
	tJ93dSlpvjgpwcI3dNFtXXQpffsOdncgUh67xCYBU3yJubVe4+DWbYJypdfPENODhd7ozGkClqG
	hwyMhWq/8ix14Nva8YmHU+FI85E022Cn0q1HtraLkXlYyvqafd0QdJFJqSDu0CgNN995HCErJ45
	5/iTHgwRF2tkZVl7umj9Ae5B6IITKqdatp/OMrRG1VBt3cVYVKg2McJqA97ussSy+thdv3hGXca
	7YKhkFseNqNYIoQOgTiQH2+5LUDfeRwgvvF61PV5DvoFOTanYhz3JUKUMzHNzogQjjR7S2
X-Received: by 2002:a05:620a:410c:b0:944:192:85ef with SMTP id af79cd13be357-94d48c75829mr48469685a.22.1797365404972;
        Tue, 15 Dec 2026 12:10:04 -0800 (PST)
Received: from fedora (ec2-52-70-167-183.compute-1.amazonaws.com. [52.70.167.183])
        by smtp.gmail.com with ESMTPSA id af79cd13be357-94d3f26c51csm23112685a.36.2026.12.15.12.10.04
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 12:10:04 -0800 (PST)
From: Stephen Smalley <stephen.smalley.work@gmail.com>
To: selinux@vger.kernel.org
Cc: plautrba@redhat.com,
	omosnacek@gmail.com,
	jason@perfinion.com,
	jwcart2@gmail.com,
	cathy.hu@suse.com,
	Stephen Smalley <stephen.smalley.work@gmail.com>
Subject: [PATCH v3 18/42] libsemanage: check substituted home directories in genhomedircon
Date: Tue, 15 Dec 2026 15:09:13 -0500
Message-ID: <20261215200938.397364-18-stephen.smalley.work@gmail.com>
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
index b988fc41d309..0fa05dd1363a 100644
--- a/libsemanage/tests/.gitignore
+++ b/libsemanage/tests/.gitignore
@@ -8,3 +8,4 @@ test-ro-store-policydb
 test-read-lock-release
 /test-ro-store-clear
 /test-stale-linked
+test-genhomedircon-user-home
diff --git a/libsemanage/tests/Makefile b/libsemanage/tests/Makefile
index 671ed40362dc..17dcd2300d5c 100644
--- a/libsemanage/tests/Makefile
+++ b/libsemanage/tests/Makefile
@@ -28,8 +28,9 @@ clean distclean:
 	rm -f test-install-stale-disabled
 	rm -f test-ro-store-clear
 	rm -f test-stale-linked
+	rm -f test-genhomedircon-user-home
 
-test: all test-genhomedircon-parent test-ro-store-policydb test-read-lock-release test-install-stale-disabled test-ro-store-clear
+test: all test-genhomedircon-parent test-ro-store-policydb test-read-lock-release test-install-stale-disabled test-ro-store-clear test-genhomedircon-user-home
 	./$(EXECUTABLE)
 	./test-config-empty
 	./test-genhomedircon-parent
@@ -39,6 +40,7 @@ test: all test-genhomedircon-parent test-ro-store-policydb test-read-lock-releas
 	./test-install-stale-disabled
 	./test-ro-store-clear
 	./test-stale-linked
+	./test-genhomedircon-user-home
 
 test-config-empty: regression/test_config_empty.c ../src/libsemanage.a
 	$(CC) $(CFLAGS) $(LDFLAGS) -o $@ $^ -Wl,--wrap=strdup $(LDLIBS)
@@ -67,6 +69,9 @@ test: test-stale-linked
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

