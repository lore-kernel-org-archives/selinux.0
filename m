Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.222.173
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796737186;
	b=0KtcymjmE3dYPzqwhtcRSYofGH+S+Lxw7oPfPcwejt8HIb3Yn0QnM7psvk/Nlua8h3tk
	 ZWgDUBDZ1dirvBVeSHVG02pQUB9ehllbf6pg1oVMHlzE/o079NWknXg95brtOYmBa41ck
	 ntwOYatgBwq3yj9HrldukNdiHSUgC+RnJcOfmDcis8gDp+WOzxiKiiamoi4BKtMrK1dQ4
	 w/m5n3tGji5zJKjnX3HvmrQgohIe7hpLhNiEUeMUPOCXuezRbj+mITCpuIc6hTreJxElH
	 HIb01LITUfrItNKy4ryQefNiBw1rS8aUxClWWnZBuy0werZyDhKnfpG2NRdVNrmowzg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796737186;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=mrIYrFfOI3bEw18iNqn5JMCVkyQHwkKCgRF7gIG6jZg=;
	b=xdDWE6tndYY+rXHuO4PTDeWgaNhKJ6ROXu8MDOCtLaSPHcXbri7eReo9hmF6HNC+t98H
	 Mc7ON1SMxXksgKLjv3qSdTZ18RxrEEUnQvU+fEs7XcQQAYXR+27YWmii0U68OqIl3lB5I
	 6EWkSHN9ZYadKFPhX2Vgt+n8ffPaKpZHusrOcRcQIdRJh8zqrZtImP12btA6K3g4EtrNu
	 NFcFn9J+8bw8nkh0ZBtKDyiQazw6HK84hdZBg8UrypZVgefgVG8UMkmM6fMCAlwuQsAEe
	 /HIHK/WbIeBsV4dMpbNJyj7SnJ/1nLIVrIuiAJetU6OfgXvB6cIan1xL4TK6IIY10KQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=tSHElFZi;
	arc=none smtp.remote-ip=209.85.222.173
Received: from mail-qk1-f173.google.com (mail-qk1-f173.google.com [209.85.222.173])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B9000606A333
	for <selinux@vger.kernel.org>; Tue,  8 Dec 2026 13:39:45 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B9000606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=tSHElFZi
Received: by mail-qk1-f173.google.com with SMTP id af79cd13be357-94965745d92so449950085a.2
        for <selinux@vger.kernel.org>; Tue, 08 Dec 2026 05:39:45 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796737185; x=1797341985; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=mrIYrFfOI3bEw18iNqn5JMCVkyQHwkKCgRF7gIG6jZg=;
        b=tSHElFZiiUut8usjdo7EUuJKhmMnjIxSaNsjsOVyTMB1A3FrpO2RaRjmpPm3nbLVMy
         hLE9oRjTSYHFLe8nfPaRi7lTe9YSUKahjCw/j+9RfnLVBPJ/tx1cvW1zWIOghjASo198
         0CF7Xos0TA9B/riBZWIWZQ2k5XCVvN8dtlzvERRmQcDt7u5wVhCNMdRArQCW9Y+BcYPr
         aDR0Y5auKa/pCo22q9VEoiBsEsk0km0obYyEDAO2gtDZEuqu1v6ZQOcoR/aclqW9BzrQ
         CAbJHimArQ9gvH0hMBGIT7IZs3PswEF0QCxJD4om9gk6vyqIlkSWaOGsa65sLHaw0FUC
         fLTQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796737185; x=1797341985;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=mrIYrFfOI3bEw18iNqn5JMCVkyQHwkKCgRF7gIG6jZg=;
        b=vEJsgvaQeqNgTYAuVHNMTWALcJsqtN10/F6s5++tJOWr7qCmqxFmfxMGFwX2dC21VK
         dlEYljwdRbmIQ0gZ0d6MllaXuz2BlZM89DscjfVgq5yUILCGOxq1GK4moBHy3XYb4cy4
         cgD3fdXgVQK5TzlXch1pw2xMLUMeY1GS/p392AoMY3ClHotbuO1MjCWOfxcly3SKhMc4
         fhrDjpFC6fhLwMfAZqm68dkJQuTbUQJT7ZTc0LEh+BXLLk6q6nlBJxDxY37rogNxYndV
         3ajzp0j6WzC8K+yaKEIflRXINzMosv+Xc8uzp+KuxD5hsOLkyZO4sqn2dobeZ8MMVPBE
         xgOg==
X-Gm-Message-State: APuU4Z8fg/B3uYVesinyfUm6SOLHbyhU61KG1ojNebbvjg/13ah40g1l
	zbczMviQU/E+oXLfFYeJ0PlTxqPptc9r4OsZY8Cr0Es9lXZ7nVbSd4VLXViMPplL
X-Gm-Gg: AZFdTZc6s3r4dajScqwQ6JzlaE3WdKw/nHiH6ykxUEWLekxUS4Qb+mR4g9lOHRg+Hru
	JHf/BwagASU98xy11cOThSIP6uP8zQl/5BriBYNTKyd4h+HkxytMoRCuDNaB9l+wOrNs2mT9U+v
	DGLKSomgYsh2whpC+yDmqPI5Z9Lq42TJy8bhzbW6p+VINY2Wdwo7/qiaEPpW3Ni8QU/yvsWLUnP
	DHrSyny42bYYVtLTCrvvQxeVfpG+97JHwtm1EQBMeE3yNjC0eDKK1AuE1SROgSkS7fikNSnV8d3
	GAGpB9Xdn3Io9rsfwt4CurQLOFcu7EV3VsUMMDR4JNlIiWAKIx1Cfy9GcU7ueB/HNd6dJMHstSE
	RuSyKEjd/tEqKULjhxen95XHh4T0yxRQl2nbpsoZa3S8nhlA9EBgL5MCl7fhfxvkJr6ndeDNt8d
	aY8lh0H2KPBd3qKqMw7e5zV1Fjj02VKuYSjQKZmIEL0MsjShEPBjgkZyYzMWXU6mJciRTTMRmMb
	d240db5QEq6hCkvB7Jd6qztUCm17295vMmAFK4KiiDeuRgeMungsXvhH7IqWGYOeXPkrSwQWm4a
	Cb2jbeF35u90njA7W9NzroIj7mMRw+la2zuQcJP/UPK60UjwD89JmIith7GnYWiEP0adN4D2egS
	icyu74oJqRmWzw17pjIa+1uyTVSkWjF/hkw3z0NAZKJACiWTkR07EGpgeTROLVF/V89fBFq7aDb
	K7L1gbCSB7yLB9MccJ5gNEGEwbaQgUzMW7kn0I7Le9MUAagw==
