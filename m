Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.133.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797461725;
	b=luoBKE3eXlCYBY7ChkfjEH18Qv2pwwqpAOfWzdxa/H0VwQPL0h72x4/uaKmNFBvX+VBn
	 NuYsjNyBqUhwzprCE1gk0qCQTVKmJ7d3d4VMsUqkQIBNWjjzrH9Ii/jC14iZqN4fxMK6d
	 wb3TXCryDmV5UA8RY8X7aT7dtRY5aenx1mOqwXgTp0jBZq4RDWshzw/0SMqAYpY9Wz/tm
	 8/FJL2/4h9h6ds3OHdRkMwNaPUXCtNJRm291zDIiSd33skxekixvA+pS8v/MZbmduwVwT
	 Yn30FvAK7SOe1grTDU5AXaiBZDxKNIZUciLX6+VsRYCHHgmcKHocTLUJ+27j3dTnJFQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797461725;
	h=DMARC-Filter:DKIM-Signature:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:Received:From:To:Cc:Subject:Date:
	 Message-ID:MIME-Version:Content-Transfer-Encoding:X-Scanned-By;
	bh=rELQVlakT9PF3Ue4TQLztgPvIx35q3YJl7eb/lQeYww=;
	b=RGhYkg15UJM12dM8YERyq4g9wx8zoNxl3kIeQ/Dmr0mZbQMApbpws40lw2xmYSvHGES3
	 2guO1JtVBDFdLLbZomPoeWDadpmVwD+a5Wj/eozg8GmquPwAqBoBZ6FWDpTnNwJf4jprJ
	 1FZDZ4oHhlYi7tJZahwo9FCpzA3PG3ojW2IuKKLhmfBRVgkshdclUIcw0tgegrIaUrs61
	 EoWGRAruyW52RwcBja8XrZ0kYzJG/Ua8PiBxgV040PK9S6A+jBYXv8M0ljkTBKdu+83Ip
	 Ab5cSHEt2YM8GlDRrLgIH2kcFWjzKwqpfVTr4PZFiRLd9NGpoizJm+DK7VVcxGhw2tA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=AEfjLTtx;
	arc=none smtp.remote-ip=170.10.133.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.133.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 31161606A31D
	for <selinux@vger.kernel.org>; Wed, 16 Dec 2026 22:55:24 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 31161606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=AEfjLTtx
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1797461724;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:
	 content-transfer-encoding:content-transfer-encoding;
	bh=rELQVlakT9PF3Ue4TQLztgPvIx35q3YJl7eb/lQeYww=;
	b=AEfjLTtx/W3XE2NsuazfZUWVyvi/pgUx8S2mj1OpdMlunsOud4e1yH93Ka5vE3spZFqewn
	5LnvIYp4VZmbIgvWZsRsL3tcMU4fILuAjUQIO6fvSLVN9tiJ5kv04OTrE5LzL8MW8amia9
	ppmN+mX5m+ZTesjvpFOVdQsyMqksSzs=
Received: from mx-prod-mc-06.mail-002.prod.us-west-2.aws.redhat.com
 (ec2-35-165-154-97.us-west-2.compute.amazonaws.com [35.165.154.97]) by
 relay.mimecast.com with ESMTP with STARTTLS (version=TLSv1.3,
 cipher=TLS_AES_256_GCM_SHA384) id us-mta-332-vJ4zaYTSPpyHEkSq6U1gvA-1; Wed,
 16 Dec 2026 22:55:19 +0000
X-MC-Unique: vJ4zaYTSPpyHEkSq6U1gvA-1
X-Mimecast-MFC-AGG-ID: vJ4zaYTSPpyHEkSq6U1gvA_1797461718
Received: from mx-prod-int-05.mail-002.prod.us-west-2.aws.redhat.com (mx-prod-int-05.mail-002.prod.us-west-2.aws.redhat.com [10.30.177.17])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by mx-prod-mc-06.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTPS id 7E314180048E;
	Wed, 16 Dec 2026 22:55:18 +0000 (UTC)
Received: from jjanasek-thinkpadt14gen5.redhat.corp (headnet03.pony-001.prod.rdu2.dc.redhat.com [10.4.224.30])
	by mx-prod-int-05.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTP id 6D5951956086;
	Wed, 16 Dec 2026 22:55:17 +0000 (UTC)
