Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.133.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797446522;
	b=jVClkg5lQuGWaxzNTrOlOjuNWzdHQzcrCrnXazwf3ylzBqsZUYRyfydVhnKKKBB4f7xx
	 SZbOcSR9oOmpu0TEa40Yh/ZOHteZ9cT+jFB4LBtJDX/imNbBO81uTWO3fz2ENSffNSnvk
	 XHE/xgWyr2hr8P0t3/xqZIiPo0zU0VRdURpgJGeAbgJSh+To7ox83PivJCuj0IcPQKO4I
	 vaB4FVw/3qJMC9LywXW3ItVkDyV6zJAUakKqKQgrGgajAwCc/iwS9cQqeieQYxgTbtvQZ
	 IZB6YFRtJz6i7qA6dEFKgj7mcWnn7GILjpiq+8HqO71wjQ+ohJsAQuPG2EYspDZbR5Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797446522;
	h=DMARC-Filter:DKIM-Signature:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:Received:From:To:Cc:Subject:Date:
	 Message-ID:MIME-Version:Content-Transfer-Encoding:X-Scanned-By;
	bh=RZtg7c4aE/9YOPpnhIt3Du5Okb/SyVA07l2h9lSaJ/4=;
	b=QKkaIPNEUqQ+e9Ccr6t22pj7Dz/GjXwX91l7APTufI2+N+mul/Qgy29ay6K688BBx4dz
	 qkr5rPUewV4BLiDOLM3vdvaftFf8Cyi5IZXXJzQ5o7zE6Oh6mzXoYdNTKVT0gT24aILCd
	 8ScXWa+2WqXZE0401GnabdincciGayMaorrN/SuIkjW9oFfsZ/uDCvDnWP+5Aoa9O6Xav
	 7jAqQRVA2PZ9BO05o3ltwpzdYR5SMRdX/vhPaYh4kDChZUeNtPKgVZijRP/g+calTO8ek
	 tUWh/l4NBtAugfxaFxWrLkiEbj5s2QrSXXkw2+Jkn5fO08Dn9hI+86TuF3ypMqEDYDA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=eUTeQOL0;
	arc=none smtp.remote-ip=170.10.133.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.133.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A765D606A32C
	for <selinux@vger.kernel.org>; Wed, 16 Dec 2026 18:42:01 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A765D606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=eUTeQOL0
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1797446520;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:
	 content-transfer-encoding:content-transfer-encoding;
	bh=RZtg7c4aE/9YOPpnhIt3Du5Okb/SyVA07l2h9lSaJ/4=;
	b=eUTeQOL0hNbPTR63r3qIhMHaW9p+ZYrd2qem7BDNUH8DiwHw5eJ9ILSDWM3l4vcuNLF/LP
	8r5nI3Bs6IXgtRtpZVMF8y8MPyqn5Q+lUwMykFV6NzrxyFQNTy2mJKWrwTYicS8nPM2mD8
	4yHIOHmO8HvnLVipenaWe3PE12uQg6A=
Received: from mx-prod-mc-06.mail-002.prod.us-west-2.aws.redhat.com
 (ec2-35-165-154-97.us-west-2.compute.amazonaws.com [35.165.154.97]) by
 relay.mimecast.com with ESMTP with STARTTLS (version=TLSv1.3,
 cipher=TLS_AES_256_GCM_SHA384) id us-mta-478-kLAZGESDOFefmuyACfFLtQ-1; Wed,
 16 Dec 2026 18:41:57 +0000
X-MC-Unique: kLAZGESDOFefmuyACfFLtQ-1
X-Mimecast-MFC-AGG-ID: kLAZGESDOFefmuyACfFLtQ_1797446516
Received: from mx-prod-int-01.mail-002.prod.us-west-2.aws.redhat.com (mx-prod-int-01.mail-002.prod.us-west-2.aws.redhat.com [10.30.177.4])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by mx-prod-mc-06.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTPS id 5318A1800365;
	Wed, 16 Dec 2026 18:41:56 +0000 (UTC)
Received: from jjanasek-thinkpadt14gen5.redhat.corp (headnet03.pony-001.prod.rdu2.dc.redhat.com [10.4.224.30])
	by mx-prod-int-01.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTP id 3EC513000F09;
	Wed, 16 Dec 2026 18:41:55 +0000 (UTC)
From: Jan Janasek <jjanasek@redhat.com>
To: selinux@vger.kernel.org
Cc: Stephen Smalley <stephen.smalley.work@gmail.com>,
	"Christopher J . PeBenito" <pebenito@ieee.org>
Subject: [PATCH userspace v4 0/3] libsepol: sepol_user_modify() fixes
Date: Wed, 16 Dec 2026 19:41:50 +0100
Message-ID: <20261216184153.403089-1-jjanasek@redhat.com>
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
X-Scanned-By: MIMEDefang 3.4.1 on 10.30.177.4

Hi all,

Patches 3-5 of v3, rebased on main now that 1-2 are merged:

v3: https://lore.kernel.org/selinux/20261215224940.306300-1-jjanasek@redhat.com/

Changes since v3:

1: sepol_user_modify() on a base or module policy refuses a default
   level outside the user's range, and a category that its sensitivity
   does not allow; expand_module() would reject the whole policy for
   either. Kernel policies still accept both. A modified user keeps
   its bounds (an older bug); on a kernel policy it cannot then get a
   role that its bounding user lacks, which the kernel would refuse
   to load.
2: An MLS module policy is refused: a module numbers only the
   categories it requires, so c63 and c128 looked adjacent and linked
   as c63.c128. New test with a module that requires only those two.
   The optional-block limitation is noted in the description.
3: The description and comments say the level is not available rather
   than absent; users.h notes that the MLS fields can be missing on a
   base or module policy, and that such a record needs them set before
   going back to sepol_user_modify(). mls_context_in_policy() is
   static. A user added to a module can no longer lose its level on
   write and read, since patch 2 refuses MLS modules.

Every new test fails on the code before its patch. Each patch builds
and passes the libsepol tests and make check-format; the series is
clean under ASan/UBSan, and the userspace tests give the same results
as on main.

Thanks,
Jan

jan janasek (3):
  libsepol: validate a user before changing it in sepol_user_modify()
  libsepol: declare users added by sepol_user_modify() in module scope
  libsepol: return users without an MLS level instead of crashing

 libsepol/include/sepol/users.h                |  25 +-
 libsepol/src/mls.c                            |  43 +-
 libsepol/src/users.c                          | 339 ++++++++-
 .../test-expander/user-module-cats.conf       |  15 +
 .../policies/test-expander/user-required.conf |  34 +
 .../policies/test-expander/user-sens.conf     |  31 +
 libsepol/tests/test-expander-users.c          | 663 ++++++++++++++++++
 libsepol/tests/test-expander-users.h          |  11 +
 libsepol/tests/test-expander.c                |  55 ++
 libsepol/tests/test-mls-cats.c                |  50 ++
 10 files changed, 1226 insertions(+), 40 deletions(-)
 create mode 100644 libsepol/tests/policies/test-expander/user-module-cats.conf
 create mode 100644 libsepol/tests/policies/test-expander/user-required.conf
 create mode 100644 libsepol/tests/policies/test-expander/user-sens.conf

-- 
2.56.1

