Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.222.181
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798492033;
	b=njWkNxxnU22KhpGyOOi83/0ATO4W9bJslpKGFDtX3werFRbRbhrgWu3Lhmgpdgdo1S44
	 JUUPIK1poVkZvB5lpktE3oP3DZ3M4ORth4XewC8u2n7YvkUIKtbbh7xWEiB0g5BMwhwaQ
	 2B3lYY97DhyCvSnJ1R2UKuBKGEcpHlC6I+V9sM9s34vXqyCokTE7jX4t4mxSWMWgTpHdp
	 gGgys4QVVWDurnKRd5AAM/KBgdj4/Pw7ANBVOoNEUzNbfpLwEl7zDaDx+USE/DB55y0ws
	 t3TKyUjs8W/l+WIav5qely+hmrtfvggEOjbooVbX9NfyWaWY1zxrbUoQ4YdYAo3L8Og==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798492033;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=te38eKNC5F0LDyje3aVG0pE10+nA31uH+TueIZa7nTI=;
	b=XEyTvo2j7EzcgPG51qJ4ZgcF6ZB6JTKlL+vyzJ7Jrc6ztawD+F4Px+Y6O4DhjL/9lpRc
	 YT04CErpWYK4T8uBUNNn7qfygvW0Tpxwp+pRRGc/NJT4IXcFPn2NCCJG+B52znS2zU3xc
	 KVMf3/UjndAFWa8WBFAoDvBAsHzJisvbePzO6nZz2K7v09ryCvumvN3InzJcgdzuwYBLq
	 6lEBpef9h9NgraQkBRfm8S2KIc4rID801Sg8GrlPmfQNW9QFcHZ826juAmI4JAZUF0oKx
	 kP6LqtjA03eIh3OlDsikRi7Pcv+Mh0SiiNsw6Af9Z5kjQAyBj2lWGd3J0gOaZ3zPOcA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=QFEjpeyf;
	arc=none smtp.remote-ip=209.85.222.181
Received: from mail-qk1-f181.google.com (mail-qk1-f181.google.com [209.85.222.181])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6BB82606A335
	for <selinux@vger.kernel.org>; Mon, 28 Dec 2026 21:07:13 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6BB82606A335
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=QFEjpeyf
Received: by mail-qk1-f181.google.com with SMTP id af79cd13be357-94b098d8ce5so448328285a.3
        for <selinux@vger.kernel.org>; Mon, 28 Dec 2026 13:07:13 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798492032; x=1799096832; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=te38eKNC5F0LDyje3aVG0pE10+nA31uH+TueIZa7nTI=;
        b=QFEjpeyfkorslPKmkHbRYRIwjifnOM5QNLpY11mEQyRxTtr6q+clKKI3rV4X1kLHLo
         koUjg/QNdnKRVf9it6IXoDRue2gXEvmfHHtMLntlSe0lfoNWchqGHaS4NPGOnXQz505F
         tLjDMbS+jif+n3H+WQOR+pLSXqL4iZp08z/Lqi15ntOlRcMCBPS3/P8+4Segzae/7nUt
         ALAIK5pHF26crf4H30ynCCkakuY3GGApk9a53MZmrA7FnXmZEI/Vm/tnV/MoOCmz80yz
         FJqmDIforgcByHY56JlA0VBjcFqGvJysNOxMTuHOu9yjkeNlqsG3SoiroGkDlpWZoZ5w
         CEUw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798492032; x=1799096832;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=te38eKNC5F0LDyje3aVG0pE10+nA31uH+TueIZa7nTI=;
        b=ozrVvDPkbXlXC7WNGTIcvI8o5FkUfJCuZAWsVz2OmtvCVOY96WqTmF6wxtNcg+M59c
         ypqfRssiJFC5BlNNkK3qzVvFMelH6sdd3QoiX5kKr2zJVmO4MBIkvcs9bkzktLUFT/p9
         wiS0GAJGf+haUeTOldJK3ADE5yu21fWbcopcsoKBBOhv15WFhJKC/bc+U9wS4O0/m0Kl
         iInLL+V9DMa9o2Yh3LrMO+gOUNmaU8Z2+rkX98/0ZMRW5FY/cP0fg53LQYbB7B8NgWhw
         aq4LadFlPvHiMWtGuwX9Vs7Yz9Zcih2kNAbKLvPhLOyJGPimN5yPWB+KNWzrYWJJolDG
         6cdw==
