Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.160.175
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797531718;
	b=p22Bop9klbbSGhoBINUqxyDzRd5IVN2uDpCAj1rK4rH/I6FsCt2Li6t5HotfN/PeCTHi
	 GGBI6irjQEA6lzP55bDONBtOwNRhXURraVStk646vNb7qEIYo6siUYb6UK13Gvebn50NZ
	 8xM+Z8M+/2j0Ib887WrqD8hMu1UPSFt0UTmuOTerQ90RhiYs0A6Vu2S8mrc6/LPAV4Fgt
	 TqW0SBmTlD//xBiBppO4WB8fwHpt+SKF6jPSgTU9GQqckeykXBhVuXxcj1FVg01x9q8p9
	 xz079Wye4on6nF/jo/TM4wtBt8wACGB4P8s230sOVOnTZiUx89oYvPYuQYxwlw280IQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797531718;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=GjmGQvgy3bJY2CCyvyqwMa/EfoZFBTsgkSt8M/W4r5k=;
	b=5tE6J+xKxEqD4imAgHlItKT4pB7F+Smr0mDfBHOoJXuIVmoQN+MjuHN84d54o9ugeSIQ
	 gSZ7efodGdyBG5QYXsawZ/DyXofAsXK2typAP3/fp5VYwIPHjhIYV55qS8Gl6iTnt/0j5
	 n6jN/F6r6vhzYQQM2AjZwGrn15OF+Go0VsmpigYcXVlHPGNKcQN4NuuS+PIcTZ9rcNeyu
	 QE/fBPIm9/n7zReVziqC1JX5Osy7U2nxLnVJia1+Af3qKQn7SjL71xTVH3qKyB9N+WEJM
	 yO8GKCthdOPimyR8n1fAJaYjc+ORVWykj6BDvf8efYwKvRgkC4mGN1HC0/9l29VrNtg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Qa+kxCuH;
	arc=none smtp.remote-ip=209.85.160.175
Received: from mail-qt1-f175.google.com (mail-qt1-f175.google.com [209.85.160.175])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1CE8E606A687
	for <selinux@vger.kernel.org>; Thu, 17 Dec 2026 18:21:56 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1CE8E606A687
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Qa+kxCuH
Received: by mail-qt1-f175.google.com with SMTP id d75a77b69052e-55fc7e8596fso12563251cf.0
        for <selinux@vger.kernel.org>; Thu, 17 Dec 2026 10:21:56 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797531716; x=1798136516; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=GjmGQvgy3bJY2CCyvyqwMa/EfoZFBTsgkSt8M/W4r5k=;
        b=Qa+kxCuHXcgHfEYcn4KsY9ePyVrv5Vk50FnbkYQoiEXEQUrf15thHq45FuOP7F0BGQ
         ywptZiuE58H50vdgeaCjhGQThjdVLUWaTq1zsfZWULFzfqIwoUctqvU5gKGSiBjpT5wt
         382E2OIyAfVNX5opeItBZjL2YKSlSUcTgrh6lu6SrZA2ILQ3wfXqX/0W0ybsrA8t6LOD
         oxf6dvZdoetOHMvrpsLIqCpiIeQ57l/THwRXjr63ZsDnxKNGuZmPmfj2sBZnuNz0rudf
         1mnAeRHDMPfCnWw6X7Yk9fulM7FcMhS2pWMzgRxL5M7S0hGmTIEUezQqgBxAVNfUPqiX
         sBGQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797531716; x=1798136516;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=GjmGQvgy3bJY2CCyvyqwMa/EfoZFBTsgkSt8M/W4r5k=;
        b=Tgn6tb1wnDd2ImrEywsQiPJVp+eViQmyBfHe8j1OVn6br4B/bIzVFimxSzOuAy48jK
         +ASgj56CliwIte6uFWCpynA5bSUAyWRglIvXOERUa/oW/KzGUTZscdiyE3CVCYH2re/Q
         8DuYTb8d3S6RwcoRhs198US/181hnobFJA3xOuP4s0GoBwW8nFHQhKQVvJmvAU+NOJze
         7QhTSW2wbhjNjVSQfE388A/GUM7EbG3miZXClcLWL2TExYBz4GU+GMbBJ3G5v/DAZOgZ
         Xy0aSJTH8833AqMq8jVlzTcIeY1f42eLzReSggivXElRWsryEQnCs9y3AwFLsAvoVnAj
         ax+A==
X-Gm-Message-State: AB4q+uFedGK6n6YbjALalN/PigQpqm+XV+9XepAMKy9KT6nUr5uZlH6I
	0788jIyslMWuvpRORE5tdxgL0VVCuTamkgqeYNpYbqHQmGR9GlJ5QsZBuqbm/P6N
