Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.222.175
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797365408;
	b=0XewXpmjC7OfORwkGDQMGqCcZ8HXAvswUzSp6ZVHP0U5JhdJthzUamphlfpnwJ0aX5m0
	 DraZKdUivG5nY8aLohblTfBpbmCNCQRfD2SJngunb0+t2cSVfopaovJYzE9RZV18pTvE0
	 YNv+x6Z3HxfJNvfaLAfE7S+X2aYmXDXto2AZcjcnY2zyDyVlvBq1Z9W5dHJFBEne0n61z
	 HPiht/A3SVZi6b/unQf618hM5CDQQME2fNOWbqPNPS/SUjcUWgKEqtnfihyhp27cux2+M
	 I8a9A9getj6FG8ACJmvtshXN+CsZfzmJQkAe+KJ4ClqHOSo7cX4zmVpbrVSFxzOuqGA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797365408;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=DdlQ3rJO7WKo9LCv9qWE24sf9zSOUErw9GJv7cf9gqY=;
	b=bcb957lu6E86bXB6w/OlczhsWX6D08nkJuwCM3FP1N+bYOfHw5u/GwxJdOtZe+rmoicN
	 wGECYJyFfYZmmA6Y1VVGdVu93N/zCK0p2gHhPiLMVg7B0nrF+8R2OanNFwjVV5c1tX4vT
	 BsgQSSKDLGWb5JMz4rDGhMzKKCO5tBsWYDtHGjSbQCIkQTSL9hixr3WO4c3Rnoml10vaP
	 Yj1uOwijQy92OVsB8rHDgm0gJamRq7MHU5c0XJBYe7y1H8Op6QuVvQZFXq3bnL5+Gop7M
	 FVOi135B5XMSe4KFa21AHfnlhzmK1ZBVa7e3CfjudF5rzTfSAsszzRN3VHiMpzUMFNQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=CXsZe3Vt;
	arc=none smtp.remote-ip=209.85.222.175
Received: from mail-qk1-f175.google.com (mail-qk1-f175.google.com [209.85.222.175])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1AFCF606A324
	for <selinux@vger.kernel.org>; Tue, 15 Dec 2026 20:10:07 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1AFCF606A324
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=CXsZe3Vt
Received: by mail-qk1-f175.google.com with SMTP id af79cd13be357-94c649bfee7so97695585a.0
        for <selinux@vger.kernel.org>; Tue, 15 Dec 2026 12:10:07 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797365407; x=1797970207; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=DdlQ3rJO7WKo9LCv9qWE24sf9zSOUErw9GJv7cf9gqY=;
        b=CXsZe3VtYsnzEplh1A2nA7IeSfmwK8XoozhE8hf9NT7wHsG4XsZWwUey7adE0mjyfN
         pz99ygVwAOHDTt5OjEsa6NPBY8jNF3y5PfznqbRGvt5X33fU3JI/InL0daLuygPy9bac
         qKH+UcdZOQU2GpUjHQ4eESN9ScITVXTyh1JUC0LygsqaIekSHychPc+wNHaczVIzVKrA
         Hqz4GZNx+vvtGDBDeC03u8TABHor4rWfr3vZdzfhpt41ZWlRFxV4DK+kc4obCH0Y0XjA
         VLaPEYrC3WDisLSNbTZbuYwPVZaYX4akjTyc8yQpg12e30RB4VYrb+kgI/U+ZC5PN364
         n8cQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797365407; x=1797970207;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=DdlQ3rJO7WKo9LCv9qWE24sf9zSOUErw9GJv7cf9gqY=;
        b=Tl5yN/VTmrmaGxKXPTqdAYb7STE0wd6v0v2dFgSNfNgolhi4UNQv0TJUYV8u0vw9yr
         s9nMFPw9jiHMeeOWmDjK8mHEI+pTJjHv9NnbEtr7A7OV8oKJzZ9Ifa402tUlCypwEL5j
         6dzu9jVAWPJ/GvfS+PvU8B/+e88ZLvMxUHUlQBRybw/Y1ZAV7QHnpJcATNgP/QsV0AT4
         +N+IRwtFpAqA9wfrCGpOebAkSQWus9ZfO4p3QNfRJV0Bir/5LeJH46gGJ5yv7zfHHHeB
         ex8CPPYnCnnuiqEUtvxURlVYfyp63anUK8Hl9XOHkiGYiE07dy0qtY/OsiIh2qfa0JjE
         ecjg==
