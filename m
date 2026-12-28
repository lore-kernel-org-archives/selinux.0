Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.160.175
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798492079;
	b=vfK8EdvJAYXnZYUjEULG74BGkS4he5y21RkBKB9E5Z1+slav+aGsc7GxLR8/AEbDlYTT
	 qafhXEIhMTk3P/JerPXIPD6nPAxTyyhLSUZdHFaKtH9kvrKQnBv7WJOD4sr42sFh9ckPL
	 FtJLU2RUASnGVYwzYV7/N+5h8V2FPhyGWyKUlUWPnLj7Y7r8jcfF7QAkq4Yd19/f/8F/B
	 BMBcAF5bJLZ4+ckruYRgnVt7r1txmlkbvx92G2RRJWv5reAnz1FeYHTvkkNJh0TkR5lSH
	 4nh1JBruo/3W7nX9UtLHcJ9pmU8KQXHIeXELDrozyFZiyh2+k+NEv42zqC9UozxMBVg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798492079;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=zQ1DbHCGnRWtJQ5g3wsp6qZguzVwK+OU+Wle6xycKcI=;
	b=Q0K0q8jhRhNN5ZWTc8w9cyS789pPctA4yghgaGB2NzK+hTt9FvO/htIEQPAha20RIO/Z
	 tvs+UpjoubElCSaA2WU57Jgu+lykPqvISZIU1ey9mT7jCp5gWGcHlNa8ebS8/5dMVTiZi
	 08HSmaupSYJm/Bl9yPSHzypZ6xrt0ym6XNNNdCJnfIbvGjC8GUTjoS3d5PuC2cU53srmh
	 9XgzXoZB97qwpEHGk2bbKXYuhuaGLabOenCXKJ0EbtO+0DNQiJ39URIqV7feQpyxvZ7W/
	 Lzig4NNAPVDHhJZm6g7qU4me+qNb5MMhQXmVidETzWBc35164+dMUwzfntRfobUu6lw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=M1mdtPes;
	arc=none smtp.remote-ip=209.85.160.175
Received: from mail-qt1-f175.google.com (mail-qt1-f175.google.com [209.85.160.175])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EEA98606A69C
	for <selinux@vger.kernel.org>; Mon, 28 Dec 2026 21:07:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EEA98606A69C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=M1mdtPes
Received: by mail-qt1-f175.google.com with SMTP id d75a77b69052e-55eafee7931so80845831cf.3
        for <selinux@vger.kernel.org>; Mon, 28 Dec 2026 13:07:58 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798492078; x=1799096878; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=zQ1DbHCGnRWtJQ5g3wsp6qZguzVwK+OU+Wle6xycKcI=;
        b=M1mdtPes3hNuc66ThwFQIac34x9peiqmpo8FvKlbGlCxlC3Gan8Pur3oDCLB/4Ass/
         4hTSJ+xHgc+HEaWPZteFclGSuIXBGFpAb5ZmZRsDW8jzv7Tkc+40tmX5loP+fPeQd977
         x2smydVRlRPHrsBHfx/lmm11BuR1KyefZNqNK+Jn0n1I3s7EMZL+o0CrKXfWsfl5i7T/
         DceBk3O9Y7HAew02tQHTWnjkzaekRBhxZ5xpUq5Hl5veyyhVp/gbmHIhkeVNoUeZz/v0
         rpyW54cqO2M9L6Yq1YP7ZRGXK1z9fSRiEUYl1xT4FpdsAcq5D8rImCemLv1kfEXIzr0Y
         R2sg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798492078; x=1799096878;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=zQ1DbHCGnRWtJQ5g3wsp6qZguzVwK+OU+Wle6xycKcI=;
        b=HC8tA71ybv/PM9xo8m5SbKIuWpVo41q+OnTT7tWCslK10Kvy4uDTmsZ5TJYmO2+RZp
         yxWM68PD72jTYOrlTTm5EBhQ4iirHShBlOOCa6KqFdyAW5sUHOHPgQ1V4m5yITR4UnyH
         PotzWgZK86f798I1lC2jdy3XZs+x7xF4sPX5odp5C7AC227F6PTrsjOgKlYpuE4W/W/7
         c33wDECgYeWBihUpRaPOiWn4zo+2Ebv5Cz1sDZ+Nxga7y9p9w2v+kGm6F9UIRiZcXZ4K
         r+Lo3cNZMtUnt76FsmKeTBnxABfsugBJffXJf5RTEkmQsXwogvh5GlfFBjR4Q+j0YsaD
         sajg==
