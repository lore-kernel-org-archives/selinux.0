Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.129.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797461716;
	b=LZRoP89MnzIQH8ZYDSj0eJaAr54PsjszIPGL04U3uQfIZsZ2YXm2Orjg2Dd+V9eD6Pk5
	 8joAcnHJ2usEk08JxglmTSyAYXiRFJeFFYP4aMkRMa5gTOpIvB3xuvStwiyRwX9OYs2er
	 kM/ehFdg9HPZ4LPHBHRoz4eH3WXVUpgR+SpOq0wUzp7WgWl3yZVkECaFJ/uMkchDpWG1A
	 xzn1/U3YzJTxBeHnGdkhwBOEYQhuU1NhkR+uVkLREnjXXbUsQA0n6RbJv0BCwpeN6+HIe
	 O4wXUfumeStsORQP21VH63TFd+zViBVUClMTSSu06zvMP+4CG7HjASy0kmyfusRLJSw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797461716;
	h=DMARC-Filter:DKIM-Signature:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:Received:From:To:Cc:Subject:Date:
	 Message-ID:MIME-Version:Content-Transfer-Encoding:X-Scanned-By;
	bh=OG57T+81PLYPStYGcdLf1yRyii/P2cBGajvO8XWOXxQ=;
	b=0Iluz9wI7DTwQ4Uxb2vqcHuKoLOVzbsna0teDI6AyCvIDR+54AlElrRBYnGb+bmgk+of
	 XX0mHxGhW+eM8JaYg6zunlU9HDcZvRnDEBcj1EXfUmpArVnISAjIlFQxU+5iAYvuRtvO2
	 S7jINCKNQM93MDCw60yx/lvhxe0oGLCJDOaSNQ432G5FnNuq6fEs8xggwcyTUOXkUSsxP
	 5f0+75CBE0px313Kv3MYNehgbYGfyXXjWF5MvaMTbCLJzijzcNHb+ZRZBsk3Sc69G958w
	 FK5bXuJTg5fAQeufmiF/Inm8seGKSEjr3VaZVGByrX//7KOmH+uLPY1ed5826+/BHIQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=CWxFHdDn;
	arc=none smtp.remote-ip=170.10.129.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.129.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CE5A9606A31D
	for <selinux@vger.kernel.org>; Wed, 16 Dec 2026 22:55:15 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CE5A9606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=CWxFHdDn
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1797461714;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:
	 content-transfer-encoding:content-transfer-encoding;
	bh=OG57T+81PLYPStYGcdLf1yRyii/P2cBGajvO8XWOXxQ=;
	b=CWxFHdDna0j3cB5WAunozp7r2i0JmcxNx19tLVbBJ132qiBHHucRz3C3dSPkFsyHL/Vohf
	rWVy63FHSnM2/7IDlVsSLnADl3AHbnwvAo8rpJtH5UUbpXs7dS4eFvsBtwFhpks78L44NN
	zwMkG5FiZToz9O3lBiIZGaqgBMZ9Ck4=
Received: from mx-prod-mc-03.mail-002.prod.us-west-2.aws.redhat.com
 (ec2-54-186-198-63.us-west-2.compute.amazonaws.com [54.186.198.63]) by
 relay.mimecast.com with ESMTP with STARTTLS (version=TLSv1.3,
 cipher=TLS_AES_256_GCM_SHA384) id us-mta-647-cEk5alXYOmuDOfagJjnNjg-1; Wed,
 16 Dec 2026 22:55:10 +0000
X-MC-Unique: cEk5alXYOmuDOfagJjnNjg-1
X-Mimecast-MFC-AGG-ID: cEk5alXYOmuDOfagJjnNjg_1797461709
Received: from mx-prod-int-08.mail-002.prod.us-west-2.aws.redhat.com (mx-prod-int-08.mail-002.prod.us-west-2.aws.redhat.com [10.30.177.111])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by mx-prod-mc-03.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTPS id A14B619560AF;
	Wed, 16 Dec 2026 22:55:09 +0000 (UTC)
Received: from jjanasek-thinkpadt14gen5.redhat.corp (headnet03.pony-001.prod.rdu2.dc.redhat.com [10.4.224.30])
	by mx-prod-int-08.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTP id 8F2221800447;
	Wed, 16 Dec 2026 22:55:08 +0000 (UTC)
From: Jan Janasek <jjanasek@redhat.com>
To: selinux@vger.kernel.org
Cc: Stephen Smalley <stephen.smalley.work@gmail.com>,
	"Christopher J . PeBenito" <pebenito@ieee.org>
Subject: [PATCH userspace 0/5] libsepol: fail instead of crashing on missing names
Date: Wed, 16 Dec 2026 23:55:02 +0100
Message-ID: <20261216225507.837605-1-jjanasek@redhat.com>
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
X-Scanned-By: MIMEDefang 3.4.1 on 10.30.177.111

Hi all,

Fixes to existing libsepol functions that came up in review of the
introspection RFC, sent separately as asked for changes to existing
code. They apply on top of "[PATCH userspace v4 0/3] libsepol:
sepol_user_modify() fixes", and RFC v6 applies on top of them.

1: context_to_string() and context_to_record() check the name indexes
   and the user, role, type, sensitivity and category names before
   formatting a context. A policy read from a file always has those
   names, but on a policydb changed or partly built in memory
   sepol_port_iterate() and the other record functions for labeling
   statements crashed.
2: user_to_record() and bool_to_record() check theirs too.
   sepol_bool_iterate() crashed on a boolean value that no boolean
   uses, which a policy file can have.
3: sepol_user_iterate() and sepol_bool_iterate() skip such unused
   values instead of failing, and sepol_user_count() and
   sepol_bool_count() count only the users and booleans there are.
4: sepol_av_to_string() checks the class value.
5: sepol_compute_av() and its variants,
   sepol_validate_transition_reason_buffer() and
   sepol_string_to_av_perm() crashed on a class value that no class
   uses, and sepol_kernel_policydb_to_conf() wrote "class (null)".

Each patch has a test that fails without it (for 1, 2, 4 and 5 it
crashes). Every patch builds and passes the libsepol tests and make
check-format, and the series is clean under ASan/UBSan.

Thanks,
Jan

Jan Janasek (5):
  libsepol: fail instead of crashing on a missing name in a context
  libsepol: fail instead of crashing on a missing user, role or boolean
    name
  libsepol: skip unused values when iterating users and booleans
  libsepol: check the class in sepol_av_to_string()
  libsepol: check for a class value that no class uses

 libsepol/src/booleans.c                       |  37 +-
 libsepol/src/context.c                        |  45 +++
 libsepol/src/kernel_to_conf.c                 |   3 +
 libsepol/src/mls.c                            |  14 +-
 libsepol/src/mls.h                            |   9 +
 libsepol/src/private.h                        |  37 ++
 libsepol/src/services.c                       |  12 +
 libsepol/src/users.c                          |  45 ++-
 libsepol/src/util.c                           |  18 +-
 libsepol/tests/libsepol-tests.c               |   2 +
 libsepol/tests/policies/test-names/names.conf |  42 +++
 libsepol/tests/test-names.c                   | 354 ++++++++++++++++++
 libsepol/tests/test-names.h                   |  10 +
 13 files changed, 605 insertions(+), 23 deletions(-)
 create mode 100644 libsepol/tests/policies/test-names/names.conf
 create mode 100644 libsepol/tests/test-names.c
 create mode 100644 libsepol/tests/test-names.h

-- 
2.56.1

