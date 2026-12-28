Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.222.176
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798492131;
	b=dOr/cYkoLx6rZJKhWeKwyO1S4+nNOvHR2eiG8/KN2E+aSDk49narnv+TARPhc8hKNtQ3
	 dKgF9x2ecrL0luY+tcwI6pU+KIoKjCHf+yZK/d9upobJ+4bynQAfvPzDmyzlNNcfxR4RK
	 srCzEi1e9RskAIhDQjBgc8oqopBQQTNEMhuIiCqDpdWXMNYt8lOs6Quok0555ql5eiFKl
	 QLwGjBS8YWaL8pEDK28VXPLK5lNr/aHtijd3W8gAoUb4rMp7n6FK/LPxnPAJmJHefBVYm
	 yqGTW7pYsm2/oDJShrR0lXeFd+Mpf4IjP8pCF5DEdq3mLnYkLFRa/nas3mGW5vLtiFQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798492131;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=6sx01Iw6f9ChkzDOf24/cKbFw/9Eygqf2zFV58HJfk4=;
	b=cV5ARg93aAWfXfTjzMB/NLajNciDPNv37xMWWQKwz8GMbw6a6zIXmNG4JK2qlnenULm3
	 aADJkFJuvc6gkiveCHiyYcAvtxkkCg59M3uos9fc/eEsak4Yyr2QqTyR7uTInIOZh3ZmO
	 pTGu5V2Kh2l7Jq13ssz/M92pzyirWj5R/0jMETKpmFCL8/cirZdTXKtjrVmsfbtSrLVrb
	 PjjMzHiERIVmdollysTor1Ac2mPqBkxmfi1g6jugIqBcyiB6NarnpDNEGc69Dh/o67BXK
	 TUfnQJOV492R0GZIorn74SWk37FlSCyF0QJYGIXtPlQcsH4gYzmRMrxolgY+/hZm38g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="ah2pO/J2";
	arc=none smtp.remote-ip=209.85.222.176
Received: from mail-qk1-f176.google.com (mail-qk1-f176.google.com [209.85.222.176])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2D695606A68D
	for <selinux@vger.kernel.org>; Mon, 28 Dec 2026 21:08:51 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2D695606A68D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ah2pO/J2
Received: by mail-qk1-f176.google.com with SMTP id af79cd13be357-94c71ef500aso457396085a.2
        for <selinux@vger.kernel.org>; Mon, 28 Dec 2026 13:08:51 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798492130; x=1799096930; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=6sx01Iw6f9ChkzDOf24/cKbFw/9Eygqf2zFV58HJfk4=;
        b=ah2pO/J2UC7t+THk5rajglmeRNof+lSL7yFezNlTzQSQsBmPKPecAA3og2oTvNpgqV
         qtz4YH0EOZutiBFKeHyfB1gNAmBR+bPHGJfWADfCMv8INAPaTy0JEulKrPfnJOub+Dr4
         XGPzEPpobwUfjaCH+cKU+q/3tmo50XX0QHmC93VdIC2+JkQcZES0dIl9pzoA2IYCIuzk
         3ofpQdi7PWYEEj6NpzGdFwJi+bFd1TjPHtB090sFpAgDn/YqOWEv9bTH2UX6GS2jtk5S
         0FPPABJ3Z433GmgbSJdI5agzPjIjv2LA6WEviJZp5Xd4Si4ffxBbVD3uVo3lsGF+XovW
         bFTw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798492130; x=1799096930;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=6sx01Iw6f9ChkzDOf24/cKbFw/9Eygqf2zFV58HJfk4=;
        b=LbLmgeGcJkxOe6nRjUNK3WMaxxGZXA04FRlOMqkR+VXMuurOo7kEmt3L0jbWRHmMNG
         WkkPOwYrPJouSeLgZ6lKdYrQy2/0zoJ7RXRbcvtL5VuZlMFRlgPAg3iENd2E2f0bmtu2
         cDC0VMiE9u86IdYOuRrhG5aSBpQ4BaRoF4rOtWYyZEjkbHp3tIYxN1gm3IcoK10Tj4mi
         nr2GkRYjWZn0geBIu3S3sURQVtvKQkPHsgdPWli6DlrV01H2DD6ehacbxwHwZFWmATrk
         qJPM0Mnz+ukus4sPlZx0d2gr2PPqNvNsQthQNYXQa2oGkDubMabJNUNrh1u6WOzpPtNx
         11rg==
