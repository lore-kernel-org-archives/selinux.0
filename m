Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.222.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798492144;
	b=luSeYFyHbFlh927E0D6Ex62c/BCYZxGJSQwmB49LolU1GU+Ej9bshjy+g2a3ri+k1on+
	 I/LuzDcMxeOyGrnox68qFjtHDSCNS5H8Nh7EzZXU9zmOC/S8DsqK25VtGYqwCxlPhqH6T
	 hX7D7LOtmiU/H0ZH9xkpG1mGYRtigg4ZrGVkFudpomio08DXIahKQrln5BhbuJk4p3bEF
	 oU7sCS5rnpn/qOOB8ZPusSPWT1T+y9I9bEN5EWhi2cqwW/PWHmWNblkR68CsE9gUh0N9n
	 kz2oeP7A2TYVoYpk7XDOzUm0AZgT1bBx+rQYFFGGACeVtMPUHA5l+rlnN6665nuruUg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798492144;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=u/tD7HHdVEE1YLoNM9XHOJxE8+opnmWcjTezLS8COWM=;
	b=GqHLCp+DnnSR8Wti1Bznp3O61xjNUcHNP0WN3Vy9eI1Ny2H1ZTwkzweSDHB1+bUlKvYD
	 3kbXpDHln5oUna7s613B/RJrcaseWH7WqJWkh3P2aYYswThrWEOG9BCbbAFiCWi/C7ep6
	 rsDJHZIwYl96LJudUgOqPY/2SX9TchueYOFXzBE36MtRZKQJD4t/6MoKIQMjhmBu9+puR
	 v79vJsKzejkdZRIMcfMccM6Kw8R+QbVqnv4Nm7xsMKLzYjWdYqGdm8QiB7GOaJb/xSuwD
	 WOD1er19WlPtbo4F0QGUpfPaZPJzBl4YmuAtFnbf+zeepu//IU8WZasHpq8XqyilkPA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=aztjJAAM;
	arc=none smtp.remote-ip=209.85.222.172
Received: from mail-qk1-f172.google.com (mail-qk1-f172.google.com [209.85.222.172])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E6384606A68D
	for <selinux@vger.kernel.org>; Mon, 28 Dec 2026 21:09:03 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E6384606A68D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=aztjJAAM
Received: by mail-qk1-f172.google.com with SMTP id af79cd13be357-952643d2dffso734707385a.3
        for <selinux@vger.kernel.org>; Mon, 28 Dec 2026 13:09:03 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798492143; x=1799096943; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=u/tD7HHdVEE1YLoNM9XHOJxE8+opnmWcjTezLS8COWM=;
        b=aztjJAAMm4sT2wmoDDAdiKTUuFZBFHm2Vorx14wAezveJHDqOpzg8ySWFYwwpIlnhP
         OKBvtpt5JjPd29euTy5MTjtPauO/lX6zWU1I74sJinGyxkqDBZbzYZKFcKjLHo5Jq/9K
         sMZZecxN2Z2ELyd3Jnvg2mzyZtaZZCMWqioCnlIWHrwz+vZdba0tZxt7xH/AatQfzwwq
         +c9yPHrPqNUbWsHmhV1cV5b8ltjnRPq3VqFG2OLmxtCagixqWaevhWQZUDj/wkw5KvPT
         f5Mhjue13vZqyKSNNS3BAdOxLqP5Uzz3kwuQ8QQ4zvQa545UNcWj2p11bDDacZQlYrAJ
         zg2g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798492143; x=1799096943;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=u/tD7HHdVEE1YLoNM9XHOJxE8+opnmWcjTezLS8COWM=;
        b=US2uS08/D7vozBK2yG5tYDJFsGb34D/uvMBubduXeazDS5QkC1ES1prD+Akkmnt7Ho
         VNt5NTQi5VLXDgyLCFnQ8fNLl3H5PK7RO0KC7EqfKtZD0vV4Ui2cFoaaH5PmkpA9EfB3
         WgUH6YLx6Qre/H/NThpp8XY4Fg7vesZQ1Rqon7yNz2Px8hYYZeUyrHJLEpLfyRZt8xJI
         ITXf5oLPtPpQ9CqWf9XcoMeOAavOJxbpcKloUidTez0GzMKjfnA9BLTiOXtEhzwA1Bdk
         aKtWljfweBWGp07YhOILCfyBJY0AMWPgyDfPSIzJqsRj96v5tqXJgh0A7zfuyT0HGglY
         pyQw==
X-Gm-Message-State: AB4q+uF6Y6pCqTOR3aYn73kAhiLxTa84tLwupNWJBOj3e+LVyR9IL5wc
	jbAZcQS+p2QEM0fUjh2zbMC9CDsWNg1qTFSfb2QOUmBcxKIvPXIhOX4gvZN7610B
