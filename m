Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.43
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798561976;
	b=ykI8SodLgF5Q1gvWsWbZ5RzPgN8YenAq9JtDHikrhY93JKXUxg6Nsuw1G8ZRhROGBYRW
	 D8QCVcEVj+T+VOkrxLceMqtvGnL4ilFK6RQ+2f0P0wc+Z+Bm+SAxfOzNsGpDwHBV0qvfd
	 fUQC57x6UtFxYHSA7S5FHKTvZQTSFXIl6pSgG44LsrMeC6zLv9uPGfOvZGV5xJ4AKCHz/
	 CQtddiZ+ubBfn+7Ato1nOWSPw/Y0OypjKX/jKjaCYxFbLUFmXQ2r2N2SpkhG1axSWwhLV
	 rLk85gFrmsj02vk4eFP6zLMiL+GLOp9K/hOHrpzUQWr6+wDBRNc0B0/ypskn/4Mvp4g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798561976;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=v0WL296dVpYZvV0piHVDwMT1Ek4WwyOrhjV3dZh6pX8=;
	b=Yerl2/IDMy3i2nqrJoMlU80Jhbmem8BgOiyTwSiKIHe1NEWyzbx4iiE0awedt3qGwoVX
	 3t69oq26yKk/r6hjBn4+UZbvhCNE7irD2AJiXH+7PUMAfWTuhz5YVW6HEe4RQrxEzRYFb
	 Co5LBeMNnmFrKyNeU5MyAy8GagFrwzlTjjviKUJ3RRxh71u+/fOWb8SYXwC5/B+Vxv5bV
	 sw/MwHmDp63WZLTDNo5rZmNwDHAfgYh3HDvAqi0MNAuoHkF+Dp36SvBomwvonJ75X+f1b
	 YNjvrFYMxj1LDQF/bmvdZHnU1Is6O6jaPiyfpSyNcIYha4e78Rci1o+Kh2w3vN+kCgA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=nbHsdUke;
	arc=none smtp.remote-ip=209.85.216.43
