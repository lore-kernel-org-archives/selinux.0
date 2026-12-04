Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.160.177
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796418845;
	b=osCKTgz35RuEL7O/OauQbgB3Frl/upMInx32ptTg8cpzzYBdHcrEgkyUeti7qPy0gicZ
	 yQIoGxD+pKh81kTn2C+RAOLBpZAfvS9uaeN5bbkrXoH/+8zklsDch20jpzv0iJ4Tk4sko
	 QURUraky0LIyZPtn3JijMdYVhYxTHtq8t2HPQrk7GBQn3tic1V5NqM1ZMxutPOJKxJaju
	 25LYHW0uuXmTs/02d1BrwEArkjKuNJRa179v5WuWaxbroiWOefvqvMAg5ldDvi18VyA9I
	 APls8kfySTxMmXWCMurzEZF91ip4X4lx5IUUQ/N2mQDshcgtS1FaOQsxOKT2u+RiDNA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796418845;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=8F//f9ZO/cMVEGl7QK8lwdmI0eyIZoeQZpy3SlA50bw=;
	b=2u/y1NcR7ek7i07WarJp2vpeB4bcSYZVlrM7Sm2Eh3V0eHZFPjKr06Y/6mnhwrudS6Pc
	 yubbQHdi2QqcoZul9yV17OCypPynE41zI4O4E8Z3kPTtvrFqmPaTP8eD49nvmHeAwPvNR
	 opwJrCp00WuV3IWagVZIXsC49UifrOjlvw0Iz3zsqmqYf9Stsie8xnvl1Cyo2him4N1rq
	 pBF/O/Bsah9OtLnhoQJjnLuCxdG6Crn/7Gx0VxEgN8JyeYhk5fHErsifxqCMmk842eO/d
	 gF2Acp2UKrkACFjFlQjbIIagzLBc7exSGGhvh0SO9CsbI4NaaJpG/MqNbquRzQOreRA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ajohGY2H;
	arc=none smtp.remote-ip=209.85.160.177
Received: from mail-qt1-f177.google.com (mail-qt1-f177.google.com [209.85.160.177])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 937A6606A322
	for <selinux@vger.kernel.org>; Fri,  4 Dec 2026 21:14:04 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 937A6606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ajohGY2H
Received: by mail-qt1-f177.google.com with SMTP id d75a77b69052e-55d2b4a99d4so13909301cf.1
        for <selinux@vger.kernel.org>; Fri, 04 Dec 2026 13:14:04 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796418843; x=1797023643; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=8F//f9ZO/cMVEGl7QK8lwdmI0eyIZoeQZpy3SlA50bw=;
        b=ajohGY2HzuW16Bm7Go2WV+bKfkBe9LdwRA/Q55mnlHrrkLIK2Py7acZukfCKkOs29Q
         WFlTzlAQ1sJYMWdvut7gX6PWLnsdthYvgihrUcT79cG2W9c56VlZyBLbZOoawqDCaK1r
         xhcdFL4tfHPJ8Xo7q3Awe8SNEnwowuc5G/NiMAvKG2jAEeNeyNPIFiGqGW8G489DKL3E
         rGgRVXmAigRNzclLpL+aZ1+ItyXauwJ5hXooAGj+bNvekcxF4Au0qId6Q4P4yuVAuyXf
         AUmEcOZ0yIMWEoqpyxogBtyib15GMSb+KpEHBwxtbuGUp3K0o3XNlEFy+CSufIR//+Yp
         oCcw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796418843; x=1797023643;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=8F//f9ZO/cMVEGl7QK8lwdmI0eyIZoeQZpy3SlA50bw=;
        b=ECwW02XFt6PRiserkPljmqQJCEb8s/kfN8xa9Mx1g8fZoOjhzTPr/x4TnHXsu1hPMP
         x0DrXH1IgutDX1EtKBMcw9gBQveNY4zJEqeSx+2Ony9U/6Co5fSkN5GtOT4Wnix0NCdn
         tdtJdeFk8sldWu647gHReDLg4xT81rZ42oT6cIE3Zun9phkKUnqvF2NEnMCoXOYu5nc2
         tfiK9lZ4AHoc7LT5gJvCKEQR9zhtFA9swrE+/xKS4v0RdhEgPKKsZ++0QosaEcipf3Oi
         bbR1AFesFZQtw04H8potU1SZKisRexUwb0JHRB2DU8i5xaCyVXGurJgEANjaOPYtGwOF
         58vg==
