Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.222.174
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798492142;
	b=q6fvWJTwSbgIAsRGnvqWvM0a2UtjQBTJrMA/eVs3sFNFRKU0Czc2E+vKLPmPJDYxfrID
	 9dGOCRh1EsJUCVqpaF9bMlGcetRy6W+yXPu/FY49nIo77phrV+8a6EwU6SzRGnmsEH14m
	 ksMgJUd4dU6XYgZ6wdhP8tmd0lQWheeuDSwa2HK24hNorYVKsSF4NMwKoo6PUr14h+zQ4
	 ia/7BBHZstrMwIaZmJNpw3QfZe/wcmvORjsNI0SI5kI08OVfZlO3mDHoHATWbojiwTtDF
	 kHLwIDVUAmAijvwkTx84C+MG89FZIY5Y1QZUayfb4IGm2fvS5Kd3AEy3qlt13GDQa5g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798492142;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=giseqA9Qr+Hd/Fx95DnKPPREL9bPxpw2GqnU7R+rVDI=;
	b=Hi6iLhRI6idI9v7rIyORv9qVLzL94TclXdS4YVzHzmCE6/w3H/MxFhltMEdSpb89hGMF
	 m87TwoKHxHTcta32niusS2FBHP37fiFX59PDNvpem1b1d0uZgPgQAUpuFjFRXdS2ZYnMm
	 thvbuWIN1Ry9IHK3oeP2kq3U9iw9q9z9pQ5DZ3liMSSwiavaD1PXJs1yptHlqq1WcDRK+
	 fJWIzKJtg6T1CmlIYqPcSbs9dfYTbRq2xx8lEpfLLjcdJDPVm3559r9vs1ccnhWVYPI/E
	 E10huipXDscNHaIlceD8sOBUgZUQL8Dwk6i2JIZ9SnCa0TPhAV+c5nqGFoIYlkPKenQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=lLu74CQA;
	arc=none smtp.remote-ip=209.85.222.174
Received: from mail-qk1-f174.google.com (mail-qk1-f174.google.com [209.85.222.174])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 02543606A68D
	for <selinux@vger.kernel.org>; Mon, 28 Dec 2026 21:09:01 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 02543606A68D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=lLu74CQA
Received: by mail-qk1-f174.google.com with SMTP id af79cd13be357-953020da262so852598885a.2
        for <selinux@vger.kernel.org>; Mon, 28 Dec 2026 13:09:01 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798492141; x=1799096941; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=giseqA9Qr+Hd/Fx95DnKPPREL9bPxpw2GqnU7R+rVDI=;
        b=lLu74CQATsfAKb9isi3hEnKozY3dfpR7FcUaR8mugN7BC8EqtTevAu/8IvoDkhAx9L
         F/5ovgrvlIOfhpDWdU/fS/LCZH/V410U5N1eWTooh8hz1/o40YVBtIeSFtK8VNJXIep4
         zpERYPQp9eHQPioYQ9oa3/rWi0pqUhVxOew3EcqnCMnx6/X8WirtR1oAs1BuZgi4aDL7
         6E1ElkPCThrrSXr54iX/xy9Q6+0BcJhQ34rytaHbloN28CcnbpJHeCykFM3bzHNm7aqK
         k+hKPxc35O08PKL3EGik/qjHMC19o+rngPtj9WEA/2ST5JHqQH4mPOzx2w5J0EoqzMwU
         yBgQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798492141; x=1799096941;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=giseqA9Qr+Hd/Fx95DnKPPREL9bPxpw2GqnU7R+rVDI=;
        b=W2zZFSYgDDdkNlPlRfvuU5uPEazOowUOAHDqtI8P87GVxuxpDu2eUDi4Dii7Rxnlao
         Ao7SO98QI7z886UTa84Bj7/3y0AWfN2zzdKw14r3Jx6gK2wTPDr+gnb7PPFB9kyyyk3A
         ujFFcDAYuepy5tKqg2vsxB5/IN6IeJY2TINPMEpQB0PSS7dba99uZDPnmufzzHBkx23s
         BsFndZ6JzONxcokKujzi2CEUf6IeVwt5dPd4x92XfQH4UWMGojJvZh9AKasVJAvv0bx5
         7bZSnzevGrtPWkmbs8tGVndPOkGBeskRcQbqtjWNmorPXVtHeHgcmgbRPfk6SJA8rEmG
         PNjA==
