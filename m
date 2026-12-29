Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798562010;
	b=TlJ4c6FTBzQaG9VI9tvR1zFHkrkirXoLQBOBq3ucHDCA/7wag0fVqglZsorsH5fHUXpI
	 eFGee5YxP2qN8O9uM0PFmsP4O1xSS/c1H7XVbCBc3TP4wVrYBWD0UMZ6guSHW4Fz3ixXp
	 bqnVoQZg8WHtHJGP/U4CHEE9b3qBd2TJ9aAiuhWwNs1GB+O8AiLuM9oUFib04akkLrR6V
	 6mb3npXeqXD+qouocqSMAWDFZ/p0KdIoBUBDQtym6+lSdoLEJObb4RCdrQOaqIJ8LiCp6
	 SRS1bOLZ2uie+Cu2qzQzQDe7lr6Vktcs/AMN1T6MKRfWYj1QbH7zaL0hxFQALvj7YqA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798562010;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=0KUANGnG37jlegggqu+BbvfPpe3Z8Go0/skkfC4PSFE=;
	b=IVueclOl8mqhndvpwx32KBPzMllPkpidvfn9aimdblZomar5/PeOacAPXZcIlNiIZpwy
	 zqx00tMnsP8qOIREUHv7D9rXRHDOJT7d4H593oe+NJ0BidiXvhhbTNwEBnO0eB2XF4ZRU
	 9v2/dmQ7fNyid+WTVwbyvbcgz31GonJEe1IQi0i7JJ1jCJEsDsxULIq5/FAu8TQF6jzi5
	 vwT7yERaAKds7mt62DXsy2cxDoGVhYpE882td1tpdvgtgz1RCD1u6o6zosNtEYELf3xDO
	 520nXaARW6wK1RoplF8hLGrpdwBBfNbY98D7ln6TWaU/Y0iARiLnA8OJYTXJOoIR2CA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=KcZm4Dz8;
	arc=none smtp.remote-ip=209.85.216.54
