Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.222.174
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798492156;
	b=Ds+nnJTjFdNVfDiR98/JByls+cCa8t58TqYXkSQWiYaqc4prQwuR6K6foJ4OOGaHHG3W
	 Z+ebzw4pkwtIorBkDxmYKW3xJSzfc1ONxMpI6BaW6FIlffVJxoN4DpLRdbtSA1iXS8utB
	 j1EymtJlY8ylm1RlMQyzZEpVDDDGZQuMGzt3BJpfl7+WlM1kkVJBaGBCtXj2/wx4Ac17t
	 WZuh/nG2c3sOxi8CT671Sefzl/ac0L9mk+WIfK047xb824yHd0tfA18x4HoGbk2bbMO/2
	 DCk+NDuDIKI/iLNpK3GTUgiUOhNHx+eYp4yu14eH9RJNMAFd/9ivlQqqmfC23ihjrZA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798492156;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=uQW4NDJph/GcaCuTexnGTHcg3uacKbYiBPGSVMkZaFk=;
	b=uV4HCsUJPm1ghkWo4I4+mHXn91v+f6GaGgyjDiU8uLo8fUbi6+55PnNbhWFTauTttvwn
	 yR4+898RSuqUaafn2q5z8PDwlz1M1Dnn9MkZf3PTfqMUuCtqBuPfQ7oukEtH6v4/IKf5/
	 nR6QLI6Fpqr+/+XjWK37SD4mjqkC5Tg3wr0cRRAvPpWrn3KKz6tJPof5anRRK9DDk2DKU
	 C/SNBvxRZ3TYcdsnEmW7Zu1E7a2jQeG5W29o9d0kOxnljts3SdNpE1bHIIBaV3Y44Hkmz
	 7XI/9I9T6JhYcnxng8PRQCGTWP7UBUIZwZcXQLUJAFhzfm3QkNeBSQDscbpjylemUHw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=kdORvHQJ;
	arc=none smtp.remote-ip=209.85.222.174
Received: from mail-qk1-f174.google.com (mail-qk1-f174.google.com [209.85.222.174])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 588E3606A68A
	for <selinux@vger.kernel.org>; Mon, 28 Dec 2026 21:09:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 588E3606A68A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=kdORvHQJ
Received: by mail-qk1-f174.google.com with SMTP id af79cd13be357-952643d2dffso734717485a.3
        for <selinux@vger.kernel.org>; Mon, 28 Dec 2026 13:09:16 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798492155; x=1799096955; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=uQW4NDJph/GcaCuTexnGTHcg3uacKbYiBPGSVMkZaFk=;
        b=kdORvHQJWxJq0bL2ovZGjodDtGnuafy2dUKbTBQvddWH40m12xHgTQLXi3sSLJJsRE
         vKB0ni+ojCSL0BylbtgEJgJvwArZ6nDFIcHgByhkvQVnrMiiUXBv5BxefhwP1D0EMPq9
         YU5D/lZcvUgNLQfhJJqBTFFQ6Dx730CvkySiHfDJrjT1eRBmbr+TOBjyBmq6erYyHt/8
         G7WZSdlGTlD+wz79nMO/tr87kFJJMU6L6d72lz9eKDlOajc31ptFXoc++OBbtF2rvSn2
         Y6hUzMLsUqZxLj6aJFEVQERELCZ1dS2hUys/mmpGNmBC53aZktlH1jx/rWtA6DPIuQQe
         ETXw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798492155; x=1799096955;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=uQW4NDJph/GcaCuTexnGTHcg3uacKbYiBPGSVMkZaFk=;
        b=sthaZzNn15uQNuKYDGExjpA+yQOq0bW/fMyOtbRaxNDqJVZ2WtZyfKQV8auuTOfeeh
         R7p0phzHDfPhkehxzJeXnD8ewMeeTDr0pzSe1Hs5KFAeNTxNOnJzAx7eDhpy6DI9pT4c
         KGt1WdXoq7KV4C8T/uTY209cM+JzznOy0qCXj88/77wR3KIGu6wbyTYl/ELGnsBDi3/Z
         JerW3FUpqwXh4r2KNlkFX/7PE8FX/ccn1T5b1VE8EsYNUrTTnVIbM62x6mn9HA1to0Y/
         hkkXUXk07T/iVbxvotTVBt2g65mlOx2KAd2vXg0OWyQX8Eu4PUTwSXEVPAjZbx56gq/J
         7QEg==
