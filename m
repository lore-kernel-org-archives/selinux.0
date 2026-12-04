Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.160.175
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796418924;
	b=jGzHivjqlDQY3jzdcpZ2oSaliom3vHTrZKZdgqc+kpYEeNOQfNWKYjxQfS1E9Ik9r2TI
	 B7LBa8j+J2q2CFZv/62+7GvdZyCfPl7wC2VdgYmpBWGREcZXWFdrWOZmVqxsVKaXGalwA
	 5uiarkjKoMhapSXtSE5AAjUjeKAVCPcB6qzH44MLaVGXxSLL4aZu9v3cOGD5DqR1Qkg0r
	 ISdU0UnMhLp58T2MQ7ISK1RAuTRHR7l9dlG7+tjeZ6x3JrJHlT/HIFWfheTOqNcjhGQ83
	 BwxKVZYnUpKovwyIgMmLIsEdASwzzPgw5x+mtdeNW66MzIvKuDrQcg12r3GEcTwyB/g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796418924;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=NI45UNbAZPUhv6ABE/pxK1UV7B3QZXvBS0/ocOBIAoQ=;
	b=CmMusyKfzuulYrUvqgClqubtR59eH/prkj7AlikqaZjktjfwnspFoP5LLU4gNSjQdpRm
	 mAIk1Tp7lXuTF6iqCcTrD/P/y6pYZKU/Z7tMB9czh4Sq/l+0n792EgOXqRO4bcfm/wWtu
	 qK8wgC+C11gOlj51MvWbXNuCYsUOtDxUqJJHcQ7f5SmbgFkvsHXE1ZlJhyfZZYzYPR0Q9
	 x4qa30GF4jV3Y5Grkd9Twu8I6NKnycm19/fNhOUr5VuQW5ictFdSETeag76NsYAOUBxmI
	 b5v+4FjZeDaFjLCb8tB0D/f727ic6QMWpmCpeWLUarNJUIx+qiJpeWaUxn4bb0yIMDg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=asCkg+nI;
	arc=none smtp.remote-ip=209.85.160.175
Received: from mail-qt1-f175.google.com (mail-qt1-f175.google.com [209.85.160.175])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 90A80606A322
	for <selinux@vger.kernel.org>; Fri,  4 Dec 2026 21:15:23 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 90A80606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=asCkg+nI
Received: by mail-qt1-f175.google.com with SMTP id d75a77b69052e-5569551d19dso25214821cf.0
        for <selinux@vger.kernel.org>; Fri, 04 Dec 2026 13:15:23 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796418922; x=1797023722; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=NI45UNbAZPUhv6ABE/pxK1UV7B3QZXvBS0/ocOBIAoQ=;
        b=asCkg+nIVRNGiUThAv2IpK01fxsaBlYINZEJk2mr+IcPUNfhqJAvZGuJJ0/CuijDtj
         DHOe7Ls/sYv27oYxhkg8HNhQ2TDYrvhnVJz6PS/RZ/jibHXT2YtPcLjj7NZ5n51WmqNB
         65CYkSP5wKVWTDWb0lmrUqF3b4vYC2jgpr1onvY6cPKqgtqOHTMWgJvjj25C5dfn7YiX
         441xSIm5jP88V0U0eDrYNpfxRxCfKIDiKsRohWGSMAAMN+t6hKAnD4Zq7TA3n9W1GgnY
         IhJy25PGsFiL7Si9eyxPFyJXG2uuI3BBvvqRvWZOgcKf6pzMq2WbVu8Cbr+3kJC6u5hV
         ZjpQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796418922; x=1797023722;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=NI45UNbAZPUhv6ABE/pxK1UV7B3QZXvBS0/ocOBIAoQ=;
        b=rmaII9rhg3AnKvg9OvWrtYiwlQc1CVFONbBnBqzlzgi83KLo2YTpS+hmjZaRiAgxW9
         ZzqilFXDt5VNhTELT8UTtKQ3RixNBt/DEBTu/EFATb3M2jfUuAIGUThI7m65fpArevai
         33gshUm54a8z0OlRoIENJ2aP8nsWfN0vyw6e/SSPHRuT/xG9/8/k1VMxQuKwox0a4Mt2
         GsamdBHL8w9+5eR5AI4wfan3h4Qs/7J0rMBjftix+CjfPJT75aLhZlgnGKEeKqytdN3v
         WMWDcGb3ELBLOPbTsrciFbTEs5Vg2MNDNehwxY4Oqz4+/ESyEcXuzHXaU0KVuqib/O7w
         1wnA==
