Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.222.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798492136;
	b=Fle6cA+FMwXH1pW7n6e+SwpBZimAHjDopDE5dg2PB3apSphFBHBsFkYYxFmpvYWY015c
	 6ToNMldXadnBn+karNluJXdYGV/HEFm1ZvVjdMlqbvnKJwWMt06RLjlmfmxY+3N1bkDC9
	 Ip/BTvgXbvbuycR7znXj1+jOsB8qtdFQdQX6fj8GQZrfnScO98Oq+u0GAdCHSehxOIqU0
	 TnRVXx52iwOBgv+FklIBTEJ0cjjIr/aC9aVjoDhjZaNQk9dpvxEpvxWE7oCPRM3e4TV8Y
	 I0pAwa+VqNmlrOTWcGeca/XCGcUinqjT+w31gqpdQ+01kIRtEhrye1R/J6NwHJQ46Uw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798492136;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=l5Uo7F0mn/L/h0BQwpjdhZMeVrzezATTQk4cqDbHJys=;
	b=IgbzaSHd4lnnug3/ee0kSE7ZwYwLPDYclWEKSuEFsvPn0490bzNWsinH2a55TLY6mRfd
	 PrZHJXIT9tXcAfNC019KrY4yaD+JLPDXRgTmvBGl3cs+NifJ18uTtoelFsPO1U1ik2mhh
	 fJv6QCetvB0GyCkHKy2G5SnBTy0MJHYh1y+JmmzB4oFa5ZCjUL48Ss6Iin0pRj9VXgyRR
	 73OqoV4onzNEsMk2eeSs6D7vlKKo8hqKpzaGaxSLlFmYPyGIt1edpUkXMSKLe7v3zo8hm
	 DM+AOfBT8vfW2CTURZyIT2Bsn4WulTWF7vdw1XTvBuLZt7Ckzxgd68e16W3sSh+0ggg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=jJDf35uD;
	arc=none smtp.remote-ip=209.85.222.172
Received: from mail-qk1-f172.google.com (mail-qk1-f172.google.com [209.85.222.172])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6C253606A68E
	for <selinux@vger.kernel.org>; Mon, 28 Dec 2026 21:08:56 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6C253606A68E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=jJDf35uD
Received: by mail-qk1-f172.google.com with SMTP id af79cd13be357-96409406075so169594285a.3
        for <selinux@vger.kernel.org>; Mon, 28 Dec 2026 13:08:56 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798492135; x=1799096935; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=l5Uo7F0mn/L/h0BQwpjdhZMeVrzezATTQk4cqDbHJys=;
        b=jJDf35uDiKIpR8oRiyNBnhhtgmOo8R12Pjiz6bYKo446/oF2MhnGwsbYVAynAYRx6s
         9rmz1otf30xiX9dEcwLVJMsjBzUUokLuROUgYSle5pwRTdOXMC/Dbd3ao41in8fQW4ZV
         YiuArOsxAEyq/tn6KkPM2h6yDUi9aqMsHpQ8a/QTF4GeR0l+TsngB9Ttq2a2Nb/3Sc+f
         sVhuMBsbwivremscCj8x7ZNCSpZj8lgg2KJ3S4H7pPWJEyGcsSQ5sKEor6JfaifOMCDS
         qkKmhRQJpPd9QVYEPhBbng3Qv7WuXXZ2TihZi3sszIMPYK/M+isR46pQX2V5uN/KBpRX
         WKKg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798492135; x=1799096935;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=l5Uo7F0mn/L/h0BQwpjdhZMeVrzezATTQk4cqDbHJys=;
        b=CY7OAc+XXqGYFRRlZWZa8JOcyBUT+UVFhnGE5gvp1tUhQKr0Mvvr3jfD34lgBeQwfo
         XpccV4Qd1m9OrrRDE3LCYbfEdElWkp1GAEf+uI8u/uM/knyWDzE/jpDhnOpQXShuBzLd
         rJtOa75O3Q5ZkUzanh61HLcXUnU9JevxSE+ME4znMG9LCJgKbeKyUhXFMjG1zKxmbCuy
         1cx8knktdAl0ry4ON/XK3b1y/85nh7CoNk+9zMwIIpAz5GDLFoVZ6sMnDzQfvUaKhWlu
         4OtmzVKHAoZl5Sbk17kVBj05BQrJfFy4dits7j7B7y686NC1nvQbW4/WndQxOSufjhze
         gW4w==
