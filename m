Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.222.174
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798492127;
	b=1fCBjVuVibUt50PmvFm3N7IcKLtkn7J9AAfLw1m7WK8lr8bgpjddDxV9LHn5ajz7BVWh
	 +I65p1uzIhAauh8SJjiGxk3HfDPInsd+XsQjDZHtEfmBbL7WVXP1v4mSv7wuAHRXheEIi
	 gIsRboXLkW+oCIyDjh4Uhm8zywSkB1NYssDqSoHZJGZOJtBi5MqtI3zOXiMHp9735IwrC
	 9UP7dPr/zMBOH531oYxJkz7am3Jg+fHcSpDvV381CIouejcpEhKRf7BuJdWEoT8S398Om
	 ApxN/lZ8rvL9fLJuwLM1iiYQV8jjHoLkD7fcradzKyGtGTpxOGiKRm7mxQ3pRxxzK7g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798492127;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=M4vwSQvR79TkCFHtnJ8p0zW9oymfM+55LPYHWdGnTIc=;
	b=kucJB1DacUYBe03x6VusLOF7RkcYPT1B9paCAQxdzBvwH0Nk9F4gUT4rQEo/UHEXk84f
	 sOJLJkZ6rYRAor3i8/Jq0ocXYscjluFJSrV57/UK0VssmLE/06NwAtJeG4OGhkDEbZ2is
	 Trf2Srq7xtKqwvBu31V2Pc6VQWmJwe8xEib0OnKn+6kjeN9PxztQ4B61AhPKg9CfZyAzw
	 FfxfsUlEtZ4AMlbvhvW0X4LWSXJWqubEJYXswqQDucbx3KQjxtoJThRzHe/IOQN5VCg6Y
	 hyLtsvdfWD2gDTwphWXOGegQzjIhVe1GUkv4st3BDoBHsxwvpDMA0EtZQicJFGNgPrg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=IrwGxgyo;
	arc=none smtp.remote-ip=209.85.222.174
Received: from mail-qk1-f174.google.com (mail-qk1-f174.google.com [209.85.222.174])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D495B606A68A
	for <selinux@vger.kernel.org>; Mon, 28 Dec 2026 21:08:46 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D495B606A68A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=IrwGxgyo
Received: by mail-qk1-f174.google.com with SMTP id af79cd13be357-951589aea94so579470885a.3
        for <selinux@vger.kernel.org>; Mon, 28 Dec 2026 13:08:46 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798492126; x=1799096926; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=M4vwSQvR79TkCFHtnJ8p0zW9oymfM+55LPYHWdGnTIc=;
        b=IrwGxgyoiGZGWs6gJcRqfCy2Yc6vCHwYGFH/dCN2DSHBT8HQyvrH2M0NFbbllEljAM
         t997v4msM1b8g58ajSSej9Qh3MPVmOgu68FWibvaU1g4r3FqixfYvSq1NouColEDDBlt
         wZly7EmAodyXpicpXL/3i3UDUwhVsNOW+cj0fgPKHS1HcXk0V1dwMQG9Mk/EcVa0r6jB
         hGncv5ia2gYRPY7P7uF6YUx7WOLBMH8P8ifYBhFhTo71cAGnZas7x83Vtn4fnCJ2HWFJ
         h0OK+LOqsudiz0vMkUrjfw6LBsuTM+cDEVQzLeCO58FTt1QLkj8MZ001TMU5hl+7p7OD
         jFQw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798492126; x=1799096926;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=M4vwSQvR79TkCFHtnJ8p0zW9oymfM+55LPYHWdGnTIc=;
        b=MfA04oaSfqf+Kjfbj6tMrA/Y3/wO4HSu8f8VWE9kXTosu6/cwfqmRqh2UkJNdk1UWe
         5pGJ50zLPHB7DvYpxIra1NW0MPHJ7Miu8WWfNzyxoHE1z/BdDt57VSaxJdR3uRWlVESq
         tJrzHZ+VR38+QM59UAO7h7kzLBQh3qwwxVSVo6kMK+aStDSP6H+MXsVrPHqNBLR/hwMa
         QOEvYfVzF5wh2S6teil66Qpv5VIJt68XTjXKB+ZWB8ViBzQQm/q2m1RzDzeRAd6u9OjF
         2qAjMhReBe8puSZmeicoTVdups/XiRu1MQnMa+FdfkNflfR6C33StROMp66m4tBvuEPL
         8bWQ==
X-Gm-Message-State: AB4q+uGeqF0q+vv0qsaXEfFwh+TXxqPqH9QEd3lBc3cw4W52BHVdmRCs
	lBGEWvHKVJFNgly4wQgx+UX2GnR997FbSDxXUZqYt/RBCTLL/7/0uMx7z/a57P3o
