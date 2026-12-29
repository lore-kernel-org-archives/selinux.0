Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798561962;
	b=VTHOnnKFuNpogdV+s5lZmLWTuemDmzGsDxuU18aaqsUfdX2Sc0A4Zs1jUwaznbWTHxGk
	 sEDVrGxD5QY0b7ygovsXYejSq62UAIiWquHCV6YAHWb6GM2xId9RUsYbSsCIstsgmGKLW
	 Y1e4nf0c2DNAZYjXr9OtXD9/ECNcZumxKWpQIgvj8Vgza+A8egMnBIJQ5/h8tiJX26BA6
	 sK/9OHPchpbr25/2KAKCpBzwuR9iNF1JbL86V4McZaeMN3mvd/n73C9hfFvhh0BxIpygd
	 Wxv0UkYVGeGouRgd9zLjO+5IyOnJSiGbw6PzLyaHrvGr9FjFoCzbaDfH7PvnHCy5gnw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798561962;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=WwPmsNxl2eIIZ8OEk5YwvDb/WMvgip7s33mpXrDDbqU=;
	b=Wt7iRIcvzKg57HwMq5LIyIuGbYU1IBA6U00BBzlg8W5EsDVqyrPM91Fcwb9nDXF2FE5r
	 DR5YPdRwpcf2T7wenNiOGeIVdr8lcRgPDEGHTsdmWmKVKrw7smJrtUCbuBwQ/fL5z6o86
	 gxsG8fo16goTYs1tPuQsxVsSViLkyt1Ugac0bdPD7uwkcDia1zRhXcbJUaBuZNViI3KHr
	 v0e/F3w/qrdGGvuz2Y5kMXixCxd5b1eCEXa5yoXSwF7aiUII85TA/QFx9GOZkztLXM4YY
	 9CUICfYJv545VknaBKJrDJFZP8+ZtpEzmOHI6MMXymf1+6iXFrRvUm/FDSLST5MI3WA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=sMv5ZVMO;
	arc=none smtp.remote-ip=209.85.216.48
