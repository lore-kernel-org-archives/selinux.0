Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.160.173
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796417093;
	b=gRK7ot6b/iq7yL/SBLPSx05Pq6MmvU7AQj8+4UmXRmbLI7eUoKwJgSbKdub3iNJBBO+B
	 og2Eql5Hu2rklWY2Q/i7607q50vScqKucIC+slxW6GMhN4//ZOtPEJjVhQihQabm64WLd
	 mc3qfnLtdE7JHX6XAg9GY5NsFlox1/LBSVM/ipN0gxI8hHRxYlfQJ9wqdimP1/hfaJLVO
	 pLFC0LmjiisXud+ItVZE4T1TqLXZkizP1pFvmWeqt70UHnto7c+Ip2ckgKf2EjUN8omVq
	 Q6zuK5n+7u+4f1pMdV2GMfiXY1c/M6E6YsxVYNfJZ8tdLAygSPB3B+fY008bpbiBspw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796417093;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=OH1hF8KZ77yZO+qeqT9iBB1hJNJUIMWyk/jeV+bd4mc=;
	b=2BuTXtc+EZsYhEBqp7nwcfMeLGY18bSdIVw4hOiLv+n2ESjt9xCVpgjF4Z+v+gwXgmIz
	 DM2/M1oxDj62qD/wGI+pM/AtOino/RbVROAeRgCVAEQcskqrLe08KzMqQEE9FQkoJ87r1
	 RDfqgqQsj87a1T+sbX7PuTjFsKORWB+zQBLl+ih0dXQg+sqA+DMsLOY2TUZdIC2zNGBF+
	 lJkVxvpAWmm3MxkY/EKPxGwvLnXcTw+i9UT6zo5cSiQ9nTKPmX0UgmcqgtkXg0OzqpkB5
	 2EZTzEL58KX2GrFHJh3DjahvBdoG5qxqMNraQuZgQU1hmUh78LcZThl+fVZXQG1FJ0w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="HuV/zOnR";
	arc=none smtp.remote-ip=209.85.160.173
Received: from mail-qt1-f173.google.com (mail-qt1-f173.google.com [209.85.160.173])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 57DA2606A322
	for <selinux@vger.kernel.org>; Fri,  4 Dec 2026 20:44:53 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 57DA2606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=HuV/zOnR
Received: by mail-qt1-f173.google.com with SMTP id d75a77b69052e-55d30c054dfso14877691cf.0
        for <selinux@vger.kernel.org>; Fri, 04 Dec 2026 12:44:53 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796417092; x=1797021892; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=OH1hF8KZ77yZO+qeqT9iBB1hJNJUIMWyk/jeV+bd4mc=;
        b=HuV/zOnRf4GYTusP63BCsz3QvEo6R2e9F2SYmoU3dlXY2ZSNxjmj5+OKMKCEsn2Z45
         wpD3JDoPl0YiOjWJmq+3gvDShsVtwgY8nk530oYQv8H/zz2qbEy/rYcrJXYXEoaKBArW
         BL+010G4UyXq6NkrDWwjEQ+vAXHNu8DV6t/CjQeLaixQ2jZVZv51OXMtjnaX4cnnscP7
         ycz5pfyjAI1jAwWrBqbwAb4HHfG9ZMjdxhjkBsR29eJaFb0peIMbqDcvsfPxy/2ka8VQ
         5jfrbcnB3n4iOKI0gpg51KnoXt+lTrkpnllB7cPypRI1jhuXvg85hBTylgzhO4zdD1LX
         zROA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796417092; x=1797021892;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=OH1hF8KZ77yZO+qeqT9iBB1hJNJUIMWyk/jeV+bd4mc=;
        b=hdX/eQaPikYqqzwJ+ZVzBiTOVrRacmE3ALrgoXqIwndJa0HZlsw7nScsfMhE7Pk5NF
         bboXR2+4BIMGNsMgu3sEbX4bgYB91sfQ7CHcxYo5kuz0wrSvZx534Y4dLqJqZZJUvYw8
         VaklBIU0FJWh2Ihz0wh/kWgUcWxBxzc/HOSh1wBK+OczGIH+rd0RvL5plyjCi4vbluu4
         j3OT2hwk7wRkOduyIypLG7DnwrXOOoat3cywTzhWdtlxKpRlz2ZB1BT/kFrJ7RzwFlq4
         0fjzxrV31jYzG9ch/G89bCM94JIngamzmHnCZ6KleFJANJXcisZBL/FwmciC0tIcX2NK
         MMnw==
