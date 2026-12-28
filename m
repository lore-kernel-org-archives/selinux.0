Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.222.174
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798492127;
	b=oDiDerSQUZlzbHQdVmytxhD2DS0vpyuV5dXwSofGjIJvpNh+67laCiK7a8bX1KHA/x5p
	 juJJDX7abgoOpo2ueL1/i/Ik2ZXfjh6buBSjaP3GvGhVDkG0AbSNg7ybenfKq/d7ZdBkb
	 LstrO5yTyHhBvmFsL7zLJpL3HsXu+5nzMb6TgySL9m5tLLaW3eOZSH0s2lsmUBq9MSu2l
	 Kct9DJTYt4IBf8iRxj16wOCpamXi1ZQ3NHGRD0oDsriklXrDsPKT/KmFzDNQMoSNcuedN
	 XDlpodxM+8dJ5ch3al3o5asCJnEldUFpdmwN/ctMjXxqd/xpWJ15HRW+3lLUhyZgcQA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798492127;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=xEujtTQJ+VcIdYsuhBZ781eI6zqxonyDv6GJM8kV+5U=;
	b=SO3pMUANFLHVQvaYQG6mCsFBfVoaAEsrM1DQ5NaEzFSYmTdkkzZOjMDOyCtK2zA7yvAX
	 pxjmqoiykifeitYUxPtomiiQHMxeU2+P/G3Aq/M9if0d2NIymi4QQ3NllTSvHDMxAbvcq
	 xitSBG8BdBC/r/SQXoPRcItosUDZ+sJPnErxMY2vvixWDmxovB1FEbEFD6L08QbLDaR+p
	 30siVHDS6W4c9FVOCylklTkB972ZyGw/4Pg/MkFTesdjNYF2ljBj6VSYw3ySblqo+fsV4
	 X3o5iIELFtIF0t0rOcwzCqVaLX6pE/dcvM/XOD/H8MhP64cjPLkw7dl/usppRNScxGg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=DhkcMzCQ;
	arc=none smtp.remote-ip=209.85.222.174
Received: from mail-qk1-f174.google.com (mail-qk1-f174.google.com [209.85.222.174])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 66B69606A68C
	for <selinux@vger.kernel.org>; Mon, 28 Dec 2026 21:08:47 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 66B69606A68C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=DhkcMzCQ
Received: by mail-qk1-f174.google.com with SMTP id af79cd13be357-95302c86c24so715265185a.0
        for <selinux@vger.kernel.org>; Mon, 28 Dec 2026 13:08:47 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798492126; x=1799096926; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=xEujtTQJ+VcIdYsuhBZ781eI6zqxonyDv6GJM8kV+5U=;
        b=DhkcMzCQM1xIcm1RaV/Ws3QVzwQzwB/rwvwxktGA87uFRGLyHVg2e9KuHxgSzTOZpe
         6ZUoDL7Q1KU0p1B09mc4JXrfhRuu+DdEG/gNLAXruoqo0cvwQJNdEvtyTxfAWFcscDhb
         baSewP0vNCsQU49BClKsB+LY/YNhBZwNcvtyI8eJk6D1I540YcqHx8iO0IUIG9VLSxzs
         kV7ROtWdDte4Sxi7bu7YB41b1iOO9kyLHMcOIFK3ox3I1DpJJNNAuYqUtqICBuhKRYx4
         M5dtbWCd0R5jwflEvnhMH1N3NGS3mpXsrTU8FkS3nyhFSTk5voRYP7+BkoRVRkf1Mj8L
         th1w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798492126; x=1799096926;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=xEujtTQJ+VcIdYsuhBZ781eI6zqxonyDv6GJM8kV+5U=;
        b=Pok1NYqlN43/yIqYQui5PIx07AFsoHBlzS83iTLFfkadJX5s8S6Lr7iDFILgiDXgvK
         liV3S53q3YsKdKGEdPOgSzYZu8r8aP9E9j1yI3SOq3jDP8GpHqbp3RyL6so4pddVFyKN
         QXk3i2RuMw9YZnhoh4eRzzKjcQ0DAqENd81FVAi/Vm3tAMAwfSloK5oawZ5iQskwYcpi
         qjCQSTDIFjxucVY001Mrmd1bj7A4vxn2Xe0LrdgD+mUbcyVyU8ivy3IDCG4Fe+RYAmDk
         We3CnxpyhP9AUOnbztbxFUmkEftHLrf2piFlYw1vHDQOQduMpZn+AYOvcMgLUkEVnv95
         FVmg==