X-Gm-Message-State: AB4q+uHkjV264i9R67DOKRN0VqsOkjjaDySMH7d3ckZJpPq5URkU6nx0
	8aEQp0/dDwMcxcJG0w+8SYBBQz2eTDiXF5zJMasKGCexR/85vrei3JKuH8P2NFa6
X-Gm-Gg: AZFdTZdWTlw8SdqPqC+4xPi3kIfxWfIVz77Wo+V4skxKUmHcz67iKst3WgRFkfWf+Q2
	bzbDdBnha9ZZA7TB/5k3cMO8VGToAw+J4T24pkQrsL7cgZcz3UI9rCwRkuAHxQjoPQYYuv3u8JV
	IKBi55O7LWy9z4+swBovsLmFnKWRtfajuYBg2biIFRpfayvWgNl4Fi7QHLVgQJLmh8cBs9Zmdtp
	afy0ttQAVCOuUJTiczYRFQrIUNAXkq3wTkhrd7lSdDxiJqAFyRMYDF9ObyC7YxdAphIpBIEbz/F
	4o6D1+AEqZZKQYmpFJe6UVf+nr8bygw+N89AYP8wb6vLr9U2h9cHwy77atbekEHNNTCrRajt5gw
	LgcFSha5/RXEsf7d+rOI4zkVCXUCc1dXIWRWYIf/WbnQsdwF620m5iVubCJIpnR2Fkd5uODt4SD
	mapCNIKSd2qKDFMc/cABhPLRg8ZTB7LTf/6F+7Z8jzI+gB1fCnvFycmOld/sdSq7pw3o1It5vXs
	xOkoTQ7RthluHcmVj04SbKd/UfkHYmf87tWqgSeMozdXau3wr07Lf243/xQYvMFHx7SijGnPiuv
	93lN++1riqfexiz3FlAyQdF14qkvMt96CSvFoGoIl0a0NSABHHVza7CbNpl9PBnJVz8pgJ8LCWr
	+5pr4fOu2MYG+5Du2y921su1ILobuyl09zilS03QuF2AK77JdXVD0rBTDQidefPQ/AWdwdOBRvt
	Auz8/2onHSxiWEktJPSS6zySPj8m+zt07lWIl2OIlep+OwT0EsZl6e/c0Qv1DxRGY5lQG/
X-Received: by 2002:a05:620a:454f:b0:94a:d25c:ac3e with SMTP id af79cd13be357-9562c0041d4mr3723442685a.83.1798492135425;
        Mon, 28 Dec 2026 13:08:55 -0800 (PST)
Received: from fedora (ec2-52-70-167-183.compute-1.amazonaws.com. [52.70.167.183])
        by smtp.gmail.com with ESMTPSA id af79cd13be357-951df9f7de6sm2206175685a.26.2026.12.28.13.08.54
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 28 Dec 2026 13:08:55 -0800 (PST)
From: Stephen Smalley <stephen.smalley.work@gmail.com>
To: selinux@vger.kernel.org
Cc: plautrba@redhat.com,
	omosnacek@gmail.com,
	jason@perfinion.com,
	jwcart2@gmail.com,
	cathy.hu@suse.com,
	Stephen Smalley <stephen.smalley.work@gmail.com>
Subject: [PATCH 177/423] libsepol/cil: check the values of ibpkeycon, ibendportcon and Xen ranges
Date: Mon, 28 Dec 2026 16:02:08 -0500
Message-ID: <20261228210648.3758819-177-stephen.smalley.work@gmail.com>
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

secilc compiles statements with values that the binary policy cannot
hold, without a message:

    (ibpkeycon fe80:: 65537 CTX)       is stored as pkey 1
    (ibendportcon mlx5_0 257 CTX)      is stored as port 1