X-Gm-Gg: AZFdTZciV7caiQ3hILM94OSL1O4hbbbn98mJhbWwzKFAsXfBnYdvNZpxyAnN4571fkD
	JGIyhNdPGy70wZT/KdcDkRT3+tfeBS9Y3ehMQOu46s06udEJ5ijkaGx7l5eKUJ2xPhl+czYWohr
	dbhlxnAUFsosCZWptZnp6+UR7rbvx2VftpdPAczRH4Fmq7tRFXT5AwobW5BBDqXjQXxdOX5KFhB
	FgmBROPTmJ23L2ik/44JOWDetjZXtzOvTmKN+wgoTDjl3OJv/B1Pyzi/NDPAVKnWLC6NCP7q6J8
	psvxaV46vYg0oHHhAKWnk2HIT+C0aYOGldtM83PKIA3sE45QNxOlZFMKqeYVmDlYwebZfuxV0yF
	OrGQhSSiQ7oReTpiX2Ys3TdatSzLGuaz+VMAwMekdq4aNtD4ta3Cyjpm2TgmfenMrwgSfjR8u4V
	l1VGYqVXtNHSLjK+J2mPHiC12GrOUv9WwhBRONmjM585d4eJsNIv60i8FJ0FjuGzcEzME+HyxG2
	ymTTuA8z0FmE1tF5CElSs0WxKRXg03W2vYOLaQnIyrwmOy+8WDN/NCJNlnYKHkoM5e7vI4WR/eI
	tnpwE7vUvovlp5bNCJghezoBd/EeqEbLl+0o3df11sqVitSBVsFfB4v8kwUFHOIm2NDqnZFn9VK
	LzxiOVZMWz6hF/kZWSb0EtPuHrhZW57jf90L8SMsC3LO6lqv4QocQQ1X9VJ4boVD2/zorVVw5l7
	G0N69pZ0XMEByI4djvn37YezL49vsTBoTXVp1v56uR6OmnK0VrMvVLNbzGA3fVUqMf5Gk+Hg==
X-Received: by 2002:a05:620a:46a7:b0:949:733e:dde5 with SMTP id af79cd13be357-9562c6cc5e3mr4129778085a.66.1798492142809;
        Mon, 28 Dec 2026 13:09:02 -0800 (PST)
Received: from fedora (ec2-52-70-167-183.compute-1.amazonaws.com. [52.70.167.183])
        by smtp.gmail.com with ESMTPSA id af79cd13be357-951df9f7de6sm2206175685a.26.2026.12.28.13.09.02
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 28 Dec 2026 13:09:02 -0800 (PST)
From: Stephen Smalley <stephen.smalley.work@gmail.com>
To: selinux@vger.kernel.org
Cc: plautrba@redhat.com,
	omosnacek@gmail.com,
	jason@perfinion.com,
	jwcart2@gmail.com,
	cathy.hu@suse.com,
	Stephen Smalley <stephen.smalley.work@gmail.com>
Subject: [PATCH 189/423] libsemanage: genhomedircon: put the context of an entry in its last field
Date: Mon, 28 Dec 2026 16:02:20 -0500
Message-ID: <20261228210648.3758819-189-stephen.smalley.work@gmail.com>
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

The context of a template line is replaced by the one of the user by
looking for its text from the start of the line.  When the home
directory or the name of the user has that text in it, which a name
service can serve, the context is put there, and the entry is one for
another path with the context of the template:

    HOME_DIR/.+    system_u:object_r:user_home_t:s0

becomes, for a user of secret_u at s1 with the home directory
/home/system_u:object_r:user_home_t:s0,

    /home/secret_u:object_r:user_home_t:s1/.+    system_u:object_r:user_home_t:s0

The files of that home directory get the label of a more general
entry.

The context is the last field of the line, which is where it was read
from.  Write the new one there.

Reference: ANT-2026-LZH8MC7E
Fixes: d97292639cf8 ("genhomedircon: remove hardcoded refpolicy strings")
Signed-off-by: Stephen Smalley <stephen.smalley.work@gmail.com>
---
 libsemanage/src/genhomedircon.c               |   9 +-
 libsemanage/tests/.gitignore                  |   1 +
 libsemanage/tests/Makefile                    |   7 ++
 .../regression/test_genhomedircon_context.c   | 110 ++++++++++++++++++
 4 files changed, 124 insertions(+), 3 deletions(-)
 create mode 100644 libsemanage/tests/regression/test_genhomedircon_context.c

