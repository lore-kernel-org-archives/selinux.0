Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=80.241.56.151
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797750999;
	b=F4FFx2t5GqicEH5xg3aE1sXqb7nrzj2Jl8yDrpns9hyPFTstzvr3EYu2R83ISEWVD8om
	 HQlmRKH433WjPMUUFfYdIH74gLOfjUmzoQRVEPyxfEGJ7i47XBPa3Ju/BN0g8Jr8C8s9G
	 osH7ViFxGHksKGBrmLmhiGKrNf0HAj5oHzd1bSAiEEBNUZF9Rxc7Q8uLEdb0VgekAERsZ
	 v6ixl4UErTIWVFmlPdmT/EWT3Rat2ieq7w2o9+g/wo9Vh3jR2f/69vyLdAUz61eoZvuC9
	 HOfYFKyclZ91Frrmk/gx34wYuRKzkS7e7jNYJ9b25P3Uq51Zrdnlx+Bev6bCF4w4bmQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797750999;
	h=DMARC-Filter:Received:DKIM-Signature:Date:From:To:Subject:Message-ID:
	 MIME-Version:Content-Type:Content-Disposition:X-Rspamd-Queue-Id;
	bh=0hrKZFDtwdVgdm5aI4h1EgVSb6fsX+W4uzuNhDWcrVw=;
	b=3kKLYhLqZ+zf9CGJHBzc9blpMTrWXgvqEe+yFHZy9YU2d8Et6yt0A2QQ+9x2ALPzou+0
	 QYRlxKTW8fDasjVZS+BUgvMJUpebfJOOx3V+SRbfbtskQBMBKde3QYFeyybrNYcG6qcRi
	 kmrBv+68PEFdgdTpsRLx3KYgSA9oKk5yBqcmnnbd6TVXjeBW4OTIzXg6o+TUbxcxNb2xA
	 TyaIzuGexpZ2bDPmm+GlHENA+JKw4dCgY1SVYuSTI3TcQoFnLG7HUznTuvq2MWYqug7LO
	 I7JBPb5awUcz6nSeEkuFv7UOu9ZrJCeXzUFs/0PEzNvO2PJL4X/XEC22NxDsM4eAAFQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=zpc.st;
	spf=pass smtp.mailfrom=zpc.st;
	dkim=pass header.d=zpc.st header.i=@zpc.st header.a=rsa-sha256 header.s=MBO0001 header.b="AV/Acpt7";
	arc=none smtp.remote-ip=80.241.56.151
Received: from mout-p-101.mailbox.org (mout-p-101.mailbox.org [80.241.56.151])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 45DC6606A31A
	for <selinux@vger.kernel.org>; Sun, 20 Dec 2026 07:16:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 45DC6606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=zpc.st
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=zpc.st
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=zpc.st header.i=@zpc.st header.a=rsa-sha256 header.s=MBO0001 header.b=AV/Acpt7
Received: from smtp1.mailbox.org (smtp1.mailbox.org [IPv6:2001:67c:2050:b231:465::1])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519MLKEM768 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by mout-p-101.mailbox.org (Postfix) with ESMTPS id 4jsXkV5fLkz8vcd
	for <selinux@vger.kernel.org>; Sun, 20 Dec 2026 08:16:34 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=zpc.st; s=MBO0001;
	t=1797750994;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:mime-version:mime-version:content-type:content-type;
	bh=0hrKZFDtwdVgdm5aI4h1EgVSb6fsX+W4uzuNhDWcrVw=;
	b=AV/Acpt7IAZhrYGfe3YwCwPAXdqktzWmeqc33d6wFhCnde1mCat3CFIhO4kc8PnsSTdnDl
	ycFHZuv3Ebw0UrSCgNmzGr1T1CCx39rWSiABmBMrNXEOtUbKDswYG7QJJzEItB5U5tXH9j
	r6CxFPoMMoUHHKt2gwx4HosfotjdeyHsdgMS09Wb/rBlNri3KDGt4fI210G5NLh0k0OHlh
	YlyeMy87w75yUbvS9+1Tx7ZSPFT6obMp1xRROMkuTkCoApBKus/Mo0VUQOQcELnWoSiebo
	Q6zofhnk+Yi1ln120Adh2QFyv3L8AlnHyJRBSsBWRPwGS3mIX3i4WteB9jKLyg==
Authentication-Results: outgoing_mbo_mout;
	dkim=none;
	spf=pass (outgoing_mbo_mout: domain of dev@zpc.st designates 2001:67c:2050:b231:465::1 as permitted sender) smtp.mailfrom=dev@zpc.st
Date: Sun, 20 Dec 2026 16:16:28 +0900
From: Yanase Yuki <dev@zpc.st>
To: selinux@vger.kernel.org
Subject: [PATCH userspace] libsemanage: add unistd.h to modules.c
Message-ID: <ayeAzKLfdmkanHsS@localhost>
X-Mailing-List: selinux@vger.kernel.org
List-Id: <selinux.vger.kernel.org>
List-Post: <mailto:selinux@vger.kernel.org>
List-Help: <mailto:selinux+help@vger.kernel.org>
List-Subscribe: <mailto:selinux+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:selinux+unsubscribe@vger.kernel.org>
List-Owner: <mailto:selinux+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
X-Rspamd-Queue-Id: 4jsXkV5fLkz8vcd

libsemanage 3.12.1 with musl causes the following compile error:
modules.c: In function 'semanage_module_find_path':
modules.c:582:21: error: implicit declaration of function 'access' [-Wimplicit-function-declaration]
  582 |                 if (access(path, F_OK) != 0)

Adding unistd.h fixes this error.

Signed-off-by: Yanase Yuki <dev@zpc.st>
---
 libsemanage/src/modules.c | 1 +
 1 file changed, 1 insertion(+)

diff --git a/libsemanage/src/modules.c b/libsemanage/src/modules.c
index cecddcfc..a8b70eb0 100644
--- a/libsemanage/src/modules.c
+++ b/libsemanage/src/modules.c
@@ -38,6 +38,7 @@
 #include <sys/mman.h>
 #include <errno.h>
 #include <ctype.h>
+#include <unistd.h>
 
 #include "handle.h"
 #include "sha256.h"
-- 
2.56.1

