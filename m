Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.222.178
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798492098;
	b=CYpJwE4hzI/8PBU+VWrVRheIAyZklwXXKFBLnvCRJGHN4Yd8M/383OzuX4tbHkvkMPUN
	 o35QcKt7t25NgjHTh2HB3axYMmlgk0eiQC8ji9tPWA4S1OnctwBBi1nyoeN1CFhH/n6Yh
	 GyEceQks9O+g2+krfAu+RHLIpht9liF+ZwDD+Bq3ogyii/aZOZIrchnkapnjJkWC3lN5b
	 HAHC9jE8AOjudc4tTPH6f2yBanD4GJRCbS1/0UU7RMRdfn3UFtoA053AOcL5b+Mi/idqY
	 JLamAG3A5qzmz5L+tGnoJGUJBeNwZLoAIpfN+fmhWa8jJ2wmEIXHn9b9ZB7qLBKhEjA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798492098;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=6i9CejeAD5gKaIV06eULrOanU/1/LmOWXslQ5hZ3DGw=;
	b=tzHhutSD7O2u8FneWqMnbfAYHN1h8k57h/TacwTBr7yzSPXUy+FXBseEDVojrT7b3f8w
	 CUclh3WcZT0H6ijHIuQXtHdBp0h1zX488caXSBujLGyDi4MpBi0lbAfaJIzKfLWIq+WoX
	 hIK0z4F/kwYOG6+BsOUQM1r1ejt8Q50v3di0x+Vd3z+AntRiotaLrN3JF0WZgjmIRrDSL
	 9SBL8LAYbT3guUkih/r+Fr7c3ZNx6+6zi2SoO8bIoybBHTdEJrviy363QwuEfuvSClqty
	 /xHL0/hFA133FJlXqqKqU1F8e1UQXbvFO+cq0ZcUoinkd0OwORnx9Z2etBCRnCXEn6A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=IxSOxQBu;
	arc=none smtp.remote-ip=209.85.222.178
Received: from mail-qk1-f178.google.com (mail-qk1-f178.google.com [209.85.222.178])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8B680606A335
	for <selinux@vger.kernel.org>; Mon, 28 Dec 2026 21:08:17 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8B680606A335
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=IxSOxQBu
Received: by mail-qk1-f178.google.com with SMTP id af79cd13be357-94b0803169eso573624285a.3
        for <selinux@vger.kernel.org>; Mon, 28 Dec 2026 13:08:17 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798492096; x=1799096896; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=6i9CejeAD5gKaIV06eULrOanU/1/LmOWXslQ5hZ3DGw=;
        b=IxSOxQBuCzoDHyyIK/WJSZDc/oMEhSbrIyomW2y7uZgDNo/w8llk5bNSAdtfFfp0AZ
         uJR2dF0Llx/vuAr9dN/PhNlAN8G5y2p7JjnMxDTIhScPvXqzg8QnxKtI7XO1qYxlkTym
         HoqH0Z7Fz8xsEPOWXhLXi9Nv1A3JucR1b0I2V8pP8ZTrx5jVrMVi8DeMYI/5IUoHdUTs
         T/gbZy4eggY6BDaXSWY8pnJ5EjCbAYAqXyhKH1ZgmQfYrklkjB5vTR5CSYt6AzPAYXA1
         W1GZduLOFNpnJ0xMwVI8YdHBDopW3hI50pIsOLL31wDyjYEd/Lf1A2sHk9q08G1abxaE
         MF1w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798492096; x=1799096896;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=6i9CejeAD5gKaIV06eULrOanU/1/LmOWXslQ5hZ3DGw=;
        b=a8ypKFDOXRDC+GjTog3VAuxZ1ARfZIKN5CKUdtbC2E6bnbyKZ83ov98AStZ2+czS/1
         fJv+q0Zs6rW8m+Nn8IQtq7UULczySdZ6Z+SsnaR98H1TGh+fa3BCVeCcIGQ6/HfgWfJ8
         rO5yuEPbXLZEcYriTQR9+8o2pmzN4dmSOed7YIUO1+mFGzGoFPxoJBJPGAdZ0j4lnBxP
         L/dnMXB2e+wnUbvoCDkCo0tzTz6jQSBGa+0EpvKKxKgn6TCT0GnNXz+FQ6cd5zE5rf2p
         xslzxnkBqU7hKRTL45f0KkZA6VPCLP22h5b7QRyqtWBZ+nscukwtT9gKD+5gpZAypra/
         nUMA==
