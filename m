Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.222.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797534676;
	b=nTkhhkgFpZ4D8sQu/3HmSe85G2ga/viuktjVpXvQdOZog8KqYegEyQHDYwT5ZETQmV5L
	 nUSQPTsg+1A10bxt+5U1AOCB4TZx40V42B40qYCgf7W8LR+/dwGop9sFLjmQmcxw+Q4CE
	 uJhZDPPrXwsZQPyFHRBQzLWCyz8CHzel4LnkMr2kq78Zlghe/tG7B0k5ldbl1n+9wYSeS
	 JgZ6qdSNBa9hPptjd4m5KO4I5IOxjVkUtWl4ulYGXn9reGXRAT1S1GMkkVBLl6Vv/+8ya
	 h/DZjgkqAs9Scv0qZzMgtg5F0X5JOzlBa2xlis7Aobjh6cZAaBU0y/AWnliaJhcuMpg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797534676;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=eMK0GZ0Wi67ItxTG7OLQXD7AmO6/wfm4IGNmXq38kwo=;
	b=w1uGrWXrqbQnG6wxzpeBzO0AfjyuAXqam5me0EDiP74LUsQr56jwQiBRIJ/MWKyFASvq
	 iDkQMrqTUikPRJncx70qEzq1WNHQBpCsztytRo69z5EJrej/Eu2xo/6z9VEfqvjDdljRX
	 fUsiYyIGQBXiaRwWoP/V0+q02NnaR4zWXdtbmuu8AIF4jpVxQJFqhbwTMOl3SG6+ZibH6
	 x1AQ1Z+zrsJBJefr3tkQouHUvbjESQezhSaQG5C/molohZ8cBDO6F76+mwMMg18NyJmTy
	 nySW4W2qdVU65S9G+nWUs/vi3h54Nc+MG9FwDfNZE83Iw5ufcGjEOuf5sFx30600FMQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=uwVQzeGl;
	arc=none smtp.remote-ip=209.85.222.44
