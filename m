Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.222.179
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798492139;
	b=bH870gwo+pfg9lpPrBmaVqp77GeXfFolw4pSKKTL89WRBYtFSUv/pILJrj31m4t9YOPS
	 FdlaOvlAppA4I2tGiKH4w3K+8dAup5VG7/pPogfp9PwzyqlNhLlPyEinpnLy4mEn+Xpf1
	 jmHa+8AZzQUC6mCpRU3GRKkBOdsRVeotMqB2UVEuWhOK4TIOnf4cZtrUd0S1G9XQSO+iT
	 I/wXgBZEFj82LY/QaizoSHX7OsiqbPnsfb7oOwascn1bo7dzIemlIANvN1vTNUptCU6/v
	 q9OjmKaRPhtYC7/8D1zeS2yc829unAh6b3/UD6llh/SK0CM6TutdSmzJqD0LhVc1BoA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798492139;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=MhVnK8SwgmVNvAnA2XjlXEuFsxIGtd6tmo/QR74I9Hw=;
	b=Yje/ccp9T5YreReTt8HbNh+VEcagNt/GJt890tu2OYAqwfovERk+ZCYk9COStmyulZkE
	 DOv822lsON3JhOpodpSqvA+qSEtSyX9qp/6nERcNYx3t7e0857GyUms9SeB4Rlu0wWdnk
	 gq7CNVnV22DqcSrfgXzSg1cxk0E4yVBGHu3bXAJCamm0+kly/iPpesMQEWgkK+NkQFccN
	 jdW6dmsHBzaOBnFJV2CA9rGbWBRivhM+g+xrPS2tsqRx6ucDTCyHhIOfdVFa5d7LqZ2uV
	 GG0iP3raUlCkhI506Wb7equIs5ZOkkE0ErOiPUUVaeY5bKviqE07feenCGjw+CeHg/Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=uhaHIjsv;
	arc=none smtp.remote-ip=209.85.222.179
Received: from mail-qk1-f179.google.com (mail-qk1-f179.google.com [209.85.222.179])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 73BB6606A68A
	for <selinux@vger.kernel.org>; Mon, 28 Dec 2026 21:08:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 73BB6606A68A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=uhaHIjsv
Received: by mail-qk1-f179.google.com with SMTP id af79cd13be357-952a565e2b2so395821185a.1
        for <selinux@vger.kernel.org>; Mon, 28 Dec 2026 13:08:59 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798492138; x=1799096938; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=MhVnK8SwgmVNvAnA2XjlXEuFsxIGtd6tmo/QR74I9Hw=;
        b=uhaHIjsvHeeosjQ2BV/LO7L6DNg/I0gml7JVlivf6SuZ9xnwGbh+5i7viJjZQGNt/d
         Z0/Fd8FCoeeVlIUpL7t5aqpoOim66x0l8NN6algWXWd03rxzIV4FNE2vUAw+t7/ESqAD
         Fxnph5yv93bRW6zuHBhi9l6gbmZdw4BquQzltFIIN/wbI9qQoQUFyF+S9/iAbXWVc4qy
         V7RGF6lvBO7Y5pySNw8BovzJE+DAEk4m1lrjVuqaKeIWvqaAhoF1C4HJEsQn6axhwD3b
         Httm2dRSszGnvP4sQ+IJYRiQNToF1/jlgRYUfzE5dSHRjnKt5/DE+nFKAWm+GfCLsMJz
         LEWg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798492138; x=1799096938;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=MhVnK8SwgmVNvAnA2XjlXEuFsxIGtd6tmo/QR74I9Hw=;
        b=gjBN07PoN2W8nedHuHrDyVudE9pUbw1oOT6/HgjqDO28dQg98uwqcwKKhnNOAhhO3z
         PvdBZ3DVE0aGhc5gGy7HoVPCdQBkcSxD829esWTjbOuqpJE7CkLcxFnlmCHRhraxlkKb
         toBgQC+YdBLlKZKL4G43aryy6aCoQ4KMASa49cH1h5qgm3MFSTWx5p8xGxJ+AcWIGjFf
         aDJP2Kga4HmL4RAFcBk47lDGgUsEBFXSgCQ+loQs5xTF3xcl2uYb8nyPw6dW1hE43Yno
         lATBZ0ksMLVPkjOoqfsQkA1GR+udYloXf1ZF8eiOe6nAH+4Hqt7oDBaV0YrmE16Nag/x
         VV3g==
X-Gm-Message-State: AB4q+uH0dAe5Mczr2ONc7hqoV8BJ+AjY8c0R37GRBLOjJEtN+LWwR+Bo
	dT/LvQoWxJq0yCoAdfPBoBWT4oBqMpjXEQMhQSN62ItMzmp9N/t/FLn1+SfbeAzB
