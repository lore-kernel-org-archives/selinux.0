Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.222.169
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798492141;
	b=FA2U9gAklQlx1tGz9QrCBIXfBVgLJSi0InrH7OXQUuK3XiwWat/BtUJsdVVAL7ujW7Ts
	 R7zCHwFJk5wukwB4ezQzlcWSvPlAhhI4bvA23ttX2662es30Knf5h7UFT7Hqohkm9WNHs
	 hxZz8UBVMGgLLMQ4UNZUBloLce3M/EU16azRfMh4t+cz1cnpclrbXvCqvExhGsYP6E8CJ
	 8gw2YBc4Dpj/TOh54gKFeiDVEfKJQsw7YZsXZNB/+gC7k9QYnCeIGx2pANaQ3NqkAYtAi
	 tAU/tfua2pUrb6fk8EhPGi9c58J6u8nSDOffIIND6pTDZ6OkAJ06PpDG1hjqHSoiNBg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798492141;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=AQdtSIUq1P8PBvfi9W+/pkFOUb/tau1RDQca4VpkDes=;
	b=Oniylvus3mdX30L5Ea/MCExUZ7lqeJYPL6PtVwB6gy6K1n+7xeaZjHju9lXwt7UmHuZ/
	 vGvuyj4swpAKFSatKigpH9umzN9gt75X2eHDODLRWlU99KCWuVf+DudTxocd3Rodey+ne
	 fIgva+Pv3Tjr0lm1weYC6EB8r8ClUgL3i7GHsynKHAtbKhePQd5FZ156/44f4NWn868Ih
	 EUAkFpHjjWzTPE+Djx6sYhcIQ74zITEexviNMilIL9Aair8bLgt2jKuz+O1Rbbrerk4rc
	 dKx5wdkltDiDaeRbphvPKiEmhFVbmYV9WR9hDz1VGNuPy445DuJAv+d267+OExmto9w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=WK5f0hrH;
	arc=none smtp.remote-ip=209.85.222.169
Received: from mail-qk1-f169.google.com (mail-qk1-f169.google.com [209.85.222.169])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D650E606A68A
	for <selinux@vger.kernel.org>; Mon, 28 Dec 2026 21:09:00 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D650E606A68A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=WK5f0hrH
Received: by mail-qk1-f169.google.com with SMTP id af79cd13be357-95460a4e78cso689589385a.0
        for <selinux@vger.kernel.org>; Mon, 28 Dec 2026 13:09:00 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798492140; x=1799096940; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=AQdtSIUq1P8PBvfi9W+/pkFOUb/tau1RDQca4VpkDes=;
        b=WK5f0hrHI2ABK7mUGNjZwitUz/90GdRCdN69YcrON9cx8g6pTKe20fWvHa1kD6J5dN
         yRULx93LXvCjZyFZoUeGu/HPB2VUHwMoEI3yTXs+imfc6MNRKmnbTe+W8tboKWOshNeQ
         RYHH+HnN0ftmFPrpKY0YXgHTiAJPTO0maSCw3rZUVGYbUz26HT1apZMc1SNpj942tZWM
         crQKWIMhqbFac0bUHJRUSs9Ky006CR02qU9HxwkHravxyelwMsMlOUmKtqeow2qmdC5r
         kUKVyQEaEHihNF/tNkJLPXViEk5E+XFOmObn0NNjIcAatacprS0GLppNkZiF8lZ3FtHI
         Zy7A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798492140; x=1799096940;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=AQdtSIUq1P8PBvfi9W+/pkFOUb/tau1RDQca4VpkDes=;
        b=Fxf/GR4hgMdB9pwL/LVEcztOX7kppTDbwJ0E1E4wmYwmG2rKUIgPIJ2jG8v+nGgGDA
         IX3i/N4I2T2ZrHX0dBc71Va6m6FmQVa0Q6b9JqvLhp5GAzpUUYYe4btXnrKam5C1hvZE
         s5Jv8ZzfIdmBbkagGELUFb7cjV+rwOpNH3xNHpG6+Uquc4ZjwnVCulX032CKXUouEZa5
         LgmEWrYABL8nCYFOG6buVQbr3JYXOsCTRCvMmKMXnsBs7fm4uGQHRD5MLKb4X+SunBNr
         WhjJDxN5F3fnlEKGIv+9x8qKpAs6LUca9KzdI0CuRHnV7Jnp6EqgT5DcH1/1xzQpFNXO
         4PQw==