X-Gm-Message-State: AB4q+uGY6FbAWr3p8JdW9Cm4QPJvx3zxwjJ3MTHMPI1Uiql18a5fWj/b
	nCcm+PYKuqi2eukEYcpmM7tQi0nqzA+uA6HIyUO0fdi/g5614/eIAAR/erb7ovEj
X-Gm-Gg: AZFdTZfm5WLQYa5codynE+/VapSA1jRPcSsCumBQ0CzpOoLuX3V+J3pD5/CUDgedEBj
	lBFraQhuRpmFbiOiFtmwEoF4bHn4pcmpA4BY5m8D6jhFZBrH9peAhoMhCPPjry1doqxIrxzjoiA
	fRcgMVzTm1OtgTGNJbNY60ELMLrPQi7pUiWBBSLslVlOf1kJ4gj730LUx4tghEwBbj8X/U9E73p
	6E1PwqM5oIvkfEV23txCi1naGDqZgtW+ARdkDJ9stKQRvpoDx6SnuGz7pX/dA/lb3GVXHAlIQ4t
	bh0VK5eBjhJNHZzbeBfJklGorl2W1lya00AVzOIZN+54ul9Nfb4+8ndjJhHyu5EjMmUuW/D1/21
	w737n4kZFD/+tf8bLSuSq1E1E30/Oov+krau2SlWQeMYQ6X7+nLqwjgoQVxQItCRwcWHNqZpIWJ
	hV9Fll9dpkWDyDi45OMSC5MdP8heeHuPt5YzVTUJMOUCk53rZ7pw4oRqkcUakTc+cjhcUt+QZey
	fmPx95xaOV9/kknds+QTcuecSd6bzon2HJdL0DsE/Y8PtHxEVLVlVN2TU7IXZZLQ5QHkjuhuT3/
	TYyuqSqdHcpI17uIDRiB/f6Q70XI+9vLvQWseiOqXTksfL7Pb2sbhwidvhnurV+mI27EqtpmvWA
	/WQGZ6NQZZU7TWCLb0JGV+0cL2GevwH/0DWBFKIFYvdr51RZ8X0s5P8DmcGlnzjr2nPWVr7GIX1
	WvP8nyVCNQEEQPjV17KLDO30MaW06z+Sk90dpoGXWvDqhONaTj77pPCwfUn0V4gyX/bVj6rw==
X-Received: by 2002:a05:620a:6786:b0:949:6027:7580 with SMTP id af79cd13be357-9562d656530mr2746575685a.83.1798492126502;
        Mon, 28 Dec 2026 13:08:46 -0800 (PST)
Received: from fedora (ec2-52-70-167-183.compute-1.amazonaws.com. [52.70.167.183])
        by smtp.gmail.com with ESMTPSA id af79cd13be357-951df9f7de6sm2206175685a.26.2026.12.28.13.08.46
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 28 Dec 2026 13:08:46 -0800 (PST)
From: Stephen Smalley <stephen.smalley.work@gmail.com>
To: selinux@vger.kernel.org
Cc: plautrba@redhat.com,
	omosnacek@gmail.com,
	jason@perfinion.com,
	jwcart2@gmail.com,
	cathy.hu@suse.com,
	Stephen Smalley <stephen.smalley.work@gmail.com>