X-Gm-Message-State: AB4q+uHlRbJiSttXneMge+0dfS+0J35art+VVcZEQ3GkZkCNSP6wmK/b
	BsJyeK2pPAMXA7U3wGZGPo0LfT0BZIQxB+yX7jDCN+yHl0AHIFj8e5RM1acMuKs0
X-Gm-Gg: AZFdTZct2/rQE5+aTR8DBVhKMywp6atBuJL0ohl9+5C8d2SyQoD3rZ1FtfOi4zHcIo2
	9i96XvU4UUYJBu5wLC2/QtAH4x0eS3FV+XJmgFRcDr91uVdz3Xub0E1ebLuQ+li8PBB8W6yrlt4
	k6DmaRywU1VGnnGeOjNJ5/4AEvuVur+hFWCV8CGUVFWMuQ4SocSHp8FGVNjxO1AUYb9ECTcOhOL
	Hdk61FPI1w4CCbkpOgmOgqFvYK+Mv8grhPfLXpQ+JQGGR3BPEN7DAttsom/5yvsf8crl6eIRSKb
	rCTGWc7A9xWb+M0B2lXAKI7/49j5OBgzzf4RnkNBTchEKANtIHKQ7ypSacWNBRk6BGXawYArGsn
	Q6DBg17ES4AJIP2VZPi7CfiapiwTHDbEJ9l/M5SLp1gSuOegNnzNpnLVJ8/RPlddyPrOmpKyxaL
	o5Oucr0NIW0xlhpUWLBvDTqi768NtIumq8zl60/RhRy17olOdJHczKiCpW99oypD+vZiRjddnYT
	E0yBA+xBR1DNngawreOrpZJqwxwj96klxQYED5+rl3jAq61qwRe2ToiSK5+xNMyqpKlxGnHN8bZ
	/WKpd9NsoOJR6iKBqmB1Dx4tP7vi6UUblbNI1czb3wVqoO35UAHmhTs000CyEdgzIVRSJoiGx3F
	2HY6w8Wq7FZjOnD+io/as1KO3vBj2bxildAbe0zV3Ozbuhbd7Myzx8Q8nAL4VXqx1exmY6kfYPL
	qWOPU4HJjvGvkrHgRy/TUwR5TWikVuacJdMXylZ9t9TWH0kw52PL/qaY2ftBqes+AHONML
X-Received: by 2002:a05:620a:aa01:b0:94c:8549:9a23 with SMTP id af79cd13be357-9562bb2d939mr3236162485a.43.1798492077932;
        Mon, 28 Dec 2026 13:07:57 -0800 (PST)
Received: from fedora (ec2-52-70-167-183.compute-1.amazonaws.com. [52.70.167.183])
        by smtp.gmail.com with ESMTPSA id af79cd13be357-951df9f7de6sm2206175685a.26.2026.12.28.13.07.57
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 28 Dec 2026 13:07:57 -0800 (PST)
From: Stephen Smalley <stephen.smalley.work@gmail.com>
To: selinux@vger.kernel.org
Cc: plautrba@redhat.com,
	omosnacek@gmail.com,
	jason@perfinion.com,
	jwcart2@gmail.com,
	cathy.hu@suse.com,
	Stephen Smalley <stephen.smalley.work@gmail.com>