X-Gm-Message-State: APuU4Z+T/3U+CI31+E+YNMXsjXkULcTtXXfu7KPZRRkfW+2rgyzmXAmZ
	y+tPbrKYwVtJ/AyzkGfaK848ALSdHbMr4tn0D6/iT1PbNlS1GwYTtjlf5ye0TUp4
X-Gm-Gg: AZFdTZc638Zzfbfkizqz+2JQdpo8VVvZeV0wzK7k9Jz9xTlGv/67+CzX1K9svtPqmuF
	HXFKd5fWdT1cr+SRawC5yQbuTTThs0D+zR8F5WNNE+0MsrgOZJbUKtIfE5e+n/RxneXGnv36pVX
	8ky0E++9bFqDvUvbYSwVHD8htbaJijH1WzX5619EIaosyFs63Ma+q3+Gve6eyuCj5ynlyosXgK6
	d0uu/Irra3hK06pdmoYIDBO6fwshXWiTOreyhMyelm72mFvwf5qBDQP1LCzVF6AkhJZ+MNFhTKS
	flehAaIFcEFCKsis90/kxftc/GPj3RLZkXtag5vUAb7WJCivw1X31qoPYLS3F8cKj9+0JYNMIHH
	umuUgG0Ng7mFcATPwwhfUbM8TBVXNpCFrO70cmHI61m2hS4j6w7wvCoM2P6m8Xyo5Jry1qmgivv
	LiPb9c8Qu6Q7QMMxfDPKTOV7AsGkcj0p8Yp7l9kmjMd0Yv9jrYj5Lua3qGE9ok+YcejvuEKXljL
	gFbXBrBwarP7SNxXMaZ45jlVSjI64s/+DQONsttdGj1jcX5ohFzjj2QkDTajJOp2E8NifaGc7Zv
	C8CuYwvcy1E9ShXSh1t1IWYlcRk3lduCS2/aqjqbubp7EdrJBOYjAiouWKQ8wjTkQAN382CMsXV
	vSWcW5u+5lCXfxJeb1xZjv24Lldkbx0rOWCwLqdMT6CY/RCUEIGYiCbMW8Z+iS7zmEkp1LyJlin
	duXGMVtkW7y2dhQZuSxGhKxV/eHJFhngZTOolLXRAldhAw6w==
X-Received: by 2002:a05:622a:2b07:b0:55c:6ef2:7103 with SMTP id d75a77b69052e-55e38da6b2fmr48865481cf.39.1796418922421;
        Fri, 04 Dec 2026 13:15:22 -0800 (PST)
Received: from fedora (ec2-52-70-167-183.compute-1.amazonaws.com. [52.70.167.183])
        by smtp.gmail.com with ESMTPSA id d75a77b69052e-55e36649c3csm29332571cf.14.2026.12.04.13.15.21
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 04 Dec 2026 13:15:22 -0800 (PST)
From: Stephen Smalley <stephen.smalley.work@gmail.com>
To: selinux@vger.kernel.org
Cc: paul@paul-moore.com,
	omosnacek@gmail.com,
	Stephen Smalley <stephen.smalley.work@gmail.com>,
	miklos@szeredi.hu,
	akpm@linux-foundation.org,
	18670333770@163.com,
	guoziyang25@nudt.edu.cn
Subject: [PATCH v2 2/2] selinux: check FILE__MAP when rechecking remapped backing files
Date: Fri,  4 Dec 2026 16:11:18 -0500
Message-ID: <20261204211116.32439-4-stephen.smalley.work@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261204211116.32439-2-stephen.smalley.work@gmail.com>
References: <20261204211116.32439-2-stephen.smalley.work@gmail.com>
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
v2 fixes missing parentheses in the second patch of the series that
somehow didn't get picked up (note to self: always check for
uncommitted changes before sending!). I did not make any changes for
the low severity comment from sashiko because FD__USE is only checked
when the subject and open file SIDs differ, which is not the common
case, and the order in which the checks occur should not matter. Open
to further optimization if someone finds it matters, but I don't think
it will.

 security/selinux/hooks.c | 33 +++++++++++++++++++++++++++------
 1 file changed, 27 insertions(+), 6 deletions(-)

diff --git a/security/selinux/hooks.c b/security/selinux/hooks.c
index 4b494802b964..6447f99e56a8 100644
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
+	if (map)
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

