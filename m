Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.160.176
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797276838;
	b=3EEL0YKtvwTZaXD++04AnN8q7m7gycLSCrnO33XqtdafTEQCaDlA6709HMCqRId922Z4
	 4ir6V7DOaVhlWSrGKcqJzHZwHK7spP13uVwTg4eEaDTB496mynl+sN5V5Ub1odMWa2lw0
	 NVieaKbsQ0DEdv7uPiVq4AOuIoiJ4lvO5cblOeUtlF9yEmgCYvxwWicy5OhThHnYXgoHx
	 wMnPZ8I1TKIRlLk9WPBr+CKkczR5Vnnn5U6Nt0cljg41yBFW9ox9U/gxcfyCSIFUOY4Cr
	 LO1JRDBrrDBHXr0ylHsrte6SOMN81ZHsQNCymL5grcefFfRjlbduTjbgshjJ3gG0KoQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797276838;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=DdlQ3rJO7WKo9LCv9qWE24sf9zSOUErw9GJv7cf9gqY=;
	b=RE/YjEXM1A/0oiN1mMhkU2+5pdIeBhulCeZ28AVkfHqpkvOH5cOvkwl+Tq5M44OqV/gl
	 Abg5xW9LR1WtD82M9AlYf16RuXdKSLtWl/PoydGByJbkOapVNDqDNUoNKJ6GDiEOLaa8h
	 v0m96DSzEKwfQZZ3A8ptoegVWlVXw9kk2adcna51BgaDaFFD02aihF7VYRI5o/3FuUKHe
	 npPM6IbHfHBSsTtWW1ieuKIUFnPu76WeogtYFdoX+soty1SzwN53FHv2Gs0w7AIca55a+
	 jbsQ1QSUjMn721iNJdbGtHiaoreel3poRmmFXloSxbi/MYgl0dbxD3aMiUUAv6WI5jg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=wVtsV8WO;
	arc=none smtp.remote-ip=209.85.160.176
Received: from mail-qt1-f176.google.com (mail-qt1-f176.google.com [209.85.160.176])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0903C606A32E
	for <selinux@vger.kernel.org>; Mon, 14 Dec 2026 19:33:57 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0903C606A32E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=wVtsV8WO
Received: by mail-qt1-f176.google.com with SMTP id d75a77b69052e-55e6cf94434so41596261cf.3
        for <selinux@vger.kernel.org>; Mon, 14 Dec 2026 11:33:57 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797276837; x=1797881637; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=DdlQ3rJO7WKo9LCv9qWE24sf9zSOUErw9GJv7cf9gqY=;
        b=wVtsV8WOUIpCQt1D3q5Q4N2K+4MCU3J4XPx+KrAEFLGx7Xsld7NTpItrN4mVrflRQU
         n9YTwkSrIc7MJzxG2aLVMO5jn0wz2fCrDZhkbB8Mk+iQuBET7FK+SM2QCAdseGCHddX8
         bN4IXjgDW/Go6p+vfETdJYGVsjkyZ7tq9eLgDZEgrp5lU/cg2Cj0c73J6mCGFXPBXwoN
         OXZtBEKC0si/RNHncv4+zDQwV66ykLUSQMMR7hN4lqUUI698HGEdtztQs7eYzcvGfSe+
         E3LbuHq+hvCXTpFEJuMdddS2s/qdTyaSuqNNgRandSQ/9C7QoyXNbvq0x1TxIggzM5ij
         WTKg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797276837; x=1797881637;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=DdlQ3rJO7WKo9LCv9qWE24sf9zSOUErw9GJv7cf9gqY=;
        b=J/DNxNDG/QSCy5+ETTi0E8d6fc5dcxCuP6tvbnn0JLorlLzdJOZlS8r4G9dkoWOvLN
         BUlQm3LH6Un7Nu1zsx4T+onbGF3SU26Fqmyasgd20JwtWX5AiImn6S7sD3/Osq2vQuol
         5JL5KxU45rHbSR4dHhJ8//3TyWPQNlHgGr9u5ScxKokCxaVZO3iAQYTEbzh+CzyMRRtL
         bGc8iaucCXUiHtw5nm/2yA040EqfGx+Zedrgxg+gM8Nq+bq3P04ZhsC3O6GHDP4ilSG+
         X1mhJfkeEDKdEB0+9PixV0qJgMw5FfEvX4d2sIkzvNNrhQj3RdRkzzFBhRY3gzjWmD4W
         Bmig==
