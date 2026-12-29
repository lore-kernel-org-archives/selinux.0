Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.181
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798561972;
	b=lenNh83KIObEFLFeHk53LRU2/Tx5ktBEwge1zaQ6Pme+b2zpvEJNEFPgWAXhFRQQHkXz
	 LDfOESO4CBP64fOY31Hjw9L00454FC8ETsx9U871vxQz0LYKbGfveMdS6euWIC71Hf+cf
	 P4w50EDVu0CSpXyQU+q7qr+7lAU2thfXD68zEj9cCx1GoQ26idjM1/5Fa7CvSwIgXblkg
	 i60TOPcjQF/4UlDTc+tauonzZHpid2FWCg8duCP7ismozwpQ1ZYftHDnZaHxehW1hg2Pc
	 4rY5YuhuHIHNZVSlmIsoGuVE5WMx2ia3xbNs1FeCUw0PEn63WSmsMK8+8BWIDo28N/Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798561972;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=FUcBXlfKUP2vYs5Cq0eY2tCLTopmK8uxDWHzQqSdOMc=;
	b=yjME7HC2V/mC3K/DrPA76aQFiePFJO3T6+HrHgTQOPvvqAaaBl/+WHG9+LiLoxjgWXPT
	 oBlB+VDaNr2+PKU/UoqlCRXHq449/y6owBDpWft4MupiIicRgqdV0K914k7W9PgEUq8li
	 VSNdMGAl3UR+aj2A0Bl7+AUUV+gcBZARCWqCCrxVsnGLIvjtjUnSolGlkkPcP7N9xSEXD
	 Fx/rDwyJ/IkTA1qnnxg8R2+fWIQTLQuA/+fFNTfhYhnzs0ia8ytVYY76jq0nRluhW7VOm
	 KTUxijpkrTDZAg8jqTd7QEfarTHc3l3etsKzwnRxu+wiXdUKHNr3BzxqwNANN5c+WrA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=OiIIEhTm;
	arc=none smtp.remote-ip=209.85.215.181
Received: from mail-pg1-f181.google.com (mail-pg1-f181.google.com [209.85.215.181])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 40E1C606A689
	for <selinux@vger.kernel.org>; Tue, 29 Dec 2026 16:32:51 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 40E1C606A689
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=OiIIEhTm
Received: by mail-pg1-f181.google.com with SMTP id 41be03b00d2f7-cd61cef87f1so2617700a12.0
        for <selinux@vger.kernel.org>; Tue, 29 Dec 2026 08:32:51 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798561971; x=1799166771; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=FUcBXlfKUP2vYs5Cq0eY2tCLTopmK8uxDWHzQqSdOMc=;
        b=OiIIEhTm2MzS+5xOFSfP91tytmosVgwF/iQn5YIwX3RGJizK3wySf43MJr3jRR85Q0
         sPIhYnGPg9h7wIAkYL0jOL0XS38scYfvaswSWywTM72J0rJ2F5f+oldLJ/YxyaH/VRA7
         tc5im9d2nNVkKkQGvQJsXrObBvAXwKFGIqSx+I4CcVnaHgtIR+o6uFO2BoBtV9AQiTUz
         1G92WYieAN+R4sH6jW/U3o6qCKF2vOcGFJJy28TaZFPK1CZ3531Ohhen4ejT0h/+CpqO
         /plrJYmNiL65cngSLACSZ+TAaXz6ZDAKDtRqq7g8Lp9+r/f0Hi8pI/RtC7GzpeCWyeiW
         BaOA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798561971; x=1799166771;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=FUcBXlfKUP2vYs5Cq0eY2tCLTopmK8uxDWHzQqSdOMc=;
        b=T1l0bFBJShDI0IooGG1M5YzPyLk+HaxTptqGwctma6gUdvMTxzonxn8fk/S/0Mm6SL
         lOJvWU8AVxfWxsehdNPn7ApX9hazF0GOoGfzBnQQZGObqWYTKoNbXARQ3rX0nBy0WaEM
         nL8SujBzM0Gfz9qE3jT1H+fpCRxpzLJVJNlGgpUWvnFSJUJXOkZwOm+W2+kJndlmxms5
         bciZF/Pdnrjr8kCisj6of8aXktG396HZT0aooNevep45LUwKp/9tSk27cslF2zB3Xg17
         sSNPLG4gQ7zYFTnMkAZDOwrFsRKQ4T9Utuoxgh/MG0UpD5fIXQLJ/BkToCF6ABrzJiSM
         RSOg==
X-Forwarded-Encrypted: i=1; AL+hErH35Wzl9zg/aW+UlpFV1DouJsvvr7hxbl7ACcx9Sfj/BeE5Kl1XPPLMfrDqHMwC2B/omaBy94xG@vger.kernel.org
X-Gm-Message-State: AB4q+uElINCOVvIzc0nQu6fIC5c++GVR+ytBWcDhwgF86fzOCVOxL+/9
	xPRVbPBKFglxO9aokDlvm3/sxEFnEt35QpIth1tlyBuDomHTYOcxCELz
