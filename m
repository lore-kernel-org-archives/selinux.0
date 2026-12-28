Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.222.174
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798492119;
	b=o+i88+kFTOyMAYwgecoNKb/mcF9dXFo0ce+9MgQY9qQteaaXWpLCHR71o7bdSE40Lw+b
	 0pADtU2sfX88Hig+tzMZpMLkFoMU3xVxSpjV6BVelSVuunxipORuPfv1xyJaJIWCPMr4J
	 ztAU/4GH+G6zOaQrYrGGho5/04+CBiTNE+iBg3qw0sXtnK3p41XrpPmaQHLTuosjV5U2l
	 w+mmsjXX22FUJgp9NrE/JVgrQT9hPO2E4aWc/heOtjzeF1Jb7/4lp2AfkgMwWNLz1o8ib
	 QS8XHf41k4J12p8KiEhpseDM248SSN0aTbi4cWHoFVxARFZVJ4Ehge3cA6Y6tqeo5YA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798492119;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=uj3gIP+sKbvLSjs/lfJKydYYlWfqn3aDIf7M9iQQC6I=;
	b=LhsYHWNVP/7+kD1hix7Yxkz+KVJY5k9ExqSYdW782ZJZUw50Nz7hZGLWjjKV+y5s1Pv2
	 CMIR8WmBIdfGUQO04TFfsADJ3qJf4F7l3rSeY8S59arurMLDY1fCcAp1bUbPKQq6F3gaK
	 q5VOr04rgn8963OoAWhWDohguB0IuGpM91sOM21bhD7EI2RQ6E6qsjqSlVwY6gqkTy8iv
	 dygIy2KMj2ynIEMbJ7GETX0jZsxnvITeuqvlobAzeok3mHf1Xzaz4wpAas4Y6hH9m0rCN
	 GI1jMROfuqYoTwHZrZEWxfHTxm4XuRPs4r5jg3ZSw7uqicAxQvPskQ/8s62PORn3+Xg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Ou2oetpb;
	arc=none smtp.remote-ip=209.85.222.174
Received: from mail-qk1-f174.google.com (mail-qk1-f174.google.com [209.85.222.174])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5026F606A684
	for <selinux@vger.kernel.org>; Mon, 28 Dec 2026 21:08:39 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5026F606A684
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Ou2oetpb
Received: by mail-qk1-f174.google.com with SMTP id af79cd13be357-952e8420bdbso584622085a.2
        for <selinux@vger.kernel.org>; Mon, 28 Dec 2026 13:08:39 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798492118; x=1799096918; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=uj3gIP+sKbvLSjs/lfJKydYYlWfqn3aDIf7M9iQQC6I=;
        b=Ou2oetpbqfvn0fdJwaebIkQhsBz6FE91LQYWlQUtXfSGGZ928t9/KFYV0VEmRmdtoj
         9dR+ECMO01VJpDBdDdynorZ5uWphs+Ajr1MtHVd9wnetUvmlfQaubP3bkdcW2aMb8Q5l
         pvpN03/8AM5fWP1cExJGAicIG8uFVpoLqYcpp6NDyerT3RlOTzNeRSglh0/+6U1gbMiR
         qrDvRYDDqtDp5R/mQEDvr1X9145HS0Txdj2Ajf7oE+0nVOdAnwumzEcXjQOYfplbeERw
         9BxJc7ml126wChgsxHli397DYPy0W/aQq3IeUaxFj3KVMW4XFh61H8OOQIjVHDRyyYjm
         qnWg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798492118; x=1799096918;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=uj3gIP+sKbvLSjs/lfJKydYYlWfqn3aDIf7M9iQQC6I=;
        b=ueoU9Puu2qXM8jRFeVDJXQgcFIpmo0pO5PBwg/c17cdHiZZIxBeRwVDxQpYQVXnLai
         McAWTYWZeBgsVkpSyM/uU7Oi8Z5OYdRZelbKlSS5uNrl0B1ReiPOH4uVKuAH7j76120Z
         qV8ZYf+HO2VqXIVNYvMw0drBXq2Qgqj4CzDaXR3OEeqnJseTDOh/ODnahlOfuB7JN/H6
         vTGO8fKvFBouX660SbhJaikZ2NlA+324L7AH3PnLJ0iwG0sMEcFmRvf/PV4UGQchrXgG
         gwolzxvESYSTnFFSl44kNVhp3RIJ4nnBH+tNWYAsBOfqg3m9LsFwOPs20ZNklujmP/CJ
         VpfA==
