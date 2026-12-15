Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.129.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797374998;
	b=ac39Ew5VrV7xTNRsQEAREB1GgppG0Agsj4rr3yrmbMLrlXFzoeJX/ewTseQfiAjcuhRz
	 XNuWCn2lMsr9QCcsbIXnZJ5Oq4JmpjeUYfadApnReFufgiNHhdvjffHZrSMb8crGez/J6
	 iXh5z65FzwInLiMIExhyr3Q0J41zzE5bAQ3DNKGo5+ufI0RBhattxCz4AioU/KNT1Fm8t
	 xHuq3krGwTOQD7qSvEFvtITGR0UE4/jYV/7jM+FxnmvQL+yTtX7ucd+pm5Etys8lubWfg
	 Bg5XXu6FMLPBjZTLC7cMgSgQpJ0kXE4XOd6WrzQdwooXIA1O225iFBQkqdf+bUJwOdg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797374998;
	h=DMARC-Filter:DKIM-Signature:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:Received:From:To:Cc:Subject:Date:
	 Message-ID:MIME-Version:Content-Transfer-Encoding:X-Scanned-By;
	bh=BqlTyQTLpfBIR0f2dT8ZUeQvHHIYj2/nYthcf2aLrjk=;
	b=hrhuygPdjkX3CAVEXaDeVtROdLX4q/Nkx3WpCpBMUQC9RatnSwH07tPhzaLqOXk6G2+3
	 gThMsahi3SqBJqndb9y3X1iVxUxD6ug1jQ2EOwj61/JWcWmLOii3nH0xCtSneurdaRvpy
	 jpQvTRdLWGwzLxz9KM0H/b1KYtOH95j8YmYM1lB6OA+fVUZIjJl/qUIQEVLyB2YHoDDnB
	 IDFxJWyTwB1dQ7hbnRPgpjsaJuCLsZa9HbaYSd3nvkpHRwxfhGKg+gfk3wKjUka3zuBm+
	 5/FCZS2cIzgyYr3n/jOitUEHn64ZR8LC12j/p5MdhR+Yts1kpkHGER8X1sxH/p0OXLw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=Or8xiWCf;
	arc=none smtp.remote-ip=170.10.129.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.129.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7F696606A324
	for <selinux@vger.kernel.org>; Tue, 15 Dec 2026 22:49:57 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7F696606A324
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=Or8xiWCf
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1797374996;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:
	 content-transfer-encoding:content-transfer-encoding;
	bh=BqlTyQTLpfBIR0f2dT8ZUeQvHHIYj2/nYthcf2aLrjk=;
	b=Or8xiWCf361ALmdqmCq/hfoq/aQI0nlvneAocCJ2t9msH7Gnt9mTKz4P2DglIQrKSWJwYa
	er+bu3IGcVrl8pgJtxDCLihgwGI/n39A8SPqZ/tvEIWbq5HxIty2xll+8U8Xjs5Gm9X63u
	XxY6+awXgA+16b8L+gJSpj907YJmOVU=
Received: from mx-prod-mc-01.mail-002.prod.us-west-2.aws.redhat.com
 (ec2-54-186-198-63.us-west-2.compute.amazonaws.com [54.186.198.63]) by
 relay.mimecast.com with ESMTP with STARTTLS (version=TLSv1.3,
 cipher=TLS_AES_256_GCM_SHA384) id us-mta-519-3swPgGMKOg6jW51ULWMLfg-1; Tue,
 15 Dec 2026 22:49:52 +0000
X-MC-Unique: 3swPgGMKOg6jW51ULWMLfg-1
X-Mimecast-MFC-AGG-ID: 3swPgGMKOg6jW51ULWMLfg_1797374991
Received: from mx-prod-int-05.mail-002.prod.us-west-2.aws.redhat.com (mx-prod-int-05.mail-002.prod.us-west-2.aws.redhat.com [10.30.177.17])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by mx-prod-mc-01.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTPS id 5C68419560A3;
	Tue, 15 Dec 2026 22:49:51 +0000 (UTC)
Received: from jjanasek-thinkpadt14gen5.redhat.corp (headnet03.pony-001.prod.rdu2.dc.redhat.com [10.4.224.30])
	by mx-prod-int-05.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTP id 4A2321956086;
	Tue, 15 Dec 2026 22:49:50 +0000 (UTC)
From: Jan Janasek <jjanasek@redhat.com>
To: selinux@vger.kernel.org
Cc: Stephen Smalley <stephen.smalley.work@gmail.com>,
	"Christopher J . PeBenito" <pebenito@ieee.org>