Received: from mail-pj1-f54.google.com (mail-pj1-f54.google.com [209.85.216.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E3C44606A682
	for <selinux@vger.kernel.org>; Tue, 29 Dec 2026 16:33:29 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E3C44606A682
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=KcZm4Dz8
Received: by mail-pj1-f54.google.com with SMTP id 98e67ed59e1d1-3bb719a2acdso3926664a91.1
        for <selinux@vger.kernel.org>; Tue, 29 Dec 2026 08:33:29 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798562009; x=1799166809; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=0KUANGnG37jlegggqu+BbvfPpe3Z8Go0/skkfC4PSFE=;
        b=KcZm4Dz8fFnNlFvD12f/65cHk0mYK/D++G158i3qoPUGg2pEi2jcBcUmNQ1ZTsERnz
         MjWuwrzQlQYizG/IrH+wY+WG1xq0yzJKPBtLVcEqARUU4tx5DuuKudqrwIz+0klJTyM9
         vTD6glDH6Ch+7ad83j5PmoWYyQR3veZDg5UStv8I2trZBzM7G4TVLWSzmApjfC5mK8I+
         WU5a+w17il7AFVcX7kntGk2Kh0hhs8E2PWN3d6LGE5o5UxK/sw0L53isSAPPmsJxxmJI
         sdHcbSBQu5S/RWTb4oWstHMEnOwome8LcFe5bChjSr4wvqnGjvXLRVaPEkBiq9SJkdXS
         OKoQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798562009; x=1799166809;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=0KUANGnG37jlegggqu+BbvfPpe3Z8Go0/skkfC4PSFE=;
        b=f1kOh2JRX3H6YBU8RlpES2Sqh46lnU8hHjHZ1IQoxlQyKbxhIDUDvYoATFWs7DMGIK
         jGIPCdm+Ulsdgv9Vvyv4DHPzG4sxmjiU5AN2Sw54lLhYMgUHWQEoLFvxri1m4ZT6Jju8
         6r0XE1D2fQDYLwjMbCWD09pR6jCCJtiEzMaT2oA1lY20FtPivaNRZxAnFl84lgkcr8QC
         NSsuHSaQwPXQ/hEsvIFUHtHSJW2klsRbia31Xi45IQ1yfe1b5XfhRaxKbIVf45Gi5F5S
         y7X6VAjLlXJPiEeGDxW1pZC+ZoNpY7bKaabght58tGFM7Ypuaa/l7X9x87Pe1QGVUJdv
         b7FA==
X-Forwarded-Encrypted: i=1; AL+hErFFPrHR7MBGkBRRaRa0sLp+9P8itf7FQglKEXxxiYUPMfsJIBGVy7GP/rYsIY+6cKXSsOyi/XUn@vger.kernel.org
X-Gm-Message-State: AB4q+uGtckHv9suEAJM7aGQ2/JckZ4GfdQYsTX6sZ+Rc3VBpWHBJIoh5
	lmBpHnNInc6dZQrvBboqa7zHJwJqjdEx6HBbfeAhKfNnF3EpEq+w8oNI
X-Gm-Gg: AZFdTZeZ+u8wmIR/K6KvaC9mKE2RzzDtD4gWfsdTpIr4/nQQ5EsR6QUNsdQYq0TuoKs
	dnKy7qpu0Vvt/I9O7XoIKiSWpXFWPcOcY3klWT8E02YswQPqsE3d/q9zETLF1DUeffj78LAm9oZ
	qHjIBMP/Wl8pPEL7X28UNheFdrdrMjGuQiG3UUYBKf9Q0hvSAvzSXRrBO8OsqQx2h567Cbj/QF0
	A/w1KabvtUd4XOvmGnwKYasRbcL+wxtItLTd/+cDounpz7B8SxJCS0wQhr3y6I2YQlEurOIOmr2
	klMog1lV5pZcaZzZYdoQ4hxqUTsiGCH4nHvk29z56qD8nIg1+vZiwQ6WoU/iYPjcP5+vjK54H9f
	BZed8z3rgXltMgCTfGTlrWShV7DhXxenO1fZE4hnwPxQsBVu6JVqyp+Ula2NYZAixIqu/WBMsWO
	lboLFj91ysFG/YwbtyMVIIHku+5x6Hx6CFQ2i6aMKYnADjujt0mpZT71wl8HVcP9Psf9en+/MuM
	66kJeNt6Xi9y/a/Z6TT7Ay3QKjud51rFQoCqS0aTBIs3v/1PLngdF3Aw0mdKq/ifViRs9eP2ZA3
	5MRhqe9rVgMZC26lwaFm5v0twksj7B98H/m1JWHCMt4YsUKBxQAZFnRCfACD4RcWbX4QO79riLr
	5iWhi4lPsbrrRN8PbMPvumg8uGw5yB6YBMzOFvk4cdX55OTaoSrIj0BLodCl8zdNQ48hu8LpRYp
	0=
X-Received: by 2002:a17:90a:d888:b0:3bc:8da:925a with SMTP id 98e67ed59e1d1-3bc08daac49mr14230412a91.12.1798562009224;
        Tue, 29 Dec 2026 08:33:29 -0800 (PST)
Received: from fedora (n49-177-87-40.rdl1.qld.optusnet.com.au. [49.177.87.40])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3bcb91874e2sm5184322a91.7.2026.12.29.08.33.24
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 29 Dec 2026 08:33:28 -0800 (PST)
From: Ronnie Sahlberg <ronniesahlberg@gmail.com>
To: linux-nfs@vger.kernel.org
Cc: Chuck Lever <cel@kernel.org>,
	Jeff Layton <jlayton@kernel.org>,
	Trond Myklebust <trondmy@kernel.org>,
	Anna Schumaker <anna@kernel.org>,
	Paul Moore <paul@paul-moore.com>,
	selinux@vger.kernel.org,
	linux-security-module@vger.kernel.org
Subject: [PATCH 12/14] NFS: Don't turn revalidation errors into ESTALE in nfs_weak_revalidate()
Date: Wed, 30 Dec 2026 02:32:20 +1000
Message-ID: <20261229163222.2650404-13-ronniesahlberg@gmail.com>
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

nfs_weak_revalidate() returns 0, "invalid", for any error, which the VFS
turns into -ESTALE. If revalidating the root of a mount fails with
-EACCES or -EIO, opening it fails with "Stale file handle".

Return the error instead, except for -ESTALE and -ENOENT, which do mean
that the inode is gone.

Fixes: ecf3d1f1aa74 ("vfs: kill FS_REVAL_DOT by adding a d_weak_revalidate dentry op")
Signed-off-by: Ronnie Sahlberg <ronniesahlberg@gmail.com>
---
 fs/nfs/dir.c | 11 ++++++++++-
 1 file changed, 10 insertions(+), 1 deletion(-)

diff --git a/fs/nfs/dir.c b/fs/nfs/dir.c
index 34d720c06e3c..3c0370791e42 100644
--- a/fs/nfs/dir.c
+++ b/fs/nfs/dir.c
@@ -1908,7 +1908,16 @@ static int nfs_weak_revalidate(struct dentry *dentry, unsigned int flags)
 	error = nfs_lookup_verify_inode(inode, flags);
 	dfprintk(LOOKUPCACHE, "NFS: %s: inode %llu is %s\n",
 			__func__, inode->i_ino, error ? "invalid" : "valid");
-	return !error;
+	switch (error) {
+	case 0:
+		return 1;
+	case -ESTALE:
+	case -ENOENT:
+		return 0;
+	default:
+		/* Not shown to be stale, e.g. -EACCES: the VFS would turn 0 into -ESTALE */
+		return error;
+	}
 }
 
 /*
-- 
2.56.0

