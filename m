Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.222.176
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798492060;
	b=ffjFhPdB/Lf+2i32SgUGwFLZscKw+3idG/MErj2LGXdPXAMcDOGpT8TfPomAx0tqzCBP
	 MRP97JHS2JN5Wk8A/C6RhH7WmaaylYMLnurqkj1VjKQ8lJ9mVzQLVvIrsrTBqKApqIs1U
	 rG6QIiJZxl76q+2nenqnCS9Cq8jvQLDKoD47+/NJLkultKNuUFABiscETu9ZVWpuHAuvf
	 mohK0ZXclDNMwgI5c7K4Q3KAX9ehoznbTFWhAgxA/i1uS3XBFlZh2CpmxC9MpcQnq+25S
	 Ke+AxvGEfdTuNku8z0TsnPaZ5SCH/J0nZuhYwHG54ZgjTNjc64jlMkWekGDrWN9hO/g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798492060;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=YUbPBU3RhwhRRxLf7m1TvXQCc5vy6eR9OJwmudlNK5E=;
	b=qZ8qtVeNWK5hE4rpy6mSm9Wg5pHIDuGH5K9VkPEnAzxmYb7IQa8wE57tIWHTst77V4hs
	 kqRl0moLe3oaS2vEpUx8+8facnbhvK1U/0ebltAX3T0bM2moHMdfmohA5mIRUOwI50RfJ
	 K3b4PU7yQJmOSRh1+mY71hhMIw48FcpPDf9AXDpCzra99rso8AAhWv5OVSm7Hf9v5R0nq
	 OsBDKENY7Rt5Ki/PM6mouOGgwwRPhi28imCA0ZIi3w/6u/Zi5QMW7mIPNtHjrtVnxaaMA
	 jbp2TPZaMDJtb3Bd7zSefpXcn5fNNUxibSiBiod96v92GPPLswfW5ypmpxuZ2/9NFyw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=rhv4d2R9;
	arc=none smtp.remote-ip=209.85.222.176
Received: from mail-qk1-f176.google.com (mail-qk1-f176.google.com [209.85.222.176])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 18D50606A692
	for <selinux@vger.kernel.org>; Mon, 28 Dec 2026 21:07:40 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 18D50606A692
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=rhv4d2R9
Received: by mail-qk1-f176.google.com with SMTP id af79cd13be357-94bc68130cfso584860085a.2
        for <selinux@vger.kernel.org>; Mon, 28 Dec 2026 13:07:40 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798492059; x=1799096859; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=YUbPBU3RhwhRRxLf7m1TvXQCc5vy6eR9OJwmudlNK5E=;
        b=rhv4d2R9pp8JTwi9oIlKIADrNu8QlPUabgw6GRelgm89578u/nMCivI6own17T42lr
         aZTnJd4V2mlLXJltqNKX7XKYZJALUK0j9LvqgZwTfXwmGj8skfjt23LfGlZtd3CifhWA
         Pv6A1iHvO65U7LUyd2kVRAggl89HqZuBED8PjwVFP96rOTIPA+1jps/Yz0Pf2tJAdRz5
         /5urV63/x4LP9nUakWqhTAmx/j3RmwQeEBZXtzt9K6SFPT/LAIzc7SuCpXd2fIfmmRTi
         EHZ0X/zD5kJo2bnFnr4NcZlqsP7123uwLu8GvTUS2X0zS4+AyLxIfvjOdWGiQVb34Gg6
         E8eA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798492059; x=1799096859;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=YUbPBU3RhwhRRxLf7m1TvXQCc5vy6eR9OJwmudlNK5E=;
        b=Q5ptEZZ+jvVG34E/TE6Nw81PXf4R9zX6rwzjJrG+Pk9CF5KcSYhMgbemb3tSnXMQu1
         nKVpZRbugA3UPl0GqOsEIq50hliHa4LSygofdIBz+tRlyJYGqWSL6Kakw7LZwWWu0qAd
         EHgh7agXMIzXR6SFzeNyT78+/8E0JQv1GUAB/v33CFDePe0w+9nKPGgk+irkbnTbZptM
         iF1HgaICpoQ9WoZY9EjcYwCzdH0+rK0bA96Qsqnqkm6k83o2dkl0CALkhheryaGQcAUP
         z/u3ydpl0PlgZJcnU4kTDrDrf84DXahBiY453mEvSw/b24sbFNR8ra4ZSUHkj6BxrP5U
         bR+w==