Subject: [RFC PATCH userspace v5 00/17] libsepol: add public API for policy introspection
Date: Tue, 15 Dec 2026 23:49:31 +0100
Message-ID: <20261215224949.306324-1-jjanasek@redhat.com>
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

This is v5 of the RFC series adding a public, read-only libsepol API for
policy introspection.

It applies on top of the series "[PATCH userspace v3 0/5] libsepol: MLS
category and sepol_user_modify() fixes", which has to go first: it holds
the fixes to existing code that review of v4 asked to have split out.

Thank you, Stephen, for the v4 review.

Changes since v4
----------------
 - The category range bug (s0:c62,c63,c128 printed as s0:c62.c128),
   which also affected get_context and user records, is fixed in the
   separate series.
 - Patch 05: the sepol_user_modify() fixes and the user_to_record()
   crash fix moved to the separate series. The required-only user in a
   base policy is now returned without MLS fields, with a test.
 - The series now changes existing functions only where the new API
   needs it. NULL-argument hardening of existing functions (user,
   context and boolean records, sepol_policydb_mls_enabled() and
   compat_net()) is dropped. The remaining behaviour changes to
   existing functions are stated in patches 05 and 11:
   sepol_{user,bool}_{count,exists,query}() report nothing on a
   policydb whose index is not built; nothing changes on a policy that
   was read or expanded.
 - constants.h keeps only the values the API takes or returns
   (23 of them).
   SEPOL_SYM_*, SEPOL_OCON_*, SEPOL_AVRULE_*, SEPOL_RULE_*,
   SEPOL_MAX_AVTAB_* and SEPOL_AVTAB_ENABLED(_OLD) are gone.
 - SEPOL_COND_* are static_assert()ed equal to COND_*.
 - sepol/policydb.h documents that base and module policies also report
   symbols that are only required.
 - ocontext.h documentation fixes: nodecon is not an exception, fsuse
   rejects Xen too, nodecon6 addr/mask point into the policydb.
 - <sepol/polcap.h> no longer includes <sepol/policydb/polcaps.h>, so
   <sepol/sepol.h> does not expose the internal POLICYDB_CAP_* names.

Questions for Christopher
-------------------------
 - The new portcon, netifcon, nodecon, ibpkeycon and ibendportcon
   iterators duplicate the existing sepol_port_iterate() and friends.
   Would those work for SETools? If so, I will drop the five new ones.
 - Does SETools need any of the constants dropped above?

Not addressed yet
-----------------
 - From the v3 AI review: renaming has_next, a user value accessor,
   aligning query_by_value/value_to_name on invalid values, an fscon
   iterator, map entries only in the last patch, and some smaller
   documentation and test items.
 - sepol_type_get_subtypes() reports different relations on kernel and
   source-format policies (a type's attributes vs an attribute's
   unflattened members); types.h documents it, but it is not unified.
 - Known limitations: sepol_policydb_to_image() leaks on a rejected
   image (existing code); a policydb is unusable after a failed read;
   no accessor yet for whether a conditional rule is enabled.

The series is on branch public-api-submit at
https://github.com/JJanasek/selinux.

Testing
-------
All tests and make check-format pass at every patch, including the
separate series. The final tree runs 157 tests (non-MLS) and 153
(MLS), is clean under ASan/UBSan/LeakSanitizer and builds without
warnings. The rest of userspace builds against it, and checkpolicy,
secilc, libselinux and libsemanage tests pass as on main.

