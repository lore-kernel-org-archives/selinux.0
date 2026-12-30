Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.160.181
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798660240;
	b=Ydmj7MAngNeOG6X3Ike9Pb+Pp01twmUx2DzZ6pshGgxHxbHNTyim1KjWaKSpN+wzQXGs
	 haOm0yZDPLX2DlnoctPjAeAcNKo64xbuidA29uBlvYaO/G3DIOKL94VRm9hrYOSBZOXzf
	 f+ElvTHZPdhy8D9qP20dkn6kj/nltRWDolmgNZsX4cIw9u2y3zSTOHKrNk/IYtqoybJts
	 Yma5tLc9ZpksFstlfns7ixWNZKaTKFyrRChKMYVh3qGwzuAtvlQGngxgmIZWu3TXNAmGK
	 LyV9MSu49Ek3p7AKhvyj6j3i8Wzlye022ukt+Vo2b4bG3iSCZELeW3XKzH6jjSp+YUg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798660240;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=kP003ULp/ph/Ml4tabnyGkrlCVU45kitIpc1HDLqhyo=;
	b=pujqfuIjEdarRQth2dfx0OsJwPVoJn+V45mbanQ+SrHi6WORzTVh+OYUWfXf21Nr6rWd
	 1WG14D7dhhUPZBDxb9lQlZpQWhi0nPz+XyYj0VrzZs6KEfajv/ichn+wuYFH6bxGPDnj+
	 HOdv8sGwAg/CplrGxLW0OzGhkSBIUa4xewcold35XulNM8uzQyzO3LSaAP+4XzHSmIt+6
	 slvdsN2HeomVpa1MxNB57TOt1jVPdWq7zmBPsTCQ4l8tspsJmJQG8oOEilajbq3c9HMXj
	 8URmAO8IH2lRYaAU5JftfmskPin4X0AZIFwDTc3GH7u76xf5yPP9X+O6IaUgeC8IdPw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=N7as4oYV;
	arc=none smtp.remote-ip=209.85.160.181
Received: from mail-qt1-f181.google.com (mail-qt1-f181.google.com [209.85.160.181])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 84093606A683
	for <selinux@vger.kernel.org>; Wed, 30 Dec 2026 19:50:40 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 84093606A683
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=N7as4oYV
Received: by mail-qt1-f181.google.com with SMTP id d75a77b69052e-56074c14164so87902981cf.0
        for <selinux@vger.kernel.org>; Wed, 30 Dec 2026 11:50:40 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798660239; x=1799265039; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=kP003ULp/ph/Ml4tabnyGkrlCVU45kitIpc1HDLqhyo=;
        b=N7as4oYV4YFoszlIzjDGXCKXmQvnCiu2ZJJdG4ohtuIimMG3ERZJ32DFTLnmDIUstq
         93/bMR5PGiGYBvo2ruvii30LZU6I4DTb954QKZuL02hVEm0rr+gUj2FJAhotxy1dHpdO
         AUV78dD+1JK15ZDC/QwjsapmM+nTmFhPbBZn4K2mfAoGuS5QaRVyjZsX5gd0rVJ+RVAg
         sz3WEfPIwOwzsYHanXN4Ue6Tue0HTMgjUrO5kSM1NwLjvxRwdbs1F1yf3znZReyh5cHh
         KvG4FFw5Pl21hI/qbLjdOoxHtpoCjnpZVsBeblRDnbOeJJFrZI9D7hMqUIMOhZkVWz/d
         qpYg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798660239; x=1799265039;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=kP003ULp/ph/Ml4tabnyGkrlCVU45kitIpc1HDLqhyo=;
        b=Wd0Yd+L9PsaOIW2zQ5CkjTjcpCl5XJRE0d6bFlpX1lBPNSrZUudV8NEcQ5A805O9fy
         clUKx7TsRvsd8uUIsYVKMdFzkECh4UESp4EF5stVXSvk21i72U3AreIEtctFhbwcIiY2
         FOMt2lpMyQ8Wnz0HNSxR7pNIBaSk6E7iyn61/iUu9orQ+lg92mHbP72ZM+q0hbQIHrXj
         SBsdrTRMK84fzCsqvUWxIKTdC/lt/paeTgs7FA+fMrl+YFRIpq+GDy6PTqEH5iKE87ng
         YHMFy/DtflBUo8ZdAvuMipSrsQy+CEgIsSyjfJva0oc+xlmoNiguSViMRtDmfZzTHOaK
         Z9hg==