X-Gm-Message-State: AB4q+uEDDDXiwxxxO6NPw5FNM2SILyidqCN+3Sl4klmPRauzoBQ4VSzj
	LwcusXy/Agea1cUSQDTLNXGu643dAwkNd4j4w4W01Vs2MXtW91O8GgVMSFNeBCfH
X-Gm-Gg: AZFdTZc6KRXhk5MJLuSzA3E5iBkg6od4Gf2Y5vHpzLkTd889jr21oAEpxUTvgi63Bzj
	iFe27Cvpc9IFYLw79F7TgzEFn5SasGzFfJfUPWB+mOZZP3JBnFWKA4SNTtTtUuntsOccE2tNWQi
	5f+QHdrEP/ax1lYXkTnfjJvYftFCEW3vMtTmEoloEJy76KBhNGwrhn/rj+iojp9e6xjxZRcyIRT
	LklmgIPaI5Zfl9q/MJG/EE2l0SMJcnlA0t4hYGhlQHypK5/iqHSZ0128mMATeisCG9ZOpdLc9iz
	tlYWC+u7M+7kD6VgGQIEV5odxFPMVdMB0elAQJcJlKVu7q4GfFOg3TztosYWdIJ424G2HRN1Zvd
	CAbnVr23vlGP362/HYKdp9zlcyjh/lwpHQCoAWXvwlr+5DpQShlEHX7g51OMTMn7xnUKQapLEx9
	NFsQUccowV0tdM/OaPKALwYWO8jPkVFLjbt1+VFARLppcTUp6nfcTCLTQkp+pu5t97LiqWtVQ+m
	LuCIC4yO4xgNvweb152IQgKyDJpAoSA1d5Hp3akahzFyt8rCuYWseD2bgUUJHHRxnnZah/DZbTe
	qw6Xs0Vpw8IwXH6sLj2sLs5hU4a2stbHDmD6ti5acd195C1b1ADUbO00gqFx4Bj8K9SH0k4pKUm
	5rx+tdHv/sdNdHXchmI71dMzt6+nlyvICOSjXxIbdSzi0xrXD2EaxzV/bewAu0l5Fs5II87TdWW
	NyYKBbd4DfPcg8WgSS1nprFXTju8Zd7IdPUzX57BoRZudbQ9ClRkpKqv+n2f8Gix+9cT9K
X-Received: by 2002:a05:620a:ab17:b0:94e:49e3:9fdb with SMTP id af79cd13be357-9562d085f02mr2847887585a.64.1798492059112;
        Mon, 28 Dec 2026 13:07:39 -0800 (PST)
Received: from fedora (ec2-52-70-167-183.compute-1.amazonaws.com. [52.70.167.183])
        by smtp.gmail.com with ESMTPSA id af79cd13be357-951df9f7de6sm2206175685a.26.2026.12.28.13.07.38
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 28 Dec 2026 13:07:38 -0800 (PST)
From: Stephen Smalley <stephen.smalley.work@gmail.com>
To: selinux@vger.kernel.org
Cc: plautrba@redhat.com,
	omosnacek@gmail.com,
	jason@perfinion.com,
	jwcart2@gmail.com,
	cathy.hu@suse.com,
	Stephen Smalley <stephen.smalley.work@gmail.com>
Subject: [PATCH 050/423] libsemanage: number the first commit after the one of the read-only store
Date: Mon, 28 Dec 2026 16:00:01 -0500
Message-ID: <20261228210648.3758819-50-stephen.smalley.work@gmail.com>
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

