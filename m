Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.160.173
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796933607;
	b=4j6d1SebcznfalLcoPXD5rbt0s+A23jueOnSZR7AIoot0+n94FQK3ZoORmCkxe9dVTfk
	 L/xTuh6Lwv9y+aZGJbaxQiyHNXMpzCXYNSReJXDAN2zkfmhc+0/vaaxoLU1ZOePEVD39v
	 nTX3mQZDWuesnz1GY90tZRiGXYD1M5Ox2GEGEGW9zEf+DSOyemxxxvzol4RuS3DgPqE3R
	 fjrPZARtrQ/zFcVbGhn7KAcDLdf3gudgR21vvvmUa6jTZL5ZgfX0L5+Oweu7FZKTxmzQ3
	 zqx5Hln2/2Z6jyUAROae63OK+uAHsViT9Z+Yw78riAk5ci8rAOuhjrGmpm1qNfUoNdg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796933607;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=60Qeq84at/bejGXO1fEUgZQUAAsZ5dBXaC5xY6e4De4=;
	b=FsoIjWG/IfDqWA11F3AeCNDXOj/klfMC1/8DcWNesVYJ0hz3m/XcpPmIXpvuHFpJhno+
	 6VZ1CJhLoR4h+wv+HO/vtJCMsIVgsnVAT+A9ok3E1z8/r2K01S4G50lrTbv0deIAeaH+2
	 bfqWYUQ9i/SkmdArFIocG4hjRW7KnGp3SebG2o9+iSVKMyHxa+8p/ahoZ5yJ/bDTzOVIX
	 5OMexau5BIizocajetCDRt5Gk1JOKnwVx8sq8XWuK++Q4YUP1MSNhVEeJvqMB94e6AwXI
	 Q9OP87OBpUz9j6+uqvNaD3qf1GGzcvc1sgpL8xSgu1ZShoeRydC3c2MJoX0f3PkhwFQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=DhQZVDsp;
	arc=none smtp.remote-ip=209.85.160.173
Received: from mail-qt1-f173.google.com (mail-qt1-f173.google.com [209.85.160.173])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6DD28606A33F
	for <selinux@vger.kernel.org>; Thu, 10 Dec 2026 20:13:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6DD28606A33F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=DhQZVDsp
Received: by mail-qt1-f173.google.com with SMTP id d75a77b69052e-55e717f7c9fso1085951cf.1
        for <selinux@vger.kernel.org>; Thu, 10 Dec 2026 12:13:27 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796933606; x=1797538406; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=60Qeq84at/bejGXO1fEUgZQUAAsZ5dBXaC5xY6e4De4=;
        b=DhQZVDsp66riTB2bBJmzudRiUXZdfxldK1NmcxPKogs528M6BFsygizbxsEuq+kh0U
         fjLTTTDo9fd+Umu8NEgTQs1gJRzg7TTr6NFx9Rw6bYf5xknnr/ZifmhsjzoGUij9WRYE
         lSg31Iu8Nogeh+wKxzaQ1UzUBrVYDG2GukhvomILqV/HBnUlo60O9rkzj39EN2YsjX7K
         Pp4cXi06HnZh6z1LMO1JgB/w8hRIhnhk47Fvc39ZwbYH4dgZlHdNDyHTJ6X8p2rCEa1+
         nmgKZDf4f4yF3JPa2RRpLTzItqDFJeW1X6hGa83pd3fL/R8LdHFkmhKM3Ib6f44pXgw1
         VUaQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796933606; x=1797538406;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=60Qeq84at/bejGXO1fEUgZQUAAsZ5dBXaC5xY6e4De4=;
        b=mUlDmz3e9+1ueUFGxOOz8uZp2qVah5zbEIxFfHFgc055atq+LGZyuUtFlDzSKUvU/d
         r4verg741Q2/fzL/cYiX3NDdqvuMvNqwGI3E3cy+VpA8NDl8zagjhvNsNd+rrugS8Kqo
         JankSwZ9tSlsjKDVOea4ASSihqZ8T15M6Aff/Fp+ejRq5S5Gh5O7QlFAwjNifQM4oEQL
         b6HSdqmelhokxhguQD1g/EaZ5G1Y5L50oAxEcqdpBLM6VZEkOVN3fiYfIz4Tbc+gwekj
         vndeThqF4lHv6VLcC85csIJ4EK7mv4z3qoPMUkB76v1qN5iPQWE41gDvWlP9BjRhD3n9
         42Fw==
