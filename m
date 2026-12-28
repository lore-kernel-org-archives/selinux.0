Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.222.171
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798492143;
	b=2zM9rh0l5YwyXza1dzoryLyCq6dgBvSyEPDArIhM6VlBOMy4+ZzxVsdoOAuyGujkRqPO
	 uDojPzOv3GSUJtMk7qdD1RH4R3zSL767Xbg63R/vmXewzJgoh2sTP00UA8HN00osZdQ62
	 Emb56DonzcOWr7YjovsZWZlSVsTYw6h5RPasg9Dy7/NWabdP8BP8DevJh3YTl50434n9z
	 KD1fk3oM3mX5R3BrFfZ7HTTSdp/UO/mAd4qml86cHsjaWT0jBhy0HurqjubSrRGoGNfGG
	 FeCOxuU7JxZYhHeBy5m5GWzF1W0DR0P9tnrHfGtlS39rgPahphQrvdxcKZB2y8ITe+A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798492143;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=m6TzAkTJ5K/Ofb2dlVICn4KZzBv24bRA9XbvI71YfN0=;
	b=KDBQuMnSQpBMGByj6pp9mHA9v6bzTK2eyfs81+EvZWOfL+uUA2L0wbz/s8F415ZA0QZ+
	 ZjHXwGCQgMR10JOUmpm0zAV4FdKs6sQDW4fAbZDvPzVDx0IjAbiDIi+AJoRxcpYEjnvC4
	 luXWf1OKGnz83Y5ed7VfCuUVPsLLYzHuLER+tMXILqxFj8tmOiDYXyG2K7wwbcO8rUn+e
	 30xZJ8HCmzCCIg2aj6A96mPrTMrGSWLKd7VX4kJKElHTZZYToZgVOM6WD0aewJ/yE7PUP
	 KybxEpVvpc6s8RSUkpJ2Dn3RJMAQlvqlZi8tNcqGXC1MPjLxnW9LSobXoSvqO/Swe3g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=gF8o0Sxv;
	arc=none smtp.remote-ip=209.85.222.171
Received: from mail-qk1-f171.google.com (mail-qk1-f171.google.com [209.85.222.171])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 52C6C606A68A
	for <selinux@vger.kernel.org>; Mon, 28 Dec 2026 21:09:03 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 52C6C606A68A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=gF8o0Sxv
Received: by mail-qk1-f171.google.com with SMTP id af79cd13be357-952e66f8555so694948985a.1
        for <selinux@vger.kernel.org>; Mon, 28 Dec 2026 13:09:03 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798492142; x=1799096942; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=m6TzAkTJ5K/Ofb2dlVICn4KZzBv24bRA9XbvI71YfN0=;
        b=gF8o0SxvZKP4G1QXlgM+/ND3OMXQwulEU1kuvYk/1yMHWlADhPvb4FAIhbcHdkX7ZB
         f/45Znw/4VylpOcE0nc1NxQN0e6X9Wji0AfaAWuCEcmsq8/JFX9hqC6us0xTpYbHvhPy
         DO4qskz+NXxtyBGOS8/V8hjL6edu30Fr51IYVykOP7fLYuYL2Jy2oBhNyCQ9+CTxYEkJ
         cRfx7wcx7mN5r0aTGDKYmmCdoD1qJDE8PxnWKV6kP6sw7PIlr9CdhZmCLd57C6NjwaHf
         evebzR7kc75tvlsCqGb+3rOnxWqlwc+RJ9xuIy5vk+N772uP1kvVdFn+2xrWnCVl4ksl
         oMSQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798492142; x=1799096942;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=m6TzAkTJ5K/Ofb2dlVICn4KZzBv24bRA9XbvI71YfN0=;
        b=gCFBQkjJns0M4SG6cVDXQbNHZMRG69HetOv455afjFKrC4CjPy0hx/a7IKUURS2t9M
         2nhITmIbg/J7zrLuahKWbI3T5S/EoV0BJDyhiMkfnL/WnMuKrIqX/u06NKiULIULln9k
         p8D9Jiy/+tJW3xJepe2hgEyGtgENePeNIhM4CqAWC0Qf0jipmJyOIkO2wTba4WZll3SY
         L9j1F+Ra3ukUsuiGm7ZDJRgaCaLOh1LizT5ITFJkwJl+LREbe/MhKSdmFkO4/WLXBGgb
         cwIB5X02YEm8TLivt8ng1mfPZeruW/YtX29p2CdXDcc/j6Gv1/Z97OXs/m/oBOr5Bq7c
         C+DQ==
