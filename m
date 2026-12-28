Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.222.170
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798492098;
	b=iuGiJkiq+B0SpfURRtduPDlbOnYEOCjpaZHbih5uOTYoRGHKy/2c2OPEFT2wYBTd00mY
	 J7u7Qd7pbCkbIyfILhBMaPW5CXK+r2v9L3IUG88x6aHTHTEF8ZFAOl+yRrjT+BhXv+B0R
	 nZ7I2AI4aFI/T1wVOGGS5fRVIoTOz+WeAiYEdExzFJiVd/15XmgXpN+UXVjjlYcR7S+yj
	 6Y9ZimTblvN0OS+ecEO+HWFv2QRheZI4cjUDpmpkx4uNbTqtnnKVBMDsdeEH4UqhFpf+b
	 X2jx5t7tg2aGIhvXDjteJvCSCdGIJXDcEdQM/a8+fZBuc57mCt5s9W/fny4gpG2/AMw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798492098;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=d7HyoYIyJzFPJ2oYOPBZzeeCz3hzadKq6rMjGzwn42Y=;
	b=aR3Y1QWlVRJgZhGP4r9evJfDWGquOpNiiMnJCKLiak697RGv8XzcKBbQBYPCPgqlxyjM
	 kp/n8AP5Xz+baViNOSsNSzRRR7PDhtrZXwvg1wnjcOsM64004U+KbAYWOXbbN0lkjt6//
	 fiJdT8Efv2fl6Mq3pe1x62yFO57Tk6l1uSJqiTeR5BENxoloqGMPUR96ZXNj7bAhcHDB1
	 30/pAe3ayj3NoVtf6kWb6AlfK7vZX8mE1zzwPRlFGKOLcsmzxCB52h23s2zXpFDyZ4fWA
	 hMeEr023Nw2A7GBK4TN4gAHfKlww7I/AzvL0gCGude5cW0oSKWpJ3FCyv0bT9aHBBeg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=T1F1gIx5;
	arc=none smtp.remote-ip=209.85.222.170
Received: from mail-qk1-f170.google.com (mail-qk1-f170.google.com [209.85.222.170])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1243B606A682
	for <selinux@vger.kernel.org>; Mon, 28 Dec 2026 21:08:17 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1243B606A682
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=T1F1gIx5
Received: by mail-qk1-f170.google.com with SMTP id af79cd13be357-94c9138f7edso725139185a.1
        for <selinux@vger.kernel.org>; Mon, 28 Dec 2026 13:08:17 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798492097; x=1799096897; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=d7HyoYIyJzFPJ2oYOPBZzeeCz3hzadKq6rMjGzwn42Y=;
        b=T1F1gIx5SusUxvUc0fTxbzf18xWgKX06oPEOmWrL4CgNIMZsW7fWSTsdSTbaDCG2m0
         wgyERgC9P5nzInhgoByJiHPi6C8LvbmZCIGvNJn7Qn/qu9jLLsUJ3KOlYClktYVOFrjN
         UI9Ep8oVb9hb8JxyH/yHVp72mOlpH6AapvSROJcfYa1A2xoW0vTRVq6sISfauj44x3KS
         3mueOmT70T6kzjCBS4Xgri4R+vtEdQmbr0c88EkRg3M/bc6T86es92CS0IMRnjm793kb
         3tSoCaVYmm/1LikzLU2gbzFPJX1e0/EbQg/+VK6sOByYwbkc2FNzk3k1M12DxMXFzMLg
         vgwQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798492097; x=1799096897;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=d7HyoYIyJzFPJ2oYOPBZzeeCz3hzadKq6rMjGzwn42Y=;
        b=OBqI1LB8h89FYES5SB3jGjAqWdboh12LfjsZ4MFgrMSwNRFQj30flimwbnOzLncb7n
         1bFNEG7rlpDHQqX78zLo99Oq/3CGX6tCsg1OYEmXMrHmoZfhngqNTdXAsZtmQidMuSlJ
         VP0QP/eWxouwYEuzTF2Vn0VsFsjw+I/dW2wcHLpetISEoqVM1ZULmlT5FJ4CGmVV3xcB
         VLn9J/JZe5Q3KrrJcZ/r/gpAKvL32KbkqfcJ8nRcgwPN+boyIGUXKPTK05BZGxATSeDb
         SXxZDOLTTjx5svBf6ICmyTwLF015h/XeLnSPFPAIWt7e7eDv/DxDgqsqNfvNX0EX1x1v
         DxXQ==
