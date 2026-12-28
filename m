Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.222.181
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798492157;
	b=FWCZidr9mDFFRmyt0hp0e8HMdUE0s0f6qoPmiHOLTWwJAz3a1To9fRmX6+DQtHYWIqko
	 zzmLNGsac9uFkjc2kh1EqnwCzx1iGxSv/QjOFtLnY8tDWMz6vOJb/UpKl/BeqiW6gdy95
	 DnnlV/18WhlM7Fp0PRK2jHG6YBAFUUUC+wI2vCjZ0m6GOU0r9o2cH5iBQaC3t6EnF46Hl
	 zb75Nc/WpPIqz531R9rNYyID5xaFVB6wcHR7EmgSJe+th8wesJ46o0LfUFuBAMbKuWGPF
	 XXs7IaH9zf1O4QAQoW+aMv6YyAzebdoHeXc8Hhhom1COuWf9AEm3W6W7qhu+PMbZNHw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798492157;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=G5jIIdxfKhNxPcTFtW3SoXzeO/lbYSC8uDSN0d66iyw=;
	b=Xhp5xesUD034IOTzamTMBF2Auo/KxMhcHXHxi0KcRPiFgCZOZF2gaHKXz/voSsVzANZu
	 +8Ft74ssZ5mMEZL/CwhS+Z8AfHtX3mZpVLvz175UE3CSu4uewHV2xlWkoVBEFJMu6JExg
	 kEl9BTSrMhZ7vKVSOgDeEbPT6XxlE7l9lozjnHhxHkqMHkgaTcVK/fOz/2Kxv4OjifqQJ
	 hVjSYIOkS12v2aKxzxbf5qqF2OeK82HXvUEtSsdoNZ7167XRZ4J+VgcqHbzaIE9dLMd4y
	 KkDRXB+WhK6rJsc6wXhUM9pYzV83p1dpBjoKnIx3XHN1y+3+2x6d9TAVaDQAS/aYYFA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=OgdKyp9B;
	arc=none smtp.remote-ip=209.85.222.181
Received: from mail-qk1-f181.google.com (mail-qk1-f181.google.com [209.85.222.181])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 091FF606A695
	for <selinux@vger.kernel.org>; Mon, 28 Dec 2026 21:09:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 091FF606A695
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=OgdKyp9B
Received: by mail-qk1-f181.google.com with SMTP id af79cd13be357-94f7bb4890dso930500985a.1
        for <selinux@vger.kernel.org>; Mon, 28 Dec 2026 13:09:16 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798492156; x=1799096956; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=G5jIIdxfKhNxPcTFtW3SoXzeO/lbYSC8uDSN0d66iyw=;
        b=OgdKyp9BGC4og0uv+UEaX7KtjNmBQ0OehXyk0Jokto3y5AT6aHGVxx3bCjcvURhhtb
         YFkdMafj7fgQnDjqwWCWLGEkzM/LQwxdJpR+j+T8wGTqDx78XzzF65n+EKaIusI2weMk
         KMsvflEBrM0OvIA35B0ub7zrpefJSE1Xoqa62CDq9ry2wokKp3mDhHjodWQDsuVlVT1R
         R+InAgd+N/bFMVV7GbXaBP8tZm5O6qrUOMTOXo/7Fvtp6jtiSCkI13l/QEnh0tqS7HjO
         QOJEqrxsBA07jJ54tnuodFGnV+5wMMrZ7QjL/2tRBM7lGzWryancJIl0JRGAIOVb2Nlm
         qF9A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798492156; x=1799096956;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=G5jIIdxfKhNxPcTFtW3SoXzeO/lbYSC8uDSN0d66iyw=;
        b=0fM7iT3+xrdtxxF3aK9472Gpn8L9UfJQDcFpicrWkOuaT5yOYWIPcxczamCkk2G+FJ
         Np1u5+mQM3kkGsFeYDQuQDE+TW/mjklBdJ/9ZldjtRCGqmxSBk+TlPWyRnaMQsuNJl6s
         +cZN6xRuh2zv3e0RXyZ7HLEjhGfva65XDm9KjsqyXLZUcufxXT0WWv17LtEkZ9jGFB9u
         09m6HH5+nLC50QRFgcDIPPSkqNgFsz2BQVXmMd+nMAVTxSMRcQD4hYf/RxFFcbgY2Gn5
         JHdCVLNdaj4nQWu8fqLw2Xi5uo3mDn9lwS6sBQPhWEJhqc6jibnUus/ZYw5qHC+YQpNt
         U0og==
