Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.219.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798492128;
	b=BFri7Umb7LcTHkc6FWG5H8lx+qN+aUah7Y0iGh3lpk/q3hFQUyRngboK8k3SRtyShXwY
	 wLBprvXusHk3twU5xvvVn9EDXOaKintcZej2M9tjezRs/LRVy1baVhG0/JXlMe1bGxqk8
	 n8soqgkxSbx2YyqL84JNfp+WzGktV/4/i6gWs6IbMuF4O2rd0HGsiXaKSt3f8yvc5Noij
	 IoOTpRb5WrniHULRc1f6mbwWCmbWCUp/pH8FEEVNAPKyEps7b+voaxkDJmIg3zC3h1vCS
	 MGRK+hFLL3ZTce2XVA2zF2qAr5XZzsw+u658+u5YZFnRZ3rCootG4j7K2PvA69Yuqkw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798492128;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=3Yn+3KSaGcc3sitR24mIHzeJPnnijr0VE+WoSQjcWaw=;
	b=ER4ZCGwaLHn8h3emNTp2JjqUTPnk1qIPhX7pBByP/w17P7ufvr9p4tYSLxB0EeR7RmOM
	 0MldWSKuxAiZ67fr0lLaKGjWmEPXK1g6LkO1kjSjPvP8TEUO9Bc45t6nmW07G5w108eDL
	 cnK2ExV/yL57yeDf2b7O+TUtaJO8llPSExH9NRAILxJlb95mdSpq3a7ltwm5SXuLDfo0+
	 FH4SRIUKpyH/wlKnyNM/g62T/SncUpNpYrPQ3ALAHlvXhdKh9p0TChv6gCqqvYI5WcySc
	 QgfzOx/2lNXMLvpA4CSb2ARZEbgFn1cI5BeprElJvhNwv/GTMHf5il7tizSqcQkAB8A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=M5ZCCX8F;
	arc=none smtp.remote-ip=209.85.219.46