Received: from mail-pj1-f48.google.com (mail-pj1-f48.google.com [209.85.216.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7DFFD606A31F
	for <selinux@vger.kernel.org>; Tue, 29 Dec 2026 16:32:42 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7DFFD606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=sMv5ZVMO
Received: by mail-pj1-f48.google.com with SMTP id 98e67ed59e1d1-3b9c0600071so4180413a91.1
        for <selinux@vger.kernel.org>; Tue, 29 Dec 2026 08:32:42 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798561962; x=1799166762; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=WwPmsNxl2eIIZ8OEk5YwvDb/WMvgip7s33mpXrDDbqU=;
        b=sMv5ZVMOi3TMXYTH9eXENgsf22D1tfxTqs3ptBl8v/y96abqjK+gw8qHq393hdhKpR
         yvrgcI6MhsMxpc+bfPGpbHXDfAgMFfTPZQ0EOWJZAHYSQdS7jGE2v0km2cinyvA/0z/U
         ePGrl1zklbdVrkZ3F6tUEXLMmKyxT+uLj+ky1MCEqEPSzRUNM/NWJmvefEyXYOWyLwUs
         hQm8+wAj8iBhvAhl5aVtBJr0Pe3SsBiOCA1NJ7l26GmQmwjoxtJ+4o33MtLvmtwTC1D/
         ACdsnDgXR1YoHfYpnUTpgwnwOnorJv7LPl5/JJLTVelZ6MNRIiA9Bq8xUnJG4hqxtajR
         qwnQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798561962; x=1799166762;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=WwPmsNxl2eIIZ8OEk5YwvDb/WMvgip7s33mpXrDDbqU=;
        b=1X/NDhkh3Cfg+F76tvU6GtBuP6EpVDy7776Gqg/qdk7itabuFhzIALhEpM19kGciAl
         pmeE0U/+9pOMC1Vc3glMwf4HUywE0Dlnov4rkCMcx996ZHAUeC1cI70ajSXSFf5fuK7j
         WHbmeUlMwxIqhnPK7drSadac7vPskeZqFzQYJOuUosGtVLNOUmh+LOw0vt2W7CG9n54Z
         deApouz/gmaqvdB/4YChQ0DNFy1d8opZd/+ej/5nOSOkHI+7Gx4Bv0BAwTr+xIYdeDyU
         IpiDp9p7O7YoxN+fTq2QUmjYz6bsm1BZjX5QsypgerDIu+2QowLl3eA/q1KoEZ74pZLc
         a2ZQ==
X-Forwarded-Encrypted: i=1; AL+hErHjzHtPPMo/tgRqP1K0Km92D639KygbSlkskBngGOCMgFVV48DU9erbisFG4kmWeurkmtRIIcO5@vger.kernel.org
X-Gm-Message-State: AB4q+uF8KGlThNnVqg1g1ExUmQnl+I83Fvw4oSjqPJg500EHFe4Ty2AA
	BFvPd8o1Prf6HE7nnkF9bajkG5kOZS43uY8kCxxIZj8ad8d5AL2he8n5s+VMfnhZ
X-Gm-Gg: AZFdTZfHLBn1W5xF/bcusF1xIZZn+DwxG5u6gCYIZxQ71pphjv/TjVb2F4nAWnLoO6L
	FPQtA53grZ0Fz8IPso16yovkLHbip+tWqHnM9YWc3Qs4gLFl9GzFdzsoizKA9flrC63llSig8y9
	EewbOIX/iwXfkjHucKykUsUf0Bi/XOBC7ReJ7IiSHQOeIWYsf71pjWuJS2E38kujwAKvngf+HA9
	aDX5CK0pvGI6yZyNL1UXx/wQvVjCdpsW/VXcvigTwySDs5kaa67fm9F+Scw7LMLdAN1oa0v9FDS
	Xr5KNptFyNRyY8yC4MFY1JZMnTpUPJsQcMOf6gIEDcKwy5A44REG15h3mLrO2rMROKA8U03sB5m
	lRVd8IBz1yBAWNRsf+VBGQiJ5Jo2XXM8J0FJR5JP88tN5RbWC/mvc98sWuIMXE+YNiCcEFx88dn
	gMLpbRd6dYVyUmyL3De/HWjWgR6SQD7OX7Dj9Al0cBgk7MZ9hJT6ymp4slnXjP6W3FUb42dazzk
	00E1yQy+og7UF6OvZDATAfQ4s/5Idv3gkLp++NYoXnJoLuDV66rq7tSIoftC6SIBiMBfwsffOtN
	kmEW8nNp8TsfqYNE6qp7kV8FQqqldw14UbH/sgZETkmU3WM57+1+2zp4PPT3Srze1J3jyAogvmd
	cEc4IvoBXTsQrHMmKryPbyddYPT0FQtOcYufHFWyVcREl20NDoqeEE2zTvs639SwtH5FE6xtd0x
	Z9
X-Received: by 2002:a17:90b:39cf:b0:3b9:b4a2:3cb4 with SMTP id 98e67ed59e1d1-3bbbb6b5678mr20234084a91.27.1798561961798;
        Tue, 29 Dec 2026 08:32:41 -0800 (PST)
Received: from fedora (n49-177-87-40.rdl1.qld.optusnet.com.au. [49.177.87.40])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3bcb91874e2sm5184322a91.7.2026.12.29.08.32.37
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 29 Dec 2026 08:32:41 -0800 (PST)
From: Ronnie Sahlberg <ronniesahlberg@gmail.com>
To: linux-nfs@vger.kernel.org
Cc: Chuck Lever <cel@kernel.org>,
	Jeff Layton <jlayton@kernel.org>,
	Trond Myklebust <trondmy@kernel.org>,
	Anna Schumaker <anna@kernel.org>,
	Paul Moore <paul@paul-moore.com>,
	selinux@vger.kernel.org,
	linux-security-module@vger.kernel.org
Subject: [PATCH 02/14] SUNRPC: Only accept an RPCSEC_GSS handle with the version it was set up with
Date: Wed, 30 Dec 2026 02:32:10 +1000
Message-ID: <20261229163222.2650404-3-ronniesahlberg@gmail.com>
X-Mailer: git-send-email 2.56.0
In-Reply-To: <20261229163222.2650404-1-ronniesahlberg@gmail.com>
References: <20261229163222.2650404-1-ronniesahlberg@gmail.com>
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

RFC 7861, Section 2.2 says a context must only be used with the
RPCSEC_GSS version it was set up with. The server only refused v3 child
handles used with version 1.

The upcall that creates a context does not know the version of the INIT,
so note it in the rsc when the INIT completes. Refuse a handle used with
the other version with RPCSEC_GSS_CREDPROBLEM.

The Linux NFS client uses version 1 throughout and is not affected.

Signed-off-by: Ronnie Sahlberg <ronniesahlberg@gmail.com>
---
 net/sunrpc/auth_gss/svcauth_gss.c | 15 +++++++++++++--
 1 file changed, 13 insertions(+), 2 deletions(-)

diff --git a/net/sunrpc/auth_gss/svcauth_gss.c b/net/sunrpc/auth_gss/svcauth_gss.c
index fb8207324b1d..418bbfffa20a 100644
--- a/net/sunrpc/auth_gss/svcauth_gss.c
+++ b/net/sunrpc/auth_gss/svcauth_gss.c
@@ -389,6 +389,7 @@ struct rsc {
 	struct gss_ctx		*mechctx;	/* the parent's, for a child */
 	struct rsc		*parent;	/* NULL unless a v3 child */
 	atomic_t		nchildren;	/* for a parent: children alive */
+	bool			gss3;		/* set up with version 3 */
 	struct rcu_head		rcu_head;
 };
 
@@ -462,6 +463,7 @@ rsc_init(struct cache_head *cnew, struct cache_head *ctmp)
 	new->mechctx = NULL;
 	new->parent = NULL;
 	atomic_set(&new->nchildren, 0);
+	new->gss3 = false;
 	init_svc_cred(&new->cred);
 }
 
@@ -475,6 +477,7 @@ update_rsc(struct cache_head *cnew, struct cache_head *ctmp)
 	tmp->mechctx = NULL;
 	new->parent = tmp->parent;
 	tmp->parent = NULL;
+	new->gss3 = tmp->gss3;
 	memset(&new->seqdata, 0, sizeof(new->seqdata));
 	spin_lock_init(&new->seqdata.sd_lock);
 	new->cred = tmp->cred;
@@ -1132,6 +1135,7 @@ svcauth_gss_proc_init_verf(struct cache_detail *cd, struct svc_rqst *rqstp,
 			   struct xdr_netobj *out_handle, int *major_status,
 			   u32 seq_num)
 {
+	struct gss_svc_data *svcdata = rqstp->rq_auth_data;
 	struct xdr_stream *xdr = &rqstp->rq_res_stream;
 	struct rsc *rsci;
 	bool rc;
@@ -1144,6 +1148,10 @@ svcauth_gss_proc_init_verf(struct cache_detail *cd, struct svc_rqst *rqstp,
 		goto null_verifier;
 	}
 
+	/* RFC 7861, 2.2: note the version, which the upcall does not know */
+	if (svcdata->clcred.gc_v == RPC_GSS_VERSION_3)
+		WRITE_ONCE(rsci->gss3, true);
+
 	rc = svcauth_gss_encode_verf(rqstp, rsci->mechctx, seq_num);
 	cache_put(&rsci->h, cd);
 	return rc;
@@ -1861,6 +1869,7 @@ static int gss3_create_child(struct cache_detail *cd, struct rsc *parent,
 	memset(&rsci, 0, sizeof(rsci));
 	cache_get(&parent->h);
 	rsci.parent = parent;
+	rsci.gss3 = true;
 	rsci.mechctx = parent->mechctx;
 
 	status = -ENOMEM;
@@ -2191,6 +2200,7 @@ svcauth_gss_accept(struct svc_rqst *rqstp)
 	struct rpc_gss_wire_cred *gc;
 	struct rsc	*rsci = NULL;
 	int		ret;
+	bool		v3;
 	struct sunrpc_net *sn = net_generic(SVC_NET(rqstp), sunrpc_net_id);
 
 	rqstp->rq_auth_stat = rpc_autherr_failed;
@@ -2238,8 +2248,9 @@ svcauth_gss_accept(struct svc_rqst *rqstp)
 		rsci = gss_svc_searchbyctx(sn->rsc_cache, &gc->gc_ctx);
 		if (!rsci)
 			goto auth_err;
-		/* A v3 child handle is not valid with an older version. */
-		if (rsci->parent && gc->gc_v != RPC_GSS_VERSION_3)
+		/* RFC 7861, 2.2: only valid with the version it was set up with */
+		v3 = gc->gc_v == RPC_GSS_VERSION_3;
+		if (READ_ONCE(rsci->gss3) != v3)
 			goto auth_err;
 		switch (svcauth_gss_verify_header(rqstp, rsci, rpcstart, gc)) {
 		case SVC_OK:
-- 
2.56.0