Received: from mail-pj1-f43.google.com (mail-pj1-f43.google.com [209.85.216.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 89764606A683
	for <selinux@vger.kernel.org>; Tue, 29 Dec 2026 16:32:56 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 89764606A683
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=nbHsdUke
Received: by mail-pj1-f43.google.com with SMTP id 98e67ed59e1d1-3b9b4c43f12so2869810a91.1
        for <selinux@vger.kernel.org>; Tue, 29 Dec 2026 08:32:56 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798561976; x=1799166776; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=v0WL296dVpYZvV0piHVDwMT1Ek4WwyOrhjV3dZh6pX8=;
        b=nbHsdUkemzZOG4aiAPeINRKmCdNsp5rrmfZW2doQ0g+hIPytt5MrdMjBhVNnk7v8O0
         PRCgFo8rJAEm4OgwQ2m3NLmFZW7m1AA1DOSYB/HgEy5okAfYkerEj3N3cI7tKhRV7iRx
         gMTGaRcW4fPsUtIJ8CCcn4AvVmD2FDYd4FIob3RsTUx3NpHuqJmXFhHz26ZKhoSnXaGN
         lBT4l/lpPgPsqTO9noefjnmMDdsUWiFW4HniJdy8khGnop9hFu16dOpj4EX8PA5wyHT1
         LTp+wAt2TWCXmbL85nzGu5fgztT/s0CJ3pzZPRMX/4a/AHiGQolrxMj3G2Ow1f/2UzGm
         EcuQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798561976; x=1799166776;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=v0WL296dVpYZvV0piHVDwMT1Ek4WwyOrhjV3dZh6pX8=;
        b=pQBAciAJKWwXST/QaxupGHpZ+q1b0o07gTCZZafOAPM6GbDcgQ7JiEajaP/dTxABaq
         kRZ5CSKs8JiH3+DIOqgNvB5rY9kNCAkF2f8HRQDitTgD4Em1/fWRlvBq6FCM4ik9Olm5
         AkMJO2lbd023Y5yQMi9rFfIDV7SKw+AwVYDG5fQDCEz0UI+0INpT6qFZoHwjceIbqE1y
         WOBjQbsr3TUAho7KFL5ZBFyhf21hrwqnhSh6NjAo2Vnf2cQ6RMpcFkCqfb7+VAa3wPt+
         aLy3Jo5L2rE/nnoeTMBlUoZI+NpQhjGkj7/8mFNqFTgyXBfJWcGqbMA7DJ//6OgJKEUy
         sN0Q==
X-Forwarded-Encrypted: i=1; AL+hErH6bqnKTqqlJT8WSuRLlITfpDDj5Tj+qu8uiI6yribVtZDQan4lC4ngigE9OIkuJa2iEjHZJww5@vger.kernel.org
X-Gm-Message-State: AB4q+uEhnwyO/KZ5UixyMZkJ4O5rm8gufu1GAGCiZ3uMnSwXGdBo3cvB
	cmALm6depu3buNd5pt8T+vFARfIceU3hCvNgFtb1Zr1BW7kpzSjHAFXF
X-Gm-Gg: AZFdTZfl0sDqXLd86AqdydMyGE3pRFqPQnbVivBnWocQIjA6JYlUDnSmwEJjjToVqtp
	/1H0InNliaE4y7i0it27RZ0VoN3g5wWMq12Gkjt2p97i77sADlffwOLR0ZABbDMM3ctBgS1dgL6
	LgUujk+4w/+qwyEIwafFnOElV8k7d032k2bOo7WQp3zDZ4wtA/vHoTMeB2/MlXCwahYMsRVpRgI
	Sonpbjt+eWigWFK6Zse21a12JPsLIOztWSaK32f+vO0lRr2iecpqbBpe3rC1t5cg6k0o/U0bAh/
	8Yo1DsOuTqSUUt7gHiEUSPDutu7cKrFqAYACCfibzwKXbutAcHxKfQJPJUt8kJAGSHgiSW2IKa7
	vUTyO6EksT8f9pxBn7Wz8neFdIlsxn8/TWQtrNMNFJQTuC1CkgiaxtlOvdcoO2QodX4dTOGMTWB
	2j4rnPN0l8YWrgW4f0ttn12rX19cJCKCCKqD62/IIKq5lKFnhAouKIVePrJcM/CLPpTvImEKYOx
	8+Ta0tMz3JCcl7YcxcfuwyFO8RNtP9clRjg5lIfyvWNbRCIu/K29439uE+ZROnayO9xniXAjGC3
	9wbHTMUxVWBvTeSCFdAA7k1BdSaREZ8qi0mkWLei5WYH3Mx13L6SJwwRnPoVI6sRhqApNE219X+
	DoOXac032qvOBA3DL3ZQaiU8/uq4Ebk7He82r7YMNsdN7y1qJX+20X51yYaU07rfIRvJGG7Hdje
	E=
X-Received: by 2002:a17:90a:b104:b0:3b1:7329:a127 with SMTP id 98e67ed59e1d1-3bbbb48b5eemr13321612a91.20.1798561975734;
        Tue, 29 Dec 2026 08:32:55 -0800 (PST)
Received: from fedora (n49-177-87-40.rdl1.qld.optusnet.com.au. [49.177.87.40])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3bcb91874e2sm5184322a91.7.2026.12.29.08.32.51
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 29 Dec 2026 08:32:55 -0800 (PST)
From: Ronnie Sahlberg <ronniesahlberg@gmail.com>
To: linux-nfs@vger.kernel.org
Cc: Chuck Lever <cel@kernel.org>,
	Jeff Layton <jlayton@kernel.org>,
	Trond Myklebust <trondmy@kernel.org>,
	Anna Schumaker <anna@kernel.org>,
	Paul Moore <paul@paul-moore.com>,
	selinux@vger.kernel.org,
	linux-security-module@vger.kernel.org
Subject: [PATCH 05/14] nfsd: Ask the LSM before setting or testing a byte-range lock
Date: Wed, 30 Dec 2026 02:32:13 +1000
Message-ID: <20261229163222.2650404-6-ronniesahlberg@gmail.com>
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

vfs_lock_file() and vfs_test_lock() do not call the LSM's file_lock hook,
so a client could lock a file that its LSM subject may read but not lock.

Call security_file_lock() in LOCK and LOCKT, and export it for that. If
the nfs4_file's file was opened as another subject, ask with a file of
our own from the file cache, so that the LSM does not see us use the
other subject's file. The lock is still set through the nfs4_file's
file, which stays open as long as the lock stateid does. LOCKU needs no
check.

Signed-off-by: Ronnie Sahlberg <ronniesahlberg@gmail.com>
---
 fs/nfsd/nfs4state.c | 41 +++++++++++++++++++++++++++++++++++++++++
 security/security.c |  1 +
 2 files changed, 42 insertions(+)

diff --git a/fs/nfsd/nfs4state.c b/fs/nfsd/nfs4state.c
index e4e759ea3879..ff9b4d914e21 100644
--- a/fs/nfsd/nfs4state.c
+++ b/fs/nfsd/nfs4state.c
@@ -40,6 +40,7 @@
 #include <linux/pagemap.h>
 #include <linux/ratelimit.h>
 #include <linux/sunrpc/svcauth_gss.h>
+#include <linux/security.h>
 #include <linux/sunrpc/addr.h>
 #include <linux/jhash.h>
 #include <linux/string_helpers.h>
@@ -9831,6 +9832,34 @@ lookup_or_create_lock_state(struct nfsd4_compound_state *cstate,
 	return status;
 }
 
+/*
+ * nfsd sets and tests byte-range locks with vfs_lock_file() and
+ * vfs_test_lock(), which leave the LSM out: ask it whether the request
+ * may lock, as fcntl() does, as the subject the request acts as. @nf
+ * may be an nfs4_file's file, opened as another subject; the LSM is then
+ * asked with one of our own, opened with @may, or it would see us use
+ * that subject's file.
+ */
+static __be32
+nfsd4_lock_permission(struct svc_rqst *rqstp, struct svc_fh *fhp,
+		      struct nfsd_file *nf, int may, unsigned int type)
+{
+	struct nfsd_file *own = NULL;
+	__be32 status;
+	int err;
+
+	if (!nfsd_file_same_subject(nf)) {
+		status = nfsd_file_acquire(rqstp, fhp, may, &own);
+		if (status)
+			return status;
+		nf = own;
+	}
+	err = security_file_lock(nf->nf_file, type);
+	if (own)
+		nfsd_file_put(own);
+	return nfserrno(err);
+}
+
 /*
  *  LOCK operation 
  */
@@ -9955,6 +9984,12 @@ nfsd4_lock(struct svc_rqst *rqstp, struct nfsd4_compound_state *cstate,
 		goto out;
 	}
 
+	status = nfsd4_lock_permission(rqstp, &cstate->current_fh, nf,
+				       type == F_WRLCK ? NFSD_MAY_WRITE :
+							 NFSD_MAY_READ, type);
+	if (status)
+		goto out;
+
 	if ((lock->lk_type == NFS4_READW_LT ||
 	     lock->lk_type == NFS4_WRITEW_LT) &&
 	    nfsd4_has_session(cstate) &&
@@ -10086,6 +10121,12 @@ static __be32 nfsd_test_lock(struct svc_rqst *rqstp, struct svc_fh *fhp, struct
 	err = nfsd_file_acquire(rqstp, fhp, NFSD_MAY_READ, &nf);
 	if (err)
 		return err;
+	err = nfsd4_lock_permission(rqstp, fhp, nf, NFSD_MAY_READ,
+				    lock->c.flc_type);
+	if (err) {
+		nfsd_file_put(nf);
+		return err;
+	}
 	inode = fhp->fh_dentry->d_inode;
 	inode_lock(inode); /* to block new leases till after test_lock: */
 	err = nfserrno(nfsd_open_break_lease(inode, NFSD_MAY_READ));
diff --git a/security/security.c b/security/security.c
index c50f833d55a6..96d444bba42f 100644
--- a/security/security.c
+++ b/security/security.c
@@ -2681,6 +2681,7 @@ int security_file_lock(struct file *file, unsigned int cmd)
 {
 	return call_int_hook(file_lock, file, cmd);
 }
+EXPORT_SYMBOL_GPL(security_file_lock);
 
 /**
  * security_file_fcntl() - Check if fcntl() op is allowed
-- 
2.56.0