With ro-store-root, a connection that is open while the first commit
is made to the writable store can miss that commit: its lists and
queries go on to return the records from before, until a later commit
changes the commit number.  The store on disk is correct.

A connection drops its cached records when the commit number
changes.  Outside of a transaction the number is read through the
list of stores, so it is the number N of the read-only store while
the writable store has none.  In a transaction it is read from the
sandbox, the copy of the writable store, where it is missing and
counts as 0, and the commit writes 1.  For a read-only store that was
built in one transaction N is 1, and the number does not change.

Where the sandbox has no commit number, take the one that the readers
get, so that the first commit writes N + 1.  Without ro-store-root
this is 0 as before.

Reference: ANT-2026-SYKPP2HG
Fixes: e49d07bfb5e9 ("libsemanage: read the active store through the fallback list")
Signed-off-by: Stephen Smalley <stephen.smalley.work@gmail.com>
---
 libsemanage/src/semanage_store.c              |  10 +
 libsemanage/tests/.gitignore                  |   1 +
 libsemanage/tests/Makefile                    |   6 +
 .../regression/test_ro_store_commit_num.c     | 210 ++++++++++++++++++
 4 files changed, 227 insertions(+)
 create mode 100644 libsemanage/tests/regression/test_ro_store_commit_num.c