X-Gm-Message-State: AB4q+uF9+PV8grOctKMfbtVCjq7tGe85FPrdmjBuStr4cYBo4W+AJE0e
	kKqjAyS/8gycv/vvSndT5kgqPTOOolUrffpIZK7U5WS2r/sNFJkwjQwBsNPAWrFD
X-Gm-Gg: AZFdTZesO5VDmqAgjkndldf2uGMXkV7KwoUrLIdwjK27yZ4Bp+3qkZTc7vTsWnFZ1xs
	BE5DZGtwsIJs7oF1+7zLVt/Jy+dd3I32u68H3fbKju3hLZaBke77FLqERnYvV9eYc36AzoP5z7E
	e/3Nl/y4GFkYeAmzE/yJjy3m+4YIDlHXklJpuEbAiOblU/lYEqAtn+0hmlntbn5SvHxOsKScDO4
	uCgyJdlBH/UnXAsNKHdADHP+o7X5B6DyzAjs6MYGNuDgfyHOr8q9jYu/yiADtdY8A78PS2aAPp2
	cskhWQOYo2HymjJ/aiQ98zshMJtA2pH25IKgjmDnVScRpZh+v1QJ0Iz3X7LHERfCLQTjdE0NnX2
	VgTijxE5PKwM5xbO4Ayi+JzbzwJacz559PDAw9c1ppB59lWN6o4dIBpVaaiSqVkhz2LQBo0CF3s
	JCt72oRoxMtOnHp4289OQlwl/Kt7QjwYfwOdHc1BusUZQ0taYMHKFB7U1I0iiWklCI1zB/akIul
	bOwj/RvL4etzqZWe8Tx9DiJT2Dh4Bi1Zj+vkOKJIfiGRAxSG/9AL0myHlKCtjoTHOqIVT0c5uLI
	su85n8ONkUcAa90lL+EiSEM1a5yzh3a68N5wfTQBXHw5gIqFIOKGtUoyN640bYNTVTfQLcgOEg3
	fIls4orVej196LRgADmCO1AYUd/uUII5DEulaTNzG73h02RFVVF92MXLjI99obdYyWmyf/NSeFD
	H9B6+spto6LnR/tUWrLC7wWLw+Y+S8VyBNiDprFZVx4up+R86209Jh0nNJkht3zADCx8bt
X-Received: by 2002:a05:620a:c41:b0:949:b99e:1d6f with SMTP id af79cd13be357-9559b2d28a7mr3759815085a.0.1798492142218;
        Mon, 28 Dec 2026 13:09:02 -0800 (PST)
Received: from fedora (ec2-52-70-167-183.compute-1.amazonaws.com. [52.70.167.183])
        by smtp.gmail.com with ESMTPSA id af79cd13be357-951df9f7de6sm2206175685a.26.2026.12.28.13.09.01
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 28 Dec 2026 13:09:01 -0800 (PST)
From: Stephen Smalley <stephen.smalley.work@gmail.com>
To: selinux@vger.kernel.org
Cc: plautrba@redhat.com,
	omosnacek@gmail.com,
	jason@perfinion.com,
	jwcart2@gmail.com,
	cathy.hu@suse.com,
	Stephen Smalley <stephen.smalley.work@gmail.com>