X-Gm-Message-State: APuU4Z/vlJwwcvY/pUeDjaVb4+qyHmdcjPUb+MRVqGuS6vIPzHnsOmV/
	QraV6vtF1VYMCI/+0YmYjYmvQpOrFkzaNSkgoCQYDjvV/Zo3yQZS686Z0ipuyrM/
X-Gm-Gg: AZFdTZcJRJ3DrTVDlvrfFqEvyuMmA5WRC3u6bXqoxSlL/IeLLTMsUPwIn6K95VbUjxy
	GBj3ly7OlnydLYuUZKIAd0A2VnvpBSgEbXciV4X33KzwuNLcD2I7pwGmxiM1GQbhGPt+KYdna+4
	EH2tyESeiTb/tajKIMSS9f852sAlIIcwoF5X1T9QZxmRJhmecvQh0XenVnCweSx5BAMXOf1GNyJ
	WcykDT3dWr6I7Kedkem0eOcPrQq8l6Z/IWJrzux4FeFtq4YjFAmv5oZCkvu+T68ZmNo9Djm1tQ+
	VtqwbGDFCfeZA4lCjEpMnsRtGJAkhgS+W3udANFD8SJwW1m8JYpio3nB1EJKbZltSuxePCuwrq9
	L0prVS0ZfCpMAdBStUKjrfsFCfoBlzt/n10jq3xqEJizy/RIu/nxLIOXa0wauo9ztcCuHw+iMXA
	qg52+S/skBEveGODQhbqbVUDGb2DIcWNEClCMXkx9mhFRx54x0YHfsvEfWaLXIzwg0QeTQOgbzu
	iafOmf/4SLB8TaD9QPvJT+oAXm+pYLIp7roUoTSDR7huSYacXf/dOTO3GTpE/9gt2OpYxY0VZnq
	IJwKdD9xPEvAlu07DCTJyTE0WfYqCkPAl7URgMmy1PANA/lp5/I198KAN1XPivBHCN3F76+OCvq
	jo//145eTqPvKZKYxOqA++gJfU/zShE1aNX6pXZkZv+HWXmXQuvnxJ4m/DXTyGZTphfD9f3q7IS
	EjwtNBjoirC4WtPqQvbpTnD1Sq8fkfiDS1MwY+WCWAjR5i23at9qcGOYhe9bbplDU1WzyH
X-Received: by 2002:a05:622a:1207:b0:560:2ded:9dde with SMTP id d75a77b69052e-5602ded9fa6mr8866521cf.22.1797276836787;
        Mon, 14 Dec 2026 11:33:56 -0800 (PST)
Received: from fedora (ec2-52-70-167-183.compute-1.amazonaws.com. [52.70.167.183])
        by smtp.gmail.com with ESMTPSA id d75a77b69052e-55f2a4e198esm47996151cf.3.2026.12.14.11.33.56
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 11:33:56 -0800 (PST)
From: Stephen Smalley <stephen.smalley.work@gmail.com>
To: selinux@vger.kernel.org
Cc: Stephen Smalley <stephen.smalley.work@gmail.com>
Subject: [RFC PATCH v2 12/33] libsemanage: only use a rewritten home's parent when its tree was rewritten
Date: Mon, 14 Dec 2026 14:32:31 -0500
Message-ID: <20261214193253.234257-12-stephen.smalley.work@gmail.com>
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

