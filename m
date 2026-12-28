Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.222.169
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798492159;
	b=KyINxE7vd7kx3zMpexr4V31QeAFzd9KKpJ56a7r9N/att7G0xR+NtayXKt2F4kXTdT1y
	 ebRLhIqObDc8MDB8R55aysuzz1aER4GfSBq6NN0inSbBfKI+pcops5bBdp2Ydsm3arsu5
	 Do3mqVUEp0hZnf9KUiaHW3HIAB3fvfswna3JNDGSomdRw7KpKnh3Tn4caZp3bmZmuJEK1
	 ykb3LW21qV6ABkMpOU1NqEWwqlbS5+49+VGaUjuJBapeYAUbt80gkkP0KZVVx07aj+XGH
	 RsAxV1CjodEkQ3K5ZFIX+fzX0g+ttIQ8Vehs6q+vjiZzxFGqc0mw28plp178vbtSdeg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798492159;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=78RvrDLEx5VsSTGRRI8Pr1W3vMqVFVSMbSlNUJ1G75U=;
	b=f25aUCJ3ka7jqHasR0TR/a00wzBor++YKgBc/WvOat2bY9k6CKzbQ5s1YkZpydKAL8U0
	 bL2a6kgO30KSIz7xxuSVDXShwGSQOK55P0L8bITmjKa7IvjQ0ZdnWGowQg3eqAJgRGkAs
	 9MzgTyHKASvc+/T8haeissc1vdUgRSitWGPAI+b6ytN8c8TnfeZbLQs3sFexw905XfpLK
	 e5804D9fEx+DWpszS+evWA5VLOz1FO7DelseMmMQmvEoBMznC/djHuUSk9H4tRWNsgjM8
	 q18KuEHTOSdcuUXPweqH7O9EWfLDEVrC6JwZZH1YGzgTUebX/7nxY2n8gVQ2hxA54hA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="p/BZvLI4";
	arc=none smtp.remote-ip=209.85.222.169
Received: from mail-qk1-f169.google.com (mail-qk1-f169.google.com [209.85.222.169])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9823F606A692
	for <selinux@vger.kernel.org>; Mon, 28 Dec 2026 21:09:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9823F606A692
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=p/BZvLI4
Received: by mail-qk1-f169.google.com with SMTP id af79cd13be357-9528b562a48so671847985a.1
        for <selinux@vger.kernel.org>; Mon, 28 Dec 2026 13:09:18 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798492158; x=1799096958; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=78RvrDLEx5VsSTGRRI8Pr1W3vMqVFVSMbSlNUJ1G75U=;
        b=p/BZvLI4Fd5mpsx34TCMTDWozSIisTmoDZ6r+MyrxjFOoGkyMlPuOm12MqyTh+MKNK
         cFmTrc+thCyaGvo2r7jhZReeb5grVBLeuM6krtzFodjVpG1o4qL8FBR4eOS6M4oZh8uR
         kRTGL3jWCRPMepceAhzuOrzd+GQSr3NSwn41An0V1QDhJ2gBp3Iqc0c3gVxdF0n8sRAG
         bwIxuuk8r/7NPwG7UoyyNBmb8FVA11i+l0wSv3G1ODqeYkf2ACWRscSiwk2mP+dgriGQ
         cHO+5TOkJZY6VWjz6jmqWipsBo7QIfJUcQ57Tt2bklm98zEDcjUV+xrIQ+mNosPUQ7e0
         dyEQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798492158; x=1799096958;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=78RvrDLEx5VsSTGRRI8Pr1W3vMqVFVSMbSlNUJ1G75U=;
        b=B60p9nJEp78dBAzffmfpwsaqztaOnvq2VdfFNiRFizwSyAi4H5vDab+rEayivimk6U
         Y8YidQd+R6RTmHDxa2I9X9L39q6/xiJnlAO6ML1t95kAImmiNf8dym2+7SF1NMtzU7Ap
         jePeYoceY9zgVoSCRNfATEfJzHPxHAM1mgPw0seCKAQqtZ0TriujDtXtUY7t9dPQ5yRc
         ezEVOfCchcRnk+Fd3gyUTd6t9yKVKhWnyLl/uebBPT1nK361WCSWVB3rM5ybyxaBX0MS
         B4elzXFlHTIVONYqOjVdXgH5c/A8gXV0ViKEX9YNfkSsqMPRQrUE9wQv/77k3q90UA1R
         BEXQ==
X-Gm-Message-State: AB4q+uEESj+TYn4jQvPJYgXP9vEeNCCiNugGxurmZcdVHiDOt5xEf/L0
	FV7XgOQvgYaDeQNb+ZbuIiT6BgWtAkNmurvkkO0I0+9T2N+OSNSWitPplGGwCh8n
