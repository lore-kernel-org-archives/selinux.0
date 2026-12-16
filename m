Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.219.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797437739;
	b=uChYllzGchKmTXRg2/ikpM8eWszaBoh7x3aiGLpAUADNJJJxtmg0OKXCDavoPB7XZnri
	 o9eum2z7RpZ9Y6ewdavqHTMv/+n8J4S5T96Zf/7aE8P1Zp9dj2PpktoqJUpwyle6p9EF8
	 84FRLq3/URzfwZn5OiDcKEDMWkn2URujNUNKd/aaYQguJBRlVjS0aaikOq7sK93EnmZ7q
	 CcBkPPie3me0w0NiyR9SoIRuWVIN0RPOVg6O2cnv1UmbqssRxsXr3KNuMM8bwfNEuFUIu
	 /Q0kT5FRn+l0MYHAVx2ibqXvkr+xQDIx/S9+yZ7QDnHRyfYKmjwx0jmqIWDdjtKdblQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797437739;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=DdlQ3rJO7WKo9LCv9qWE24sf9zSOUErw9GJv7cf9gqY=;
	b=P1b+nuotNYTAJT1GiFfZlqFewmEE7lKgSnEtFS/FuROl4YMaMRNcqRPUdC+BXfJV+kWC
	 59w7nK3fH8ift3EEpJed1zvT7PYMI36DL3MAqNaq5nk4gSNbdtVHCRAV8EWcQkTYWy3GU
	 pFvAmJ2jWdlXVrCUd+fSneUmLMuUIKuzFptUKaxzlutx52+bF5VhLqSiuJFDckaZHgluk
	 E0AqX9o/FVw6Z825yOitrox/4p3PhHh8fqVjwpzn20VM36cKfHbWXGUPsnsagXhJB01Yt
	 xzvHakN5FPYF2yZW7mHp2tCEGocGbaiThcPY6yhMTtR0ZbhElpR7TrdKZrdvo9Xp/fw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=KNZCMpBN;
	arc=none smtp.remote-ip=209.85.219.52
