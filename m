Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.160.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796933607;
	b=NLLTT/44NTxzLU2Ktd/lb+8sPL+E82Mt8QYk5ViQ2UcqFp/UOcXfWeY4K0sERY52A2zz
	 pX8QA0htamfrvZ4AFypeJiSUvGdeipuTqQbruZQo53Gum6NILnjv1jGeQy7DIuIHkP9mO
	 /rN/unMlqCLOSd7cKeuBWQgwKZJz7lpC/kcA0tXdHaG6J5bAS3+dmVbi+CF189cor76FO
	 qtgWWSpBle/isfKBq+5CFTwqVEAzEIWPilWSEoZT86p+ky8/QFxq+zh3nPDv8Hz4JLRKv
	 upWrnzYCt/9pTAVyAPxqKkV4YgkQchOEKPQnUocPi7aURN62B9se6UMqvO4KxxROQxQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796933607;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=ZDYz6Eenu7btDVAJJrvWcVwpSVFYjeCSZl7kMfwv/6g=;
	b=qCiLWNJpev+A3vrOvrhnpwqdbJzj4/Pz7SFc8FNaIA9eLkuoVI+uzY/tsnQvCx7S9tRJ
	 2iT2h2/IodW1IW2HqKw8yVb0jFz27FbVyHMMVqQlEfhcCEV+3MvTxb1CjNorjajSJI9rP
	 QTw8ePBS+D6IFOjSGNADbRzmZi9DHuwXU0LaUXWLmOIxP1bxHvWgAuJNH1VK1B012nDVr
	 Vu54bjTkUG0+nwy/wtl5BgYYHJO5BytiF42ExucqerTeFB8qQmQylguyxvg0T/P3bbkID
	 TfuLBVPfvryTAjPMfsI/x9os6aYsj46nWYCxbwm1xq1cUEq1lwlGktqsODo7YJV+u/Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=lroYBccH;
	arc=none smtp.remote-ip=209.85.160.172
Received: from mail-qt1-f172.google.com (mail-qt1-f172.google.com [209.85.160.172])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 98996606A31D
	for <selinux@vger.kernel.org>; Thu, 10 Dec 2026 20:13:26 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 98996606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=lroYBccH
Received: by mail-qt1-f172.google.com with SMTP id d75a77b69052e-5365f9a04c5so1477941cf.1
        for <selinux@vger.kernel.org>; Thu, 10 Dec 2026 12:13:26 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796933605; x=1797538405; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ZDYz6Eenu7btDVAJJrvWcVwpSVFYjeCSZl7kMfwv/6g=;
        b=lroYBccHb+XbygaLQCMj1SXgfq365fXvmXykAOub2KYnS/nnkquX6NqPIVV/mVl6YD
         TefuRGLvqyR8ho2Rz//0FTkhM+ko4mvr3zRsvScngInBVrpEPkQtwVEMEjA6i7I+usr+
         /2pLBZVCQzrw+UFER8u6bEZMN6Y4/WpLdR6uWrEc4UaEz6LW637fFmwcpNcN6+lLbr2u
         ggpcvjH7AmITDUW1Z/1uovBtqyEPRyzKivNEezCJno6PYrcqCrgsNoGBk4uM6yzWLv+i
         arNM2VgM4fVz//Y9Vz/043amIyhDcb8bohZrdwRdK7hSNqICwG1D3ayncQHHMTHg9gqF
         3d1Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796933605; x=1797538405;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=ZDYz6Eenu7btDVAJJrvWcVwpSVFYjeCSZl7kMfwv/6g=;
        b=LmcNOhGEzdcmRanbzJZIlE7mEvmZwYiunvCER/025XHlt5ZqQJmYnv/wihR/tYhMob
         1vEs3QtSlB6RTGGzJ5FQ816fJ2sWdQ1mJX6YCWO85+zxvbTnI8mxcdmJ4sNz2XwjTZCN
         +pN/MnXrz++rx/NQQZCth6z9QIy56cXMNO00RuKTo1mnW6t0gcR+6P0U/hVOkG5xpR7s
         oyOfR58ai7oQBvFlI1THnksZpQCk+fNAQ4Mlo9dlsGWEnIqX6YyNGu0/lIVJN0Qz05ej
         AEMToo1Y7PLuGACp2fI0fQjRHc28SvgU16Svhl2pp/0VNw6N4TD/+H8IPI01lVFl9lmP
         ierg==