X-Gm-Message-State: APuU4Z+DitGTuYxdy2zlHkrWFJT1fYSZC6JfPpj94NmZOYBl7vhlJdVS
	1o6q3vhxkfQK11TEuRYrPhgc2r+UDFLX1jp/FaBlktZ5tbT4zAg1f4ujQp0l+Cq5
X-Gm-Gg: AZFdTZdkahd9O+5HM5KNwg4IGzK/TwXXJSypWsBD0B1HWuc3b6c1ANgc6qk/ZubfYMp
	NN1Zq27tXXv3bjtYFAQGbBMkrMBda2hVv8oWMirpP5MhgRb3BiwtOUTgX8VBMMBlWFRCfDKVvMn
	vUlDX/MO6jVNYiePHaUmEtZajJdWW9fF0UHexvRaDUc/ntw9L/rkLx8GhToI6pgd7WhFAeTYcYk
	mzj0sGpYz12LPcjVO8glt4VoeHy+8a6r2tpEU9LdreuqyfnTkIy0uHVu1eBVuKt0zFIOQzhvwup
	S3PcJgCf2Uqb7nZ5tWldXL8xYXMBt/F3R4kZRiz44nX8NqHTYohwZ4eDqWPCimv2W50TISjdMMc
	1gHCEbqzSVG6mrBAitFpbJzsV5iG51ToaYzmjy54K3kxq5lif1GTjd+bTLJgzwQVyMmZbiCpDS2
	JpB/j9hksNUmPT8Jz2umjiGnKcoffJ2vZTZNc3waLd2B4azjkxlH5n6EuihKEOIC3KqPujI1tFt
	0LfjGZR+Nf/NP0zj8tT2a1AzFgqB4sJgIAXPimVN9svlE0U254/LkTKVYp3yoJmy7Fr31fonigx
	c/6miGKzrRUSUYgZVfqLO2OFOiMacTXVMq2oC0dt/cUITC2RhRoU+GnY3zT5r9GmL8QB93kdPIN
	BjytW1ZAAHYKMARgYZbZm/KMgImwaj3TNvJHgeWwSyRRch1KlU0JD9zQZrhIa5pEd4KpAllLeOS
	PdlRv0YEmFb4yEk3YdWJK28rPUjEgqcdd67D0ndkcBjhEBGQ==
X-Received: by 2002:a05:622a:a0a:b0:535:36d:dd97 with SMTP id d75a77b69052e-55e38d663c7mr51350481cf.48.1796418843371;
        Fri, 04 Dec 2026 13:14:03 -0800 (PST)
Received: from fedora (ec2-52-70-167-183.compute-1.amazonaws.com. [52.70.167.183])
        by smtp.gmail.com with ESMTPSA id d75a77b69052e-55e36649c3csm29332571cf.14.2026.12.04.13.14.02
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 04 Dec 2026 13:14:03 -0800 (PST)
From: Stephen Smalley <stephen.smalley.work@gmail.com>
To: selinux@vger.kernel.org
Cc: paul@paul-moore.com,
	omosnacek@gmail.com,
	Ziyang Guo <guoziyang25@nudt.edu.cn>,
	miklos@szeredi.hu,
	akpm@linux-foundation.org,
	18670333770@163.com
Subject: [PATCH v2 1/2] selinux: recheck backing files on remap_file_pages()
Date: Fri,  4 Dec 2026 16:11:16 -0500
Message-ID: <20261204211116.32439-2-stephen.smalley.work@gmail.com>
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
v2 fixes missing parentheses in the second patch of the series that
somehow didn't get picked up (note to self: always check for
uncommitted changes before sending!). I did not make any changes for
the low severity comment from sashiko because FD__USE is only checked
when the subject and open file SIDs differ, which is not the common
case, and the order in which the checks occur should not matter. Open
to further optimization if someone finds it matters, but I don't think
it will.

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