and others to a policy that libsepol refuses to read, with "Invalid
ocontext" and no word about the statement:

    (ibpkeycon fe80:: (5 4) CTX)
    (ibendportcon mlx5_0 0 CTX)
    (iomemcon (0xfebff 0xfebe0) CTX)
    (ioportcon (0x3ff 0x3f8) CTX)

The pkey and the port are read as 32 bit numbers and stored in 16 and
8 bits, and none of the four statements has its values checked, as
those of portcon and pirqcon are.

Refuse a pkey above 0xffff, a port outside of 1-255, and a range
whose end is below its start, as checkpolicy does.

Fixes: e564f7b5bd51 ("libsepol: Add Infiniband Pkey handling to CIL")
Fixes: 28663ff13555 ("libsepol: Add IB end port handling to CIL")
Reference: ANT-2026-TD35ZAGW
Signed-off-by: Stephen Smalley <stephen.smalley.work@gmail.com>
---
 libsepol/cil/src/cil_build_ast.c     |  31 ++++
 libsepol/tests/libsepol-tests.c      |   2 +
 libsepol/tests/test-cil-ocon-range.c | 225 +++++++++++++++++++++++++++
 libsepol/tests/test-cil-ocon-range.h |  10 ++
 4 files changed, 268 insertions(+)
 create mode 100644 libsepol/tests/test-cil-ocon-range.c
 create mode 100644 libsepol/tests/test-cil-ocon-range.h

diff --git a/libsepol/cil/src/cil_build_ast.c b/libsepol/cil/src/cil_build_ast.c
index 945b6e98a2a6..c7c42c076068 100644
--- a/libsepol/cil/src/cil_build_ast.c
+++ b/libsepol/cil/src/cil_build_ast.c
@@ -28,6 +28,7 @@
  */
 
 #include <stdlib.h>
+#include <inttypes.h>
 #include <stdio.h>
 #include <string.h>
 #include <ctype.h>
@@ -4366,6 +4367,14 @@ int cil_gen_ibpkeycon(__attribute__((unused)) struct cil_db *db,
 		ibpkeycon->pkey_high = ibpkeycon->pkey_low;
 	}
 