Subject: [PATCH 162/423] libsepol/cil: write object_r as a member of a role attribute to policy.conf
Date: Mon, 28 Dec 2026 16:01:53 -0500
Message-ID: <20261228210648.3758819-162-stephen.smalley.work@gmail.com>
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

policy.conf has the role object_r without a declaration, so secil2conf
leaves it out of the roles that it writes, and with that out of the
role attributes that it is in.  A constraint that names such an
attribute is then built for the other roles only.  For

    (roleattributeset ordinary_roles (user_r object_r))
    (constrain (file (write))
        (or (eq r1 sysadm_r) (neq r2 ordinary_roles)))

secilc builds

    constrain file { write } (r1 == sysadm_r or r2 != { object_r user_r });

and checkpolicy builds from the policy.conf

    constrain file { write } (r1 == sysadm_r or r2 != user_r);

which allows user_r to write to every file that has the role
object_r.

Write the roleattribute statement for object_r.  It is still not
declared, given types or listed as a role of a user.

Reference: ANT-2026-2XXM7PJE
Fixes: 3fe4499f7d55 ("libsepol/cil: Add ability to write policy.conf file from CIL AST")
Signed-off-by: Stephen Smalley <stephen.smalley.work@gmail.com>
---
 libsepol/cil/src/cil_policy.c    | 12 ++---
 libsepol/tests/test-cil-policy.c | 76 ++++++++++++++++++++++++++++++++
 2 files changed, 80 insertions(+), 8 deletions(-)

