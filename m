Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.219.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796920793;
	b=fonfehpZ2szMNXlau+2hB6Ei3Yo6aqeHmkybF5Pi981Kwh4XZMHIYnvtIumU17EsNehz
	 sJL7/smou+vYTpp2rwOFgZ6Gl+rTCjOHBunfKm+tL6X7rEPo7XyKsBplAR77zfWaPYgFh
	 uAH+rglPxhVxm4H4ZGhuHNQyoqdW63DAwYg6ZIcEmvcXvgMmRWQsCZg/Nm96oM7PdJjAv
	 PLNmT1+JxgIvhlT6kK/OyZXOPX5hQ+QqxtbBKfp9Ha/bLbvlPFquFRjiU44RtftTkUzaI
	 A+KeN1jarlfNlBpvzEINYp9OrkRiRvbt6B6E2mN+JGDMBjrSVj1Nz1A04OSnXS4HoYg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796920793;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=nixw3i+P1+pHbT1kdGUYKitHK1/Ie+1QnsogCDebUJ4=;
	b=KyclmjcpPQkQocglphKA36xbybc96OUzONh2aPfMcLM6e04DGEX/R20QFRFxMwgbMNXU
	 WjyDKUwSwjYggBhbue2UeoDH935XSUw2RlhYl24dUQ8VZdgK1zbIRMeS2nYFjOvUZ8ULg
	 CY4uj5McCEP29Isi2A2F7XT1MJx8LamydlXo6nj6mI8bgL9P0ouSPkOvPM7yxLF59alof
	 p82aOrPMfq/MWhXCnTeOTZAz6zjA84TuqAzQAtdsAao8c13dgf67f9HlGN5Z03ruUuGpq
	 Nnb1BHkXsjkAdU3sHIJZ7TdCH6ru88bPr2PEVO68Y4fDlys5l2y58QSC35pCIl369xQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=aWl4cawA;
	arc=none smtp.remote-ip=209.85.219.41