X-Gm-Message-State: AB4q+uHU5+fArCQDu0+nwu81fwACHw4qddMe0gOg+msWBFK4WlW/6BcD
	DkNI1DPUrdMJhU3sAgKh0xBfGrcZiZq4WkmhNwL15AVRUD3+VEoC3LiAhOouoLBO
X-Gm-Gg: AZFdTZdyWJkHQrdYhPM5jc4ytmnjE/6JWZbF8wZrUuk4RlFGfTpX1Kq3kZZHUf/GT+/
	O2J91LI2QIWPTw+lNhfs4eGLZGZzSVVO26DkaW4vkizYF6IUIqQhe29XHK+jnq4r4PtaC4Y2xN4
	Kz02OJ7vQRu5FPzYaykaNZelGwFqrGsjHL6SDGvFvIyqO48LoWbJAOzndYikOG+0SxbtfWSLNd/
	nUa/6XOX+UuR/elwuPFsovIQY2gHYJSbk3MdaRjeig9lP75usw7a78cJyKbKiHP0bsSXCEqm8iW
	uqYthjUAaPrHFjpO/GfKexPgNp500/BawYiPRONEIgTjZl3TjlU+D/AWu7ui9UM3D7Jr8Hz12l8
	XEEra9IBNYEdxiij3Y5puN4AUztOV0FxCXTQbKpTiDpuQ+f5dJxLTqKKBshiTArrj9BwKUw6Rwk
	+Xdo2L88hYmH8Kj5/Ah1vx65/AAK/0gncyL+i2r40HlQQYmyAYWPnjPgki1tyIHaq3D8HFjIVl/
	M3EYT3hX/We/KhN1DOw2hIibED92F4Dm4P+z+Do0W+gCPLGJ7zAuNXFI2IeiImyRXfP6/YY0RDj
	cC13+B6o+x4wMMLvkmzqLuCbtEHbeGgYh6r8i1kDvr4gBascpVvvQjgt0rLt4slXtX7oVDPjuwI
	FvkLUiy/NN3stxAxa1SySJC+3styd5Osy+Qy8xw37k5puA56VjSVd+UVQTbR4aSJtZr3Skh8yCM
	Uvi4ByTES9IH4ZJ9JJqHS2UtNXGz0hBppY9fvmjLw1omu1S6otC9UJmmP6OFumzaKNsT6N
X-Received: by 2002:a05:620a:630c:20b0:953:b1d3:8097 with SMTP id af79cd13be357-9562b2686f2mr2581238485a.25.1798492139856;
        Mon, 28 Dec 2026 13:08:59 -0800 (PST)
Received: from fedora (ec2-52-70-167-183.compute-1.amazonaws.com. [52.70.167.183])
        by smtp.gmail.com with ESMTPSA id af79cd13be357-951df9f7de6sm2206175685a.26.2026.12.28.13.08.59
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 28 Dec 2026 13:08:59 -0800 (PST)
From: Stephen Smalley <stephen.smalley.work@gmail.com>
To: selinux@vger.kernel.org
Cc: plautrba@redhat.com,
	omosnacek@gmail.com,
	jason@perfinion.com,
	jwcart2@gmail.com,
	cathy.hu@suse.com,
	Stephen Smalley <stephen.smalley.work@gmail.com>
Subject: [PATCH 184/423] libsemanage: genhomedircon: skip a group member that the policy labels
Date: Mon, 28 Dec 2026 16:02:15 -0500
Message-ID: <20261228210648.3758819-184-stephen.smalley.work@gmail.com>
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