X-Gm-Gg: AZFdTZcoxiANZGuSZ37VhbuS4LZh22mhk7ZWDrcZ2QxqvIinU3eQBHHRf0ryX+n8QBa
	d/fJ7bqRLHOFpb+I+X4OFywGyiPfAJugWMAQul9ucdp7j5vF4YKdbWNo0LTYaMaD2pOllSbkhpj
	vyLF/OZH9oV7lRTyLRZ9/fOxqhlzaa7dScxWIDoCOVPgotdTVtmJnTNao0IIretFwIZddKDt1VN
	EOP/EEcPJ5ISkPwu275h3fZzTXGi6Q9ritFDghd90nGDyUsyw/oJh6XNAubzp6B6cSMagscy1JD
	G0C7PEXHRCb67gleUcg6FVoLIS/83qbiZdANEFzfImSc47R9NxANJzMRr6reeIdAj1e+fMINz7k
	7z9OnZyDjvOHczSia20TUBtxL4ohHQTVQeCrUy5Sj0+C4oeYObZkZKUiqJdTJtgzvGoNZNdEv92
	EdtCjKU6jGuOI/T+SzuVWqcsPNfUb0YNN+BlitmxJ0rFbVe78UGmp0t+XzFknQq2YJlnE9xuBFP
	4htxld/8Q5tmqY/sX0jevRRKDYXK8HTPniEi0fy+bBPcjx7FVdlq6aqoRHqjCVO08Tiewxfv6Dc
	C41/k9OVbnyDLveD9UwYm6+6Oi4cs5QnLEoBr5qTvcv9wCFWB9vGRqnJyxDNc88VSubB6uv/tmw
	hlWcgOLZC7IMmwfQlavygX7Tey6smMk5hAgMqqya2pBNp24CKS82A0owCmo2Zas2WU77TOpjzYq
	c=
X-Received: by 2002:a17:90b:2f45:b0:3b0:e2a9:3466 with SMTP id 98e67ed59e1d1-3bbbb486bd3mr17591790a91.16.1798561971122;
        Tue, 29 Dec 2026 08:32:51 -0800 (PST)
Received: from fedora (n49-177-87-40.rdl1.qld.optusnet.com.au. [49.177.87.40])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3bcb91874e2sm5184322a91.7.2026.12.29.08.32.47
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 29 Dec 2026 08:32:50 -0800 (PST)
From: Ronnie Sahlberg <ronniesahlberg@gmail.com>
To: linux-nfs@vger.kernel.org
Cc: Chuck Lever <cel@kernel.org>,
	Jeff Layton <jlayton@kernel.org>,
	Trond Myklebust <trondmy@kernel.org>,
	Anna Schumaker <anna@kernel.org>,
	Paul Moore <paul@paul-moore.com>,
	selinux@vger.kernel.org,
	linux-security-module@vger.kernel.org
Subject: [PATCH 04/14] nfsd: Don't hand a request a file opened as another LSM subject
Date: Wed, 30 Dec 2026 02:32:12 +1000
Message-ID: <20261229163222.2650404-5-ronniesahlberg@gmail.com>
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

An nfs4_file's open files (fi_fds[]) are shared by everyone who opens the
inode. If they were opened as another LSM subject, the LSM sees the
request use that subject's file; for SELinux this is a fd use check,
which can fail with NFS4ERR_ACCESS.

In nfs4_check_file(), get a file from the file cache instead if the
nfs4_file's was opened as another subject. LOCK and LOCKU still use the
nfs4_file's, as a lock keeps a pointer to its file.

Also open the file again in OPEN if it was opened as another subject.
nfsd_permission() only checks for read and write access, so the LSM was
not asked whether this subject may open the file.

The cost is that while several subjects have a file open, I/O by all but
the first opens and closes the file for each request.

Signed-off-by: Ronnie Sahlberg <ronniesahlberg@gmail.com>
---
 fs/nfsd/filecache.c | 33 ++++++++++++++++++++++++++++-----
 fs/nfsd/filecache.h |  1 +
 fs/nfsd/nfs4state.c | 27 +++++++++++++++++++++++++--
 3 files changed, 54 insertions(+), 7 deletions(-)

diff --git a/fs/nfsd/filecache.c b/fs/nfsd/filecache.c
index 3b974fe11697..96f5b6527904 100644
--- a/fs/nfsd/filecache.c
+++ b/fs/nfsd/filecache.c
@@ -96,18 +96,41 @@ static struct delayed_work		nfsd_filecache_laundrette;
 static struct rhltable			nfsd_file_rhltable
 						____cacheline_aligned_in_smp;
 
+/*
+ * A file opened as one LSM subject is not shared with another: the LSM
+ * would see the second subject use the first one's file (for SELinux, a
+ * fd use check between the two). nfsd acts as the subject a client
+ * asserts with RPCSEC_GSSv3.
+ */
 static bool
