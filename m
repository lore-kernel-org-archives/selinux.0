Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.222.170
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798492100;
	b=Zoq7Zs7ARK0RUIRAVyxpE6PtsgWbsrQ2qIGqqkZhVrFUxM8i/kf1YbNRvN/GWHuK9Nfo
	 mOQARwpCes/FI2uPx0dlsUmD+qE+dnd2/FBTz7EVqwmbFVOf1kSXmCPxi7HtR+H/iG7cF
	 pWVcLx6kAYxiN7YXi67ZisNuxvR/WFpywd+MsuDsJurrzxoezcGATPmMRbT/qUWEF99I5
	 E7l9q3cuwO2I1qLDBuYALRL3zvnswoJxSVrhNhkH12qoyjBXDt9CkQcm7S0qikSve+TSm
	 LD6PgPlxmGx4UuvHfdzB9s/g12o/9cbVxwcTXkwJl7jvWTqP55lzXTDnLXXG0Zx1aOQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798492100;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=rFeXUpV+m68ageR0sKvALI++9+Kjy8Kl5qcK5+9lb0Q=;
	b=mcuhgpQ/MKYeL6gzmhBFzAE+YPz8nRk0MxiEZ0IyD2oPgJAL8hM2A8DBoSbNIA+T11c5
	 t22FcHX+1NigX3fiv839kAIhlDSy5ViUGVUQAx1vxfTpF2u9mmZuPoKlt1VK5tqQ92UxV
	 Zwcpy0/RZeAUmYnDw4TttmBkBT0J6532AhBLoGo+ludY0NE9Td7tqD57yVOQsGFJs2YCl
	 fZPLzvLCwmhXsurj5idYOekY0wIENWyIURpODnmEYJkVSESzMIgNf69FN77y54OWXEe1k
	 o7uMQLsNkoie0VLsXBM0EZ4wGsCRoPp3B2jSPckp3QXmOT+MtyFSBujVT4L52KO1N8A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=UGn73mso;
	arc=none smtp.remote-ip=209.85.222.170
Received: from mail-qk1-f170.google.com (mail-qk1-f170.google.com [209.85.222.170])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DB1D1606A335
	for <selinux@vger.kernel.org>; Mon, 28 Dec 2026 21:08:19 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DB1D1606A335
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=UGn73mso
Received: by mail-qk1-f170.google.com with SMTP id af79cd13be357-952e66f8555so694897585a.1
        for <selinux@vger.kernel.org>; Mon, 28 Dec 2026 13:08:19 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798492099; x=1799096899; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=rFeXUpV+m68ageR0sKvALI++9+Kjy8Kl5qcK5+9lb0Q=;
        b=UGn73msovqsOMSZ5L4mqk8qaxziEzXT3opWOpCRQaKW70Dl8dvfxIODWx9cZC5KDux
         M9ZWw7TnNzFmaFl04ZQuF2Je4Nma1JKgEOH0n6goCg6nvJaC9tDAhJvF51tVXKsY0cCS
         usWvVVEcf5WUNUp4BtxhFbZGF21ZwUugmFN8SBL4BmibFcquDFFVHE1intvE/90GGF+G
         qbKTSuBYpv8e67fFZrfV2apa3XjBzZ+kp9tTcwbPJYoaLm9GWkNQCrHqHr67ItTgHZHb
         mxmK3ToBX4vyYJM8Ja68wKQla/vkrVHDjT1Xqkg8qBbIAIna6jco6apsx8E04sNi7d9y
         YeXg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798492099; x=1799096899;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=rFeXUpV+m68ageR0sKvALI++9+Kjy8Kl5qcK5+9lb0Q=;
        b=Zr48pc65xL4HINV7BfXtgJXacgN/iH4JeuQlwHNcVYFqQ72rhdEYEd2Tlz32aMHzxz
         UvyOPtqrENl+Q0KYQpsUZqP7X+9ELlkXtE19t37y6pGvSDtHB3dC7x3p1wkhD/a73/6V
         JZwh1W/j44haY86pHSAKnmup0YPTU/a7XQGt355jR8d0k2Py0k3xkQnNww7LLGXPGkGb
         Ijg1EmqyaQItix5JFI4bpdCpHKDJ/xacOAr24h9yPPrO6SUIabSQtNtiah1Yi/GcXv/e
         44K3p/W0dmfO+Qw8VN5Pc0gCDnhS6iNtei8AVL3r4nVBN6IACbPvEzdiuNQYlJLO1JuU
         U2Bg==
X-Gm-Message-State: AB4q+uGPpwoRHC1ihfL4m7sbOMpGc9aAELQrXA8LPV5x7akAHVC8rJQu
	TrWOeNN33am+xuNswJW9cOfMY/iO0uKk9sBDvauTzVeCaf7OAEV6FlWZhwcBCimC