X-Gm-Message-State: AB4q+uEl32Z+hRqxQC5W6xjXBBh0TOSV/MAtmSk3rT8RUOFTEaIKUsVJ
	1ajeCD6X57A2sqvL+j5OD6OUYNlLeJ3IvsRd9Fgnx8re5H/pzbvMAO4z4l8Vtim+
X-Gm-Gg: AZFdTZc7RKbRkiUvtJwUSaaz6VX7CFSrrTYMkpbARjW7T8r9ClGRCLRenNNOc9Febly
	YhXrMiDMSNJtOjLq41ru9LZcb+Yu+rpGrHxOuGytrhBkdDjM6ctUakUNySEX005Pq1/kDF9ma4C
	M6aWFeGChjWbzsgbdDZmLA92MW2yDMddj9l2vpYuAYzP3+jh+prmfjAlQFW+ahsgIQoXLr90fO8
	h3f7ZsBbs7F4XBA5v+QCFitU0ZVfkcANKyGFoHOi0uWjgN4bYStP+rW/5kNPncg1SPOTY0U/NE9
	d/KvIHMWLLRn8fczrv05uu190sNAlrDb/pUJ6B+0fnQWOBBNxNVfeQ7deUKgfZ8le/9HD0vEld6
	5HArGrGrS6LRCKaaZW9Edp9JATj1aWjBaF9haiNCeqmZOUxr3d0tPcOALqyb8wHGDq61vzhlWVs
	QVeSWn1TU/CTwQRgM0D6kqY6gVA8NACPXmIuJx7yTAWXNLX2elaIndJ/DbSTzZqXmlDGqGVFuRd
	+r8E4Dd89OLcVHdvqSIzyMPdwUTa4ZwvGf3v/L0Talc9gfy0W8pcFHPNekD6drU+DUvQjHC+TfQ
	8Nbi6AROUaeo0x/i8p3dfyoxfRWOBVY7mRlHj1mNvSiLSA6tcJPd6Quqi2JFEr0ehTQNmJy1EsZ
	ek59zCRJBSvoIEnhgOX8IrGpWYUGRa9rfawKqGCsLLf9oYOsuYrQAMoiSbYpoRHITUPDAGW3tgt
	+hOzl/SdcExxBHBI8rmNUz5jcjTNlJkYmZSHnntqZ/oyVVxDaghdtkTrBfojEMfgRT/DwYT8Jmi
	fL1q9gf2p+EPHX+8Q==
X-Received: by 2002:a05:620a:440c:b0:94c:96be:5ae7 with SMTP id af79cd13be357-9562d278eaemr3691995885a.15.1798492130230;
        Mon, 28 Dec 2026 13:08:50 -0800 (PST)
Received: from fedora (ec2-52-70-167-183.compute-1.amazonaws.com. [52.70.167.183])
        by smtp.gmail.com with ESMTPSA id af79cd13be357-951df9f7de6sm2206175685a.26.2026.12.28.13.08.49
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 28 Dec 2026 13:08:49 -0800 (PST)
From: Stephen Smalley <stephen.smalley.work@gmail.com>
To: selinux@vger.kernel.org
Cc: plautrba@redhat.com,
	omosnacek@gmail.com,
	jason@perfinion.com,
	jwcart2@gmail.com,
	cathy.hu@suse.com,
	Stephen Smalley <stephen.smalley.work@gmail.com>
Subject: [PATCH 168/423] libsepol/cil: check the bounds of roles and users before writing policy.conf
Date: Mon, 28 Dec 2026 16:01:59 -0500
Message-ID: <20261228210648.3758819-168-stephen.smalley.work@gmail.com>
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