X-Gm-Message-State: AB4q+uHL8KIYrDRSIQByFUltEd01Q4nBFtRIgxVUwFQDwOfCHnBIAEIm
	CML00d2qDQDsQGO8hTU+4DlbVyUbXB4QhmbU19cG04cbiX3JRAOdK3N1eZu7s4Ep
X-Gm-Gg: AZFdTZdiZq+Ys6rgYMiQQf7nDVpg4gclNxoJR0krGpahtnP2L/XlkiIq5UxXbsSahiX
	HfAgMTxV/562BcpLbBNuXlHiH4wE7DHxQpQRKWLOyX8C6nZ1UbToyWwBb/eGcrOJBBKwFTpoF4n
	DzEdoKopWOHWinaL30bj8hRTImsfSWgomZUmnUkE00Yt2oGS0LeZ/jFwta6PLtc6Gqmc9lKPIA2
	jTjpw2wJ/hCW3UEj2P+v5V2EOOTA9o48q/3hXV11pZyG4DZ89cpdIxiy2O6IJUV/WubuvqecsrH
	9kJnw1FvXOn7S6+SYAflSvzJoE88kdfcxuyIkILcDUJe8F6DBT+cGRBYdR6sNF5Aoo4VpCmtVt/
	b3LBZt4xR/1VEGmIcxSD92pRmIHT8+oJ96DIHnJvZykDFaGZc2JR2UXqSLq6HTk4Eov21Ols12O
	y66ncYO8SNUc9lUlSYsYo6muG37R7WgkSi/1FK+JIAn4gkLUqRxECC4E5n0FVNuYWq3H+z9zCHT
	4qAzsWMvHdb1waeRZZ8dG4rnme9VKJK6aKmuMNwKdElNId0qM9WbS/ZwrmXOUo5U19uAHXxhOGC
	nquVV8q4outjtWG9PuoyPKs6Q3pa39bN3jooXhhy8RP9aB85Bn2uCsq0OR6DzfvOrkLoqEdKf1/
	ceOPAUf0yz7DoKCqQ15PrFlStgm2y2DB4xkdkagfH5LfGUv1m5cM0g2ODRHx4TE/ZhCg3tu2k7o
	ry7kgE9mLPnWq2YHYMyJXrqzSnY8Kgb7r6FaFQ3MpmHWNZs51VwdVe4ThQJq5suPHJQBApnZQ7z
	wRU0LsZcgRqOatwrA==
X-Received: by 2002:a05:620a:440c:b0:94c:96be:5ae7 with SMTP id af79cd13be357-9562d278eaemr3691078485a.15.1798492032161;
        Mon, 28 Dec 2026 13:07:12 -0800 (PST)
Received: from fedora (ec2-52-70-167-183.compute-1.amazonaws.com. [52.70.167.183])
        by smtp.gmail.com with ESMTPSA id af79cd13be357-951df9f7de6sm2206175685a.26.2026.12.28.13.07.11
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 28 Dec 2026 13:07:11 -0800 (PST)
From: Stephen Smalley <stephen.smalley.work@gmail.com>
To: selinux@vger.kernel.org
Cc: plautrba@redhat.com,
	omosnacek@gmail.com,
	jason@perfinion.com,
	jwcart2@gmail.com,
	cathy.hu@suse.com,
	Stephen Smalley <stephen.smalley.work@gmail.com>
Subject: [PATCH 004/423] libsemanage: genhomedircon: refuse a home root as the home of a login
Date: Mon, 28 Dec 2026 15:59:15 -0500
Message-ID: <20261228210648.3758819-4-stephen.smalley.work@gmail.com>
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

add_user() writes the HOME_DIR entries for a login with a seusers
mapping, or for a member of a mapped group, from its home directory in
the password database.  It refused the root directory and nothing else
that is not a home.  With /home as the home of the login mallory,
mapped to staff_u, file_contexts.homedirs gets

    /home/.+            staff_u:object_r:user_home_t:s0
    /home/\.ssh(/.*)?   staff_u:object_r:ssh_home_t:s0
    /home       -d      staff_u:object_r:user_home_dir_t:s0

after the entries for the home root /home, and the last match applies:
the home of every other user in /home, its files and its
.ssh/authorized_keys look up as staff_u:object_r:user_home_t:s0, and a
relabel puts that type on them.