Subject: [PATCH 082/423] libsepol/cil: keep genfscon rules that differ only in the file type
Date: Mon, 28 Dec 2026 16:00:33 -0500
Message-ID: <20261228210648.3758819-82-stephen.smalley.work@gmail.com>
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

A genfscon rule can be limited to one file type, and a policy can have
several such rules for one path:

    (genfscon proc /sys file (u r sysctl_t ((s0) (s0))))
    (genfscon proc /sys dir (u r sysctl_t ((s0) (s0))))

checkpolicy accepts the same two rules in a policy.conf, and the kernel
looks an entry up by path and class. secilc refuses them as conflicting.
With multiple declarations allowed (secilc -m, the default of
libsemanage since 3.8) the policy is built with only one of the two
and nothing is reported: objects of the other class get the context of
the next shorter path. Likewise, of a rule without a file type and a
rule with one for the same path and context, the rule with the file
type can be the one that is kept. Rules with different contexts for the
file types of one path are refused in either mode.

cil_post_genfscon_compare() compares the filesystem and the path only,
and __cil_post_process_context_rules() takes rules that compare equal
for duplicates. The file type was not added to the comparison when the
rule got it.

Compare the file type as well. A rule without a file type applies to
every file type, so it remains a duplicate of every other rule for its
path, as it is for checkpolicy and for genfs_read() in libsepol and in
the kernel, which refuse a policy that has both. A sort order cannot
express that, so look for these rules after sorting, where the rule
without a file type comes first for its path: with multiple declarations
allowed and equal contexts drop the rules with a file type, which are
redundant, and keep the one without; otherwise report the rules as
conflicting, as before.

Rules with different file types for one path now build without -m and
with different contexts, as they do with checkpolicy.

Add the suite cil_genfscon to libsepol-tests.

Reference: ANT-2026-20FO177E
Fixes: 3677af8f2750 ("libsepol/cil: Allow optional file type in genfscon rules")
Signed-off-by: Stephen Smalley <stephen.smalley.work@gmail.com>
---
 libsepol/cil/src/cil_post.c        |  76 +++++++-
 libsepol/tests/libsepol-tests.c    |   2 +
 libsepol/tests/test-cil-genfscon.c | 271 +++++++++++++++++++++++++++++
 libsepol/tests/test-cil-genfscon.h |  10 ++
 4 files changed, 354 insertions(+), 5 deletions(-)
 create mode 100644 libsepol/tests/test-cil-genfscon.c
 create mode 100644 libsepol/tests/test-cil-genfscon.h

diff --git a/libsepol/cil/src/cil_post.c b/libsepol/cil/src/cil_post.c
index cc43a8fcae71..35d45bebb10c 100644
--- a/libsepol/cil/src/cil_post.c
+++ b/libsepol/cil/src/cil_post.c
@@ -351,6 +351,10 @@ int cil_post_genfscon_compare(const void *a, const void *b)
 	if (rc == 0) {
 		rc = strcmp(agenfscon->path_str, bgenfscon->path_str);
 	}
+	if (rc == 0) {
+		/* CIL_FILECON_ANY sorts before the specific file types */
+		rc = spaceship_cmp(agenfscon->file_type, bgenfscon->file_type);
+	}
 
 	return rc;
 }
@@ -2595,6 +2599,72 @@ exit:
 	return rc;
 }
 
