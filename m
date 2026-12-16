Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.219.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797435113;
	b=oTvfVz2HiwWEzFko40e3xwxK0KipqIoQ+khZvr1g/YcyaivrHkMx9b4zISAiZFCMGRkg
	 AGmAkXdbwQAUDlvzZ/TS4ITB+eaP14usd0ivSjidc+ryYjpAKv4oArEW1m0QwMDnRo/zl
	 J0xJReAjy0hDNrk+/2jTr0ZMeR1U5kVVc3RXoe2pDswhAnsQWLEbQ3Bh+9/Ma6x0XQrQB
	 BypjrL9mZUruEeKEnnzfAQ8ssyTvHPR1DhqyX69lqis5Ji54taf4lcfLfT3Z1IvJa4a6a
	 uHeZApwWBJ2PdNdqYOBUtjHxa8aaGi2hosOjbxgPRdCs4nrQQtvUMUYATMEhWFmtspg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797435113;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=M7+X3JjVv6b/VkWyQKhPRcbKRg7Pe3GS2K1M9rJEIY4=;
	b=lzOK7YAg++hI3NMcdY/XayrHJGC8hWZtUdxaii9DOdbjQEPGwpqTYLmmlP6t1ZrSiecK
	 FTtB1n2KSmt4UnXI9Ot6WGLJdLX2Bzw1PChSuju93UUW2VMYwUJ8bBHHZRaCAphA0tVFb
	 JgwFcHqoFrwIYLVI8h/fWdjth01p435sUoq8+Os7bkqoKr60a/dNpwkN/CYvb/mdP5EQN
	 9PeSFQXjgNa+4qKf3zYtsXOmawialvy25k1OSTDBFNbXFSQbWF09yYRvx5kNKVzM/fOTl
	 dDgVyyZ4g8EKUj0sXgPOXQgyH07FaAi/6lkEzk2PQtIBvIsuxGV+9oEj/jnpFd/giCw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=TVrgVePD;
	arc=none smtp.remote-ip=209.85.219.50