Subject: [PATCH 188/423] libsemanage: genhomedircon: write no entry for a group member's name that is a path
Date: Mon, 28 Dec 2026 16:02:19 -0500
Message-ID: <20261228210648.3758819-188-stephen.smalley.work@gmail.com>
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

USER and %{USERNAME} in a file context stand for one component of a
path; the entries of the fallback user have [^/]+ there.  The members
of a group with a login mapping are named by the name service, which
can serve a name with a "/" in it, and the entries of such a member
are those of a directory of somebody else.  With

    /var/spool/drop/%{USERNAME}(/.*)?  system_u:object_r:user_spool_t:s0

and a member alice/payroll of a group that is mapped to guest_u,

    /var/spool/drop/alice/payroll(/.*)?  guest_u:object_r:user_spool_t:s0

is written, after the entry of the fallback user that gives alice's
directory the SELinux user and level of alice, and so in its place for
that part of it.

Leave the template lines with USER or %{USERNAME} out for a member of a
group whose name has a "/", with a warning.  Its other entries, for its
home directory and for %{USERID}, are written as before.

Not changed: a login mapping for such a name itself, which the
administrator made, gets all entries.

Reference: ANT-2026-2R4WCR74
Fixes: 67b328a91c6f ("genhomedircon: add support for %group syntax")
Signed-off-by: Stephen Smalley <stephen.smalley.work@gmail.com>
---
 libsemanage/src/genhomedircon.c               |  45 ++-
 libsemanage/tests/.gitignore                  |   1 +
 libsemanage/tests/Makefile                    |   7 +
 .../test_genhomedircon_member_name.c          | 265 ++++++++++++++++++
 4 files changed, 314 insertions(+), 4 deletions(-)
 create mode 100644 libsemanage/tests/regression/test_genhomedircon_member_name.c

diff --git a/libsemanage/src/genhomedircon.c b/libsemanage/src/genhomedircon.c
index f6e3731bba73..3187680a479d 100644
--- a/libsemanage/src/genhomedircon.c
+++ b/libsemanage/src/genhomedircon.c
@@ -1111,15 +1111,20 @@ fail:
 	return STATUS_ERR;
 }
 