X-Gm-Message-State: AB4q+uHjaVbTFe+/0T3YFzx9hbxmFTbQY8xulcYqZVi6jBG4CajmjKKy
	T6VNT5HMaBbmsQpUtMzKVTdG/2Bj9aCuZ88Tn+pHKsizEu1EAX9XEz59aCCB87gB
X-Gm-Gg: AZFdTZdYS1B5KOK7sWZQRqKg4hg7AKgbJ4r1m+hmS7bbxQybAGr5QP2FGzrMycvtaeg
	WZ2jCqb4lgFZFackj+smhedAG6K1sAnot1B+KNqNYvHBMcPeu/I/7A6kYILliWfMYazn/9GBuki
	1cjOMSPvMZP3PG6Jv+Jy7wOCZxFRr6sZYzZFAOG8+tFQ2a6IXuVqZura+JIZ7fJNFvKf9c1NJbL
	pQVBD35ZhuGENzO/lZfcM/EdX/XCnMLXJEoKIcOWvptt7rt0tdJ8lj81S6wLLOBojS/9Hsjpo3I
	9yjdxbWmPbF6hpkDGSNezGvBW1IKKyP55nSMpbSfGc9qQW7CnrXbX2Qp+cuh2cvXj0Rx47WnySq
	AuRqeLxy0y7Tjkf9wmF9w3WCDnASZwuRBivN7ZqX87JCJSdkDoDv0sMURJQUolgxIJW8Y2mkKLl
	T5u4RiCd9gvg7Y1+WAmttCkeR1nKlAbmrIzIeB504nXilKfCGQx8gikJ8/BCfq4W75bY1Sr8/MK
	uHXfDjXXaR5hA0/IpTu2LUyhCfPd8zqEHqVEmzPvTbZhlQbTNl0mmy/oNv8i/ITa92HoRkXtDvb
	zi20qH/FDUXgTf4F7PM61EVY0/P/0TWrLD8UhqCyq1El/UE+rUCSwb2mWKKOQEdnkmzQN8LNhti
	5ZhEB7elyitnUx11vtLWAe5fiU3irZdS+pa3NUdPAbgWl+Xbt8BkkQ0DOlqNrBczBMK9AY3l7dU
	ls/CO7wSgooIcmp0o2CeH0jPBwP49p2OwC1O5izTfpc//2WUbiZjYQE28nk2bDAwT9WVB7
X-Received: by 2002:a05:620a:3720:b0:95f:2249:9e7d with SMTP id af79cd13be357-95f22499f12mr1602772685a.24.1798492155453;
        Mon, 28 Dec 2026 13:09:15 -0800 (PST)
Received: from fedora (ec2-52-70-167-183.compute-1.amazonaws.com. [52.70.167.183])
        by smtp.gmail.com with ESMTPSA id af79cd13be357-951df9f7de6sm2206175685a.26.2026.12.28.13.09.14
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 28 Dec 2026 13:09:15 -0800 (PST)
From: Stephen Smalley <stephen.smalley.work@gmail.com>
To: selinux@vger.kernel.org
Cc: plautrba@redhat.com,
	omosnacek@gmail.com,
	jason@perfinion.com,
	jwcart2@gmail.com,
	cathy.hu@suse.com,
	Stephen Smalley <stephen.smalley.work@gmail.com>
Subject: [PATCH 211/423] libsemanage: give the kernel policy of the commit to its verifiers
Date: Mon, 28 Dec 2026 16:02:42 -0500
Message-ID: <20261228210648.3758819-211-stephen.smalley.work@gmail.com>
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