AI assistance disclosure
------------------------
Portions of this series were drafted with assistance from Cursor
(https://cursor.com) under my direction and review. All code is
submitted under my Signed-off-by.

Thanks,
Jan

Jan Janasek (17):
  libsepol: add internal hashtab iterator and string list helpers
  libsepol: add MLS, category set, and common permission iterators
  libsepol: add public type record structure and iterator
  libsepol: add test infrastructure and type iterator tests
  libsepol: add public user iterator and accessors
  libsepol: add public role record structure and iterator
  libsepol: add public class record structure
  libsepol: add public class iterator and tests
  libsepol: add public policy constants and policydb property getters
  libsepol: add context resolution from policy values and SIDs
  libsepol: add AV rule, conditional, and boolean iterators
  libsepol: add AV rule and conditional iterator tests
  libsepol: add ocontext iterators for initial SIDs and named contexts
  libsepol: add filename transition, permissive, polcap, range
    transition, and role rule iterators
  libsepol: add record API tests for type, role, class, and user
  libsepol: add tier-2 integration tests
  libsepol: add symbol map entries and umbrella header for new public
    API

 libsepol/include/sepol/av_rule.h              |  157 +
 libsepol/include/sepol/booleans.h             |   39 +
 libsepol/include/sepol/cat_set.h              |   56 +
 libsepol/include/sepol/class_record.h         |  185 ++
 libsepol/include/sepol/classes.h              |   82 +
 libsepol/include/sepol/common_perm.h          |   84 +
 libsepol/include/sepol/conditional.h          |  156 +
 libsepol/include/sepol/constants.h            |   55 +
 libsepol/include/sepol/context.h              |   41 +
 libsepol/include/sepol/filename_trans.h       |   67 +
 libsepol/include/sepol/flask.h                |   41 +
 libsepol/include/sepol/mls_iter.h             |  115 +
 libsepol/include/sepol/ocontext.h             |  448 +++
 libsepol/include/sepol/permissive.h           |   47 +
 libsepol/include/sepol/polcap.h               |   67 +
 libsepol/include/sepol/policydb.h             |   95 +
 libsepol/include/sepol/policydb/flask_types.h |   55 +-
 libsepol/include/sepol/range_trans.h          |   76 +
 libsepol/include/sepol/role_record.h          |   77 +
 libsepol/include/sepol/role_rule.h            |   81 +
 libsepol/include/sepol/roles.h                |   69 +
 libsepol/include/sepol/sepol.h                |   58 +-
 libsepol/include/sepol/type_record.h          |   85 +
 libsepol/include/sepol/types.h                |  100 +
 libsepol/include/sepol/users.h                |   86 +-
 libsepol/src/av_rule.c                        |  418 +++
 libsepol/src/av_rule_internal.h               |   62 +
 libsepol/src/booleans.c                       |  153 +-
 libsepol/src/cat_set.c                        |   79 +
 libsepol/src/cat_set_internal.h               |   10 +
 libsepol/src/class_record.c                   | 1009 ++++++
 libsepol/src/class_record_internal.h          |  142 +
 libsepol/src/classes.c                        |  639 ++++
 libsepol/src/common_perm.c                    |  182 ++
 libsepol/src/conditional_public.c             |  309 ++
 libsepol/src/context.c                        |  225 ++
 libsepol/src/filename_trans.c                 |  172 ++
 libsepol/src/hashtab.c                        |   46 +
 libsepol/src/initial_sids.h                   |   31 +
 libsepol/src/iter_helpers.h                   |   81 +
 libsepol/src/kernel_to_common.h               |   22 +-
 libsepol/src/libsepol.map.in                  |  274 ++
 libsepol/src/mls_iter.c                       |  186 ++
 libsepol/src/ocontext.c                       | 1217 ++++++++
 libsepol/src/permissive_iter.c                |   85 +
 libsepol/src/polcap_iter.c                    |   87 +
 libsepol/src/policydb_public.c                |   52 +
 libsepol/src/private.h                        |   64 +
 libsepol/src/range_trans.c                    |  132 +
 libsepol/src/role_record.c                    |  318 ++
 libsepol/src/role_record_internal.h           |   31 +
 libsepol/src/role_rule.c                      |  144 +
 libsepol/src/roles.c                          |  410 +++
 libsepol/src/type_record.c                    |  354 +++
 libsepol/src/type_record_internal.h           |   33 +
 libsepol/src/types.c                          |  338 +++
 libsepol/src/users.c                          |  249 +-
 libsepol/src/util.c                           |  118 +-
 libsepol/tests/helpers.c                      |    6 +
 libsepol/tests/helpers.h                      |    5 +
 libsepol/tests/libsepol-tests.c               |   10 +
 libsepol/tests/policies/test-iter/iter.conf   |  139 +
 .../tests/policies/test-iter/nested-attr.conf |   44 +
 .../policies/test-iter/nested-cycle.conf      |   44 +
 libsepol/tests/test-av-rule.c                 |  912 ++++++
 libsepol/tests/test-av-rule.h                 |   10 +
 libsepol/tests/test-context-api.c             |  329 ++
 libsepol/tests/test-context-api.h             |   10 +
 libsepol/tests/test-iter-classes.c            |  373 +++
 libsepol/tests/test-iter-classes.h            |    7 +
 libsepol/tests/test-iter-roles.c              |  318 ++
 libsepol/tests/test-iter-roles.h              |    9 +
 libsepol/tests/test-iter-types.c              |  166 +
 libsepol/tests/test-iter-types.h              |    7 +
 libsepol/tests/test-iter-users.c              |  213 ++
 libsepol/tests/test-iter-users.h              |    8 +
 libsepol/tests/test-iter.c                    |  135 +
 libsepol/tests/test-iter.h                    |   10 +
 libsepol/tests/test-records.c                 | 1691 +++++++++++
 libsepol/tests/test-records.h                 |   10 +
 libsepol/tests/test-tier2.c                   | 2700 +++++++++++++++++
 libsepol/tests/test-tier2.h                   |   10 +
 82 files changed, 17153 insertions(+), 107 deletions(-)
 create mode 100644 libsepol/include/sepol/av_rule.h
 create mode 100644 libsepol/include/sepol/cat_set.h
 create mode 100644 libsepol/include/sepol/class_record.h
 create mode 100644 libsepol/include/sepol/classes.h
 create mode 100644 libsepol/include/sepol/common_perm.h
 create mode 100644 libsepol/include/sepol/conditional.h
 create mode 100644 libsepol/include/sepol/constants.h
 create mode 100644 libsepol/include/sepol/filename_trans.h
 create mode 100644 libsepol/include/sepol/flask.h
 create mode 100644 libsepol/include/sepol/mls_iter.h
 create mode 100644 libsepol/include/sepol/ocontext.h
 create mode 100644 libsepol/include/sepol/permissive.h
 create mode 100644 libsepol/include/sepol/polcap.h
 create mode 100644 libsepol/include/sepol/range_trans.h
 create mode 100644 libsepol/include/sepol/role_record.h
 create mode 100644 libsepol/include/sepol/role_rule.h
 create mode 100644 libsepol/include/sepol/roles.h
 create mode 100644 libsepol/include/sepol/type_record.h
 create mode 100644 libsepol/include/sepol/types.h
 create mode 100644 libsepol/src/av_rule.c
 create mode 100644 libsepol/src/av_rule_internal.h
 create mode 100644 libsepol/src/cat_set.c
 create mode 100644 libsepol/src/cat_set_internal.h
 create mode 100644 libsepol/src/class_record.c
 create mode 100644 libsepol/src/class_record_internal.h
 create mode 100644 libsepol/src/classes.c
 create mode 100644 libsepol/src/common_perm.c
 create mode 100644 libsepol/src/conditional_public.c
 create mode 100644 libsepol/src/filename_trans.c
 create mode 100644 libsepol/src/initial_sids.h
 create mode 100644 libsepol/src/iter_helpers.h
 create mode 100644 libsepol/src/mls_iter.c
 create mode 100644 libsepol/src/ocontext.c
 create mode 100644 libsepol/src/permissive_iter.c
 create mode 100644 libsepol/src/polcap_iter.c
 create mode 100644 libsepol/src/range_trans.c
 create mode 100644 libsepol/src/role_record.c
 create mode 100644 libsepol/src/role_record_internal.h
 create mode 100644 libsepol/src/role_rule.c
 create mode 100644 libsepol/src/roles.c
 create mode 100644 libsepol/src/type_record.c
 create mode 100644 libsepol/src/type_record_internal.h
 create mode 100644 libsepol/src/types.c
 create mode 100644 libsepol/tests/policies/test-iter/iter.conf
 create mode 100644 libsepol/tests/policies/test-iter/nested-attr.conf
 create mode 100644 libsepol/tests/policies/test-iter/nested-cycle.conf
 create mode 100644 libsepol/tests/test-av-rule.c
 create mode 100644 libsepol/tests/test-av-rule.h
 create mode 100644 libsepol/tests/test-context-api.c
 create mode 100644 libsepol/tests/test-context-api.h
 create mode 100644 libsepol/tests/test-iter-classes.c
 create mode 100644 libsepol/tests/test-iter-classes.h
 create mode 100644 libsepol/tests/test-iter-roles.c
 create mode 100644 libsepol/tests/test-iter-roles.h
 create mode 100644 libsepol/tests/test-iter-types.c
 create mode 100644 libsepol/tests/test-iter-types.h
 create mode 100644 libsepol/tests/test-iter-users.c
 create mode 100644 libsepol/tests/test-iter-users.h
 create mode 100644 libsepol/tests/test-iter.c
 create mode 100644 libsepol/tests/test-iter.h
 create mode 100644 libsepol/tests/test-records.c
 create mode 100644 libsepol/tests/test-records.h
 create mode 100644 libsepol/tests/test-tier2.c
 create mode 100644 libsepol/tests/test-tier2.h

-- 
2.56.1