policy.conf has a typebounds statement, and none for the bounds of a
role or of a user.  secil2conf leaves these bounds out without a word,
so that a policy that breaks them, which secilc refuses,

    $ secilc base.cil role.cil
    libsepol.bounds_check_role_callback: Role bounds violation, guest_r exceeds user_r

is converted, and checkpolicy builds a policy from the policy.conf in
which the role has the type that its bounds do not allow.

Nothing after the conversion can know of the bounds, so check them
before the policy.conf is written: the types of a bounded role have
to be types of its parent, and the roles of a bounded user, other than
object_r, roles of its parent.  The messages are those of the binary
policy, and as there the check is not made when neverallow checking is
turned off.  Bounds that are kept are logged as a warning, because
they still are not in the policy.conf.

cil_write_policy_conf() returns nothing, and that is not changed, for
the programs that were built with it: when a check fails, it logs the
error and writes nothing.  secil2conf has it write to memory first, and
fails, without touching the output file, when nothing was written.  A
secil2conf that was built before this change writes an empty file and
succeeds.

Reference: ANT-2026-ENZOZEHL
Fixes: 3fe4499f7d55 ("libsepol/cil: Add ability to write policy.conf file from CIL AST")
Signed-off-by: Stephen Smalley <stephen.smalley.work@gmail.com>
---
 libsepol/cil/src/cil.c                  |   8 +-
 libsepol/cil/src/cil_policy.c           |  95 ++++++++++-
 libsepol/cil/src/cil_policy.h           |   2 +-
 libsepol/tests/libsepol-tests.c         |   2 +
 libsepol/tests/test-cil-policy-bounds.c | 211 ++++++++++++++++++++++++
 libsepol/tests/test-cil-policy-bounds.h |  10 ++
 secilc/secil2conf.c                     |  36 +++-
 7 files changed, 358 insertions(+), 6 deletions(-)
 create mode 100644 libsepol/tests/test-cil-policy-bounds.c
 create mode 100644 libsepol/tests/test-cil-policy-bounds.h

diff --git a/libsepol/cil/src/cil.c b/libsepol/cil/src/cil.c
index 7da583b52ba7..a98b62ed1553 100644
--- a/libsepol/cil/src/cil.c
+++ b/libsepol/cil/src/cil.c
@@ -777,10 +777,16 @@ exit:
 	return rc;
 }
 
+/*
+ * This function returns nothing, and a program that was built with it has to
+ * keep working, so a failure is logged and nothing at all is written.
+ */
 void cil_write_policy_conf(FILE *out, struct cil_db *db)
 {
 	cil_log(CIL_INFO, "Writing policy.conf file\n");
-	cil_gen_policy(out, db);
+	if (cil_gen_policy(out, db) != SEPOL_OK) {
+		cil_log(CIL_ERR, "Failed to write policy.conf file\n");
+	}
 }
 
 void cil_destroy_data(void **data, enum cil_flavor flavor)
diff --git a/libsepol/cil/src/cil_policy.c b/libsepol/cil/src/cil_policy.c
index 782e4680b4b5..3846827a4f16 100644
--- a/libsepol/cil/src/cil_policy.c
+++ b/libsepol/cil/src/cil_policy.c
@@ -2166,11 +2166,102 @@ static void cil_devicetreecons_to_policy(FILE *out,
 	}
 }
 