X-Gm-Message-State: AB4q+uF4N03DrIuEPs/9j4Uv61nFlAp9XcNdEgfgreRHiYB1cggsBcN0
	+2T26ycA/ev79Y2VjO0MFj2mBYDqbzgweaGurBCk+75cPMHGlN3bP7QFvVBmold0
X-Gm-Gg: AZFdTZeXR9wyZyDkaOmVn+sgFbU3GEFT2fzhyjkGvmA1R4g50Qo4La0u6J/6sMEx0R6
	VXhZATcrbZumSJMH7MjWwQARQnk21q1BDr5suWvIBKoh4wWwF9rFpJ2cLJtOove/Au4KWCqhglQ
	ZRdvGEyAJqPGXWcr15D8V73GzxhIZjRxFogRjv0lc6jIIW65JngMA0GAbH/yIOE8HeP5FbdNAml
	aX3dAhm7+DsDaQlYXTd5vhRgjJpWc3gaVkFPjKzbXRSRMc0LhqHuFzAO8Np0KrTQLBN31G+yk95
	adeF47Ev1qLwE/ZR7CjHWrvRCzWmr/wT/S12UF5zGTrOX2EB279esy7kSv10gugkDPryhWGde7L
	8gFPLxq1kNhXsIPpTq4sPO9KxIwxujVRnfkcFmo/+rvaYezz5+6EkpAuQiefzq96AiNWgpYKvIP
	e/d7zQqTDkvSDjeqWj0tnMJb2WFRD7/dz3rcUDn8O47M5WLjkmTNIMI6JcLfibODCxJ2S/BtIoM
	da7LtWhx+ncfIXUOow1LopHKZzgSQvcuXc63s8KTJ2p1z7lwxb7qDEjR2qdjcWFX1H/9/8sqjnf
	uDzcSdDhvSQHut58Y4OZgBedMA21pV55vNtWS1H0Rb13vIOKzfnfSHss47toGLKIntX0XFRL3dr
	vTmd1Dnh4gTODjTRjT6HZtuaoXfd/gXFqZQo46FyhZvO2jpSenOuB0mDJvrDRSHE3Wq4IkwqIgd
	fyWkyPtGD9Et8GPaPWa0pnyqiIGks7GTnXdG4hzwd63O8qIdJfsnzIK65apPWL077YlMz6a1qt5
	Z6b6tivN5F/G15Kmg==
X-Received: by 2002:a05:620a:371a:b0:952:cfc4:e527 with SMTP id af79cd13be357-9562b937556mr3714107485a.61.1798492155987;
        Mon, 28 Dec 2026 13:09:15 -0800 (PST)
Received: from fedora (ec2-52-70-167-183.compute-1.amazonaws.com. [52.70.167.183])
        by smtp.gmail.com with ESMTPSA id af79cd13be357-951df9f7de6sm2206175685a.26.2026.12.28.13.09.15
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
Subject: [PATCH 212/423] libsemanage: run the [verify linked] programs again
Date: Mon, 28 Dec 2026 16:02:43 -0500
Message-ID: <20261228210648.3758819-212-stephen.smalley.work@gmail.com>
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

A program of a [verify linked] section of semanage.conf is never run.
A rebuild of the policy succeeds whatever the program would have said,
and nothing tells the administrator that the check was left out.