X-Gm-Message-State: AB4q+uGwrqmwYHFfYSk/jDltlfJEm9NLAdL7p8V9sK2SXV2obM6yAwiX
	JxDEB+JTEGXOR51FBLzaTuOUeNZOvzzwGgQiqaeYy1bYkiKNzPMlzQyONFZVOTIK
X-Gm-Gg: AZFdTZc67g6qsvApA+50ztAW0vzAhVUzxNjHwj3Bx/96Z/lLNZPBvVV0jduJeSZQetO
	N2+jbsMYQWhUYYScv/Pyj6m8iBWTNHxlFLXAvbOe4e1sWu0LScQV+lLUzzSizZ33/bYuKRPPb86
	Zje1C9m4PPHn5Bpk7TNofK9CjbxUWCZY0k6EWKV58ghPVJKusxXUS5qEW3gFsQekVlqpRB6SWek
	7eYlfBoTiHyLzTSKU5UWLC2rfG0rnIfKnh7sO5eVyQC4Hf1pkLZfSUFfabBRwaf+gMq19+dsblr
	lP1sT1+I7lDupo1rZlzAx4Plj4FKWbx1MaNICTspykz4v452B2qjqPXGIyZqk9IcO/L7hmtkQFk
	HYdy0JXH88n9QQBZrkBOe2WqgCFL2nAXi8rrma+kLjWg8+FWyqTHYb0uDuqjNbTGwBLxoHZvHKo
	N0sbWp+rrjgPCyWiUroHcSLa5jE8Jz24PczQdP1Foz6/aI0hpfaXT/nT+mRWfsygQlyD//vdOxe
	HFWuNG82KZ+i9euUIEIGOaiHupEvdGP63ssEiZE5I0a/EO7Qja48cgwdnIzgMlwOVOhXAHANgvz
	l9htjp9KPr72zQPQ7ClKzXc+7q7cRrRTXmfU0MoKXLcNjquwMsCvbwJ+PYFisIqR59M6IKCmzR9
	Wq299BnW9WySsQjll3ASim0LhhWGA43BQUV8Ddf0z0eaZCgwk/dtbL+MB4DBZoEcLRQnCCG+Xc4
	CxyJIz5K9SFfREuihORfiXfa+IoIcr7x0RhgdSyu0x/lLxzYN07rLnwKvZdU7pnVKR/EpHNVkFW
	0auzLB4SLs1iCZ6/g==
X-Received: by 2002:a05:620a:3708:b0:964:2580:4fa with SMTP id af79cd13be357-964258009b5mr817762485a.27.1798492096483;
        Mon, 28 Dec 2026 13:08:16 -0800 (PST)
Received: from fedora (ec2-52-70-167-183.compute-1.amazonaws.com. [52.70.167.183])
        by smtp.gmail.com with ESMTPSA id af79cd13be357-951df9f7de6sm2206175685a.26.2026.12.28.13.08.16
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 28 Dec 2026 13:08:16 -0800 (PST)
From: Stephen Smalley <stephen.smalley.work@gmail.com>
To: selinux@vger.kernel.org
Cc: plautrba@redhat.com,
	omosnacek@gmail.com,
	jason@perfinion.com,
	jwcart2@gmail.com,
	cathy.hu@suse.com,
	Stephen Smalley <stephen.smalley.work@gmail.com>
Subject: [PATCH 111/423] libsemanage: relink on --refresh when a setting of the link has changed
Date: Mon, 28 Dec 2026 16:01:02 -0500
Message-ID: <20261228210648.3758819-111-stephen.smalley.work@gmail.com>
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

After handle-unknown, expand-check, multiple-decls or optimize-policy
is changed in semanage.conf, semodule --refresh exits with status 0
and installs the policy of before.  With

    handle-unknown = deny

added for a store whose modules say allow, the policy that --refresh
installs still has allow, where semodule -B installs deny.  The
setting takes effect only when something else makes libsemanage link
again.

A commit with check_ext_changes links again when the checksum of the
modules has changed.  The checksum also covers the settings
disable_dontaudit, preserve_tunables, target-platform and
policy-version, but not these four, which are applied where the policy
is linked and expanded.

Add them to the checksum.  Its epoch goes up with that, so the first
--refresh with the new library links once more.

Reference: ANT-2026-XII1QGB3
Fixes: 286a679fadc4 ("libsemanage: optionally rebuild policy when modules are changed externally")
Signed-off-by: Stephen Smalley <stephen.smalley.work@gmail.com>
---
 libsemanage/src/direct_api.c                  |  14 +-
 libsemanage/tests/.gitignore                  |   1 +
 libsemanage/tests/Makefile                    |   6 +
 .../tests/regression/test_check_ext_changes.c | 216 ++++++++++++++++++
 4 files changed, 236 insertions(+), 1 deletion(-)
 create mode 100644 libsemanage/tests/regression/test_check_ext_changes.c