A login mapping for a group makes genhomedircon write home directory
contexts for every account that the group lists or that has it as its
primary group.  That includes the accounts of services:

    # semanage login -a -s user_u %www-data

With www-data (uid 33, /usr/sbin/nologin, home /var/www) having that
group as its primary group, file_contexts.homedirs gets the home
directory contexts of user_u for /var/www, a directory that the policy
has file contexts of its own for.  Nothing is said about it.

The home roots already have a safeguard for this: a directory that a
file context of the policy matches is not used as one, with a warning.
Do the same for the members of a group.  A member whose home directory
has a file context in the policy gets no home directory contexts, and
a warning names the user, the directory and the group.  The other
members get theirs as before, whatever their UID and shell, since the
mapping is used for them when they log in.  A login mapping for the
account itself is used as it is: that names the account.

The check compiles the expressions of the policy for every member, so
leave out the ones that cannot match because the directory does not
start with what the expression starts with.  This finds the same file
contexts as before, also for the home roots.

Reference: ANT-2026-Z2G48KMQ
Fixes: 67b328a91c6f ("genhomedircon: add support for %group syntax")
Signed-off-by: Stephen Smalley <stephen.smalley.work@gmail.com>
---
 libsemanage/src/genhomedircon.c               |  47 +++++
 libsemanage/tests/Makefile                    |   4 +-
 .../regression/test_genhomedircon_group.c     | 198 +++++++++++++++++-
 .../regression/test_genhomedircon_user_home.c |  16 ++
 policycoreutils/semodule/genhomedircon.8      |   8 +
 5 files changed, 266 insertions(+), 7 deletions(-)

diff --git a/libsemanage/src/genhomedircon.c b/libsemanage/src/genhomedircon.c
index f45b59c26b1c..bb315368d681 100644
--- a/libsemanage/src/genhomedircon.c
+++ b/libsemanage/src/genhomedircon.c
@@ -542,6 +542,24 @@ static int fcontext_matches(const semanage_fcontext_t *fcontext, void *varg)
 #undef rstrip_oexpr_len
 #undef rstrip_oexpr
 
+	/*
+	 * The expression is matched from the start of dir, so what it has
+	 * before its first special character has to be the start of dir,
+	 * less a last character that is made optional.  Do not compile an
+	 * expression that cannot match for that reason: this is done for
+	 * every member of a group.  Alternatives have no common start.
+	 */
+	if (!memchr(oexpr, '|', len)) {
+		size_t lit = strcspn(oexpr, ".[]()*+?{}|\\^$");
+
+		if (lit > len)
+			lit = len;
+		if (lit > 0 && lit < len && strchr("*?{", oexpr[lit]))
+			lit--;
+		if (strncmp(handp->dir, oexpr, lit) != 0)
+			return 0;
+	}
+
 	/* Anchor oexpr at the beginning and append pattern to eat up trailing slashes */
 	if (asprintf(&expr, "^%.*s/*$", (int)len, oexpr) < 0)
 		return -1;
@@ -1707,6 +1725,35 @@ retry:
 		}
 	}
 
+	if (selogin[0] == '%') {
+		/*
+		 * A group can hold accounts that are no users, such as the
+		 * one of a service that has the group as its primary group.
+		 * A directory that the policy labels does not become the
+		 * home directory of a user on account of a group.
+		 */
+		fc_match_handle_t hand = { .dir = home, .matched = 0 };
+
+		if (semanage_fcontext_iterate(s->h_semanage, fcontext_matches,
+					      &hand) == STATUS_ERR) {
+			free(canonical_home);
+			retval = STATUS_ERR;
+			goto cleanup;
+		}
+		if (hand.matched) {
+			WARN(s->h_semanage,
+			     "The home directory %s of user %s, a member of"
+			     " group %s, has a file context in the policy:"
+			     " it is not labeled as a home directory."
+			     " Add an explicit mapping for this user to"
+			     " label it as one.",
+			     hand.dir, name, selogin + 1);
+			free(canonical_home);
+			retval = STATUS_SUCCESS;
+			goto cleanup;
+		}
+	}
+
 	retval = push_user_entry(head, true, name, uid, gid, sename, prefix,
 				 home, level, selogin, homedir_role);
 	free(canonical_home);