X-Gm-Message-State: APuU4Z/CU1x6CUOBGqkF7Tqw3kfUu645z32UGKRVOkAiSc14FiBA40kl
	CvfGCn54Iy+2oxRCM3MCNAhTbBymurQGuodxdf/sL1I2EBnkADBmwdC+3zw+9MjH
X-Gm-Gg: AZFdTZeJoKaAqs5BAz9AtAJCzRpo4BCqjsl68rzrHaIP2gi3FWJnR2HLPdfkmHPWPBm
	7MRzc05zxmeDYmAcJIy/OlMPY9cs97G3tea3jO5KT4IW0ofJQOtp7Oh4tpJic7eUZSN87eaxaTQ
	af63HN2HW3FMqrEBWrZhU1cHh0Jd8BLFL5ngkXZZQ1nHuYVjkx19exnjPC5QEcAwGequeXM6Erb
	KHS+/b8qx5lpEs7P0SC6RbPN/rUrBwunPq2ehGKEldIVRG1H9p6t9kH02nexhIPhUqa4Ax6wsc/
	VXz78RY8NZWcWpT4PCDb9yYGIwplSAN3XGEs8PhzpDSM0NdD+fj3W3EmwLBAfVoyV32pSc0h3m3
	zpdZXwT+Vp8OWEbhO8ZMKOPc4TYS0aA2ZzC7mL9QHx8zt2lvy+pvr0o+9vPs8YgCCrTxHgpFF+H
	12YU73M1vGBEp3XsyWXY7bQ+dmKJveCvlQ1LGYlF7ayHpVV4278bZWqxlz0+0YVnqH8MKocphKH
	liYrMUh5lAl6m7P3vQn5fL/V7idEBSGp7hrQs+MqmpJYbSPWiT0zJrWJplfM/gozepQpIvcUZv2
	MsBSekKqc+4RG9OMtKLhBP33DGpNjcbUyjfKJlARYWx/JEOERne47Oj3B++RV3XuS/vJuYMtS8V
	1JfV8dBVh7y0xi3kDN2PICpS+uQ79WdwunwTv5iGBEEC1sjyHTjecv9zjABu2DekC45+vc9A9eY
	D7yv8OATnPq3oWjA/tmD2L6UZy65IffkR+x/HfMhcKdqcZNi6nikcEkc6t5n83XDqqpog=
X-Received: by 2002:a05:622a:494:b0:535:a5fb:645c with SMTP id d75a77b69052e-55e99224231mr12427451cf.71.1796933606276;
        Thu, 10 Dec 2026 12:13:26 -0800 (PST)
Received: from fedora (ec2-52-70-167-183.compute-1.amazonaws.com. [52.70.167.183])
        by smtp.gmail.com with ESMTPSA id d75a77b69052e-55e9a78f1b2sm1545971cf.23.2026.12.10.12.13.25
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 12:13:25 -0800 (PST)
From: Stephen Smalley <stephen.smalley.work@gmail.com>
To: selinux@vger.kernel.org
Cc: plautrba@redhat.com,
	omosnacek@gmail.com,
	jason@perfinion.com,
	jwcart2@gmail.com,
	cathy.hu@suse.com,
	Stephen Smalley <stephen.smalley.work@gmail.com>
Subject: [PATCH 6/9] libsemanage: test layered policy record lookup after an open error
Date: Thu, 10 Dec 2026 15:13:05 -0500
Message-ID: <20261210201308.28330-6-stephen.smalley.work@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261210201308.28330-1-stephen.smalley.work@gmail.com>
References: <20261210201308.28330-1-stephen.smalley.work@gmail.com>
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

Exercise a failing high-priority policy with a readable lower policy.
Repair the high layer and repeat the query on the same handle both
inside and outside a transaction.