+	if (ibpkeycon->pkey_low > ibpkeycon->pkey_high ||
+	    ibpkeycon->pkey_high > 0xffff) {
+		cil_log(CIL_ERR, "Invalid ibpkey range %u-%u\n",
+			ibpkeycon->pkey_low, ibpkeycon->pkey_high);
+		rc = SEPOL_ERR;
+		goto exit;
+	}
+
 	if (!parse_current->next->next->next->cl_head) {
 		ibpkeycon->context_str = parse_current->next->next->next->data;
 	} else {
@@ -4854,6 +4863,13 @@ int cil_gen_ibendportcon(__attribute__((unused)) struct cil_db *db,
 		goto exit;
 	}
 
+	if (ibendportcon->port == 0 || ibendportcon->port > 0xff) {
+		cil_log(CIL_ERR, "Invalid ibendport port %u\n",
+			ibendportcon->port);
+		rc = SEPOL_ERR;
+		goto exit;
+	}
+
 	if (!parse_current->next->next->next->cl_head) {
 		ibendportcon->context_str =
 			parse_current->next->next->next->data;
@@ -5009,6 +5025,14 @@ int cil_gen_iomemcon(struct cil_db *db, struct cil_tree_node *parse_current,
 		iomemcon->iomem_high = iomemcon->iomem_low;
 	}
 
+	if (iomemcon->iomem_low > iomemcon->iomem_high) {
+		cil_log(CIL_ERR,
+			"Invalid iomem range 0x%" PRIx64 "-0x%" PRIx64 "\n",
+			iomemcon->iomem_low, iomemcon->iomem_high);
+		rc = SEPOL_ERR;
+		goto exit;
+	}
+
 	if (parse_current->next->next->cl_head == NULL) {
 		iomemcon->context_str = parse_current->next->next->data;
 	} else {
@@ -5098,6 +5122,13 @@ int cil_gen_ioportcon(struct cil_db *db, struct cil_tree_node *parse_current,
 		ioportcon->ioport_high = ioportcon->ioport_low;
 	}
 
+	if (ioportcon->ioport_low > ioportcon->ioport_high) {
+		cil_log(CIL_ERR, "Invalid ioport range 0x%x-0x%x\n",
+			ioportcon->ioport_low, ioportcon->ioport_high);
+		rc = SEPOL_ERR;
+		goto exit;
+	}
+
 	if (parse_current->next->next->cl_head == NULL) {
 		ioportcon->context_str = parse_current->next->next->data;
 	} else {
diff --git a/libsepol/tests/libsepol-tests.c b/libsepol/tests/libsepol-tests.c
index 70b23aa29fed..a1b1a1b5c4ab 100644
--- a/libsepol/tests/libsepol-tests.c
+++ b/libsepol/tests/libsepol-tests.c
@@ -64,6 +64,7 @@
 #include "test-kernel-to-cil-cond.h"
 #include "test-cil-empty-cats.h"
 #include "test-cil-permx-classmap.h"
+#include "test-cil-ocon-range.h"
 #include "test-cil-validatetrans.h"
 #include "test-cil-filecon-any.h"
 #include "test-cil-write-ast-classorder.h"
@@ -159,6 +160,7 @@ static bool do_tests(int interactive, int verbose)
 	DECLARE_SUITE(kernel_to_cil_cond);
 	DECLARE_SUITE(cil_empty_cats);
 	DECLARE_SUITE(cil_permx_classmap);
+	DECLARE_SUITE(cil_ocon_range);
 	DECLARE_SUITE(cil_validatetrans);
 	DECLARE_SUITE(cil_filecon_any);
 	DECLARE_SUITE(cil_write_ast_classorder);
diff --git a/libsepol/tests/test-cil-ocon-range.c b/libsepol/tests/test-cil-ocon-range.c
new file mode 100644
index 000000000000..4b9511a80e1d
--- /dev/null
+++ b/libsepol/tests/test-cil-ocon-range.c
@@ -0,0 +1,225 @@
+#include "test-cil-ocon-range.h"
+
+#include <sepol/cil/cil.h>
+#include <sepol/errcodes.h>
+#include <sepol/policydb/policydb.h>
+
+#include <stdio.h>
+#include <string.h>
+
+extern int mls;
+
+static const char *const base_policy =
+	"(class file (read)) (classorder (file)) "
+	"(sid kernel) (sidorder (kernel)) "
+	"(category c0) (categoryorder (c0)) "
+	"(sensitivity s0) (sensitivityorder (s0)) "
+	"(sensitivitycategory s0 (c0)) "
+	"(user u) (role r) (type t) "
+	"(userrole u r) (roletype r t) "
+	"(userlevel u (s0)) (userrange u ((s0) (s0))) "
+	"(sidcontext kernel (u r t ((s0) (s0)))) "
+	"(allow t self (file (read))) ";
+
+static char messages[1024];
+static int capture;
+static int xen;
+
+/* Collect the compiler messages of this suite, pass on all others. */
+static void log_handler(__attribute__((unused)) int lvl, const char *msg)
+{
+	size_t len = strlen(messages);
+
+	if (!capture) {
+		fprintf(stderr, "%s", msg);
+		return;
+	}
+
+	snprintf(messages + len, sizeof(messages) - len, "%s", msg);
+}
+
+int cil_ocon_range_test_init(void)
+{
+	cil_set_log_handler(log_handler);
+	return 0;
+}
+
+int cil_ocon_range_test_cleanup(void)
+{
+	return 0;
+}
+
+/*
+ * Compile the base policy plus one "(<rule> <value> <context>)" statement.
+ * Returns the binary policy, or NULL if the statement was refused.
+ */
+static sepol_policydb_t *compile_policy(const char *rule, const char *value)
+{
+	char text[1024];
+	cil_db_t *db;
+	sepol_policydb_t *pdb = NULL;
+	int n;
+
+	n = snprintf(text, sizeof(text), "%s(%s %s (u r t ((s0) (s0))))",
+		     base_policy, rule, value);
+	CU_ASSERT_FATAL(n > 0 && (size_t)n < sizeof(text));
+
+	messages[0] = '\0';
+	capture = 1;
+	cil_db_init(&db);
+	cil_set_mls(db, mls);
+	if (xen)
+		cil_set_target_platform(db, SEPOL_TARGET_XEN);
+	if (cil_add_file(db, "test.cil", text, (size_t)n) != SEPOL_OK ||
+	    cil_compile(db) != SEPOL_OK ||
+	    cil_build_policydb(db, &pdb) != SEPOL_OK)
+		pdb = NULL;
+	cil_db_destroy(&db);
+	capture = 0;
+
+	return pdb;
+}
+
+static void check_rejected(const char *rule, const char *value,
+			   const char *message)
+{
+	sepol_policydb_t *pdb = compile_policy(rule, value);
+
+	CU_ASSERT_PTR_NULL(pdb);
+	CU_ASSERT_PTR_NOT_NULL(strstr(messages, message));
+	sepol_policydb_free(pdb);
+}
+
+/*
+ * The binary policy stores a pkey in 16 bits: a larger value must be refused
+ * instead of being truncated to another pkey, and so must a reversed range,
+ * which libsepol does not read back.
+ */
+static void test_cil_ibpkeycon_range(void)
+{
+	static const char *const rule = "ibpkeycon fe80::";
+	sepol_policydb_t *pdb;
+	const ocontext_t *c;
+
+	check_rejected(rule, "65536", "Invalid ibpkey range 65536-65536");
+	check_rejected(rule, "65537", "Invalid ibpkey range 65537-65537");
+	check_rejected(rule, "0x10001", "Invalid ibpkey range 65537-65537");
+	check_rejected(rule, "(1 65536)", "Invalid ibpkey range 1-65536");
+	check_rejected(rule, "(65537 131071)",
+		       "Invalid ibpkey range 65537-131071");
+	check_rejected(rule, "(5 4)", "Invalid ibpkey range 5-4");
+
+	pdb = compile_policy(rule, "0xffff");
+	CU_ASSERT_PTR_NOT_NULL_FATAL(pdb);
+	c = pdb->p.ocontexts[OCON_IBPKEY];
+	CU_ASSERT_PTR_NOT_NULL_FATAL(c);
+	CU_ASSERT_EQUAL(c->u.ibpkey.low_pkey, 0xffff);
+	CU_ASSERT_EQUAL(c->u.ibpkey.high_pkey, 0xffff);
+	CU_ASSERT_PTR_NULL(c->next);
+	sepol_policydb_free(pdb);
+
+	pdb = compile_policy(rule, "(0 65535)");
+	CU_ASSERT_PTR_NOT_NULL_FATAL(pdb);
+	c = pdb->p.ocontexts[OCON_IBPKEY];
+	CU_ASSERT_PTR_NOT_NULL_FATAL(c);
+	CU_ASSERT_EQUAL(c->u.ibpkey.low_pkey, 0);
+	CU_ASSERT_EQUAL(c->u.ibpkey.high_pkey, 0xffff);
+	CU_ASSERT_PTR_NULL(c->next);
+	sepol_policydb_free(pdb);
+}
+
+/*
+ * The binary policy stores an end port number in 8 bits and port 0 is not
+ * valid: anything outside of 1-255 must be refused instead of being truncated
+ * to another port or written to a policy that libsepol does not read back.
+ */
+static void test_cil_ibendportcon_port(void)
+{
+	static const char *const rule = "ibendportcon mlx5_0";
+	sepol_policydb_t *pdb;
+	const ocontext_t *c;
+
+	check_rejected(rule, "0", "Invalid ibendport port 0");
+	check_rejected(rule, "256", "Invalid ibendport port 256");
+	check_rejected(rule, "257", "Invalid ibendport port 257");
+
+	pdb = compile_policy(rule, "1");
+	CU_ASSERT_PTR_NOT_NULL_FATAL(pdb);
+	c = pdb->p.ocontexts[OCON_IBENDPORT];
+	CU_ASSERT_PTR_NOT_NULL_FATAL(c);
+	CU_ASSERT_EQUAL(c->u.ibendport.port, 1);
+	CU_ASSERT_PTR_NULL(c->next);
+	sepol_policydb_free(pdb);
+
+	pdb = compile_policy(rule, "255");
+	CU_ASSERT_PTR_NOT_NULL_FATAL(pdb);
+	c = pdb->p.ocontexts[OCON_IBENDPORT];
+	CU_ASSERT_PTR_NOT_NULL_FATAL(c);
+	CU_ASSERT_EQUAL(c->u.ibendport.port, 255);
+	CU_ASSERT_PTR_NULL(c->next);
+	sepol_policydb_free(pdb);
+}
+
+/*
+ * libsepol does not read a policy back that has a Xen I/O memory or I/O port
+ * range whose end is below its start, so such a range must be refused.
+ */
+static void test_cil_xen_ranges(void)
+{
+	sepol_policydb_t *pdb;
+	const ocontext_t *c;
+
+	xen = 1;
+
+	check_rejected("iomemcon", "(0xfebff 0xfebe0)",
+		       "Invalid iomem range 0xfebff-0xfebe0");
+	check_rejected("ioportcon", "(0x3ff 0x3f8)",
+		       "Invalid ioport range 0x3ff-0x3f8");
+
+	pdb = compile_policy("iomemcon", "(0xfebe0 0xfebff)");
+	CU_ASSERT_PTR_NOT_NULL_FATAL(pdb);
+	c = pdb->p.ocontexts[OCON_XEN_IOMEM];
+	CU_ASSERT_PTR_NOT_NULL_FATAL(c);
+	CU_ASSERT_EQUAL(c->u.iomem.low_iomem, 0xfebe0);
+	CU_ASSERT_EQUAL(c->u.iomem.high_iomem, 0xfebff);
+	CU_ASSERT_PTR_NULL(c->next);
+	sepol_policydb_free(pdb);
+
+	pdb = compile_policy("iomemcon", "0xfebe0");
+	CU_ASSERT_PTR_NOT_NULL(pdb);
+	sepol_policydb_free(pdb);
+
+	pdb = compile_policy("ioportcon", "(0x3f8 0x3ff)");
+	CU_ASSERT_PTR_NOT_NULL_FATAL(pdb);
+	c = pdb->p.ocontexts[OCON_XEN_IOPORT];
+	CU_ASSERT_PTR_NOT_NULL_FATAL(c);
+	CU_ASSERT_EQUAL(c->u.ioport.low_ioport, 0x3f8);
+	CU_ASSERT_EQUAL(c->u.ioport.high_ioport, 0x3ff);
+	CU_ASSERT_PTR_NULL(c->next);
+	sepol_policydb_free(pdb);
+
+	pdb = compile_policy("ioportcon", "0x3f8");
+	CU_ASSERT_PTR_NOT_NULL(pdb);
+	sepol_policydb_free(pdb);
+
+	xen = 0;
+}
+
+int cil_ocon_range_add_tests(CU_pSuite suite)
+{
+	if (NULL == CU_add_test(suite, "cil_ibpkeycon_range",
+				test_cil_ibpkeycon_range)) {
+		CU_cleanup_registry();
+		return CU_get_error();
+	}
+	if (NULL == CU_add_test(suite, "cil_ibendportcon_port",
+				test_cil_ibendportcon_port)) {
+		CU_cleanup_registry();
+		return CU_get_error();
+	}
+	if (NULL == CU_add_test(suite, "cil_xen_ranges", test_cil_xen_ranges)) {
+		CU_cleanup_registry();
+		return CU_get_error();
+	}
+	return 0;
+}
diff --git a/libsepol/tests/test-cil-ocon-range.h b/libsepol/tests/test-cil-ocon-range.h
new file mode 100644
index 000000000000..45cddf77d17f
--- /dev/null
+++ b/libsepol/tests/test-cil-ocon-range.h
@@ -0,0 +1,10 @@
+#ifndef TEST_CIL_OCON_RANGE_H__
+#define TEST_CIL_OCON_RANGE_H__
+
+#include <CUnit/Basic.h>
+
+int cil_ocon_range_test_init(void);
+int cil_ocon_range_test_cleanup(void);
+int cil_ocon_range_add_tests(CU_pSuite suite);
+
+#endif
-- 
2.56.1

