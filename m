Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.133.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796115842;
	b=t3mk2hCb2jplbR+4mWBG/+fe/Ch7KGwX3ylV2YfWGXfQfxeoLzBoZPGskbMRDS9y37pu
	 hw9MNwDrMNIVEVFhwIWw3Le1nGSrM9j24dXJV39jwBifnXiUgvWqx6IXT0GQWP+ms1n43
	 4xDRXA0TDU4T3DqJ+9Kn4zcorOL5AB6kshOTE0x8nhtenHoiUlBFu225O6ERlE36laY+0
	 nnRkg4iWeNy5TWeAfFuHnXMqZPC7KLJ3fwJaMjisKPlCdoYYqq/5mzYrqqqlAR5h9D2l6
	 WA8iXsWaIDc80LlgpzRDfo4ldLbZEJJZQXhivWplWqfegyc7JbySyAKQ7WSjf4H0MgA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796115842;
	h=DMARC-Filter:DKIM-Signature:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:Received:From:To:Cc:Subject:Date:
	 Message-ID:MIME-Version:Content-Transfer-Encoding:X-Scanned-By;
	bh=3GDuL+lB1RuRLNnsrlJnD0iIfJ3b3swHSNnDs3+xkQA=;
	b=uhiRc5MFjDizZkqrD+tdX4la8UlPr95VP4aqCXhSPOgZp2v/lfEatQzte+NXaf12fn0I
	 NtEUeATgWN7rbIsXfPi3Obr3bf5eKqQ7fiND3SB7VHRPuHc4g+xEnCrI0tZStdIb2vt0F
	 q4k0ywAVN38QbVF33s7ZSdAE9VqCH4wOE+DrCYeGjz2NNYk1X/uAMXQM6naGCEBuUAsKV
	 EHHdWlChGcDfmejMuhCI/kuqX7DT3BcNqm9aC6vtML/Jp88u9WNnIpmqAXOAlHmMyaWtU
	 flD9qpbW3AbBe6FpQ2BuYoCV2Fi1gZGRrdhq+qlCpaZWUyvyamTw4pJsH8exmON2Mlg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=iTgxmEIB;
	arc=none smtp.remote-ip=170.10.133.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.133.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A36FB606A333
	for <selinux@vger.kernel.org>; Tue,  1 Dec 2026 09:04:01 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A36FB606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=iTgxmEIB
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1796115841;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:
	 content-transfer-encoding:content-transfer-encoding;
	bh=3GDuL+lB1RuRLNnsrlJnD0iIfJ3b3swHSNnDs3+xkQA=;
	b=iTgxmEIB5kAdP566MD4La0j/Zk/mublVvRBRScjIe4T1lqs4UUGAdtkGlvUk3Rq1RqtrvA
	pCCbWyi0KsfSTVnEPVVUFkOR+FaZJylaF6jGvcjMPD16i6Z7242DlRR28SbdtdM/NB9Xv4
	uwQCo13tLahG9l79HNTwnIzvcde86ns=
Received: from mx-prod-mc-03.mail-002.prod.us-west-2.aws.redhat.com
 (ec2-54-186-198-63.us-west-2.compute.amazonaws.com [54.186.198.63]) by
 relay.mimecast.com with ESMTP with STARTTLS (version=TLSv1.3,
 cipher=TLS_AES_256_GCM_SHA384) id us-mta-650-GY6MVupPPyelQTqpmXB4Dw-1; Tue,
 1 Dec 2026 09:03:58 +0000
X-MC-Unique: GY6MVupPPyelQTqpmXB4Dw-1
X-Mimecast-MFC-AGG-ID: GY6MVupPPyelQTqpmXB4Dw_1796115837
Received: from mx-prod-int-03.mail-002.prod.us-west-2.aws.redhat.com (mx-prod-int-03.mail-002.prod.us-west-2.aws.redhat.com [10.30.177.12])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by mx-prod-mc-03.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTPS id E4E551956060;
	Tue,  1 Dec 2026 09:03:56 +0000 (UTC)