diff --git a/libsemanage/src/genhomedircon.c b/libsemanage/src/genhomedircon.c
index 3187680a479d..b0fc1f0aa7b9 100644
--- a/libsemanage/src/genhomedircon.c
+++ b/libsemanage/src/genhomedircon.c
@@ -1173,9 +1173,12 @@ static int write_contexts(genhomedircon_settings_t *s, FILE *out,
 			goto fail;
 		}
 
-		temp = semanage_str_replace(old_context_str, new_context_str,
-					    line, 1);
-		if (!temp) {
+		/*
+		 * Put the new context where the last field starts: its text
+		 * may be in the home directory or the user name as well.
+		 */
+		if (asprintf(&temp, "%.*s%s", (int)(old_context_str - line),
+			     line, new_context_str) < 0) {
 			goto fail;
 		}
 		free(line);
diff --git a/libsemanage/tests/.gitignore b/libsemanage/tests/.gitignore
index 0edd86847ac7..4bc8b81e80aa 100644
--- a/libsemanage/tests/.gitignore
+++ b/libsemanage/tests/.gitignore
@@ -24,5 +24,6 @@ test-genhomedircon-default-root
 /test-install-file-ext
 /test-genhomedircon-null-user
 /test-genhomedircon-member-name
+/test-genhomedircon-context
 /test-hll-filter
 test-genhomedircon-conflict
diff --git a/libsemanage/tests/Makefile b/libsemanage/tests/Makefile
index ef5d4b395ac8..cdb83ff159a6 100644
--- a/libsemanage/tests/Makefile
+++ b/libsemanage/tests/Makefile
@@ -45,6 +45,7 @@ clean distclean:
 	rm -f test-install-file-ext
 	rm -f test-genhomedircon-null-user
 	rm -f test-genhomedircon-member-name
+	rm -f test-genhomedircon-context
 	rm -f test-pending-user
 
 test: all test-genhomedircon-parent test-ro-store-policydb test-read-lock-release test-install-stale-disabled test-ro-store-clear test-genhomedircon-user-home test-genhomedircon-default-root test-pending-user test-genhomedircon-minuid test-genhomedircon-conflict
@@ -74,6 +75,7 @@ test: all test-genhomedircon-parent test-ro-store-policydb test-read-lock-releas
 	./test-install-file-ext
 	./test-genhomedircon-null-user
 	./test-genhomedircon-member-name
+	./test-genhomedircon-context
 	./test-hll-filter
 
 test-config-empty: regression/test_config_empty.c ../src/libsemanage.a
@@ -173,6 +175,11 @@ MEMBER_NAME_WRAPS = semanage_seuser_list semanage_user_list semanage_fcontext_it
 test-genhomedircon-member-name: regression/test_genhomedircon_member_name.c ../src/genhomedircon.c ../src/libsemanage.a
 	$(CC) $(CPPFLAGS) $(CFLAGS) $(LDFLAGS) -o $@ $< ../src/libsemanage.a $(addprefix -Wl$(COMMA)--wrap=,$(MEMBER_NAME_WRAPS)) $(LDLIBS)
 
+test: test-genhomedircon-context
+CONTEXT_WRAPS = sepol_context_check sepol_policydb_mls_enabled
+test-genhomedircon-context: regression/test_genhomedircon_context.c ../src/genhomedircon.c ../src/libsemanage.a
+	$(CC) $(CPPFLAGS) $(CFLAGS) $(LDFLAGS) -o $@ $< ../src/libsemanage.a $(addprefix -Wl$(COMMA)--wrap=,$(CONTEXT_WRAPS)) $(LDLIBS)
+
 test: test-refresh-cil-checksum
 test-refresh-cil-checksum: regression/test_refresh_cil_checksum.c ../src/libsemanage.a
 	$(CC) $(CPPFLAGS) $(CFLAGS) $(LDFLAGS) -o $@ $^ $(LDLIBS)
diff --git a/libsemanage/tests/regression/test_genhomedircon_context.c b/libsemanage/tests/regression/test_genhomedircon_context.c
new file mode 100644
index 000000000000..3313c20de0a6
--- /dev/null
+++ b/libsemanage/tests/regression/test_genhomedircon_context.c
@@ -0,0 +1,110 @@
+/* SPDX-License-Identifier: CC0-1.0 */
+/* A home directory or user name may contain text that also appears in a
+ * template; it has to show up in the generated rule exactly as given. */
+#define _GNU_SOURCE
+#undef NDEBUG
+#include <assert.h>
+#include "../../src/genhomedircon.c"
+
+#define OLD_CONTEXT "system_u:object_r:user_home_t:s0"
+#define NEW_CONTEXT "secret_u:object_r:user_home_t:s1"
+#define ROLE_CONTEXT "system_u:object_r:ROLE_home_t:s0"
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
+int __wrap_sepol_policydb_mls_enabled(const sepol_policydb_t *p);
+int __wrap_sepol_policydb_mls_enabled(const sepol_policydb_t *p)
+{
+	(void)p;
+	return 1;
+}
+
+static const struct {
+	int (*writer)(genhomedircon_settings_t *s, FILE *out,
+		      semanage_list_t *tpl,
+		      const genhomedircon_user_entry_t *user);
+	const char *name, *home, *tpl, *expected;
+} cases[] = {
+	/* plain accounts, nothing special in home or name */
+	{ write_home_dir_context, "carol", "/home/carol",
+	  "HOME_DIR/.+\t" OLD_CONTEXT, "/home/carol/.+\t" NEW_CONTEXT },
+	{ write_home_dir_context, "carol", "/home/carol",
+	  "HOME_DIR/ROLE\t-d\t" ROLE_CONTEXT,
+	  "/home/carol/user\t-d\t" NEW_CONTEXT },
+	{ write_home_dir_context, "carol", "/home/carol",
+	  "HOME_DIR/tmp\t" CONTEXT_NONE, "/home/carol/tmp\t" CONTEXT_NONE },
+	{ write_username_context, "carol", "/home/carol",
+	  "/run/%{USERID}/%{USERNAME}\t" ROLE_CONTEXT,
+	  "/run/5001/carol\t" NEW_CONTEXT },
+	{ write_user_context, "carol", "/home/carol",
+	  "/tmp/USER\t" ROLE_CONTEXT, "/tmp/carol\t" NEW_CONTEXT },
+	/* home directory or user name holding the template's context */
+	{ write_home_dir_context, "eve", "/home/" OLD_CONTEXT,
+	  "HOME_DIR/.+\t" OLD_CONTEXT,
+	  "/home/" OLD_CONTEXT "/.+\t" NEW_CONTEXT },
+	{ write_home_dir_context, "eve", "/" OLD_CONTEXT "/" OLD_CONTEXT,
+	  "HOME_DIR\t-d\t" OLD_CONTEXT,
+	  "/" OLD_CONTEXT "/" OLD_CONTEXT "\t-d\t" NEW_CONTEXT },
+	{ write_home_dir_context, "eve", "/home/" OLD_CONTEXT,
+	  "HOME_DIR/.+\t" ROLE_CONTEXT,
+	  "/home/" OLD_CONTEXT "/.+\t" NEW_CONTEXT },
+	{ write_username_context, OLD_CONTEXT, "/home/eve",
+	  "/tmp/%{USERNAME}\t" OLD_CONTEXT,
+	  "/tmp/" OLD_CONTEXT "\t" NEW_CONTEXT },
+	{ write_user_context, OLD_CONTEXT, "/home/eve",
+	  "/tmp/USER\t" OLD_CONTEXT, "/tmp/" OLD_CONTEXT "\t" NEW_CONTEXT },
+};
+
+int main(void)
+{
+	semanage_handle_t sh = { .sepolh = sepol_handle_create() };
+	genhomedircon_settings_t s = { .h_semanage = &sh };
+	unsigned i, failures = 0;
+
+	assert(sh.sepolh);
+	for (i = 0; i < sizeof(cases) / sizeof(cases[0]); i++) {
+		genhomedircon_user_entry_t *user = NULL;
+		semanage_list_t *tpl = NULL;
+		char *text = NULL;
+		const char *line;
+		size_t size = 0;
+		FILE *out = open_memstream(&text, &size);
+
+		assert(out);
+		assert(semanage_list_push(&tpl, cases[i].tpl) == 0);
+		assert(push_user_entry(&user, true, cases[i].name, "5001",
+				       "9000", "secret_u", "user",
+				       cases[i].home, "s1", "%corp",
+				       NULL) == STATUS_SUCCESS);
+		assert(cases[i].writer(&s, out, tpl, user) == STATUS_SUCCESS);
+		assert(fclose(out) == 0);
+
+		/* only the last line is the rule, a comment can come first */
+		semanage_rtrim(text, '\n');
+		line = strrchr(text, '\n');
+		line = line ? line + 1 : text;
+		if (strcmp(line, cases[i].expected) != 0) {
+			fprintf(stderr, "case %u: expected %s, got %s\n", i,
+				cases[i].expected, line);
+			failures++;
+		}
+
+		free(text);
+		pop_user_entry(&user);
+		semanage_list_destroy(&tpl);
+	}
+	sepol_handle_destroy(sh.sepolh);
+	if (failures)
+		return 1;
+	printf("genhomedircon context replacement: %u cases passed\n", i);
+	return 0;
+}
-- 
2.56.1