-void cil_gen_policy(FILE *out, struct cil_db *db)
+/*
+ * A policy.conf can only express the bounds of a type, so the bounds of roles
+ * and users cannot be left to be checked when the policy.conf is compiled.
+ * Check them here like bounds_check_roles() and bounds_check_users() do when
+ * a binary policy is created.
+ */
+static int cil_check_role_bounds(struct cil_db *db)
+{
+	int i;
+	struct cil_role *child;
+	struct cil_role *parent;
+	int rc = SEPOL_OK;
+
+	for (i = 0; i < db->num_roles; i++) {
+		child = db->val_to_role[i];
+		parent = child->bounds;
+		if (parent == NULL) {
+			continue;
+		}
+		if (child->types != NULL && !ebitmap_is_empty(child->types) &&
+		    (parent->types == NULL ||
+		     !ebitmap_contains(parent->types, child->types))) {
+			cil_log(CIL_ERR,
+				"Role bounds violation, %s exceeds %s\n",
+				child->datum.fqn, parent->datum.fqn);
+			rc = SEPOL_ERR;
+			continue;
+		}
+		cil_log(CIL_WARN,
+			"Cannot write bounds of role %s by %s to policy.conf\n",
+			child->datum.fqn, parent->datum.fqn);
+	}
+
+	return rc;
+}
+
+static int cil_check_user_bounds(struct cil_db *db)
+{
+	int i;
+	unsigned int j;
+	struct cil_user *child;
+	struct cil_user *parent;
+	ebitmap_node_t *rnode;
+	int exceeds;
+	int rc = SEPOL_OK;
+
+	for (i = 0; i < db->num_users; i++) {
+		child = db->val_to_user[i];
+		parent = child->bounds;
+		if (parent == NULL) {
+			continue;
+		}
+		exceeds = CIL_FALSE;
+		if (child->roles != NULL) {
+			ebitmap_for_each_positive_bit(child->roles, rnode, j) {
+				/* object_r is implicit for all users */
+				if (strcmp(db->val_to_role[j]->datum.fqn,
+					   "object_r") == 0) {
+					continue;
+				}
+				if (parent->roles == NULL ||
+				    !ebitmap_get_bit(parent->roles, j)) {
+					exceeds = CIL_TRUE;
+					break;
+				}
+			}
+		}
+		if (exceeds) {
+			cil_log(CIL_ERR,
+				"User bounds violation, %s exceeds %s\n",
+				child->datum.fqn, parent->datum.fqn);
+			rc = SEPOL_ERR;
+			continue;
+		}
+		cil_log(CIL_WARN,
+			"Cannot write bounds of user %s by %s to policy.conf\n",
+			child->datum.fqn, parent->datum.fqn);
+	}
+
+	return rc;
+}
+
+int cil_gen_policy(FILE *out, struct cil_db *db)
 {
 	unsigned i;
 	struct cil_tree_node *head = db->ast->root;
 	struct cil_list *lists[CIL_LIST_NUM_LISTS];
+	int rc_role, rc_user;
+
+	if (db->disable_neverallow != CIL_TRUE) {
+		rc_role = cil_check_role_bounds(db);
+		rc_user = cil_check_user_bounds(db);
+		if (rc_role != SEPOL_OK || rc_user != SEPOL_OK) {
+			return SEPOL_ERR;
+		}
+	}
 
 	for (i = 0; i < CIL_LIST_NUM_LISTS; i++) {
 		cil_list_init(&lists[i], CIL_LIST);
@@ -2258,4 +2349,6 @@ void cil_gen_policy(FILE *out, struct cil_db *db)
 	for (i = 0; i < CIL_LIST_NUM_LISTS; i++) {
 		cil_list_destroy(&lists[i], CIL_FALSE);
 	}
+
+	return SEPOL_OK;
 }
diff --git a/libsepol/cil/src/cil_policy.h b/libsepol/cil/src/cil_policy.h
index d9c0a4b5371d..563281de5946 100644
--- a/libsepol/cil/src/cil_policy.h
+++ b/libsepol/cil/src/cil_policy.h
@@ -32,6 +32,6 @@
 
 #include "cil_internal.h"
 
-void cil_gen_policy(FILE *out, struct cil_db *db);
+int cil_gen_policy(FILE *out, struct cil_db *db);
 
 #endif
diff --git a/libsepol/tests/libsepol-tests.c b/libsepol/tests/libsepol-tests.c
index df0402a6d38c..85adcb8eab35 100644
--- a/libsepol/tests/libsepol-tests.c
+++ b/libsepol/tests/libsepol-tests.c
@@ -55,6 +55,7 @@
 #include "test-cil-genfscon.h"
 #include "test-cil-write-ast.h"
 #include "test-cil-policy.h"
+#include "test-cil-policy-bounds.h"
 #include "test-cil-write-ast-in.h"
 #include "test-cil-write-ast-emptied.h"
 #include "test-cil-in-macro.h"
@@ -143,6 +144,7 @@ static bool do_tests(int interactive, int verbose)
 	DECLARE_SUITE(cil_genfscon);
 	DECLARE_SUITE(cil_write_ast);
 	DECLARE_SUITE(cil_policy);
+	DECLARE_SUITE(cil_policy_bounds);
 	DECLARE_SUITE(cil_write_ast_in);
 	DECLARE_SUITE(cil_write_ast_emptied);
 	DECLARE_SUITE(cil_in_macro);
diff --git a/libsepol/tests/test-cil-policy-bounds.c b/libsepol/tests/test-cil-policy-bounds.c
new file mode 100644
index 000000000000..bed4a381ff08
--- /dev/null
+++ b/libsepol/tests/test-cil-policy-bounds.c
@@ -0,0 +1,211 @@
+#include "test-cil-policy-bounds.h"
+
+#include <sepol/cil/cil.h>
+#include <sepol/errcodes.h>
+#include <sepol/policydb.h>
+
+#include <stdio.h>
+#include <stdlib.h>
+#include <string.h>
+
+extern int mls;
+
+/* guest_r is bounded by user_r and guest_u by user_u; both stay within. */
+static const char base_policy[] =
+	"(class file (read write))\n"
+	"(classorder (file))\n"
+	"(sid kernel)\n"
+	"(sidorder (kernel))\n"
+	"(sensitivity s0)\n"
+	"(sensitivityorder (s0))\n"
+	"(type user_t)\n"
+	"(type guest_t)\n"
+	"(type sysadm_t)\n"
+	"(allow sysadm_t self (file (read write)))\n"
+	"(role object_r)\n"
+	"(role user_r)\n"
+	"(role guest_r)\n"
+	"(role sysadm_r)\n"
+	"(roletype user_r user_t)\n"
+	"(roletype user_r guest_t)\n"
+	"(roletype guest_r guest_t)\n"
+	"(roletype sysadm_r sysadm_t)\n"
+	"(user user_u)\n"
+	"(user guest_u)\n"
+	"(user root)\n"
+	"(userrole user_u user_r)\n"
+	"(userrole user_u guest_r)\n"
+	"(userrole guest_u guest_r)\n"
+	"(userrole root sysadm_r)\n"
+	"(userlevel user_u (s0))\n"
+	"(userrange user_u ((s0) (s0)))\n"
+	"(userlevel guest_u (s0))\n"
+	"(userrange guest_u ((s0) (s0)))\n"
+	"(userlevel root (s0))\n"
+	"(userrange root ((s0) (s0)))\n"
+	"(sidcontext kernel (root sysadm_r sysadm_t ((s0) (s0))))\n"
+	"(rolebounds user_r guest_r)\n"
+	"(userbounds user_u guest_u)\n";
+
+#define ROLE_VIOLATION "Role bounds violation, guest_r exceeds user_r\n"
+#define USER_VIOLATION "User bounds violation, guest_u exceeds user_u\n"
+
+static char errors[1024];
+
+static void log_handler(__attribute__((unused)) int lvl, const char *msg)
+{
+	strncat(errors, msg, sizeof(errors) - strlen(errors) - 1);
+}
+
+int cil_policy_bounds_test_init(void)
+{
+	cil_set_log_handler(log_handler);
+	return 0;
+}
+
+/* What the suites after this one get, as before this one */
+static void stderr_log_handler(__attribute__((unused)) int lvl, const char *msg)
+{
+	fprintf(stderr, "%s", msg);
+}
+
+int cil_policy_bounds_test_cleanup(void)
+{
+	cil_set_log_handler(stderr_log_handler);
+	return 0;
+}
+
+static cil_db_t *compile(const char *extra, int disable_neverallow)
+{
+	cil_db_t *db;
+
+	cil_db_init(&db);
+	cil_set_mls(db, mls);
+	cil_set_disable_neverallow(db, disable_neverallow);
+
+	CU_ASSERT_EQUAL_FATAL(cil_add_file(db, "base.cil", base_policy,
+					   strlen(base_policy)),
+			      SEPOL_OK);
+	CU_ASSERT_EQUAL_FATAL(
+		cil_add_file(db, "extra.cil", extra, strlen(extra)), SEPOL_OK);
+	CU_ASSERT_EQUAL_FATAL(cil_compile(db), SEPOL_OK);
+
+	return db;
+}
+
+/*
+ * policy.conf has no statement for the bounds of a role or of a user, so
+ * that the policy.conf of a policy that breaks them would be compiled
+ * without a message. It is written exactly when the binary policy can be
+ * built from the same CIL.
+ */
+static void check(const char *extra, int disable_neverallow, int expect_ok,
+		  const char *expect_error)
+{
+	cil_db_t *db;
+	sepol_policydb_t *pdb = NULL;
+	char *conf = NULL;
+	size_t len = 0;
+	FILE *out;
+	int rc;
+
+	db = compile(extra, disable_neverallow);
+	errors[0] = '\0';
+	rc = cil_build_policydb(db, &pdb);
+	CU_ASSERT_EQUAL(rc == SEPOL_OK, expect_ok);
+	sepol_policydb_free(pdb);
+	cil_db_destroy(&db);
+
+	db = compile(extra, disable_neverallow);
+	out = open_memstream(&conf, &len);
+	CU_ASSERT_PTR_NOT_NULL_FATAL(out);
+	errors[0] = '\0';
+	cil_write_policy_conf(out, db);
+	CU_ASSERT_EQUAL_FATAL(fclose(out), 0);
+	if (expect_ok) {
+		CU_ASSERT_PTR_NOT_NULL(
+			strstr(conf, "role guest_r types { guest_t"));
+		CU_ASSERT_PTR_NOT_NULL(strstr(conf, "user guest_u roles"));
+	} else {
+		/* refused before anything was written */
+		CU_ASSERT_EQUAL(len, 0);
+		CU_ASSERT_PTR_NOT_NULL(strstr(errors, expect_error));
+	}
+	free(conf);
+	cil_db_destroy(&db);
+}
+
+static void test_cil_policy_bounds_kept(void)
+{
+	check("", 0, 1, NULL);
+	/* every user has object_r */
+	check("(userrole guest_u object_r)", 0, 1, NULL);
+	/* the parent has the type or the role as well */
+	check("(roletype user_r sysadm_t) (roletype guest_r sysadm_t)", 0, 1,
+	      NULL);
+	check("(userrole user_u sysadm_r) (userrole guest_u sysadm_r)", 0, 1,
+	      NULL);
+}
+
+static void test_cil_policy_bounds_role(void)
+{
+	check("(roletype guest_r sysadm_t)", 0, 0, ROLE_VIOLATION);
+	check("(typeattribute a) (typeattributeset a (sysadm_t))"
+	      "(roletype guest_r a)",
+	      0, 0, ROLE_VIOLATION);
+	/* a parent without a type */
+	check("(role none_r) (role some_r) (roletype some_r guest_t)"
+	      "(rolebounds none_r some_r)",
+	      0, 0, "Role bounds violation, some_r exceeds none_r\n");
+}
+
+static void test_cil_policy_bounds_user(void)
+{
+	check("(userrole guest_u sysadm_r)", 0, 0, USER_VIOLATION);
+	check("(roleattribute a) (roleattributeset a (sysadm_r))"
+	      "(userrole guest_u a)",
+	      0, 0, USER_VIOLATION);
+}
+
+static void test_cil_policy_bounds_both(void)
+{
+	check("(roletype guest_r sysadm_t) (userrole guest_u sysadm_r)", 0, 0,
+	      ROLE_VIOLATION USER_VIOLATION);
+}
+
+/* As for a binary policy, the checks can be turned off. */
+static void test_cil_policy_bounds_not_checked(void)
+{
+	check("(roletype guest_r sysadm_t) (userrole guest_u sysadm_r)", 1, 1,
+	      NULL);
+}
+
+int cil_policy_bounds_add_tests(CU_pSuite suite)
+{
+	if (NULL == CU_add_test(suite, "cil_policy_bounds_kept",
+				test_cil_policy_bounds_kept)) {
+		CU_cleanup_registry();
+		return CU_get_error();
+	}
+	if (NULL == CU_add_test(suite, "cil_policy_bounds_role",
+				test_cil_policy_bounds_role)) {
+		CU_cleanup_registry();
+		return CU_get_error();
+	}
+	if (NULL == CU_add_test(suite, "cil_policy_bounds_user",
+				test_cil_policy_bounds_user)) {
+		CU_cleanup_registry();
+		return CU_get_error();
+	}
+	if (NULL == CU_add_test(suite, "cil_policy_bounds_both",
+				test_cil_policy_bounds_both)) {
+		CU_cleanup_registry();
+		return CU_get_error();
+	}
+	if (NULL == CU_add_test(suite, "cil_policy_bounds_not_checked",
+				test_cil_policy_bounds_not_checked)) {
+		CU_cleanup_registry();
+		return CU_get_error();
+	}
+	return 0;
+}
diff --git a/libsepol/tests/test-cil-policy-bounds.h b/libsepol/tests/test-cil-policy-bounds.h
new file mode 100644
index 000000000000..8c38ba90c31e
--- /dev/null
+++ b/libsepol/tests/test-cil-policy-bounds.h
@@ -0,0 +1,10 @@
+#ifndef TEST_CIL_POLICY_BOUNDS_H__
+#define TEST_CIL_POLICY_BOUNDS_H__
+
+#include <CUnit/Basic.h>
+
+int cil_policy_bounds_test_init(void);
+int cil_policy_bounds_test_cleanup(void);
+int cil_policy_bounds_add_tests(CU_pSuite suite);
+
+#endif
diff --git a/secilc/secil2conf.c b/secilc/secil2conf.c
index 08e3e03e03e4..8155a4e50861 100644
--- a/secilc/secil2conf.c
+++ b/secilc/secil2conf.c
@@ -186,6 +186,28 @@ int main(int argc, char *argv[])
 		goto exit;
 	}
 
