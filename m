Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.181
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798561991;
	b=4R87fd+4YBOAHZFS/RNiQ0DUNuKaxcjOZ2OwmPZ3DMINAMpRyyix0Ipt6pt5Vi+XGPwk
	 zgOexzaqXjUk9sCKcg0fNvYI0FdgcoLpkxhWGvJPeEuyb9Rq9BLaQhP+AHz2zCmE5vqkr
	 FZWxQspsNBMTdy2twVLcpa09Y1op8BD8wfFeX0xtfZreJLJsU8gNtN/geslNve6ckA5NF
	 qXSeTuEFn3bWiKiih96Xye5BAD9mqui23Z1UYsdi29HmFvGzzt08mMLA21AeP5wYSmlIn
	 pUiqkKM9Afdt177Eys/tx6QwM8ykkxr4AVUsWRpwdQFpbxxXRxnJc/WYlSFrS9Y9XOA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798561991;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=ZSs4pqWWoO+doZtJ4b14efvhp6+xtV0ZPndNywpHGko=;
	b=as/35ijtrdBT1NcjHst2XlsLiKUyqppVhzBC3bszeosbrUBzKDlOIoC+KZOxWyuODp0b
	 P+YHiNJCuiOzmbCwSNTNooBjj/WJhF7kLynksI2ne8NTidDnrwMe815VDzvw2q/RTQtKt
	 aVNfvcfUq0CWsOmfrc+QptmN/LAJC7lnkEO8EWwZnCCIDDWlXXf2/Fmpmk/PhXmJj0HxC
	 cllx/DeKfIMvV5h98c5xSNNw6gquJh9rKC0+iQjiaAVFNBiAgZf+3f76kgUfBOYbuxD6V
	 Hf+rYL+YHsn4rnpwYLaZCB6sCXD8RXALm3EUbUVeNPdK4Hts9wS39D8buYFe6DKDhMA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=cZAOW5Pw;
	arc=none smtp.remote-ip=209.85.215.181
Received: from mail-pg1-f181.google.com (mail-pg1-f181.google.com [209.85.215.181])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D41C7606A335
	for <selinux@vger.kernel.org>; Tue, 29 Dec 2026 16:33:10 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D41C7606A335
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=cZAOW5Pw
Received: by mail-pg1-f181.google.com with SMTP id 41be03b00d2f7-ce15b24ec2fso2532274a12.3
        for <selinux@vger.kernel.org>; Tue, 29 Dec 2026 08:33:10 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798561990; x=1799166790; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ZSs4pqWWoO+doZtJ4b14efvhp6+xtV0ZPndNywpHGko=;
        b=cZAOW5PwTb9GIU9G7EresRrZ+HES8+iInagkfoX43btKzFNtdOuxB6VWEIUWsoLXX5
         XY+WKHRr0IBG4X2At2BZLEiNGesqT9jyGjO8h6kh3bYmj+Kh++oZuLvRHURJa/oy9OVd
         A6AB+voIacUhiOGKBTYmfDmyZU9KfLO2fUoUeI6cBPRoRafC21NROa0nATLga5ZO/uKK
         S/fKdzajr2etRAzBbxb//fgyM64pD5naXOE/0dFT/ibMuSgaflr+NuDEE+U7jJ53iC2b
         KW7jTPzKvMKtnRlSKZf92mG1qSw1L2scmMPcwFiQKs0rJOyvC/Lbbxd3ftObhpraM87X
         DTvw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798561990; x=1799166790;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=ZSs4pqWWoO+doZtJ4b14efvhp6+xtV0ZPndNywpHGko=;
        b=sXvtC4N63/cbu8jZqMeCr+2IMe9EtiH9s3MVd8QENACWu66AdsJcu8dVwe+VTfVVDG
         udGQOFoMnt56J81EhRabVyHu1dJqSlxOIM8GdqwgyJoHq0AewyhGZkLcZVVQ6yCQ77ai
         swXds4qd3UNXcfRb4yBxqLJKYsQ+SFLsB+CkcXw+MEM3krwDjFS0HMCIRgq41vVKLd1d
         W+jcQ3rUgKYPaK1/ZiI6x9OEmETv56bWNX/fBhzTIUZVAFx1JgjA1zZv/7CcwmzeO9vS
         aafq5BTIyHjQiOdIc9lRs+l56rJ+xr7Xse55bq0VmwalnzjT3m7wD5AWUh8Wi7yxa5qo
         0Ijg==
X-Forwarded-Encrypted: i=1; AL+hErGEEs8B3ET0Jib+yOsdtswB5N+f23we98X6l5ih9btUYxsGSCI2xKiWGUzZtmai6Tanxf2WMUjX@vger.kernel.org
X-Gm-Message-State: AB4q+uFIzAuxIsMFoH/7SaSz+NRAj4JaigaJzaJXoK7oByIy70Vm8nOP
	yA6u4b584oYkGohEL+yVockDwTlslDiCwpvPYdlxIdSXZYp7DkmF/gQF