X-Gm-Message-State: AB4q+uEdwWyGoiKCy0njyAn7aJ5B0981gimi6vsnMywX3UOPXV2R87NX
	HwwdQ1YIlIW/vQgBzPNb1fk2rJ9xc5XSdMuHYfqEYS8s2gQYu1uue2FQFwWYIylk
X-Gm-Gg: AZFdTZdmEElvgg9TGIfv/L7aIc6kLugqcmcj2mT1izJbH/Q7AQGqLfNmds1j0E3rdSV
	xpWpQkk+EEqDcQzbjSO7cganve4YSecYWBPWkpPrNyMox//+8ceBtF1DAxkExZTE/Nme1362XPS
	f4DiL3E3vJUCjzqCp/bEqUDayUSl7oHJSsSbmo+ZimAR26LQRCPSzluqjgwkvKXnQrn9Sq4t9Iz
	1HPZspcgIPYjWch29tqr1VpFJ31Hy4+K+hUHfi0g1znKcmYdZH3YoLL+kn1DXtthrq1VA9jeY85
	BOygjGAUe0mFR/cpTkr9JR7480dDxX5HkC1KujTssHwD2tHK8CKWRdT/tcVChPzolfJdNY+Rlpm
	JOKe0bkiGQISmQJjJ+YF1Y41ZIipxV1Nkc4X1pFfZcNl9538z3ga6ZiucOjEzTlMf5jG06VQ8Zo
	vrTObRdYonKgRDE8Ft4r5HBFQ6mV/CCPHDhGdyqb9Tpdkq1UVsZMFtX8i8KTNiRQLe+NaRRAW9R
	egv/v+WGLEf0tFHcvL3mN/xucx+z8+lLviX/NbtQaCl8nQmeA4KQFF1aMK23zrk5I+fACBXXfi9
	chZqb9zql+9wmTCjwa6O46fPeREzJSMPkiGeVcmG2gormwxfBzJUHjcT2OJBt+fdu2wz6y7zM+a
	GuGAaZXxYbKw9jlfL6Z2U9s0sWSglxl1Ucr+gMDjpPr81ZDWrhXq2ITXRUcefuL66Mm4rZuYoSZ
	O+J4HzcL0FJRg6rzXxZYkVRf+whs9mcyO+Zov4HJyCCfkiUC8fzkGpDVzhOvhhY7dYK+fC
X-Received: by 2002:a05:6214:5d0e:b0:924:9392:572b with SMTP id 6a1803df08f44-9249fcb71d0mr569611506d6.31.1798660239536;
        Wed, 30 Dec 2026 11:50:39 -0800 (PST)
Received: from fedora (ec2-52-70-167-183.compute-1.amazonaws.com. [52.70.167.183])
        by smtp.gmail.com with ESMTPSA id 6a1803df08f44-9248314a9basm269284746d6.21.2026.12.30.11.50.39
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 30 Dec 2026 11:50:39 -0800 (PST)
From: Stephen Smalley <stephen.smalley.work@gmail.com>
To: selinux@vger.kernel.org
Cc: plautrba@redhat.com,
	omosnacek@gmail.com,
	jason@perfinion.com,
	jwcart2@gmail.com,
	cathy.hu@suse.com,
	Stephen Smalley <stephen.smalley.work@gmail.com>