X-Gm-Message-State: AB4q+uG6k13YHzKc6L+d94Q04sN6McfWJ7kwijTjikp3/tLWknZCPVRq
	evE03dbDq0QZgqZUYQ8fWWUg7i2TBQloTP7R2ivwQ3gsgHobSS9hGBnIxtBTEqpI
X-Gm-Gg: AZFdTZeBe/mqTgtqtzAh1zu9Ity8GnXMIEHGAaFfcduf59LOEkJEATgi9wSt2zNhfaD
	tUDwB1dIiSTiIEbb50GW9oiJCEKNr+jVS9qK/5HxgjTgGeqDPndg0ovNdNmoCym3EputmpvYGFZ
	LRe438N2kcOrUdT6AejAsjfJ2RaPvm/RixrBUhN0Jndst0RA+Ta0CjJwVrY48+DrIrqlyR8BKP/
	y6QLqZDMVuZYeqIFIpDNUMe2eZ+l+wK3T+9mlRGDcZUWXe/WKoRuaWLtGam2uMUdFTsKwm4qBAp
	FEO6+rGyGbOt29ATv+dXfxP6gVnKv+aUiKrhlIx4t817U9gu75bfGlS9rZ0MLro6vzGsBD2KwTy
	1h51PDFJcv2pCb1leapWfIZFotYbJpbK+JRnBHc9j5XD4APcDXE4o0KmUXmdygxSBzidQidH/n6
	xhca7N2EVMxZOsMCLG7OsP399bmuVe4nesXL4xsbE+cNyiQcTXv3aSLTDqoDIQ/W++aYnaLlngG
	tfrNTDxU/cn0tbJDzYxK+2JIq38QZCXfjgx7Lqdkm4fpsac1ODPnKAZGgbumyxkQL6/Hprsf0dh
	Q6PbRuYdfLVmj2vqplMlI0iaxan7HIoOY2PL09jtE7IHDORmuFblPSdeuwt4uVM+x9OzRoIzxUF
	QYmgd7y6RZwj9+K8oUrh3I9G7i0M8emYeHZZ9XM8YjUKIaQikGrWGqHDY+iUnDqJypHKLy4lYOD
	mFRXQe2wqPnf9J9UEzpeRhSRsKyT3hbTLwhiuftCe2ux000pZi+qwZqYidQhe7lmasmHm1
X-Received: by 2002:a05:620a:408c:b0:94e:c1dc:dfb8 with SMTP id af79cd13be357-9562c2eca82mr3698053085a.61.1798492097056;
        Mon, 28 Dec 2026 13:08:17 -0800 (PST)
Received: from fedora (ec2-52-70-167-183.compute-1.amazonaws.com. [52.70.167.183])
        by smtp.gmail.com with ESMTPSA id af79cd13be357-951df9f7de6sm2206175685a.26.2026.12.28.13.08.16
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 28 Dec 2026 13:08:16 -0800 (PST)
From: Stephen Smalley <stephen.smalley.work@gmail.com>
To: selinux@vger.kernel.org
Cc: plautrba@redhat.com,
	omosnacek@gmail.com,
	jason@perfinion.com,
	jwcart2@gmail.com,
	cathy.hu@suse.com,
	Stephen Smalley <stephen.smalley.work@gmail.com>
Subject: [PATCH 112/423] libsepol/cil: keep the file type of a genfscon rule that is copied
Date: Mon, 28 Dec 2026 16:01:03 -0500
Message-ID: <20261228210648.3758819-112-stephen.smalley.work@gmail.com>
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