X-Gm-Gg: AZFdTZcar19gnBNIVDVCksohTR6CkmHZ6GU+Y9fMnUe8ChSyaVaxx9klyuwJUL+xAH8
	YwrJkMQj7u1zA8UGZcq/tCtpNsnF6Y4WatKqlgRqA7nlyj/JYF2N+o4E9sn+TLg+SSci+JGNnX3
	Z7njw++F7zPc2IKnQPjzwm5HNmd1nORDmN8mPYKfPa3o2rUgUSVsLY6tdsBlHI8ioSBmqdT7e60
	Q733xq4RQZHRLlXcdgaAmA/qdlsyq5TG8EbLP0KENb6YhueJ4JBKrIOSjTUaJ0OFyGpiAGwlacN
	G4ZDsabFsAieN7G0oFEwmBbzeSfJINYWyegjqQ8vi69tl0iMA6ayPWr2vlfPl3Jid6f3z2Yv5Xw
	lj7yd6Y2nTHJO/+buZjZzRqVnXTdUP09WJsuk/eYwclVZdghmyw/E8QG/ATMmUvAV724sPDMGze
	anIUXkt9lAvErcaAVBBzehHX2msGYcaQMfDrNzStZMFcj4kHDS6FBZH+pSgtZZqfC5J5iA8Rt4P
	XwAPAlr8wpFpce7SB0tllijKTSIVjFznWaZXitVpid6jnkx44arEec5aqr1ZV7jBhNIhykdK7/9
	RWynNmmxu36So25MOABP8xxBdFBXWsXf1sv4cNeqsKeLte8uTHmyDBaTpRu9N3tTbRyAwKdOJCH
	m5I7K7aj9hJJd29Mi8K7BPGyU6b8AuuSVk2aCWuplCLc+/IMYGWSKb4U0jli/L329X9LWo0DV6f
	L7gKWI3jv8CBHgToWpvGfPpfs1Su0X/8sAJ9lg84+1Ly2k7lDWDKuMo28KplVo7G89vhSBSljyL
	N7w84bc3cISBoFScg==
X-Received: by 2002:a05:620a:408b:b0:949:7bb1:ac5d with SMTP id af79cd13be357-9562b93e290mr3872456285a.38.1798492157739;
        Mon, 28 Dec 2026 13:09:17 -0800 (PST)
Received: from fedora (ec2-52-70-167-183.compute-1.amazonaws.com. [52.70.167.183])
        by smtp.gmail.com with ESMTPSA id af79cd13be357-951df9f7de6sm2206175685a.26.2026.12.28.13.09.17
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 28 Dec 2026 13:09:17 -0800 (PST)
From: Stephen Smalley <stephen.smalley.work@gmail.com>
To: selinux@vger.kernel.org
Cc: plautrba@redhat.com,
	omosnacek@gmail.com,
	jason@perfinion.com,
	jwcart2@gmail.com,
	cathy.hu@suse.com,
	Stephen Smalley <stephen.smalley.work@gmail.com>
Subject: [PATCH 215/423] libsepol/cil: refuse l1 on the right side of a constraint
Date: Mon, 28 Dec 2026 16:02:46 -0500
Message-ID: <20261228210648.3758819-215-stephen.smalley.work@gmail.com>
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

CIL takes l1 as the second operand of a comparison in a constraint and
writes another rule to the policy without a message:

    (mlsconstrain (file (write)) (dom l2 l1))

becomes

    mlsconstrain file { write } l2 dom h2;

The kernel policy has no way to say that the second operand is l1,
as it has none for u1, r1 and t1, which CIL refuses there.  The form
that the documentation gives, (domby l1 l2), is compiled as written.

Refuse l1 there as well, in constrain, mlsconstrain, validatetrans and
mlsvalidatetrans.  A policy that has such a comparison no longer
compiles.

Reference: ANT-2026-HZHPQBZT
Fixes: b19eafb97feb ("Squashed 'libsepol/cil/' content from commit c13ce01")
Signed-off-by: Stephen Smalley <stephen.smalley.work@gmail.com>
---
 libsepol/cil/src/cil_verify.c        |  4 +-
 libsepol/tests/test-cil-constraint.c | 87 ++++++++++++++++++++++++++++
 2 files changed, 89 insertions(+), 2 deletions(-)

