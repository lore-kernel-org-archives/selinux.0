Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.222.177
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798492073;
	b=xFOxQKKGXXpiVLG0aj/L5JKEkANAXRlRI+F9lx4/gWbwKkx72DvpjswsFawAhU4bW3eb
	 7pIpkCOMNnJpFrhXQN7c90CsB8L3wXXJcSCzlw+6z+lqm29pg5eypjWtZX7iGOVH9/sLb
	 3CienlRWq7aHYM0M8zwHxp9AOL0JYsKy1qkQ936VbcaAJUIeczllTDuqFU92/xHTCqiEa
	 5I7C7YwHLgkg8B9LoQO6YjfipNh1GzcPcxFBcv8P5M3Lxhyw3AUEZwRR3BtrOgY1BoJqD
	 wwfd5sIDCiJt0qjvNNulEvLkMDDZK8jtA/dq61gMZxhko+3BGyrTmIBYgK8PZ6Egkcw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798492073;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=zdT221yfaJQ2PUSc9zl32NwYWQPqem3H9Hi2PxE26n8=;
	b=OgoryaX6OVpaY77HxQJVGAZIHA2/KlluF2OKNWok/vxN/c310+27j4RoUCsZRo/ZIldo
	 tW0FWTaoiucaiauqT6mkmiLzAunNs+KzS1e//xaKc0e4cy46i4gKtFZ3nbxoLnsgjI1zs
	 y5YXODOZMhopTFwF5DOuf0H8m/ZhnHu71rTlM7FLEY5uLEy0jYGKJ+/JjYwdQcy+naBhD
	 sU2uXJoNfIWssOj3JcWh5jSokDZMv6Yff/GGMLL36WnLepH0uKlw4Jk121Ckm1eOBUAmm
	 LOh8+xPfU8FbC7NAio9MuDLWW5BakAh9PfFu+PnMbk1+cDH66ro/lXa7LE+TD4ZqAUQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=oURJQFfV;
	arc=none smtp.remote-ip=209.85.222.177
Received: from mail-qk1-f177.google.com (mail-qk1-f177.google.com [209.85.222.177])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CA64F606A696
	for <selinux@vger.kernel.org>; Mon, 28 Dec 2026 21:07:52 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CA64F606A696
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=oURJQFfV
Received: by mail-qk1-f177.google.com with SMTP id af79cd13be357-96409406075so169499785a.3
        for <selinux@vger.kernel.org>; Mon, 28 Dec 2026 13:07:52 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798492072; x=1799096872; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=zdT221yfaJQ2PUSc9zl32NwYWQPqem3H9Hi2PxE26n8=;
        b=oURJQFfVH4jSiX+eUZ+rLqHenZgVggIGFon82Ngb7MKh9Vdx/mmsAJ6Vzv2ICQ3opQ
         v17iijYezBUEkCZqV84cPytApGguU80MKZbrHpFlazFj3wMS2JSP7o1bSWEx5mH4c7zq
         ksKki5k0RkpNIF9VKGneZx4y3MCCuLuusrvIAZQlcv01V5TfyYAINC/jReO6SUrjAlJb
         lKaPFblFVgq9txmM4rPKSo1xVKoQlWTxXh7g7ZibCqRYj9aBoaPPse5nXkbhLtNvGFon
         VYev8m3ocfYieR3VJEOM4hX7PV9VTjGUH0hv3PL83p3r/kRbiGnPsa/scU8jOItJDZOo
         56mQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798492072; x=1799096872;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=zdT221yfaJQ2PUSc9zl32NwYWQPqem3H9Hi2PxE26n8=;
        b=QwtkEwjO4WdxFKr2/OycP1vewk3SFhcF9eCbMn+rApKZm6st/cRm+P2vI8KpPkU5wf
         e+y+dxi08cyQMRblskFWNLJqJBnj1cqAztxocFymju3pANb9z4od7A1kydEn6ZHJ7I+K
         XFVcWfKR6GoBCQZHz4sEiOKYGI9qpdQquxtQyB/WJV2RfEdgNPMAHly57jucaH5JoGoF
         XOx7OfOn/o5Nfle8tZvEVulAXs8aZvRNr00fmHT+K+G/7ERpVxzLMjygN3/5Oir6btBJ
         0HpO5PDxM4BiMqNHRa4m3kwUvOX19rWk4HHmfpZy0Mi09vUIxGrHooF7wAmS8llx2D1j
         CtNA==