Subject: [PATCH 30/37] libsemanage: genhomedircon: label a group member in a labelled home root
Date: Wed, 30 Dec 2026 14:48:00 -0500
Message-ID: <20261230194807.4107545-31-stephen.smalley.work@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261230194807.4107545-2-stephen.smalley.work@gmail.com>
References: <20261230194807.4107545-2-stephen.smalley.work@gmail.com>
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

A member of a group that has a login mapping gets no home directory
contexts when a file context of the policy matches its home
directory, since commit 791e86930c57: the account of a service does
not get the contexts of a user for a directory such as /var/www.
Since commit 4e50cc4ed299 a file context that ends in "(/.*)?" matches
all that is below its directory as well.

That takes the home directory contexts from ordinary users whose home
root is in a tree that the policy labels as a whole.  /export/home is
a home root whenever that directory exists, and the home roots of
/etc/default/useradd and libuser.conf are used as they are, while
policies have entries such as

    /export(/.*)?    system_u:object_r:usr_t:s0

With a login mapping for its group, a member with the home /export/home/erin
is left out with the warning that its home directory has a file
context in the policy.  Up to 3.12.1 it got its contexts.

Such an entry does not tell a directory in the home root from the
homes of the users there: it labels them all alike, and the entries
that genhomedircon writes for the home root take its place.  Do not
count a file context for a whole tree that holds the home root, for a
member whose home is in or below a home root.

That an entry matches the home root and the home does not show that
it is one: /home(/svc(/.*)?)? matches /home and /home/svc, and labels
no other home in /home.  Only an entry that is known to label the
whole tree is left out, which is the path of the home root or of a
directory above it, with nothing in it that is special in an
expression, followed by "(/.*)?".  Every other file context that
matches the home counts as before, also one that labels the tree in
another way, such as /(export|srv)(/.*)?: its member is left out with
the warning, as since 4e50cc4ed299.  A file context for a directory in
the home root counts, as one for /home/svc(/.*)?, and so does every
file context for a home that is in no home root.

The check of the homes that are read from the password file does not
set a home root, so its handle starts out as zeroes.

The test has members with homes in and below /export/home, with and
without that home root, and the account of a service whose home in
/home the policy labels.  It also has expressions that match a home
root and one home in it, which count, and ones for the tree that are
more than a path, which count as well.

Fixes: 4e50cc4ed299 ("libsemanage: genhomedircon: refuse a home root inside a labelled tree")
Signed-off-by: Stephen Smalley <stephen.smalley.work@gmail.com>
---
 libsemanage/src/genhomedircon.c               |  73 ++++++++++++-
 .../regression/test_genhomedircon_group.c     | 102 +++++++++++++++++-
 2 files changed, 171 insertions(+), 4 deletions(-)

diff --git a/libsemanage/src/genhomedircon.c b/libsemanage/src/genhomedircon.c
index 3b242546d28f..dbd21d6dd16a 100644
--- a/libsemanage/src/genhomedircon.c
+++ b/libsemanage/src/genhomedircon.c
@@ -145,6 +145,9 @@ typedef struct {
 	semanage_handle_t *h_semanage;
 	const char *dir;
 	int matched;
+	/* a home root that dir is below: a file context for a whole tree
+	 * that holds it does not count as one for dir */
+	const char *within;
 } fc_match_handle_t;
 
 typedef struct IgnoreDir {
@@ -584,6 +587,28 @@ static bool ends_in_escape(const char *expr, size_t len)
 	return n % 2;
 }
 