X-Gm-Message-State: AB4q+uGNygdtXeLC2dHzD2GbBBUatuugYKA03RB+PcY9khrZ9a4AiXwG
	7SEWpRhdOcVEP+CCXVyittSi020040E6GIKmj4pZHSC6vadU+U4/d4o3X+nraXNF
X-Gm-Gg: AZFdTZeFiovyoZ548lLDKhPY97JYZsia4AfPHn7dMfZnqimKbtL8p5vfl57VGmVPvcW
	EBc9XqSy2A1s07Px0YAjLU2xBlDFcoA73EXcVn4oB/Dd9PyqgyapClxTniTvwwKKlsGd1em5gCB
	1IEwrgn2DWAdN8rxSb1Lz6fo0bk/u0UU+ytNtRT8jWPF7m6LsYYzNGqLMX6UwCxieKufd/n1zQR
	HSjDwPsaoXvZ3i/aA2PtSIX93JosjtUpc+05+FT51pN8m98UUAu14+E/wzm3iXxbAWY35mzkiq1
	iW8tbyPDF0QMMA/2cS/rR4D7C7tCZGIsnU0iDu37Q0C2jW6Nqd319etqczpY6U/4qnatyDG8mQY
	ynQrcYjDPihoIWxC3MmfTgOEe3LEfoyBJ4hcAwxr05IOngsxkboxngQqpPmd9CjJ1o4oInL+Gh9
	VneN7h4jPe+wOfXbwmfp8fX+wps5LLazBamDeel6SDoYz9yNUz+e6zoC0FLmu+/QpM3QhH2Ky9j
	uUy9lAOJAcQD3esVUDd80xVQh5PZtFtuzj/oWNfnM8HPzDe2hepY0uJMKvBPihoRZ43EZNyixT/
	7JU516dQkTnQPVNaT7DhkgSlpZYzisiBtLHFybE3dbVAPWKyNt/Kpwim7cYCPwmxhtDI+HABmFY
	qfq9/rio1nSR44BAp2hldxIl34xKqSH1rJrc/sNLevTDLfoFqjaAZ9fyylVgLuG+j5Zp7Y6KUDq
	YCUDEDP7ouY6rQP8Bc9URGpDe38/xMlfrMLus8mImaR3bjHtJW05h31+II7HIx98cPr+IA
X-Received: by 2002:a05:620a:2981:b0:93e:c12c:9b6d with SMTP id af79cd13be357-9562cf9191cmr3868087885a.72.1798492118228;
        Mon, 28 Dec 2026 13:08:38 -0800 (PST)
Received: from fedora (ec2-52-70-167-183.compute-1.amazonaws.com. [52.70.167.183])
        by smtp.gmail.com with ESMTPSA id af79cd13be357-951df9f7de6sm2206175685a.26.2026.12.28.13.08.37
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 28 Dec 2026 13:08:37 -0800 (PST)
From: Stephen Smalley <stephen.smalley.work@gmail.com>
To: selinux@vger.kernel.org
Cc: plautrba@redhat.com,
	omosnacek@gmail.com,
	jason@perfinion.com,
	jwcart2@gmail.com,
	cathy.hu@suse.com,
	Stephen Smalley <stephen.smalley.work@gmail.com>
Subject: [PATCH 147/423] libsemanage: genhomedircon: keep the other members of a mapped group
Date: Mon, 28 Dec 2026 16:01:38 -0500
Message-ID: <20261228210648.3758819-147-stephen.smalley.work@gmail.com>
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

When an account is in two groups that both have a %group login
mapping, the commit says so and succeeds, but file_contexts.homedirs
lacks the entries of the members of the second group that come after
that account: their home directories are labeled for __default__.

get_group_users() stops at the first member that add_user() refuses
and returns what the group lookup has left in retval, which is 0.

For an account that is in two mapped groups, add_user() now warns that
the second mapping is not used for its home directory and goes on, so
the other members get their entries.  A member that its group lists
twice is no conflict.  A group that does not exist is left out as
before, with a warning in place of the error message.  A member that
cannot be added for another reason, such as no memory, fails the
commit, as it does for the login mapping of a user.

