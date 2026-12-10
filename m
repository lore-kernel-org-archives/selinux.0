Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.160.169
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796920793;
	b=r51tSxZ0z5JdmWvTe7scE2bmUavA3o9vuDNtBg62UmzZx539UrbS27fLSWBGem11x1ru
	 lG/hALQc04QFWTeHON29aD7WBZM9yvelX4JP3NFEJ0ol4gYMD6OLxlz2MqnuJ5zt5jV7h
	 9DfcRRrFTJ3chbtvwCNjfwHCrN6GLNwQGLv72mXA3EwgwAaCs9KlCHDX7zn8S7MUshViF
	 aMP6NIElRfyYGhs3LGjmY23pkdobfCldj119g1GZf8jE2WvjO8VolUbzCQDHwuS2rFXH+
	 omgQTpP2w/ciClNOkRDhfOMT/APYrHuWTKxLiFvEscCf/roVVMiYCVL1egkmf+//ppQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796920793;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=RZcIOe8qfmmutc+vr1MTnr6nEDu2j/BbqWzEVQDLT94=;
	b=Hwb9G+Cg0gOsLHwsCEmD1ITX1ssNYpklkUtLQs015Lop2IORH7hz2mqYQY4p+zfmuAF9
	 4Kngv0T9fLPcMafKujEeDCb0Az2RmuayBJY8XqMNUk4tlfe6+RJJ+WOiKVb07faOsJ/+l
	 atlVGpKSClnMf/S7Qn8tFZqrq/Gw0Kc2bEED40vKrS5JRjT6Z7GRWYxF0as1AtTSeTTo7
	 D7PlQIp74z9qlC7U7gUdaAIYt0EWSfRKBVZZswpt0xt4sNbsQlV6rlJtRYeXqaA81jZUy
	 elny/IJKwzhxHQ6U2m83knMvJ4E9upt1k6c72ZQ3UCh6xaenuBiXZXsEQbqFrh05EdQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="Z/qHLh7Y";
	arc=none smtp.remote-ip=209.85.160.169
Received: from mail-qt1-f169.google.com (mail-qt1-f169.google.com [209.85.160.169])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 07052606A687
	for <selinux@vger.kernel.org>; Thu, 10 Dec 2026 16:39:52 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 07052606A687
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Z/qHLh7Y
Received: by mail-qt1-f169.google.com with SMTP id d75a77b69052e-55d846e884eso5507391cf.2
        for <selinux@vger.kernel.org>; Thu, 10 Dec 2026 08:39:52 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796920792; x=1797525592; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=RZcIOe8qfmmutc+vr1MTnr6nEDu2j/BbqWzEVQDLT94=;
        b=Z/qHLh7YJu7Whw4RrvFKpEcxvWTqPqXbFfexJkLvB/0fZ63t3uqymeiXtmyayU5IFZ
         e570rxnO6smV8pPSVbqmIH39KYWAX/KjZeG6WDWo4puERAeglQdtFdLh1ryyW8JvaORm
         XkgbTZdBnwXvCWBqiscGrPuJ0jTCqCt3C1PorKSeVErvRdHsBg1AFr/mGEdFK3FAPBwQ
         Og6do3VcTL90yB/+P3Pjj/rj3r3gsvCAr8NIQen4dHGHxzEP0LJsavRjUYm0+ZmetgSI
         NzUfyv1RzndPr5fky6p5gGUgYRY8xrzxn7VoF6P/aWSsYsZZEHR7fQLu6I44hdiUG0su
         cwqA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796920792; x=1797525592;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=RZcIOe8qfmmutc+vr1MTnr6nEDu2j/BbqWzEVQDLT94=;
        b=ZrBbRXmP6BHw6Qvv/myiH7HlzobTM+K0WO0NmMwC0kAqUQaNGzZZsuthob7E+OGVTG
         0KF6oUxpv5nd8NR7qbQ8znZa6IyFcShwLWYnUhepK3kUosksdvTzizDSrCZaPyoI0d+b
         kOwKUbuKDuMP+Ul1MlyaIAYFh95YIG6EVzb6kx61SzbIU5d5xaB7SGOOaKbB++OAMtYt
         NExzETcXOY8AH053gOm4pu6qNzXoOQDC0KTwuHzVn2S4m+tALdoUTBLF7CJ9nb6B/B2z
         rQW+Hd2fFeSd/fH/ldufI1zyjhQP7Veb2CG3KTGcI327unQi76DoXyrP0lnLkDlnRKRw
         qiHw==