diff --git a/libsemanage/src/direct_api.c b/libsemanage/src/direct_api.c
index 7b0f4f09bef7..16dcae929594 100644
--- a/libsemanage/src/direct_api.c
+++ b/libsemanage/src/direct_api.c
@@ -1216,6 +1216,10 @@ struct extra_checksum_params {
 	int preserve_tunables;
 	int target_platform;
 	int policyvers;
+	int handle_unknown;
+	int expand_check;
+	int multiple_decls;
+	int optimize_policy;
 };
 
 static int semanage_module_external_hll(semanage_handle_t *sh,
@@ -1242,7 +1246,7 @@ semanage_compile_hll_modules(semanage_handle_t *sh,
 			     char *cil_checksum)
 {
 	/* to be incremented when checksum input data format changes */
-	static const size_t CHECKSUM_EPOCH = 2;
+	static const size_t CHECKSUM_EPOCH = 3;
 
 	int i, status;
 	char cil_path[PATH_MAX];
@@ -1263,6 +1267,10 @@ semanage_compile_hll_modules(semanage_handle_t *sh,
 	update_checksum_with_bool(&context, !!extra->preserve_tunables);
 	update_checksum_with_len(&context, (size_t)extra->target_platform);
 	update_checksum_with_len(&context, (size_t)extra->policyvers);
+	update_checksum_with_len(&context, (size_t)extra->handle_unknown);
+	update_checksum_with_bool(&context, !!extra->expand_check);
+	update_checksum_with_bool(&context, !!extra->multiple_decls);
+	update_checksum_with_bool(&context, !!extra->optimize_policy);
 
 	/* prefix with module count to avoid collisions */
 	update_checksum_with_len(&context, num_modinfos);
@@ -1569,6 +1577,10 @@ static int semanage_direct_commit(semanage_handle_t *sh)
 				sepol_get_preserve_tunables(sh->sepolh),
 			.target_platform = sh->conf->target_platform,
 			.policyvers = sh->conf->policyvers,
+			.handle_unknown = sh->conf->handle_unknown,
+			.expand_check = sh->conf->expand_check,
+			.multiple_decls = sh->conf->multiple_decls,
+			.optimize_policy = sh->conf->optimize_policy,
 		};
 		retval = semanage_compile_hll_modules(
 			sh, modinfos, num_modinfos, &extra, modules_checksum);
diff --git a/libsemanage/tests/.gitignore b/libsemanage/tests/.gitignore
index 6183155ff1f6..ff28449b3d26 100644
--- a/libsemanage/tests/.gitignore
+++ b/libsemanage/tests/.gitignore
@@ -16,6 +16,7 @@ test-genhomedircon-default-root
 /test-pending-user
 /test-genhomedircon-minuid
 /test-ro-store-commit-num
+/test-check-ext-changes
 /test-port-legacy-range
 /test-setfiles-link
 /test-hll-filter
diff --git a/libsemanage/tests/Makefile b/libsemanage/tests/Makefile
index 8ba33627e933..31cff8bfc62c 100644
--- a/libsemanage/tests/Makefile
+++ b/libsemanage/tests/Makefile
@@ -38,6 +38,7 @@ clean distclean:
 	rm -f test-port-legacy-range
 	rm -f test-hll-filter
 	rm -f test-ro-store-commit-num
+	rm -f test-check-ext-changes
 	rm -f test-setfiles-link
 	rm -f test-pending-user
 
@@ -60,6 +61,7 @@ test: all test-genhomedircon-parent test-ro-store-policydb test-read-lock-releas
 	./test-genhomedircon-minuid
 	./test-ro-store-records
 	./test-ro-store-commit-num
+	./test-check-ext-changes
 	./test-port-legacy-range
 	./test-setfiles-link
 	./test-hll-filter
@@ -81,6 +83,10 @@ COMMA := ,
 test-genhomedircon-parent: regression/test_genhomedircon_parent.c ../src/genhomedircon.c ../src/path_subs.c ../src/libsemanage.a
 	$(CC) $(CPPFLAGS) $(CFLAGS) -D_GNU_SOURCE -ffunction-sections -fdata-sections $(LDFLAGS) -Wl,--gc-sections -o $@ $< ../src/path_subs.c ../src/libsemanage.a $(addprefix -Wl$(COMMA)--wrap=,$(PARENT_WRAPS)) $(LDLIBS)
 
+test: test-check-ext-changes
+test-check-ext-changes: regression/test_check_ext_changes.c ../src/libsemanage.a
+	$(CC) $(CPPFLAGS) $(CFLAGS) $(LDFLAGS) -o $@ $^ $(LDLIBS)
+
 test-ro-store-policydb: regression/test_ro_store_policydb.c ../src/libsemanage.a
 	$(CC) $(CPPFLAGS) $(CFLAGS) $(LDFLAGS) -o $@ $^ $(LDLIBS)
 
diff --git a/libsemanage/tests/regression/test_check_ext_changes.c b/libsemanage/tests/regression/test_check_ext_changes.c
new file mode 100644
index 000000000000..cbcb0053975f
--- /dev/null
+++ b/libsemanage/tests/regression/test_check_ext_changes.c
@@ -0,0 +1,216 @@
+/* SPDX-License-Identifier: CC0-1.0 */
+/*
+ * A commit made with semanage_set_check_ext_changes() (semodule --refresh)
+ * has to relink the policy not only when a module changed, but also when a
+ * semanage.conf setting that the linked policy depends on did.
+ */
+#ifndef _GNU_SOURCE
+#define _GNU_SOURCE
+#endif
+#undef NDEBUG
+#include <assert.h>
+#include <endian.h>
+#include <ftw.h>
+#include <limits.h>
+#include <stdint.h>
+#include <stdio.h>
+#include <stdlib.h>
+#include <string.h>
+#include <sys/stat.h>
+#include <unistd.h>
+#include <sepol/cil/cil.h>
+#include <sepol/policydb.h>
+#include "semanage/semanage.h"
+#include "semanage_store.h"
+
+/* The helpers have no part in linking the policy: true(1) stands in. */
+#define CONF                             \
+	"store-root = /store\n"          \
+	"relabel_store = false\n"        \
+	"disable-genhomedircon = true\n" \
+	"[setfiles]\n"                   \
+	"path = /bin/true\n"             \
+	"args = $@ $<\n"                 \
+	"[end]\n"                        \
+	"[sefcontext_compile]\n"         \
+	"path = /bin/true\n"             \
+	"args = $@\n"                    \
+	"[end]\n"
+
+/*
+ * The user prefix and the default seuser make a commit write
+ * users_extra.linked and seusers.linked: as long as one of the linked files
+ * is missing, every commit relinks.
+ */
+#define MODULE                                                           \
+	"(handleunknown allow)\n"                                        \
+	"(class file (read write))\n"                                    \
+	"(classorder (file))\n"                                          \
+	"(sid kernel)\n"                                                 \
+	"(sidorder (kernel))\n"                                          \
+	"(mls true)\n"                                                   \
+	"(sensitivity s0)\n"                                             \
+	"(sensitivityorder (s0))\n"                                      \
+	"(role object_r)\n"                                              \
+	"(type kernel_t)\n"                                              \
+	"(user system_u)\n"                                              \
+	"(userrole system_u object_r)\n"                                 \
+	"(roletype object_r kernel_t)\n"                                 \
+	"(userlevel system_u (s0))\n"                                    \
+	"(userrange system_u ((s0) (s0)))\n"                             \
+	"(sidcontext kernel (system_u object_r kernel_t ((s0) (s0))))\n" \
+	"(allow kernel_t kernel_t (file (read)))\n"                      \
+	"(userprefix system_u user)\n"                                   \
+	"(selinuxuserdefault system_u ((s0) (s0)))\n"
+
+#define NEVERALLOW                                        \
+	"(neverallow kernel_t kernel_t (file (write)))\n" \
+	"(allow kernel_t kernel_t (file (write)))\n"
+
+static char module[] = MODULE;
+static char module_neverallow[] = MODULE NEVERALLOW;
+static char module_redeclared[] = MODULE "(type kernel_t)\n";
+
+static char root[] = "/tmp/semanage-refresh-XXXXXX";
+static char conf[PATH_MAX];
+static char policy[PATH_MAX];
+
+static void quiet(void *arg, semanage_handle_t *sh, const char *fmt, ...)
+{
+	(void)arg;
+	(void)sh;
+	(void)fmt;
+}
+
+static void quiet_cil(int lvl, const char *msg)
+{
+	(void)lvl;
+	(void)msg;
+}
+
+static int rm(const char *path, const struct stat *sb, int type,
+	      struct FTW *ftw)
+{
+	(void)sb;
+	(void)type;
+	(void)ftw;
+	return remove(path);
+}
+
+/* Begins a transaction on the test store under the given setting. */
+static semanage_handle_t *begin(const char *setting, int check_ext_changes)
+{
+	FILE *fp = fopen(conf, "w");
+	assert(fp);
+	assert(fputs(CONF, fp) >= 0 && fputs(setting, fp) >= 0);
+	assert(fclose(fp) == 0);
+
+	semanage_handle_t *sh = semanage_handle_create();
+	assert(sh);
+	semanage_msg_set_callback(sh, quiet, NULL);
+	semanage_select_store(sh, "test", SEMANAGE_CON_DIRECT);
+	semanage_set_create_store(sh, 1);
+	semanage_set_reload(sh, 0);
+	semanage_set_check_ext_changes(sh, check_ext_changes);
+	assert(semanage_connect(sh) >= 0);
+
+	/* The policy is installed below the test root, not in /etc/selinux. */
+	const char *path =
+		semanage_final_path(SEMANAGE_FINAL_SELINUX, SEMANAGE_KERNEL);
+	assert(path && strlen(path) < sizeof(policy));
+	assert(strncmp(path, root, strlen(root)) == 0);
+	strcpy(policy, path);
+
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
+/* Makes the given module the only one of the test store. */
+static void install(const char *setting, char *data)
+{
+	semanage_handle_t *sh = begin(setting, 0);
+	assert(semanage_module_install(sh, data, strlen(data), "base", "cil") >=
+	       0);
+	assert(semanage_commit(sh) >= 0);
+	end(sh);
+}
+
+/* Does what semodule --refresh does, returns what semanage_commit() did. */
+static int refresh(const char *setting)
+{
+	semanage_handle_t *sh = begin(setting, 1);
+	int ret = semanage_commit(sh);
+	end(sh);
+	return ret;
+}
+
+/* Returns the handle-unknown setting of the installed kernel policy. */
+static int handle_unknown(void)
+{
+	uint32_t buf[2];
+	FILE *fp = fopen(policy, "rb");
+	assert(fp);
+	/* magic number, length of the policy string, the string itself */
+	assert(fread(buf, sizeof(buf[0]), 2, fp) == 2);
+	assert(fseek(fp, le32toh(buf[1]), SEEK_CUR) == 0);
+	/* policy version, configuration flags */
+	assert(fread(buf, sizeof(buf[0]), 2, fp) == 2);
+	assert(fclose(fp) == 0);
+	return le32toh(buf[1]) & (SEPOL_REJECT_UNKNOWN | SEPOL_ALLOW_UNKNOWN);
+}
+
+static void make_dir(const char *name)
+{
+	char path[PATH_MAX];
+	assert(snprintf(path, sizeof(path), "%s%s", root, name) > 0);
+	assert(mkdir(path, 0700) == 0);
+}
+
+int main(void)
+{
+	unsigned cases = 0;
+
+	assert(mkdtemp(root));
+	make_dir("/etc");
+	make_dir("/etc/selinux");
+	make_dir("/store");
+	assert(snprintf(conf, sizeof(conf), "%s/etc/selinux/semanage.conf",
+			root) > 0);
+	assert(semanage_set_root(root) == 0);
+	cil_set_log_handler(quiet_cil);
+
+	/* handle-unknown overrides the handleunknown statement of the module */
+	install("", module);
+	assert(handle_unknown() == SEPOL_ALLOW_UNKNOWN);
+	assert(refresh("") >= 0);
+	assert(handle_unknown() == SEPOL_ALLOW_UNKNOWN);
+	assert(refresh("handle-unknown = deny\n") >= 0);
+	assert(handle_unknown() == SEPOL_DENY_UNKNOWN);
+	assert(refresh("handle-unknown = reject\n") >= 0);
+	assert(handle_unknown() == SEPOL_REJECT_UNKNOWN);
+	assert(refresh("") >= 0);
+	assert(handle_unknown() == SEPOL_ALLOW_UNKNOWN);
+	cases += 4;
+
+	/* a neverallow violation is found once expand-check is enabled again */
+	install("expand-check = 0\n", module_neverallow);
+	assert(refresh("expand-check = 0\n") >= 0);
+	assert(refresh("expand-check = 1\n") < 0);
+	cases += 2;
+
+	/* and a repeated declaration once multiple-decls is disabled again */
+	install("multiple-decls = true\n", module_redeclared);
+	assert(refresh("multiple-decls = true\n") >= 0);
+	assert(refresh("multiple-decls = false\n") < 0);
+	cases += 2;
+
+	assert(nftw(root, rm, 16, FTW_DEPTH | FTW_PHYS) == 0);
+	printf("check_ext_changes settings: %u cases passed\n", cases);
+	return 0;
+}
-- 
2.56.1