Received: from mail-qv1-f50.google.com (mail-qv1-f50.google.com [209.85.219.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 894A1606A326
	for <selinux@vger.kernel.org>; Wed, 16 Dec 2026 15:31:52 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 894A1606A326
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=TVrgVePD
Received: by mail-qv1-f50.google.com with SMTP id 6a1803df08f44-92446832f5cso1746166d6.3
        for <selinux@vger.kernel.org>; Wed, 16 Dec 2026 07:31:52 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797435111; x=1798039911; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=M7+X3JjVv6b/VkWyQKhPRcbKRg7Pe3GS2K1M9rJEIY4=;
        b=TVrgVePDXXZBGO3tCte+krBYcdFPws28+E9kg6Tukv9RrvMI/XEW10p4zCJjQTlIhY
         ms/qef9hCGtEGOHSG0KI+wlbGx1/v+x++HMdgJIx0+T6+0VjKr9O7rBbo/RHVqJ3+0vD
         Yzh8fZVCxyj0TCO6VjBIUsAffG/G1lnoTPp4Kf8szW9xfyaiJJbox+slkxAtH/jb+DHu
         uJzte2TxffygITqnESTSNjFuP8kBvrM+JvT+DoxFuLZrY+VR2OHsaEjAEF8lHBq7SOpU
         USq+ktCFnFG+Ul1OqfblodSRncRchfW6qxNrzmFAuhB7b386sgAjSpxBWRu3gs6cpK01
         8Ofg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797435111; x=1798039911;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=M7+X3JjVv6b/VkWyQKhPRcbKRg7Pe3GS2K1M9rJEIY4=;
        b=NA0zNLrLLFxfXouuskuV2+XcGOZB9w51yyJnyoZNj3bFiEWE0bJqkb6jjwLzBiMW6d
         bvnSC4LPoQgPfkITZLmioxfZ3SNPKEFtsNVSvf8UWHXKS8OewutyMYPJpd/qyI4O1j2t
         rD/aTiA2byEAhbolUuEaj4B7cvLivq5HDUMREHXErkNWg/G5F/VOWMKfSOLkz7mdvSLT
         7w8M3qCzDgrI0vIuQ9VBb6czkbdMVjQtUHfVA4R9dw+yA5KMMFzuW5FUUW47d5mqUoUj
         oRaF9UBtpMpsaBzdhNYtdJT9+5Nn/3gmc4ZbQP+q/zZxcGAliS5XhMQcNYk2Wseem/35
         AlVQ==
X-Gm-Message-State: AB4q+uGHht38o5VJtOG9jMZ5mPpWd1otO2Y8i9wTcqpQmz1jcv4UXQRs
	89Zmoox30DSh7Lm9ejnRaK6e9qhHGQFBwLffGc3yt2ChyNeeJyDMTVtEdmNF+URb
X-Gm-Gg: AZFdTZeWanONb9/zL3shO70v2a4ychat0tSS34GopytXa6CPDqT5rCcdbhT3EE5sx3L
	T/IMrsIhCIVjl6ZN0DBD42b35RdPIKf3Av8zHdnRbBEJiUS/xeRHFFGEXP4pC9XRE+st2qlWHVO
	eSML7UhoBivHrURF+RO/WiNg5y1ACSIXEeZ+a2qBZn5ieaU6V9jUNG3o3cK4qrBVmHfWdcE29wy
	W8XkW1yirFNO/Q19OaWernxvYDFCYKMUXXWuDuSn+RmWnvGFoR6/NyD0kqGL3Ti9zS2HRdr0ibA
	b0QAO5wTMzu0E5DPnOeJoYrNOm3BG2Z7996/4UP1WPni3V5GE+LCoFMSi6cDfOuFAzhBHYLkd0T
	+qyLd+ZneQ/lEU0POhRetGw/7o3fHGyQXgRBzMC/VW/stbj2fBzzYc5kWQp2hpS+T7kMPw/jdDv
	Fz7BM6Kv15NJ9DPnOxyG7FRRFjUbsWQvM/BH9ha49FBPgkgj2RzmIPdpOPRCpEe5bXxhNIpGEfv
	Po/7q+L3lJ7ENeH53dX1/GvdR3umUGudE3u4GCKrP6soDSV6v+yppFSTJAnmHNPTf8FeyoOBW5g
	vL8/X5j1Pj1E9SAv+O2fI+SuQsOoDmxcnuYLuGNWluQeggs7VJ1S/f/gMzY1axWRbL/xqptL21p
	H0mFHrcbPNb8GDNBQS/B8FDiTGmhOGDPHymZJMTDK1nYpW7F/tnQ9TodHxuKbpBkJ1V/jA6Rc/d
	uDgW64IMTNvZhi4vWecsAclqpG+7/SI6XYIj4tbDwdDqng9YaxRyw58nWNJFESABK1i92/
X-Received: by 2002:a05:6214:8620:b0:921:7815:2632 with SMTP id 6a1803df08f44-92436844532mr47311076d6.57.1797435111345;
        Wed, 16 Dec 2026 07:31:51 -0800 (PST)
Received: from fedora (ec2-52-70-167-183.compute-1.amazonaws.com. [52.70.167.183])
        by smtp.gmail.com with ESMTPSA id 6a1803df08f44-924355bda88sm20859286d6.5.2026.12.16.07.31.50
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 07:31:51 -0800 (PST)
From: Stephen Smalley <stephen.smalley.work@gmail.com>
To: selinux@vger.kernel.org
Cc: plautrba@redhat.com,
	omosnacek@gmail.com,
	jason@perfinion.com,
	jwcart2@gmail.com,
	cathy.hu@suse.com,
	Stephen Smalley <stephen.smalley.work@gmail.com>,
	Dennis Lamm <dennis.lamm@pm.me>
Subject: [PATCH v2 2/4] libsemanage: use the users being committed, not a stale cache
Date: Wed, 16 Dec 2026 10:31:19 -0500
Message-ID: <20261216153121.905664-2-stephen.smalley.work@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261216153121.905664-1-stephen.smalley.work@gmail.com>
References: <20261216153121.905664-1-stephen.smalley.work@gmail.com>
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

semanage_direct_commit() merges the local users into the two policy
databases that hold the parts of a user record. It then validates the
local login mappings and runs genhomedircon, which both read the users
through the join of those two databases. The join has a cache of its own,
which the commit never drops. If anything queried a policy user earlier in
the transaction, both use the users from before the transaction.

semanage checks whether a user exists before adding it, so a transaction
that adds a user and a login mapping to it fails:

  libsemanage.validate_handler: selinux user probe_u does not exist
  libsemanage.validate_handler: seuser mapping [probe -> (probe_u, s0)] is invalid

The range of a user modified in the same transaction is stale in the same
way, so a mapping can be refused although the new range allows it, or
accepted although it does not.

genhomedircon likewise uses the old prefix and level of a modified user.
After

  # semanage user -m -P two probe_u

file_contexts.homedirs still has the entries for the old prefix, until
another commit generates it again.

Drop the cached join after merging the local changes.

semanage import also fails earlier, in seobject.py; that is fixed
separately.

Fixes: 13cd4c896068 ("initial import from svn trunk revision 2950")
Reported-by: Dennis Lamm <dennis.lamm@pm.me>
Link: https://lore.kernel.org/selinux/VYtPgNi_zp1Ew0SbsK-8B1xOYPFSgbAwgJM3poy-hLJiacj6bGbIMgva8HkCQ-LzL8YVqcYZ2CUqTfTTUeOOUIixBoayxXp4p2-EXjpFM1w=@pm.me/
Signed-off-by: Stephen Smalley <stephen.smalley.work@gmail.com>
---
 libsemanage/src/direct_api.c                  |   6 +
 libsemanage/tests/.gitignore                  |   1 +
 libsemanage/tests/Makefile                    |   7 +-
 .../tests/regression/test_pending_user.c      | 285 ++++++++++++++++++
 4 files changed, 298 insertions(+), 1 deletion(-)
 create mode 100644 libsemanage/tests/regression/test_pending_user.c

diff --git a/libsemanage/src/direct_api.c b/libsemanage/src/direct_api.c
index 18ff7d0afa9c..1c10ff1d7952 100644
--- a/libsemanage/src/direct_api.c
+++ b/libsemanage/src/direct_api.c
@@ -1379,6 +1379,7 @@ static int semanage_direct_commit(semanage_handle_t *sh)
 		ibendports_modified;
 	dbase_config_t *users = semanage_user_dbase_local(sh);
 	dbase_config_t *users_base = semanage_user_base_dbase_local(sh);
+	dbase_config_t *pusers = semanage_user_dbase_policy(sh);
 	dbase_config_t *pusers_base = semanage_user_base_dbase_policy(sh);
 	dbase_config_t *pusers_extra = semanage_user_extra_dbase_policy(sh);
 	dbase_config_t *ports = semanage_port_dbase_local(sh);
@@ -1735,6 +1736,11 @@ static int semanage_direct_commit(semanage_handle_t *sh)
 	if (retval < 0)
 		goto cleanup;
 
+	/* The join of the policy users may have been cached earlier in this
+	 * transaction. Drop it, so that the validation of the local seusers
+	 * and genhomedircon see the users just merged into its parts. */
+	pusers->dtable->drop_cache(pusers->dbase);
+
 	if (do_write_kernel) {
 		/* Write new kernel policy. */
 		retval =
diff --git a/libsemanage/tests/.gitignore b/libsemanage/tests/.gitignore
index 18c12ad053d2..b5c446e3b008 100644
--- a/libsemanage/tests/.gitignore
+++ b/libsemanage/tests/.gitignore
@@ -4,3 +4,4 @@ test-genhomedircon-parent
 /test-config-empty
 test-ro-store-policydb
 /test-ro-store-self
+/test-pending-user
diff --git a/libsemanage/tests/Makefile b/libsemanage/tests/Makefile
index 12842ecbaf80..30a8efd27097 100644
--- a/libsemanage/tests/Makefile
+++ b/libsemanage/tests/Makefile
@@ -24,13 +24,15 @@ clean distclean:
 	rm -rf $(OBJECTS) $(POLICIES) $(EXECUTABLE) test-config-empty
 	rm -f test-genhomedircon-parent test-ro-store-policydb
 	rm -f test-ro-store-self
+	rm -f test-pending-user
 
-test: all test-genhomedircon-parent test-ro-store-policydb
+test: all test-genhomedircon-parent test-ro-store-policydb test-pending-user
 	./$(EXECUTABLE)
 	./test-config-empty
 	./test-genhomedircon-parent
 	./test-ro-store-policydb
 	./test-ro-store-self
+	./test-pending-user
 
 test-config-empty: regression/test_config_empty.c ../src/libsemanage.a
 	$(CC) $(CFLAGS) $(LDFLAGS) -o $@ $^ -Wl,--wrap=strdup $(LDLIBS)
@@ -38,6 +40,9 @@ test-config-empty: regression/test_config_empty.c ../src/libsemanage.a
 test-ro-store-self: regression/test_ro_store_self.c ../src/libsemanage.a
 	$(CC) $(CFLAGS) $(LDFLAGS) -o $@ $^ $(LDLIBS)
 
+test-pending-user: regression/test_pending_user.c ../src/libsemanage.a
+	$(CC) $(CFLAGS) $(LDFLAGS) -o $@ $^ $(LDLIBS)
+
 PARENT_WRAPS = semanage_findval sepol_context_check getpwent setpwent endpwent fopen stat semanage_fcontext_iterate asprintf
 COMMA := ,
 test-genhomedircon-parent: regression/test_genhomedircon_parent.c ../src/genhomedircon.c ../src/path_subs.c ../src/libsemanage.a
diff --git a/libsemanage/tests/regression/test_pending_user.c b/libsemanage/tests/regression/test_pending_user.c
new file mode 100644
index 000000000000..b2ea1f85cf22
--- /dev/null
+++ b/libsemanage/tests/regression/test_pending_user.c
@@ -0,0 +1,285 @@
+/* SPDX-License-Identifier: CC0-1.0 */
+/* Add or modify an SELinux user and use it in the same transaction. */
+#define _GNU_SOURCE
+#undef NDEBUG
+#include <assert.h>
+#include <ftw.h>
+#include <limits.h>
+#include <stdbool.h>
+#include <stdio.h>
+#include <stdlib.h>
+#include <string.h>
+#include <sys/stat.h>
+#include <semanage/semanage.h>
+
+static char root[] = "/tmp/semanage-pending-user-XXXXXX";
+
+static const char base[] =
+	"(typeattribute cil_gen_require)\n"
+	"(roleattribute cil_gen_require)\n"
+	"(handleunknown allow)\n"
+	"(mls true)\n"
+	"(sid security)\n"
+	"(sidorder (security))\n"
+	"(sensitivity s0)\n"
+	"(sensitivityorder (s0))\n"
+	"(category c0)\n"
+	"(categoryorder (c0))\n"
+	"(sensitivitycategory s0 (c0))\n"
+	"(type test_t)\n"
+	"(role object_r)\n"
+	"(role test_r)\n"
+	"(roletype object_r test_t)\n"
+	"(roletype test_r test_t)\n"
+	"(user system_u)\n"
+	"(userrole system_u object_r)\n"
+	"(userrole system_u test_r)\n"
+	"(userlevel system_u (s0))\n"
+	"(userrange system_u ((s0) (s0)))\n"
+	"(sidcontext security (system_u object_r test_t ((s0) (s0))))\n"
+	"(class test_class (test_perm))\n"
+	"(classorder (test_class))\n"
+	"(allow test_t self (test_class (test_perm)))\n"
+	"(filecon \"HOME_DIR/ROLE\" any (system_u object_r test_t ((s0) (s0))))\n"
+	"(filecon \"/run/%{USERNAME}\" any"
+	" (system_u object_r test_t ((s0) (s0))))\n";
+
+static void make_dir(const char *dir)
+{
+	char path[PATH_MAX];
+
+	snprintf(path, sizeof(path), "%s%s", root, dir);
+	assert(mkdir(path, 0700) == 0);
+}
+
+static void write_file(const char *file, const char *text)
+{
+	char path[PATH_MAX];
+	FILE *fp;
+
+	snprintf(path, sizeof(path), "%s%s", root, file);
+	fp = fopen(path, "w");
+	assert(fp);
+	assert(fputs(text, fp) >= 0);
+	assert(fclose(fp) == 0);
+}
+
+static int remove_entry(const char *path,
+			__attribute__((unused)) const struct stat *sb,
+			__attribute__((unused)) int type,
+			__attribute__((unused)) struct FTW *ftw)
+{
+	return remove(path);
+}
+
+static semanage_handle_t *begin(void)
+{
+	semanage_handle_t *sh = semanage_handle_create();
+
+	assert(sh);
+	semanage_set_store_root(sh, "");
+	semanage_select_store(sh, "store", SEMANAGE_CON_DIRECT);
+	semanage_set_reload(sh, 0);
+	semanage_set_check_contexts(sh, 0);
+	assert(semanage_connect(sh) >= 0);
+	assert(semanage_begin_transaction(sh) >= 0);
+	return sh;
+}
+
+static void end(semanage_handle_t *sh)
+{
+	assert(semanage_disconnect(sh) >= 0);
+	semanage_handle_destroy(sh);
+}
+
+/* Add or replace a user, checking first whether it exists, as semanage does. */
+static void set_user(semanage_handle_t *sh, const char *name, const char *range,
+		     int expect_exists)
+{
+	semanage_user_key_t *key;
+	semanage_user_t *user;
+	int exists = -1;
+
+	assert(semanage_user_key_create(sh, name, &key) >= 0);
+	assert(semanage_user_exists(sh, key, &exists) >= 0);
+	assert(exists == expect_exists);
+	assert(semanage_user_create(sh, &user) >= 0);
+	assert(semanage_user_set_name(sh, user, name) >= 0);
+	assert(semanage_user_set_prefix(sh, user, "user") >= 0);
+	assert(semanage_user_set_mlslevel(sh, user, "s0") >= 0);
+	assert(semanage_user_set_mlsrange(sh, user, range) >= 0);
+	assert(semanage_user_add_role(sh, user, "test_r") >= 0);
+	assert(semanage_user_modify_local(sh, key, user) >= 0);
+	semanage_user_free(user);
+	semanage_user_key_free(key);
+}
+
+static int set_login(semanage_handle_t *sh, const char *name, const char *user,
+		     const char *range)
+{
+	semanage_seuser_key_t *key;
+	semanage_seuser_t *seuser;
+	int rc;
+
+	assert(semanage_seuser_key_create(sh, name, &key) >= 0);
+	assert(semanage_seuser_create(sh, &seuser) >= 0);
+	assert(semanage_seuser_set_name(sh, seuser, name) >= 0);
+	assert(semanage_seuser_set_sename(sh, seuser, user) >= 0);
+	if (range)
+		assert(semanage_seuser_set_mlsrange(sh, seuser, range) >= 0);
+	rc = semanage_seuser_modify_local(sh, key, seuser);
+	semanage_seuser_free(seuser);
+	semanage_seuser_key_free(key);
+	return rc;
+}
+
+/* Check a login mapping with a new handle. */
+static void check_login(const char *name, const char *user, const char *range)
+{
+	semanage_handle_t *sh = begin();
+	semanage_seuser_key_t *key;
+	semanage_seuser_t *seuser;
+	int exists = -1;
+
+	assert(semanage_seuser_key_create(sh, name, &key) >= 0);
+	assert(semanage_seuser_exists(sh, key, &exists) >= 0);
+	assert(exists == (user != NULL));
+	if (user) {
+		assert(semanage_seuser_query(sh, key, &seuser) >= 0);
+		assert(!strcmp(semanage_seuser_get_sename(seuser), user));
+		assert(!strcmp(semanage_seuser_get_mlsrange(seuser), range));
+		semanage_seuser_free(seuser);
+	}
+	semanage_seuser_key_free(key);
+	end(sh);
+}
+
+static void test_commit(void)
+{
+	semanage_handle_t *sh;
+
+	/* The user first */
+	sh = begin();
+	set_user(sh, "first_u", "s0", 0);
+	assert(set_login(sh, "first", "first_u", "s0") >= 0);
+	assert(semanage_commit(sh) >= 0);
+	end(sh);
+	check_login("first", "first_u", "s0");
+
+	/* The login mapping first, as in the output of semanage export */
+	sh = begin();
+	assert(set_login(sh, "second", "second_u", "s0") >= 0);
+	set_user(sh, "second_u", "s0", 0);
+	assert(semanage_commit(sh) >= 0);
+	end(sh);
+	check_login("second", "second_u", "s0");
+
+	/* A range that only the modified user allows */
+	sh = begin();
+	set_user(sh, "first_u", "s0-s0:c0", 1);
+	assert(set_login(sh, "third", "first_u", "s0-s0:c0") >= 0);
+	assert(semanage_commit(sh) >= 0);
+	end(sh);
+	check_login("third", "first_u", "s0-s0:c0");
+
+	/* A range that the modified user no longer allows */
+	sh = begin();
+	set_user(sh, "first_u", "s0", 1);
+	assert(semanage_commit(sh) < 0);
+	end(sh);
+
+	/* A user that is never defined */
+	sh = begin();
+	assert(set_login(sh, "fourth", "missing_u", "s0") >= 0);
+	assert(semanage_commit(sh) < 0);
+	end(sh);
+	check_login("fourth", NULL, NULL);
+}
+
+/* Does a path with this last component have a home directory context? */
+static bool has_homedir_context(const char *last)
+{
+	char path[PATH_MAX], line[1024], want[64];
+	bool found = false;
+	FILE *fp;
+
+	snprintf(path, sizeof(path),
+		 "%s/etc/selinux/store/contexts/files/file_contexts.homedirs",
+		 root);
+	snprintf(want, sizeof(want), "/%s\t", last);
+	fp = fopen(path, "r");
+	assert(fp);
+	while (fgets(line, sizeof(line), fp)) {
+		if (strstr(line, want))
+			found = true;
+	}
+	assert(fclose(fp) == 0);
+	return found;
+}
+
+/* genhomedircon uses the new prefix of a modified user. */
+static void test_homedir_contexts(void)
+{
+	static const char *const prefixes[] = { "one", "two" };
+	semanage_handle_t *sh;
+	semanage_user_key_t *key;
+	semanage_user_t *user;
+
+	/* genhomedircon skips logins that have no account, so use root */
+	sh = begin();
+	set_user(sh, "home_u", "s0", 0);
+	assert(semanage_commit(sh) >= 0);
+	end(sh);
+	sh = begin();
+	assert(set_login(sh, "root", "home_u", "s0") >= 0);
+	assert(semanage_commit(sh) >= 0);
+	end(sh);
+
+	for (int i = 0; i < 2; i++) {
+		sh = begin();
+		assert(semanage_user_key_create(sh, "home_u", &key) >= 0);
+		assert(semanage_user_query(sh, key, &user) >= 0);
+		assert(semanage_user_set_prefix(sh, user, prefixes[i]) >= 0);
+		assert(semanage_user_modify_local(sh, key, user) >= 0);
+		semanage_user_free(user);
+		semanage_user_key_free(key);
+		assert(semanage_commit(sh) >= 0);
+		end(sh);
+		assert(has_homedir_context(prefixes[i]));
+		assert(!has_homedir_context(prefixes[!i]));
+	}
+}
+
+int main(void)
+{
+	semanage_handle_t *sh;
+
+	assert(mkdtemp(root));
+	make_dir("/etc");
+	make_dir("/etc/selinux");
+	write_file("/etc/selinux/semanage.conf", "usepasswd = false\n"
+						 "[sefcontext_compile]\n"
+						 "path = /bin/true\n"
+						 "args = $@\n"
+						 "[end]\n");
+	make_dir("/store");
+	make_dir("/store/active");
+	make_dir("/store/active/modules");
+	make_dir("/store/active/modules/100");
+	make_dir("/store/active/modules/100/base");
+	write_file("/store/active/modules/100/base/cil", base);
+	write_file("/store/active/modules/100/base/lang_ext", "cil");
+	assert(semanage_set_root(root) == 0);
+
+	sh = begin();
+	semanage_set_rebuild(sh, 1);
+	assert(semanage_commit(sh) >= 0);
+	end(sh);
+
+	test_commit();
+	test_homedir_contexts();
+
+	assert(nftw(root, remove_entry, 16, FTW_DEPTH | FTW_PHYS) == 0);
+	printf("Pending users: passed.\n");
+	return 0;
+}
-- 
2.56.1

