Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.129.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797325553;
	b=hsQQ9j0FYGVizVTsXviC2rJIwPhc3VfAtZOmmzpkGXM+JAKa0p3F84EIdY0/pWr/CgGs
	 OYB39QY3jIF92WNkBsOpEG4ZcdHs3+GxBuJxkGmS1NZfKGF0ubZRlfUKg56C1grMqwAbI
	 WsSfimp7MZoegeAx+15RvUAqt+whFGHgbNtcawb7qTTxX0Hiu1Z+swBIfCndsCmzg5f7T
	 L+RihZyaGVtMGnIM9c5RspMDIzcrFZg8KhfcXUOZUsYXa7NRFLGiEizhsHOiy3Qyfyba4
	 +ZklbUtxUyb4OJYTy5Nl79GaYxOzDfc8uEKnnnaj4Wn+YAaN2mQWTFbC67M1q/Sflmg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797325553;
	h=DMARC-Filter:DKIM-Signature:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:Received:From:To:Cc:Subject:Date:
	 Message-ID:MIME-Version:Content-Transfer-Encoding:X-Scanned-By;
	bh=4m7zQ18vXN++cNZTuMrXtYZZKVmmtqXYWHJ2k/U6NVs=;
	b=xCYY4UwDLfCu12AJZQT6q4hGbZNklkotnzP9V+bAuPu3ag80rcedtdvXaTOC2RTGVlD+
	 cZFTHrF9c1OFYIH2Hyh9vFg0PhYIhRrXxBwyUMzpSvl9jsRnLqnfuSIjjrGjlovoVaAlr
	 5vSmiN4Yj0klMjutjhZeZfoZuh/vT3YeOfhTMiv3NK16A5nzEi7gxhisXwzF5etHU8CRN
	 N17/xcyV1VIgt/lVGQnDVmWTcAQyrkVuIlnpA0DADTQ1hEEJmumzb1P1E3B+BdgWIwRPp
	 uti33KDJwQ2PHEAnleEw8twhTc78P2koC1OZTHMbVIp4iM7fHuuUeZ/aFI7AvJ6FuGQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=SbetOTKO;
	arc=none smtp.remote-ip=170.10.129.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.129.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4659B606A322
	for <selinux@vger.kernel.org>; Tue, 15 Dec 2026 09:05:53 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4659B606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=SbetOTKO
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1797325552;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:
	 content-transfer-encoding:content-transfer-encoding;
	bh=4m7zQ18vXN++cNZTuMrXtYZZKVmmtqXYWHJ2k/U6NVs=;
	b=SbetOTKOHs56ThP2ShkEkWYFzCdpVqIGfdDNhkE5JZcu255xX3iDIkYdOUw5a/RfHl8Sv4
	Pa1xD8j8+bWczg7Y0Wwwto50PZ+0d/qI8F+CJb3+p75Wrfkwv2Vg6t3UO88Vscf0msQj1G
	dVwpJf0NO3yo8IEe6Hn9QAbD2aKZjzg=
Received: from mx-prod-mc-03.mail-002.prod.us-west-2.aws.redhat.com
 (ec2-54-186-198-63.us-west-2.compute.amazonaws.com [54.186.198.63]) by
 relay.mimecast.com with ESMTP with STARTTLS (version=TLSv1.3,
 cipher=TLS_AES_256_GCM_SHA384) id us-mta-563-KUWjA8mTPyqu8CWJ7vSTCQ-1; Tue,
 15 Dec 2026 09:05:48 +0000
X-MC-Unique: KUWjA8mTPyqu8CWJ7vSTCQ-1
X-Mimecast-MFC-AGG-ID: KUWjA8mTPyqu8CWJ7vSTCQ_1797325547
Received: from mx-prod-int-03.mail-002.prod.us-west-2.aws.redhat.com (mx-prod-int-03.mail-002.prod.us-west-2.aws.redhat.com [10.30.177.12])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by mx-prod-mc-03.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTPS id 4FB8C19560A2;
	Tue, 15 Dec 2026 09:05:47 +0000 (UTC)