A program of a [verify kernel] section of semanage.conf is run with the
name of a file that does not exist, so it never sees the policy that
the commit is about to install:

    Can't open policy /var/lib/selinux/final/targeted/policy/policy.35:
    No such file or directory

A verifier that takes that for success lets every policy pass, and one
that takes it for a failure makes every commit fail.

semanage_verify_kernel() passes the path of the policy in the final
directory.  The commit has written the policy to the sandbox at that
point and copies it to the final directory later, after the verifiers
have run.

Pass the path of the file that semanage_write_policydb() wrote.

Reference: ANT-2026-1EX5BXK8
Fixes: e37fa2f63be8 ("libsemanage: split final files into /var/lib/selinux/tmp")
Signed-off-by: Stephen Smalley <stephen.smalley.work@gmail.com>
---
 libsemanage/src/semanage_store.c              |   2 +-
 libsemanage/tests/.gitignore                  |   1 +
 libsemanage/tests/Makefile                    |   6 +
 .../tests/regression/test_verify_kernel.c     | 198 ++++++++++++++++++
 4 files changed, 206 insertions(+), 1 deletion(-)
 create mode 100644 libsemanage/tests/regression/test_verify_kernel.c

diff --git a/libsemanage/src/semanage_store.c b/libsemanage/src/semanage_store.c
index dc5a07da495d..e9ec47220519 100644
--- a/libsemanage/src/semanage_store.c
+++ b/libsemanage/src/semanage_store.c
@@ -2632,7 +2632,7 @@ int semanage_verify_kernel(semanage_handle_t *sh)
 {
 	int retval = -1;
 	const char *kernel_filename =
-		semanage_final_path(SEMANAGE_FINAL_TMP, SEMANAGE_KERNEL);
+		semanage_path(SEMANAGE_TMP, SEMANAGE_STORE_KERNEL);
 	semanage_conf_t *conf = sh->conf;
 	external_prog_t *e;
 	if (conf->kernel_prog == NULL) {
diff --git a/libsemanage/tests/.gitignore b/libsemanage/tests/.gitignore
index 4bc8b81e80aa..734a59945ad8 100644
--- a/libsemanage/tests/.gitignore
+++ b/libsemanage/tests/.gitignore
@@ -15,6 +15,7 @@ test-genhomedircon-user-home
 test-genhomedircon-default-root
 /test-pending-user
 /test-genhomedircon-minuid
+/test-verify-kernel
 /test-ro-store-commit-num
 /test-check-ext-changes
 /test-port-legacy-range
diff --git a/libsemanage/tests/Makefile b/libsemanage/tests/Makefile
index cdb83ff159a6..15847bafb421 100644
--- a/libsemanage/tests/Makefile
+++ b/libsemanage/tests/Makefile
@@ -35,6 +35,7 @@ clean distclean:
 	rm -f test-ro-store-cil-cache
 	rm -f test-genhomedircon-minuid
 	rm -f test-ro-store-records
+	rm -f test-verify-kernel
 	rm -f test-port-legacy-range
 	rm -f test-hll-filter
 	rm -f test-ro-store-commit-num
@@ -66,6 +67,7 @@ test: all test-genhomedircon-parent test-ro-store-policydb test-read-lock-releas
 	./test-ro-store-cil-cache
 	./test-genhomedircon-minuid
 	./test-ro-store-records
+	./test-verify-kernel
 	./test-ro-store-commit-num
 	./test-check-ext-changes
 	./test-port-legacy-range
@@ -96,6 +98,10 @@ test-genhomedircon-parent: regression/test_genhomedircon_parent.c ../src/genhome
 	$(CC) $(CPPFLAGS) $(CFLAGS) -D_GNU_SOURCE -ffunction-sections -fdata-sections $(LDFLAGS) -Wl,--gc-sections -o $@ $< ../src/path_subs.c ../src/libsemanage.a $(addprefix -Wl$(COMMA)--wrap=,$(PARENT_WRAPS)) $(LDLIBS)
 
 test: test-check-ext-changes
+
+test: test-verify-kernel
+test-verify-kernel: regression/test_verify_kernel.c ../src/libsemanage.a
+	$(CC) $(CFLAGS) $(LDFLAGS) -o $@ $^ $(LDLIBS)
 test-check-ext-changes: regression/test_check_ext_changes.c ../src/libsemanage.a
 	$(CC) $(CPPFLAGS) $(CFLAGS) $(LDFLAGS) -o $@ $^ $(LDLIBS)
 
diff --git a/libsemanage/tests/regression/test_verify_kernel.c b/libsemanage/tests/regression/test_verify_kernel.c
new file mode 100644
index 000000000000..b34cd8f4aaef
--- /dev/null
+++ b/libsemanage/tests/regression/test_verify_kernel.c
@@ -0,0 +1,198 @@
+/* SPDX-License-Identifier: CC0-1.0 */
+#define _GNU_SOURCE
+#undef NDEBUG
+#include <assert.h>
+#include <errno.h>
+#include <ftw.h>
+#include <glob.h>
+#include <stdbool.h>
+#include <stdio.h>
+#include <stdlib.h>
+#include <string.h>
+#include <sys/stat.h>
+#include <unistd.h>
+#include <semanage/semanage.h>
+
+/*
+ * A [verify kernel] program has to be handed the kernel policy that the
+ * commit is about to install.  The verifier used here keeps a copy of the
+ * file it is given, so that each commit can be compared with what ends up
+ * under etc/selinux.  All paths are relative to the root of the test store,
+ * which is the working directory.
+ */
+
+#define STORE "test"
+
+/* Keep what is handed over; refuse it while verify.sh.refuse exists. */
+static const char verifier[] = "PATH=/usr/bin:/bin\n"
+			       "cp \"$1\" \"$0.seen\" || exit 2\n"
+			       "test ! -e \"$0.refuse\"\n";
+
+static const char conf[] =
+	"module-store = direct\n"
+	"relabel_store = false\n"
+	"[sefcontext_compile]\npath = /bin/sh\nargs = -c :\n[end]\n"
+	"[verify kernel]\npath = /bin/sh\nargs = verify.sh $@\n[end]\n";
+
+static const char base[] =
+	"(mls true)"
+	"(class file (read write))"
+	"(classorder (file))"
+	"(sid kernel)"
+	"(sidorder (kernel))"
+	"(sensitivity s0)"
+	"(sensitivityorder (s0))"
+	"(level low (s0))"
+	"(levelrange low_range (low low))"
+	"(user system_u)"
+	"(role object_r)"
+	"(role system_r)"
+	"(userrole system_u system_r)"
+	"(userrole system_u object_r)"
+	"(userlevel system_u low)"
+	"(userrange system_u low_range)"
+	"(type kernel_t)"
+	"(type first_t)"
+	"(type second_t)"
+	"(roletype system_r kernel_t)"
+	"(roletype object_r first_t)"
+	"(roletype object_r second_t)"
+	"(sidcontext kernel (system_u system_r kernel_t low_range))"
+	"(allow kernel_t self (file (read)))";
+static const char accepted[] = "(allow kernel_t first_t (file (read)))";
+static const char refused[] = "(allow kernel_t second_t (file (write)))";
+
+struct blob {
+	char *data;
+	size_t len;
+};
+
+static bool same(struct blob a, struct blob b)
+{
+	return a.len == b.len && !memcmp(a.data, b.data, a.len);
+}
+
+static void write_file(const char *name, const char *text)
+{
+	FILE *fp = fopen(name, "w");
+
+	assert(fp);
+	assert(fputs(text, fp) >= 0);
+	assert(fclose(fp) == 0);
+}
+
+static struct blob read_file(const char *name)
+{
+	FILE *fp = fopen(name, "r");
+	struct stat sb;
+	struct blob b;
+
+	assert(fp);
+	assert(fstat(fileno(fp), &sb) == 0 && sb.st_size > 0);
+	b.len = sb.st_size;
+	b.data = malloc(b.len);
+	assert(b.data);
+	assert(fread(b.data, 1, b.len, fp) == b.len);
+	assert(fclose(fp) == 0);
+	return b;
+}
+
+/* The kernel policy installed under etc/selinux. */
+static struct blob read_installed(void)
+{
+	struct blob b;
+	glob_t g;
+
+	assert(glob("etc/selinux/" STORE "/policy/policy.*", 0, NULL, &g) == 0);
+	assert(g.gl_pathc == 1);
+	b = read_file(g.gl_pathv[0]);
+	globfree(&g);
+	return b;
+}
+
+/* The kernel policy the verifier was run on during the last commit. */
+static struct blob read_verified(void)
+{
+	return read_file("verify.sh.seen");
+}
+
+static int commit(const char *name, const char *cil)
+{
+	semanage_handle_t *sh = semanage_handle_create();
+	int rc;
+
+	assert(sh);
+	/* Not run as root: no warnings about the ownership of the store. */
+	semanage_msg_set_callback(sh, NULL, NULL);
+	semanage_select_store(sh, STORE, SEMANAGE_CON_DIRECT);
+	semanage_set_create_store(sh, 1);
+	semanage_set_reload(sh, 0);
+	semanage_set_check_contexts(sh, 0);
+	assert(semanage_connect(sh) >= 0);
+	assert(semanage_begin_transaction(sh) >= 0);
+	rc = semanage_module_install(sh, (char *)cil, strlen(cil), name, "cil");
+	assert(rc >= 0);
+	assert(unlink("verify.sh.seen") == 0 || errno == ENOENT);
+	rc = semanage_commit(sh);
+	assert(semanage_disconnect(sh) >= 0);
+	semanage_handle_destroy(sh);
+	return rc;
+}
+
+static int remove_entry(const char *name, const struct stat *sb, int flag,
+			struct FTW *ftw)
+{
+	(void)sb;
+	(void)flag;
+	(void)ftw;
+	return remove(name);
+}
+
+int main(void)
+{
+	char root[] = "/tmp/semanage-verify-kernel-XXXXXX";
+	struct blob first, second, verified, installed;
+
+	assert(mkdtemp(root));
+	assert(chdir(root) == 0);
+	assert(mkdir("etc", 0700) == 0);
+	assert(mkdir("etc/selinux", 0700) == 0);
+	assert(mkdir("var", 0700) == 0);
+	assert(mkdir("var/lib", 0700) == 0);
+	assert(mkdir("var/lib/selinux", 0700) == 0);
+	write_file("verify.sh", verifier);
+	write_file("etc/selinux/semanage.conf", conf);
+	assert(semanage_set_root(root) == 0);
+
+	/* The verifier sees the policy of the commit that creates the store. */
+	assert(commit("base", base) >= 0);
+	first = read_installed();
+	verified = read_verified();
+	assert(same(verified, first));
+	free(verified.data);
+
+	/* It sees the new policy, not the one that is already installed. */
+	assert(commit("accepted", accepted) >= 0);
+	second = read_installed();
+	verified = read_verified();
+	assert(same(verified, second));
+	assert(!same(second, first));
+	free(verified.data);
+	free(first.data);
+
+	/* A policy it refuses is not installed. */
+	write_file("verify.sh.refuse", "\n");
+	assert(commit("refused", refused) < 0);
+	installed = read_installed();
+	verified = read_verified();
+	assert(same(installed, second));
+	assert(!same(verified, second));
+	free(verified.data);
+	free(installed.data);
+	free(second.data);
+
+	assert(chdir("/") == 0);
+	assert(nftw(root, remove_entry, 16, FTW_DEPTH | FTW_PHYS) == 0);
+	printf("Kernel policy verifier: 3 commits passed.\n");
+	return 0;
+}
-- 
2.56.1