Received: from mail-ua1-f44.google.com (mail-ua1-f44.google.com [209.85.222.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 09B1F606A32F
	for <selinux@vger.kernel.org>; Thu, 17 Dec 2026 19:11:15 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 09B1F606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=uwVQzeGl
Received: by mail-ua1-f44.google.com with SMTP id a1e0cc1a2514c-97ca72f2cd9so586403241.2
        for <selinux@vger.kernel.org>; Thu, 17 Dec 2026 11:11:15 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797534675; x=1798139475; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=eMK0GZ0Wi67ItxTG7OLQXD7AmO6/wfm4IGNmXq38kwo=;
        b=uwVQzeGl4HEjstZDaS9OINxXVlz21HCpyXrh6FqOubk+S6WlIc5B179EOok46G7NDu
         axiFGe9W/P5fBWVU89zv20RAQ7//M6TGsDo8VpijQdprDHpMO5xDY9pfThSJn60NsvNg
         OkEqx/fq0IXnjv6nEbainLCnx1Ewr3QBcsX2hZehHUtLQOqCF5lautMMp/DzVX9b2zFw
         SoF6a8/6zlWlV6Cwlk5tvmo+GVNza8rKEXYpzM2+NscXrXVp7JlMOXq0+K2OJuC3rFv+
         UsHS1XMmLpeYm5WfMgsYG+1bOkh8/xmuL804v/39jA9i075sFpwRlwnUXGIoLqpkanl0
         3UFw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797534675; x=1798139475;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=eMK0GZ0Wi67ItxTG7OLQXD7AmO6/wfm4IGNmXq38kwo=;
        b=WdGmT4/6OV2YIQW5Ln7ypYaowM8h8Na9Db/qEpoHUtx9tXT5tLAxDQ+GYmDxHtDYbO
         /uo/qo0PRo1Lj8g2N5IcMXrok59J18KKi4Lv0Mb6Q5fPCJ+W7tzXOwtQDxBMVCh6Ggte
         H3KSET3vVhda+5SIzZztPs2dTtlCNWN79qMEsKYN12TtBhARHX1SjdlbasJCkEpdjG5A
         d2oDq/hd60t1AnDei2BM3BVY/w6AoFzpMA3yGOETAiP976vTHwiQN3Hz+N9YRcQC+S9j
         wxGlamxzW7LLG2SdCud7T0dX3UPZtF79/1zuBaR1Hlt7y841W5Drx+z+ki28vb/UUPqx
         VEwg==
X-Forwarded-Encrypted: i=1; AL+hErGFtXqAM3PDobwBR0A0B4MRTIo1WDW3aW2xAyhn2hD/8WnQUt4mawCZpyVNDnN6vyo+D+u3oOQ0@vger.kernel.org
X-Gm-Message-State: AB4q+uHz/OUof1EGS2m9F+SqKpD8L8tk9etiWXYfe8fpxamlKlaevu9X
	vUKDgSjZ3Co9/hVocwfZBKTx+CgUrNaUaNCUQOxrvZwhRt2BAlzEmyRU
X-Gm-Gg: AZFdTZdD1/lbGcwQ18/fDbMI/V6wnl1rtzEJzFgDtT9mzpDGlIZZQo0dyVWM0v7CWe0
	JPvv9UQdfU8UpHU1McwKvGDLTcoH3JKH38K+pv+fr0UELoDP0fx1j6BPVaN9kLUsoqmCW6Kkdfz
	GtDP8kIxfPA0qJFuvczrJIFd37WHyi1aZJE0VfJVUszSIunEAbH/OqfQKT+0vk4vwBlHemz43qF
	zx2KZQbBJlz8qGmNB9nbpvoY28/lE1LJ+rHW1+b+FkludXnI3vqatrveh/NNY4RPiCAoMJ+0uxl
	E7oYpe19bEInHGm6Vv0rAGvjHYYLFR8ak7LtLx9CF+nUXj+xCXqDpbHo7CisgGD8fiM1PyPVYP8
	G1E2LrdZ/bzHYhleL7jGxIe4aMdlBmOvizXvA4nMVDwQko472T1ePlHLqIJqKHEXx+p6xGxjRkG
	D3DFbot7bv7Q2MvB9n6ZPjuojDo//Au6LaULCwEiAJEmqFbQBxBrlgx5QaAmvD1bBAvT6oE3p/d
	P77awDXbdgFTl8HIyWkDUOAL7vqRzYT7Fa6q6J+sG1g8Czew1iFNjcSQZXm2qp3MxKnXtb6VWYd
	mY4bL86X1yrZJKo+1ZnMqHZaZgXUmLmTqMNw/e4xxY17bw++lQnxyp8RBcLKma/Xi5rpQZ3c/qC
	vzrH8O4clk1Fyr80ZloDhSZtaXg==
X-Received: by 2002:a05:6102:a46:b0:7db:2e75:9dbf with SMTP id ada2fe7eead31-7dd6c35f331mr1694262137.17.1797534674989;
        Thu, 17 Dec 2026 11:11:14 -0800 (PST)
Received: from localhost ([138.197.109.108])
        by smtp.gmail.com with ESMTPSA id 6a1803df08f44-924357fa7fcsm51023326d6.16.2026.12.17.11.11.14
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 11:11:14 -0800 (PST)
From: Nikolai Dokutovich <ndokutovich@gmail.com>
To: Paul Moore <paul@paul-moore.com>,
	Stephen Smalley <stephen.smalley.work@gmail.com>
Cc: =?UTF-8?q?Ondrej=20Mosn=C3=A1=C4=8Dek?= <omosnacek@gmail.com>,
	selinux@vger.kernel.org,
	stable@vger.kernel.org
Subject: [PATCH] selinuxfs: Fix 32-bit truncation of mmap policy offset
Date: Thu, 17 Dec 2026 22:11:12 +0300
Message-ID: <20261217191112.52-1-ndokutovich@gmail.com>
X-Mailer: git-send-email 2.43.0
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

sel_mmap_policy_fault() computes the policy file offset as:

    offset = vmf->pgoff << PAGE_SHIFT;

On 32-bit kernels this shift is evaluated in 32-bit unsigned long before
the comparison with roundup(plm->len, PAGE_SIZE).  A mapping at a file
offset at or above 4 GiB therefore wraps to a low offset, passes the
bounds check and maps an unrelated (low) page of the policy image instead
of returning SIGBUS.

Use a u64 offset and cast vmf->pgoff before shifting.

Fixes: 845ca30fe969 ("selinux: implement mmap on /selinux/policy")
Cc: stable@vger.kernel.org
Signed-off-by: Nikolai Dokutovich <ndokutovich@gmail.com>
---
 security/selinux/selinuxfs.c | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/security/selinux/selinuxfs.c b/security/selinux/selinuxfs.c
index 96a33b7d2b7b..b9f5d4ff022b 100644
--- a/security/selinux/selinuxfs.c
+++ b/security/selinux/selinuxfs.c
@@ -396,13 +396,13 @@ static ssize_t sel_read_policy(struct file *filp, char __user *buf,
 static vm_fault_t sel_mmap_policy_fault(struct vm_fault *vmf)
 {
 	struct policy_load_memory *plm = vmf->vma->vm_file->private_data;
-	unsigned long offset;
+	u64 offset;
 	struct page *page;
 
 	if (vmf->flags & (FAULT_FLAG_MKWRITE | FAULT_FLAG_WRITE))
 		return VM_FAULT_SIGBUS;
 
-	offset = vmf->pgoff << PAGE_SHIFT;
+	offset = (u64)vmf->pgoff << PAGE_SHIFT;
 	if (offset >= roundup(plm->len, PAGE_SIZE))
 		return VM_FAULT_SIGBUS;
 
-- 
2.43.0