X-Gm-Message-State: AB4q+uEVTB/kH8X6VS5Dm6fAciIhGN+uXIaZjCkPAjYOrO4atxoCD4e6
	RVkc/WVn63ty+NVLkj9a4YL0j/P5cDXoYwgDCt9AHbJl/gVkBVJhBgRfIsQDzW4E
X-Gm-Gg: AZFdTZeu+R3L1GMiokU6itjMFGMabjwE6xguzaW4+5BEGYOED0nSftuinRC6K+AwTGN
	RiHyvbYxQpkQl5syC73liPhSFYL/m2z98S8SKDC35naWFllaAA/brfWSXu5nmseuLW4Y317SW/u
	pn5PvJ1Zpx6rLV6uMdltZP59i+2AU3Au3Qr+9SkE/RBnJgnUVR2NqKX5qGjz96Fy8zycatWjka5
	+lJRvZ9wtJtUiyl2h/7IgkqLxxFi2DS6VcgOZn/vQSoqpg16PAMrp/D6sfsOZxkNvMOBAbTK3su
	rA1So1QMr0ecXwbgsZxAux5ceBDKzYJjbIGr6yrnMOlBHffxhVlPF7wreLQ/MMUZFtMFOvzKYZ8
	HjrcufHrI7/w7ZjSlLY0rzzUQwlUdQWOgYjP9GZRcOhm3Zp9FJotFZDkQe6u97LgsqZj96nY4Hy
	aii8gchUWpghG/LtbMINWabV8p2fbrRxDpo5FogRN0iCbNjbf0WV5URDqoikE7ZnjGNZwg852Wj
	Q79IyPopAQfSoUNWcXYEWJs5o3JLuPO98wrAxcFlsWjsVIz/dAQKH5uW5r9XvnPwX46yQJaTyVj
	lvcIqc253oT9Nchkc3JY7HdMKhpUvgnBL0F89GPP96qJyjYXFup8lDQaKwClim0MYFE36uvWToM
	TMS40mn7r19qfnb10umagniNTxAcVRgZRBxAHfaDTMi/URufjbntd5iTcUrz8XrSyRRkj8Qukg+
	BHdUe6N7FnPzLiJ6DGolqgtaVikhEGRdW1CDYaFB2B9ROWIM7YlEHW+zC0dkhUTSXRKIkxSgPDo
	wP+JmIf6Zt2f/vVjg==
X-Received: by 2002:a05:620a:400f:b0:94b:fe90:86ab with SMTP id af79cd13be357-94d43cc8650mr61891485a.7.1797365406928;
        Tue, 15 Dec 2026 12:10:06 -0800 (PST)
Received: from fedora (ec2-52-70-167-183.compute-1.amazonaws.com. [52.70.167.183])
        by smtp.gmail.com with ESMTPSA id af79cd13be357-94d3f26c51csm23112685a.36.2026.12.15.12.10.06
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 12:10:06 -0800 (PST)
From: Stephen Smalley <stephen.smalley.work@gmail.com>
To: selinux@vger.kernel.org
Cc: plautrba@redhat.com,
	omosnacek@gmail.com,
	jason@perfinion.com,
	jwcart2@gmail.com,
	cathy.hu@suse.com,
	Stephen Smalley <stephen.smalley.work@gmail.com>
Subject: [PATCH v3 21/42] libsemanage: only use a rewritten home's parent when its tree was rewritten
Date: Tue, 15 Dec 2026 15:09:16 -0500
Message-ID: <20261215200938.397364-21-stephen.smalley.work@gmail.com>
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