diff --git a/libsemanage/tests/Makefile b/libsemanage/tests/Makefile
index 80974c456526..73159076b735 100644
--- a/libsemanage/tests/Makefile
+++ b/libsemanage/tests/Makefile
@@ -121,7 +121,7 @@ test-stale-linked: regression/test_stale_linked.c ../src/libsemanage.a
 	$(CC) $(CFLAGS) $(LDFLAGS) -o $@ $^ $(LDLIBS)
 
 test-genhomedircon-user-home: regression/test_genhomedircon_user_home.c ../src/genhomedircon.c ../src/libsemanage.a
-	$(CC) $(CPPFLAGS) $(CFLAGS) -D_GNU_SOURCE -ffunction-sections -fdata-sections $(LDFLAGS) -Wl,--gc-sections -o $@ $< ../src/libsemanage.a -Wl,--wrap=getpwnam_r $(LDLIBS)
+	$(CC) $(CPPFLAGS) $(CFLAGS) -D_GNU_SOURCE -ffunction-sections -fdata-sections $(LDFLAGS) -Wl,--gc-sections -o $@ $< ../src/libsemanage.a -Wl,--wrap=getpwnam_r,--wrap=semanage_fcontext_iterate $(LDLIBS)
 
 test-genhomedircon-conflict: regression/test_genhomedircon_conflict.c ../src/genhomedircon.c ../src/libsemanage.a
 	$(CC) $(CPPFLAGS) $(CFLAGS) -D_GNU_SOURCE -ffunction-sections -fdata-sections $(LDFLAGS) -Wl,--gc-sections -o $@ $< ../src/libsemanage.a $(LDLIBS)
@@ -149,7 +149,7 @@ test-setfiles-link: regression/test_setfiles_link.c ../src/libsemanage.a
 	$(CC) $(CPPFLAGS) $(CFLAGS) $(LDFLAGS) -o $@ $^ $(LDLIBS)
 
 test: test-genhomedircon-group
-GROUP_WRAPS = getgrnam_r getpwnam_r getpwent setpwent endpwent semanage_path_subs_canonicalize
+GROUP_WRAPS = getgrnam_r getpwnam_r getpwent setpwent endpwent semanage_path_subs_canonicalize semanage_fcontext_iterate
 test-genhomedircon-group: regression/test_genhomedircon_group.c ../src/genhomedircon.c ../src/libsemanage.a
 	$(CC) $(CPPFLAGS) $(CFLAGS) $(LDFLAGS) -o $@ $< ../src/libsemanage.a $(addprefix -Wl$(COMMA)--wrap=,$(GROUP_WRAPS)) $(LDLIBS)
 
diff --git a/libsemanage/tests/regression/test_genhomedircon_group.c b/libsemanage/tests/regression/test_genhomedircon_group.c
index 8c2e145f28fe..79f5a7720456 100644
--- a/libsemanage/tests/regression/test_genhomedircon_group.c
+++ b/libsemanage/tests/regression/test_genhomedircon_group.c
@@ -4,6 +4,7 @@
 #endif
 #undef NDEBUG
 #include <assert.h>
+#include <regex.h>
 #include <stdarg.h>
 #include "../../src/genhomedircon.c"
 
@@ -11,9 +12,11 @@
 
 /* bob is a member of interns and of engineers; zed is a member of interns
  * and has staff as its primary group; dave's primary group is contractors;
- * doubles lists its member twice */
+ * doubles lists its member twice; www is the account of a service, with
+ * www-data as its primary group, listed in webteam, and with a home
+ * directory that the policy labels */
 static char bob[] = "bob", carol[] = "carol", dave[] = "dave", zed[] = "zed";