X-Gm-Gg: AZFdTZcgHcHTqV/QixJHILxlT6NzKygJYHKjpXelKx4BUY8L3oje3Xn9n4+JqlFqXv/
	ALNXl1rgOZcgCBdalApesRf8O9pP6qFtWXfS1JJ3bA0Tr/9Q0HoiBu7Bu99PZMnSwERPHaK+8GX
	okgsfG25g/PeFKP+iyHcrrhYxqegx9VSzMP7Z5xuNGV+IShgsmUdfbcmhn3wQbRGqE1tCU+zBnG
	yTRwuRKygUSxMI3trSs3EwuWOFK7Bw84U05deg+koOt9VUogCI0RLXbX2FeN/THMJ7ovmH2FQOZ
	zPOnTAclKMf8cVcKvmJA6LGw9/PVpTdmYnkdpFxCG/bCjXP+zCRF/XnVO7ZLNkopHUJg2bKGvsA
	6BGmZfiZdGQmA9EygEK3WwXv+xbrK/t+l26uCbEpY5sAM+8cNOQXK0eRxVpkoN80mVphDGCHKWD
	NTgdpA+vEjn3rq6ghmCJFbzaZgkyu4pnrcpngQ4QykeYJw6OytKqUwWGotu7HnMT8SECeWIxPUh
	U2OEP+VEQalMiRadH6P9zvGy9j+gJ8k3iSztZq34ccX6FNi/VKr+UpLkEqdfRSCuEAGenI2weum
	DVP2DjiXIpGmH69ugPYkppEsUQrkz+aM+9J3EcybwK5/1vzDiAPJ6h0LQf9jAEQPIVUWQKTXd9T
	OQTlfOLWXH2SfvXM90cjt/KeofQKeBICRAlZQlM1aY9iCj0xW4dHrNqwzUam8Mm8qsD1njl7QEF
	s=
X-Received: by 2002:a17:90a:e7d0:b0:3b9:b5d0:5eca with SMTP id 98e67ed59e1d1-3bbbbad05e1mr19734814a91.60.1798561990076;
        Tue, 29 Dec 2026 08:33:10 -0800 (PST)
Received: from fedora (n49-177-87-40.rdl1.qld.optusnet.com.au. [49.177.87.40])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3bcb91874e2sm5184322a91.7.2026.12.29.08.33.05
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 29 Dec 2026 08:33:09 -0800 (PST)
From: Ronnie Sahlberg <ronniesahlberg@gmail.com>
To: linux-nfs@vger.kernel.org
Cc: Chuck Lever <cel@kernel.org>,
	Jeff Layton <jlayton@kernel.org>,
	Trond Myklebust <trondmy@kernel.org>,
	Anna Schumaker <anna@kernel.org>,
	Paul Moore <paul@paul-moore.com>,
	selinux@vger.kernel.org,
	linux-security-module@vger.kernel.org
Subject: [PATCH 08/14] SUNRPC: Destroy RPCSEC_GSSv3 child handles with their parent
Date: Wed, 30 Dec 2026 02:32:16 +1000
Message-ID: <20261229163222.2650404-9-ronniesahlberg@gmail.com>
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

RFC 7861, Section 2.7.1 says child handles must be destroyed with their
parent. A child was refused once its parent or inner context was gone,
but stayed in the rsc cache until it expired.

Remove the children from the cache when a client destroys the context.
This walks the whole cache, so only do it for contexts that have had a
child.

Signed-off-by: Ronnie Sahlberg <ronniesahlberg@gmail.com>
---
 include/linux/sunrpc/cache.h      |  2 ++
 net/sunrpc/auth_gss/svcauth_gss.c | 32 +++++++++++++++++++++++++++++
 net/sunrpc/cache.c                | 34 +++++++++++++++++++++++++++++++
 3 files changed, 68 insertions(+)

diff --git a/include/linux/sunrpc/cache.h b/include/linux/sunrpc/cache.h
index db3b3906503e..70690d018d6d 100644
--- a/include/linux/sunrpc/cache.h
+++ b/include/linux/sunrpc/cache.h
@@ -251,6 +251,8 @@ extern int sunrpc_cache_register_pipefs(struct dentry *parent, const char *,
 					umode_t, struct cache_detail *);
 extern void sunrpc_cache_unregister_pipefs(struct cache_detail *);
 extern void sunrpc_cache_unhash(struct cache_detail *, struct cache_head *);
+extern void sunrpc_cache_unhash_matching(struct cache_detail *cd,
+		bool (*match)(struct cache_head *h, void *data), void *data);
 
 int sunrpc_cache_requests_count(struct cache_detail *cd);
 int sunrpc_cache_requests_snapshot(struct cache_detail *cd,
diff --git a/net/sunrpc/auth_gss/svcauth_gss.c b/net/sunrpc/auth_gss/svcauth_gss.c
index 7799ce23914f..9214e884ed55 100644
--- a/net/sunrpc/auth_gss/svcauth_gss.c
+++ b/net/sunrpc/auth_gss/svcauth_gss.c
@@ -397,6 +397,7 @@ struct rsc {
 	struct rsc		*inner;		/* multi-principal child only */
 	atomic_t		nchildren;	/* for a parent: children alive */
 	bool			gss3;		/* set up with version 3 */
+	bool			has_children;	/* is a parent or inner */
 	struct rcu_head		rcu_head;
 };
 
@@ -476,6 +477,7 @@ rsc_init(struct cache_head *cnew, struct cache_head *ctmp)
 	new->inner = NULL;
 	atomic_set(&new->nchildren, 0);
 	new->gss3 = false;
+	new->has_children = false;
 	init_svc_cred(&new->cred);
 }
 