Received: from jjanasek-thinkpadt14gen5.redhat.corp (headnet04.pony-001.prod.iad2.dc.redhat.com [10.2.32.116])
	by mx-prod-int-03.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTP id C0C181955F70;
	Tue,  1 Dec 2026 09:03:55 +0000 (UTC)
From: Jan Janasek <jjanasek@redhat.com>
To: selinux@vger.kernel.org
Cc: Stephen Smalley <stephen.smalley.work@gmail.com>,
	"Christopher J . PeBenito" <pebenito@ieee.org>
Subject: [RFC PATCH userspace v2 00/17] libsepol: add public API for policy introspection
Date: Tue,  1 Dec 2026 10:03:37 +0100
Message-ID: <20261201090354.86511-1-jjanasek@redhat.com>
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

This is v2 of the RFC series that adds a public, stable libsepol API for
introspection of a loaded/compiled policydb (iterators and accessors
for types, roles, users, classes/permissions, booleans, conditionals,
AV rules, MLS/category sets, contexts, ocontexts, filename/range/role
transitions, permissive types and policy capabilities, plus a small
"record" layer and limited source-format mutators such as
sepol_type_modify()).

Thank you to Stephen Smalley and Christopher PeBenito for the v1 review.
Changes since v1 are folded into the introducing commits (17 patches,
same topics as v1) so the series stays bisectable. The independent
module-scope user-registration bug fix that was previously folded into
patch 05 is sent separately as a non-RFC patch and is not part of this
series.

Note: that standalone bug fix touches libsepol users.h/users.c. Applying
both series onto the same tree will conflict there; please take the
standalone fix first, and I will rebase this RFC afterward (or apply this
series first and take a refreshed standalone on top).

Changes since v1
----------------
Addressed Stephen's general comments and Chris's SETools notes:

 - NULL handle: drop the new !handle rejects so ERR() falls back to
   sepol_compat_handle, matching the existing public API.
 - constants.h: keep only SEPOL_* in the public header; restore the
   unprefixed aliases in sepol/policydb/{avtab,policydb,services}.h
   behind per-macro ifndef guards (not a single whole-block guard).
 - Exhaustion: unify via an explicit has_next out-parameter on the
   value-producing iterators (including avtab/cond_expr/cond_rule/
   isid/cat/sens/common/common_perm). has_next is set to 1 when that
   call produced a valid item (including the last one) and to 0 when
   exhausted; it does not mean "more items remain after this one."
   Record iterators keep the documented *item == NULL exhaustion
   convention. String/pointer ocontext iterators document NULL-sentinel
   exhaustion on *_next().
 - Record ownership/cost and KERN-only iterator limits documented on
   the relevant headers (including role_rule/filename_trans/range_trans).
   A cheap name/value/flavor iterator variant is deferred to a
   follow-up series.
 - Dropped public sepol_policydb_rebuild_attr_map and
   sepol_policydb_set_permissive_flags. Public reader iterators already
   consume the maps populated by load/expand; no separate query-init
   helper.
 - sepol_*_iter_get_count() added on all public iterators (O(1)
   snapshot taken at *_create(); not refreshed if the policydb
   mutates; documented on every get_count declaration), as Chris
   requested for SETools. Iterator reset() is deferred.
 - Patch-specific: common_perm value out-param (1-based); constraint-
   expr docs (positive names only; setters for clone/round-trip);
   UINT32_C(1) -> 1U in the xperm helpers; sepol_sid_table_set_opaque
   renamed to sepol_sid_table_activate; sepol_get_sidtab declared in
   private.h; ocontext docs prefer raw-value *_con_iter for
   introspection vs legacy sepol_port_iterate()/friends for record
   workflows.
 - sepol_type_modify(): when adding a new type, also set the bit in
   decl->declared.scope[SYM_TYPES]. After upstream's multiple-decls
   work, is_id_enabled() for SYM_TYPES requires that bit in addition
   to a SCOPE_DECL scope entry; without it, link/expand would silently
   drop the type. Covered by a link+expand survival CUnit test.