From: Jan Janasek <jjanasek@redhat.com>
To: selinux@vger.kernel.org
Cc: Stephen Smalley <stephen.smalley.work@gmail.com>,
	"Christopher J . PeBenito" <pebenito@ieee.org>
Subject: [RFC PATCH userspace v6 00/17] libsepol: add public API for policy introspection
Date: Wed, 16 Dec 2026 23:54:58 +0100
Message-ID: <20261216225515.837661-1-jjanasek@redhat.com>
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

This is v6 of the RFC series adding a public, read-only libsepol API for
policy introspection.

It applies on top of "[PATCH userspace v4 0/3] libsepol:
sepol_user_modify() fixes" and "[PATCH userspace 0/5] libsepol: fail
instead of crashing on missing names". The second holds the fixes to
existing functions that were still in the RFC, split out as you asked in
the v4 review.

v5: https://lore.kernel.org/selinux/20261215224949.306324-1-jjanasek@redhat.com/

Thank you, Stephen, for the reviews of v5 and of v4 patches 01 and 03.

Changes since v5
----------------
 - 01: sepol_*_value_to_name() fail for a value that no symbol uses
   (test in patch 15); checkpolicy leaves one per role attribute in
   kernel policies.
 - 03: an alias reports its primary type's flags and bounds as well as
   its own, so base and kernel policies agree.
 - 05: users.h says when the _sens() getters return 0.
 - 06: the description no longer claims that base and expanded policies
   always agree.
 - 09: policydb.h documents what optional blocks add that the records
   miss, in your wording with one correction: the block's statements
   are missing for its own symbols too. The two neverallow constants
   are dropped.
 - 10: a new test clears each kind of name an initial SID's context
   uses.

Applying your comments across the series:
 - A missing name for an alias's primary type or for bounds makes a
   lookup fail. SEPOL_TYPE_FLAGS_EXPAND_ATTR_* are dropped; no policy
   file stores them.
 - The headers use no internal names (constants.h excepted), no longer
   overclaim (declaration order, constraint role names, nameless
   capabilities), and document counts, aliases, unused values, the
   getters' 0 or NULL results and the base/kernel differences.
 - <sepol/sepol.h> adds no unprefixed names, and every public constant
   that repeats an internal value is static_assert()ed.

Open questions
--------------
A test consumer using only the public headers matches seinfo and
sesearch on a Fedora targeted policy, but has no value getter or
name-to-value lookup, gets MLS levels only as strings, and needs
<sepol/policydb/polcaps.h> for capability names. Which of these belong
in the first version?

Christopher, SETools uses the enabled state of conditional rules, which
the API does not report yet. Would sepol_cond_rule_iter_is_enabled()
work for you? The new portcon, netifcon, nodecon, ibpkeycon and
ibendportcon iterators stay, as you and Stephen suggested.

Not addressed yet
-----------------
 - From the v3 AI review: renaming has_next, a user value accessor,
   query_by_value vs value_to_name on invalid values, an fscon
   iterator, map entries only in the last patch.
 - sepol_type_get_subtypes() differs between kernel and source-format
   policies (documented); type records stay quadratic in their members,
   as you allowed.
 - Known limitations: sepol_policydb_to_image() leaks on a rejected
   image (existing code), a policydb is unusable after a failed read,
   and a base reports tunables as booleans.

The series is on branch public-api-submit at
https://github.com/JJanasek/selinux.