diff --git a/libsepol/cil/src/cil_policy.c b/libsepol/cil/src/cil_policy.c
index 48f028038604..46751f35454d 100644
--- a/libsepol/cil/src/cil_policy.c
+++ b/libsepol/cil/src/cil_policy.c
@@ -146,13 +146,9 @@ static int __cil_gather_statements_helper(struct cil_tree_node *node,
 	case CIL_TYPEALIAS:
 		kind = CIL_LIST_TYPEALIAS;
 		break;
-	case CIL_ROLE: {
-		struct cil_role *role = node->data;
-		if (strcmp(role->datum.fqn, "object_r") != 0) {
-			kind = CIL_LIST_ROLE;
-		}
+	case CIL_ROLE:
+		kind = CIL_LIST_ROLE;
 		break;
-	}
 	case CIL_ROLEALLOW:
 		kind = CIL_LIST_ROLEALLOW;
 		break;
@@ -1725,8 +1721,6 @@ static void cil_roleattributes_to_policy(FILE *out, struct cil_list *roles,
 
 	cil_list_for_each(i1, roles) {
 		role = i1->data;
-		if (strcmp(role->datum.fqn, "object_r") == 0)
-			continue;
 		cil_list_for_each(i2, attributes) {
 			attribute = i2->data;
 			if (ebitmap_get_bit(attribute->roles, role->value)) {
@@ -1795,6 +1789,8 @@ static void cil_users_to_policy(FILE *out, int mls, struct cil_list *users,
 		fprintf(out, "user %s", user->datum.fqn);
 		cil_list_for_each(i2, all_roles) {
 			role = i2->data;
+			if (strcmp(role->datum.fqn, "object_r") == 0)
+				continue;
 			if (ebitmap_get_bit(user->roles, role->value)) {
 				if (num_roles == 0) {
 					cil_list_init(&roles, CIL_LIST);
diff --git a/libsepol/tests/test-cil-policy.c b/libsepol/tests/test-cil-policy.c
index e5ccc55bbe56..1940d294c1bc 100644
--- a/libsepol/tests/test-cil-policy.c
+++ b/libsepol/tests/test-cil-policy.c
@@ -195,6 +195,77 @@ static void test_cil_policy_typeattributes(void)
 	cil_db_destroy(&db);
 }
 
+static const char roleattribute_cil[] =
+	"(class file (write))\n"
+	"(classorder (file))\n"
+	"(sid kernel)\n"
+	"(sidorder (kernel))\n"
+	"(sensitivity s0)\n"
+	"(sensitivityorder (s0))\n"
+	"(type user_t)\n"
+	"(type sysadm_t)\n"
+	"(type etc_t)\n"
+	"(role user_r)\n"
+	"(roletype user_r user_t)\n"
+	"(role sysadm_r)\n"
+	"(roletype sysadm_r sysadm_t)\n"
+	"(role object_r)\n"
+	"(roletype object_r etc_t)\n"
+	"(roleattribute ordinary_roles)\n"
+	"(roleattributeset ordinary_roles (user_r object_r))\n"
+	"(user u)\n"
+	"(userrole u user_r)\n"
+	"(userrole u sysadm_r)\n"
+	"(userrole u object_r)\n"
+	"(userlevel u (s0))\n"
+	"(userrange u ((s0) (s0)))\n"
+	"(sidcontext kernel (u sysadm_r sysadm_t ((s0) (s0))))\n"
+	"(allow user_t etc_t (file (write)))\n"
+	"(allow sysadm_t etc_t (file (write)))\n"
+	"(constrain (file (write)) (or (eq r1 sysadm_r) (neq r2 ordinary_roles)))\n"
+	"(mlsconstrain (file (write)) (eq l1 l2))\n";
+
+/*
+ * policy.conf has the role object_r without a declaration, but not what
+ * role attributes it is in: a constraint that names such an attribute is
+ * for object_r as well only when that is written.
+ */
+static void test_cil_policy_roleattribute_object_r(void)
+{
+	struct cil_db *db = NULL;
+	char *buf = NULL;
+	size_t len = 0;
+	FILE *out;
+
+	cil_db_init(&db);
+	cil_set_mls(db, mls);
+
+	if (cil_add_file(db, "roleattribute.cil", roleattribute_cil,
+			 strlen(roleattribute_cil)) != SEPOL_OK)
+		CU_FAIL_FATAL("Failed to parse policy");
+
+	if (cil_compile(db) != SEPOL_OK)
+		CU_FAIL_FATAL("Failed to compile policy");
+
+	out = open_memstream(&buf, &len);
+	CU_ASSERT_PTR_NOT_NULL_FATAL(out);
+	cil_write_policy_conf(out, db);
+	CU_ASSERT_FATAL(fclose(out) == 0);
+	CU_ASSERT_PTR_NOT_NULL_FATAL(buf);
+
+	CU_ASSERT_PTR_NOT_NULL(
+		strstr(buf, "\nroleattribute user_r ordinary_roles;\n"));
+	CU_ASSERT_PTR_NOT_NULL(
+		strstr(buf, "\nroleattribute object_r ordinary_roles;\n"));
+	/* object_r is not declared, has no types and is not a role of a user */
+	CU_ASSERT_PTR_NULL(strstr(buf, "role object_r"));
+	CU_ASSERT_PTR_NOT_NULL(
+		strstr(buf, "\nuser u roles { user_r sysadm_r }"));
+
+	free(buf);
+	cil_db_destroy(&db);
+}
+
 static const char booleanif_order_cil[] =
 	"(class file (read write))\n"
 	"(classorder (file))\n"
@@ -293,6 +364,11 @@ int cil_policy_add_tests(CU_pSuite suite)
 		CU_cleanup_registry();
 		return CU_get_error();
 	}
+	if (NULL == CU_add_test(suite, "cil_policy_roleattribute_object_r",
+				test_cil_policy_roleattribute_object_r)) {
+		CU_cleanup_registry();
+		return CU_get_error();
+	}
 	if (NULL == CU_add_test(suite, "cil_policy_typeattributes",
 				test_cil_policy_typeattributes)) {
 		CU_cleanup_registry();
-- 
2.56.1