The home directory field of an account can come from a directory
service, whose administrators need not be administrators of the host.

Keep the home roots that get_home_dirs() found in the settings, and
skip a login, with a warning, whose home is one of them or a directory
that holds one, as is done for a login whose home is the root
directory.  A home that lies in a home root is left alone, even if a
home root was found at or below it: get_home_dirs() takes the parent
of any home in the password database for one, so that another account
with its home inside that of the login would otherwise take the
entries of the login away.

Homes that the policy labels, such as /etc, and homes inside the home
of another user are not refused.

Reference: ANT-2026-BPNZG93T
Signed-off-by: Stephen Smalley <stephen.smalley.work@gmail.com>
---
 libsemanage/src/genhomedircon.c               |  55 ++++++-
 .../regression/test_genhomedircon_user_home.c | 139 +++++++++++++-----
 2 files changed, 151 insertions(+), 43 deletions(-)

diff --git a/libsemanage/src/genhomedircon.c b/libsemanage/src/genhomedircon.c
index bc729f71a547..5318a880cdc7 100644
--- a/libsemanage/src/genhomedircon.c
+++ b/libsemanage/src/genhomedircon.c
@@ -129,6 +129,8 @@ typedef struct {
 	 * canonicalize home directory paths */
 	semanage_path_subs_t *local_subs;
 	semanage_path_subs_t *dist_subs;
+	/* the home roots that get_home_dirs() found, for add_user() */
+	semanage_list_t *home_roots;
 } genhomedircon_settings_t;
 
 typedef struct {
@@ -1345,6 +1347,33 @@ static genhomedircon_user_entry_t *find_user(genhomedircon_user_entry_t *head,
 	return NULL;
 }
 
+/*
+ * Return the home root that is the directory dir or lies below it, or NULL
+ * if there is none.  A directory inside of a home root is the home of a
+ * user whatever lies below it, so NULL is returned for it as well.
+ */
+static const char *home_root_within(const semanage_list_t *roots,
+				    const char *dir)
+{
+	const char *found = NULL;
+	size_t len = strlen(dir);
+
+	for (; roots; roots = roots->next) {
+		const char *root = roots->data;
+		size_t rlen = strlen(root);
+
+		while (rlen > 1 && root[rlen - 1] == '/')
+			rlen--;
+		if (rlen < len && !strncmp(dir, root, rlen) &&
+		    (rlen == 1 || dir[rlen] == '/'))
+			return NULL;
+		if (rlen >= len && !strncmp(root, dir, len) &&
+		    (rlen == len || root[len] == '/'))
+			found = root;
+	}
+	return found;
+}
+
 static int add_user(genhomedircon_settings_t *s,
 		    genhomedircon_user_entry_t **head, semanage_user_t *user,
 		    const char *name, const char *sename, const char *selogin)
@@ -1500,10 +1529,25 @@ retry:
 		}
 	}
 
-	retval =
-		push_user_entry(head, true, name, uid, gid, sename, prefix,
-				canonical_home ? canonical_home : pwent->pw_dir,
-				level, selogin, homedir_role);
+	const char *home = canonical_home ? canonical_home : pwent->pw_dir;
+	const char *root = home_root_within(s->home_roots, home);
+
+	if (root) {
+		/*
+		 * The entries for this home would cover the homes of the
+		 * users in that home root, and they come after the entries
+		 * for the home root, so they would be the ones that apply.
+		 */
+		WARN(s->h_semanage,
+		     "user %s has the home directory \"%s\", which is or holds the home root %s, ignoring",
+		     name, home, root);
+		free(canonical_home);
+		retval = STATUS_SUCCESS;
+		goto cleanup;
+	}
+
+	retval = push_user_entry(head, true, name, uid, gid, sename, prefix,
+				 home, level, selogin, homedir_role);
 	free(canonical_home);
 
 cleanup:
@@ -1757,6 +1801,7 @@ static int write_context_file(genhomedircon_settings_t *s, FILE *out)
 			     "no home directories were available, exiting without writing");
 			goto done;
 		}
