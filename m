Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.222.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798660230;
	b=jpCszXdCaTmN5g7QCH35qJc67YHBIw00KKQ9V7E8ELpVW60tW2XQw8R6reiGyvbYFNO0
	 nQjrIMi/xH64Mbi91y3QxzzgShivcmxHtR+UGWjSNAy2r0mK9lgehxFGV1LWwtxpLDdB+
	 DlEKVTHvZ4uXMhWTkvh8l31rfOeJTb0x0GHxUo1adlCb8V6ITf7qwcjt66NHHkX8xWQ8L
	 tJ95YnClo6nqIuzy+timsMb82qpzV+RWkLEfr132PkP8yfNdwGNfQZdSJ+VPptAKgZG4F
	 VsWLvb2iTEn2WAmXVj9FBiG0oF5Q6SrJVFMEQoUmBr9pX4k+/R8TEGIsbTLnzKwRByg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798660230;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=YGvQPjqq3XCIGsmCu0hej5rF2Cxjrm9QjK48JNuf2c0=;
	b=j6zm3sUecTABxAjALyX3WyajVo5BhADFFpdlU2yiv6RgnAoZX4sr/EGM2pUf1x8tFZo4
	 FF/oRwU3beI3FCgpGNVF6Cw3r21s2HsoO/8Og7jyMN2JHVljgMQDlm0OiA/K0yWeeWa7/
	 MxB+i1IcBdgb06o2g9IvunVdFvtN8aCd2JD3u0DuYcCla3zUUVHyn1f32sPJ6FMWyZdi/
	 el21DaYTadAtVrifgZRAYOyRKwe8SzhTB3oQWbOo+ttNwkYGtSoc08kJRDtJnUNut331E
	 zb+sxwdfE//LGVbCUbxCClXUPAhPyR2e6zcLwQxgfGYYZTDJUAQlT5bCXiOXEx6ZUcA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Jm4dG6H7;
	arc=none smtp.remote-ip=209.85.222.172
Received: from mail-qk1-f172.google.com (mail-qk1-f172.google.com [209.85.222.172])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8AA87606A31F
	for <selinux@vger.kernel.org>; Wed, 30 Dec 2026 19:50:29 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8AA87606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Jm4dG6H7
Received: by mail-qk1-f172.google.com with SMTP id af79cd13be357-95460a4e78cso897745885a.0
        for <selinux@vger.kernel.org>; Wed, 30 Dec 2026 11:50:29 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798660229; x=1799265029; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=YGvQPjqq3XCIGsmCu0hej5rF2Cxjrm9QjK48JNuf2c0=;
        b=Jm4dG6H74EY9IPp7eUZXlMzYrGhf5/h9/SsfRtXR5lkxjRoMPeS1jN7d63lTYYSr71
         65HZB4A42wGq83XsrLXcSW6/y7Q3wggy5rqoD4YLw8bvPGAZqqtfil1cTGF4hxlnHsWL
         GmX2FL/IAs3PyMhyTFKB7ocS2kRTI1sbAqHr06F/9djn7B6CDMY1zYRp8WSslAI2PH7h
         ik9kREus3uMJnsnLrLJ7ZIl6GUDBvLlupq2cLBiDtFKPOEobYUfsZg4BJktsywUP9xoJ
         jY1jz3qyXkT+XThFMuw9xqsMXs4ruKwFv14ugvasgyZ6RsypdZZ7b8Df5Rsy4nEUIQP6
         bBew==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798660229; x=1799265029;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=YGvQPjqq3XCIGsmCu0hej5rF2Cxjrm9QjK48JNuf2c0=;
        b=wlfpnw4I3PNN9VUZeTGwsf6KB7KDKmGxhBY7ZIYMJnaconKiFoziP/SxRAC5Za11cB
         ksuFUs0LtYayW1gLY2+WB6YQya6uYFhxWyWZabTA5Bwa0oBPoEAKLrdb6NicpmvkS1Im
         nIZukpzr1J4N4ns6gD9Tdo57zA0QC/hWtokF1CHXnd+2Ljx4NLVloukD+Oc65zveLWbI
         4xGXFoc56G7VTG/sidb94r3C8REdHnlneGhbpzazIIJ2RRhSqw5YdM+IVsyUtSTkeT2K
         +dAxK3ber1cBdyMhLwbOJK2CPNN3vgkKlr0NiIksXT/cKt8gu7DWaTvdwZLGF1GLpJa1
         UDww==