+/* Tell whether the first len characters of expr are known to label all of a
+ * tree that holds dir: the path of dir or of a directory above it, as it
+ * is, and then "(/.*)?".  Any other expression is not, also where it does
+ * match dir and all that is below it: "/home(/svc(/.*)?)?" matches /home
+ * and /home/svc, and no other home in /home.
+ */
+static bool labels_tree_with(const char *expr, size_t len, const char *dir)
+{
+	static const char tail[] = "(/.*)?";
+	size_t path;
+
+	if (len < sizeof(tail) || strncmp(expr + len - (sizeof(tail) - 1), tail,
+					  sizeof(tail) - 1) != 0)
+		return false;
+	path = len - (sizeof(tail) - 1);
+	/* nothing but a path up to the "(" */
+	if (strcspn(expr, ".[]()*+?{}|\\^$") != path)
+		return false;
+	return strncmp(dir, expr, path) == 0 &&
+	       (dir[path] == '\0' || dir[path] == '/');
+}
+
 /* Helper function called via semanage_fcontext_iterate() */
 static int fcontext_matches(const semanage_fcontext_t *fcontext, void *varg)
 {
@@ -684,6 +709,16 @@ static int fcontext_matches(const semanage_fcontext_t *fcontext, void *varg)
 	 */
 	rc = pcre2_match(re, (PCRE2_SPTR)handp->dir, PCRE2_ZERO_TERMINATED, 0,
 			 0, match_data, NULL);
+	/*
+	 * An entry for a tree that holds the home root labels all the homes
+	 * in that root alike, and the entries for the home root take its
+	 * place for them: it does not tell dir from the homes of users.
+	 * That it matches the home root as well does not show that: only
+	 * an entry that is known to label the whole tree is left out.
+	 */
+	if (rc != PCRE2_ERROR_NOMATCH && handp->within &&
+	    labels_tree_with(oexpr, len, handp->within))
+		rc = PCRE2_ERROR_NOMATCH;
 	if (rc != PCRE2_ERROR_NOMATCH)
 		handp->matched = 1;
 
@@ -870,7 +905,7 @@ static int get_home_dirs(genhomedircon_settings_t *s, semanage_list_t **out)
 	semanage_list_t *user_homes = NULL;
 	semanage_list_t *shells = NULL;
 	semanage_list_t *r;
-	fc_match_handle_t hand;
+	fc_match_handle_t hand = { 0 };
 	char *path = NULL;
 	char *home = NULL;
 	struct passwd *pwbuf;
@@ -1797,6 +1832,29 @@ static const char *home_root_within(const semanage_list_t *roots,
 	return found;
 }
 
+/* Return the home root that the directory dir is below, the one with the
+ * longest name if there are several, or NULL if there is none. */
+static const char *home_root_above(const semanage_list_t *roots,
+				   const char *dir)
+{
+	const char *found = NULL;
+	size_t flen = 0;
+
+	for (; roots; roots = roots->next) {
+		const char *root = roots->data;
+		size_t rlen = strlen(root);
+
+		while (rlen > 1 && root[rlen - 1] == '/')
+			rlen--;
+		if (rlen > 1 && rlen > flen && !strncmp(dir, root, rlen) &&
+		    dir[rlen] == '/') {
+			found = root;
+			flen = rlen;
+		}
+	}
+	return found;
+}
+
 /* Return whether the directory dir lies in a home root, not deeper. */
 static bool in_home_root(const semanage_list_t *roots, const char *dir)
 {
@@ -2058,9 +2116,18 @@ retry:
 		 * A group can hold accounts that are no users, such as the
 		 * one of a service that has the group as its primary group.
 		 * A directory that the policy labels does not become the
-		 * home directory of a user on account of a group.
+		 * home directory of a user on account of a group.  A file
+		 * context for a tree that the home root is in, such as one
+		 * for /export where /export/home is a home root, labels no
+		 * home in that root once the home root has its entries: it
+		 * is one for the directory only if it is not one for the
+		 * home root as well.
 		 */
-		fc_match_handle_t hand = { .dir = home, .matched = 0 };
+		fc_match_handle_t hand = {
+			.dir = home,
+			.matched = 0,
+			.within = home_root_above(s->home_roots, home),
+		};
 
 		if (semanage_fcontext_iterate(s->h_semanage, fcontext_matches,
 					      &hand) == STATUS_ERR) {
diff --git a/libsemanage/tests/regression/test_genhomedircon_group.c b/libsemanage/tests/regression/test_genhomedircon_group.c
index c821c970b2af..7a6308234077 100644
--- a/libsemanage/tests/regression/test_genhomedircon_group.c
+++ b/libsemanage/tests/regression/test_genhomedircon_group.c
@@ -16,6 +16,12 @@
  * directory that the policy labels */
 static char bob[] = "bob", carol[] = "carol", dave[] = "dave", zed[] = "zed";
 static char twice[] = "twice", www[] = "www", www_home[] = "/var/www";
+/* The homes of erin and frank are in and below the home root /export/home,
+ * which is in a tree that the policy labels; svc is the account of a
+ * service whose home in the home root /home the policy labels by itself. */
+static char erin[] = "erin", erin_home[] = "/export/home/erin";
+static char frank[] = "frank", frank_home[] = "/export/home/lab/frank";
+static char svc[] = "svc", svc_home[] = "/home/svc";
 
 static const struct passwd users[] = {
 	{ .pw_name = bob, .pw_uid = 2001, .pw_gid = 2001 },
@@ -24,12 +30,18 @@ static const struct passwd users[] = {
 	{ .pw_name = zed, .pw_uid = 2004, .pw_gid = 2502 },
 	{ .pw_name = twice, .pw_uid = 2005, .pw_gid = 2005 },
 	{ .pw_name = www, .pw_uid = 33, .pw_gid = 33, .pw_dir = www_home },
+	{ .pw_name = erin, .pw_uid = 2006, .pw_gid = 2006, .pw_dir = erin_home },
+	{ .pw_name = frank,
+	  .pw_uid = 2007,
+	  .pw_gid = 2007,
+	  .pw_dir = frank_home },
+	{ .pw_name = svc, .pw_uid = 34, .pw_gid = 34, .pw_dir = svc_home },
 };
 
 static struct {
 	const char *name;
 	gid_t gid;
-	char *members[3];
+	char *members[4];
 } groups[] = {
 	{ "interns", 2500, { bob, zed } },
 	{ "engineers", 2501, { bob, carol } },
@@ -39,6 +51,7 @@ static struct {
 	{ "doubles", 2505, { twice, twice } },
 	{ "www-data", 33, { NULL } },
 	{ "webteam", 2506, { bob, www } },
+	{ "remote", 2507, { erin, frank, svc } },
 };
 
 /* The file contexts of the policy */
@@ -53,6 +66,8 @@ static const struct {
 	{ "/var/www(/.*)?", SEMANAGE_FCONTEXT_ALL },
 	{ "/var/www/cgi-bin(/.*)?", SEMANAGE_FCONTEXT_ALL },
 	{ "/srv/([^/]*/)?www(/.*)?", SEMANAGE_FCONTEXT_ALL },
+	{ "/export(/.*)?", SEMANAGE_FCONTEXT_ALL },
+	{ "/home/svc(/.*)?", SEMANAGE_FCONTEXT_ALL },
 };
 
 static genhomedircon_settings_t s;
@@ -337,6 +352,66 @@ static void test_fcontext_matches(semanage_handle_t *sh)
 	assert(matches > 20 && matches < 200);
 }
 
+/* A file context for a tree that holds the home root of a directory does
+ * not count as one for the directory.  Only an expression that is known to
+ * label the whole tree is such a file context: the path of the home root or
+ * of a directory above it, and "(/.*)?". */
+static void test_fcontext_of_tree(semanage_handle_t *sh)
+{
+	static const struct {
+		const char *expr;
+		const char *dir;
+		const char *within;
+		int matched;
+	} cases[] = {
+		{ "/export(/.*)?", "/export/home/erin", "/export/home", 0 },
+		{ "/export/home(/.*)?", "/export/home/erin", "/export/home",
+		  0 },
+		{ "/export(/.*)?", "/export/home/lab/frank", "/export/home",
+		  0 },
+		{ "/home(/.*)?", "/home/svc", "/home", 0 },
+		/* without a home root, and for the home or a directory in
+		 * the home root */
+		{ "/export(/.*)?", "/export/home/erin", NULL, 1 },
+		{ "/export/home/erin(/.*)?", "/export/home/erin",
+		  "/export/home", 1 },
+		{ "/export/home/lab(/.*)?", "/export/home/lab/frank",
+		  "/export/home", 1 },
+		{ "/home/svc(/.*)?", "/home/svc", "/home", 1 },
+		/* matches the home root and this home, and no other home */
+		{ "/home(/svc(/.*)?)?", "/home/svc", "/home", 1 },
+		{ "/home(/svc)?", "/home/svc", "/home", 1 },
+		{ "/home|/home/svc(/.*)?", "/home/svc", "/home", 1 },
+		{ "/home(/s[^/]*)?(/.*)?", "/home/svc", "/home", 1 },
+		/* labels the tree, but is not known to: more than a path */
+		{ "/(export|srv)(/.*)?", "/export/home/erin", "/export/home",
+		  1 },
+		{ "/exp.rt(/.*)?", "/export/home/erin", "/export/home", 1 },
+		{ "/export(/home)?(/.*)?", "/export/home/erin", "/export/home",
+		  1 },
+		/* a path that is no directory above the home root */
+		{ "/export/hom(/.*)?", "/export/home/erin", "/export/home", 0 },
+		{ "/exp(/.*)?", "/export/home/erin", "/export/home", 0 },
+	};
+
+	for (size_t i = 0; i < sizeof(cases) / sizeof(cases[0]); i++) {
+		fc_match_handle_t hand = { .dir = cases[i].dir,
+					   .within = cases[i].within };
+		semanage_fcontext_t *fcontext =
+			make_context(sh, cases[i].expr, SEMANAGE_FCONTEXT_ALL);
+
+		assert(fcontext_matches(fcontext, &hand) == 0);
+		if (hand.matched != cases[i].matched) {
+			fprintf(stderr, "%s on %s in %s: %d, expected %d\n",
+				cases[i].expr, cases[i].dir,
+				cases[i].within ? cases[i].within : "no root",
+				hand.matched, cases[i].matched);
+			assert(0);
+		}
+		semanage_fcontext_free(fcontext);
+	}
+}
+
 static void count_msg(void *arg, semanage_handle_t *sh, const char *fmt, ...)
 {
 	(void)arg;
@@ -556,6 +631,30 @@ int main(void)
 	assert(labeled == 0 && count_users() == 1);
 	reset();
 
+	/*
+	 * A file context for a tree that a home root is in does not keep a
+	 * member whose home is in or below that home root from its entry:
+	 * the entries for the home root take the place of that file context.
+	 * One for a directory in the home root does, as before.  Without
+	 * the home root the file context for the tree counts.
+	 */
+	assert(map_group("user_u", "%remote") == STATUS_SUCCESS);
+	assert(labeled == 3 && count_users() == 0);
+	reset();
+	assert(semanage_list_push(&s.home_roots, "/home") == 0);
+	assert(semanage_list_push(&s.home_roots, "/export/home") == 0);
+	assert(map_group("user_u", "%remote") == STATUS_SUCCESS);
+	assert(labeled == 1 && count_users() == 2);
+	assert(!strcmp(find_user(head, "erin")->home, "/export/home/erin"));
+	assert(!strcmp(find_user(head, "frank")->home,
+		       "/export/home/lab/frank"));
+	assert(!find_user(head, "svc"));
+	/* the account of a service outside of the home roots, as before */
+	assert(map_group("user_u", "%www-data") == STATUS_SUCCESS);
+	assert(labeled == 2 && count_users() == 2);
+	reset();
+	semanage_list_destroy(&s.home_roots);
+
 	/* file contexts that cannot be read are an error */
 	contexts_error = true;
 	assert(map_group("intern_u", "%interns") != STATUS_SUCCESS);
@@ -563,6 +662,7 @@ int main(void)
 	reset();
 
 	test_fcontext_matches(&sh);
+	test_fcontext_of_tree(&sh);
 
 	semanage_user_free(user);
 	sepol_handle_destroy(sh.sepolh);
-- 
2.56.1