Testing
-------
Every patch builds and passes the libsepol tests and make check-format.
The final tree runs 195 and 190 (MLS) tests, is clean under
ASan/UBSan, and the rest of userspace gives the same test results as on
main.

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

 libsepol/include/sepol/av_rule.h              |  167 +
 libsepol/include/sepol/booleans.h             |   44 +
 libsepol/include/sepol/cat_set.h              |   58 +
 libsepol/include/sepol/class_record.h         |  201 ++
 libsepol/include/sepol/classes.h              |   84 +
 libsepol/include/sepol/common_perm.h          |   84 +
 libsepol/include/sepol/conditional.h          |  162 +
 libsepol/include/sepol/constants.h            |   59 +
 libsepol/include/sepol/context.h              |   48 +
 libsepol/include/sepol/filename_trans.h       |   60 +
 libsepol/include/sepol/flask.h                |   31 +
 libsepol/include/sepol/mls_iter.h             |  123 +
 libsepol/include/sepol/ocontext.h             |  453 +++
 libsepol/include/sepol/permissive.h           |   48 +
 libsepol/include/sepol/polcap.h               |   64 +
 libsepol/include/sepol/policydb.h             |  106 +
 libsepol/include/sepol/policydb/flask_types.h |   52 +-
 libsepol/include/sepol/range_trans.h          |   79 +
 libsepol/include/sepol/role_record.h          |   80 +
 libsepol/include/sepol/role_rule.h            |   74 +
 libsepol/include/sepol/roles.h                |   83 +
 libsepol/include/sepol/sepol.h                |   58 +-
 libsepol/include/sepol/type_record.h          |   88 +
 libsepol/include/sepol/types.h                |  114 +
 libsepol/include/sepol/users.h                |  108 +-
 libsepol/src/av_rule.c                        |  418 +++
 libsepol/src/av_rule_internal.h               |   62 +
 libsepol/src/booleans.c                       |  127 +
 libsepol/src/cat_set.c                        |   79 +
 libsepol/src/cat_set_internal.h               |   10 +
 libsepol/src/class_record.c                   | 1052 +++++++
 libsepol/src/class_record_internal.h          |  142 +
 libsepol/src/classes.c                        |  639 ++++
 libsepol/src/common_perm.c                    |  182 ++
 libsepol/src/conditional_public.c             |  309 ++
 libsepol/src/context.c                        |  201 ++
 libsepol/src/filename_trans.c                 |  172 +
 libsepol/src/hashtab.c                        |   46 +
 libsepol/src/initial_sids.h                   |   31 +
 libsepol/src/iter_helpers.h                   |   83 +
 libsepol/src/kernel_to_common.h               |   22 +-
 libsepol/src/libsepol.map.in                  |  274 ++
 libsepol/src/mls_iter.c                       |  186 ++
 libsepol/src/ocontext.c                       | 1217 ++++++++
 libsepol/src/permissive_iter.c                |   85 +
 libsepol/src/polcap_iter.c                    |   87 +
 libsepol/src/policydb_public.c                |   50 +
 libsepol/src/private.h                        |   37 +-
 libsepol/src/range_trans.c                    |  132 +
 libsepol/src/role_record.c                    |  332 ++
 libsepol/src/role_record_internal.h           |   31 +
 libsepol/src/role_rule.c                      |  144 +
 libsepol/src/roles.c                          |  411 +++
 libsepol/src/type_record.c                    |  370 +++
 libsepol/src/type_record_internal.h           |   33 +
 libsepol/src/types.c                          |  355 +++
 libsepol/src/users.c                          |  215 ++
 libsepol/src/util.c                           |  100 +
 libsepol/tests/helpers.c                      |    6 +
 libsepol/tests/helpers.h                      |    5 +
 libsepol/tests/libsepol-tests.c               |   10 +
 .../tests/policies/test-iter/alias-mod.conf   |   13 +
 libsepol/tests/policies/test-iter/iter.conf   |  139 +
 .../tests/policies/test-iter/nested-attr.conf |   44 +
 .../policies/test-iter/nested-cycle.conf      |   44 +
 libsepol/tests/test-av-rule.c                 |  912 ++++++
 libsepol/tests/test-av-rule.h                 |   10 +
 libsepol/tests/test-context-api.c             |  412 +++
 libsepol/tests/test-context-api.h             |   10 +
 libsepol/tests/test-iter-classes.c            |  373 +++
 libsepol/tests/test-iter-classes.h            |    7 +
 libsepol/tests/test-iter-roles.c              |  318 ++
 libsepol/tests/test-iter-roles.h              |    9 +
 libsepol/tests/test-iter-types.c              |  324 ++
 libsepol/tests/test-iter-types.h              |   11 +
 libsepol/tests/test-iter-users.c              |  213 ++
 libsepol/tests/test-iter-users.h              |    8 +
 libsepol/tests/test-iter.c                    |  147 +
 libsepol/tests/test-iter.h                    |   10 +
 libsepol/tests/test-records.c                 | 1737 +++++++++++
 libsepol/tests/test-records.h                 |   10 +
 libsepol/tests/test-tier2.c                   | 2762 +++++++++++++++++
 libsepol/tests/test-tier2.h                   |   10 +
 83 files changed, 17610 insertions(+), 96 deletions(-)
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
 create mode 100644 libsepol/tests/policies/test-iter/alias-mod.conf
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