-nfsd_match_cred(const struct cred *c1, const struct cred *c2)
+nfsd_match_subject(const struct cred *c1, const struct cred *c2)
 {
 	struct lsm_prop p1 = { }, p2 = { };
-	int i;
 
-	/* The LSM would see one subject use a file another opened */
 	security_cred_getlsmprop(c1, &p1);
 	security_cred_getlsmprop(c2, &p2);
-	if (memcmp(&p1, &p2, sizeof(p1)))
-		return false;
+	return !memcmp(&p1, &p2, sizeof(p1));
+}
+
+/**
+ * nfsd_file_same_subject - may the current request use an open file
+ * @nf: the file
+ *
+ * Return: true if @nf was opened as the LSM subject the current request
+ * acts as, so it may use @nf as its own.
+ */
+bool nfsd_file_same_subject(const struct nfsd_file *nf)
+{
+	return nfsd_match_subject(nf->nf_cred, current_cred());
+}
 
+static bool
+nfsd_match_cred(const struct cred *c1, const struct cred *c2)
+{
+	int i;
+
+	if (!nfsd_match_subject(c1, c2))
+		return false;
 	if (!uid_eq(c1->fsuid, c2->fsuid))
 		return false;
 	if (!gid_eq(c1->fsgid, c2->fsgid))
diff --git a/fs/nfsd/filecache.h b/fs/nfsd/filecache.h
index 0ad569277eba..314a3cc9a5b0 100644
--- a/fs/nfsd/filecache.h
+++ b/fs/nfsd/filecache.h
@@ -72,6 +72,7 @@ void nfsd_file_cache_shutdown_net(struct net *net);
 void nfsd_file_put(struct nfsd_file *nf);
 struct net *nfsd_file_put_local(struct nfsd_file __rcu **nf);
 struct nfsd_file *nfsd_file_get(struct nfsd_file *nf);
+bool nfsd_file_same_subject(const struct nfsd_file *nf);
 struct file *nfsd_file_file(struct nfsd_file *nf);
 void nfsd_file_close_inode_sync(struct inode *inode);
 void nfsd_file_close_export(struct net *net, const struct path *path);
diff --git a/fs/nfsd/nfs4state.c b/fs/nfsd/nfs4state.c
index 2c81d0200655..e4e759ea3879 100644
--- a/fs/nfsd/nfs4state.c
+++ b/fs/nfsd/nfs4state.c
@@ -7024,7 +7024,8 @@ static __be32 nfs4_get_vfs_file(struct svc_rqst *rqstp, struct nfs4_file *fp,
 	set_deny(open->op_share_deny, stp);
 	fp->fi_share_deny |= (open->op_share_deny & NFS4_SHARE_DENY_BOTH);
 
-	if (!fp->fi_fds[oflag]) {
+	/* Another LSM subject's open does not show that this one may open it */
+	if (!fp->fi_fds[oflag] || !nfsd_file_same_subject(fp->fi_fds[oflag])) {
 		spin_unlock(&fp->fi_lock);
 
 		status = nfsd_file_acquire_opened(rqstp, cur_fh, access,
@@ -7064,12 +7065,29 @@ nfs4_upgrade_open(struct svc_rqst *rqstp, struct nfs4_file *fp,
 		struct svc_fh *cur_fh, struct nfs4_ol_stateid *stp,
 		struct nfsd4_open *open)
 {
-	__be32 status;
+	int oflag = nfs4_access_to_omode(open->op_share_access);
 	unsigned char old_deny_bmap = stp->st_deny_bmap;
+	struct nfsd_file *nf = NULL;
+	bool same_subject;
+	__be32 status;
 
 	if (!test_access(open->op_share_access, stp))
 		return nfs4_get_vfs_file(rqstp, fp, cur_fh, stp, open, false);
 
+	/* Another LSM subject's open does not show that this one may open it */
+	spin_lock(&fp->fi_lock);
+	same_subject = !fp->fi_fds[oflag] ||
+		       nfsd_file_same_subject(fp->fi_fds[oflag]);
+	spin_unlock(&fp->fi_lock);
+	if (!same_subject) {
+		status = nfsd_file_acquire(rqstp, cur_fh,
+				nfs4_access_to_access(open->op_share_access),
+				&nf);
+		if (status != nfs_ok)
+			return status;
+		nfsd_file_put(nf);
+	}
+
 	/* test and set deny mode */
 	spin_lock(&fp->fi_lock);
 	status = nfs4_file_check_deny(fp, open->op_share_deny);
@@ -8784,6 +8802,11 @@ nfs4_check_file(struct svc_rqst *rqstp, struct svc_fh *fhp, struct nfs4_stid *s,
 	__be32 status;
 
 	nf = nfs4_find_file(s, flags);
+	if (nf && !nfsd_file_same_subject(nf)) {
+		/* Opened by another LSM subject: use one of our own from the file cache */
+		nfsd_file_put(nf);
+		nf = NULL;
+	}
 	if (nf) {
 		status = nfsd_permission(&rqstp->rq_cred,
 					 fhp->fh_export, fhp->fh_dentry,
-- 
2.56.0