Received: from jjanasek-thinkpadt14gen5.tpbc.com (headnet03.pony-001.prod.rdu2.dc.redhat.com [10.4.224.30])
	by mx-prod-int-03.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTP id 02A141956088;
	Tue, 15 Dec 2026 09:05:45 +0000 (UTC)
From: Jan Janasek <jjanasek@redhat.com>
To: selinux@vger.kernel.org
Cc: Stephen Smalley <stephen.smalley.work@gmail.com>,
	"Christopher J . PeBenito" <pebenito@ieee.org>
Subject: [RFC PATCH userspace v4 00/17] libsepol: add public API for policy introspection
Date: Tue, 15 Dec 2026 10:05:27 +0100
Message-ID: <20261215090544.173864-1-jjanasek@redhat.com>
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
X-Scanned-By: MIMEDefang 3.0 on 10.30.177.12

Hi all,

This is v4 of the RFC series adding a public, read-only libsepol API for
policy introspection (iterators and accessors for types, roles, users,
classes, booleans, conditionals, AV rules, MLS, contexts, ocontexts,
transitions, permissive types and policy capabilities).

Thank you, Stephen, for the v3 review and the AI review. v4 mostly
removes code: the LIBSEPOL_3.13 map goes from 409 to 270 symbols. The
series is still 17 patches with the same topics.

The users.c fix you asked to have split out is now posted separately as
"[PATCH userspace v2] libsepol: declare users added by
sepol_user_modify() in module scope". Sorry, v2 and v3 wrongly said it
had been sent. It conflicts with patch 05; I will rebase once it is in.

Changes since v3
----------------

From your review:
 - sepol_type_modify() is dropped, as you suggested. The series no
   longer writes to a policydb.
 - Role type sets with nested attributes ({ OUTER -TYPE3 }) now resolve
   the same on a base policy as after expand, with a paired test.

From the AI review:
 - Record setters and constructors are internal; the public records are
   read-only (getters, clone, free, keys).
 - The 105 ocontext context getters are replaced by one
   sepol_<kind>_iter_get_context() per iterator, returning a
   sepol_context_t.
 - sepol_sid_table_*() and sepol_sid_to_context_record() are dropped;
   sepol_policydb_sid_to_context_*() take the policydb explicitly.
 - Installed policydb headers are unchanged from main; static_assert()s
   keep constants.h in sync with them.
 - One check per symbol kind for a policydb without lookup indexes, so
   count, exists, query and iterate always agree.
 - context_to_string() sets *result on every error path; smaller doc
   and test fixes.

Question for Christopher
------------------------
The new portcon, netifcon, nodecon, ibpkeycon and ibendportcon
iterators duplicate the existing sepol_port_iterate() and friends. Would
those work for SETools? If so, I will drop the five new ones.

Not addressed yet
-----------------
 - From the AI review: renaming has_next, a user value accessor,
   aligning query_by_value/value_to_name on invalid values, an fscon
   iterator, map entries only in the last patch, and some smaller
   documentation and test items.
 - Known limitations: sepol_policydb_to_image() leaks on a rejected
   image (existing code); a policydb is unusable after a failed read;
   no accessor yet for whether a conditional rule is enabled.

The series is on branch public-api-submit at
https://github.com/JJanasek/selinux.