X-Gm-Message-State: AB4q+uG+dcRIfKq/EGBJcqoGu9l+KKwd5464O4RmaxDKJiq2wjTT9LKD
	3iHlVWpBen3sOThBVgOYe1L53Hv+GBXWrKSgn8nMNGMlvyaIRnxt2bwGZREb5gt9
X-Gm-Gg: AZFdTZcgzBfa9LX9E1kUwM9RGyTZPKgxanwyIQuoQlpfwZDshZEgFxSbGg0Nm9sfq5Z
	3URN1y/Aqo0SOWbKm47YJe4jKx3ljkYucvnbeWVRq7eZGTnhdX/4SaQRzeX8+p2XvWv1aIbg4TV
	kN9yQoe504+VOax9KIn1a//KDE0L8fPS6AWCK5U3y/+7WoWCQXEaYX2Gn96JA3cp5U1If3P7YX3
	n92Tt/mrUXm2T6rAC63CuRh2W2NOaAL/OcoFK4JR0+s4zmKJOAfrUYuEV4zSM7wyJ4WGtG6ow6C
	Flz5Lp9II3i838A1hoHRfl4UOJtPuatOK35MqMafBPAv5XFl51PKPqF8bR79JTmctfAQ/NUNEkJ
	VLUeOQ1NTSfjoQckTxNCXf0rcLHxUB/QsNyGNjGhuvUUGnGpfc/oCZzhTfwOeHyn2SQjlf0S4+W
	SDXsO2RhXY178seVhnxvReLzP9TuEaMJZdXetwfvf/YzFY5V7n+HsluTasMeiIJxh2XldFpP+Ip
	WTxpZCNRQhARwWbVW2hzc0z99UdjxbHt8CW9Q7s7tdC5j96mVOZUo7h+5UvIEciqlc9EA49F6Yi
	V5BBVYOYffGxy3wwwWC6/6la0a8TWi1zT6sqRro7q392dplWzVvJfgTpXguSJa0S/HxZTRVqmU3
	2mfP9hqS+Cc1PiAyUtHGIXCeqb5LPSyNq7Wex1mTT1Pg2SCOldw9gajc5E7siBTzDMyEVSjEREL
	oTmlMHILX0Dyf4lRvjh9dHaP/T8rCoer4FCVo+c6zpfgDnm9LkoMkao0AuC9evvWHuRCHKxA0ro
	BbifUohzpaemqZEGQ==
X-Received: by 2002:a05:620a:290c:b0:93f:43a4:a47e with SMTP id af79cd13be357-9562af804b2mr4088918585a.43.1798492141053;
        Mon, 28 Dec 2026 13:09:01 -0800 (PST)
Received: from fedora (ec2-52-70-167-183.compute-1.amazonaws.com. [52.70.167.183])
        by smtp.gmail.com with ESMTPSA id af79cd13be357-951df9f7de6sm2206175685a.26.2026.12.28.13.09.00
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 28 Dec 2026 13:09:00 -0800 (PST)
From: Stephen Smalley <stephen.smalley.work@gmail.com>
To: selinux@vger.kernel.org
Cc: plautrba@redhat.com,
	omosnacek@gmail.com,
	jason@perfinion.com,
	jwcart2@gmail.com,
	cathy.hu@suse.com,
	Stephen Smalley <stephen.smalley.work@gmail.com>
Subject: [PATCH 186/423] libsemanage: genhomedircon: do not look into a user that was not found
Date: Mon, 28 Dec 2026 16:02:17 -0500
Message-ID: <20261228210648.3758819-186-stephen.smalley.work@gmail.com>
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

