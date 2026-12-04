Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.160.179
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796417094;
	b=YCGIKP2ttBF1y2cwSRAGJSsteW7/YThTWYpeSjjd9G84+7f6B/U6RnL/BJY1tK51KVFX
	 wVQjesf8vS2VWkboARym74yLCYjDaWJ9F6+IdnVJN3J9nqhAcBEodwLE23zb1TLyotdJa
	 YOJT4oWzM49Tb7E2ETjLNE27xEQKsFUKa3YkhAdrB7LxHWztZXuuZKtli+Eu1kzIJI+tW
	 PtJctnyIzUx0731EJ5hgm2O6AjtAWZSzMFWqcNRU+AcXZfVPss0XdoUr/9VsfWuIFxdAl
	 WYku59zGScKjssLrJjus3khZqipTAcXyyozSh2uSBjA81Qs8vl85DhB34HkHAmdsoNg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796417094;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=NHHohYMD9LjVj6xUvCo83tNx4JWlfgOO2fhQWZSqDd4=;
	b=NEe6N5E9jDm9zErzx2WjN7mahXtkpa/vg584t32wRVdTfJQdHzukDWOZCnlWT20nPmCB
	 HlSf+RLYs0T+GjQ/GHbRnSrWdKigw0wbVDERRIRZ3KhmvMljhgefm9AAunYGdpixvijw6
	 oCq1Mouw2ACf9FcdTx+8YdifbepT0JxB1ktsw6tgjq1bZSnvaevGB2O23cl97rzHZ3uxB
	 Ulb1HF7V0bQDBWFKIUP6vVkY9bE2JL4I4cAQ6reUxLY/l4rQkaa04UxjPTec85eueuHOe
	 SYZe4LK3T4F+eWoXkdA0vSIpnJtMHKk1LDGuUpJOL+alS4CnSXoqz5tArUgm2aBumxg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=QsQxnnhw;
	arc=none smtp.remote-ip=209.85.160.179
Received: from mail-qt1-f179.google.com (mail-qt1-f179.google.com [209.85.160.179])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9C685606A32C
	for <selinux@vger.kernel.org>; Fri,  4 Dec 2026 20:44:53 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9C685606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=QsQxnnhw
Received: by mail-qt1-f179.google.com with SMTP id d75a77b69052e-5430f70c827so16283761cf.2
        for <selinux@vger.kernel.org>; Fri, 04 Dec 2026 12:44:53 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796417093; x=1797021893; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=NHHohYMD9LjVj6xUvCo83tNx4JWlfgOO2fhQWZSqDd4=;
        b=QsQxnnhwVyhJF2ipwXdv8rTmzMCQhV+D9vyR2a7F0+juRE0VH/n9XE7Mv6eOToZJ4s
         IUsgRauYg4s50Q9psyI4YXOtnEuTcw/DBzxR/hK0McNfBRbQTMr8Lf3uqYYb0GM93ISF
         zrGeK9bcdVk+cZ2AwkcAj+/STHYD0a1OmX+YWgfNOT/M8mIHsUBMZ1zp1aNED5KVgxZV
         HJnBSsBU4bDzW9c0CHt73Cp7hkucjL2ZG7XYTikZg/HTLNcz5kZxJInYe47kmV7gU78D
         xkeu3D5rFBoAFJV2mW568xSH9ZOpy1S05Vo2f679NBectGwv2JwUhquw54uF7GV3lGv0
         ZhFQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796417093; x=1797021893;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=NHHohYMD9LjVj6xUvCo83tNx4JWlfgOO2fhQWZSqDd4=;
        b=ruRTrsUlFUUqP9nI9iMynTyhHbiuDj6oT0fxG8c3R0vUj4+QEq41Fgz/kEJXO/fsgI
         yCeRKb7E8uHQ0DqGNTbi6uzS4QDfbaDIDLpm5E8o7JEhokQ4sCYYH+U7NGpr+aHB5rBR
         QCX7UluHFQB8BLlnqIfhbMPmuxk5biV9NiY1vACc0xEZA9o36RYmA1w8nrCssOznF0hK
         CiPXIOf6SEtra8aOlanl5QkDVDgEZDiIobyxGERXveVKIJPPEQFPLg7L0wBVMUI8NACd
         YjdDYt8+/tqBgwAQfDJedf6Yp5fvpvqi3jzN3IzL2jeoLRVbl9G3b7NrGvN9C+IqlBXe
         /zCQ==