X-Gm-Gg: AZFdTZcTrmc8c4q7iZqDuHjzwfoXSUuWCLblY6GCF6zMqoO/nKNWooJtCxxEA5CiMAI
	agEZwOMA/O+DY6AVmdUW6hGdXfWNkQo+Jsx/QjfVcmfCRwPlo9AtKrdzFd5kIchMvMchoRaGpB3
	+aZSZ0V3Igy5jsGqIrSU7/tqQ2N2L1WlnFhe2KuU90mYgT3hbvmaMpf0JQasD4XeXexxlkU8BCV
	32F19aMNAy2tMWTeXmyInIjeKnJLwsyBoH3TDmaAE9kUPuYjx4PoNfsZoTaz2FLrAUmsZDT+Klo
	j0NreUnogneNjOyPHy/ChCp3h+0pp4C3nl48ilRgEyVq0iZM+agxpPJpTQqfRkYRYnZ+Mc9rx8v
	DXL+/blkj/SUmP9n5aAr5Mxi6EP1eckKeOTeCfs9WB9Yuaf7D4nUzXOUaz5CrJ2U7xKweK076/D
	PbL+wWhjWaLl5OGkXUjgtnu32FqhKSH8XQ7wKOt+slMiwXFbQ8bueBn3lBa81mk1eMkfgXlIF0r
	ACf0ZcunWIu+CB4K+4Ah858M80NaOmkYKzDPCvr0NGnYHzdIGEUvdcNOC8b6ODIfdeEjN9b48T1
	gQXPlrDKIOGr5AXy4WzfDAAFwd6yLaH3Ie2ry6p2dECWPfl3POPNnloBq0VdBle9nTN7YWMUoQW
	fwPbEbTh0gpffhzLs+HAbUu+fb9vXItlfrGRWrOfw9aUZbPi9C/G5CYb4jez1F43z4HejC7mnml
	HOONntjHoMmjQGELiJEBcLgHuTf870aYkYsZ+V1HQ690dvuxO6k0dYt2BfL7bMrMOsaA7k
X-Received: by 2002:a05:620a:46a9:b0:952:a3a1:e36 with SMTP id af79cd13be357-9562b843230mr3658336385a.15.1798492098875;
        Mon, 28 Dec 2026 13:08:18 -0800 (PST)
Received: from fedora (ec2-52-70-167-183.compute-1.amazonaws.com. [52.70.167.183])
        by smtp.gmail.com with ESMTPSA id af79cd13be357-951df9f7de6sm2206175685a.26.2026.12.28.13.08.18
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 28 Dec 2026 13:08:18 -0800 (PST)
From: Stephen Smalley <stephen.smalley.work@gmail.com>
To: selinux@vger.kernel.org
Cc: plautrba@redhat.com,
	omosnacek@gmail.com,
	jason@perfinion.com,
	jwcart2@gmail.com,
	cathy.hu@suse.com,
	Stephen Smalley <stephen.smalley.work@gmail.com>
Subject: [PATCH 115/423] libsepol/cil: write the file type of a genfscon rule to policy.conf
Date: Mon, 28 Dec 2026 16:01:06 -0500
Message-ID: <20261228210648.3758819-115-stephen.smalley.work@gmail.com>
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

A genfscon rule in CIL can be limited to one type of file:

  (genfscon proc "/dir" dir proc_ctx)

secil2conf writes the rule without the type:

  genfscon proc /dir system_u:object_r:proc_t:s0

so a policy built from its policy.conf labels every object below the
path, where the policy that secilc builds from the same CIL labels the
directories only.

Write the flag that checkpolicy takes between the path and the context
("--", "-d", "-c", "-b", "-s", "-p" or "-l").  A rule without a type,
or with "any", is written as before.

Reference: ANT-2026-X9E8PY0A
Fixes: 3677af8f2750 ("libsepol/cil: Allow optional file type in genfscon rules")
Signed-off-by: Stephen Smalley <stephen.smalley.work@gmail.com>
---
 libsepol/cil/src/cil_policy.c    | 25 +++++++++
 libsepol/tests/test-cil-policy.c | 87 ++++++++++++++++++++++++++++++++
 2 files changed, 112 insertions(+)

diff --git a/libsepol/cil/src/cil_policy.c b/libsepol/cil/src/cil_policy.c
index eeff5c68fc72..30d9301d4b49 100644
--- a/libsepol/cil/src/cil_policy.c
+++ b/libsepol/cil/src/cil_policy.c
@@ -1917,6 +1917,31 @@ static void cil_genfscons_to_policy(FILE *out, struct cil_sort *genfscons,
 		genfscon = genfscons->array[i];
 		fprintf(out, "genfscon %s %s ", genfscon->fs_str,
 			genfscon->path_str);
+		switch (genfscon->file_type) {
+		case CIL_FILECON_FILE:
+			fprintf(out, "-- ");
+			break;
+		case CIL_FILECON_DIR:
+			fprintf(out, "-d ");
+			break;
+		case CIL_FILECON_CHAR:
+			fprintf(out, "-c ");
+			break;
+		case CIL_FILECON_BLOCK:
+			fprintf(out, "-b ");
+			break;
+		case CIL_FILECON_SOCKET:
+			fprintf(out, "-s ");
+			break;
+		case CIL_FILECON_PIPE:
+			fprintf(out, "-p ");
+			break;
+		case CIL_FILECON_SYMLINK:
+			fprintf(out, "-l ");
+			break;
+		default:
+			break;
+		}
 		cil_context_to_policy(out, genfscon->context, mls);
 		fprintf(out, "\n");
 	}