X-Gm-Message-State: AB4q+uGXk/8NiszuJWOTMkhpFW6nnahqg+e9keeHHFIhrWUgFMGXmnHc
	xn7CfCLl4RHwWuuNYhSKg0b1AblVWi3l6fF8YxaCo076ZXhjO1xT6mm7bSqSBf4G
X-Gm-Gg: AZFdTZciXBR+wBgWdg0who/gxwEfMdsTSeh78Nxs9gHodjKMkeBwHvu5OP5xG9h/esW
	sPyc7rqiq6Zrj5wuVwEmVbbF8acPQMKHCvp8irZWj+h4kFlYyq74CnmsMJzMh6KYQCANseMUWKA
	SGubGRcAUT0d5yLEpLtgouiqSpUT3n0MI8R6C1sS9BFUJU440ZLNIB0+j7h77HMsNxz2gHVeqwN
	+Tx/+h9bXdrbfmXxvfDvA7YE9l1+3wKf/hTBDMhQusVEEwMMds09BJI7K6G/TmkfpAEUinT4nne
	sq+dcDRkVfeN9tWgofgdyTnTfnamB38U3KjeCVJkj37CLnFokSDLfwArKd0vkLXQa/k3bMTL1O+
	9rz2Aevz1VXa6VYDnpXBKRf0wFZQNZa2Id0nZJrnnhMGmv1oNJ435n/thoWJyh8zV1wFgl/dFY7
	wYCcZLKQbRcO4dtWC0stoFuMwp2cLwc+YjVaNuuj4KRF7JB7bxfqXLll1uGH/NCVLvFxbE/cX1j
	GSv+1ovLuOBByTm2/cE3snW0Gl9RJaJnhB91+BAIMis9c4ozK+EPt2+szLCMxzQPZBHvw4hhyeL
	vz8EEY9+mzVXe6l/ywSYsOlCOwqWG6KVE6xRvfd94G98SAEgAsRoRUdFyPlC7Gb1zh++T2BlodS
	6r1T6Jrl63BFuR+iVNOy/fDo17YkuWFt0xTA1kgOWirS4i56mZOYtJ2EotBHENDtdSJGb/yCgqT
	Y72ff5RNssD3R2EacGEW4KEHQecr366EPPEL/nGCXOsN0UKrPli+sZbyd8DXIFJK5jNejL
X-Received: by 2002:a05:620a:3722:b0:95e:e6f9:4df0 with SMTP id af79cd13be357-95ee6f94e1dmr2800784685a.82.1798660229057;
        Wed, 30 Dec 2026 11:50:29 -0800 (PST)
Received: from fedora (ec2-52-70-167-183.compute-1.amazonaws.com. [52.70.167.183])
        by smtp.gmail.com with ESMTPSA id 6a1803df08f44-9248314a9basm269284746d6.21.2026.12.30.11.50.28
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 30 Dec 2026 11:50:28 -0800 (PST)
From: Stephen Smalley <stephen.smalley.work@gmail.com>
To: selinux@vger.kernel.org
Cc: plautrba@redhat.com,
	omosnacek@gmail.com,
	jason@perfinion.com,
	jwcart2@gmail.com,
	cathy.hu@suse.com,
	Stephen Smalley <stephen.smalley.work@gmail.com>
Subject: [PATCH 13/37] libsemanage: genhomedircon: fail when the members of a group are not known
Date: Wed, 30 Dec 2026 14:47:43 -0500
Message-ID: <20261230194807.4107545-14-stephen.smalley.work@gmail.com>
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

