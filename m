Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.219.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796920793;
	b=Run1dhm/udYABvei/SmTktIrfID6DcLjtINv1wKfbslcCeafbL2ZCvJYXSI0lKzsUPWb
	 6dEK2UkoP2N/x/QQE7jvqBc79o6LRRLUROrKZ675KgBiHglt8NkVKay3YDXv0KBpuJDN0
	 i1/i4+hOth9iCtzNthygnJAOwv9+Dsa8Gcf0imkeeAc/Qkq/LAv/Wt4wnaF4/Pj2uHS+6
	 AgvWKxWA+tOs18eARfBN0tEZbPsVcvfJEXc+Begbe+o9D/ODc/O1W/coSYjz1QmGt1CW/
	 ZGyBCRtgsPGzULZdX31FYzs5cr33v/VKU/pyE0/v4VprVA7xoL3DIRZCSnEdFjpVtdQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796920793;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=a7K2ypT6OhSVhQg2zfdTfu5YBEf1pqGCKtLhhsxWSuo=;
	b=VaFc4U8pVQeTL5lAQNXcnlnT2oxk6fxBLtGXHv1DWaoZHHPWJdYTG8Rf0my8kCPSGzva
	 8HDIz67dvHpDwGRHc2ibt8oPEIuqBWBnDAkNsQwLcFXLPqr4qKTl+VmnBtnciAcqF63cR
	 8IXeocxmasyDGCN2+D9BdinVikG6ScS+Ggrtz4AYg8B3sbqLMiJwgxdoFFTv/X+29VdOr
	 6cbQ0IYcZYUS8bAHgdnPNwzmAG4ahvMcP2sthLDWkw1dQaf1EygKc2w5Whp52emLfkNIp
	 zyvcEgaIO1zziQbOm3vF1eWhTmyT3FJ7KhdnlpFd3b1+NuCIlKHKq0vB1lCCMpra34Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=WcQWjk8d;
	arc=none smtp.remote-ip=209.85.219.52