Received: from mail-qv1-f52.google.com (mail-qv1-f52.google.com [209.85.219.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E8515606A320
	for <selinux@vger.kernel.org>; Wed, 16 Dec 2026 16:15:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E8515606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=KNZCMpBN
Received: by mail-qv1-f52.google.com with SMTP id 6a1803df08f44-91e7fc8265aso21024416d6.0
        for <selinux@vger.kernel.org>; Wed, 16 Dec 2026 08:15:38 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797437738; x=1798042538; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=DdlQ3rJO7WKo9LCv9qWE24sf9zSOUErw9GJv7cf9gqY=;
        b=KNZCMpBNNBlgYz2p5ipusJ5FDdSji3/kmGquTISmgZ9Z4at3hnuNZvhNU86cjcE/RL
         PfgDrb9I0bfLzWRwk4LKpOHzv0Sr4MF2k/fjjcOSQLSSdWYTFwTwhoWthgDl5rsTkXNG
         6QI67DteU4gd5qsPI1oS87/LnJCoO9vF8dVHf0LliVHqGBRx7TOi/bi0kjdNAJiNhNSX
         KyXUFa50iq0WRpCZE5f/wP+1yrvdPAHZlXc5v46l7VVDf1qO8B05fwUpXNU58PzNN85y
         7e18XMjfPBjBep98+gjRmcdf2o+D035exqGuq2/hVXgywC+yirwIrOjMG4NvSerPkAn8
         W3+w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797437738; x=1798042538;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=DdlQ3rJO7WKo9LCv9qWE24sf9zSOUErw9GJv7cf9gqY=;
        b=q1nNMHLymPUa4EtN3iKey2DNqJll/iDn7veIk83FpUI6D6n6z3a6++etGpFN9aYvGs
         +uAV/ozovBPQrzbuwnkQPUqDb8GYjEdjn0wqJVPrnufBIqi3RXVHgRtTbnf2WMTDSNjd
         jwm6rKuL1Hnui0fQNi+WkFZlDtXWpqNOYAnOce9V2eecadsGfQCxQwxqWAvbRU9NIkDo
         v5idzRTmaqYrU2w7Pk4zTgnfEhyx2hLG/YVhCxKojxxWZ9iWx0ImbTN/qaqp8qsC3d+/
         p1cVDCYzEQ7z69cV5dN5JCCptr01QQ5pxELvcLA2Y9VLtb+Axj7pf4KSH+KvuMBPAByR
         kd/Q==
X-Gm-Message-State: AB4q+uHjOhwWi62VtK+mqr7a5PIjsMl2Hpsa3E6Bpn6ZAMDvp9ps4NOZ
	lp9ru21zBhqThH8VADdQ/ywODPpxjheZKOkf71rnKO73Tx8jPYVGkQoFKwAwt3ur
X-Gm-Gg: AZFdTZdD93/xccuUo5DDm9ufU+eAy068jaE2nzysjXYnhRPUioqw1b9K3jXF7BDK0ji
	L+kXd4+0izj+wZsilPCgmCgH+zJeSz2RBAZQ0BhiaIUK7ltl7I4nMvxx+v+fXa9G6bLXIiiOR4y
	vitN+CpHe4HDlSOHfDTuBLmvVgbaIThDfCA6Bbqe+bvCpqggcp4s/GHR+G2u0iRmDqlGwFQz4dS
	WnOzbG/aj5G6Ku9P7PWn/SEHEYLDviR08WQR3rKYs4cPusQhdXMLb1V7rs4KlQOMT4pNSZvIrl5
	BKDGsWt2h0YDbOYRYxuRcZPzpOHi6bDCm1M+0Cyf2bf7SFLYYJCPYD5ukygJ6qIB8YRwKIG1zMS
	qnWT0Q7WmWDU/XbbAJDqg4GsbkN+WvRW1m+J8UUmT6CR6diOC2UsblVqlFuTmp9e5Rom/0R2Av8
	ZuIcnps9AbXtce+lwtgvY+ENTxIKkn5Z7wbRYRW+5Gydx3pglyydO7xvXXpmSQqN8FhaR18e+JG
	M5GQxGiQxDHIw3lWQIEFk/0b89SlEzStdNjZbvn2a2X880ro55aCc38RI61R05XSjuoy093T0vD
	82EDA5inVwhB20w96/aLt6d5QoDtM9+gB3oXCqKJ7594hTkUH9M6HT4UrsUb4pBZabzFP2OzWRY
	53v+3SWwNRUvCbYISzIFSQsm1R+wY32rqhy24suYdOQR9KKW52kGwGCkzGk4fR5oH24XQTrAyLa
	yMfDbxlA0t62AP8tQ/z7/l2AKmSiBt0Iw5lmUm10u6xEe1hLJRNtaWUoeBwsahhJICkSsb
X-Received: by 2002:a05:6214:4302:b0:922:e5f6:8aad with SMTP id 6a1803df08f44-92435823e34mr57445466d6.19.1797437737678;
        Wed, 16 Dec 2026 08:15:37 -0800 (PST)
Received: from fedora (ec2-52-70-167-183.compute-1.amazonaws.com. [52.70.167.183])
        by smtp.gmail.com with ESMTPSA id 6a1803df08f44-924358474acsm21417566d6.35.2026.12.16.08.15.37
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 08:15:37 -0800 (PST)
From: Stephen Smalley <stephen.smalley.work@gmail.com>
To: selinux@vger.kernel.org
Cc: plautrba@redhat.com,
	omosnacek@gmail.com,
	jason@perfinion.com,
	jwcart2@gmail.com,
	cathy.hu@suse.com,
	Stephen Smalley <stephen.smalley.work@gmail.com>
Subject: [PATCH v4 16/34] libsemanage: only use a rewritten home's parent when its tree was rewritten
Date: Wed, 16 Dec 2026 11:14:51 -0500
Message-ID: <20261216161510.920406-16-stephen.smalley.work@gmail.com>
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