X-Gm-Gg: AZFdTZcEHivWqDBC/dTnfMp+0bZVG9RYx+1L60ngwK5O9w6rsEu8OlheOApR7em0vVa
	3lkTss5fL5E2gg0UxZulD//W0LphgxCAkVsNHzy//HyXrsHsYp9pMLEkLp9Zp7R4OJCKJLkXAsU
	7ItqnOQYfnRmsq8JKD32aq10M6L0upSjLebKSPWl2NQO5B9GOR+SDgCVRY01FsP2nhKbWAwHpxy
	yFeea/HbAeaqGKfetth5P8OzPWyTmCwTHqxKgDWpyIvBVKY/m6uJQLzV1NkpNtpaoy7iWROWprq
	+uYH2lQvZT0ewCI1y6zS3oYWy/PQDCNSU5KkjSD4DvEp728TqZTZj2kkdA8Gk0uIO5lqxyvYkj6
	WB/Ry0ZcOIjmAqq1cKcvGyYQvsYFl9u9GeqgnzlYAXPYLMt+I7XG4umaldVK3pD1YlfLd2OcnhS
	Y+uorUUFbeI6ax/J6r8XbhzyNl9dPDVPebC+jMs+WnjOp2W2xwlspHnJpdPVtpJn8/CpQLeDc6N
	jgmNvcMwCHxw2DQxCVpdFfjE22QyxhYJGCJRJszDOOnFGjQg5IioRYM8c2jat4g4nm105g8otoU
	ABfKYyvnwuI3yzshXHHDxhT36bw24t2HpKIFiJQCkVmE9uiYUp7yqlBt258G8Os6wJKmumtaXy3
	RoBEqgjIYorX1avMuOHkKVAePMnFAEEz8DK7XrvaUhp3yz3a2QPfj1LADUf9bHwbu+t8PGosBfv
	Y+ELlygz+h6jJ7wGGQQBbdb2RwBLtLGyAfw7QRj8qGFiXgBr11THBxajYSi8tufLjSID+U
X-Received: by 2002:a05:622a:44b:b0:55b:d100:efcf with SMTP id d75a77b69052e-560508e2451mr48585811cf.9.1797531715995;
        Thu, 17 Dec 2026 10:21:55 -0800 (PST)
Received: from fedora (ec2-52-70-167-183.compute-1.amazonaws.com. [52.70.167.183])
        by smtp.gmail.com with ESMTPSA id 6a1803df08f44-924357d172asm50219766d6.7.2026.12.17.10.21.55
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 10:21:55 -0800 (PST)
From: Stephen Smalley <stephen.smalley.work@gmail.com>
To: selinux@vger.kernel.org
Cc: plautrba@redhat.com,
	omosnacek@gmail.com,
	jason@perfinion.com,
	jwcart2@gmail.com,
	cathy.hu@suse.com,
	Stephen Smalley <stephen.smalley.work@gmail.com>,
	Dennis Lamm <dennis.lamm@pm.me>
Subject: [PATCH v4 2/6] libsemanage: use the users being committed, not a stale cache
Date: Thu, 17 Dec 2026 13:21:32 -0500
Message-ID: <20261217182136.1937105-2-stephen.smalley.work@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261217182136.1937105-1-stephen.smalley.work@gmail.com>
References: <20261217182136.1937105-1-stephen.smalley.work@gmail.com>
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

Drop the cached join after merging the local changes. Drop it again at the
end, together with the database of the prefixes that the users were merged
into: if the commit fails, the next transaction on the same handle would
find the users of the failed one.

semanage import also fails earlier, in seobject.py; that is fixed
separately.

Reference: ANT-2026-89P1EHGI
Fixes: 13cd4c896068 ("initial import from svn trunk revision 2950")
Reported-by: Dennis Lamm <dennis.lamm@pm.me>
Link: https://lore.kernel.org/selinux/VYtPgNi_zp1Ew0SbsK-8B1xOYPFSgbAwgJM3poy-hLJiacj6bGbIMgva8HkCQ-LzL8YVqcYZ2CUqTfTTUeOOUIixBoayxXp4p2-EXjpFM1w=@pm.me/
Signed-off-by: Stephen Smalley <stephen.smalley.work@gmail.com>
---
 libsemanage/src/direct_api.c                  |  12 +
 libsemanage/tests/.gitignore                  |   1 +
 libsemanage/tests/Makefile                    |   7 +-
 .../tests/regression/test_pending_user.c      | 306 ++++++++++++++++++
 4 files changed, 325 insertions(+), 1 deletion(-)
 create mode 100644 libsemanage/tests/regression/test_pending_user.c

diff --git a/libsemanage/src/direct_api.c b/libsemanage/src/direct_api.c
index d0519a7bc76d..9d908e3c16bb 100644
--- a/libsemanage/src/direct_api.c
+++ b/libsemanage/src/direct_api.c
@@ -1399,6 +1399,7 @@ static int semanage_direct_commit(semanage_handle_t *sh)
 		ibendports_modified;
 	dbase_config_t *users = semanage_user_dbase_local(sh);
 	dbase_config_t *users_base = semanage_user_base_dbase_local(sh);
+	dbase_config_t *pusers = semanage_user_dbase_policy(sh);
 	dbase_config_t *pusers_base = semanage_user_base_dbase_policy(sh);
 	dbase_config_t *pusers_extra = semanage_user_extra_dbase_policy(sh);
 	dbase_config_t *ports = semanage_port_dbase_local(sh);