Since commit f92613ac1bae ("libsemanage: canonicalize NSS homes before
deriving their parent"), get_home_dirs() substitutes the whole passwd
home and makes its parent a home root. When a rule rewrites just that
one home, e.g. after

    semanage fcontext -a -e /opt/acme/www /home/webdev

the parent of the target, /opt/acme, becomes a home root, and every
other entry of it, such as /opt/acme/db, is labeled user_home_t in
file_contexts.homedirs, overriding the policy without a warning. The
file context check on the parent cannot catch this: nothing labels
/opt/acme itself, and a target labeled only in file_contexts.local or
deeper in a labeled tree is not seen either.

Take the parent of the substituted home as the root only if it is the
root that the rules give the whole tree holding the home, found the way
canonicalize_homedir_list() does by substituting the home of a user
without a rule of their own (<parent>/%{USERNAME}), or if it is the
directory the passwd entry puts the home in, which is a home root
without any rules. Otherwise use the tree root, as for any other user
of the tree. A rewritten tree (/srv -> /canonical, /srv/* ->
/canonical), an exception within it, and an exception that keeps a home
in its passwd directory (/srv -> /canonical with /srv/alice ->
/srv/special) still work as before; a home moved elsewhere no longer
makes a home root of its target's parent, and is labeled as its target
is.

A home that its rule keeps in the passwd directory keeps that directory
as its root even when the rules leave the tree without a usable root,
e.g. /srv -> / with /srv/alice -> /srv/special, so the tree root is
only looked up for other homes. tree_home_root() trims the result with
home_to_root(), like canonicalize_homedir_list().

Update test-genhomedircon-parent to the new roots, check that another
user of the tree is still labeled as a home and that a moved home is
not, and add the equivalence to a labeled directory, to one deeper in a
labeled tree, and the exception to a tree whose homes have no root.

Reference: ANT-2026-OOOJSY2Y
Fixes: f92613ac1bae ("libsemanage: canonicalize NSS homes before deriving their parent")
Signed-off-by: Stephen Smalley <stephen.smalley.work@gmail.com>
---
 libsemanage/src/genhomedircon.c               |  76 +++++++++++++
 .../regression/test_genhomedircon_parent.c    | 103 ++++++++++++++----
 2 files changed, 155 insertions(+), 24 deletions(-)

diff --git a/libsemanage/src/genhomedircon.c b/libsemanage/src/genhomedircon.c
index c26aaa4fc95e..30c4a277103b 100644
--- a/libsemanage/src/genhomedircon.c
+++ b/libsemanage/src/genhomedircon.c
@@ -547,6 +547,44 @@ static bool parse_uid_config(const char *file, const char *key, const char *sep,
 	return false;
 }
 
+/* Find the home root that a substitution rule gives the tree holding
+ * the home directory home: canonicalize the home of a user without a
+ * rule of their own in the same parent directory, as
+ * canonicalize_homedir_list() does, and strip the user name.  Sets
+ * *root to NULL if home_to_root() rejects the result.  Returns 0 on
+ * success, -1 on error. */
+static int tree_home_root(genhomedircon_settings_t *s, const char *home,
+			  char **root)
+{
+	char *parent = NULL, *other = NULL, *canonical = NULL;
+
+	*root = NULL;
+	parent = strdup(home);
+	if (!parent)
+		return -1;
+	semanage_rtrim(parent, '/');
+	if (asprintf(&other, "%s/%s", parent, TEMPLATE_USERNAME) < 0) {
+		free(parent);
+		return -1;
+	}
+	free(parent);
+	if (semanage_path_subs_canonicalize(s->local_subs, s->dist_subs, other,
+					    &canonical) < 0) {
+		free(other);
+		return -1;
+	}
+	if (canonical) {
+		free(other);
+		other = canonical;
+	}
+	if (!home_to_root(other)) {
+		free(other);
+		return 0;
+	}
+	*root = other;
+	return 0;
+}
+
 static int get_home_dirs(genhomedircon_settings_t *s, semanage_list_t **out)
 {
 	semanage_list_t *homedir_list = NULL;
@@ -693,6 +731,44 @@ static int get_home_dirs(genhomedircon_settings_t *s, semanage_list_t **out)
 		/* Substitutions can match the username component of the home. */
 		semanage_rtrim(path, '/');
 
+		/*
+		 * A rule may rewrite this one home rather than the tree
+		 * holding it, e.g. to make it equivalent to a directory
+		 * the policy labels.  The parent of such a target is no
+		 * home root: making it one would label all of its other
+		 * entries as user homes.  Use the root of the tree that
+		 * the home is in instead, as for its other users, unless
+		 * the rule keeps the home in the directory that the
+		 * passwd entry puts it in (an exception to a rule for the
+		 * whole tree, e.g. /srv -> /canonical with /srv/alice ->
+		 * /srv/special): that directory is a home root anyway
+		 * without the rules.
+		 */
+		{
+			char *root = NULL;
+			size_t plen =
+				strrchr(pwbuf->pw_dir, '/') - pwbuf->pw_dir;
+			bool own_parent = strlen(path) == plen &&
+					  !strncmp(path, pwbuf->pw_dir, plen);
+
+			/* the passwd directory needs no root from the rules */
+			if (!own_parent) {
+				if (tree_home_root(s, pwbuf->pw_dir, &root) < 0)
+					goto fail;
+				if (!root) {
+					free(path);
+					path = NULL;
+					continue;
+				}
+				if (strcmp(path, root)) {
+					free(path);
+					path = root;
+				} else {
+					free(root);
+				}
+			}
+		}
+
 		if (!semanage_list_find(homedir_list, path)) {
 			/*
 			 * Now check for an existing file context that matches
diff --git a/libsemanage/tests/regression/test_genhomedircon_parent.c b/libsemanage/tests/regression/test_genhomedircon_parent.c
index ae94bde1e498..78a82768e23a 100644
--- a/libsemanage/tests/regression/test_genhomedircon_parent.c
+++ b/libsemanage/tests/regression/test_genhomedircon_parent.c
@@ -135,35 +135,91 @@ static void put(const char *path, const char *text)
 	assert(fp && fputs(text, fp) >= 0 && fclose(fp) == 0);
 }
 
+static bool is_home_file(struct selabel_handle *labels, const char *path)
+{
+	char *context = NULL;
+	bool home_file;
+
+	if (selabel_lookup_raw(labels, &context, path, S_IFREG) < 0) {
+		assert(errno == ENOENT);
+		return false;
+	}
+	home_file = strstr(context, ":ssh_home_t:") != NULL;
+	free(context);
+	return home_file;
+}
+
+/* Is a file in the home of another user next to user_home labeled as one? */
+static bool other_user_is_home(struct selabel_handle *labels,
+			       const char *user_home)
+{
+	char key[512];
+	size_t len;
+
+	snprintf(key, sizeof(key), "%s", user_home);
+	len = strlen(key);
+	while (len > 1 && key[len - 1] == '/')
+		key[--len] = '\0';
+	*strrchr(key, '/') = '\0';
+	strcat(key, "/bob/ssh_key");
+	return is_home_file(labels, key);
+}
+
 int main(void)
 {
+	/* per_user: a rule moves this home out of the tree that holds
+	 * it, so the root is that of the tree (as for any other user in
+	 * it) and the home itself gets no home labels.
+	 * own_parent: a rule keeps this home in its passwd directory
+	 * while moving the rest of the tree, so that directory is the
+	 * root, and other users of the tree are not covered by it. */
 	const struct {
 		const char *home, *local, *dist, *parent;
+		bool per_user, own_parent;
 	} scenarios[] = {
 		{ "/srv/alice", "",
-		  "/srv /canonical\n/srv/alice /srv/special\n", "/srv" },
-		{ "/srv/alice", "", "", "/srv" },
-		{ "/srv/alice/", "", "/srv /canonical\n", "/canonical" },
-		{ "/srv/alice", "", "/srv/alice /canonical/alice\n",
-		  "/canonical" },
-		{ "/srv/team/alice", "", "/srv/* /canonical\n", "/canonical" },
+		  "/srv /canonical\n/srv/alice /srv/special\n", "/srv", false,
+		  true },
+		/* the same with a tree rule whose homes have no root */
+		{ "/srv/alice", "", "/srv /\n/srv/alice /srv/special\n", "/srv",
+		  false, true },
+		{ "/srv/alice", "", "", "/srv", false, false },
+		{ "/srv/alice/", "", "/srv /canonical\n", "/canonical", false,
+		  false },
+		{ "/srv/alice", "", "/srv/alice /canonical/alice\n", "/srv",
+		  true, false },
+		{ "/srv/team/alice", "", "/srv/* /canonical\n", "/canonical",
+		  false, false },
 		{ "/srv/team/alice", "", "/srv/*/alice /canonical/alice\n",
-		  "/canonical" },
+		  "/srv/team", true, false },
 		{ "/srv/alice", "/srv /middle\n", "/middle /canonical\n",
-		  "/canonical" },
+		  "/canonical", false, false },
 		{ "/srv/alice", "/srv /middle\n",
-		  "/middle/alice /canonical/alice\n", "/canonical" },
+		  "/middle/alice /canonical/alice\n", "/middle", true, false },
+		{ "/srv/alice", "",
+		  "/srv /canonical\n/srv/alice /special/alice\n", "/canonical",
+		  true, false },
 		{ "/srv/alice", "",
-		  "/srv /canonical\n/srv/alice /special/alice\n", "/special" },
+		  "/srv/alice /srv/special\n/srv /canonical\n", "/canonical",
+		  false, false },
 		{ "/srv/alice", "",
-		  "/srv/alice /srv/special\n/srv /canonical\n", "/canonical" },
-		{ "/srv/alice", "", "/srv/alice /\n", NULL },
-		{ "/srv/alice", "", "/srv/alice /alice\n", NULL },
-		{ "/srv/alice", "", "/srv/alice relative\n", NULL },
-		{ "/srv/alice", "", "/srv/alice /alice/\n", NULL },
-		{ "/srv/alice", "", "/srv/alice //\n", NULL },
-		{ "/", "", "", NULL },
-		{ "/alice", "", "", NULL },
+		  "/srv /canonical\n/srv/alice /canonical/other\n",
+		  "/canonical", false, false },
+		/* a home made equivalent to a directory the policy labels,
+		 * or to one deeper in a labeled tree */
+		{ "/srv/alice", "", "/srv/alice /opt/acme/www\n", "/srv", true,
+		  false },
+		{ "/srv/alice", "", "/srv/alice /opt/acme/www/sites/a\n",
+		  "/srv", true, false },
+		{ "/srv/alice", "", "/srv/alice /\n", NULL, false, false },
+		{ "/srv/alice", "", "/srv/alice /alice\n", NULL, false, false },
+		{ "/srv/alice", "", "/srv/alice relative\n", NULL, false,
+		  false },
+		{ "/srv/alice", "", "/srv/alice /alice/\n", NULL, false,
+		  false },
+		{ "/srv/alice", "", "/srv/alice //\n", NULL, false, false },
+		{ "/", "", "", NULL, false, false },
+		{ "/alice", "", "", NULL, false, false },
 	};
 	semanage_handle_t sh = { 0 };
 	sh.sepolh = sepol_handle_create();
@@ -255,12 +311,11 @@ int main(void)
 					assert(labels);
 					snprintf(key, sizeof(key), "%s/ssh_key",
 						 home);
-					char *context = NULL;
-					assert(selabel_lookup_raw(
-						       labels, &context, key,
-						       S_IFREG) == 0);
-					assert(strstr(context, ":ssh_home_t:"));
-					free(context);
+					assert(is_home_file(labels, key) ==
+					       !scenarios[i].per_user);
+					if (!scenarios[i].own_parent)
+						assert(other_user_is_home(
+							labels, home));
 					selabel_close(labels);
 					assert(unlink(fc) == 0);
 				}
-- 
2.56.1