X-Gm-Gg: AZFdTZfvoCqKrU5Qb4H6prq0RiLep3wZ0nEBeqovRhoh1GD4ypPyInS22Q3+EqR2wL9
	YH+8ZxuP3chwMEPty9ZCkUKI6lUSIZRdo5fRC/eqwhWy5qiS+fwCo0BoVo2HKjqaco7AN61FL0O
	VRIVxmeaCO1bGKlKm8YX46hsWsfTTnVeOVNM+59DB/gU2hRTv8/iod/UKfbR1q3D9BpalnweHH+
	dXa1NX1Jj2e1HRhXX3Fq55+t4aywZaS9yj5ReK59yFvgrwa3MeSA7xwbptNbSGaJ1y5r+9fx6dA
	0n35Y8jiF051qn69wqhhyuxJSzVWYCjLFdp+GdyK5WljxePG11ZU8rHdOCeniDpzCz/yIjSPQR/
	eY5QcXS+U1+bFmw2HRb36Rx6YpVhUA1PCAVGJI9NEq47t6Dgj8z+xjrCf/cA4sV0TMoGPoWcshs
	5XDjG6uvs20ha5Dfvx7O/hezPk54fFarsY0yJfdZtXxtQEd4UlR/UVH/0/rB+4nhSqmDjCt6U+a
	DqfVZSWoBU7UN9XcsMx0BW+8k2YjET8qH5hkTMVABIhOVkclIaAgwUEc1wWRCqinHW6C8H9+q1y
	ieyXABhO3ym54dZvVmJRvZ3gzY5gawSIa+Qv/egN4wZ/3JeMRQxlqc8CmvcP6Wx2GIXwroSmtI5
	LvhL08xgD3I1wjreT5V9zUbZ+/iK25/ROmczVLZ93cCHbyyw0tQgUXHMaA80z05ptvaPh0fHHa3
	xuvLk77kPVOJEP5f7onul41Aoc1FkYol3VSCXELDabrVBkj77rBVkAd9wO4MJTR1Z75a7X
X-Received: by 2002:a05:620a:31a8:b0:947:3673:f902 with SMTP id af79cd13be357-9562cca5859mr3537313485a.55.1798492125954;
        Mon, 28 Dec 2026 13:08:45 -0800 (PST)
Received: from fedora (ec2-52-70-167-183.compute-1.amazonaws.com. [52.70.167.183])
        by smtp.gmail.com with ESMTPSA id af79cd13be357-951df9f7de6sm2206175685a.26.2026.12.28.13.08.45
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 28 Dec 2026 13:08:45 -0800 (PST)
From: Stephen Smalley <stephen.smalley.work@gmail.com>
To: selinux@vger.kernel.org
Cc: plautrba@redhat.com,
	omosnacek@gmail.com,
	jason@perfinion.com,
	jwcart2@gmail.com,
	cathy.hu@suse.com,
	Stephen Smalley <stephen.smalley.work@gmail.com>
Subject: [PATCH 161/423] libsepol/cil: write the types of every type attribute to policy.conf
Date: Mon, 28 Dec 2026 16:01:52 -0500
Message-ID: <20261228210648.3758819-161-stephen.smalley.work@gmail.com>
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

secil2conf declares every type attribute and names it in the rules,
but only writes the types of the attributes that the binary policy
keeps.  An attribute that the binary policy expands, such as one that
is only used with self, has no types in policy.conf.  For

    (typeattribute domain)
    (typeattributeset domain (app_t daemon_t))
    (allow domain self (file (read)))

secilc builds a policy with

    allow app_t self:file { read };
    allow daemon_t self:file { read };

and the policy that checkpolicy builds from the policy.conf has
neither rule, without a message.  The same holds for the other rules
on such an attribute, a neverallow rule among them.

Write the types of all attributes, as is done for the role attributes.

Reference: ANT-2026-HNPGTTY0
Fixes: 3fe4499f7d55 ("libsepol/cil: Add ability to write policy.conf file from CIL AST")
Signed-off-by: Stephen Smalley <stephen.smalley.work@gmail.com>
---
 libsepol/cil/src/cil_policy.c    |  2 -
 libsepol/tests/test-cil-policy.c | 99 ++++++++++++++++++++++++++++++++
 2 files changed, 99 insertions(+), 2 deletions(-)