+/* Lines of the template that contain skip, if it is given, are left out. */
 static int write_contexts(genhomedircon_settings_t *s, FILE *out,
 			  semanage_list_t *tpl, const replacement_pair_t *repl,
-			  const genhomedircon_user_entry_t *user)
+			  const genhomedircon_user_entry_t *user,
+			  const char *skip)
 {
 	char *line, *temp;
 	sepol_context_t *context;
 	char *new_context_str;
 
 	for (; tpl; tpl = tpl->next) {
+		if (skip && strstr(tpl->data, skip)) {
+			continue;
+		}
 		context = NULL;
 		new_context_str = NULL;
 		line = replace_all(tpl->data, repl);
@@ -1213,7 +1218,7 @@ static int write_home_dir_context(genhomedircon_settings_t *s, FILE *out,
 			return STATUS_ERR;
 	}
 
-	return write_contexts(s, out, tpl, repl, user);
+	return write_contexts(s, out, tpl, repl, user, NULL);
 }
 
 static int write_home_root_context(genhomedircon_settings_t *s, FILE *out,
@@ -1226,6 +1231,28 @@ static int write_home_root_context(genhomedircon_settings_t *s, FILE *out,
 	return write_replacements(s, out, tpl, repl);
 }
 
+/*
+ * USER and %{USERNAME} stand for one component of a path, as in the entries
+ * of the fallback user.  The members of a group are named by the name
+ * service, which may serve a name with a "/" in it: a path, which can lead
+ * into the directory of another user.
+ */
+static bool name_is_path(const genhomedircon_user_entry_t *user)
+{
+	return user->login && user->login[0] == '%' &&
+	       strchr(user->name, '/') != NULL;
+}
+
+static bool template_has(const semanage_list_t *tpl, const char *str)
+{
+	for (; tpl; tpl = tpl->next) {
+		if (strstr(tpl->data, str)) {
+			return true;
+		}
+	}
+	return false;
+}
+
 static int write_username_context(genhomedircon_settings_t *s, FILE *out,
 				  semanage_list_t *tpl,
 				  const genhomedircon_user_entry_t *user)
@@ -1238,7 +1265,9 @@ static int write_username_context(genhomedircon_settings_t *s, FILE *out,
 		{ NULL, NULL }
 	};
 
-	return write_contexts(s, out, tpl, repl, user);
+	/* the lines with %{USERID} alone are not about the name */
+	return write_contexts(s, out, tpl, repl, user,
+			      name_is_path(user) ? TEMPLATE_USERNAME : NULL);
 }
 
 static int write_user_context(genhomedircon_settings_t *s, FILE *out,
@@ -1251,7 +1280,8 @@ static int write_user_context(genhomedircon_settings_t *s, FILE *out,
 		{ NULL, NULL }
 	};
 
-	return write_contexts(s, out, tpl, repl, user);
+	return write_contexts(s, out, tpl, repl, user,
+			      name_is_path(user) ? TEMPLATE_USER : NULL);
 }
 
 static int seuser_sort_func(const void *arg1, const void *arg2)
@@ -1955,6 +1985,13 @@ static int write_gen_home_dir_context(genhomedircon_settings_t *s, FILE *out,
 	}
 
 	for (; users; pop_user_entry(&users)) {
+		if (name_is_path(users) &&
+		    (user_context_tpl ||
+		     template_has(username_context_tpl, TEMPLATE_USERNAME))) {
+			WARN(s->h_semanage,
+			     "The name of %s, a member of the group %s, is not a single path component, leaving out the file contexts for its name.",
+			     users->name, users->login + 1);
+		}
 		if (write_home_dir_context(s, out, homedir_context_tpl, users))
 			goto err;
 		if (write_username_context(s, out, username_context_tpl, users))
diff --git a/libsemanage/tests/.gitignore b/libsemanage/tests/.gitignore
index 30535fcd6014..0edd86847ac7 100644
--- a/libsemanage/tests/.gitignore
+++ b/libsemanage/tests/.gitignore
@@ -23,5 +23,6 @@ test-genhomedircon-default-root
 /test-genhomedircon-group
 /test-install-file-ext
 /test-genhomedircon-null-user
+/test-genhomedircon-member-name
 /test-hll-filter
 test-genhomedircon-conflict
diff --git a/libsemanage/tests/Makefile b/libsemanage/tests/Makefile
index c990d4497628..ef5d4b395ac8 100644
--- a/libsemanage/tests/Makefile
+++ b/libsemanage/tests/Makefile
@@ -44,6 +44,7 @@ clean distclean:
 	rm -f test-genhomedircon-group
 	rm -f test-install-file-ext
 	rm -f test-genhomedircon-null-user
+	rm -f test-genhomedircon-member-name
 	rm -f test-pending-user
 
 test: all test-genhomedircon-parent test-ro-store-policydb test-read-lock-release test-install-stale-disabled test-ro-store-clear test-genhomedircon-user-home test-genhomedircon-default-root test-pending-user test-genhomedircon-minuid test-genhomedircon-conflict
@@ -72,6 +73,7 @@ test: all test-genhomedircon-parent test-ro-store-policydb test-read-lock-releas
 	./test-genhomedircon-group
 	./test-install-file-ext
 	./test-genhomedircon-null-user
+	./test-genhomedircon-member-name
 	./test-hll-filter
 
 test-config-empty: regression/test_config_empty.c ../src/libsemanage.a
@@ -166,6 +168,11 @@ NULL_USER_WRAPS = semanage_seuser_list semanage_user_list semanage_user_query se
 test-genhomedircon-null-user: regression/test_genhomedircon_null_user.c ../src/genhomedircon.c ../src/libsemanage.a
 	$(CC) $(CPPFLAGS) $(CFLAGS) $(LDFLAGS) -o $@ $< ../src/libsemanage.a $(addprefix -Wl$(COMMA)--wrap=,$(NULL_USER_WRAPS)) $(LDLIBS)
 
+test: test-genhomedircon-member-name
+MEMBER_NAME_WRAPS = semanage_seuser_list semanage_user_list semanage_fcontext_iterate sepol_context_check getpwnam_r getgrnam_r getpwent setpwent endpwent
+test-genhomedircon-member-name: regression/test_genhomedircon_member_name.c ../src/genhomedircon.c ../src/libsemanage.a
+	$(CC) $(CPPFLAGS) $(CFLAGS) $(LDFLAGS) -o $@ $< ../src/libsemanage.a $(addprefix -Wl$(COMMA)--wrap=,$(MEMBER_NAME_WRAPS)) $(LDLIBS)
+
 test: test-refresh-cil-checksum
 test-refresh-cil-checksum: regression/test_refresh_cil_checksum.c ../src/libsemanage.a
 	$(CC) $(CPPFLAGS) $(CFLAGS) $(LDFLAGS) -o $@ $^ $(LDLIBS)
diff --git a/libsemanage/tests/regression/test_genhomedircon_member_name.c b/libsemanage/tests/regression/test_genhomedircon_member_name.c
new file mode 100644
index 000000000000..49f3c61b928f
--- /dev/null
+++ b/libsemanage/tests/regression/test_genhomedircon_member_name.c
@@ -0,0 +1,265 @@
+/* SPDX-License-Identifier: CC0-1.0 */
+#ifndef _GNU_SOURCE
+#define _GNU_SOURCE
+#endif
+#undef NDEBUG
+#include <assert.h>
+#include <stdarg.h>
+#include "../../src/genhomedircon.c"
+
+/*
+ * USER and %{USERNAME} in a file context stand for one component of a path.
+ * The members of a group that has a login mapping are named by the name
+ * service, and a name with a "/" in it is a path: a member alice/payroll
+ * would get the entries for a directory of alice. Such a member gets the
+ * entries that are not made of its name, and no others.
+ */
+
+#define GROUP "contractors"
+
+static const struct {
+	const char *name;
+	uid_t uid;
+	const char *home;
+} accounts[] = {
+	{ "mallory", 1001, "/home/mallory" },
+	{ "alice/payroll", 1002, "/home/payroll" },
+	/* this one has a login mapping of its own */
+	{ "DOM/dave", 1003, "/home/dave" },
+};
+
+static const struct {
+	const char *login;
+	const char *seuser;
+} mappings[] = {
+	{ "%" GROUP, "guest_u" },
+	{ "DOM/dave", "staff_u" },
+};
+
+static char warnings[1024];
+
+__attribute__((format(printf, 3, 4))) static void
+msg_handler(void *varg, semanage_handle_t *handle, const char *fmt, ...)
+{
+	size_t len = strlen(warnings);
+	va_list ap;
+
+	(void)varg;
+	(void)handle;
+	va_start(ap, fmt);
+	vsnprintf(warnings + len, sizeof(warnings) - len, fmt, ap);
+	va_end(ap);
+	strncat(warnings, "\n", sizeof(warnings) - strlen(warnings) - 1);
+}
+
+int __wrap_semanage_seuser_list(semanage_handle_t *sh,
+				semanage_seuser_t ***records,
+				unsigned int *count);
+int __wrap_semanage_seuser_list(semanage_handle_t *sh,
+				semanage_seuser_t ***records,
+				unsigned int *count)
+{
+	unsigned int n = sizeof(mappings) / sizeof(mappings[0]);
+	semanage_seuser_t **list = calloc(n, sizeof(*list));
+
+	assert(list);
+	for (unsigned int i = 0; i < n; i++) {
+		assert(semanage_seuser_create(sh, &list[i]) == 0);
+		assert(semanage_seuser_set_name(sh, list[i],
+						mappings[i].login) == 0);
+		assert(semanage_seuser_set_sename(sh, list[i],
+						  mappings[i].seuser) == 0);
+	}
+	*records = list;
+	*count = n;
+	return STATUS_SUCCESS;
+}
+
+int __wrap_semanage_user_list(semanage_handle_t *sh, semanage_user_t ***records,
+			      unsigned int *count);
+int __wrap_semanage_user_list(semanage_handle_t *sh, semanage_user_t ***records,
+			      unsigned int *count)
+{
+	static const char *const names[] = { "guest_u", "staff_u" };
+	unsigned int n = sizeof(names) / sizeof(names[0]);
+	semanage_user_t **list = calloc(n, sizeof(*list));
+
+	assert(list);
+	for (unsigned int i = 0; i < n; i++) {
+		assert(semanage_user_create(sh, &list[i]) == 0);
+		assert(semanage_user_set_name(sh, list[i], names[i]) == 0);
+		assert(semanage_user_set_prefix(sh, list[i], "user") == 0);
+		assert(semanage_user_add_role(sh, list[i], "user_r") == 0);
+	}
+	*records = list;
+	*count = n;
+	return STATUS_SUCCESS;
+}
+
+int __wrap_getpwnam_r(const char *name, struct passwd *pwd, char *buf,
+		      size_t buflen, struct passwd **result);
+int __wrap_getpwnam_r(const char *name, struct passwd *pwd, char *buf,
+		      size_t buflen, struct passwd **result)
+{
+	*result = NULL;
+	for (size_t i = 0; i < sizeof(accounts) / sizeof(accounts[0]); i++) {
+		int len;
+
+		if (strcmp(accounts[i].name, name) != 0)
+			continue;
+		len = snprintf(buf, buflen, "%s%c%s", accounts[i].name, '\0',
+			       accounts[i].home);
+		assert(len > 0 && (size_t)len < buflen);
+		memset(pwd, 0, sizeof(*pwd));
+		pwd->pw_name = buf;
+		pwd->pw_dir = buf + strlen(buf) + 1;
+		pwd->pw_uid = accounts[i].uid;
+		pwd->pw_gid = accounts[i].uid;
+		*result = pwd;
+		break;
+	}
+	return 0;
+}
+
+int __wrap_getgrnam_r(const char *name, struct group *grp, char *buf,
+		      size_t buflen, struct group **result);
+int __wrap_getgrnam_r(const char *name, struct group *grp, char *buf,
+		      size_t buflen, struct group **result)
+{
+	static char group[] = GROUP;
+	static char mallory[] = "mallory", payroll[] = "alice/payroll";
+	static char *members[] = { mallory, payroll, NULL };
+
+	(void)buf;
+	(void)buflen;
+	assert(!strcmp(name, GROUP));
+	memset(grp, 0, sizeof(*grp));
+	grp->gr_name = group;
+	grp->gr_gid = 2000;
+	grp->gr_mem = members;
+	*result = grp;
+	return 0;
+}
+
+void __wrap_setpwent(void);
+void __wrap_endpwent(void);
+struct passwd *__wrap_getpwent(void);
+void __wrap_setpwent(void)
+{
+}
+void __wrap_endpwent(void)
+{
+}
+struct passwd *__wrap_getpwent(void)
+{
+	return NULL;
+}
+
+/* No file context stands in the way of a home directory. */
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
+int __wrap_sepol_context_check(sepol_handle_t *sh, const sepol_policydb_t *p,
+			       const sepol_context_t *c);
+int __wrap_sepol_context_check(sepol_handle_t *sh, const sepol_policydb_t *p,
+			       const sepol_context_t *c)
+{
+	(void)sh;
+	(void)p;
+	(void)c;
+	return 0;
+}
+
+static char home_template[] =
+	"HOME_DIR/\\.ssh(/.*)?\tsystem_u:object_r:ssh_home_t:s0";
+static char name_template[] =
+	"/var/spool/drop/%{USERNAME}(/.*)?\tsystem_u:object_r:user_spool_t:s0";
+static char id_template[] =
+	"/run/user/%{USERID}(/.*)?\tsystem_u:object_r:user_tmp_t:s0";
+static char user_template[] =
+	"/var/mail/USER\t--\tsystem_u:object_r:mail_spool_t:s0";
+
+static unsigned int count(const char *text, const char *str)
+{
+	unsigned int n = 0;
+
+	for (; (text = strstr(text, str)); text += strlen(str))
+		n++;
+	return n;
+}
+
+int main(void)
+{
+	static const struct {
+		const char *line;
+		unsigned int times;
+	} expected[] = {
+		/* a member with a name */
+		{ "\n/home/mallory/\\.ssh(/.*)?\tguest_u:", 1 },
+		{ "\n/var/spool/drop/mallory(/.*)?\tguest_u:", 1 },
+		{ "\n/run/user/1001(/.*)?\tguest_u:", 1 },
+		{ "\n/var/mail/mallory\t--\tguest_u:", 1 },
+		/* a member with a path for a name */
+		{ "\n/home/payroll/\\.ssh(/.*)?\tguest_u:", 1 },
+		{ "\n/run/user/1002(/.*)?\tguest_u:", 1 },
+		{ "alice", 1 }, /* the comment that names the user */
+		{ "# Home Context for user alice/payroll\n", 1 },
+		/* the name that the administrator gave a mapping */
+		{ "\n/home/dave/\\.ssh(/.*)?\tstaff_u:", 1 },
+		{ "\n/var/spool/drop/DOM/dave(/.*)?\tstaff_u:", 1 },
+		{ "\n/run/user/1003(/.*)?\tstaff_u:", 1 },
+		{ "\n/var/mail/DOM/dave\t--\tstaff_u:", 1 },
+	};
+	semanage_list_t home_tpl = { .data = home_template };
+	semanage_list_t id_tpl = { .data = id_template };
+	semanage_list_t name_tpl = { .data = name_template, .next = &id_tpl };
+	semanage_list_t user_tpl = { .data = user_template };
+	semanage_handle_t sh = { .msg_callback = msg_handler };
+	genhomedircon_settings_t s = { .usepasswd = 1, .h_semanage = &sh };
+	char *buf = NULL;
+	size_t len = 0;
+	FILE *out;
+
+	sh.sepolh = sepol_handle_create();
+	assert(sh.sepolh);
+	assert(sepol_policydb_create(&s.policydb) == 0);
+
+	out = open_memstream(&buf, &len);
+	assert(out);
+	assert(write_gen_home_dir_context(&s, out, &name_tpl, &user_tpl,
+					  &home_tpl) == STATUS_SUCCESS);
+	assert(fclose(out) == 0);
+
+	for (size_t i = 0; i < sizeof(expected) / sizeof(expected[0]); i++) {
+		if (count(buf, expected[i].line) != expected[i].times) {
+			fprintf(stderr, "expected %u of \"%s\" in:\n%s",
+				expected[i].times, expected[i].line, buf);
+			abort();
+		}
+	}
+	/* one warning, about the member whose entries are left out */
+	if (count(warnings, "\n") != 1 || !strstr(warnings, "alice/payroll") ||
+	    !strstr(warnings, GROUP)) {
+		fprintf(stderr, "unexpected warnings:\n%s", warnings);
+		abort();
+	}
+
+	free(buf);
+	sepol_policydb_free(s.policydb);
+	sepol_handle_destroy(sh.sepolh);
+	printf("genhomedircon member names: %zu checks passed\n",
+	       sizeof(expected) / sizeof(expected[0]) + 1);
+	return 0;
+}
-- 
2.56.1