A login can be mapped to an SELinux user that the policy does not, or
no longer, define.  genhomedircon takes default values for it, and
then looks for the role in the user that it did not find, and the
program that commits the policy ends with a segmentation fault.

Without a user there is no role to find.

Reference: ANT-2026-43RDVJDL
Fixes: 88e334f19233 ("genhomedircon: use userprefix as the role for homedir content")
Signed-off-by: Stephen Smalley <stephen.smalley.work@gmail.com>
---
 libsemanage/src/genhomedircon.c               |   3 +-
 libsemanage/tests/.gitignore                  |   1 +
 libsemanage/tests/Makefile                    |   7 +
 .../regression/test_genhomedircon_null_user.c | 206 ++++++++++++++++++
 4 files changed, 216 insertions(+), 1 deletion(-)
 create mode 100644 libsemanage/tests/regression/test_genhomedircon_null_user.c

diff --git a/libsemanage/src/genhomedircon.c b/libsemanage/src/genhomedircon.c
index bb315368d681..f6e3731bba73 100644
--- a/libsemanage/src/genhomedircon.c
+++ b/libsemanage/src/genhomedircon.c
@@ -435,8 +435,9 @@ static char *fc_regex_escape(const char *s)
 static int prefix_is_homedir_role(const semanage_user_t *user,
 				  const char *prefix)
 {
+	/* the login may map to an SELinux user that could not be found */
 	return strcmp(OBJECT_R, prefix) == 0 ||
-	       semanage_user_has_role(user, prefix);
+	       (user && semanage_user_has_role(user, prefix));
 }
 
 static semanage_list_t *default_shell_list(void)
diff --git a/libsemanage/tests/.gitignore b/libsemanage/tests/.gitignore
index c36dd14b9e3d..30535fcd6014 100644
--- a/libsemanage/tests/.gitignore
+++ b/libsemanage/tests/.gitignore
@@ -22,5 +22,6 @@ test-genhomedircon-default-root
 /test-refresh-cil-checksum
 /test-genhomedircon-group
 /test-install-file-ext
+/test-genhomedircon-null-user
 /test-hll-filter
 test-genhomedircon-conflict
diff --git a/libsemanage/tests/Makefile b/libsemanage/tests/Makefile
index 357a87ec2669..c990d4497628 100644
--- a/libsemanage/tests/Makefile
+++ b/libsemanage/tests/Makefile
@@ -43,6 +43,7 @@ clean distclean:
 	rm -f test-refresh-cil-checksum
 	rm -f test-genhomedircon-group
 	rm -f test-install-file-ext
+	rm -f test-genhomedircon-null-user
 	rm -f test-pending-user
 
 test: all test-genhomedircon-parent test-ro-store-policydb test-read-lock-release test-install-stale-disabled test-ro-store-clear test-genhomedircon-user-home test-genhomedircon-default-root test-pending-user test-genhomedircon-minuid test-genhomedircon-conflict
@@ -70,6 +71,7 @@ test: all test-genhomedircon-parent test-ro-store-policydb test-read-lock-releas
 	./test-refresh-cil-checksum
 	./test-genhomedircon-group
 	./test-install-file-ext
+	./test-genhomedircon-null-user
 	./test-hll-filter
 
 test-config-empty: regression/test_config_empty.c ../src/libsemanage.a
@@ -159,6 +161,11 @@ GROUP_WRAPS = getgrnam_r getpwnam_r getpwent setpwent endpwent semanage_path_sub
 test-genhomedircon-group: regression/test_genhomedircon_group.c ../src/genhomedircon.c ../src/libsemanage.a
 	$(CC) $(CPPFLAGS) $(CFLAGS) $(LDFLAGS) -o $@ $< ../src/libsemanage.a $(addprefix -Wl$(COMMA)--wrap=,$(GROUP_WRAPS)) $(LDLIBS)
 