X-Gm-Message-State: APuU4Z9k1f83YKuU50JuSO/AITu7D6rFTcDVz5gUsLaylmNk/bP+igOn
	JUorQrMbGMKXyWt91CZze98fSCZ+0L5gv9ENq6aIWc050MQfnu8Db8kYYU3SzRth
X-Gm-Gg: AZFdTZdJTLl4GADmzuY9si4uU0gqVHoRBSYxVfZ0Ykc01o7cy4YEcJNoe6V6LxlQ+ra
	mYiqKZ3QAhksmSsIt6gKblJUtNYWjXu2dwIGeipVUejfYLBs+OcqRlwOKmSNclq8HWED3ucN9ou
	Lhv4QDGP/AqftTqz9tcSH3MtmbemGjUmrFJmYiecevgFTTzz9ry5n7wRpVapYdBcPJHCDpphpa3
	eHRzd2AgJ/zizL6IUbtNEnYg2y/71xBJLTcm8e3DOZN35OD1RUnaP+nS5XDX14OsUc+Uw657avQ
	JR2AONFEfiGtABMv2qtPfsrXTq98TzqDoBsZFtiZqMrBbyWmY1zbw964aLJP5HDLrZLlSNuabhX
	+QCwMtyuhdIWtvy1E31BfUliCpc7EfXTWoFe8vuSI+hco/6crkQniHcYBlpE4HPEcx25JEMYjPo
	J8hULTcpPlF95ipB53K+Jau9DIMffrHSHwnJtGKJehnfYbj1idZcLTUBsE+bBBtIMWvk/UYGXzp
	3Vv68XZTVR401G92+OUs9+HSpWuA9qwuTaN3Ge3ySIM2LOmqDLOC/ODllUiH/z1uKL57gh41o1m
	8DIB0fyqP7+JSBFRhdOVq6qijb92POoUu+s6WB/R/DZyB7QxNkVW24BxCsHWeJJj5Bldc22hkZl
	1NbZEV7pj4k/G1ru8BWkJQjiQIWn0y/rHLaY7D/yBH6nVnU75RbvwmrMPNhgXHWF0EN+PZcqg0r
	18xyf276HcuaXUhhJb/9ynwZk4Aw6v5a3PrjB1fGppjGiIpg==
X-Received: by 2002:a05:622a:1f88:b0:537:b9f5:4682 with SMTP id d75a77b69052e-55e38d85ddamr49355801cf.61.1796417092715;
        Fri, 04 Dec 2026 12:44:52 -0800 (PST)
Received: from fedora (ec2-52-70-167-183.compute-1.amazonaws.com. [52.70.167.183])
        by smtp.gmail.com with ESMTPSA id d75a77b69052e-55e36687d84sm29631361cf.24.2026.12.04.12.44.52
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 04 Dec 2026 12:44:52 -0800 (PST)
From: Stephen Smalley <stephen.smalley.work@gmail.com>
To: selinux@vger.kernel.org
Cc: paul@paul-moore.com,
	omosnacek@gmail.com,
	Stephen Smalley <stephen.smalley.work@gmail.com>,
	miklos@szeredi.hu,
	akpm@linux-foundation.org,
	18670333770@163.com,
	guoziyang25@nudt.edu.cn
Subject: [PATCH 2/2] selinux: check FILE__MAP when rechecking remapped backing files
Date: Fri,  4 Dec 2026 15:43:55 -0500
Message-ID: <20261204204354.18371-3-stephen.smalley.work@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261204204354.18371-2-stephen.smalley.work@gmail.com>
References: <20261204204354.18371-2-stephen.smalley.work@gmail.com>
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