+	/*
+	 * cil_write_policy_conf() returns nothing: when it fails, it writes
+	 * nothing.  Have it write to memory, so that a failure is seen, and
+	 * seen before the output file is opened and emptied.
+	 */
+	file = open_memstream(&buffer, &file_size);
+	if (file == NULL) {
+		fprintf(stderr, "Failure allocating the policy.conf\n");
+		rc = SEPOL_ERR;
+		goto exit;
+	}
+
+	cil_write_policy_conf(file, db);
+
+	rc = fclose(file);
+	file = NULL;
+	if (rc != 0 || file_size == 0) {
+		fprintf(stderr, "Failed to write policy.conf\n");
+		rc = SEPOL_ERR;
+		goto exit;
+	}
+
 	if (output == NULL) {
 		file = fopen("policy.conf", "w");
 	} else {
@@ -198,11 +220,19 @@ int main(int argc, char *argv[])
 		goto exit;
 	}
 
-	cil_write_policy_conf(file, db);
+	if (fwrite(buffer, file_size, 1, file) != 1) {
+		fprintf(stderr, "Failure writing policy.conf file\n");
+		rc = SEPOL_ERR;
+		goto exit;
+	}
 
-	fclose(file);
+	rc = fclose(file);
 	file = NULL;
-	rc = SEPOL_OK;
+	if (rc != 0) {
+		fprintf(stderr, "Failure writing policy.conf file\n");
+		rc = SEPOL_ERR;
+		goto exit;
+	}
 
 exit:
 	if (file != NULL) {
-- 
2.56.1