X-Gm-Message-State: APuU4Z/fxE+UsdaW9aTGIedt119POFiKn9Fq/cvLR1PxJBR/aO8fyVz2
	3E6Hyai6w2GPwyttoI960tLsx7X7/RF59r1ZVuLhyI6ODvxHWGZl0/rlZZalHt6z
X-Gm-Gg: AZFdTZccoIhrUex852UAnw1uLFo0me60USg9SiVQsiLx21OM3kJO2f3+ZVMQYf97wFu
	sIDuj09Rk/CqTm+QyyaK+ilAsQNGE1nfYZ1ACIp4L/gDLl9ydfOU65a2g1mcgTFHbN5KKiOzImm
	DDASqwfh7+fjd0BbVvXEaFxSPTmoKe/aoR/3CrZr28O0T7AzOaAanMUB6MgVZ6/xYU2L9xtUTiW
	jabjp6HrIaWMme1NS8VFsym8oadX/b/fQt9EXI382mL6w4qIn9U3U1naexs7agLPvu525E4UQIc
	YAae/XF6JHFiIOhnaW7bAMF8b2oDxrJnwzB8IkwroaRdkSVE3GdvIzrPfCGu3o0HvooCPwOAdSE
	72ENOu6ckoY3pGSaLftaRQWs/YQmQXxl5oZXnqTg+aggIpM8jeP6rrBphG2hrtJq/8yShEh2ZAf
	1N5nOLzR7Uqml2ieuO/eLK/9uhy+lYr0oyEyVzQz7D/VwRRtRpSdgPVKH/xXy2czbkh11IM5nkE
	0w2e3IdbPgEa7gxL4urLwyrAACXPiaFjo0ewBWmTlohvyqQ16SquD0ozEowMmDbuWRYDsqErXZY
	ThFWHfrtxpU0rukwsK4bnVZRCTp2UyndqP7l9vcPMzXNEwb7q+8otDNQVJB6T/8hiC39KSP63Pz
	p7avTH4n4Jw8yyAB3KXb7lj/YZVMZbjc9yWPqNDhcEI5WANYEU3aDLfqF1uNGgiBIl3uH6LWZsB
	a9sMtaVyCXNx2ClPof2FPwbChTZ9w2Z3MGGnD5ThV2JN3v
X-Received: by 2002:a05:622a:4017:b0:536:6047:5223 with SMTP id d75a77b69052e-55e990e8c07mr3049431cf.49.1796920791326;
        Thu, 10 Dec 2026 08:39:51 -0800 (PST)
Received: from fedora (ec2-52-70-167-183.compute-1.amazonaws.com. [52.70.167.183])
        by smtp.gmail.com with ESMTPSA id 6a1803df08f44-923c318a79dsm45013926d6.39.2026.12.10.08.39.50
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 08:39:51 -0800 (PST)
From: Stephen Smalley <stephen.smalley.work@gmail.com>
To: selinux@vger.kernel.org
Cc: Stephen Smalley <stephen.smalley.work@gmail.com>
Subject: [RFC PATCH 29/35] libsemanage: test fallback filtering on new writable stores
Date: Thu, 10 Dec 2026 11:39:13 -0500
Message-ID: <20261210163920.26034-29-stephen.smalley.work@gmail.com>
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

Exercise connect-time and transaction-time store creation in separate
processes. Verify that self aliases disappear, vendor paths retain
their order, and previously borrowed path strings remain valid.