remap_file_pages() establishes a new mapping at a caller-chosen page
offset, so it must pass the FILE__MAP check that mmap() performs.
Give selinux_backing_file_recheck() a bool map argument:
remap_file_pages() requires map on the user-visible file with the
caller's credentials, and on every saved layer and the lowest backing
file with the respective mounter's credentials. mprotect() keeps its
existing checks, where map is not required on any layer.

Link: https://lore.kernel.org/lkml/CAEjxPJ5tOwBfXpqbb_pFkjtHGtrHYL_idAj=es9QDGE1qPLDBA@mail.gmail.com/#r
Fixes: 82544d36b172 ("selinux: fix overlayfs mmap() and mprotect() access checks")
Signed-off-by: Stephen Smalley <stephen.smalley.work@gmail.com>
cc: miklos@szeredi.hu
cc: akpm@linux-foundation.org
cc: 18670333770@163.com
cc: guoziyang25@nudt.edu.cn
---
 security/selinux/hooks.c | 33 +++++++++++++++++++++++++++------
 1 file changed, 27 insertions(+), 6 deletions(-)

diff --git a/security/selinux/hooks.c b/security/selinux/hooks.c
index 4b494802b964..59345f5a41f8 100644
--- a/security/selinux/hooks.c
+++ b/security/selinux/hooks.c
@@ -4147,22 +4147,43 @@ static inline int file_map_prot_check(const struct file *file,
  * Recheck a backing file that is already installed in a VMA.  Operations
  * which do not go through backing_file_mmap() (mprotect() and
  * remap_file_pages()) only have the lowest backing file at hand, so check
- * the user file with the caller's credentials and every saved layer, then
- * the backing file itself, with the mounter's credentials.
+ * the user file with the caller's credentials, then every saved mounter
+ * layer and the backing file itself with the mounter's credentials.
+ *
+ * remap_file_pages() establishes a new mapping, so it must also pass the
+ * FILE__MAP checks that mmap() performs, on the same subjects and objects;
+ * mprotect() only changes an existing mapping and must not require them.
  */
 static int selinux_backing_file_recheck(const struct file *file,
-					unsigned long prot, bool shared)
+					unsigned long prot, bool shared,
+					bool map)
 {
+	u32 av = file_map_prot_to_av(prot, shared);
 	int rc;
 
+	/* the user-visible file with the caller's credentials */
+	if (map) {
+		rc = __file_has_perm(current_cred(), file, FILE__MAP, true);
+		if (rc)
+			return rc;
+	}
 	rc = __file_map_prot_check(file, prot, shared, false, true);
 	if (rc)
 		return rc;
 
-	rc = backing_mounters_has_perm(file, file_map_prot_to_av(prot, shared));
+	/* every saved intermediate layer with its mounter's credentials */
+	if map
+		av |= FILE__MAP;
+	rc = backing_mounters_has_perm(file, av);
 	if (rc)
 		return rc;
 
+	/* the backing file itself with its mounter's credentials */
+	if (map) {
+		rc = file_has_perm(file->f_cred, file, FILE__MAP);
+		if (rc)
+			return rc;
+	}
 	return file_map_prot_check(file, prot, shared, true);
 }
 
@@ -4215,7 +4236,7 @@ static int selinux_mmap_file(struct file *file,
 	 * and a valid mapping can be denied by a spurious fd { use } check.
 	 */
 	if (file && (file->f_mode & FMODE_BACKING))
-		return selinux_backing_file_recheck(file, prot, shared);
+		return selinux_backing_file_recheck(file, prot, shared, true);
 
 	return selinux_mmap_file_common(file, prot, shared, false);
 }
@@ -4317,7 +4338,7 @@ static int selinux_file_mprotect(struct vm_area_struct *vma,
 	}
 
 	if (backing_file)
-		rc = selinux_backing_file_recheck(file, prot, shared);
+		rc = selinux_backing_file_recheck(file, prot, shared, false);
 	else
 		rc = file_map_prot_check(file, prot, shared, false);
 	if (rc)
-- 
2.56.1