+		s->home_roots = homedirs;
 
 		for (h = homedirs; h; h = h->next) {
 			char *hd_re = fc_regex_escape(h->data);
@@ -1818,6 +1863,7 @@ static int write_context_file(genhomedircon_settings_t *s, FILE *out)
 
 done:
 	/* Cleanup */
+	s->home_roots = NULL;
 	semanage_list_destroy(&homedirs);
 	semanage_list_destroy(&username_context_tpl);
 	semanage_list_destroy(&user_context_tpl);
@@ -1841,6 +1887,7 @@ int semanage_genhomedircon(semanage_handle_t *sh, sepol_policydb_t *policydb,
 	s.fcfilepath = semanage_path(SEMANAGE_TMP, SEMANAGE_STORE_FC_HOMEDIRS);
 	s.local_subs = NULL;
 	s.dist_subs = NULL;
+	s.home_roots = NULL;
 
 	s.fallback = calloc(1, sizeof(genhomedircon_user_entry_t));
 	if (s.fallback == NULL) {
diff --git a/libsemanage/tests/regression/test_genhomedircon_user_home.c b/libsemanage/tests/regression/test_genhomedircon_user_home.c
index 48d5047ea53f..a245f1193539 100644
--- a/libsemanage/tests/regression/test_genhomedircon_user_home.c
+++ b/libsemanage/tests/regression/test_genhomedircon_user_home.c
@@ -42,10 +42,63 @@ static void load(semanage_handle_t *sh, const char *text,
 	assert(fclose(fp) == 0);
 }
 
+/*
+ * Check which home the HOME_DIR templates are written for: "labeled", or
+ * none if that is NULL and the user has to be skipped.  "roots" are the
+ * home roots, separated by ';'.
+ */
+static unsigned check(semanage_handle_t *sh, semanage_user_t *user,
+		      const char *passwd_home, const char *local,
+		      const char *dist, const char *ignored, const char *roots,
+		      const char *labeled)
+{
+	/* an explicit login mapping and a %group one */
+	const char *logins[] = { "alice", "%staff" };
+	genhomedircon_settings_t s = { .usepasswd = 1, .h_semanage = sh };
+	char ignoredirs[64], list[64], *root, *saveptr = NULL;
+	unsigned cases = 0;
+
+	assert(strlen(ignored) < sizeof(ignoredirs));
+	strcpy(ignoredirs, ignored);
+	assert(ignore_setup(ignoredirs) == 0);
+	assert(strlen(roots) < sizeof(list));
+	strcpy(list, roots);
+	for (root = strtok_r(list, ";", &saveptr); root;
+	     root = strtok_r(NULL, ";", &saveptr))
+		assert(semanage_list_push(&s.home_roots, root) == 0);
+	load(sh, local, &s.local_subs);
+	load(sh, dist, &s.dist_subs);
+	home = passwd_home;
+
+	for (unsigned j = 0; j < sizeof(logins) / sizeof(logins[0]); j++) {
+		genhomedircon_user_entry_t *head = NULL;
+
+		assert(add_user(&s, &head, user, "alice", "user_u",
+				logins[j]) == STATUS_SUCCESS);
+		if (labeled) {
+			assert(head && !head->next);
+			assert(!strcmp(head->name, "alice"));
+			assert(!strcmp(head->login, logins[j]));
+			assert(!strcmp(head->home, labeled));
+			pop_user_entry(&head);
+		}
+		if (head) {
+			fprintf(stderr, "%s with the home roots %s: %s\n",
+				passwd_home, roots, head->home);
+			exit(1);
+		}
+		cases++;
+	}
+
+	semanage_list_destroy(&s.home_roots);
+	semanage_path_subs_free(&s.local_subs);
+	semanage_path_subs_free(&s.dist_subs);
+	ignore_free();
+	return cases;
+}
+
 int main(void)
 {
-	/* "labeled" is the home the HOME_DIR templates are written for,
-	 * NULL when the user has to be skipped */
 	const struct {
 		const char *home, *local, *dist, *ignoredirs, *labeled;
 	} scenarios[] = {
@@ -84,6 +137,44 @@ int main(void)
 		/* the substituted home is not an absolute path */
 		{ "/srv/alice", "", "/srv/alice relative\n", "", NULL },
 	};
+	const struct {
+		const char *home, *dist, *roots, *labeled;
+	} rooted[] = {
+		/* the home is in a home root */
+		{ "/home/alice", "", "/home", "/home/alice" },
+		{ "/srv/homes/alice", "", "/home;/srv/homes",
+		  "/srv/homes/alice" },
+		{ "/srv/alice", "/srv /home\n", "/home", "/home/alice" },
+		/* the home is a home root */
+		{ "/home", "", "/home", NULL },
+		{ "/home/", "", "/home", NULL },
+		{ "/home", "", "/home/", NULL },
+		{ "/srv/homes", "", "/home;/srv/homes", NULL },
+		{ "/home", "", "/srv/homes;/home", NULL },
+		{ "/home", "", "/home;/home/corp", NULL },
+		{ "/home", "", "/home/corp;/home", NULL },
+		{ "/data/users", "/data/users /home\n", "/home", NULL },
+		{ "/data/users", "/data/users /home/\n", "/home", NULL },
+		/* a home root lies below the home */
+		{ "/export", "", "/home;/export/home", NULL },
+		{ "/srv", "", "/srv/nfs/homes", NULL },
+		{ "/data", "/data /export\n", "/export/home", NULL },
+		/* the home is next to a home root */
+		{ "/home2", "", "/home", "/home2" },
+		{ "/hom", "", "/home", "/hom" },
+		{ "/srv/home", "", "/home;/srv/homes", "/srv/home" },
+		{ "/export/home2", "", "/export/home", "/export/home2" },
+		/* the home is in a home root, and another account has its
+		 * home below this one, which made it a home root too */
+		{ "/home/alice", "", "/home;/home/alice", "/home/alice" },
+		{ "/home/alice", "", "/home/alice;/home", "/home/alice" },
+		{ "/home/alice", "", "/home;/home/alice/projects",
+		  "/home/alice" },
+		/* a home root inside of a home root counts as a home, too */
+		{ "/home/corp", "", "/home;/home/corp", "/home/corp" },
+		/* the root directory as a home root */
+		{ "/home", "", "/;/home", "/home" },
+	};
 	semanage_handle_t sh = { 0 };
 	semanage_user_t *user = NULL;
 	unsigned cases = 0;
@@ -94,43 +185,13 @@ int main(void)
 	assert(semanage_user_set_name(&sh, user, "user_u") == 0);
 	assert(semanage_user_set_prefix(&sh, user, OBJECT_R) == 0);
 
-	for (unsigned i = 0; i < sizeof(scenarios) / sizeof(scenarios[0]);
-	     i++) {
-		/* an explicit login mapping and a %group one */
-		const char *logins[] = { "alice", "%staff" };
-		genhomedircon_settings_t s = { .usepasswd = 1,
-					       .h_semanage = &sh };
-		char ignoredirs[64];
-
-		assert(strlen(scenarios[i].ignoredirs) < sizeof(ignoredirs));
-		strcpy(ignoredirs, scenarios[i].ignoredirs);
-		assert(ignore_setup(ignoredirs) == 0);
-		load(&sh, scenarios[i].local, &s.local_subs);
-		load(&sh, scenarios[i].dist, &s.dist_subs);
-		home = scenarios[i].home;
-
-		for (unsigned j = 0; j < sizeof(logins) / sizeof(logins[0]);
-		     j++) {
-			genhomedircon_user_entry_t *head = NULL;
-
-			assert(add_user(&s, &head, user, "alice", "user_u",
-					logins[j]) == STATUS_SUCCESS);
-			if (scenarios[i].labeled) {
-				assert(head && !head->next);
-				assert(!strcmp(head->name, "alice"));
-				assert(!strcmp(head->login, logins[j]));
-				assert(!strcmp(head->home,
-					       scenarios[i].labeled));
-				pop_user_entry(&head);
-			}
-			assert(!head);
-			cases++;
-		}
-
-		semanage_path_subs_free(&s.local_subs);
-		semanage_path_subs_free(&s.dist_subs);
-		ignore_free();
-	}
+	for (unsigned i = 0; i < sizeof(scenarios) / sizeof(scenarios[0]); i++)
+		cases += check(&sh, user, scenarios[i].home, scenarios[i].local,
+			       scenarios[i].dist, scenarios[i].ignoredirs, "",
+			       scenarios[i].labeled);
+	for (unsigned i = 0; i < sizeof(rooted) / sizeof(rooted[0]); i++)
+		cases += check(&sh, user, rooted[i].home, "", rooted[i].dist,
+			       "", rooted[i].roots, rooted[i].labeled);
 
 	semanage_user_free(user);
 	sepol_handle_destroy(sh.sepolh);
-- 
2.56.1