Not changed: a member whose password entry cannot be read is left
out, and a group that cannot be looked up fails the commit.

Reference: ANT-2026-HEQSAP5R
Fixes: ffc59f60150b ("libsemanage: genhomedircon - improve handling large groups")
Signed-off-by: Stephen Smalley <stephen.smalley.work@gmail.com>
---
 libsemanage/src/genhomedircon.c               |  36 ++-
 libsemanage/tests/.gitignore                  |   1 +
 libsemanage/tests/Makefile                    |   7 +
 .../regression/test_genhomedircon_group.c     | 284 ++++++++++++++++++
 4 files changed, 319 insertions(+), 9 deletions(-)
 create mode 100644 libsemanage/tests/regression/test_genhomedircon_group.c

diff --git a/libsemanage/src/genhomedircon.c b/libsemanage/src/genhomedircon.c
index 25d4aafdf9dc..f45b59c26b1c 100644
--- a/libsemanage/src/genhomedircon.c
+++ b/libsemanage/src/genhomedircon.c
@@ -1505,14 +1505,23 @@ static int add_user(genhomedircon_settings_t *s,
 {
 	if (selogin[0] == '%') {
 		genhomedircon_user_entry_t *orig = find_user(*head, name);
-		if (orig != NULL && orig->login[0] == '%') {
-			ERR(s->h_semanage,
-			    "User %s is already mapped to"
-			    " group %s, but also belongs to group %s. Add an"
-			    " explicit mapping for this user to"
-			    " override group mappings.",
-			    name, orig->login + 1, selogin + 1);
-			return STATUS_ERR;
+		if (orig != NULL && strcmp(orig->login, selogin) == 0) {
+			// listed more than once in the same group
+			return STATUS_SUCCESS;
+		} else if (orig != NULL && orig->login[0] == '%') {
+			/*
+			 * Only this user is left as it is: the other
+			 * members of the group still get their entries.
+			 */
+			WARN(s->h_semanage,
+			     "User %s is already mapped to"
+			     " group %s, but also belongs to group %s:"
+			     " the mapping of group %s is not used for the"
+			     " home directory of this user. Add an"
+			     " explicit mapping for this user to"
+			     " override group mappings.",
+			     name, orig->login + 1, selogin + 1, selogin + 1);
+			return STATUS_SUCCESS;
 		} else if (orig != NULL) {
 			// user mappings take precedence
 			return STATUS_SUCCESS;
@@ -1751,10 +1760,19 @@ static int get_group_users(genhomedircon_settings_t *s,
 		goto cleanup;
 
 	if (group == NULL) {
-		ERR(s->h_semanage, "Can't find group named %s.", grname);
+		/* Only this mapping is left out. */
+		WARN(s->h_semanage,
+		     "Can't find group named %s, ignoring its login mapping.",
+		     grname);
 		goto cleanup;
 	}
 
+	/*
+	 * The lookup has left 0 in retval: what fails from here on must not
+	 * be taken for success, with the rest of the group left out.
+	 */
+	retval = STATUS_ERR;
+
 	size_t nmembers = 0;
 	char **members = group->gr_mem;
 
diff --git a/libsemanage/tests/.gitignore b/libsemanage/tests/.gitignore
index b6697cf82280..66e2fffd9f0e 100644
--- a/libsemanage/tests/.gitignore
+++ b/libsemanage/tests/.gitignore
@@ -20,5 +20,6 @@ test-genhomedircon-default-root
 /test-port-legacy-range
 /test-setfiles-link
 /test-refresh-cil-checksum
+/test-genhomedircon-group
 /test-hll-filter
 test-genhomedircon-conflict
diff --git a/libsemanage/tests/Makefile b/libsemanage/tests/Makefile
index a474632565f6..80974c456526 100644
--- a/libsemanage/tests/Makefile
+++ b/libsemanage/tests/Makefile
@@ -41,6 +41,7 @@ clean distclean:
 	rm -f test-check-ext-changes
 	rm -f test-setfiles-link
 	rm -f test-refresh-cil-checksum
+	rm -f test-genhomedircon-group
 	rm -f test-pending-user
 
 test: all test-genhomedircon-parent test-ro-store-policydb test-read-lock-release test-install-stale-disabled test-ro-store-clear test-genhomedircon-user-home test-genhomedircon-default-root test-pending-user test-genhomedircon-minuid test-genhomedircon-conflict
@@ -66,6 +67,7 @@ test: all test-genhomedircon-parent test-ro-store-policydb test-read-lock-releas
 	./test-port-legacy-range
 	./test-setfiles-link
 	./test-refresh-cil-checksum
+	./test-genhomedircon-group
 	./test-hll-filter
 
 test-config-empty: regression/test_config_empty.c ../src/libsemanage.a
@@ -146,6 +148,11 @@ test: test-setfiles-link
 test-setfiles-link: regression/test_setfiles_link.c ../src/libsemanage.a
 	$(CC) $(CPPFLAGS) $(CFLAGS) $(LDFLAGS) -o $@ $^ $(LDLIBS)
 
+test: test-genhomedircon-group
+GROUP_WRAPS = getgrnam_r getpwnam_r getpwent setpwent endpwent semanage_path_subs_canonicalize
+test-genhomedircon-group: regression/test_genhomedircon_group.c ../src/genhomedircon.c ../src/libsemanage.a
+	$(CC) $(CPPFLAGS) $(CFLAGS) $(LDFLAGS) -o $@ $< ../src/libsemanage.a $(addprefix -Wl$(COMMA)--wrap=,$(GROUP_WRAPS)) $(LDLIBS)
+
 test: test-refresh-cil-checksum
 test-refresh-cil-checksum: regression/test_refresh_cil_checksum.c ../src/libsemanage.a
 	$(CC) $(CPPFLAGS) $(CFLAGS) $(LDFLAGS) -o $@ $^ $(LDLIBS)
diff --git a/libsemanage/tests/regression/test_genhomedircon_group.c b/libsemanage/tests/regression/test_genhomedircon_group.c
new file mode 100644
index 000000000000..8c2e145f28fe
--- /dev/null
+++ b/libsemanage/tests/regression/test_genhomedircon_group.c
@@ -0,0 +1,284 @@
+/* SPDX-License-Identifier: CC0-1.0 */
+#ifndef _GNU_SOURCE
+#define _GNU_SOURCE
+#endif
+#undef NDEBUG
+#include <assert.h>
+#include <stdarg.h>
+#include "../../src/genhomedircon.c"
+
+#define LARGE_GROUP_BUFLEN 8192
+
+/* bob is a member of interns and of engineers; zed is a member of interns
+ * and has staff as its primary group; dave's primary group is contractors;
+ * doubles lists its member twice */
+static char bob[] = "bob", carol[] = "carol", dave[] = "dave", zed[] = "zed";
+static char twice[] = "twice";
+
+static const struct passwd users[] = {
+	{ .pw_name = bob, .pw_uid = 2001, .pw_gid = 2001 },
+	{ .pw_name = carol, .pw_uid = 2002, .pw_gid = 2002 },
+	{ .pw_name = dave, .pw_uid = 2003, .pw_gid = 2504 },
+	{ .pw_name = zed, .pw_uid = 2004, .pw_gid = 2502 },
+	{ .pw_name = twice, .pw_uid = 2005, .pw_gid = 2005 },
+};
+
+static struct {
+	const char *name;
+	gid_t gid;
+	char *members[3];
+} groups[] = {
+	{ "interns", 2500, { bob, zed } },
+	{ "engineers", 2501, { bob, carol } },
+	{ "staff", 2502, { NULL } },
+	{ "admins", 2503, { carol, dave } },
+	{ "contractors", 2504, { NULL } },
+	{ "doubles", 2505, { twice, twice } },
+};
+
+static genhomedircon_settings_t s;
+static genhomedircon_user_entry_t *head;
+static semanage_user_t *user;
+static unsigned next_user, group_lookups, conflicts, missing_groups;
+static int lookup_error;
+static const char *fail_user;
+
+static void fill_passwd(struct passwd *pw, const struct passwd *entry,
+			char *buf, size_t buflen)
+{
+	static char shell[] = "/bin/bash";
+	int len = snprintf(buf, buflen, "/home/%s", entry->pw_name);
+
+	assert(len > 0 && (size_t)len < buflen);
+	*pw = *entry;
+	pw->pw_shell = shell;
+	pw->pw_dir = buf;
+}
+
+int __wrap_getpwnam_r(const char *name, struct passwd *pw, char *buf,
+		      size_t buflen, struct passwd **result);
+int __wrap_getpwnam_r(const char *name, struct passwd *pw, char *buf,
+		      size_t buflen, struct passwd **result)
+{
+	*result = NULL;
+	for (size_t i = 0; i < sizeof(users) / sizeof(users[0]); i++) {
+		if (strcmp(users[i].pw_name, name) != 0)
+			continue;
+		fill_passwd(pw, &users[i], buf, buflen);
+		*result = pw;
+		break;
+	}
+	return 0;
+}
+
+/* The home directory of one user cannot be worked out. */
+int __real_semanage_path_subs_canonicalize(const semanage_path_subs_t *local,
+					   const semanage_path_subs_t *dist,
+					   const char *path, char **result);
+int __wrap_semanage_path_subs_canonicalize(const semanage_path_subs_t *local,
+					   const semanage_path_subs_t *dist,
+					   const char *path, char **result);
+int __wrap_semanage_path_subs_canonicalize(const semanage_path_subs_t *local,
+					   const semanage_path_subs_t *dist,
+					   const char *path, char **result)
+{
+	if (fail_user && strcmp(path + strlen("/home/"), fail_user) == 0)
+		return -1;
+	return __real_semanage_path_subs_canonicalize(local, dist, path,
+						      result);
+}
+
+void __wrap_setpwent(void);
+void __wrap_endpwent(void);
+struct passwd *__wrap_getpwent(void);
+void __wrap_setpwent(void)
+{
+	next_user = 0;
+}
+void __wrap_endpwent(void)
+{
+}
+struct passwd *__wrap_getpwent(void)
+{
+	static struct passwd pw;
+	static char directory[64];
+
+	if (next_user >= sizeof(users) / sizeof(users[0]))
+		return NULL;
+	fill_passwd(&pw, &users[next_user++], directory, sizeof(directory));
+	return &pw;
+}
+
+int __wrap_getgrnam_r(const char *name, struct group *gr, char *buf,
+		      size_t buflen, struct group **result);
+int __wrap_getgrnam_r(const char *name, struct group *gr, char *buf,
+		      size_t buflen, struct group **result)
+{
+	group_lookups++;
+	*result = NULL;
+	if (lookup_error) {
+		errno = lookup_error;
+		return lookup_error;
+	}
+	/* as for a group with many members: the caller has to retry with
+	 * a larger buffer */
+	if (strcmp(name, "admins") == 0 && buflen < LARGE_GROUP_BUFLEN) {
+		errno = ERANGE;
+		return ERANGE;
+	}
+	for (size_t i = 0; i < sizeof(groups) / sizeof(groups[0]); i++) {
+		if (strcmp(groups[i].name, name) != 0)
+			continue;
+		assert(strlen(name) < buflen);
+		strcpy(buf, name);
+		gr->gr_name = buf;
+		gr->gr_passwd = buf + strlen(buf);
+		gr->gr_gid = groups[i].gid;
+		gr->gr_mem = groups[i].members;
+		*result = gr;
+		break;
+	}
+	return 0;
+}
+
+static void count_msg(void *arg, semanage_handle_t *sh, const char *fmt, ...)
+{
+	(void)arg;
+	(void)sh;
+	if (strstr(fmt, "is already mapped to"))
+		conflicts++;
+	if (strstr(fmt, "Can't find group named"))
+		missing_groups++;
+}
+
+static int map_group(const char *sename, const char *selogin)
+{
+	return get_group_users(&s, &head, user, sename, selogin);
+}
+
+static const char *login_of(const char *name)
+{
+	genhomedircon_user_entry_t *entry = find_user(head, name);
+
+	return entry ? entry->login : "";
+}
+
+static unsigned count_users(void)
+{
+	genhomedircon_user_entry_t *entry;
+	unsigned n = 0;
+
+	for (entry = head; entry; entry = entry->next)
+		n++;
+	return n;
+}
+
+static void reset(void)
+{
+	while (head)
+		pop_user_entry(&head);
+	conflicts = missing_groups = group_lookups = 0;
+	lookup_error = 0;
+}
+
+int main(void)
+{
+	semanage_handle_t sh = { .msg_callback = count_msg };
+
+	sh.sepolh = sepol_handle_create();
+	assert(sh.sepolh);
+	assert(semanage_user_create(&sh, &user) == 0);
+	s.h_semanage = &sh;
+
+	/* each member of a mapped group gets an entry */
+	assert(map_group("intern_u", "%interns") == STATUS_SUCCESS);
+	assert(count_users() == 2);
+	assert(!strcmp(login_of("bob"), "%interns"));
+	assert(!strcmp(login_of("zed"), "%interns"));
+
+	/*
+	 * bob is reached through a second group mapping: he keeps the first
+	 * one, a message says so, and the rest of the group gets its entries
+	 */
+	assert(map_group("staff_u", "%engineers") == STATUS_SUCCESS);
+	assert(conflicts == 1 && count_users() == 3);
+	assert(!strcmp(login_of("bob"), "%interns"));
+	assert(!strcmp(login_of("carol"), "%engineers"));
+	reset();
+
+	/* the same with the two mappings in the other order */
+	assert(map_group("staff_u", "%engineers") == STATUS_SUCCESS);
+	assert(map_group("intern_u", "%interns") == STATUS_SUCCESS);
+	assert(conflicts == 1 && count_users() == 3);
+	assert(!strcmp(login_of("bob"), "%engineers"));
+	assert(!strcmp(login_of("carol"), "%engineers"));
+	assert(!strcmp(login_of("zed"), "%interns"));
+	reset();
+
+	/* the same for a user that has the group as its primary group */
+	assert(map_group("intern_u", "%interns") == STATUS_SUCCESS);
+	assert(map_group("staff_u", "%staff") == STATUS_SUCCESS);
+	assert(conflicts == 1 && count_users() == 2);
+	assert(!strcmp(login_of("zed"), "%interns"));
+	reset();
+
+	/* a member that its group lists twice is no conflict */
+	assert(map_group("staff_u", "%doubles") == STATUS_SUCCESS);
+	assert(conflicts == 0 && count_users() == 1);
+	assert(!strcmp(login_of("twice"), "%doubles"));
+	reset();
+
+	/* a mapping for a group that does not exist is left out with a
+	 * message, and the mappings after it are used */
+	assert(map_group("staff_u", "%nosuchgroup") == STATUS_SUCCESS);
+	assert(missing_groups == 1 && count_users() == 0);
+	assert(map_group("intern_u", "%interns") == STATUS_SUCCESS);
+	assert(count_users() == 2);
+	reset();
+
+	/* a group that cannot be looked up is an error: nothing says that
+	 * it does not exist */
+	lookup_error = EIO;
+	assert(map_group("intern_u", "%interns") != STATUS_SUCCESS);
+	assert(missing_groups == 0 && count_users() == 0);
+	reset();
+
+	/* so is a member that cannot be added, whether the group lists it
+	 * or has it by its primary group */
+	fail_user = "zed";
+	assert(map_group("intern_u", "%interns") != STATUS_SUCCESS);
+	reset();
+	fail_user = "dave";
+	assert(map_group("staff_u", "%contractors") != STATUS_SUCCESS);
+	fail_user = NULL;
+	reset();
+
+	/* a mapping for the user itself takes precedence: no conflict */
+	assert(add_user(&s, &head, user, "bob", "user_u", "bob") ==
+	       STATUS_SUCCESS);
+	assert(map_group("intern_u", "%interns") == STATUS_SUCCESS);
+	assert(map_group("staff_u", "%engineers") == STATUS_SUCCESS);
+	assert(conflicts == 0 && count_users() == 3);
+	assert(!strcmp(login_of("bob"), "bob"));
+	assert(!strcmp(login_of("zed"), "%interns"));
+	assert(!strcmp(login_of("carol"), "%engineers"));
+	reset();
+
+	/* users with the group as their primary group are members, too */
+	assert(map_group("staff_u", "%contractors") == STATUS_SUCCESS);
+	assert(count_users() == 1);
+	assert(!strcmp(login_of("dave"), "%contractors"));
+	reset();
+
+	/* a lookup that had to be retried with a larger buffer succeeds */
+	assert(map_group("staff_u", "%admins") == STATUS_SUCCESS);
+	assert(group_lookups > 1 && count_users() == 2);
+	assert(!strcmp(login_of("carol"), "%admins"));
+	assert(!strcmp(login_of("dave"), "%admins"));
+	reset();
+
+	semanage_user_free(user);
+	sepol_handle_destroy(sh.sepolh);
+	printf("genhomedircon group members: all cases passed\n");
+	return 0;
+}
-- 
2.56.1