Testing
-------
All tests and make check-format pass at every patch. The final tree
runs 149 tests (non-MLS) and 145 (MLS), is clean under
ASan/UBSan/LeakSanitizer and builds without warnings. The rest of
userspace builds against it, and checkpolicy, secilc and libsemanage
tests pass as on main.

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

 libsepol/include/sepol/av_rule.h              |  158 +
 libsepol/include/sepol/booleans.h             |   39 +
 libsepol/include/sepol/cat_set.h              |   56 +
 libsepol/include/sepol/class_record.h         |  185 ++
 libsepol/include/sepol/classes.h              |   82 +
 libsepol/include/sepol/common_perm.h          |   84 +
 libsepol/include/sepol/conditional.h          |  156 +
 libsepol/include/sepol/constants.h            |  115 +
 libsepol/include/sepol/context.h              |   41 +
 libsepol/include/sepol/filename_trans.h       |   67 +
 libsepol/include/sepol/flask.h                |   41 +
 libsepol/include/sepol/mls_iter.h             |  115 +
 libsepol/include/sepol/ocontext.h             |  449 +++
 libsepol/include/sepol/permissive.h           |   47 +
 libsepol/include/sepol/polcap.h               |   67 +
 libsepol/include/sepol/policydb.h             |   96 +-
 libsepol/include/sepol/policydb/flask_types.h |   55 +-
 libsepol/include/sepol/range_trans.h          |   76 +
 libsepol/include/sepol/role_record.h          |   77 +
 libsepol/include/sepol/role_rule.h            |   81 +
 libsepol/include/sepol/roles.h                |   69 +
 libsepol/include/sepol/sepol.h                |   58 +-
 libsepol/include/sepol/type_record.h          |   85 +
 libsepol/include/sepol/types.h                |   96 +
 libsepol/include/sepol/users.h                |   97 +-
 libsepol/src/av_rule.c                        |  418 +++
 libsepol/src/av_rule_internal.h               |   62 +
 libsepol/src/boolean_record.c                 |   41 +-
 libsepol/src/booleans.c                       |  214 +-
 libsepol/src/cat_set.c                        |   79 +
 libsepol/src/cat_set_internal.h               |   10 +
 libsepol/src/class_record.c                   | 1009 +++++++
 libsepol/src/class_record_internal.h          |  142 +
 libsepol/src/classes.c                        |  639 ++++
 libsepol/src/common_perm.c                    |  182 ++
 libsepol/src/conditional_public.c             |  293 ++
 libsepol/src/context.c                        |  259 +-
 libsepol/src/context_record.c                 |   62 +-
 libsepol/src/filename_trans.c                 |  172 ++
 libsepol/src/hashtab.c                        |   49 +
 libsepol/src/initial_sids.h                   |   31 +
 libsepol/src/iter_helpers.h                   |   81 +
 libsepol/src/kernel_to_common.h               |   22 +-
 libsepol/src/libsepol.map.in                  |  274 ++
 libsepol/src/mls.c                            |   39 +-
 libsepol/src/mls.h                            |    9 +
 libsepol/src/mls_iter.c                       |  186 ++
 libsepol/src/ocontext.c                       | 1217 ++++++++
 libsepol/src/permissive_iter.c                |   85 +
 libsepol/src/polcap_iter.c                    |   87 +
 libsepol/src/policydb_public.c                |  112 +
 libsepol/src/private.h                        |   64 +
 libsepol/src/range_trans.c                    |  132 +
 libsepol/src/role_record.c                    |  318 ++
 libsepol/src/role_record_internal.h           |   31 +
 libsepol/src/role_rule.c                      |  144 +
 libsepol/src/roles.c                          |  410 +++
 libsepol/src/type_record.c                    |  354 +++
 libsepol/src/type_record_internal.h           |   33 +
 libsepol/src/types.c                          |  338 +++
 libsepol/src/user_record.c                    |  100 +-
 libsepol/src/users.c                          |  425 ++-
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
 libsepol/tests/test-iter-types.c              |  166 ++
 libsepol/tests/test-iter-types.h              |    7 +
 libsepol/tests/test-iter-users.c              |  207 ++
 libsepol/tests/test-iter-users.h              |    8 +
 libsepol/tests/test-iter.c                    |  135 +
 libsepol/tests/test-iter.h                    |   10 +
 libsepol/tests/test-records.c                 | 1905 ++++++++++++
 libsepol/tests/test-records.h                 |   10 +
 libsepol/tests/test-tier2.c                   | 2646 +++++++++++++++++
 libsepol/tests/test-tier2.h                   |   10 +
 87 files changed, 17849 insertions(+), 204 deletions(-)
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