Reference: ANT-2026-GSKKJRAO
Signed-off-by: Stephen Smalley <stephen.smalley.work@gmail.com>
---
 .../tests/regression/test_ro_store_policydb.c | 56 ++++++++++++++++++-
 1 file changed, 54 insertions(+), 2 deletions(-)

diff --git a/libsemanage/tests/regression/test_ro_store_policydb.c b/libsemanage/tests/regression/test_ro_store_policydb.c
index ff58f4521f41..3d5310d0b7f9 100644
--- a/libsemanage/tests/regression/test_ro_store_policydb.c
+++ b/libsemanage/tests/regression/test_ro_store_policydb.c
@@ -7,6 +7,7 @@
 #include <stdio.h>
 #include <stdlib.h>
 #include <sys/stat.h>
+#include <unistd.h>
 #include <semanage/semanage.h>
 
 static char root[] = "/tmp/semanage-ro-store-XXXXXX";
@@ -81,9 +82,49 @@ static void check(int in_transaction, int expect_bool, int expect_port)
 	semanage_handle_destroy(sh);
 }
 
+static void check_error_retry(int in_transaction, int denied)
+{
+	char policy[256];
+	semanage_handle_t *sh = semanage_handle_create();
+	semanage_bool_key_t *key;
+	int exists = -1;
+
+	snprintf(policy, sizeof(policy), "%s/high/store/active/policy.kern",
+		 root);
+	if (denied) {
+		install_policy("test_bool.policy",
+			       "/high/store/active/policy.kern");
+		assert(chmod(policy, 0) == 0);
+	} else {
+		assert(symlink("policy.kern", policy) == 0);
+	}
+
+	assert(sh);
+	semanage_select_store(sh, "store", SEMANAGE_CON_DIRECT);
+	assert(semanage_connect(sh) >= 0);
+	if (in_transaction)
+		assert(semanage_begin_transaction(sh) >= 0);
+	assert(semanage_bool_key_create(sh, "first_bool", &key) >= 0);
+	assert(semanage_bool_exists(sh, key, &exists) < 0);
+
+	if (denied) {
+		assert(chmod(policy, 0600) == 0);
+	} else {
+		assert(unlink(policy) == 0);
+		install_policy("test_bool.policy",
+			       "/high/store/active/policy.kern");
+	}
+	assert(semanage_bool_exists(sh, key, &exists) >= 0);
+	assert(exists == 1);
+	semanage_bool_key_free(key);
+	assert(semanage_disconnect(sh) >= 0);
+	semanage_handle_destroy(sh);
+	assert(unlink(policy) == 0);
+}
+
 int main(void)
 {
-	const char conf[] = "store-root = /rw\nro-store-root = /ro\n";
+	const char conf[] = "store-root = /rw\nro-store-root = /high:/ro\n";
 
 	assert(mkdtemp(root));
 	make_dir("/etc");
@@ -97,11 +138,22 @@ int main(void)
 	make_dir("/ro");
 	make_dir("/ro/store");
 	make_dir("/ro/store/active");
+	make_dir("/high");
+	make_dir("/high/store");
+	make_dir("/high/store/active");
 	install_policy("test_bool.policy", "/ro/store/active/policy.kern");
 	check(0, 1, 0);
 	check(1, 1, 0);
 	check(0, 1, 0);
 
+	install_policy("test_port.policy", "/ro/store/active/policy.kern");
+	for (int transaction = 0; transaction <= 1; transaction++) {
+		check_error_retry(transaction, 0);
+		if (geteuid() != 0)
+			check_error_retry(transaction, 1);
+	}
+	install_policy("test_bool.policy", "/ro/store/active/policy.kern");
+
 	/* A policy in the writable store shadows the read-only one. */
 	make_dir("/rw");
 	make_dir("/rw/store");
@@ -111,6 +163,6 @@ int main(void)
 	check(1, 0, 1);
 
 	assert(nftw(root, remove_entry, 16, FTW_DEPTH | FTW_PHYS) == 0);
-	printf("Read-only store policy records: 5 cases passed.\n");
+	puts("Read-only store policy records and error recovery passed.");
 	return 0;
 }
-- 
2.56.1