X-Gm-Message-State: APuU4Z8ZXOc44N8dYMybBR0eRZhZxyYny5ScFgUAaoCmHymvurOWrbuL
	wnCPMRpHXU1+hcLS88kEkhjOX+x3K+sq0Kp9eAhK0gc0U1lXNeWxm0liJarEvYhr
X-Gm-Gg: AZFdTZf6qa95dJuB7ojqTAlpAsM/vvfVZ+Ddr4AUPGNduRky5FwhCAeJnzfeLek/dcp
	f61Ccophcg+ebrXAf1/oWebgi93B3Vu6Zl0x0sM+rN0yd/aLoov2bJvD+C66IKdtnRelbSogyP9
	tSKOEGyUPe/t2g6Jg4dyoqZzpgduaH+h1+V9xFb3+KM3q/mR/BIy2/BxkTkb90FyAF/XrAIoSNn
	BcTGleXXqtCFztRK6eqlf6BnYNt1yd8vFoG43rO8NSHw5oXM99ZW8sF8TIdw1xjHacQOIn6P0eB
	bXsh2xhz4EwTj8QYpoo90qJgoCRgjw4E2HV8g/qwULnOcszfsHUY1Cq2TtgYkCDKR55AeqzSYef
	aTLna+goiNB6Eh2mmnqCGdULFkuDfcIdVS/VcOGOdyImNeS004prcvHdt6lOZFZK09Ibaj5eVbd
	VXyEvT1zXoMQEgMrTrtcGlrW7wbnwBmLsGMJH/HPgyuElFz391c25hPIauMCBU3qEvBgN6gB+JB
	WT535OrwZ3mAKCVeZF74ZETLgIAEt5LbYh9oxtSMJTShC6hcLovpvpStysAsNa3CBT7xh6fvTuH
	q+xBBXSl64L9yfOv9n5rCTK2zDdOhLB8Fu28Bl2XHeGKKoHFTtIJhYktbO1YJkiVw7wE5QWn/sm
	LCmOF2LUvWBuboEtaPqsu+fzDDmVzkITnEUg7bHKVOaPNXyQa/xKCVMnc4uzgYHvLgA6JLOXhYZ
	RGe6IYQlFLw83OL7pb7BCXC/n/mnnZUIlJ8+bVtBZ7GRUTWNUVfT71k6nIbFCDlO6FKQ0=
X-Received: by 2002:a05:622a:1915:b0:55b:d100:efcf with SMTP id d75a77b69052e-55e98fa986amr13845341cf.9.1796933605373;
        Thu, 10 Dec 2026 12:13:25 -0800 (PST)
Received: from fedora (ec2-52-70-167-183.compute-1.amazonaws.com. [52.70.167.183])
        by smtp.gmail.com with ESMTPSA id d75a77b69052e-55e9a78f1b2sm1545971cf.23.2026.12.10.12.13.24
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
Subject: [PATCH 5/9] libsemanage: stop policy record lookup on store open errors
Date: Thu, 10 Dec 2026 15:13:04 -0500
Message-ID: <20261210201308.28330-5-stephen.smalley.work@gmail.com>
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

Open the kernel policy in store priority order. Only a missing file
permits trying the next layer. Use the stream from the successful open
for the cache read and leave other store lookups unchanged.

Reference: ANT-2026-GSKKJRAO
Signed-off-by: Stephen Smalley <stephen.smalley.work@gmail.com>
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