semanage.conf(5) describes the section and the parser keeps its
programs, but semanage_verify_linked() has no caller since commit
ddaa6e6ecac1 ("libsemanage: use libcil for compiling modules").  Commit
8702a865e08b ("libsemanage: Save linked policy, skip re-link when
possible") brought back a linked policy, the kernel policy of the
modules before the local changes are applied, without the call.

Run the programs on that file when a commit has written it, and fail
the commit if one of them fails, as for the other two sections.

Not changed: a commit that reuses the linked policy of an earlier
commit does not run the programs for it again.

Reference: ANT-2026-6NRCO3UU
Fixes: ddaa6e6ecac1 ("libsemanage: use libcil for compiling modules")
Signed-off-by: Stephen Smalley <stephen.smalley.work@gmail.com>
---
 libsemanage/src/direct_api.c                  |   5 +
 libsemanage/src/semanage_store.c              |   6 +-
 libsemanage/tests/.gitignore                  |   1 +
 libsemanage/tests/Makefile                    |   6 +
 .../tests/regression/test_verify_linked.c     | 198 ++++++++++++++++++
 5 files changed, 213 insertions(+), 3 deletions(-)
 create mode 100644 libsemanage/tests/regression/test_verify_linked.c

diff --git a/libsemanage/src/direct_api.c b/libsemanage/src/direct_api.c
index 02954062bb25..d5e627dacc96 100644
--- a/libsemanage/src/direct_api.c
+++ b/libsemanage/src/direct_api.c
@@ -1708,6 +1708,11 @@ static int semanage_direct_commit(semanage_handle_t *sh)
 		retval = semanage_write_policydb(sh, out, SEMANAGE_LINKED);
 		if (retval < 0)
 			goto cleanup;
+
+		/* Run the linked policy verifier, if any. */
+		retval = semanage_verify_linked(sh);
+		if (retval < 0)
+			goto cleanup;
 	} else {
 		/* Load the existing linked policy, w/o local changes */
 		retval = sepol_policydb_create(&out);
diff --git a/libsemanage/src/semanage_store.c b/libsemanage/src/semanage_store.c
index e9ec47220519..4fa4941c58f1 100644
--- a/libsemanage/src/semanage_store.c
+++ b/libsemanage/src/semanage_store.c
@@ -2601,9 +2601,9 @@ int semanage_verify_modules(semanage_handle_t *sh, char **module_filenames,
 	return 0;
 }
 
-/* Execute the linker verification programs for the linked (but not
- * expanded) base.  Returns 0 if every verifier returned success, -1
- * on error.
+/* Execute the verification programs for the linked policy, which is
+ * the kernel policy of the modules before the local changes are
+ * applied.  Returns 0 if every verifier returned success, -1 on error.
  */
 int semanage_verify_linked(semanage_handle_t *sh)
 {
diff --git a/libsemanage/tests/.gitignore b/libsemanage/tests/.gitignore
index 734a59945ad8..1ad1a4db70f0 100644
--- a/libsemanage/tests/.gitignore
+++ b/libsemanage/tests/.gitignore
@@ -16,6 +16,7 @@ test-genhomedircon-default-root
 /test-pending-user
 /test-genhomedircon-minuid
 /test-verify-kernel
+/test-verify-linked
 /test-ro-store-commit-num
 /test-check-ext-changes
 /test-port-legacy-range
diff --git a/libsemanage/tests/Makefile b/libsemanage/tests/Makefile
index 15847bafb421..4a8d7eb1a1ee 100644
--- a/libsemanage/tests/Makefile
+++ b/libsemanage/tests/Makefile
@@ -36,6 +36,7 @@ clean distclean:
 	rm -f test-genhomedircon-minuid
 	rm -f test-ro-store-records
 	rm -f test-verify-kernel
+	rm -f test-verify-linked
 	rm -f test-port-legacy-range
 	rm -f test-hll-filter
 	rm -f test-ro-store-commit-num
@@ -68,6 +69,7 @@ test: all test-genhomedircon-parent test-ro-store-policydb test-read-lock-releas
 	./test-genhomedircon-minuid
 	./test-ro-store-records
 	./test-verify-kernel
+	./test-verify-linked
 	./test-ro-store-commit-num
 	./test-check-ext-changes
 	./test-port-legacy-range
@@ -102,6 +104,10 @@ test: test-check-ext-changes
 test: test-verify-kernel
 test-verify-kernel: regression/test_verify_kernel.c ../src/libsemanage.a
 	$(CC) $(CFLAGS) $(LDFLAGS) -o $@ $^ $(LDLIBS)
+
+test: test-verify-linked
+test-verify-linked: regression/test_verify_linked.c ../src/libsemanage.a
+	$(CC) $(CFLAGS) $(LDFLAGS) -o $@ $^ $(LDLIBS)
 test-check-ext-changes: regression/test_check_ext_changes.c ../src/libsemanage.a
 	$(CC) $(CPPFLAGS) $(CFLAGS) $(LDFLAGS) -o $@ $^ $(LDLIBS)
 
diff --git a/libsemanage/tests/regression/test_verify_linked.c b/libsemanage/tests/regression/test_verify_linked.c
new file mode 100644
index 000000000000..3fd41744da90
--- /dev/null
+++ b/libsemanage/tests/regression/test_verify_linked.c
@@ -0,0 +1,198 @@
+/* SPDX-License-Identifier: CC0-1.0 */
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
+#include <unistd.h>
+#include <semanage/semanage.h>
+#include <sepol/policydb.h>
+
+#define STORE "test"
+
+static const char base_cil[] =
+	"(typeattribute cil_gen_require)\n"
+	"(roleattribute cil_gen_require)\n"
+	"(handleunknown allow)\n"
+	"(mls true)\n"
+	"(sid security)\n"
+	"(sidorder (security))\n"
+	"(sensitivity s0)\n"
+	"(sensitivityorder (s0))\n"
+	"(user system_u)\n"
+	"(userrole system_u object_r)\n"
+	"(userlevel system_u (s0))\n"
+	"(userrange system_u ((s0) (s0)))\n"
+	"(role object_r)\n"
+	"(roletype object_r test_t)\n"
+	"(type test_t)\n"
+	"(sidcontext security (system_u object_r test_t ((s0) (s0))))\n"
+	"(class test_class (test_perm))\n"
+	"(classorder (test_class))\n"
+	"(allow test_t self (test_class (test_perm)))\n";
+
+static const char extra_cil[] =
+	"(type extra_t)\n"
+	"(roletype object_r extra_t)\n"
+	"(allow test_t extra_t (test_class (test_perm)))\n";
+
+static char root[] = "/tmp/semanage-verify-linked-XXXXXX";
+
+static const char *in_root(const char *name)
+{
+	static char path[PATH_MAX];
+	int len = snprintf(path, sizeof(path), "%s/%s", root, name);
+	assert(len > 0 && (size_t)len < sizeof(path));
+	return path;
+}
+
+static void write_file(const char *name, const char *text)
+{
+	FILE *fp = fopen(in_root(name), "w");
+	assert(fp);
+	assert(fputs(text, fp) >= 0);
+	assert(fclose(fp) == 0);
+}
+
+static int remove_entry(const char *path, const struct stat *sb, int type,
+			struct FTW *ftw)
+{
+	(void)sb;
+	(void)type;
+	(void)ftw;
+	return remove(path);
+}
+
+/* A rejected commit and the disabled genhomedircon are both expected. */
+static void quiet(void *arg, semanage_handle_t *sh, const char *fmt, ...)
+{
+	(void)arg;
+	(void)sh;
+	(void)fmt;
+}
+
+/* Install one CIL module and rebuild the policy; returns the commit status. */
+static int install(const char *name, const char *cil)
+{
+	char *data = strdup(cil);
+	semanage_handle_t *sh = semanage_handle_create();
+	int rc;
+	assert(data && sh);
+	semanage_msg_set_callback(sh, quiet, NULL);
+	semanage_select_store(sh, STORE, SEMANAGE_CON_DIRECT);
+	semanage_set_create_store(sh, 1);
+	semanage_set_reload(sh, 0);
+	semanage_set_check_contexts(sh, 0);
+	assert(semanage_connect(sh) >= 0);
+	assert(semanage_begin_transaction(sh) >= 0);
+	rc = semanage_module_install(sh, data, strlen(data), name, "cil");
+	assert(rc == 0);
+	rc = semanage_commit(sh);
+	assert(semanage_disconnect(sh) >= 0);
+	semanage_handle_destroy(sh);
+	free(data);
+	return rc;
+}
+
+/* Number of verifier runs; each must have been given the linked policy. */
+static unsigned verifier_runs(void)
+{
+	const char *linked = "/var/lib/selinux/" STORE "/tmp/policy.linked\n";
+	char line[PATH_MAX + 2];
+	unsigned runs = 0;
+	FILE *fp = fopen(in_root("verify.log"), "r");
+	if (!fp)
+		return 0;
+	while (fgets(line, sizeof(line), fp)) {
+		size_t len = strlen(line);
+		assert(len > strlen(linked));
+		assert(!strcmp(line + len - strlen(linked), linked));
+		runs++;
+	}
+	assert(fclose(fp) == 0);
+	return runs;
+}
+
+static bool extra_installed(void)
+{
+	const char *cil = "var/lib/selinux/" STORE
+			  "/active/modules/400/extra/cil";
+	return access(in_root(cil), F_OK) == 0;
+}
+
+static off_t kernel_policy_size(void)
+{
+	char name[64];
+	struct stat sb;
+	snprintf(name, sizeof(name), "etc/selinux/" STORE "/policy/policy.%d",
+		 sepol_policy_kern_vers_max());
+	assert(stat(in_root(name), &sb) == 0 && sb.st_size > 0);
+	return sb.st_size;
+}
+
+int main(void)
+{
+	char text[3 * PATH_MAX];
+	off_t base_size;
+
+	assert(mkdtemp(root));
+	assert(mkdir(in_root("etc"), 0700) == 0);
+	assert(mkdir(in_root("etc/selinux"), 0700) == 0);
+	assert(mkdir(in_root("var"), 0700) == 0);
+	assert(mkdir(in_root("var/lib"), 0700) == 0);
+	assert(mkdir(in_root("var/lib/selinux"), 0700) == 0);
+
+	/*
+	 * The verifier insists on a non-empty policy file, records its
+	 * argument and rejects the policy for as long as "reject" exists.
+	 */
+	snprintf(text, sizeof(text),
+		 "test -s \"$1\" || exit 2\n"
+		 "echo \"$1\" >> %s/verify.log\n"
+		 "test ! -e %s/reject\n",
+		 root, root);
+	write_file("verify.sh", text);
+	snprintf(text, sizeof(text),
+		 "module-store = direct\n"
+		 "disable-genhomedircon = true\n"
+		 "relabel_store = false\n"
+		 "[sefcontext_compile]\n"
+		 "path = /bin/sh\n"
+		 "args = -c :\n"
+		 "[end]\n"
+		 "[verify linked]\n"
+		 "path = /bin/sh\n"
+		 "args = %s/verify.sh $@\n"
+		 "[end]\n",
+		 root);
+	write_file("etc/selinux/semanage.conf", text);
+	assert(semanage_set_root(root) == 0);
+
+	/* A policy that the verifier accepts is installed. */
+	assert(install("base", base_cil) >= 0);
+	assert(verifier_runs() == 1);
+	base_size = kernel_policy_size();
+
+	/* A policy that the verifier rejects must not be committed. */
+	write_file("reject", "");
+	assert(install("extra", extra_cil) < 0);
+	assert(verifier_runs() == 2);
+	assert(!extra_installed());
+	assert(kernel_policy_size() == base_size);
+
+	/* The same module goes in once the verifier no longer objects. */
+	assert(unlink(in_root("reject")) == 0);
+	assert(install("extra", extra_cil) >= 0);
+	assert(verifier_runs() == 3);
+	assert(extra_installed());
+	assert(kernel_policy_size() > base_size);
+
+	assert(nftw(root, remove_entry, 16, FTW_DEPTH | FTW_PHYS) == 0);
+	printf("Linked policy verifier: 3 commits passed.\n");
+	return 0;
+}
-- 
2.56.1