-static char twice[] = "twice";
+static char twice[] = "twice", www[] = "www", www_home[] = "/var/www";
 
 static const struct passwd users[] = {
 	{ .pw_name = bob, .pw_uid = 2001, .pw_gid = 2001 },
@@ -21,6 +24,7 @@ static const struct passwd users[] = {
 	{ .pw_name = dave, .pw_uid = 2003, .pw_gid = 2504 },
 	{ .pw_name = zed, .pw_uid = 2004, .pw_gid = 2502 },
 	{ .pw_name = twice, .pw_uid = 2005, .pw_gid = 2005 },
+	{ .pw_name = www, .pw_uid = 33, .pw_gid = 33, .pw_dir = www_home },
 };
 
 static struct {
@@ -34,12 +38,29 @@ static struct {
 	{ "admins", 2503, { carol, dave } },
 	{ "contractors", 2504, { NULL } },
 	{ "doubles", 2505, { twice, twice } },
+	{ "www-data", 33, { NULL } },
+	{ "webteam", 2506, { bob, www } },
+};
+
+/* The file contexts of the policy */
+static const struct {
+	const char *expr;
+	int type;
+} contexts[] = {
+	{ "/.*", SEMANAGE_FCONTEXT_ALL },
+	{ "/home", SEMANAGE_FCONTEXT_DIR },
+	{ "/home/lost\\+found(/.*)?", SEMANAGE_FCONTEXT_ALL },
+	{ "/home/[^/]+", SEMANAGE_FCONTEXT_REG },
+	{ "/var/www(/.*)?", SEMANAGE_FCONTEXT_ALL },
+	{ "/var/www/cgi-bin(/.*)?", SEMANAGE_FCONTEXT_ALL },
+	{ "/srv/([^/]*/)?www(/.*)?", SEMANAGE_FCONTEXT_ALL },
 };
 
 static genhomedircon_settings_t s;
 static genhomedircon_user_entry_t *head;
 static semanage_user_t *user;
-static unsigned next_user, group_lookups, conflicts, missing_groups;
+static unsigned next_user, group_lookups, conflicts, missing_groups, labeled;
+static bool contexts_error;
 static int lookup_error;
 static const char *fail_user;
 
@@ -47,7 +68,9 @@ static void fill_passwd(struct passwd *pw, const struct passwd *entry,
 			char *buf, size_t buflen)
 {
 	static char shell[] = "/bin/bash";
-	int len = snprintf(buf, buflen, "/home/%s", entry->pw_name);
+	int len = entry->pw_dir ?
+			  snprintf(buf, buflen, "%s", entry->pw_dir) :
+			  snprintf(buf, buflen, "/home/%s", entry->pw_name);
 
 	assert(len > 0 && (size_t)len < buflen);
 	*pw = *entry;
@@ -141,10 +164,145 @@ int __wrap_getgrnam_r(const char *name, struct group *gr, char *buf,
 	return 0;
 }
 
+static semanage_fcontext_t *make_context(semanage_handle_t *sh,
+					 const char *expr, int type)
+{
+	semanage_fcontext_t *fcontext;
+
+	assert(semanage_fcontext_create(sh, &fcontext) == 0);
+	assert(semanage_fcontext_set_expr(sh, fcontext, expr) == 0);
+	semanage_fcontext_set_type(fcontext, type);
+	return fcontext;
+}
+
+int __wrap_semanage_fcontext_iterate(semanage_handle_t *sh,
+				     int (*fn)(const semanage_fcontext_t *,
+					       void *),
+				     void *arg);
+int __wrap_semanage_fcontext_iterate(semanage_handle_t *sh,
+				     int (*fn)(const semanage_fcontext_t *,
+					       void *),
+				     void *arg)
+{
+	if (contexts_error)
+		return STATUS_ERR;
+	for (size_t i = 0; i < sizeof(contexts) / sizeof(contexts[0]); i++) {
+		semanage_fcontext_t *fcontext =
+			make_context(sh, contexts[i].expr, contexts[i].type);
+		int rc = fn(fcontext, arg);
+
+		semanage_fcontext_free(fcontext);
+		assert(rc == 0);
+	}
+	return STATUS_SUCCESS;
+}
+
+/* What fcontext_matches() has to find: the expression, less what it may
+ * end with, matches all of the directory.  An expression that ends in
+ * "(/.*)?" keeps that, and so matches what is below its directory, too. */
+static bool expected_match(const char *expr, const char *dir)
+{
+	static const char *const tails[] = { ".+", ".*", "/" };
+	size_t len = strlen(expr);
+	char pattern[128];
+	regex_t re;
+	bool matched;
+
+	for (size_t i = 0; i < sizeof(tails) / sizeof(tails[0]); i++) {
+		size_t tlen = strlen(tails[i]);
+
+		if (len >= tlen && !strncmp(expr + len - tlen, tails[i], tlen))
+			len -= tlen;
+	}
+	snprintf(pattern, sizeof(pattern), "^%.*s/*$", (int)len, expr);
+	if (regcomp(&re, pattern, REG_EXTENDED) != 0)
+		return false;
+	matched = regexec(&re, dir, 0, NULL, 0) == 0;
+	regfree(&re);
+	return matched;
+}
+
+/* The check for a file context of a directory finds the same ones with
+ * and without looking at the start of the expression first. */
+static void test_fcontext_matches(semanage_handle_t *sh)
+{
+	static const char *const exprs[] = {
+		"/var/www(/.*)?",
+		"/var/www/cgi-bin(/.*)?",
+		"/var/www",
+		"/var/www/",
+		"/var/wwwx?",
+		"/var/wwwx*",
+		"/var/wwwx{0,1}",
+		"/var/ww+",
+		"/var/www+",
+		"/var/wwww+",
+		"/var/w.w",
+		"/var/[a-z]+",
+		"/var/(www|ftp)",
+		"/srv/web|/var/www",
+		"/var/www|/srv/web",
+		"/srv/([^/]*/)?www(/.*)?",
+		"/home/lost\\+found(/.*)?",
+		"/var/lib\\.d/.*",
+		"/.*",
+		"/",
+		"/var/.+",
+		"/var/www.*",
+		"(/var)?/www",
+		"x?/var/www",
+		"/v?ar/www",
+		"",
+	};
+	static const char *const dirs[] = {
+		"/var/www",
+		"/var/www/",
+		"/var/wwww",
+		"/var/ww",
+		"/var/wwwx",
+		"/var/ftp",
+		"/srv/web",
+		"/srv/www",
+		"/srv/a/www",
+		"/home/bob",
+		"/var",
+		"/www",
+		"/ar/www",
+		"/var/lib.d",
+		"/var/libxd",
+		"/home/lost+found",
+		"/var/www/cgi-bin",
+	};
+	unsigned matches = 0;
+
+	for (size_t i = 0; i < sizeof(exprs) / sizeof(exprs[0]); i++) {
+		for (size_t j = 0; j < sizeof(dirs) / sizeof(dirs[0]); j++) {
+			fc_match_handle_t hand = { .dir = dirs[j] };
+			semanage_fcontext_t *fcontext = make_context(
+				sh, exprs[i], SEMANAGE_FCONTEXT_ALL);
+			bool expected = expected_match(exprs[i], dirs[j]);
+
+			assert(fcontext_matches(fcontext, &hand) == 0);
+			if (!!hand.matched != expected) {
+				fprintf(stderr, "%s on %s: %d, expected %d\n",
+					exprs[i], dirs[j], hand.matched,
+					expected);
+				assert(0);
+			}
+			matches += expected;
+			semanage_fcontext_free(fcontext);
+		}
+	}
+	/* the table has both kinds */
+	assert(matches > 20 && matches < 200);
+}
+
 static void count_msg(void *arg, semanage_handle_t *sh, const char *fmt, ...)
 {
 	(void)arg;
 	(void)sh;
+	if (strstr(fmt, "has a file context in the policy"))
+		labeled++;
 	if (strstr(fmt, "is already mapped to"))
 		conflicts++;
 	if (strstr(fmt, "Can't find group named"))
@@ -177,7 +335,7 @@ static void reset(void)
 {
 	while (head)
 		pop_user_entry(&head);
-	conflicts = missing_groups = group_lookups = 0;
+	conflicts = missing_groups = group_lookups = labeled = 0;
 	lookup_error = 0;
 }
 
@@ -277,6 +435,36 @@ int main(void)
 	assert(!strcmp(login_of("dave"), "%admins"));
 	reset();
 
+	/*
+	 * A directory that the policy labels is not made a home directory
+	 * through a group, whether its account has the group as its
+	 * primary group or is listed in it: a message says so, and the
+	 * other members get their entries.
+	 */
+	assert(map_group("user_u", "%www-data") == STATUS_SUCCESS);
+	assert(labeled == 1 && count_users() == 0);
+	assert(map_group("user_u", "%webteam") == STATUS_SUCCESS);
+	assert(labeled == 2 && count_users() == 1);
+	assert(!strcmp(login_of("bob"), "%webteam"));
+	reset();
+
+	/* a mapping for the account itself is used as it is */
+	assert(add_user(&s, &head, user, "www", "user_u", "www") ==
+	       STATUS_SUCCESS);
+	assert(labeled == 0 && count_users() == 1);
+	assert(!strcmp(find_user(head, "www")->home, "/var/www"));
+	assert(map_group("user_u", "%www-data") == STATUS_SUCCESS);
+	assert(labeled == 0 && count_users() == 1);
+	reset();
+
+	/* file contexts that cannot be read are an error */
+	contexts_error = true;
+	assert(map_group("intern_u", "%interns") != STATUS_SUCCESS);
+	contexts_error = false;
+	reset();
+
+	test_fcontext_matches(&sh);
+
 	semanage_user_free(user);
 	sepol_handle_destroy(sh.sepolh);
 	printf("genhomedircon group members: all cases passed\n");
diff --git a/libsemanage/tests/regression/test_genhomedircon_user_home.c b/libsemanage/tests/regression/test_genhomedircon_user_home.c
index e0f1bcc777a9..9977da91ae55 100644
--- a/libsemanage/tests/regression/test_genhomedircon_user_home.c
+++ b/libsemanage/tests/regression/test_genhomedircon_user_home.c
@@ -32,6 +32,22 @@ int __wrap_getpwnam_r(const char *name, struct passwd *pwd, char *buf,
 	return 0;
 }
 
+/* The policy has no file context for any of the homes. */
+int __wrap_semanage_fcontext_iterate(semanage_handle_t *sh,
+				     int (*fn)(const semanage_fcontext_t *,
+					       void *),
+				     void *arg);
+int __wrap_semanage_fcontext_iterate(semanage_handle_t *sh,
+				     int (*fn)(const semanage_fcontext_t *,
+					       void *),
+				     void *arg)
+{
+	(void)sh;
+	(void)fn;
+	(void)arg;
+	return STATUS_SUCCESS;
+}
+
 static void load(semanage_handle_t *sh, const char *text,
 		 semanage_path_subs_t **rules)
 {
diff --git a/policycoreutils/semodule/genhomedircon.8 b/policycoreutils/semodule/genhomedircon.8
index 0d7cdfa1a55c..4025c2b6e93a 100644
--- a/policycoreutils/semodule/genhomedircon.8
+++ b/policycoreutils/semodule/genhomedircon.8
@@ -22,6 +22,14 @@ Directories can be excluded from the list of home directories by the setting "ig
 in
 .IR {/etc,/usr/lib}/selinux/semanage.conf .
 
+A login mapping for a group, see
+.BR semanage\-login (8),
+gives the home directory of every user that is listed in the group or has it as its primary group
+the contexts of the SELinux user of the mapping.
+A member whose home directory has a file context in the policy, such as the account of a service,
+is left out with a warning.
+A login mapping for that account itself is used as it is.
+
 .SH AUTHOR
 This manual page was written by
 .I Dan Walsh <dwalsh@redhat.com>
-- 
2.56.1