Received: from mail-qv1-f52.google.com (mail-qv1-f52.google.com [209.85.219.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5D237606A33B
	for <selinux@vger.kernel.org>; Thu, 10 Dec 2026 16:39:52 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5D237606A33B
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=WcQWjk8d
Received: by mail-qv1-f52.google.com with SMTP id 6a1803df08f44-91c1f548f87so117926d6.2
        for <selinux@vger.kernel.org>; Thu, 10 Dec 2026 08:39:52 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796920791; x=1797525591; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=a7K2ypT6OhSVhQg2zfdTfu5YBEf1pqGCKtLhhsxWSuo=;
        b=WcQWjk8dhPzVKXExC8ncyUz9U9BJHAGq6qF5iWMbCR7JMWrU55ULtXFEyW5wr9g4u+
         ZT9JHJdRwofuIyi8Z3AWaOZBxxiYZalM4Qg9OJVSopwMStrod0F9A4/tblhlIIoLkcs4
         OXcPCyy5tZQ08XSPPd0K5T4d2Z/4dUHhUHWMGiRroX2bsWnvquovSUawx4JzaoJ9gqLd
         IckX5szFzUVrt/9fVonyhP+T7/qEQ4mbsQOSF0UGSJ4BtwRbXKdO8tWuW4AQjeU4Ataj
         H/QwsAre6Jp0bnmm96M4kf3ri1k5ouqSuxKkZd6jJvAeahVkCOpUFjpQtmWXKmqPxrla
         tKcg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796920791; x=1797525591;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=a7K2ypT6OhSVhQg2zfdTfu5YBEf1pqGCKtLhhsxWSuo=;
        b=VSXWEzMAvJP4hZC70sMttofsFWA7pv5qlmFdtKy8YwOv20zejXVtoPiWZ5E7EOMgw0
         Zz3kMpcRMYyuUSqXpv+5esQBBsMO+a3+e3Cucg8f3cFo9rsZPxJ4YBzUK/iFZae0XFoB
         JZKh+0RF2u71T1BqNtNtbWO6D858Xz+BFDrvE3txpW6GPj703ek3gc+WCZacPA1HuklO
         zMl9zuC9MJU8Nv5XInI8MR1ljPQl1kcmD3YM7r0bxB8ADaOLgtko4jQb6jfn/hP8uy2Y
         oQX6nvs5Vs1oiBo/N1kv67mpWvw7BUL6UAyNgwNZqCeXCrv32b5yUx0aYc82kONs6CS+
         i9IA==
X-Gm-Message-State: AB4q+uFl5o4bQFmW0Wayk1hvoY97/5Ekk6yu+rtukZJ3DJiEXGlGOl0z
	+cqkbpVhr+hQYJcsx8meuKw0KXI5Ji6Ib+8Nyg7ULZ7g7+oWcXtO1eBLjRQpNBMj
X-Gm-Gg: AZFdTZcPq1WtTJnmu3d2UmUKxr+nDu11mQaWyWCv0CVEl0uwnWQlXSRZ6NAfA3MPDB/
	qKPOkyN5e71WE7qMiI/usZDiqQ1Z9VYmcMulb64yyXiOXDtZmwi6p6dN+R4iHkLELYwaKGZSdeB
	+JK8JWxw4NnwZZFfLI8JDuH3Hl6ZnzSiWvqqy9cb56Sa/XInHpDK4Fgl2V54zINmiD8DP7B0cYU
	lWZr+k/O4n+XlU8eFI/zNYWCxVD6edQgPxAEvassIL7IyQIpEQtBvjJZ0cKXGfRcZiw4hvWlgTN
	496ZuSo1c6VVdNBMgFL2FF52afvfgMPU8yIhx+c14J8/z+QpINUw6xE2Kwpkx2QIZ517lNVgGq+
	J5t9TwmN4Y0raOwDqtatpbOHVORkLWkIM6JWrcHdx85EEaGXntyvAxLUmtdNrkyu7yQEeZDBbhw
	k/lXlYGpAKbc2TUt5/Lkwgrtj0vNkKMxTKtMFDvDo2SH2DDP8squSXLfzzbcL7CrK3WLWQnxzx4
	fmEDdvbMhuLejZ0/Wr82C/1JfY2grVQXOiGvgWFFDx4QuC9U7/NLWR3leZlgue3ePcCS0OmpmNe
	I0DWOfzGllGmxFFIZWtqhVyV/zbj7rJXS1o89FECE6Sd7ddkZQ5UYAfviAWRzukQszsvchL7+hT
	Vbk/Xe78uJizHWSqZEZ0W1FUEWIlxXWEVxF6jVbiSyw7jt/dA6Cye2NmFsUu2Y6S30Yfs7/XbfT
	rd5G5C/k6v7CHXTYpFVAr/BcvnLrfJatiRH4TXyf833qNk9K1XGRLq0IislidezZ34Ig==
X-Received: by 2002:ad4:5c69:0:b0:921:152a:4e48 with SMTP id 6a1803df08f44-923c36f7562mr97004786d6.32.1796920785812;
        Thu, 10 Dec 2026 08:39:45 -0800 (PST)
Received: from fedora (ec2-52-70-167-183.compute-1.amazonaws.com. [52.70.167.183])
        by smtp.gmail.com with ESMTPSA id 6a1803df08f44-923c318a79dsm45013926d6.39.2026.12.10.08.39.45
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 08:39:45 -0800 (PST)
From: Stephen Smalley <stephen.smalley.work@gmail.com>
To: selinux@vger.kernel.org
Cc: Stephen Smalley <stephen.smalley.work@gmail.com>
Subject: [RFC PATCH 18/35] libsemanage: stop policy record lookup on store open errors
Date: Thu, 10 Dec 2026 11:39:02 -0500
Message-ID: <20261210163920.26034-18-stephen.smalley.work@gmail.com>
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

Open the kernel policy in store priority order. Only a missing file
permits trying the next layer. Use the stream from the successful open
for the cache read and leave other store lookups unchanged.

Reference: ANT-2026-GSKKJRAO
---
 libsemanage/src/database_policydb.c | 22 +++++++++++-----------
 1 file changed, 11 insertions(+), 11 deletions(-)

diff --git a/libsemanage/src/database_policydb.c b/libsemanage/src/database_policydb.c
index df9fee7dcb76..3f9b5426f14b 100644
--- a/libsemanage/src/database_policydb.c
+++ b/libsemanage/src/database_policydb.c
@@ -14,7 +14,6 @@ typedef struct dbase_policydb dbase_t;
 #include <stdio.h>
 #include <stdio_ext.h>
 #include <errno.h>
-#include <unistd.h>
 
 #include <sepol/policydb.h>
 
@@ -90,6 +89,7 @@ static int dbase_policydb_cache(semanage_handle_t *handle,
 	sepol_policydb_t *policydb = NULL;
 	sepol_policy_file_t *pf = NULL;
 	const char *fname = NULL;
+	unsigned int i, nroots;
 
 	/* Check if cache is needed */
 	if (dbase->attached)
@@ -98,16 +98,6 @@ static int dbase_policydb_cache(semanage_handle_t *handle,
 	if (!dbase_policydb_needs_resync(handle, dbase))
 		return STATUS_SUCCESS;
 
-	fname = dbase->path[handle->is_in_transaction];
-
-	/* Until the first local commit neither the writable store nor a
-	 * sandbox copied from it has a kernel policy; the policy in force
-	 * is then the one of a ro-store-root. */
-	if (semanage_ro_root_count() > 0 && access(fname, F_OK) != 0 &&
-	    errno == ENOENT)
-		fname = semanage_path_read(SEMANAGE_ACTIVE,
-					   SEMANAGE_STORE_KERNEL);
-
 	if (sepol_policydb_create(&policydb) < 0) {
 		ERR(handle, "could not create policydb object");
 		goto err;
@@ -115,7 +105,17 @@ static int dbase_policydb_cache(semanage_handle_t *handle,
 
 	/* Try opening file
 	 * ENOENT is not fatal - we just create an empty policydb */
+	nroots = semanage_ro_root_count();
+	fname = dbase->path[handle->is_in_transaction];
 	fp = fopen(fname, "rbe");
+	if (!fp && errno == ENOENT && nroots && handle->is_in_transaction) {
+		fname = dbase->path[0];
+		fp = fopen(fname, "rbe");
+	}
+	for (i = 0; !fp && errno == ENOENT && i < nroots; i++) {
+		fname = semanage_ro_active_path(i, SEMANAGE_STORE_KERNEL);
+		fp = fopen(fname, "rbe");
+	}
 	if (fp == NULL && errno != ENOENT) {
 		ERR(handle, "could not open %s for reading", fname);
 		goto err;
-- 
2.56.1