@@ -2014,6 +2016,27 @@ static int gss3_copy_cred(struct svc_cred *dst, const struct svc_cred *src)
 	return 0;
 }
 
+static bool gss3_is_child_of(struct cache_head *h, void *data)
+{
+	struct rsc *rsci = container_of(h, struct rsc, h);
+
+	return rsci->parent == data || rsci->inner == data;
+}
+
+/*
+ * RFC 7861, Section 2.7.1: child handles are destroyed with their
+ * parent. A child also dies with the inner context it acts for. One
+ * still in use is refused once either is gone (see rsc_gone()), but
+ * destroy them now, so they go, and what they hold is released, when
+ * the client destroys the context rather than when they expire. A
+ * child holds a reference on @rsci, so its pointer cannot be reused
+ * while one remains.
+ */
+static void gss3_destroy_children(struct cache_detail *cd, struct rsc *rsci)
+{
+	sunrpc_cache_unhash_matching(cd, gss3_is_child_of, rsci);
+}
+
 /*
  * Make a child of @parent for the subject @secid, and return its
  * handle in @handle, which has room for GSS3_CHILD_HANDLE_LEN bytes.
@@ -2045,6 +2068,10 @@ static int gss3_create_child(struct cache_detail *cd, struct rsc *parent,
 	memcpy(handle + 4, &counter, sizeof(counter));
 	if (dup_to_netobj(&rsci.handle, handle, GSS3_CHILD_HANDLE_LEN))
 		goto out;
+	/* Before hashing, and CACHE_CLEANED is tested after: a racing DESTROY misses neither */
+	WRITE_ONCE(parent->has_children, true);
+	if (inner)
+		WRITE_ONCE(inner->has_children, true);
 	rscp = rsc_lookup(cd, &rsci);
 	if (!rscp)
 		goto out;
@@ -2061,6 +2088,9 @@ static int gss3_create_child(struct cache_detail *cd, struct rsc *parent,
 
 	rscp = rsc_update(cd, &rsci, rscp);
 	status = 0;
+	if (rscp && (test_bit(CACHE_CLEANED, &parent->h.flags) ||
+		     (inner && test_bit(CACHE_CLEANED, &inner->h.flags))))
+		sunrpc_cache_unhash(cd, &rscp->h);
 out:
 	rsc_free(&rsci);
 	if (rscp)
@@ -2534,6 +2564,8 @@ svcauth_gss_accept(struct svc_rqst *rqstp)
 			goto auth_err;
 		/* Delete the entry from the cache_list and call cache_put */
 		sunrpc_cache_unhash(sn->rsc_cache, &rsci->h);
+		if (READ_ONCE(rsci->has_children))
+			gss3_destroy_children(sn->rsc_cache, rsci);
 		goto complete;
 	case RPC_GSS_PROC_DATA:
 		rqstp->rq_auth_stat = rpcsec_gsserr_ctxproblem;
diff --git a/net/sunrpc/cache.c b/net/sunrpc/cache.c
index cde7800c0ed8..d819ff914806 100644
--- a/net/sunrpc/cache.c
+++ b/net/sunrpc/cache.c
@@ -1925,6 +1925,40 @@ void sunrpc_cache_unhash(struct cache_detail *cd, struct cache_head *h)
 }
 EXPORT_SYMBOL_GPL(sunrpc_cache_unhash);
 
+/**
+ * sunrpc_cache_unhash_matching - remove the entries a test selects
+ * @cd: cache_detail to search
+ * @match: returns true for an entry to remove; called under the hash
+ *	lock, so it must not sleep
+ * @data: passed to @match
+ *
+ * Walks the whole cache, so is meant for rare events.
+ */
+void sunrpc_cache_unhash_matching(struct cache_detail *cd,
+				  bool (*match)(struct cache_head *h,
+						void *data),
+				  void *data)
+{
+	struct cache_head *ch;
+	int i;
+
+	spin_lock(&cd->hash_lock);
+	for (i = 0; i < cd->hash_size; i++) {
+restart:
+		hlist_for_each_entry(ch, &cd->hash_table[i], cache_list) {
+			if (!match(ch, data))
+				continue;
+			sunrpc_begin_cache_remove_entry(ch, cd);
+			spin_unlock(&cd->hash_lock);
+			sunrpc_end_cache_remove_entry(ch, cd);
+			spin_lock(&cd->hash_lock);
+			goto restart;
+		}
+	}
+	spin_unlock(&cd->hash_lock);
+}
+EXPORT_SYMBOL_GPL(sunrpc_cache_unhash_matching);
+
 /**
  * sunrpc_cache_requests_count - count pending upcall requests
  * @cd: cache_detail to query
-- 
2.56.0

