Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.129.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797374989;
	b=DLOmvW3As9NMDDosHA8rz6mTy8MubMu7LvJ4ziRtGnR4NEz5L0RIWvYxEEVFsfZhVITp
	 8H321RD+ywILh7mFsSn+tfsILHgL/vKmmhqDLErmvKPgzkaKQhCr0NMsUccCmpY37w5l6
	 IFZ0XR85WCLt4HA5UlxcUV1cNUwcXiatrQQ5aLxUm48Kb7yMgzJnQFBrtxm5GjZt46vIU
	 GVI+LXpQj2QSdlXW4lzSohZnBU4qGiHjiwksr4wOFGm5TaKO0tRQ5k8XD+9fZ8rWN9Vz5
	 NTcN6jlP4nnR8rXV1c5gRtaMMV8E6tVYv2k0MH7yJTnFC4JM+j92b6ezrwYne8IGQTA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797374989;
	h=DMARC-Filter:DKIM-Signature:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:Received:From:To:Cc:Subject:Date:
	 Message-ID:MIME-Version:Content-Transfer-Encoding:X-Scanned-By;
	bh=kZivS+9fZqMeYsejxljq96gPJRXaX5DAepezuDGpACw=;
	b=mmqpiLoB0KQHTl75jEKYqOTZXO1YzlNzNfl4EzvWXv25DVDqgxclX8K00VJodVVsknUV
	 w7P/aVuukDTMLga6u8LqSiVDQNo/VLtHD/jbWXt+MeBvWAANVY9ETY6+w48bJce+h06Up
	 Zx8WkyeMPY51+PDgep8uTnejwiETBKHwLsaKhBjtsXS2qYKEfnfdpt1OQKcSYr3HMK994
	 G00mTsniq9OYniK1dAy8Sjp2yW1jyr0CkQ1WbDScOO5ENz/o9nrSLaSuuc29+pAtdPiJm
	 pmDRfVu/kja3/c4Rz55T+AQFH4ZTixzhMzLRn/UH4+pPN9wM30/rTGnch9l26ht2i1Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=NPqvFTFi;
	arc=none smtp.remote-ip=170.10.129.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.129.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C71D5606A31F
	for <selinux@vger.kernel.org>; Tue, 15 Dec 2026 22:49:48 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C71D5606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=NPqvFTFi
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1797374988;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:
	 content-transfer-encoding:content-transfer-encoding;
	bh=kZivS+9fZqMeYsejxljq96gPJRXaX5DAepezuDGpACw=;
	b=NPqvFTFiU43aGuqLVJJRAvrmo3+9rymfpgUmgyJWbm1e/ELMpckR33ck1mrYXwDAQstiBB
	OXGS+FovgauS9J0ZTMARSaBtvfqLmKGEUZcGxBKXORMgMipdC0huyujrBAiJ3L2kv3pbm3
	U41qKoMkmRHQW2YLpt3guKYZWXAWyAo=
Received: from mx-prod-mc-01.mail-002.prod.us-west-2.aws.redhat.com
 (ec2-54-186-198-63.us-west-2.compute.amazonaws.com [54.186.198.63]) by
 relay.mimecast.com with ESMTP with STARTTLS (version=TLSv1.3,
 cipher=TLS_AES_256_GCM_SHA384) id us-mta-611-4xY1a13NP7yfisTSzVp_bA-1; Tue,
 15 Dec 2026 22:49:43 +0000
X-MC-Unique: 4xY1a13NP7yfisTSzVp_bA-1
X-Mimecast-MFC-AGG-ID: 4xY1a13NP7yfisTSzVp_bA_1797374982
Received: from mx-prod-int-05.mail-002.prod.us-west-2.aws.redhat.com (mx-prod-int-05.mail-002.prod.us-west-2.aws.redhat.com [10.30.177.17])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by mx-prod-mc-01.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTPS id CB0581956089;
	Tue, 15 Dec 2026 22:49:42 +0000 (UTC)