diff --git a/libsepol/cil/src/cil_policy.c b/libsepol/cil/src/cil_policy.c
index 30d9301d4b49..48f028038604 100644
--- a/libsepol/cil/src/cil_policy.c
+++ b/libsepol/cil/src/cil_policy.c
@@ -1130,8 +1130,6 @@ static void cil_typeattributes_to_policy(FILE *out, struct cil_list *types,
 		type = i1->data;
 		cil_list_for_each(i2, attributes) {
 			attribute = i2->data;
-			if (!attribute->keep)
-				continue;
 			if (ebitmap_get_bit(attribute->types, type->value)) {
 				if (first) {
 					fprintf(out, "typeattribute %s %s",
diff --git a/libsepol/tests/test-cil-policy.c b/libsepol/tests/test-cil-policy.c
index da48313baec9..e5ccc55bbe56 100644
--- a/libsepol/tests/test-cil-policy.c
+++ b/libsepol/tests/test-cil-policy.c
@@ -101,6 +101,100 @@ static void test_cil_policy_genfscon_file_type(void)
 	cil_db_destroy(&db);
 }
 
+/*
+ * The attributes below are all ones the binary policy writer expands instead
+ * of keeping: used only as the source of a "self" rule, marked with
+ * expandtypeattribute, generated and used only in a neverallow rule, and not
+ * used at all.
+ */
+static const char attr_policy[] =
+	"(class file (read write))\n"
+	"(classorder (file))\n"
+	"(sid kernel)\n"
+	"(sidorder (kernel))\n"
+	"(sensitivity s0)\n"
+	"(sensitivityorder (s0))\n"
+	"(user sys_u)\n"
+	"(role sys_r)\n"
+	"(type kern_t)\n"
+	"(roletype sys_r kern_t)\n"
+	"(userrole sys_u sys_r)\n"
+	"(userlevel sys_u (s0))\n"
+	"(userrange sys_u ((s0) (s0)))\n"
+	"(sidcontext kernel (sys_u sys_r kern_t ((s0) (s0))))\n"
+	"(type app_t)\n"
+	"(type daemon_t)\n"
+	"(type secret_t)\n"
+	"(typeattribute self_attr)\n"
+	"(typeattributeset self_attr (app_t daemon_t))\n"
+	"(allow self_attr self (file (read)))\n"
+	"(typeattribute expand_attr)\n"
+	"(typeattributeset expand_attr (app_t))\n"
+	"(expandtypeattribute (expand_attr) true)\n"
+	"(neverallow expand_attr secret_t (file (write)))\n"
+	"(typeattribute test_typeattr_1)\n"
+	"(typeattributeset test_typeattr_1 (not (secret_t kern_t)))\n"
+	"(neverallow test_typeattr_1 secret_t (file (read)))\n"
+	"(typeattribute unused_attr)\n"
+	"(typeattributeset unused_attr (secret_t))\n";
+
+/*
+ * policy.conf declares every type attribute and names it in the rules, so
+ * the members of every attribute must be written as well; otherwise the
+ * rules on an attribute that the binary policy writer would have expanded
+ * apply to no type at all.
+ */
+static void test_cil_policy_typeattributes(void)
+{
+	static const char *const expected[] = {
+		"attribute self_attr;\n",
+		"attribute expand_attr;\n",
+		"attribute test_typeattr_1;\n",
+		"attribute unused_attr;\n",
+		"allow self_attr self : file { read };\n",
+		"neverallow expand_attr secret_t : file { write };\n",
+		"neverallow test_typeattr_1 secret_t : file { read };\n",
+		"typeattribute app_t self_attr, expand_attr, test_typeattr_1;\n",
+		"typeattribute daemon_t self_attr, test_typeattr_1;\n",
+		"typeattribute secret_t unused_attr;\n",
+	};
+	struct cil_db *db = NULL;
+	char *buf = NULL;
+	size_t len = 0;
+	unsigned int i;
+	FILE *out;
+
+	cil_db_init(&db);
+	CU_ASSERT_PTR_NOT_NULL_FATAL(db);
+	cil_set_mls(db, mls);
+	/* as secil2conf does */
+	cil_set_attrs_expand_generated(db, 0);
+	cil_set_attrs_expand_size(db, 0);
+
+	CU_ASSERT_FATAL(cil_add_file(db, "attr_policy.cil", attr_policy,
+				     strlen(attr_policy)) == SEPOL_OK);
+	CU_ASSERT_FATAL(cil_compile(db) == SEPOL_OK);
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
+	/* kern_t is in no attribute */
+	CU_ASSERT_PTR_NULL(strstr(buf, "typeattribute kern_t "));
+
+	free(buf);
+	cil_db_destroy(&db);
+}
+
 static const char booleanif_order_cil[] =
 	"(class file (read write))\n"
 	"(classorder (file))\n"
@@ -199,6 +293,11 @@ int cil_policy_add_tests(CU_pSuite suite)
 		CU_cleanup_registry();
 		return CU_get_error();
 	}
+	if (NULL == CU_add_test(suite, "cil_policy_typeattributes",
+				test_cil_policy_typeattributes)) {
+		CU_cleanup_registry();
+		return CU_get_error();
+	}
 	if (NULL == CU_add_test(suite, "cil_policy_genfscon_file_type",
 				test_cil_policy_genfscon_file_type)) {
 		CU_cleanup_registry();
-- 
2.56.1