diff --git a/libsepol/tests/test-cil-policy.c b/libsepol/tests/test-cil-policy.c
index 604e519560ec..da48313baec9 100644
--- a/libsepol/tests/test-cil-policy.c
+++ b/libsepol/tests/test-cil-policy.c
@@ -9,6 +9,42 @@
 
 extern int mls;
 
+static const char genfscon_cil[] =
+	"(class file (read))\n"
+	"(class dir (read))\n"
+	"(class chr_file (read))\n"
+	"(class blk_file (read))\n"
+	"(class sock_file (read))\n"
+	"(class fifo_file (read))\n"
+	"(class lnk_file (read))\n"
+	"(classorder (file dir chr_file blk_file sock_file fifo_file lnk_file))\n"
+	"(sid kernel)\n"
+	"(sidorder (kernel))\n"
+	"(user system_u)\n"
+	"(role object_r)\n"
+	"(type proc_t)\n"
+	"(category c0)\n"
+	"(categoryorder (c0))\n"
+	"(sensitivity s0)\n"
+	"(sensitivityorder (s0))\n"
+	"(sensitivitycategory s0 (c0))\n"
+	"(allow proc_t self (file (read)))\n"
+	"(roletype object_r proc_t)\n"
+	"(userrole system_u object_r)\n"
+	"(userlevel system_u (s0))\n"
+	"(userrange system_u ((s0) (s0)))\n"
+	"(context proc_ctx (system_u object_r proc_t ((s0) (s0))))\n"
+	"(sidcontext kernel proc_ctx)\n"
+	"(genfscon proc \"/none\" proc_ctx)\n"
+	"(genfscon proc \"/any\" any proc_ctx)\n"
+	"(genfscon proc \"/file\" file proc_ctx)\n"
+	"(genfscon proc \"/dir\" dir proc_ctx)\n"
+	"(genfscon proc \"/char\" char proc_ctx)\n"
+	"(genfscon proc \"/block\" block proc_ctx)\n"
+	"(genfscon proc \"/socket\" socket proc_ctx)\n"
+	"(genfscon proc \"/pipe\" pipe proc_ctx)\n"
+	"(genfscon proc \"/symlink\" symlink proc_ctx)\n";
+
 int cil_policy_test_init(void)
 {
 	return 0;
@@ -19,6 +55,52 @@ int cil_policy_test_cleanup(void)
 	return 0;
 }
 
+/*
+ * A genfscon rule can be for one type of file: policy.conf has a flag for
+ * it between the path and the context. A rule without a type has none.
+ */
+static void test_cil_policy_genfscon_file_type(void)
+{
+	static const char *const expected[] = {
+		"\ngenfscon proc /none system_u:object_r:proc_t",
+		"\ngenfscon proc /any system_u:object_r:proc_t",
+		"\ngenfscon proc /file -- system_u:object_r:proc_t",
+		"\ngenfscon proc /dir -d system_u:object_r:proc_t",
+		"\ngenfscon proc /char -c system_u:object_r:proc_t",
+		"\ngenfscon proc /block -b system_u:object_r:proc_t",
+		"\ngenfscon proc /socket -s system_u:object_r:proc_t",
+		"\ngenfscon proc /pipe -p system_u:object_r:proc_t",
+		"\ngenfscon proc /symlink -l system_u:object_r:proc_t",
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
+	if (cil_add_file(db, "genfscon.cil", genfscon_cil,
+			 strlen(genfscon_cil)) != SEPOL_OK)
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
+	for (i = 0; i < sizeof(expected) / sizeof(expected[0]); i++)
+		CU_ASSERT_PTR_NOT_NULL(strstr(buf, expected[i]));
+
+	free(buf);
+	cil_db_destroy(&db);
+}
+
 static const char booleanif_order_cil[] =
 	"(class file (read write))\n"
 	"(classorder (file))\n"
@@ -117,5 +199,10 @@ int cil_policy_add_tests(CU_pSuite suite)
 		CU_cleanup_registry();
 		return CU_get_error();
 	}
+	if (NULL == CU_add_test(suite, "cil_policy_genfscon_file_type",
+				test_cil_policy_genfscon_file_type)) {
+		CU_cleanup_registry();
+		return CU_get_error();
+	}
 	return 0;
 }
-- 
2.56.1