Received: from jjanasek-thinkpadt14gen5.redhat.corp (headnet03.pony-001.prod.rdu2.dc.redhat.com [10.4.224.30])
	by mx-prod-int-05.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTP id B55261956086;
	Tue, 15 Dec 2026 22:49:41 +0000 (UTC)
From: Jan Janasek <jjanasek@redhat.com>
To: selinux@vger.kernel.org
Cc: Stephen Smalley <stephen.smalley.work@gmail.com>,
	"Christopher J . PeBenito" <pebenito@ieee.org>
Subject: [PATCH userspace v3 0/5] libsepol: MLS category and sepol_user_modify() fixes
Date: Tue, 15 Dec 2026 23:49:35 +0100
Message-ID: <20261215224940.306300-1-jjanasek@redhat.com>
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
X-Scanned-By: MIMEDefang 3.0 on 10.30.177.17

Hi all,

v2 of the sepol_user_modify() fix is now this series, with the fixes
that review of v2 and of the introspection RFC v4 asked to go first:

v2: https://lore.kernel.org/selinux/20261215090541.173854-1-jjanasek@redhat.com/

1-2: MLS category sets that skip a whole 64-category ebitmap node were
     merged into one range, both in semantic form and in context
     strings (s0:c62,c63,c128 printed as s0:c62.c128). Patch 1 uses
     Stephen's suggested loop.
3:   sepol_user_modify() now validates before changing a user, and
     rebuilds the role cache of a modified user. Moved out of RFC
     patch 05, as asked.
4:   The fix itself, v3. Changes since v2:
     - kernel policies (libsemanage) are left as they were: no scope
       entry, so the policy validates again;
     - adding a user is all-or-nothing: a failure leaves no trace;
     - a required-only user is documented as staying undeclared;
     - the category gap is fixed by patch 1.
5:   user_to_record() no longer crashes on a user without an MLS level
     (required-only in a base, or any user in a module); it is
     returned without MLS fields. Also from RFC patch 05.

Every new test fails on the code before its patch. Each patch builds
and passes the libsepol tests and make check-format; the series is
clean under ASan/UBSan, and checkpolicy, secilc, libselinux and
libsemanage tests pass as on main.

The introspection RFC will be rebased onto this series.

Thanks,
Jan

jan janasek (5):
  libsepol: do not merge separate category ranges in
    mls_level_to_semantic()
  libsepol: do not merge separate category ranges in context strings
  libsepol: validate a user before changing it in sepol_user_modify()
  libsepol: declare users added by sepol_user_modify() in module scope
  libsepol: return users without an MLS level instead of crashing

 libsepol/include/sepol/users.h                |  11 +-
 libsepol/src/mls.c                            | 145 +++---
 libsepol/src/mls.h                            |   9 +
 libsepol/src/policydb.c                       |  43 +-
 libsepol/src/policydb_internal.h              |   5 +
 libsepol/src/users.c                          | 248 +++++++--
 libsepol/tests/libsepol-tests.c               |   2 +
 .../policies/test-expander/user-required.conf |  34 ++
 .../tests/policies/test-mls-cats/cats.conf    |  29 ++
 libsepol/tests/test-expander-users.c          | 472 ++++++++++++++++++
 libsepol/tests/test-expander-users.h          |   7 +
 libsepol/tests/test-expander.c                |  35 ++
 libsepol/tests/test-mls-cats.c                | 348 +++++++++++++
 libsepol/tests/test-mls-cats.h                |  10 +
 14 files changed, 1280 insertions(+), 118 deletions(-)
 create mode 100644 libsepol/tests/policies/test-expander/user-required.conf
 create mode 100644 libsepol/tests/policies/test-mls-cats/cats.conf
 create mode 100644 libsepol/tests/test-mls-cats.c
 create mode 100644 libsepol/tests/test-mls-cats.h

-- 
2.56.1