X-Gm-Gg: AZFdTZfH71JFV1//Ky9mCsrws/1ow2jJLDg8ZtFrP2b1nuHnEwconE5ZYzZ/TZyF+wu
	ZrhnN+Lo1u3UlQYW9BztabPIJYL5V5TRUZQpHRc2M0HQBi9SfxtCrRwlmEvJ7pdbbk1yfgFLzaW
	mAUkGB9JciTUarnB9eR2A/hYHnTkR+rjREY5SJ3oAtWyyIUsaByWNRD95vxvHl/ajX9O3DntGC+
	YqV/dDT8dk96OTclOjopBM3LbjEil8RL8F6lIBHDhTPG0qnds00o7i2f/4HgLMUPFrXKUV8xvSA
	cLZeoGBTCXHBANjfLd6my/nGzS8yWXq0MB2CuljomSwa9IJH9B8qw+T+E3GgZt2fdXfZCnAVoFS
	NcLkmzLUcr4/YkVdK389RWlI7APBDr5PFKLmMWDMLn8ZJgPa3Vp0KQwssr0OO4WpbJY09pajn/u
	j0LXa5G7ZL+4Lv02ZoAaR4tqEwlNxERv6pFghrq4EYyX3unUKRxBM/lWYjHsHoYB4OLnuDEJwZH
	m6S0EAnI84R4v9tG4Xlz3NiF2UwtdOUUbXEB2U49YGWBlWsZpGA9uY/MwLaZxOO0xMHJ8tH5Q2A
	Pp4BtR9oarrOe7Tz+dpRMva7I0HXLEnaM0PVjUACtucWEzE/vKkzRJWFpouPzoeNYT1kwQW/O+f
	5EVdWm2BLePvKtSjjikIM4w1Fbf4JwsPOoYUztUjtqQJIaO3uQM0wyYvrnypPiutPCJDy9ZMa3O
	51MGKALBNMuu7JVCI1/1p03tuBdDTas7y4bBfWcowFwzfXBBRIVuYAhhbVnknGGgWywLqrlv0bh
	fsAsXKHxaCNbRHq8g==
X-Received: by 2002:a05:620a:172a:b0:94c:b888:fdb7 with SMTP id af79cd13be357-9562e5cf490mr3967399585a.61.1798492138085;
        Mon, 28 Dec 2026 13:08:58 -0800 (PST)
Received: from fedora (ec2-52-70-167-183.compute-1.amazonaws.com. [52.70.167.183])
        by smtp.gmail.com with ESMTPSA id af79cd13be357-951df9f7de6sm2206175685a.26.2026.12.28.13.08.57
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 28 Dec 2026 13:08:57 -0800 (PST)
From: Stephen Smalley <stephen.smalley.work@gmail.com>
To: selinux@vger.kernel.org
Cc: plautrba@redhat.com,
	omosnacek@gmail.com,
	jason@perfinion.com,
	jwcart2@gmail.com,
	cathy.hu@suse.com,
	Stephen Smalley <stephen.smalley.work@gmail.com>
Subject: [PATCH 181/423] libsepol/cil: write the pkeys of an ibpkeycon as checkpolicy reads them
Date: Mon, 28 Dec 2026 16:02:12 -0500
Message-ID: <20261228210648.3758819-181-stephen.smalley.work@gmail.com>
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

secil2conf writes the pkeys of an ibpkeycon statement as two numbers,
which checkpolicy does not accept:

    ibpkeycon fe80:: 7 7 u:r:t
    ERROR 'syntax error' at token '7'

A policy.conf has one number for a single pkey and LOW-HIGH for a
range.  Write them so.

Fixes: e564f7b5bd51 ("libsepol: Add Infiniband Pkey handling to CIL")
Reference: ANT-2026-FT96COM5
Signed-off-by: Stephen Smalley <stephen.smalley.work@gmail.com>
---
 libsepol/cil/src/cil_policy.c            |  8 ++++--
 libsepol/tests/test-cil-policy-conf-ib.c | 36 ++++++++++++++++++++++++
 2 files changed, 42 insertions(+), 2 deletions(-)