diff --git a/libsemanage/src/semanage_store.c b/libsemanage/src/semanage_store.c
index 044e03a5f918..bc56bb847a9e 100644
--- a/libsemanage/src/semanage_store.c
+++ b/libsemanage/src/semanage_store.c
@@ -2411,6 +2411,16 @@ int semanage_direct_get_serial(semanage_handle_t *sh)
 	if (sh->is_in_transaction) {
 		commit_filename =
 			semanage_path(SEMANAGE_TMP, SEMANAGE_COMMIT_NUM_FILE);
+		/*
+		 * The sandbox is a copy of the writable store, which has
+		 * no commit number file before its first commit. Continue
+		 * from the number that readers get from a read-only store
+		 * rather than from 0, so that the first commit does not
+		 * reuse a number they may have cached records under.
+		 */
+		if (access(commit_filename, F_OK) != 0 && errno == ENOENT)
+			commit_filename = semanage_path_read(
+				SEMANAGE_ACTIVE, SEMANAGE_COMMIT_NUM_FILE);
 	} else {
 		commit_filename = semanage_path_read(SEMANAGE_ACTIVE,
 						     SEMANAGE_COMMIT_NUM_FILE);
diff --git a/libsemanage/tests/.gitignore b/libsemanage/tests/.gitignore
index e4286bfc3f4a..911f6b63b4cd 100644
--- a/libsemanage/tests/.gitignore
+++ b/libsemanage/tests/.gitignore
@@ -14,6 +14,7 @@ test-read-lock-release
 test-genhomedircon-user-home
 test-genhomedircon-default-root
 /test-pending-user
+/test-ro-store-commit-num
 /test-port-legacy-range
 /test-hll-filter
 test-genhomedircon-conflict
diff --git a/libsemanage/tests/Makefile b/libsemanage/tests/Makefile
index 52db6b6831be..dc22b95819c4 100644
--- a/libsemanage/tests/Makefile
+++ b/libsemanage/tests/Makefile
@@ -36,6 +36,7 @@ clean distclean:
 	rm -f test-ro-store-records
 	rm -f test-port-legacy-range
 	rm -f test-hll-filter
+	rm -f test-ro-store-commit-num
 	rm -f test-pending-user
 
 test: all test-genhomedircon-parent test-ro-store-policydb test-read-lock-release test-install-stale-disabled test-ro-store-clear test-genhomedircon-user-home test-genhomedircon-default-root test-pending-user test-genhomedircon-conflict
@@ -55,6 +56,7 @@ test: all test-genhomedircon-parent test-ro-store-policydb test-read-lock-releas
 	./test-ro-store-unreadable
 	./test-ro-store-cil-cache
 	./test-ro-store-records
+	./test-ro-store-commit-num
 	./test-port-legacy-range
 	./test-hll-filter
 
@@ -88,6 +90,10 @@ test: test-ro-store-cil-cache
 test-ro-store-cil-cache: regression/test_ro_store_cil_cache.c ../src/libsemanage.a
 	$(CC) $(CFLAGS) $(LDFLAGS) -o $@ $^ $(LDLIBS)
 
+test: test-ro-store-commit-num
+test-ro-store-commit-num: regression/test_ro_store_commit_num.c ../src/libsemanage.a
+	$(CC) $(CFLAGS) $(LDFLAGS) -o $@ $^ $(LDLIBS)
+
 test: test-ro-store-records
 test-ro-store-records: regression/test_ro_store_records.c ../src/libsemanage.a
 	$(CC) $(CFLAGS) $(LDFLAGS) -o $@ $^ $(LDLIBS)
diff --git a/libsemanage/tests/regression/test_ro_store_commit_num.c b/libsemanage/tests/regression/test_ro_store_commit_num.c
new file mode 100644
index 000000000000..f7bc11639965
--- /dev/null
+++ b/libsemanage/tests/regression/test_ro_store_commit_num.c
@@ -0,0 +1,210 @@
+/* SPDX-License-Identifier: CC0-1.0 */
+/*
+ * A connected client compares commit numbers to decide whether the records
+ * it has cached are still current. With ro-store-root, the commits to the
+ * writable store therefore have to continue from the commit number of the
+ * read-only store instead of starting again at 1.
+ */
+#define _GNU_SOURCE
+#undef NDEBUG
+#include <assert.h>
+#include <errno.h>
+#include <ftw.h>
+#include <limits.h>
+#include <stdio.h>
+#include <stdlib.h>
+#include <string.h>
+#include <unistd.h>
+#include <sys/stat.h>
+#include <sys/wait.h>
+#include <semanage/semanage.h>
+
+#define RO_STORE_ROOT "/usr/lib/selinux"
+
+/* The policy has no file contexts, so there is nothing to compile. */
+static const char conf[] = "module-store = direct\n"
+			   "relabel_store = false\n"
+			   "disable-genhomedircon = true\n"
+			   "[sefcontext_compile]\n"
+			   "path = /bin/true\n"
+			   "[end]\n";
+
+static char policy[] =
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
+	"(allow test_t self (test_class (test_perm)))\n"
+	"(boolean test_bool false)\n";
+
+static char root[] = "/tmp/semanage-ro-store-XXXXXX";
+
+static void write_conf(const char *ro_store_root)
+{
+	char path[PATH_MAX];
+	FILE *fp;
+
+	snprintf(path, sizeof(path), "%s/etc", root);
+	assert(mkdir(path, 0700) == 0 || errno == EEXIST);
+	snprintf(path, sizeof(path), "%s/etc/selinux", root);
+	assert(mkdir(path, 0700) == 0 || errno == EEXIST);
+	snprintf(path, sizeof(path), "%s/etc/selinux/semanage.conf", root);
+	fp = fopen(path, "w");
+	assert(fp);
+	assert(fputs(conf, fp) >= 0);
+	if (ro_store_root)
+		assert(fprintf(fp, "ro-store-root = %s\n", ro_store_root) > 0);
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
+static semanage_handle_t *connect_store(const char *store_root)
+{
+	semanage_handle_t *sh = semanage_handle_create();
+
+	assert(sh);
+	/* Without privileges, libsemanage complains about file ownership. */
+	semanage_msg_set_callback(sh, NULL, NULL);
+	semanage_select_store(sh, "test", SEMANAGE_CON_DIRECT);
+	if (store_root)
+		semanage_set_store_root(sh, store_root);
+	semanage_set_create_store(sh, 1);
+	semanage_set_reload(sh, 0);
+	semanage_set_check_contexts(sh, 0);
+	assert(semanage_connect(sh) >= 0);
+	return sh;
+}
+
+static void disconnect_store(semanage_handle_t *sh)
+{
+	assert(semanage_disconnect(sh) >= 0);
+	semanage_handle_destroy(sh);
+}
+
+/* The store paths are set once per process, so every client is a process. */
+static void run_client(void (*client)(int), int arg)
+{
+	int status;
+	pid_t pid = fork();
+
+	assert(pid >= 0);
+	if (pid == 0) {
+		client(arg);
+		_exit(0);
+	}
+	assert(waitpid(pid, &status, 0) == pid);
+	assert(WIFEXITED(status) && WEXITSTATUS(status) == 0);
+}
+
+/* The vendor: one commit to the store that becomes the read-only one. */
+static void commit_vendor_store(__attribute__((unused)) int arg)
+{
+	semanage_handle_t *sh = connect_store(RO_STORE_ROOT);
+	int rc;
+
+	assert(semanage_begin_transaction(sh) >= 0);
+	rc = semanage_module_install(sh, policy, strlen(policy), "base", "cil");
+	assert(rc >= 0);
+	assert(semanage_commit(sh) >= 0);
+	disconnect_store(sh);
+}
+
+/* The administrator: one commit to the writable store. */
+static void commit_local_boolean(int value)
+{
+	semanage_handle_t *sh = connect_store(NULL);
+	semanage_bool_t *boolean;
+	semanage_bool_key_t *key;
+
+	assert(semanage_begin_transaction(sh) >= 0);
+	assert(semanage_bool_create(sh, &boolean) >= 0);
+	assert(semanage_bool_set_name(sh, boolean, "test_bool") >= 0);
+	semanage_bool_set_value(boolean, value);
+	assert(semanage_bool_key_extract(sh, boolean, &key) >= 0);
+	assert(semanage_bool_modify_local(sh, key, boolean) >= 0);
+	semanage_bool_key_free(key);
+	semanage_bool_free(boolean);
+	assert(semanage_commit(sh) >= 0);
+	disconnect_store(sh);
+}
+
+/* Returns the commit number and the value of test_bool, -1 if not set. */
+static int list_local_boolean(semanage_handle_t *sh, int *value)
+{
+	semanage_bool_t **booleans;
+	unsigned int i, count;
+	int commit_number = semanage_bool_list_local(sh, &booleans, &count);
+
+	assert(commit_number >= 0);
+	assert(count <= 1);
+	*value = -1;
+	for (i = 0; i < count; i++) {
+		*value = semanage_bool_get_value(booleans[i]);
+		semanage_bool_free(booleans[i]);
+	}
+	free(booleans);
+	return commit_number;
+}
+
+/*
+ * A client stays connected while the writable store receives as many
+ * commits as the read-only store has had: numbered from 1, the last of
+ * them would get the number under which the client cached its records.
+ */
+static void test_open_connection(int commits)
+{
+	semanage_handle_t *sh;
+	int i, before, after, value;
+
+	assert(mkdtemp(root));
+	assert(semanage_set_root(root) == 0);
+
+	write_conf(NULL);
+	for (i = 0; i < commits; i++)
+		run_client(commit_vendor_store, i);
+
+	write_conf(RO_STORE_ROOT);
+	sh = connect_store(NULL);
+	before = list_local_boolean(sh, &value);
+	assert(before == commits);
+	assert(value == -1);
+
+	for (i = 0; i < commits; i++)
+		run_client(commit_local_boolean, i == commits - 1);
+
+	after = list_local_boolean(sh, &value);
+	assert(after > before);
+	assert(value == 1);
+	disconnect_store(sh);
+
+	assert(nftw(root, remove_entry, 16, FTW_DEPTH | FTW_PHYS) == 0);
+}
+
+int main(void)
+{
+	int commits;
+
+	for (commits = 1; commits <= 2; commits++)
+		run_client(test_open_connection, commits);
+	printf("ro-store-root commit numbers: %d cases passed.\n", commits - 1);
+	return 0;
+}
-- 
2.56.1