X-Gm-Message-State: AB4q+uF/L5zTprCpY3Uo0l/JMy5YupF12Da6tx+75ZvRRnUqDknOvOp1
	IdPNb4LSXUUZuXR1R7EmreiJratiHyDUyVs8n9J2slYuP19XDHck0IGjHl3lelBo
X-Gm-Gg: AZFdTZed15HvBay2LDkykqfNRBhoEGhZyizp8tp9bISiuLMpABSZZ22thVgBMhYQ/zp
	PPyXWA1sC+xlTS6rCKIJpoq/Vf32axy8pbvSp+V5xFZyAyEciFAS5cC8rGrgnAwUhR7YiBoUU2a
	Crhsi2xwj+POmTFJF3r+nXUz89MLrGTe5bA7o+0tgTiL+mPJvaj73GNBdBj6MohyYv3BPmo8Xuj
	hLFUAW7lGQRlavwjO3cqHFS1f5BQW6d74bZsYB5omSHEV89uAlZjdcTAPf6DkebFuWgO6Sd22Yy
	vYa8YlhlEANTZAytKeuofsUFNNoyHTRtNnkfnDJ+4lWkqbhJQ2AnLOd4nXaVWUQSInwBu2W5VTt
	EfI7Ufh0sLmnecgAyiRhBkwR6+WpEXLAbuwafI9ssfm+espYw6SiFT9aQ1k0dOx35U2YIWLY8Dn
	aOzgGnfSGMF4oBcd7Z9zYHwNct0OsdZcQTdyjPN4v5SFVFKe0cEX8s4+vnTsqTdtC7l317jHSAL
	nURqsKoTwe5vJOcjShwgE9TaWreF9KRfNo84FS6r0L0StlBi+PM9zKpTroKpiAqd3p2g0HY3QsD
	NCHlajJbMtQ8eI0WtnvShxaGT2rIWpxE+9LfZZuZSAMbtSGfg37raa/2bt/tidmTFZNCvCgc4UU
	wge2Eb0mPAnFDr7DBNyiHLJ9tRMTsaWuP9cUg4MKZLG8k9kX8zl2sHLriIjUIeTAMXvbkih/JlV
	ewAS3m26NGV+FfZWc7uSmH0DlyvAd94LZi8pMuKpcOBbxnmFKa2WBxiH2BT8qW5zqQiE/5
X-Received: by 2002:a05:620a:4542:b0:94c:ed16:1008 with SMTP id af79cd13be357-9562c0042eemr3831877885a.79.1798492071761;
        Mon, 28 Dec 2026 13:07:51 -0800 (PST)
Received: from fedora (ec2-52-70-167-183.compute-1.amazonaws.com. [52.70.167.183])
        by smtp.gmail.com with ESMTPSA id af79cd13be357-951df9f7de6sm2206175685a.26.2026.12.28.13.07.51
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 28 Dec 2026 13:07:51 -0800 (PST)
From: Stephen Smalley <stephen.smalley.work@gmail.com>
To: selinux@vger.kernel.org
Cc: plautrba@redhat.com,
	omosnacek@gmail.com,
	jason@perfinion.com,
	jwcart2@gmail.com,
	cathy.hu@suse.com,
	Stephen Smalley <stephen.smalley.work@gmail.com>
Subject: [PATCH 071/423] libsemanage: genhomedircon: accept white space after UID_MIN
Date: Mon, 28 Dec 2026 16:00:22 -0500
Message-ID: <20261228210648.3758819-71-stephen.smalley.work@gmail.com>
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

A line of /etc/login.defs with a blank, a tab or a carriage return
after the number,

    UID_MIN                  1000