Motivation / design questions
-----------------------------
Unchanged from v1: SETools and similar tools currently reach into
libsepol internal headers; this series gives them an ABI-stable surface.
I still welcome feedback on whether libsepol is the right home, whether
the record/iterator split and naming look right, and whether the
libsepol.map.in versioning approach is acceptable for a surface this
size.

Testing
-------
 - Full CUnit suite re-run after the v2 review fixes (downgrade suite
   needs prebuilt policy.hi binaries that are not in-tree).
 - git send-email --dry-run used to validate the v2 patch set before
   posting.

AI assistance disclosure
------------------------
Portions of this series were drafted with assistance from Cursor
(https://cursor.com) under my direction and review. All code is
submitted under my Signed-off-by.

Thanks,
Jan

Jan Janasek (17):
  libsepol: add hashtab iterator and string list utilities
  libsepol: add MLS, category set, and common permission iterators
  libsepol: add public type record structure and iterator
  libsepol: add test infrastructure and type iterator tests
  libsepol: add public user iterator and accessors
  libsepol: add public role record structure and iterator
  libsepol: add public class record structure
  libsepol: add public class iterator and tests
  libsepol: add policy properties API and public constants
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

 libsepol/include/sepol/av_rule.h              |  137 ++
 libsepol/include/sepol/booleans.h             |   36 +
 libsepol/include/sepol/cat_set.h              |   49 +
 libsepol/include/sepol/class_record.h         |  265 +++
 libsepol/include/sepol/classes.h              |   77 +
 libsepol/include/sepol/common_perm.h          |   75 +
 libsepol/include/sepol/conditional.h          |  131 ++
 libsepol/include/sepol/constants.h            |  119 +
 libsepol/include/sepol/context.h              |   42 +
 libsepol/include/sepol/filename_trans.h       |   55 +
 libsepol/include/sepol/flask.h                |   34 +
 libsepol/include/sepol/mls_iter.h             |   99 +
 libsepol/include/sepol/ocontext.h             |  582 +++++
 libsepol/include/sepol/permissive.h           |   39 +
 libsepol/include/sepol/polcap.h               |   46 +
 libsepol/include/sepol/policydb.h             |   12 +
 libsepol/include/sepol/policydb/avtab.h       |  110 +-
 libsepol/include/sepol/policydb/ebitmap.h     |   18 +
 libsepol/include/sepol/policydb/flask_types.h |   55 +-
 libsepol/include/sepol/policydb/hashtab.h     |   15 +
 libsepol/include/sepol/policydb/policydb.h    |  225 +-
 libsepol/include/sepol/policydb/services.h    |   33 +-
 libsepol/include/sepol/policydb/util.h        |   22 +-
 libsepol/include/sepol/range_trans.h          |   73 +
 libsepol/include/sepol/role_record.h          |   79 +
 libsepol/include/sepol/role_rule.h            |   72 +
 libsepol/include/sepol/roles.h                |   66 +
 libsepol/include/sepol/sepol.h                |   59 +-
 libsepol/include/sepol/sid_table.h            |   43 +
 libsepol/include/sepol/type_record.h          |   95 +
 libsepol/include/sepol/types.h                |  102 +
 libsepol/include/sepol/users.h                |   72 +-
 libsepol/src/av_rule.c                        |  397 ++++
 libsepol/src/av_rule_internal.h               |   62 +
 libsepol/src/boolean_record.c                 |   41 +-
 libsepol/src/booleans.c                       |  188 +-
 libsepol/src/cat_set.c                        |   79 +
 libsepol/src/cat_set_internal.h               |   10 +
 libsepol/src/class_record.c                   |  954 ++++++++
 libsepol/src/classes.c                        |  590 +++++
 libsepol/src/common_perm.c                    |  167 ++
 libsepol/src/conditional_public.c             |  293 +++
 libsepol/src/context.c                        |  279 ++-
 libsepol/src/context_record.c                 |   62 +-
 libsepol/src/filename_trans.c                 |  164 ++
 libsepol/src/hashtab.c                        |   48 +
 libsepol/src/initial_sids.h                   |   29 +
 libsepol/src/kernel_to_common.h               |   22 +-
 libsepol/src/libsepol.map.in                  |  413 ++++
 libsepol/src/mls_iter.c                       |  171 ++
 libsepol/src/ocontext.c                       | 1207 ++++++++++
 libsepol/src/permissive_iter.c                |   83 +
 libsepol/src/polcap_iter.c                    |   84 +
 libsepol/src/policydb_public.c                |   23 +
 libsepol/src/private.h                        |   27 +
 libsepol/src/range_trans.c                    |  131 ++
 libsepol/src/role_record.c                    |  316 +++
 libsepol/src/role_rule.c                      |  144 ++
 libsepol/src/roles.c                          |  268 +++
 libsepol/src/services.c                       |   33 +
 libsepol/src/sidtab.c                         |   77 +
 libsepol/src/type_record.c                    |  351 +++
 libsepol/src/types.c                          |  583 +++++
 libsepol/src/user_record.c                    |  100 +-
 libsepol/src/users.c                          |  374 ++-
 libsepol/src/util.c                           |  113 +-
 libsepol/tests/helpers.c                      |    5 +
 libsepol/tests/helpers.h                      |    5 +
 libsepol/tests/libsepol-tests.c               |   10 +
 libsepol/tests/policies/test-iter/iter.conf   |  136 ++
 libsepol/tests/test-av-rule.c                 |  748 ++++++
 libsepol/tests/test-av-rule.h                 |   10 +
 libsepol/tests/test-context-api.c             |  289 +++
 libsepol/tests/test-context-api.h             |   10 +
 libsepol/tests/test-iter-classes.c            |  226 ++
 libsepol/tests/test-iter-classes.h            |    7 +
 libsepol/tests/test-iter-roles.c              |  171 ++
 libsepol/tests/test-iter-roles.h              |    7 +
 libsepol/tests/test-iter-types.c              |  143 ++
 libsepol/tests/test-iter-types.h              |    7 +
 libsepol/tests/test-iter-users.c              |  121 +
 libsepol/tests/test-iter-users.h              |    7 +
 libsepol/tests/test-iter.c                    |  117 +
 libsepol/tests/test-iter.h                    |   10 +
 libsepol/tests/test-records.c                 | 1704 ++++++++++++++
 libsepol/tests/test-records.h                 |   10 +
 libsepol/tests/test-tier2.c                   | 2054 +++++++++++++++++
 libsepol/tests/test-tier2.h                   |   10 +
 88 files changed, 16327 insertions(+), 300 deletions(-)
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
 create mode 100644 libsepol/include/sepol/sid_table.h
 create mode 100644 libsepol/include/sepol/type_record.h
 create mode 100644 libsepol/include/sepol/types.h
 create mode 100644 libsepol/src/av_rule.c
 create mode 100644 libsepol/src/av_rule_internal.h
 create mode 100644 libsepol/src/cat_set.c
 create mode 100644 libsepol/src/cat_set_internal.h
 create mode 100644 libsepol/src/class_record.c
 create mode 100644 libsepol/src/classes.c
 create mode 100644 libsepol/src/common_perm.c
 create mode 100644 libsepol/src/conditional_public.c
 create mode 100644 libsepol/src/filename_trans.c
 create mode 100644 libsepol/src/initial_sids.h
 create mode 100644 libsepol/src/mls_iter.c
 create mode 100644 libsepol/src/ocontext.c
 create mode 100644 libsepol/src/permissive_iter.c
 create mode 100644 libsepol/src/polcap_iter.c
 create mode 100644 libsepol/src/range_trans.c
 create mode 100644 libsepol/src/role_record.c
 create mode 100644 libsepol/src/role_rule.c
 create mode 100644 libsepol/src/roles.c
 create mode 100644 libsepol/src/type_record.c
 create mode 100644 libsepol/src/types.c
 create mode 100644 libsepol/tests/policies/test-iter/iter.conf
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