X-Gm-Message-State: APuU4Z8+s/tCIXZ3Sp6aD2/8qLblRXzJSDCnc/Jzu2l9NL/nIKiqINWH
	o7oQIittzSqEErXCl6WYDFQ9CiMcm70Gm73dB1EaXjd0F/8EsVrXrHRx5wtjtA0f
X-Gm-Gg: AZFdTZf/9zyU4LQGP7W0sh9/Ilu8chYcI+f0j45eJifMKzYIfZqswvG/2ByKrxipYfg
	0BR68T7GLsuWAw+ceWhz5ROtkaIDPFnS7PdGUe6vT/qfHWmmxBuAWPsXWThmMXA/YoG6s9v7LTR
	jCTXnDHzpBDoRIggGcyqpg2hGidy+CRusQrLVx7rWODpThs7auwwndS/G9bU5OSCdnv42bXMTXi
	nglLW7gVwKk6niH5wWRGxXgvQm/5epbfcmTF3PtthyEADM1cUsbVXnPuvP3VuuZ75pqLUj7r6um
	7b5nbxm2utpRhx6tElwsMT+tEJf/GbUn0eY1ylOSTZ19z2EqCgJKg/ZCZFgAzrcSdu9qaUnfpdv
	dxBAwF9wmI9FRuVkoMZsvueNhmhDcg5xU34pkwx2oXjgyRXbbuBuRIxya0mqRXUCBYe1QOR66hB
	fm+X17+hE2l5hMX5BFfRVcgVIeFSwv+tofzaXuqY8pa7MlEUD2OVUbjlZ51BoZVGMzUd4vq/URd
	Zy2iv/15+BN/ey5kVvaYbK2dXkZboR5zacHftO4fkXa7Zj7SYBhRmfStFl58dzb9F1ZF68w67yF
	6mtWaAW8HsIvaeN2Q7juN1j9wVa+sre2T8+kuex7x+mZxEIbs5I8BuwoxnZsvOJt/sjeIX+bCda
	ryQyJYvDEihyVtHaUGU6rKDuIUTDTlhbxVL0d/N6fKBw/6l3La9Bcs3BZAVR91pqQJGzYmrelDc
	G8Xa4L9E0zJY4oI6Vv7uFCH/UyE4qlepsOAU9owFPTPcehWQ==
X-Received: by 2002:ac8:5d04:0:b0:55d:2b01:4052 with SMTP id d75a77b69052e-55e38d795bdmr51137811cf.53.1796417092158;
        Fri, 04 Dec 2026 12:44:52 -0800 (PST)
Received: from fedora (ec2-52-70-167-183.compute-1.amazonaws.com. [52.70.167.183])
        by smtp.gmail.com with ESMTPSA id d75a77b69052e-55e36687d84sm29631361cf.24.2026.12.04.12.44.51
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 04 Dec 2026 12:44:51 -0800 (PST)
From: Stephen Smalley <stephen.smalley.work@gmail.com>
To: selinux@vger.kernel.org
Cc: paul@paul-moore.com,
	omosnacek@gmail.com,
	Ziyang Guo <guoziyang25@nudt.edu.cn>,
	miklos@szeredi.hu,
	akpm@linux-foundation.org,
	18670333770@163.com
Subject: [PATCH 1/2] selinux: recheck backing files on remap_file_pages()
Date: Fri,  4 Dec 2026 15:43:54 -0500
Message-ID: <20261204204354.18371-2-stephen.smalley.work@gmail.com>
X-Mailer: git-send-email 2.56.1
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

From: Ziyang Guo <guoziyang25@nudt.edu.cn>

remap_file_pages() re-runs the mmap permission check on the file that is
already installed in the VMA.  On a stacked filesystem that file is the
backing file, but the check is still the plain mmap_file hook: it checks
the backing inode with the caller's credentials instead of the mounter's,
skips the intermediate backing layers, and can deny a valid remap with a
spurious fd { use } check between the caller and the mounter domain.

Reuse the backing-file recheck that mprotect() performs: check the user
file with the caller's credentials, then every saved mounter and the
lowest backing file with the mounter's credentials.  The helper is shared
with selinux_file_mprotect() so the two paths cannot drift apart again.

With an overlayfs mount and a policy that grants the user access to the
top-level file but no fd { use } to the mounter domain,
remap_file_pages() fails with EACCES and logs the following denial, while
it succeeds after this change:

  avc:  denied  { use } for pid=123 comm="remap"
    scontext=...user_t tcontext=...mounter_t tclass=fd

Policies that deny the user file or a backing layer still deny the remap.