+/*
+ * genfscon rules for the same path with different file types are distinct,
+ * but a rule without a file type applies to every file type. It is sorted
+ * directly before the rules with a file type for the same path, which are
+ * either redundant or in conflict with it.
+ */
+static int __cil_post_process_genfscon_rules(struct cil_db *db)
+{
+	struct cil_sort *sort = db->genfscon;
+	struct cil_genfscon *any = NULL;
+	struct cil_list_item li;
+	uint32_t i, count = 0;
+	int reported = 0;
+	int rc;
+	enum cil_log_level log_level = cil_get_log_level();
+
+	rc = __cil_post_process_context_rules(sort, cil_post_genfscon_compare,
+					      cil_post_genfscon_context_compare,
+					      db, CIL_GENFSCON,
+					      CIL_KEY_GENFSCON);
+	if (rc != SEPOL_OK) {
+		return rc;
+	}
+
+	li.flavor = CIL_GENFSCON;
+
+	for (i = 0; i < sort->count; i++) {
+		struct cil_genfscon *genfscon = sort->array[i];
+
+		if (genfscon->file_type == CIL_FILECON_ANY) {
+			any = genfscon;
+			reported = 0;
+		}
+		if (any == NULL || any == genfscon ||
+		    strcmp(any->fs_str, genfscon->fs_str) != 0 ||
+		    strcmp(any->path_str, genfscon->path_str) != 0) {
+			sort->array[count++] = genfscon;
+			continue;
+		}
+		if (db->multiple_decls &&
+		    cil_post_genfscon_context_compare(&any, &genfscon) == 0) {
+			/* redundant, drop it */
+			continue;
+		}
+		rc = SEPOL_ERR;
+		if (log_level < CIL_WARN) {
+			continue;
+		}
+		/* No limit: at most one rule for each file type is left */
+		if (!reported) {
+			cil_log(CIL_WARN, "Found conflicting %s rules\n",
+				CIL_KEY_GENFSCON);
+			li.data = any;
+			cil_tree_walk(db->ast->root, __cil_post_report_conflict,
+				      NULL, NULL, &li);
+			reported = 1;
+		}
+		li.data = genfscon;
+		cil_tree_walk(db->ast->root, __cil_post_report_conflict, NULL,
+			      NULL, &li);
+	}
+	sort->count = count;
+
+	return rc;
+}
+
 static int cil_post_db(struct cil_db *db)
 {
 	int rc = SEPOL_ERR;
@@ -2667,11 +2737,7 @@ static int cil_post_db(struct cil_db *db)
 		goto exit;
 	}
 