Received: from mail-qv1-f41.google.com (mail-qv1-f41.google.com [209.85.219.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BBBDC606A684
	for <selinux@vger.kernel.org>; Thu, 10 Dec 2026 16:39:52 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BBBDC606A684
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=aWl4cawA
Received: by mail-qv1-f41.google.com with SMTP id 6a1803df08f44-921e1922e92so107196d6.3
        for <selinux@vger.kernel.org>; Thu, 10 Dec 2026 08:39:52 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796920792; x=1797525592; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=nixw3i+P1+pHbT1kdGUYKitHK1/Ie+1QnsogCDebUJ4=;
        b=aWl4cawAVXDy2G2oGrWidbQKDjtx9LB2BU+v5LyHJXkVRV1yP8ZQR81Y5yuu1tlNDn
         ZZiVyEAdhf7UiAGF3VocpqMMc27oB+Jumu/C01yuJHOnVECuH2MQR5JMM/riWAwrVk8N
         K+3EefgiDfo9RgHHKcrT3iqJandNKLJeUkfk5Il+1eqLj7jDuVn8nd/KwSbh52zyfq01
         Su8wmDd//dPs0U3ywxgzOHqVR8uOjFRFtLiT9d4q3BmyWwwPYnL9C/tgizp8LgKzYQnm
         i7jur4+7yJamQ65riU3vR5wjbZxanB31F5jnPyzfaC5VaR4wke3lhvrLMWbtq9+8qMg8
         58hQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796920792; x=1797525592;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=nixw3i+P1+pHbT1kdGUYKitHK1/Ie+1QnsogCDebUJ4=;
        b=TjxVz404RI0tVMRE1BLygieqCcvq31G0kpFsfFNa750TJoXOYoDSX8JMF08sxblaPJ
         6MFlWdssM1Lr0zV0WEJBTYZNEMG1tLPKOCKKHdLBq6rLenyR637q3d7Vr0nv/W5bcgQ6
         T+0+AfKcw3wm7zIC99I/Wa+0wyWIKI9ZWEY0x/cJP5km8x30ki+MXvstjbKDzowz7UBb
         Q0LxRrRLiGJLEerH1w4DEBVK7E7JPEdVpHY96BvOBt7r4MyVa3JdSHCfnJ5x229yZ2tS
         KKqH4t/V+hMj+SBPMg23Z/zgqZDLQ8RQq4zCihvipHF85xoOudiV4FN4tWUdoyK0vohH
         yHYA==
X-Gm-Message-State: AB4q+uHiDizzNZG4eCn1WXo8ndit5hlVE8IFGWhjdeuyY9nkFgaJ0E/e
	0vccJbW44kuafI9Neai1PnHVVxbwKkC5G8IGm4W8ViKw7wSQ0wa01YNVNdGsE0a+
X-Gm-Gg: AZFdTZcASbSXTFQRCDIsrrETKD61THSOOXETisBHKLmABNmidF6jQNEaNprC0Xmz5FW
	Jkrvcd6nn/Bm1w+DCslxl3TyaeZz5Fnh1LQs5tIatWJN1jo6zx20MKnA2POJQ1TYH4bzbJU3ZbM
	E3Vboqdwidx0A9Y/4DtqejpfBuOniPy2VDkQM/I6rC0sa6h6Z0JDE92BjKdPJCfah/dz9Y0IAIa
	xzYjt8qBmSG36cF4fXbNwO4RP9JWdCntxA25f6ls9xVdUZN4k5tdLg70i5xU9Lf9vVYpJVY6kPv
	jCFtE8oJo/qoBRQJuzMMZuZ2nq8QuJkwU3oRAtG+owPBibxI+zOnXWyK350c5mclS+ca9G2KxS1
	t3ziKt1LZu5pJOWsjq7Zt96AbilcV3Qs8lG4LfNOvh/Tcs4R/bnXZbXzN0fAD4emO9W8+ZtSEE6
	AnFqECAyFwqqg96ijPUzEsIyxYQDVhdSP0GYBYmPxQdZP89KQIGpU0QvgoXXDFHv92JvYix5bYC
	kshIrWxhiIfIDpk+5fJwZ1ShvOuxX7qYMT58vXBViNQnOFsyyc60Yf4Tn40kKnxdREZvK5SKp/a
	88vXuD8gJlTOCElu6RiSwqX43E+UTskXIw2wbjzIb6SRWR8jx3icomRfO8TtcbMFJ9qAjZUzVo5
	d7/LpPOxxCZFYQOMH/noLRjrH4WjjP7Rrc+4eyXTRYOXrjZpkqMn0p+eLVGv7y+dprdaC4Ff27T
	0SHJrtq4m3Dex4zHBcevRm7TjStBxFCSoU4nqAHz0DjRU0
X-Received: by 2002:a05:6214:6346:10b0:923:e145:82b2 with SMTP id 6a1803df08f44-923e14584cbmr6297206d6.5.1796920786375;
        Thu, 10 Dec 2026 08:39:46 -0800 (PST)
Received: from fedora (ec2-52-70-167-183.compute-1.amazonaws.com. [52.70.167.183])
        by smtp.gmail.com with ESMTPSA id 6a1803df08f44-923c318a79dsm45013926d6.39.2026.12.10.08.39.45
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 08:39:46 -0800 (PST)
From: Stephen Smalley <stephen.smalley.work@gmail.com>
To: selinux@vger.kernel.org
Cc: Stephen Smalley <stephen.smalley.work@gmail.com>
Subject: [RFC PATCH 19/35] libsemanage: test layered policy record lookup after an open error
Date: Thu, 10 Dec 2026 11:39:03 -0500
Message-ID: <20261210163920.26034-19-stephen.smalley.work@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261210163920.26034-1-stephen.smalley.work@gmail.com>
References: <20261210163920.26034-1-stephen.smalley.work@gmail.com>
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