+test: test-genhomedircon-null-user
+NULL_USER_WRAPS = semanage_seuser_list semanage_user_list semanage_user_query semanage_fcontext_iterate getpwnam_r getgrnam_r getpwent setpwent endpwent
+test-genhomedircon-null-user: regression/test_genhomedircon_null_user.c ../src/genhomedircon.c ../src/libsemanage.a
+	$(CC) $(CPPFLAGS) $(CFLAGS) $(LDFLAGS) -o $@ $< ../src/libsemanage.a $(addprefix -Wl$(COMMA)--wrap=,$(NULL_USER_WRAPS)) $(LDLIBS)
+
 test: test-refresh-cil-checksum
 test-refresh-cil-checksum: regression/test_refresh_cil_checksum.c ../src/libsemanage.a
 	$(CC) $(CPPFLAGS) $(CFLAGS) $(LDFLAGS) -o $@ $^ $(LDLIBS)
diff --git a/libsemanage/tests/regression/test_genhomedircon_null_user.c b/libsemanage/tests/regression/test_genhomedircon_null_user.c
new file mode 100644
index 000000000000..95e961633421
--- /dev/null
+++ b/libsemanage/tests/regression/test_genhomedircon_null_user.c
@@ -0,0 +1,206 @@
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
+/*
+ * A login mapping may name an SELinux user that the policy does not (or no
+ * longer) define. genhomedircon then has no user record for the mapping
+ * and must fall back to default values without looking at the record.
+ */
+
+#define LOGIN "alice"
+#define GROUP "staff"
+#define GROUP_LOGIN "%" GROUP
+#define SEUSER "staff_u"
+#define ROLE "staff_r"
+
+static const struct scenario {
+	const char *login; /* login name of the mapping to SEUSER */
+	bool defined; /* does the policy define SEUSER? */
+	const char *prefix; /* userprefix of SEUSER, if defined */
+	const char *expected_prefix;
+	const char *expected_role;
+} *cur;
+
+int __wrap_semanage_seuser_list(semanage_handle_t *sh,
+				semanage_seuser_t ***records,
+				unsigned int *count);
+int __wrap_semanage_seuser_list(semanage_handle_t *sh,
+				semanage_seuser_t ***records,
+				unsigned int *count)
+{
+	semanage_seuser_t **list = calloc(1, sizeof(*list));
+	assert(list);
+	assert(semanage_seuser_create(sh, &list[0]) == 0);
+	assert(semanage_seuser_set_name(sh, list[0], cur->login) == 0);
+	assert(semanage_seuser_set_sename(sh, list[0], SEUSER) == 0);
+	*records = list;
+	*count = 1;
+	return STATUS_SUCCESS;
+}
+
+static semanage_user_t *policy_user(semanage_handle_t *sh)
+{
+	semanage_user_t *user = NULL;
+	assert(semanage_user_create(sh, &user) == 0);
+	assert(semanage_user_set_name(sh, user, SEUSER) == 0);
+	assert(semanage_user_set_prefix(sh, user, cur->prefix) == 0);
+	assert(semanage_user_add_role(sh, user, ROLE) == 0);
+	return user;
+}
+
+int __wrap_semanage_user_list(semanage_handle_t *sh, semanage_user_t ***records,
+			      unsigned int *count);
+int __wrap_semanage_user_list(semanage_handle_t *sh, semanage_user_t ***records,
+			      unsigned int *count)
+{
+	semanage_user_t **list = calloc(1, sizeof(*list));
+	assert(list);
+	if (cur->defined)
+		list[0] = policy_user(sh);
+	*records = list;
+	*count = cur->defined ? 1 : 0;
+	return STATUS_SUCCESS;
+}
+
+int __wrap_semanage_user_query(semanage_handle_t *sh,
+			       const semanage_user_key_t *key,
+			       semanage_user_t **response);
+int __wrap_semanage_user_query(semanage_handle_t *sh,
+			       const semanage_user_key_t *key,
+			       semanage_user_t **response)
+{
+	(void)key;
+	if (!cur->defined)
+		return STATUS_ERR;
+	*response = policy_user(sh);
+	return STATUS_SUCCESS;
+}
+
+int __wrap_getpwnam_r(const char *name, struct passwd *pwd, char *buf,
+		      size_t buflen, struct passwd **result);
+int __wrap_getpwnam_r(const char *name, struct passwd *pwd, char *buf,
+		      size_t buflen, struct passwd **result)
+{
+	static char login[] = LOGIN, home[] = "/home/" LOGIN;
+	(void)buf;
+	(void)buflen;
+	assert(!strcmp(name, LOGIN));
+	memset(pwd, 0, sizeof(*pwd));
+	pwd->pw_name = login;
+	pwd->pw_uid = 1000;
+	pwd->pw_gid = 1000;
+	pwd->pw_dir = home;
+	*result = pwd;
+	return 0;
+}
+
+int __wrap_getgrnam_r(const char *name, struct group *grp, char *buf,
+		      size_t buflen, struct group **result);
+int __wrap_getgrnam_r(const char *name, struct group *grp, char *buf,
+		      size_t buflen, struct group **result)
+{
+	static char group[] = GROUP, login[] = LOGIN;
+	static char *members[] = { login, NULL };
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
+/* No file context stands in the way of the home directory of the group. */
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
+int main(void)
+{
+	static const struct scenario scenarios[] = {
+		/* the SELinux user exists: its prefix decides */
+		{ LOGIN, true, ROLE, ROLE, ROLE },
+		{ LOGIN, true, OBJECT_R, OBJECT_R, OBJECT_R },
+		{ LOGIN, true, "user", "user", NULL },
+		{ GROUP_LOGIN, true, ROLE, ROLE, ROLE },
+		{ DEFAULT_LOGIN, true, ROLE, ROLE, ROLE },
+		{ DEFAULT_LOGIN, true, "user", "user", NULL },
+		/* the SELinux user is missing: the login name is the prefix */
+		{ LOGIN, false, NULL, LOGIN, NULL },
+		{ GROUP_LOGIN, false, NULL, LOGIN, NULL },
+		{ DEFAULT_LOGIN, false, NULL, DEFAULT_LOGIN, NULL },
+	};
+	semanage_handle_t sh = { 0 };
+	unsigned cases = 0;
+	sh.sepolh = sepol_handle_create();
+	assert(sh.sepolh);
+	for (unsigned i = 0; i < sizeof(scenarios) / sizeof(scenarios[0]);
+	     i++) {
+		genhomedircon_settings_t s = { .usepasswd = 1,
+					       .h_semanage = &sh };
+		genhomedircon_user_entry_t *entry;
+		const char *role;
+		cur = &scenarios[i];
+		if (!strcmp(cur->login, DEFAULT_LOGIN)) {
+			assert(setup_fallback_user(&s) == 0);
+			entry = s.fallback;
+			assert(entry && !strcmp(entry->name, FALLBACK_NAME));
+		} else {
+			int errors = -1;
+			entry = get_users(&s, &errors);
+			assert(errors == 0);
+			assert(entry && !strcmp(entry->name, LOGIN));
+			assert(!strcmp(entry->home, "/home/" LOGIN));
+			assert(!strcmp(entry->login, cur->login));
+		}
+		assert(!entry->next);
+		assert(!strcmp(entry->sename, SEUSER));
+		assert(!strcmp(entry->prefix, cur->expected_prefix));
+		assert(!strcmp(entry->level, FALLBACK_LEVEL));
+		role = entry->homedir_role;
+		if (cur->expected_role)
+			assert(role && !strcmp(role, cur->expected_role));
+		else
+			assert(!role);
+		pop_user_entry(&entry);
+		cases++;
+	}
+	sepol_handle_destroy(sh.sepolh);
+	printf("genhomedircon missing SELinux user: %u cases passed\n", cases);
+	return 0;
+}
-- 
2.56.1