X-Received: by 2002:a05:620a:444d:b0:949:68b6:db42 with SMTP id af79cd13be357-94a8279a627mr2100985285a.23.1796737184540;
        Tue, 08 Dec 2026 05:39:44 -0800 (PST)
Received: from fedora (ec2-52-70-167-183.compute-1.amazonaws.com. [52.70.167.183])
        by smtp.gmail.com with ESMTPSA id af79cd13be357-94a7f4787a8sm1190273485a.15.2026.12.08.05.39.44
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 08 Dec 2026 05:39:44 -0800 (PST)
From: Stephen Smalley <stephen.smalley.work@gmail.com>
To: selinux@vger.kernel.org
Cc: plautrba@redhat.com,
	omosnacek@gmail.com,
	jason@perfinion.com,
	jwcart2@gmail.com,
	cahu@suse.de,
	vmojzis@redhat.com,
	Stephen Smalley <stephen.smalley.work@gmail.com>
Subject: [PATCH v2 7/7] libsepol/tests: exercise scope promotion in a binary module
Date: Tue,  8 Dec 2026 08:39:27 -0500
Message-ID: <20261208133927.5978-7-stephen.smalley.work@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261208133927.5978-1-stephen.smalley.work@gmail.com>
References: <20261208133927.5978-1-stephen.smalley.work@gmail.com>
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

Require an alias in the global block and a disabled optional block
before declaring it globally. Round-trip the module before linking and
check that expansion retains the global alias, but not the optional
block's type. Without the scope ordering fix, linking reports an unmet
global requirement for the alias.

Signed-off-by: Stephen Smalley <stephen.smalley.work@gmail.com>
---
 .../test-expander/alias-optional-module.conf      | 11 +++++++++++
 libsepol/tests/test-expander-alias.c              | 15 ++++++++++++++-
 2 files changed, 25 insertions(+), 1 deletion(-)

diff --git a/libsepol/tests/policies/test-expander/alias-optional-module.conf b/libsepol/tests/policies/test-expander/alias-optional-module.conf
index f74165fa..a32df221 100644
--- a/libsepol/tests/policies/test-expander/alias-optional-module.conf
+++ b/libsepol/tests/policies/test-expander/alias-optional-module.conf
@@ -2,9 +2,20 @@ module alias_optional 1.0;
 
 require {
 	type alias_opt_t;
+	type alias_opt_mod_global_a;
 	class file { read };
 }
 
+# The global block requires the alias before declaring it. A disabled
+# intervening requirement must not become the alias's declaring block.
+optional {
+	require {
+		type alias_opt_mod_global_a;
+		type alias_opt_missing_t;
+	}
+	type alias_opt_promotion_skipped_t;
+}
+
 typealias alias_opt_t alias alias_opt_mod_global_a;
 
 # Enabled, the alias must be expanded.
diff --git a/libsepol/tests/test-expander-alias.c b/libsepol/tests/test-expander-alias.c
index 8f4ca10c..9cbcc7a9 100644
--- a/libsepol/tests/test-expander-alias.c
+++ b/libsepol/tests/test-expander-alias.c
@@ -6,6 +6,7 @@
 #include <sepol/policydb/expand.h>
 #include <sepol/policydb/link.h>
 #include <CUnit/Basic.h>
+#include <stdlib.h>
 
 extern int mls;
 
@@ -24,11 +25,15 @@ void test_expander_alias_optional(void)
 	const char *const disabled[] = { "alias_opt_gone_t",
 					 "alias_opt_disabled_a",
 					 "alias_opt_late_disabled_a",
-					 "alias_opt_mod_disabled_a" };
+					 "alias_opt_mod_disabled_a",
+					 "alias_opt_promotion_skipped_t" };
 	policydb_t base, mod, expanded;
 	policydb_t *mods[] = { &mod };
 	const type_datum_t *type;
 	unsigned int i;
+	void *image;
+	size_t len;
+	int rc;
 
 	if (test_load_policy(&base, POLICY_BASE, mls, "test-expander",
 			     "alias-optional-base.conf"))
@@ -38,6 +43,14 @@ void test_expander_alias_optional(void)
 			     "alias-optional-module.conf"))
 		CU_FAIL_FATAL("Failed to load module");
 
+	/* Exercise the scope order seen by a linker reading a binary module. */
+	CU_ASSERT_FATAL(policydb_to_image(NULL, &mod, &image, &len) == 0);
+	policydb_destroy(&mod);
+	CU_ASSERT_FATAL(policydb_init(&mod) == 0);
+	rc = policydb_from_image(NULL, image, len, &mod);
+	free(image);
+	CU_ASSERT_FATAL(rc == 0);
+
 	if (link_modules(NULL, &base, mods, 1, 0))
 		CU_FAIL_FATAL("Failed to link module");
 
-- 
2.56.1

