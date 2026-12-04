Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=117.135.210.2
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796360685;
	b=etr7N059dtgVwxWjUhm5QOTYUcnTBeNEp0lv3XYHAnDpUTZiUm1FBNctGWGy4JuHz0fg
	 EvGGKyMtKqOJqH5kid+mQr+qn4COAgdDJcJvpdI+LObDhMaUIf/60FHFLaM/1mL5wFGdq
	 RHNmSnuhEuJlJgPFZ9n7F5LD6Xc9pbpG8zyjKjsrPuAAWHklGDM0JYX9c7R6Lp/lwf8ld
	 MHXyN7oYOnMfapnRHm5sY7CfIOGpwlCL1CEquCzPbwp5foh7RP1G6c9hTQ+zWJD5cXYF6
	 ZvNoUlvHFC72MH2XeQxGjybBw1ikB2JINqSkM3kbg11uD3pXw34WFapoI6HcSA8l8rg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796360685;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-Id:X-Mailer:MIME-Version:Content-Transfer-Encoding:
	 X-CM-TRANSID:X-Coremail-Antispam:X-Originating-IP:X-CM-SenderInfo;
	bh=w9HFUjdC3Q79oyOGJ/7CM0aHY/r9e73e5Nl2JeSD77g=;
	b=2ow80+7cVgbI3JvYkWBDgii5UrtxbY5K8tTea48kMouAtPY/FO6LsHw19uf9oOpjIwn2
	 GlzatrvPHnxMChxgxfz7HT9w5+fEFqybjdbIN+6ACunu7dCtl7W4fEq51EEKKPsrcqYpv
	 rx4oYBE4zZW7M+gBfUWJulHcdaQc4qA5toVgU6x74UE5apraaVEbQqOf/KLtd9y/Hx+VZ
	 9a29ldKzgUnqfQM0UvQe0iA2ch8dEz03BATxS0SKQmrlTMtdNKVay0TGJGb2UVjc2+ei0
	 SaM3JjK1LO+qK9SgKxjY4f93bUQDCcNXbLTuv6kQygItrMDIPgc6fLkGaJfFKfJODcw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=163.com;
	spf=pass smtp.mailfrom=163.com;
	dkim=pass header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=ndEFLaWJ;
	arc=none smtp.remote-ip=117.135.210.2
Received: from m16.mail.163.com (m16.mail.163.com [117.135.210.2])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E794A606A32F
	for <selinux@vger.kernel.org>; Fri,  4 Dec 2026 05:04:42 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E794A606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=163.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=163.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=ndEFLaWJ
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=163.com;
	s=s110527; h=From:To:Subject:Date:Message-Id:MIME-Version; bh=w9
	HFUjdC3Q79oyOGJ/7CM0aHY/r9e73e5Nl2JeSD77g=; b=ndEFLaWJQP8egR4qbr
	+0TLC6P/ybmx+MgFmNrg1b1kzepOLnE74aliYrsK7y/HPds8S4vyKq3B7yhxpII1
	OTdF8ePAt/lADa6qzaOKA1OiTqCjF51sYHqmTtjxsWosGT9yfLYv69D1ilAVB7k9
	7FcRw7auQAPZWDcN8pna/QwBc=
Received: from localhost.localdomain (unknown [])
	by gzsmtp5 (Coremail) with SMTP id QCgvCgDnd67JSRJrHhQZJw--.43489S2;
	Fri, 04 Dec 2026 13:04:10 +0800 (CST)
From: Haoxiang Li <haoxiang_li2024@163.com>
To: paul@paul-moore.com,
	stephen.smalley.work@gmail.com,
	omosnacek@gmail.com,
	cgzones@googlemail.com,
	hexlabsecurity@proton.me,
	jmorris@namei.org
Cc: selinux@vger.kernel.org,
	Haoxiang Li <haoxiang_li2024@163.com>
Subject: [PATCH] selinux: Free MLS range category bitmaps on load failure
Date: Fri,  4 Dec 2026 13:04:08 +0800
Message-Id: <20261204050408.1459808-1-haoxiang_li2024@163.com>
X-Mailer: git-send-email 2.25.1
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
X-CM-TRANSID:QCgvCgDnd67JSRJrHhQZJw--.43489S2
X-Coremail-Antispam: 1Uf129KBjvJXoW7AF1fCrW3GFy5tryrAr4Dtwb_yoW8GryDpF
	47Kayq9rs5tFWxXr4kCa17WFyYgayrW3yxGFWrWwnIgwn8Xr1vg3W0kF1Sgr1UArWkJF1Y
	qF4avan8CryUuFDanT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDUYxBIdaVFxhVjvjDU0xZFpf9x0pNzuAUUUUUU=
X-CM-SenderInfo: xkdr5xpdqjszblsqjki6rwjhhfrp/xtbC7QrjUmsSScoq-gAA34

After mls_read_range_helper() successfully initializes an MLS range,
range validation or hash table insertion may fail. The error paths
free the range structure without destroying its category bitmaps,
leaking the allocated bitmap nodes.

Destroy both category bitmaps before freeing the range if validation
or insertion fails.

Fixes: 2f3e82d694d3 ("selinux: convert range transition list to a hashtab")
Signed-off-by: Haoxiang Li <haoxiang_li2024@163.com>
---
 security/selinux/ss/policydb.c | 11 ++++++++---
 1 file changed, 8 insertions(+), 3 deletions(-)

diff --git a/security/selinux/ss/policydb.c b/security/selinux/ss/policydb.c
index fe0c0792583f..d2ebe53222c7 100644
--- a/security/selinux/ss/policydb.c
+++ b/security/selinux/ss/policydb.c
@@ -2276,18 +2276,23 @@ static int range_read(struct policydb *p, struct policy_file *fp)
 		rc = -EINVAL;
 		if (!mls_range_isvalid(p, r)) {
 			pr_warn("SELinux:  rangetrans:  invalid range\n");
-			goto out;
+			goto out_destroy;
 		}
 
 		rc = hashtab_insert(&p->range_tr, rt, r, rangetr_key_params);
 		if (rc)
-			goto out;
+			goto out_destroy;
 
 		rt = NULL;
 		r = NULL;
 	}
 	hash_eval(&p->range_tr, "rangetr", NULL);
-	rc = 0;
+
+	return 0;
+
+out_destroy:
+	ebitmap_destroy(&r->level[0].cat);
+	ebitmap_destroy(&r->level[1].cat);
 out:
 	kfree(rt);
 	kfree(r);
-- 
2.25.1