A login mapping for a group gets the home directory entries of the
members that the group lists and of the users that have it as their
primary group.  A lookup that fails is an error, so that the commit
fails and no member is left with the label of the default user.  Two
failures were still taken for success, with members left out:

When getpwnam_r() needs a larger buffer and there is no memory for it,
add_user() returned what the lookup had returned before, ERANGE, and
get_group_users() takes only a negative value for an error.  Return
STATUS_ERR.

When getpwent() returns NULL, get_group_users() took that for the end
of the users whatever errno says.  Take the errors that are failures
of a lookup by name for failures here as well, report them and fail.
Any other value is still the end: errno is ENOENT there, for example,
when an NSS service is not installed.

Both were so in 3.12 already.

The test for group members has getpwnam_r() ask for a larger buffer
that malloc() then refuses, and getpwent() fail with EIO or end with
ENOENT.

Signed-off-by: Stephen Smalley <stephen.smalley.work@gmail.com>
---
 libsemanage/src/genhomedircon.c               | 18 ++++++-
 libsemanage/tests/Makefile                    |  2 +-
 .../regression/test_genhomedircon_group.c     | 54 ++++++++++++++++++-
 3 files changed, 69 insertions(+), 5 deletions(-)

diff --git a/libsemanage/src/genhomedircon.c b/libsemanage/src/genhomedircon.c
index 28ea7973cfbe..3b242546d28f 100644
--- a/libsemanage/src/genhomedircon.c
+++ b/libsemanage/src/genhomedircon.c
@@ -1912,8 +1912,12 @@ static int add_user(genhomedircon_settings_t *s,
 
 retry:
 	rbuf = malloc(rbuflen);
-	if (rbuf == NULL)
+	if (rbuf == NULL) {
+		/* not what an earlier try of the lookup has returned, which
+		 * get_group_users() does not take for an error */
+		retval = STATUS_ERR;
 		goto cleanup;
+	}
 
 	retval = getpwnam_r(name, &pwstorage, rbuf, rbuflen, &pwent);
 	if (retval == ERANGE &&
@@ -2175,8 +2179,18 @@ static int get_group_users(genhomedircon_settings_t *s,
 	while (1) {
 		errno = 0;
 		pw = getpwent();
-		if (pw == NULL)
+		if (pw == NULL) {
+			/* The end of the users, or they cannot all be read:
+			 * those that have the group as their primary group
+			 * would be left out. */
+			if (lookup_failed(errno)) {
+				ERR(s->h_semanage,
+				    "could not read the users for group %s: %s",
+				    grname, strerror(errno));
+				goto cleanup;
+			}
 			break;
+		}
 		// skip users who also have this group as their
 		// primary group
 		if (lfind(pw->pw_name, group->gr_mem, &nmembers, sizeof(char *),
diff --git a/libsemanage/tests/Makefile b/libsemanage/tests/Makefile
index ef586c9819a8..675563362105 100644
--- a/libsemanage/tests/Makefile
+++ b/libsemanage/tests/Makefile
@@ -333,7 +333,7 @@ test-install-file-ext: regression/test_install_file_ext.c ../src/libsemanage.a
 	$(CC) $(CPPFLAGS) $(CFLAGS) $(LDFLAGS) -o $@ $^ $(LDLIBS)
 
 test: test-genhomedircon-group
-GROUP_WRAPS = getgrnam_r getpwnam_r getpwent setpwent endpwent semanage_path_subs_canonicalize semanage_fcontext_iterate
+GROUP_WRAPS = getgrnam_r getpwnam_r getpwent setpwent endpwent semanage_path_subs_canonicalize semanage_fcontext_iterate malloc
 test-genhomedircon-group: regression/test_genhomedircon_group.c ../src/genhomedircon.c ../src/libsemanage.a
 	$(CC) $(CPPFLAGS) $(CFLAGS) $(LDFLAGS) -o $@ $< ../src/libsemanage.a $(addprefix -Wl$(COMMA)--wrap=,$(GROUP_WRAPS)) $(LDLIBS)
 
diff --git a/libsemanage/tests/regression/test_genhomedircon_group.c b/libsemanage/tests/regression/test_genhomedircon_group.c
index b1d44cb7ceff..c821c970b2af 100644
--- a/libsemanage/tests/regression/test_genhomedircon_group.c
+++ b/libsemanage/tests/regression/test_genhomedircon_group.c
@@ -61,7 +61,8 @@ static semanage_user_t *user;
 static unsigned next_user, group_lookups, conflicts, missing_groups, labeled;
 static unsigned skipped_groups, skipped_users;
 static bool contexts_error;
-static int lookup_error, member_error;
+static int lookup_error, member_error, enum_error, enum_end;
+static bool range_error, fail_malloc;
 static const char *fail_user;
 
 static void fill_passwd(struct passwd *pw, const struct passwd *entry,
@@ -87,6 +88,12 @@ int __wrap_getpwnam_r(const char *name, struct passwd *pw, char *buf,
 	/* the lookup of one user fails */
 	if (member_error && strcmp(name, "bob") == 0)
 		return member_error;
+	/* or needs a larger buffer, which there is no memory for */
+	if (range_error && strcmp(name, "bob") == 0) {
+		range_error = false;
+		fail_malloc = true;
+		return ERANGE;
+	}
 	for (size_t i = 0; i < sizeof(users) / sizeof(users[0]); i++) {
 		if (strcmp(users[i].pw_name, name) != 0)
 			continue;
@@ -114,6 +121,18 @@ int __wrap_semanage_path_subs_canonicalize(const semanage_path_subs_t *local,
 						      result);
 }
 
+void *__real_malloc(size_t size);
+void *__wrap_malloc(size_t size);
+void *__wrap_malloc(size_t size)
+{
+	if (fail_malloc) {
+		fail_malloc = false;
+		errno = ENOMEM;
+		return NULL;
+	}
+	return __real_malloc(size);
+}
+
 void __wrap_setpwent(void);
 void __wrap_endpwent(void);
 struct passwd *__wrap_getpwent(void);
@@ -129,8 +148,16 @@ struct passwd *__wrap_getpwent(void)
 	static struct passwd pw;
 	static char directory[64];
 
-	if (next_user >= sizeof(users) / sizeof(users[0]))
+	/* the enumeration fails at its second entry */
+	if (enum_error && next_user == 1) {
+		errno = enum_error;
 		return NULL;
+	}
+	/* or ends, with what an NSS service that is not there leaves */
+	if (next_user >= sizeof(users) / sizeof(users[0])) {
+		errno = enum_end;
+		return NULL;
+	}
 	fill_passwd(&pw, &users[next_user++], directory, sizeof(directory));
 	return &pw;
 }
@@ -460,6 +487,29 @@ int main(void)
 	fail_user = NULL;
 	reset();
 
+	/* and one whose lookup has no memory for the buffer that it needs */
+	range_error = true;
+	assert(add_user(&s, &head, user, "bob", "user_u", "bob") == STATUS_ERR);
+	assert(!range_error && !fail_malloc && count_users() == 0);
+	reset();
+	range_error = true;
+	assert(map_group("intern_u", "%interns") != STATUS_SUCCESS);
+	assert(!range_error && !fail_malloc);
+	reset();
+
+	/* The users cannot all be read: the ones that have the group as
+	 * their primary group are not known.  The end of the list is no
+	 * error, whatever it leaves in errno. */
+	enum_error = EIO;
+	assert(map_group("staff_u", "%contractors") != STATUS_SUCCESS);
+	enum_error = 0;
+	reset();
+	enum_end = ENOENT;
+	assert(map_group("staff_u", "%contractors") == STATUS_SUCCESS);
+	assert(count_users() == 1);
+	enum_end = 0;
+	reset();
+
 	/* a mapping for the user itself takes precedence: no conflict */
 	assert(add_user(&s, &head, user, "bob", "user_u", "bob") ==
 	       STATUS_SUCCESS);
-- 
2.56.1