diff --git a/libsepol/cil/src/cil_policy.c b/libsepol/cil/src/cil_policy.c
index edaade29261a..14e970c6d7f9 100644
--- a/libsepol/cil/src/cil_policy.c
+++ b/libsepol/cil/src/cil_policy.c
@@ -1997,8 +1997,12 @@ static void cil_ibpkeycons_to_policy(FILE *out, struct cil_sort *ibpkeycons,
 			(struct cil_ibpkeycon *)ibpkeycons->array[i];
 
 		fprintf(out, "ibpkeycon %s ", ibpkeycon->subnet_prefix_str);
-		fprintf(out, "%d ", ibpkeycon->pkey_low);
-		fprintf(out, "%d ", ibpkeycon->pkey_high);
+		if (ibpkeycon->pkey_low == ibpkeycon->pkey_high) {
+			fprintf(out, "%d ", ibpkeycon->pkey_low);
+		} else {
+			fprintf(out, "%d-%d ", ibpkeycon->pkey_low,
+				ibpkeycon->pkey_high);
+		}
 		cil_context_to_policy(out, ibpkeycon->context, mls);
 		fprintf(out, "\n");
 	}
diff --git a/libsepol/tests/test-cil-policy-conf-ib.c b/libsepol/tests/test-cil-policy-conf-ib.c
index c73786c4a376..b1f21ee88ee2 100644
--- a/libsepol/tests/test-cil-policy-conf-ib.c
+++ b/libsepol/tests/test-cil-policy-conf-ib.c
@@ -94,6 +94,30 @@ static const ocontext_t *only(const policydb_t *p, int ocon)
 	return p->ocontexts[ocon];
 }
 
+static void test_cil_policy_conf_ibpkeycon(void)
+{
+	policydb_t p;
+	const ocontext_t *c;
+
+	roundtrip(&p, "(ibpkeycon fe80:: 7 ctx)\n");
+	c = only(&p, OCON_IBPKEY);
+	CU_ASSERT_EQUAL(c->u.ibpkey.low_pkey, 7);
+	CU_ASSERT_EQUAL(c->u.ibpkey.high_pkey, 7);
+	policydb_destroy(&p);
+}
+
+static void test_cil_policy_conf_ibpkeycon_range(void)
+{
+	policydb_t p;
+	const ocontext_t *c;
+
+	roundtrip(&p, "(ibpkeycon fe80:: (16 31) ctx)\n");
+	c = only(&p, OCON_IBPKEY);
+	CU_ASSERT_EQUAL(c->u.ibpkey.low_pkey, 16);
+	CU_ASSERT_EQUAL(c->u.ibpkey.high_pkey, 31);
+	policydb_destroy(&p);
+}
+
 /* InfiniBand statements next to those that checkpolicy reads before them */
 static void test_cil_policy_conf_ib_order(void)
 {
@@ -106,6 +130,7 @@ static void test_cil_policy_conf_ib_order(void)
 		"(netifcon eth0 ctx ctx)\n"
 		"(nodecon (127.0.0.1) (255.255.255.255) ctx)\n"
 		"(nodecon (::1) (ffff:ffff:ffff:ffff:ffff:ffff:ffff:ffff) ctx)\n"
+		"(ibpkeycon fe80:: (16 31) ctx)\n"
 		"(ibendportcon mlx5_0 1 ctx)\n");
 	c = only(&p, OCON_PORT);
 	CU_ASSERT_EQUAL(c->u.port.low_port, 22);
@@ -113,6 +138,9 @@ static void test_cil_policy_conf_ib_order(void)
 	CU_ASSERT_STRING_EQUAL(c->u.name, "eth0");
 	only(&p, OCON_NODE);
 	only(&p, OCON_NODE6);
+	c = only(&p, OCON_IBPKEY);
+	CU_ASSERT_EQUAL(c->u.ibpkey.low_pkey, 16);
+	CU_ASSERT_EQUAL(c->u.ibpkey.high_pkey, 31);
 	c = only(&p, OCON_IBENDPORT);
 	CU_ASSERT_STRING_EQUAL(c->u.ibendport.dev_name, "mlx5_0");
 	CU_ASSERT_EQUAL(c->u.ibendport.port, 1);
@@ -136,6 +164,14 @@ static void test_cil_policy_conf_ibendportcon(void)
 
 int cil_policy_conf_ib_add_tests(CU_pSuite suite)
 {
+	if (NULL == CU_add_test(suite, "cil_policy_conf_ibpkeycon",
+				test_cil_policy_conf_ibpkeycon)) {
+		return CU_get_error();
+	}
+	if (NULL == CU_add_test(suite, "cil_policy_conf_ibpkeycon_range",
+				test_cil_policy_conf_ibpkeycon_range)) {
+		return CU_get_error();
+	}
 	if (NULL == CU_add_test(suite, "cil_policy_conf_ib_order",
 				test_cil_policy_conf_ib_order)) {
 		return CU_get_error();
-- 
2.56.1