Received: from mail-qv1-f46.google.com (mail-qv1-f46.google.com [209.85.219.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0F714606A68E
	for <selinux@vger.kernel.org>; Mon, 28 Dec 2026 21:08:47 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0F714606A68E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=M5ZCCX8F
Received: by mail-qv1-f46.google.com with SMTP id 6a1803df08f44-91f0274f88cso73082676d6.0
        for <selinux@vger.kernel.org>; Mon, 28 Dec 2026 13:08:47 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798492127; x=1799096927; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=3Yn+3KSaGcc3sitR24mIHzeJPnnijr0VE+WoSQjcWaw=;
        b=M5ZCCX8FgCsPHiTBaqZD+cwH/3eP9QUMVEgkFKOA+xSWfg2dKg7xKo9P3V3szjRk6L
         1yVQgdzYXe0oK5rAEXGmiEmAh3MmcK4c106+1d/7OdLgpVCGaawA9EBjxdhbtznei7aN
         XYBkHiA70z5gN7vK/U5VQ4WDJ1MLlZsmSSlor+1cm3YMMq4dCESw7it8s+UHFshL9FBq
         63KWvT2KS6WRV7XicnGIbPNOpwguo5EwZLgjkZ/7hl7iOWny6uWSR3ZTQOTXNaxUuY+5
         2y7NikheGbyXgmIY6orO4Is1Vie+Gfki+wd+LfsZ/qhaQSJtDmoKGnB50/KksvC4l/fU
         7rsw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798492127; x=1799096927;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=3Yn+3KSaGcc3sitR24mIHzeJPnnijr0VE+WoSQjcWaw=;
        b=zxAWZQL/i98xi/BX6BXSoEd+SlmIWRASVKLzji1Omv1gz8sV2/79wsliVLV0B26Upi
         9JGQ522jWDwQAEg4Xi6ywBwbb38MMh6Odp8rAyfNLbwxM0F3xCDtzGll6yb4vUMrNj7D
         UfK6ZopFNzayRqvJCJqnqd76VkpSwwBkLwTghK4iCjThmmUKVgdmCkyhyIvJIKWs2Ov7
         CiXOHZKD/kB6FEwduHqPJDAyORDTrMsAWh2CagG2av/PdvwFEYyKo8UonVXEBB90BN9b
         L5vfrqE5yHXfViU0u9FBUGNPoUvJ0lxIrNMfrbDxJ6DxaXFG/snZrdbxqoUIKWy2nJPv
         vjVA==
X-Gm-Message-State: AB4q+uHEiHsobaql0i+0BPEtEdRUwKxbUNO8drBlcKp33YHkBOUPPt0j
	0WtxnCDuLCuTUhOIORQWFAdEPHMhmTfPHZcdcDy9dd6gChYv0ZFqvt3g+P96dITy
X-Gm-Gg: AZFdTZdXeyVM7Ay1meqo0KjOraqasJpERJ4Iu14bXpJ8pXyXqMY8giN/dJRED5E0ix1
	Ewnn/9AHTZ2WEABbGBcbcv+9Y/avwJ+dWSUxS7+2Lk9UWaN8OUPVaZVXreULmw4Yko2jBHLqtZo
	RXxMRC5/OYSMN5p3omRvMaEqKZ0EDq+P0JQS/6FD428/oS0JQYaaM3vQRllRyJTBXFUnZ116qJi
	B2MS+Phjb+rR3HoYDPP0Rqr3qx/WDlhiD2WRdpu7s6ZxBuv80fYx++OwxEt/GWsi0iyDDdM+fFd
	bY4VhBnek+JYsqnuciAo7h1JMFfZ6fIzXYmoZ0lk4dw8FRy9J0aSoLeLGLsDUbadKLpYGMT2JAX
	/7wICax9tFmtxlA9IKyQHmghhHkJ9aNHKRZ3AyG14o+klXx+8AV3Sqnp2ppIYTp1X/3u09j186S
	4hXIm99tLS2hldv49r7kuFXvxC82HLJSoL9CwzImjfZs4IXUhkalHIGjC6dYyKQK1XfsKwG/dxA
	2fvGcU7o0hBXG++sRLH5/D9sR5oQQhcW5bLvQN5XW8aaApobRqsvv70iriheDZPJhSqJf3sdguc
	K++xSbaQ7ysp2aoVeXYlL1eykgw4Z6Zr76ldh5sWfqLlPGjoA8R2OYQl5F0DmMMMQYKCpI/c6j5
	lVcarUxNCHCaqKKQvOOFdWH8alWEVZNVmBVeidR0B1lxJNNYzkyPan+Fkr7SFnj/XbMJiPvBrQL
	Pu1TN4zRGh9xfoRI9M5QOiM8vwxiZ3Yp9miJwZbMaZpeENNOYiBoYZSI8M3YsOvIjomrzNVg==
X-Received: by 2002:a05:620a:5413:20b0:949:a03c:a6fe with SMTP id af79cd13be357-9562c6ca0a2mr2631898185a.61.1798492127034;
        Mon, 28 Dec 2026 13:08:47 -0800 (PST)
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
Subject: [PATCH 163/423] libsepol/cil: write a type transition with the name "*" without a name
Date: Mon, 28 Dec 2026 16:01:54 -0500
Message-ID: <20261228210648.3758819-163-stephen.smalley.work@gmail.com>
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

A macro that takes the name of a type transition as a parameter is
called with "*" for a transition without a name:

    (macro tmp_file ((type DOMAIN) (name NAME) (type FILE))
        (typetransition DOMAIN tmp_t file NAME FILE))
    (call tmp_file (daemon_t "*" daemon_tmp_t))

secilc builds a type transition without a name from it.  secil2conf
writes

    type_transition daemon_t tmp_t : file daemon_tmp_t "*";

which is a transition for a file that is named "*", so that the policy
built from the policy.conf has no transition for the other files that
daemon_t creates.

Write the rule without a name.

Reference: ANT-2026-67YR58BD
Fixes: 3fe4499f7d55 ("libsepol/cil: Add ability to write policy.conf file from CIL AST")
Signed-off-by: Stephen Smalley <stephen.smalley.work@gmail.com>
---
 libsepol/cil/src/cil_policy.c    |  7 +++
 libsepol/tests/test-cil-policy.c | 81 ++++++++++++++++++++++++++++++++
 2 files changed, 88 insertions(+)

diff --git a/libsepol/cil/src/cil_policy.c b/libsepol/cil/src/cil_policy.c
index 46751f35454d..782e4680b4b5 100644
--- a/libsepol/cil/src/cil_policy.c
+++ b/libsepol/cil/src/cil_policy.c
@@ -1391,6 +1391,13 @@ cil_nametypetransition_to_policy(FILE *out,
 
 	class_list = cil_expand_class(trans->obj);
 	cil_list_for_each(i1, class_list) {
+		/* The name "*" stands for no name */
+		if (name->fqn == CIL_KEY_STAR) {
+			fprintf(out, "type_transition %s %s : %s %s;\n",
+				src->fqn, tgt->fqn, DATUM(i1->data)->fqn,
+				res->fqn);
+			continue;
+		}
 		fprintf(out, "type_transition %s %s : %s %s \"%s\";\n",
 			src->fqn, tgt->fqn, DATUM(i1->data)->fqn, res->fqn,
 			name->fqn);
diff --git a/libsepol/tests/test-cil-policy.c b/libsepol/tests/test-cil-policy.c
index 1940d294c1bc..b3ed209f8a04 100644
--- a/libsepol/tests/test-cil-policy.c
+++ b/libsepol/tests/test-cil-policy.c
@@ -357,8 +357,89 @@ static void test_cil_policy_booleanif_block_order(void)
 	cil_db_destroy(&db);
 }
 
+static const char star_name_cil[] =
+	"(class file (create read))\n"
+	"(classorder (file))\n"
+	"(sid kernel)\n"
+	"(sidorder (kernel))\n"
+	"(sensitivity s0)\n"
+	"(sensitivityorder (s0))\n"
+	"(user u)\n"
+	"(role r)\n"
+	"(userrole u r)\n"
+	"(userlevel u (s0))\n"
+	"(userrange u ((s0) (s0)))\n"
+	"(type daemon_t)\n"
+	"(type daemon_tmp_t)\n"
+	"(type cond_t)\n"
+	"(type cond_tmp_t)\n"
+	"(type app_t)\n"
+	"(type app_tmp_t)\n"
+	"(type tmp_t)\n"
+	"(roletype r daemon_t)\n"
+	"(sidcontext kernel (u r daemon_t ((s0) (s0))))\n"
+	"(allow daemon_t tmp_t (file (create read)))\n"
+	"(boolean cond_b true)\n"
+	"(macro tmp_file ((type DOMAIN) (name NAME) (type FILE))\n"
+	"    (typetransition DOMAIN tmp_t file NAME FILE))\n"
+	"(call tmp_file (daemon_t \"*\" daemon_tmp_t))\n"
+	"(booleanif cond_b\n"
+	"    (true (call tmp_file (cond_t \"*\" cond_tmp_t))))\n"
+	"(call tmp_file (app_t \"db\" app_tmp_t))\n";
+
+/*
+ * A macro that takes the name of a type transition as a parameter is
+ * called with "*" for a transition without a name.
+ */
+static void test_cil_policy_typetransition_star_name(void)
+{
+	static const char *const expected[] = {
+		"\ntype_transition daemon_t tmp_t : file daemon_tmp_t;\n",
+		"\ntype_transition cond_t tmp_t : file cond_tmp_t;\n",
+		"\ntype_transition app_t tmp_t : file app_tmp_t \"db\";\n",
+	};
+	struct cil_db *db = NULL;
+	char *buf = NULL;
+	size_t len = 0;
+	size_t i;
+	FILE *out;
+
+	cil_db_init(&db);
+	cil_set_mls(db, mls);
+
+	if (cil_add_file(db, "star_name.cil", star_name_cil,
+			 strlen(star_name_cil)) != SEPOL_OK)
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
+	for (i = 0; i < sizeof(expected) / sizeof(expected[0]); i++) {
+		if (strstr(buf, expected[i]) == NULL) {
+			CU_FAIL("statement missing from policy.conf");
+			fprintf(stderr, "\n<expected: '''%s'''>\n",
+				expected[i]);
+		}
+	}
+	CU_ASSERT_PTR_NULL(strstr(buf, "\"*\""));
+
+	free(buf);
+	cil_db_destroy(&db);
+}
+
 int cil_policy_add_tests(CU_pSuite suite)
 {
+	if (NULL == CU_add_test(suite, "cil_policy_typetransition_star_name",
+				test_cil_policy_typetransition_star_name)) {
+		CU_cleanup_registry();
+		return CU_get_error();
+	}
 	if (NULL == CU_add_test(suite, "cil_policy_booleanif_block_order",
 				test_cil_policy_booleanif_block_order)) {
 		CU_cleanup_registry();
-- 
2.56.1