Link: https://lore.kernel.org/lkml/CAEjxPJ5tOwBfXpqbb_pFkjtHGtrHYL_idAj=es9QDGE1qPLDBA@mail.gmail.com/#r
Fixes: 82544d36b172 ("selinux: fix overlayfs mmap() and mprotect() access checks")
Signed-off-by: Ziyang Guo <guoziyang25@nudt.edu.cn>

cc: miklos@szeredi.hu
cc: akpm@linux-foundation.org
cc: 18670333770@163.com
cc: guoziyang25@nudt.edu.cn
---
This is on v7.4-rc5 in case you want it for stable; if you'd rather it
be re-based on selinux/dev or next, let me know and I'll re-spin. I
did not yet Ack this first patch because it needs the next one to be
fully correct; if you want them squashed, let me know and I'll re-send
a single patch with Ziyang as the author and me as a secondary
Signed-off-by.

 security/selinux/hooks.c | 56 +++++++++++++++++++++++++++++-----------
 1 file changed, 41 insertions(+), 15 deletions(-)

diff --git a/security/selinux/hooks.c b/security/selinux/hooks.c
index 6c4c64d6e904..4b494802b964 100644
--- a/security/selinux/hooks.c
+++ b/security/selinux/hooks.c
@@ -4143,6 +4143,29 @@ static inline int file_map_prot_check(const struct file *file,
 	return __file_map_prot_check(file, prot, shared, mounter_check, false);
 }
 
+/*
+ * Recheck a backing file that is already installed in a VMA.  Operations
+ * which do not go through backing_file_mmap() (mprotect() and
+ * remap_file_pages()) only have the lowest backing file at hand, so check
+ * the user file with the caller's credentials and every saved layer, then
+ * the backing file itself, with the mounter's credentials.
+ */
+static int selinux_backing_file_recheck(const struct file *file,
+					unsigned long prot, bool shared)
+{
+	int rc;
+
+	rc = __file_map_prot_check(file, prot, shared, false, true);
+	if (rc)
+		return rc;
+
+	rc = backing_mounters_has_perm(file, file_map_prot_to_av(prot, shared));
+	if (rc)
+		return rc;
+
+	return file_map_prot_check(file, prot, shared, true);
+}
+
 static int selinux_mmap_addr(unsigned long addr)
 {
 	int rc = 0;
@@ -4180,11 +4203,21 @@ static int selinux_mmap_file(struct file *file,
 			     unsigned long prot, unsigned long flags)
 {
 	const unsigned long map_type = (flags & MAP_TYPE);
+	bool shared = (map_type == MAP_SHARED ||
+		       map_type == MAP_SHARED_VALIDATE);
+
+	/*
+	 * remap_file_pages() passes the backing file that is installed in the
+	 * VMA.  The regular mmap() path checks the user file and then calls
+	 * selinux_mmap_backing_file() from backing_file_mmap(); re-run the
+	 * backing checks here as well, otherwise the backing inode is checked
+	 * with the caller's credentials, the intermediate layers are skipped
+	 * and a valid mapping can be denied by a spurious fd { use } check.
+	 */
+	if (file && (file->f_mode & FMODE_BACKING))
+		return selinux_backing_file_recheck(file, prot, shared);
 
-	return selinux_mmap_file_common(file, prot,
-					(map_type == MAP_SHARED ||
-					 map_type == MAP_SHARED_VALIDATE),
-					false);
+	return selinux_mmap_file_common(file, prot, shared, false);
 }
 
 /**
@@ -4228,7 +4261,6 @@ static int selinux_file_mprotect(struct vm_area_struct *vma,
 	int rc;
 	const struct cred *cred = current_cred();
 	u32 sid = cred_sid(cred);
-	u32 av;
 	const struct file *file = vma->vm_file;
 	bool backing_file;
 	bool shared = vma->vm_flags & VM_SHARED;
@@ -4284,18 +4316,12 @@ static int selinux_file_mprotect(struct vm_area_struct *vma,
 		}
 	}
 
-	rc = __file_map_prot_check(file, prot, shared, false, backing_file);
+	if (backing_file)
+		rc = selinux_backing_file_recheck(file, prot, shared);
+	else
+		rc = file_map_prot_check(file, prot, shared, false);
 	if (rc)
 		return rc;
-	if (backing_file) {
-		av = file_map_prot_to_av(prot, shared);
-		rc = backing_mounters_has_perm(file, av);
-		if (rc)
-			return rc;
-		rc = file_map_prot_check(file, prot, shared, true);
-		if (rc)
-			return rc;
-	}
 
 	return 0;
 }
-- 
2.56.1