-	rc = __cil_post_process_context_rules(db->genfscon,
-					      cil_post_genfscon_compare,
-					      cil_post_genfscon_context_compare,
-					      db, CIL_GENFSCON,
-					      CIL_KEY_GENFSCON);
+	rc = __cil_post_process_genfscon_rules(db);
 	if (rc != SEPOL_OK) {
 		cil_log(CIL_ERR, "Problems processing genfscon rules\n");
 		goto exit;
diff --git a/libsepol/tests/libsepol-tests.c b/libsepol/tests/libsepol-tests.c
index c7be6383c8c0..786bea6e61d3 100644
--- a/libsepol/tests/libsepol-tests.c
+++ b/libsepol/tests/libsepol-tests.c
@@ -39,6 +39,7 @@
 #include "test-cil-constraint.h"
 #include "test-permissive.h"
 #include "test-mls-cats.h"
+#include "test-cil-genfscon.h"
 
 #include <CUnit/Basic.h>
 #include <CUnit/Console.h>
@@ -102,6 +103,7 @@ static bool do_tests(int interactive, int verbose)
 	DECLARE_SUITE(cil_constraint);
 	DECLARE_SUITE(permissive);
 	DECLARE_SUITE(mls_cats);
+	DECLARE_SUITE(cil_genfscon);
 
 	if (verbose)
 		CU_basic_set_mode(CU_BRM_VERBOSE);
diff --git a/libsepol/tests/test-cil-genfscon.c b/libsepol/tests/test-cil-genfscon.c
new file mode 100644
index 000000000000..13c2540122e7
--- /dev/null
+++ b/libsepol/tests/test-cil-genfscon.c
@@ -0,0 +1,271 @@
+#include "test-cil-genfscon.h"
+
+#include <sepol/cil/cil.h>
+#include <sepol/errcodes.h>
+#include <sepol/policydb.h>
+#include <sepol/policydb/policydb.h>
+
+#include <stdlib.h>
+#include <string.h>
+
+extern int mls;
+
+#define PROC_T "(USER ROLE proc_t ((SENS) (SENS)))"
+#define SYSCTL_T "(USER ROLE sysctl_t ((SENS) (SENS)))"
+
+static const char base_policy[] = "(class file (read))\n"
+				  "(class dir (search))\n"
+				  "(classorder (file dir))\n"
+				  "(sid SID)\n"
+				  "(sidorder (SID))\n"
+				  "(user USER)\n"
+				  "(role ROLE)\n"
+				  "(type proc_t)\n"
+				  "(type sysctl_t)\n"
+				  "(category CAT)\n"
+				  "(categoryorder (CAT))\n"
+				  "(sensitivity SENS)\n"
+				  "(sensitivityorder (SENS))\n"
+				  "(sensitivitycategory SENS (CAT))\n"
+				  "(allow proc_t self (file (read)))\n"
+				  "(roletype ROLE proc_t)\n"
+				  "(roletype ROLE sysctl_t)\n"
+				  "(userrole USER ROLE)\n"
+				  "(userlevel USER (SENS))\n"
+				  "(userrange USER ((SENS) (SENS (CAT))))\n"
+				  "(sidcontext SID " PROC_T ")\n"
+				  "(genfscon proc / " PROC_T ")\n";
+
+/* Where the rules listed for a conflict are, one "file:line" per line */
+static char conflict_log[256];
+
+/*
+ * Rules that are expected not to compile log an error. Keep only the
+ * positions of the rules listed for a conflict.
+ */
+static void log_handler(__attribute__((unused)) int lvl, const char *msg)
+{
+	if (strncmp(msg, "  at ", 5) == 0)
+		strncat(conflict_log, msg + 5,
+			sizeof(conflict_log) - strlen(conflict_log) - 1);
+}
+
+int cil_genfscon_test_init(void)
+{
+	cil_set_log_handler(log_handler);
+	return 0;
+}
+
+int cil_genfscon_test_cleanup(void)
+{
+	return 0;
+}
+
+/*
+ * Compile the base policy with the given genfscon rules and check that the
+ * kernel policy can be written and read back: genfs_read() refuses entries
+ * that overlap. Returns NULL if the rules do not compile.
+ */
+static sepol_policydb_t *compile_genfscon(const char *rules, int multiple_decls)
+{
+	sepol_policydb_t *pdb = NULL;
+	cil_db_t *db = NULL;
+	void *data = NULL;
+	size_t len = 0;
+	int rc;
+
+	cil_db_init(&db);
+	cil_set_mls(db, mls);
+	cil_set_multiple_decls(db, multiple_decls);
+
+	rc = cil_add_file(db, "base.cil", base_policy, strlen(base_policy));
+	CU_ASSERT_EQUAL_FATAL(rc, SEPOL_OK);
+	rc = cil_add_file(db, "genfscon.cil", rules, strlen(rules));
+	CU_ASSERT_EQUAL_FATAL(rc, SEPOL_OK);
+
+	rc = cil_compile(db);
+	if (rc == SEPOL_OK) {
+		rc = cil_build_policydb(db, &pdb);
+		CU_ASSERT_EQUAL_FATAL(rc, SEPOL_OK);
+		rc = policydb_to_image(NULL, &pdb->p, &data, &len);
+		CU_ASSERT_EQUAL(rc, 0);
+		free(data);
+	}
+	cil_db_destroy(&db);
+
+	return pdb;
+}
+
+/* Number of proc entries besides the one for "/" */
+static unsigned int genfs_count(const sepol_policydb_t *pdb)
+{
+	const genfs_t *genfs = pdb->p.genfs;
+	const ocontext_t *c;
+	unsigned int count = 0;
+
+	CU_ASSERT_PTR_NOT_NULL_FATAL(genfs);
+	CU_ASSERT_STRING_EQUAL(genfs->fstype, "proc");
+	CU_ASSERT_PTR_NULL(genfs->next);
+
+	for (c = genfs->head; c; c = c->next) {
+		if (strcmp(c->u.name, "/") != 0)
+			count++;
+	}
+
+	return count;
+}
+
+/* Type of the proc entry for the path and class, NULL for no class */
+static const char *genfs_type(const sepol_policydb_t *pdb, const char *path,
+			      const char *class)
+{
+	const policydb_t *p = &pdb->p;
+	const ocontext_t *c;
+	const char *name;
+
+	for (c = p->genfs->head; c; c = c->next) {
+		if (strcmp(c->u.name, path) != 0)
+			continue;
+		if (c->v.sclass == 0) {
+			if (class == NULL)
+				break;
+			continue;
+		}
+		name = p->p_class_val_to_name[c->v.sclass - 1];
+		if (class != NULL && strcmp(name, class) == 0)
+			break;
+	}
+
+	return c ? p->p_type_val_to_name[c->context[0].type - 1] : "";
+}
+
+static void check_file_types(const char *rules, const char *dir_type)
+{
+	sepol_policydb_t *pdb;
+	int multiple_decls;
+
+	for (multiple_decls = 0; multiple_decls < 2; multiple_decls++) {
+		pdb = compile_genfscon(rules, multiple_decls);
+		CU_ASSERT_PTR_NOT_NULL_FATAL(pdb);
+		CU_ASSERT_EQUAL(genfs_count(pdb), 2);
+		CU_ASSERT_STRING_EQUAL(genfs_type(pdb, "/sys", "file"),
+				       "sysctl_t");
+		CU_ASSERT_STRING_EQUAL(genfs_type(pdb, "/sys", "dir"),
+				       dir_type);
+		sepol_policydb_free(pdb);
+	}
+}
+
+/*
+ * Rules for the same path with different file types are distinct, whether
+ * or not their contexts are equal.
+ */
+static void test_cil_genfscon_file_types(void)
+{
+	static const char same[] = "(genfscon proc /sys file " SYSCTL_T ")\n"
+				   "(genfscon proc /sys dir " SYSCTL_T ")\n";
+	static const char differ[] = "(genfscon proc /sys dir " PROC_T ")\n"
+				     "(genfscon proc /sys file " SYSCTL_T ")\n";
+
+	check_file_types(same, "sysctl_t");
+	check_file_types(differ, "proc_t");
+}
+
+/*
+ * Rules for the same path and file type are duplicates: reduced to one with
+ * multiple declarations allowed and equal contexts, a conflict otherwise.
+ */
+static void test_cil_genfscon_same_file_type(void)
+{
+	static const char same[] = "(genfscon proc /sys file " SYSCTL_T ")\n"
+				   "(genfscon proc /sys dir " SYSCTL_T ")\n"
+				   "(genfscon proc /sys file " SYSCTL_T ")\n";
+	static const char differ[] = "(genfscon proc /sys file " SYSCTL_T ")\n"
+				     "(genfscon proc /sys dir " SYSCTL_T ")\n"
+				     "(genfscon proc /sys file " PROC_T ")\n";
+	sepol_policydb_t *pdb;
+
+	CU_ASSERT_PTR_NULL(compile_genfscon(same, 0));
+	CU_ASSERT_PTR_NULL(compile_genfscon(differ, 0));
+	CU_ASSERT_PTR_NULL(compile_genfscon(differ, 1));
+
+	pdb = compile_genfscon(same, 1);
+	CU_ASSERT_PTR_NOT_NULL_FATAL(pdb);
+	CU_ASSERT_EQUAL(genfs_count(pdb), 2);
+	CU_ASSERT_STRING_EQUAL(genfs_type(pdb, "/sys", "file"), "sysctl_t");
+	CU_ASSERT_STRING_EQUAL(genfs_type(pdb, "/sys", "dir"), "sysctl_t");
+	sepol_policydb_free(pdb);
+}
+
+/*
+ * A rule without a file type covers every file type of its path. A rule
+ * with a file type for that path is redundant with multiple declarations
+ * allowed and equal contexts, a conflict otherwise. The rule without a file
+ * type is the one to keep.
+ */
+static void test_cil_genfscon_any_file_type(void)
+{
+	static const char same[] = "(genfscon proc /sys dir " SYSCTL_T ")\n"
+				   "(genfscon proc /sys any " SYSCTL_T ")\n"
+				   "(genfscon proc /sys file " SYSCTL_T ")\n"
+				   "(genfscon proc /sys/fs dir " SYSCTL_T ")\n";
+	static const char differ[] = "(genfscon proc /sys " SYSCTL_T ")\n"
+				     "(genfscon proc /sys dir " PROC_T ")\n";
+	sepol_policydb_t *pdb;
+
+	CU_ASSERT_PTR_NULL(compile_genfscon(same, 0));
+	CU_ASSERT_PTR_NULL(compile_genfscon(differ, 0));
+	CU_ASSERT_PTR_NULL(compile_genfscon(differ, 1));
+
+	pdb = compile_genfscon(same, 1);
+	CU_ASSERT_PTR_NOT_NULL_FATAL(pdb);
+	CU_ASSERT_EQUAL(genfs_count(pdb), 2);
+	CU_ASSERT_STRING_EQUAL(genfs_type(pdb, "/sys", NULL), "sysctl_t");
+	CU_ASSERT_STRING_EQUAL(genfs_type(pdb, "/sys/fs", "dir"), "sysctl_t");
+	sepol_policydb_free(pdb);
+}
+
+/*
+ * A conflict lists each of its rules once, the rule without a file type
+ * first, if warnings are logged.
+ */
+static void test_cil_genfscon_conflict_report(void)
+{
+	static const char rules[] = "(genfscon proc /sys dir " PROC_T ")\n"
+				    "(genfscon proc /sys " SYSCTL_T ")\n"
+				    "(genfscon proc /sys file " PROC_T ")\n"
+				    "(genfscon proc /sys/fs file " PROC_T ")\n";
+
+	conflict_log[0] = '\0';
+	cil_set_log_level(CIL_WARN);
+	CU_ASSERT_PTR_NULL(compile_genfscon(rules, 1));
+	cil_set_log_level(CIL_ERR);
+	CU_ASSERT_STRING_EQUAL(conflict_log, "genfscon.cil:2\n"
+					     "genfscon.cil:3\n"
+					     "genfscon.cil:1\n");
+}
+
+int cil_genfscon_add_tests(CU_pSuite suite)
+{
+	if (NULL == CU_add_test(suite, "cil_genfscon_file_types",
+				test_cil_genfscon_file_types)) {
+		CU_cleanup_registry();
+		return CU_get_error();
+	}
+	if (NULL == CU_add_test(suite, "cil_genfscon_same_file_type",
+				test_cil_genfscon_same_file_type)) {
+		CU_cleanup_registry();
+		return CU_get_error();
+	}
+	if (NULL == CU_add_test(suite, "cil_genfscon_any_file_type",
+				test_cil_genfscon_any_file_type)) {
+		CU_cleanup_registry();
+		return CU_get_error();
+	}
+	if (NULL == CU_add_test(suite, "cil_genfscon_conflict_report",
+				test_cil_genfscon_conflict_report)) {
+		CU_cleanup_registry();
+		return CU_get_error();
+	}
+	return 0;
+}
diff --git a/libsepol/tests/test-cil-genfscon.h b/libsepol/tests/test-cil-genfscon.h
new file mode 100644
index 000000000000..94c3a18295db
--- /dev/null
+++ b/libsepol/tests/test-cil-genfscon.h
@@ -0,0 +1,10 @@
+#ifndef TEST_CIL_GENFSCON_H__
+#define TEST_CIL_GENFSCON_H__
+
+#include <CUnit/Basic.h>
+
+int cil_genfscon_test_init(void);
+int cil_genfscon_test_cleanup(void);
+int cil_genfscon_add_tests(CU_pSuite suite);
+
+#endif
-- 
2.56.1