Reference: ANT-2026-L31PZ5MG
---
 .../tests/regression/test_ro_store_self.c     | 63 +++++++++++++++++++
 1 file changed, 63 insertions(+)

diff --git a/libsemanage/tests/regression/test_ro_store_self.c b/libsemanage/tests/regression/test_ro_store_self.c
index f02d137e01ee..541da68e33ee 100644
--- a/libsemanage/tests/regression/test_ro_store_self.c
+++ b/libsemanage/tests/regression/test_ro_store_self.c
@@ -10,6 +10,7 @@
 #include <string.h>
 #include <unistd.h>
 #include <sys/stat.h>
+#include <sys/wait.h>
 #include <semanage/semanage.h>
 #include "semanage_store.h"
 
@@ -90,10 +91,72 @@ static int remove_entry(const char *path,
 	return remove(path);
 }
 
+static void check_new_store(int create_on_connect)
+{
+	const char *borrowed = NULL, *vendor = NULL;
+	semanage_handle_t *sh;
+
+	assert(mkdtemp(root));
+	make_dirs("/etc/selinux");
+	write_file("/etc/selinux/semanage.conf",
+		   "ro-store-root = /alias:/first:/writable/:/second:/alias\n");
+	make_module("/first", "first");
+	make_module("/second", "second");
+	assert(symlink("writable", in_root("/alias")) == 0);
+
+	assert(semanage_set_root(root) == 0);
+	sh = semanage_handle_create();
+	assert(sh);
+	semanage_set_store_root(sh, "/writable");
+	semanage_select_store(sh, "targeted", SEMANAGE_CON_DIRECT);
+	semanage_set_create_store(sh, create_on_connect);
+	assert(semanage_set_default_priority(sh, 100) == 0);
+	assert(semanage_connect(sh) >= 0);
+	if (!create_on_connect) {
+		assert(semanage_ro_root_count() == 5);
+		borrowed = semanage_ro_active_path(0, SEMANAGE_MODULES);
+		vendor = semanage_ro_active_path(1, SEMANAGE_MODULES);
+	} else {
+		assert(semanage_ro_root_count() == 2);
+	}
+	assert(semanage_begin_transaction(sh) >= 0);
+	assert(semanage_ro_root_count() == 2);
+	assert(!strcmp(semanage_ro_active_path(0, SEMANAGE_MODULES),
+		       in_root("/first/targeted/active/modules")));
+	assert(!strcmp(semanage_ro_active_path(1, SEMANAGE_MODULES),
+		       in_root("/second/targeted/active/modules")));
+	if (borrowed) {
+		assert(!strcmp(borrowed,
+			       in_root("/alias/targeted/active/modules")));
+		assert(vendor == semanage_ro_active_path(0, SEMANAGE_MODULES));
+	}
+	assert(is_listed(sh, "first") && is_listed(sh, "second"));
+	/* A module present only in the old active tree must not be listed
+	 * after the transaction has taken its copy. */
+	make_module("/writable", "local");
+	assert(!is_listed(sh, "local"));
+	assert(semanage_disconnect(sh) >= 0);
+	semanage_handle_destroy(sh);
+	assert(nftw(root, remove_entry, 16, FTW_DEPTH | FTW_PHYS) == 0);
+}
+
 int main(void)
 {
 	semanage_handle_t *sh;
 
+	/* Store paths are initialized once per process. */
+	for (int create = 0; create <= 1; create++) {
+		int status;
+		pid_t pid = fork();
+		assert(pid >= 0);
+		if (!pid) {
+			check_new_store(create);
+			_exit(0);
+		}
+		assert(waitpid(pid, &status, 0) == pid);
+		assert(WIFEXITED(status) && WEXITSTATUS(status) == 0);
+	}
+
 	assert(mkdtemp(root));
 	make_dirs("/etc/selinux");
 	/*
-- 
2.56.1