diff --git a/libsepol/cil/src/cil_verify.c b/libsepol/cil/src/cil_verify.c
index a721facf0046..ae53870f0777 100644
--- a/libsepol/cil/src/cil_verify.c
+++ b/libsepol/cil/src/cil_verify.c
@@ -298,9 +298,9 @@ int cil_verify_constraint_leaf_expr_syntax(enum cil_flavor l_flavor,
 		}
 	} else {
 		if (r_flavor == CIL_CONS_U1 || r_flavor == CIL_CONS_R1 ||
-		    r_flavor == CIL_CONS_T1) {
+		    r_flavor == CIL_CONS_T1 || r_flavor == CIL_CONS_L1) {
 			cil_log(CIL_ERR,
-				"u1, r1, and t1 are not allowed on the right side\n");
+				"u1, r1, t1, and l1 are not allowed on the right side\n");
 			goto exit;
 		} else if (r_flavor == CIL_CONS_U3 || r_flavor == CIL_CONS_R3 ||
 			   r_flavor == CIL_CONS_T3) {
diff --git a/libsepol/tests/test-cil-constraint.c b/libsepol/tests/test-cil-constraint.c
index b07be44355aa..74a965cf675b 100644
--- a/libsepol/tests/test-cil-constraint.c
+++ b/libsepol/tests/test-cil-constraint.c
@@ -124,8 +124,95 @@ static void test_cil_constraint_no_levels(void)
 	test_exprs("validatetrans file", plain_exprs, 1);
 }
 
+static const char *const l1_right_exprs[] = {
+	"(dom l2 l1)", "(dom l1 l1)",	      "(dom h1 l1)", "(dom h2 l1)",
+	"(eq t1 l1)",  "(not (domby l2 l1))", NULL,
+};
+
+static const char *const level_pair_exprs[] = {
+	"(domby l1 l2)",
+	"(domby l1 h2)",
+	"(domby h1 l2)",
+	"(domby h1 h2)",
+	"(domby l1 h1)",
+	"(domby l2 h2)",
+	NULL,
+};
+
+static char log_buf[1024];
+
+static void capture_log_handler(__attribute__((unused)) int lvl,
+				const char *msg)
+{
+	size_t len = strlen(log_buf);
+
+	snprintf(log_buf + len, sizeof(log_buf) - len, "%s", msg);
+}
+
+static void stderr_log_handler(__attribute__((unused)) int lvl, const char *msg)
+{
+	fprintf(stderr, "%s", msg);
+}
+
+/* Is "(<rule> <expr>)" compiled, whatever it then builds to? */
+static int compile_expr(const char *rule, const char *expr)
+{
+	cil_db_t *db = NULL;
+	char cil[128];
+	int rc;
+
+	snprintf(cil, sizeof(cil), "(%s %s)\n", rule, expr);
+	log_buf[0] = '\0';
+
+	cil_db_init(&db);
+	cil_set_mls(db, mls);
+	cil_set_log_handler(capture_log_handler);
+	rc = cil_add_file(db, "base.cil", base, strlen(base));
+	if (rc == SEPOL_OK)
+		rc = cil_add_file(db, "rule.cil", cil, strlen(cil));
+	if (rc == SEPOL_OK)
+		rc = cil_compile(db);
+	cil_set_log_handler(stderr_log_handler);
+	cil_db_destroy(&db);
+
+	return rc;
+}
+
+/*
+ * The binary policy has no l1 for the right side of a comparison, as it has
+ * no u1, r1 or t1 there: "(dom l2 l1)" must not be taken for "(dom l2 h2)".
+ */
+static void test_cil_constraint_l1_on_right(void)
+{
+	static const char *const rules[] = {
+		"mlsconstrain (file (write))",
+		"constrain (file (write))",
+		"mlsvalidatetrans file",
+		"validatetrans file",
+		NULL,
+	};
+	const char *const *rule, *const *expr;
+
+	for (rule = rules; *rule; rule++) {
+		for (expr = l1_right_exprs; *expr; expr++) {
+			CU_ASSERT_NOT_EQUAL(compile_expr(*rule, *expr),
+					    SEPOL_OK);
+			CU_ASSERT_PTR_NOT_NULL(
+				strstr(log_buf,
+				       "l1 are not allowed on the right side"));
+		}
+		for (expr = level_pair_exprs; *expr; expr++)
+			CU_ASSERT_EQUAL(compile_expr(*rule, *expr), SEPOL_OK);
+	}
+}
+
 int cil_constraint_add_tests(CU_pSuite suite)
 {
+	if (NULL == CU_add_test(suite, "cil_constraint_l1_on_right",
+				test_cil_constraint_l1_on_right)) {
+		CU_cleanup_registry();
+		return CU_get_error();
+	}
 	if (NULL == CU_add_test(suite, "cil_constraint_levels",
 				test_cil_constraint_levels)) {
 		CU_cleanup_registry();
-- 
2.56.1