is taken by useradd for 1000.  genhomedircon warns that the value is
not a number, and goes on with LU_UIDNUMBER of /etc/libuser.conf, or
with 500 when that is not set either.  The system accounts from 500 to
999 that have a login shell are then taken for the accounts of people:
the directory above the home directory of each becomes a home root, and
what is below it gets the contexts of home directories in
file_contexts.homedirs.

The values were read with atoi() until commit 2621f91acf10
("libsemanage: get_home_dirs: cleanup parsing of values from conf
files"), which asks for the end of the string right after the number.

Skip white space after the number, for UID_MIN, UID_MAX and
LU_UIDNUMBER.  Anything else after it is still refused, with the
warning.

Not changed: when UID_MIN is missing, or refused, and LU_UIDNUMBER is
not set, the minimum is 500 as it was before that commit, not the 1000
of useradd and not the 1000 that the warning names.

Reference: ANT-2026-VENF3A33
Fixes: 2621f91acf10 ("libsemanage: get_home_dirs: cleanup parsing of values from conf files")
Signed-off-by: Stephen Smalley <stephen.smalley.work@gmail.com>
---
 libsemanage/src/genhomedircon.c               |   7 +
 libsemanage/tests/.gitignore                  |   1 +
 libsemanage/tests/Makefile                    |   8 +-
 .../regression/test_genhomedircon_minuid.c    | 157 ++++++++++++++++++
 4 files changed, 172 insertions(+), 1 deletion(-)
 create mode 100644 libsemanage/tests/regression/test_genhomedircon_minuid.c

diff --git a/libsemanage/src/genhomedircon.c b/libsemanage/src/genhomedircon.c
index 39d61a2e1ae1..54c8fa492e68 100644
--- a/libsemanage/src/genhomedircon.c
+++ b/libsemanage/src/genhomedircon.c
@@ -541,6 +541,13 @@ static bool parse_uid_config(const char *file, const char *key, const char *sep,
 	errno = 0;
 	const unsigned long val = strtoul(uid_str, &endptr, 0);
 
+	/* White space after the number is not part of the value: shadow
+	   strips it from the lines of login.defs as well.  */
+	if (endptr != uid_str) {
+		while (isspace((unsigned char)*endptr))
+			endptr++;
+	}
+
 	if (endptr != uid_str && *endptr == '\0' && errno != ERANGE) {
 		*out = (uid_t)val;
 		free(uid_str);
diff --git a/libsemanage/tests/.gitignore b/libsemanage/tests/.gitignore
index c03568f587d9..6183155ff1f6 100644
--- a/libsemanage/tests/.gitignore
+++ b/libsemanage/tests/.gitignore
@@ -14,6 +14,7 @@ test-read-lock-release
 test-genhomedircon-user-home
 test-genhomedircon-default-root
 /test-pending-user
+/test-genhomedircon-minuid
 /test-ro-store-commit-num
 /test-port-legacy-range
 /test-setfiles-link
diff --git a/libsemanage/tests/Makefile b/libsemanage/tests/Makefile
index cd4b159ec216..8ba33627e933 100644
--- a/libsemanage/tests/Makefile
+++ b/libsemanage/tests/Makefile
@@ -33,6 +33,7 @@ clean distclean:
 	rm -f test-genhomedircon-conflict
 	rm -f test-ro-store-unreadable
 	rm -f test-ro-store-cil-cache
+	rm -f test-genhomedircon-minuid
 	rm -f test-ro-store-records
 	rm -f test-port-legacy-range
 	rm -f test-hll-filter
@@ -40,7 +41,7 @@ clean distclean:
 	rm -f test-setfiles-link
 	rm -f test-pending-user
 
-test: all test-genhomedircon-parent test-ro-store-policydb test-read-lock-release test-install-stale-disabled test-ro-store-clear test-genhomedircon-user-home test-genhomedircon-default-root test-pending-user test-genhomedircon-conflict
+test: all test-genhomedircon-parent test-ro-store-policydb test-read-lock-release test-install-stale-disabled test-ro-store-clear test-genhomedircon-user-home test-genhomedircon-default-root test-pending-user test-genhomedircon-minuid test-genhomedircon-conflict
 	./$(EXECUTABLE)
 	./test-config-empty
 	./test-genhomedircon-parent
@@ -56,6 +57,7 @@ test: all test-genhomedircon-parent test-ro-store-policydb test-read-lock-releas
 	./test-pending-user
 	./test-ro-store-unreadable
 	./test-ro-store-cil-cache
+	./test-genhomedircon-minuid
 	./test-ro-store-records
 	./test-ro-store-commit-num
 	./test-port-legacy-range
@@ -118,6 +120,10 @@ DEFAULT_ROOT_WRAPS = semanage_findval sepol_context_check stat asprintf
 test-genhomedircon-default-root: regression/test_genhomedircon_default_root.c ../src/genhomedircon.c ../src/path_subs.c ../src/libsemanage.a
 	$(CC) $(CPPFLAGS) $(CFLAGS) -D_GNU_SOURCE -ffunction-sections -fdata-sections $(LDFLAGS) -Wl,--gc-sections -o $@ $< ../src/path_subs.c ../src/libsemanage.a $(addprefix -Wl$(COMMA)--wrap=,$(DEFAULT_ROOT_WRAPS)) $(LDLIBS)
 
+MINUID_WRAPS = getpwent setpwent endpwent fopen stat semanage_fcontext_iterate
+test-genhomedircon-minuid: regression/test_genhomedircon_minuid.c ../src/genhomedircon.c ../src/libsemanage.a
+	$(CC) $(CPPFLAGS) $(CFLAGS) -D_GNU_SOURCE -ffunction-sections -fdata-sections $(LDFLAGS) -Wl,--gc-sections -o $@ $< ../src/libsemanage.a $(addprefix -Wl$(COMMA)--wrap=,$(MINUID_WRAPS)) $(LDLIBS)
+
 # Requires SWIG, Python development headers and the built shared library.
 PYTHON ?= python3
 .PHONY: test-python-module-buffer
diff --git a/libsemanage/tests/regression/test_genhomedircon_minuid.c b/libsemanage/tests/regression/test_genhomedircon_minuid.c
new file mode 100644
index 000000000000..e43027440bf5
--- /dev/null
+++ b/libsemanage/tests/regression/test_genhomedircon_minuid.c
@@ -0,0 +1,157 @@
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
+/* One account on each side of every minimum uid the scenarios expect. */
+static const uid_t uids[] = { 499, 500, 999, 1000, 1999, 2000 };
+#define NUIDS (sizeof(uids) / sizeof(uids[0]))
+
+static const char *login_defs, *libuser;
+static unsigned calls;
+
+void __wrap_setpwent(void);
+void __wrap_endpwent(void);
+struct passwd *__wrap_getpwent(void);
+void __wrap_setpwent(void)
+{
+	calls = 0;
+}
+void __wrap_endpwent(void)
+{
+}
+struct passwd *__wrap_getpwent(void)
+{
+	static char directory[64], name[] = "account", shell[] = "/bin/bash";
+	static struct passwd pw = { .pw_name = name,
+				    .pw_shell = shell,
+				    .pw_dir = directory };
+	if (calls >= NUIDS)
+		return NULL;
+	pw.pw_uid = pw.pw_gid = uids[calls++];
+	snprintf(directory, sizeof(directory), "/uid%u/home",
+		 (unsigned)pw.pw_uid);
+	return &pw;
+}
+
+FILE *__real_fopen(const char *path, const char *mode);
+FILE *__wrap_fopen(const char *path, const char *mode);
+FILE *__wrap_fopen(const char *path, const char *mode)
+{
+	const char *text;
+	FILE *fp;
+
+	if (!strcmp(path, PATH_SHELLS_FILE))
+		text = "/bin/bash\n";
+	else if (!strcmp(path, PATH_ETC_LOGIN_DEFS))
+		text = login_defs;
+	else if (!strcmp(path, PATH_ETC_LIBUSER))
+		text = libuser;
+	else if (!strcmp(path, PATH_ETC_USERADD))
+		text = NULL;
+	else
+		return __real_fopen(path, mode);
+
+	if (!text) {
+		errno = ENOENT;
+		return NULL;
+	}
+	fp = tmpfile();
+	assert(fp && fputs(text, fp) >= 0);
+	rewind(fp);
+	return fp;
+}
+
+int __wrap_stat(const char *path, struct stat *sb);
+int __real_stat(const char *path, struct stat *sb);
+int __wrap_stat(const char *path, struct stat *sb)
+{
+	if (!strcmp(path, PATH_EXPORT_HOME)) {
+		errno = ENOENT;
+		return -1;
+	}
+	return __real_stat(path, sb);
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
+	(void)sh;
+	(void)fn;
+	(void)arg;
+	return 0;
+}
+
+int main(void)
+{
+	const struct {
+		const char *login_defs, *libuser;
+		uid_t minuid, maxuid;
+	} scenarios[] = {
+		/* UID_MIN is used as it is */
+		{ "UID_MIN 1000\nUID_MAX 60000\n", NULL, 1000, 60000 },
+		{ "UID_MIN 500\nUID_MAX 60000\n", NULL, 500, 60000 },
+		{ "UID_MIN 2000\nUID_MAX 60000\n", NULL, 2000, 60000 },
+		{ "UID_MIN 1000\n", "LU_UIDNUMBER = 500\n", 1000, 60000 },
+		{ "UID_MIN 500\n", "LU_UIDNUMBER = 2000\n", 500, 60000 },
+		/* white space after a number is not part of the value */
+		{ "UID_MIN 1000 \nUID_MAX 60000\n", NULL, 1000, 60000 },
+		{ "UID_MIN 2000 \nUID_MAX 60000\n", NULL, 2000, 60000 },
+		{ "UID_MIN\t2000\t \nUID_MAX 60000\n", NULL, 2000, 60000 },
+		{ "UID_MIN 2000\r\nUID_MAX 60000\r\n", NULL, 2000, 60000 },
+		{ "UID_MIN 500\nUID_MAX 1500 \n", NULL, 500, 1500 },
+		{ NULL, "LU_UIDNUMBER = 2000 \n", 2000, FALLBACK_MAXUID },
+		/* anything else after it is: LU_UIDNUMBER stands in */
+		{ "UID_MIN 1000 users\n", "LU_UIDNUMBER = 2000\n", 2000,
+		  FALLBACK_MAXUID },
+		{ "UID_MIN 1000x\n", "LU_UIDNUMBER = 2000\n", 2000,
+		  FALLBACK_MAXUID },
+		{ "UID_MIN  \n", "LU_UIDNUMBER = 2000\n", 2000,
+		  FALLBACK_MAXUID },
+		{ "UID_MIN 500\nUID_MAX 1500 users\n", NULL, 500,
+		  FALLBACK_MAXUID },
+		/* no UID_MIN */
+		{ NULL, "LU_UIDNUMBER = 2000\n", 2000, FALLBACK_MAXUID },
+		{ "UID_MAX 60000\n", "LU_UIDNUMBER = 500\n", 500, 60000 },
+	};
+	semanage_handle_t sh = { 0 };
+	unsigned cases = 0;
+
+	assert(FALLBACK_MAXUID == 60000);
+	for (unsigned i = 0; i < sizeof(scenarios) / sizeof(scenarios[0]);
+	     i++) {
+		genhomedircon_settings_t s = { .usepasswd = 1,
+					       .h_semanage = &sh };
+		semanage_list_t *homes = NULL;
+
+		login_defs = scenarios[i].login_defs;
+		libuser = scenarios[i].libuser;
+		assert(get_home_dirs(&s, &homes) == STATUS_SUCCESS && homes);
+		assert(semanage_list_find(homes, PATH_DEFAULT_HOME));
+		for (unsigned u = 0; u < NUIDS; u++) {
+			char parent[64];
+
+			snprintf(parent, sizeof(parent), "/uid%u",
+				 (unsigned)uids[u]);
+			assert(!!semanage_list_find(homes, parent) ==
+			       (uids[u] >= scenarios[i].minuid &&
+				uids[u] <= scenarios[i].maxuid));
+		}
+		semanage_list_destroy(&homes);
+		cases++;
+	}
+	printf("genhomedircon minimum uid: %u cases passed\n", cases);
+	return 0;
+}
-- 
2.56.1