A genfscon rule for one file type loses the type where the rule is
copied: in a macro that is called, a block that is inherited, an
in-statement and a tunableif.

    (macro m ()
        (genfscon proc /sys dir (USER ROLE sysctl_t ((SENS) (SENS)))))
    (call m)

The policy then has the context for the files of all classes at the
path, not for the directories alone, and nothing is said.

cil_copy_genfscon() does not copy the file type, so the copy has the
value for any type.  Copy it.

Reference: ANT-2026-C1H4QBG5
Fixes: 3677af8f2750 ("libsepol/cil: Allow optional file type in genfscon rules")
Signed-off-by: Stephen Smalley <stephen.smalley.work@gmail.com>
---
 libsepol/cil/src/cil_copy_ast.c    |  1 +
 libsepol/tests/test-cil-genfscon.c | 36 ++++++++++++++++++++++++++++++
 2 files changed, 37 insertions(+)

diff --git a/libsepol/cil/src/cil_copy_ast.c b/libsepol/cil/src/cil_copy_ast.c
index c463c9bed1b7..a15dd360c79e 100644
--- a/libsepol/cil/src/cil_copy_ast.c
+++ b/libsepol/cil/src/cil_copy_ast.c
@@ -1097,6 +1097,7 @@ int cil_copy_genfscon(struct cil_db *db, void *data, void **copy,
 
 	new->fs_str = orig->fs_str;
 	new->path_str = orig->path_str;
+	new->file_type = orig->file_type;
 
 	if (orig->context_str != NULL) {
 		new->context_str = orig->context_str;
diff --git a/libsepol/tests/test-cil-genfscon.c b/libsepol/tests/test-cil-genfscon.c
index 5cb7685c81ba..d7fa66960fff 100644
--- a/libsepol/tests/test-cil-genfscon.c
+++ b/libsepol/tests/test-cil-genfscon.c
@@ -171,6 +171,37 @@ static void test_cil_genfscon_file_types(void)
 	check_file_types(differ, "proc_t");
 }
 
+/*
+ * A rule keeps its file type where it is copied: in a macro that is called,
+ * a block that is inherited, an in-statement and a tunableif.
+ */
+static void test_cil_genfscon_copied(void)
+{
+	static const char *const rules[] = {
+		"(macro m () (genfscon proc /sys dir " SYSCTL_T "))\n"
+		"(call m)\n",
+		"(block b (blockabstract b)\n"
+		" (genfscon proc /sys dir " SYSCTL_T "))\n"
+		"(block c (blockinherit b))\n",
+		"(block b)\n"
+		"(in b (genfscon proc /sys dir " SYSCTL_T "))\n",
+		"(tunable t true)\n"
+		"(tunableif t (true (genfscon proc /sys dir " SYSCTL_T ")))\n",
+	};
+	sepol_policydb_t *pdb;
+	size_t i;
+
+	for (i = 0; i < sizeof(rules) / sizeof(rules[0]); i++) {
+		pdb = compile_genfscon(rules[i], 0);
+		CU_ASSERT_PTR_NOT_NULL_FATAL(pdb);
+		CU_ASSERT_EQUAL(genfs_count(pdb), 1);
+		CU_ASSERT_STRING_EQUAL(genfs_type(pdb, "/sys", "dir"),
+				       "sysctl_t");
+		CU_ASSERT_STRING_EQUAL(genfs_type(pdb, "/sys", NULL), "");
+		sepol_policydb_free(pdb);
+	}
+}
+
 /*
  * Rules for the same path and file type are duplicates: reduced to one with
  * multiple declarations allowed and equal contexts, a conflict otherwise.
@@ -326,6 +357,11 @@ int cil_genfscon_add_tests(CU_pSuite suite)
 		CU_cleanup_registry();
 		return CU_get_error();
 	}
+	if (NULL == CU_add_test(suite, "cil_genfscon_copied",
+				test_cil_genfscon_copied)) {
+		CU_cleanup_registry();
+		return CU_get_error();
+	}
 	if (NULL == CU_add_test(suite, "cil_genfscon_same_file_type",
 				test_cil_genfscon_same_file_type)) {
 		CU_cleanup_registry();
-- 
2.56.1