@@ -1755,6 +1756,11 @@ static int semanage_direct_commit(semanage_handle_t *sh)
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
@@ -1915,6 +1921,12 @@ cleanup:
 	dbase_policydb_detach((dbase_policydb_t *)pnodes->dbase);
 	dbase_policydb_detach((dbase_policydb_t *)pbools->dbase);
 
+	/* The local users have been merged into the second part of the join, and
+	 * the join has been cached again from that and the policydb. If the
+	 * commit has failed, do not leave this to the next transaction. */
+	pusers_extra->dtable->drop_cache(pusers_extra->dbase);
+	pusers->dtable->drop_cache(pusers->dbase);
+
 	free(mod_filenames);
 	sepol_policydb_free(out);
 	cil_db_destroy(&cildb);
diff --git a/libsemanage/tests/.gitignore b/libsemanage/tests/.gitignore
index 0a94ac45d294..510d1240f29c 100644
--- a/libsemanage/tests/.gitignore
+++ b/libsemanage/tests/.gitignore
@@ -10,3 +10,4 @@ test-read-lock-release
 /test-stale-linked
 test-genhomedircon-user-home
 test-genhomedircon-default-root
+/test-pending-user
diff --git a/libsemanage/tests/Makefile b/libsemanage/tests/Makefile
index d4bcc2a9d833..5c2d2e67f7f4 100644
--- a/libsemanage/tests/Makefile
+++ b/libsemanage/tests/Makefile
@@ -30,8 +30,9 @@ clean distclean:
 	rm -f test-stale-linked
 	rm -f test-genhomedircon-user-home
 	rm -f test-genhomedircon-default-root
+	rm -f test-pending-user
 
-test: all test-genhomedircon-parent test-ro-store-policydb test-read-lock-release test-install-stale-disabled test-ro-store-clear test-genhomedircon-user-home test-genhomedircon-default-root
+test: all test-genhomedircon-parent test-ro-store-policydb test-read-lock-release test-install-stale-disabled test-ro-store-clear test-genhomedircon-user-home test-genhomedircon-default-root test-pending-user
 	./$(EXECUTABLE)
 	./test-config-empty
 	./test-genhomedircon-parent
@@ -43,6 +44,7 @@ test: all test-genhomedircon-parent test-ro-store-policydb test-read-lock-releas
 	./test-stale-linked
 	./test-genhomedircon-user-home
 	./test-genhomedircon-default-root
+	./test-pending-user
 
 test-config-empty: regression/test_config_empty.c ../src/libsemanage.a
 	$(CC) $(CFLAGS) $(LDFLAGS) -o $@ $^ -Wl,--wrap=strdup $(LDLIBS)
@@ -53,6 +55,9 @@ test-ro-store-self: regression/test_ro_store_self.c ../src/libsemanage.a
 test-read-lock-release: regression/test_read_lock_release.c ../src/libsemanage.a
 	$(CC) $(CFLAGS) $(LDFLAGS) -o $@ $^ $(LDLIBS)
 
+test-pending-user: regression/test_pending_user.c ../src/libsemanage.a
+	$(CC) $(CFLAGS) $(LDFLAGS) -o $@ $^ $(LDLIBS)
+
 PARENT_WRAPS = semanage_findval sepol_context_check getpwent setpwent endpwent fopen stat semanage_fcontext_iterate asprintf
 COMMA := ,
 test-genhomedircon-parent: regression/test_genhomedircon_parent.c ../src/genhomedircon.c ../src/path_subs.c ../src/libsemanage.a
diff --git a/libsemanage/tests/regression/test_pending_user.c b/libsemanage/tests/regression/test_pending_user.c
new file mode 100644
index 000000000000..bb341a8d1dc6
--- /dev/null
+++ b/libsemanage/tests/regression/test_pending_user.c
@@ -0,0 +1,306 @@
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
+	/* A range that the modified user no longer allows. Only a rebuild
+	 * validates mappings that did not change. */
+	sh = begin();
+	semanage_set_rebuild(sh, 1);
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
+/* After a failed commit, the next transaction sees the old policy. */
+static void test_failed_commit(void)
+{
+	semanage_handle_t *sh = begin();
+	semanage_user_key_t *key;
+	int exists = -1;
+
+	set_user(sh, "failed_u", "s0", 0);
+	assert(set_login(sh, "failed", "missing_u", "s0") >= 0);
+	assert(semanage_commit(sh) < 0);
+	assert(semanage_begin_transaction(sh) >= 0);
+	assert(semanage_user_key_create(sh, "failed_u", &key) >= 0);
+	assert(semanage_user_exists(sh, key, &exists) >= 0);
+	assert(exists == 0);
+	semanage_user_key_free(key);
+	end(sh);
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
+	test_failed_commit();
+
+	assert(nftw(root, remove_entry, 16, FTW_DEPTH | FTW_PHYS) == 0);
+	printf("Pending users: passed.\n");
+	return 0;
+}
-- 
2.56.1

