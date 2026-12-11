Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.129.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796997076;
	b=AxjiKvtIOfopF04UdeKlR+5BpeU2432YImgVEAkYRqyH/rHFZNx4Pnpoov/4vIC0YE4V
	 10PZYFR/UrX6a47o2sF43myVAIIWzkvkDAXKP+4+MM97Oy6MnXnsyGTw70WUdEM3SEei7
	 bKU7myQ+/cRK3l34l4l3GtO+sCF/Kil0Q/8Nb3vM8Bw5J0Au8xEM4Q5gohVdFPOSxMXdF
	 RhLun15Pl/NAdewXpA/ekHgL8ViUP0ldqEgQqXNZgzUVJ519mD2/iOIA735HyUk7ZBBn9
	 upg4T8tic82Dj5zVzQevC5swgmTjA6Ap0nR/Sbvxp+FUEH0XdzG71LLwuG2yxYYcAJA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796997076;
	h=DMARC-Filter:DKIM-Signature:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:Received:From:To:Cc:Subject:Date:
	 Message-ID:MIME-Version:Content-Transfer-Encoding:X-Scanned-By;
	bh=3mvtyeFo5WK6v5/5yYEQpSmGxFtQRJSi31pPHQgP1WQ=;
	b=XCxByjX2izeWtDHxiQXAmbXGby5fVPtlBVe443KkamWpn+3Zt+5q+O3tC+bcOgUi33f+
	 zYk++fzWLhBeuZ2PgAtBlF0E4DZbkR0zBInOHVJc6M7ovAy+60ck/Lw1emV8SWR2D3XoL
	 WElrzo5NQfRanKI8uKphn2p6ZnawCkNtjIX9FLO4hpWQeTY4XLJy9lN6twJGi92FwD5xU
	 F0qJXpOlF3EW7j8P444go3o3ZkyE5+wBe5nfg7cRTJPNmhwoYGf1k2rid19dkxr2dxYWf
	 P+1W0C4fzLsqhQgE4HrKAJEEBom93OfhYvsyGGAzhqMWac2vBf4e8XP8YBwQn4KFIVw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=JoYH8Ome;
	arc=none smtp.remote-ip=170.10.129.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.129.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 87ECB606A329
	for <selinux@vger.kernel.org>; Fri, 11 Dec 2026 13:51:15 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 87ECB606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=JoYH8Ome
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1796997075;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:
	 content-transfer-encoding:content-transfer-encoding;
	bh=3mvtyeFo5WK6v5/5yYEQpSmGxFtQRJSi31pPHQgP1WQ=;
	b=JoYH8OmeHIYl7K1UJQjbGzDpoVslrf0dWu1ctxE7OqduYOlncO/3VWWnMrZ8TEJxdmwiJa
	FXrE4r4mZGO6hIf97q4ljgmvWTKPWSf9Phf6ZBDcHIEPFWnOprw3Z+2ZqsWymwLiTv0D6B
	so/4fv88bRfCPHHbPy4t2TvpEdChwSM=
Received: from mx-prod-mc-06.mail-002.prod.us-west-2.aws.redhat.com
 (ec2-35-165-154-97.us-west-2.compute.amazonaws.com [35.165.154.97]) by
 relay.mimecast.com with ESMTP with STARTTLS with 8BITMIME (version=TLSv1.3,
 cipher=TLS_AES_256_GCM_SHA384) id us-mta-581-u4_O4VwbMp2wVjdd-c2vww-1; Fri,
 11 Dec 2026 13:51:10 +0000
X-MC-Unique: u4_O4VwbMp2wVjdd-c2vww-1
X-Mimecast-MFC-AGG-ID: u4_O4VwbMp2wVjdd-c2vww_1796997069
Received: from mx-prod-int-06.mail-002.prod.us-west-2.aws.redhat.com (mx-prod-int-06.mail-002.prod.us-west-2.aws.redhat.com [10.30.177.93])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by mx-prod-mc-06.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTPS id 9641B1800544;
	Fri, 11 Dec 2026 13:51:09 +0000 (UTC)
Received: from jjanasek-thinkpadt14gen5.redhat.corp (headnet03.pony-001.prod.rdu2.dc.redhat.com [10.4.224.30])
	by mx-prod-int-06.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTP id 42448180047A;
	Fri, 11 Dec 2026 13:51:08 +0000 (UTC)
From: Jan Janasek <jjanasek@redhat.com>
To: selinux@vger.kernel.org
Cc: Stephen Smalley <stephen.smalley.work@gmail.com>,
	"Christopher J . PeBenito" <pebenito@ieee.org>
Subject: [RFC PATCH userspace v3 00/17] libsepol: add public API for policy introspection
Date: Fri, 11 Dec 2026 14:50:48 +0100
Message-ID: <20261211135105.905254-1-jjanasek@redhat.com>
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
X-Scanned-By: MIMEDefang 3.4.1 on 10.30.177.93

Hi all,

This is v3 of the RFC series that adds a public, stable libsepol API for
introspection of a loaded/compiled policydb (iterators and accessors
for types, roles, users, classes/permissions, booleans, conditionals,
AV rules, MLS/category sets, contexts, ocontexts, filename/range/role
transitions, permissive types and policy capabilities, plus a small
"record" layer and limited source-format mutators such as
sepol_type_modify()).

Thank you, Stephen, for the v2 review. Both defects you reported are
fixed. Chasing them turned up the same bug class, latent, in several
other symbol families, and showed that the v2 cover letter's claim of a
unified iterator exhaustion model was not actually true; both are
addressed below. Repeated self-review since then found further defects,
mostly of my own making; they are listed under "Other defects fixed
since v2" so that you do not have to find them. As in v2, all changes
are folded into the introducing commits (17 patches, same topics as v2)
so the series stays bisectable. The series is rebased onto current main
(after the 3.12 release); it applied without conflicts.

Note: the independent module-scope user-registration bug fix is still
sent separately as a non-RFC patch and is not part of this series. It
touches libsepol users.h/users.c, so applying both onto the same tree
will conflict there; please take the standalone fix first and I will
rebase this RFC afterward (or apply this series first and take a
refreshed standalone on top).

Changes since v2
----------------

From your v2 review:

1) Unindexed policydb: NULL reverse-lookup dereference

   sepol_role_query(), sepol_role_value_to_name() and
   sepol_role_iter_create() segfaulted on a policydb that had only been
   through sepol_policydb_create(). role_val_to_struct and
   p_role_val_to_name are built by policydb_index_others() at read/
   expand time, but policydb_init() declares object_r, so
   p_roles.nprim == 1 while those arrays are still NULL: the nprim
   range check passes and the index dereference crashes.

   The same shape was present, latent, in types, users, classes,
   booleans, common permissions, the permission sub-iterator and
   context resolution from values. Those did not crash only because
   their nprim is 0 on a fresh policydb, so the range check happened to
   reject first - the guard was absent, not satisfied. All of them are
   now guarded on the index array itself, not just on the value.

   The behaviour is now a single documented contract: an unindexed
   policydb reports an empty symbol space everywhere - *_count() 0,
   *_exists() 0, *_iter_create() an empty iterator, *_query() and
   *_query_by_value() NULL with SEPOL_OK, *_value_to_name() an error.
   In particular *_exists() now answers "not present" for object_r on a
   fresh policydb; in v2 it answered yes while *_count() said 0. The
   contract is stated in include/sepol/policydb.h, and the predicates
   behind it are in src/private.h. A NULL array alone does not mean
   "unindexed" (policydb_index_* allocates sym_val_to_name[i] only when
   nprim > 0), so the guards distinguish the two cases.

2) sepol_sid_table_free() left the process-global sidtab NULL

   sepol_sid_table_free() installed NULL as the process-global sidtab
   when freeing the active table. A subsequent
   sepol_set_policydb_from_file() then called sepol_sidtab_init(NULL),
   which dereferences unconditionally. Minimal sequence (v2: SEGV in
   sepol_sidtab_init(NULL); a fresh process loads the same file fine):

       sepol_sid_table_t *t = sepol_sid_table_new();
       sepol_sid_table_activate(t);
       sepol_sid_table_free(t);
       sepol_set_policydb_from_file(fp);

   Fixed by restoring the built-in default table rather than installing
   NULL, so "the global sidtab is never NULL" - true before this series
   - stays true. NULL guards were added to sepol_sidtab_init(),
   sepol_sidtab_set() and sepol_sidtab_shutdown() as defence in depth,
   but deliberately not as the primary fix, as a guard alone would turn
   the crash into a silent no-op loader success. The unit test checks
   the invariant and the two functions that dereference the global; it
   does not call sepol_set_policydb_from_file() itself, because that
   populates a file-static policydb that libsepol frees only on the next
   call, which would fail an -fsanitize=address run. The sequence above
   is the end-to-end check.

3) Iterator exhaustion is now genuinely unified

   The v2 cover letter said exhaustion was unified on has_next with
   documented exceptions. It was not: three different contracts were in
   use - an explicit has_next out-param, a NULL first out-param, and
   *item == NULL for the record iterators.

   All 36 sepol_*_iter_next() functions now take a mandatory trailing
   "int *has_next"; passing NULL is an error. Where the first output is
   a pointer it is also set to NULL on exhaustion, so existing
   "while (item != NULL)" loops still work. The convention is
   documented once in include/sepol/policydb.h.

   *** This changes the signature of 12 public functions relative to
   v2: sepol_{role,type,user,class,bool,perm}_iter_next() and
   sepol_{fsuse,genfscon,netifcon,nodecon6,ibendportcon,devicetreecon}
   _iter_next(). Nothing has been released with these symbols, so there
   is no ABI break, but it is a visible change for anyone who built
   against v2. ***

4) libsepol.map.in: the new block is LIBSEPOL_3.13, as you asked. The
   series is now based on current main, after the 3.12 release, so 3.13
   is the next version. This is the map symbol version only; the tree
   VERSION is untouched.

From the v1 reviews (no change from v2 unless stated; the first two
items are Christopher's requests, the third is Stephen's):

   - Iterator length getters: every one of the 36 iterator types has a
     *_get_count(). (The category-set iterator has no create function
     of its own - other calls hand it out - and the xperm iterator has
     two.) A reset function is not provided; a caller that needs a
     second pass can create a new iterator. I can add one if that is
     not good enough.
   - A single public function to initialise policy queries: not done.
     The two functions quoted in v1 no longer exist in the series;
     sepol_policydb_create() is the entry point and each accessor
     copes with a policydb whose indexes were never built. Stephen's
     point about sepol_policydb_rebuild_attr_map() was taken by dropping
     it from the series.
   - xperm_test/xperm_set/xperm_clear: v2 spelled UINT32_C(1) as 1U.
     v3 restores the original UINT32_C(1) so these macros are
     byte-identical to the base commit; the shift reaches bit 31 and
     the surrounding util.c already uses UINT32_C. It is a mechanical
     change if you would rather have 1U.

Other defects fixed since v2
----------------------------

Crashes and memory safety:

   - sepol_class_add_constraint() and sepol_constraint_insert_expr():
     a constraint (or expression) handed to two classes, twice to one,
     or to both add_constraint and add_validatetrans, was stored by
     pointer in both places and freed by each. Reproduced as a heap
     use-after-free / abort via the public API alone. Both now carry an
     "owned" flag; a second add is rejected with SEPOL_ERR. The
     ownership rule is documented in class_record.h.
   - sepol_av_to_string() range-checked tclass against nprim but then
     indexed class_val_to_struct, which is NULL on a torn policydb (a
     read that fails after the classes block). It now uses the same
     unindexed predicate as (1), and the class argument of
     sepol_policydb_av_to_string() is no longer silently truncated from
     uint32_t to uint16_t.
   - sepol_bool_count(), sepol_role_count() and sepol_user_count()
     check every array the matching iterator uses, so a torn index
     cannot make the count disagree with the iterator. Three iterator
     creators (categories, sensitivities, commons) skipped the guard
     from (1) and are fixed. sepol_sidtab_search_context() walked a
     NULL htable on the default table.
   - context_to_record() indexed user/role/type with no bounds or
     index check, so sepol_sid_table_activate() followed by
     sepol_sid_to_context_record() against an unindexed policydb
     segfaulted. It, and the string variant, now also reject a context
     whose MLS level names a sensitivity or category the policydb does
     not define (for example a table loaded from a non-MLS policy
     resolved against an MLS one), which indexed the name array out of
     bounds. The same MLS formatter crashed on a user of a module
     (POLICY_MOD) policydb, whose default level is not expanded;
     sepol_user_query(), _query_by_value() and the iterator now return
     such a user without MLS level and range. (sepol_user_query() at
     the base commit crashes the same way; POLICY_BASE users are
     expanded at read time and were never affected.)
   - sepol_policydb_sid_to_context_string() and _record() resolved any
     SID the policy does not define to the unlabeled context, because
     the lookup they share with the kernel path remaps an unknown SID.
     They now fail; the process-global sepol_sid_to_context_*() keep the
     kernel behaviour, and context.h says so.
   - My own regression: hardening user_to_record() I made it refuse
     whenever the role name index was missing, even for a user with no
     roles. sepol_user_modify() builds the user indexes and nothing
     builds the role ones, so a user added to a fresh policydb through
     the public API was counted but could not be fetched - the failure
     (1) exists to prevent. Fixed at the point of use in users.c and
     roles.c, with a test.
   - sepol_reset_sidtab() did not clear the sticky shutdown flag.

sepol_type_modify():

   - It rejected an alias in the record but not an alias already stored
     under the target name; repurposing one made a second primary claim
     an occupied value slot, which policydb_index_others() rejects much
     later. Rejected up front.
   - Modifying a type that was only required (SCOPE_REQ) left it
     required while defining it. The scope is now promoted to
     SCOPE_DECL, and the declaring block's id is moved to the end of
     the scope's decl_ids, as your 77e07477 ("keep a promoted scope
     declaration last") does in symtab_insert(); a test covers a type
     required by two blocks.
   - TYPE_FLAGS_NEVERAUDIT was read but never written back; it is now
     preserved (SEPOL_TYPE_FLAGS_NEVERAUDIT is public).
   - It could build a type the next policydb_read() rejects: TYPE_ATTRIB
     with a bounds, an attribute as a bounds target, and, below
     MOD_POLICYDB_VERSION_TYPE_ATTR_ATTRS, an attribute containing an
     attribute (including itself). All are rejected up front. From that
     version onwards an attribute that contains itself, or two that
     contain each other, is accepted, as the validator accepts it.

ABI and contracts:

   - EXTENDED_PERMS_LEN, SYM_NUM and OCON_NUM size arrays inside
     structures that checkpolicy instantiates by value, so an #ifndef
     alias would let a consumer's conflicting definition silently give
     it a differently sized struct (measured: sizeof 36 vs 20). They are
     not #ifndef-guarded; the header has an explicit #error on a
     conflicting value, then #undef/#define so a consumer who spelled
     the same value differently still builds. A sweep found no other
     aliased macro used as an array dimension.
   - sepol_perm_iter_next() gained a value out-parameter, like its
     sibling sepol_common_perm_iter_next() (Stephen's v1 request),
     with the bit position spelled out in the header.
   - Sensitivity, category, common and common-permission iterators, and
     the isid and polcap ones, now clear every output on exhaustion,
     which the "while (item != NULL)" half of (3) needs.
   - sepol_sid_to_context_record() was exported but declared only in
     <sepol/policydb/services.h>, which no top-level header includes;
     it is now declared in <sepol/context.h> as well.
   - sepol_bool_count() is a pre-existing exported symbol whose
     behaviour this series changes (it counts table->nel, reports 0 for
     an unindexed policydb and rejects NULL arguments). That is now in
     patch 11's commit message.
   - The LIBSEPOL_3.13 map block is sorted on the bare symbol name.

Documentation, commit messages and tests:

   - Several header comments were wrong and are corrected: policy
     capabilities and ocontexts are not kernel-format only
     (policydb_read() handles them for every policy_type; only
     range_trans is gated), portcon port 0 is rejected as for
     ibendportcon, the category-set iterator does borrow from the
     policydb, and class_record.h now says what is really lost for
     constraint expressions (the declared versus resolved type names;
     no in-tree compiler emits negset/flags) and what the setters are
     for. The answer to your v1 question about them is that they exist
     for round-tripping through sepol_class_clone().
   - Most of the 17 commit messages described API that
     does not exist or omitted API that does; all are rewritten against
     their diffs. The three sepol_policydb_get_*() bodies moved from
     patch 01 into patch 09 next to their setters.
   - Tests: fatal assertions taken while a resource was live were made
     non-fatal; a tier-2 test no longer leaves the global sidtab shut
     down for the rest of the binary; the shared iterator fixture now
     has three filename transitions under one key and ioctl function
     numbers spanning xperm words 0, 1, 4 and 7, plus a validatetrans
     statement; several tests that could not fail (they probed names for
     which the guard under test is never reached, or asserted too
     little) were reworked to assert real values.

Known limitations, not addressed in this posting:

   - sepol_user_modify() registers no scope declaration, so on a
     POLICY_BASE policydb the added user makes
     sepol_policydb_to_image() fail validation. The function this
     series builds on behaves the same way; users.h now says it is
     intended for kernel-format policy.
   - sepol_type_modify() checks the type it is given, not the other
     types that refer to it: turning a type into an attribute when it
     is another type's bounds target, the target of an alias, or (at
     policyvers 20) a member of an attribute returns 0 and the policydb
     then fails validation. Nor does it re-check that the policydb is
     still kernel-format if the caller changes policy_type afterwards.
   - If sepol_type_modify() fails for lack of memory while adding a new
     type, the type may already be in the policydb without its scope
     entry, so sepol_policydb_to_image() then rejects the policydb.
     Counts, lookups and iterators stay consistent and nothing leaks;
     types.h says a failure return does not mean nothing changed.
   - Two cases reached through the new entry points but rooted in
     existing code, found by running the API over mutated policies and
     with allocation failures injected: after sepol_type_modify() gives
     an attribute other attributes as members, a role whose type set
     uses the ~ operator can fail sepol_role_query_by_value() while
     sepol_role_value_to_name() succeeds (type_set_expand() in
     expand.c refuses a set containing an attribute); and
     sepol_policydb_to_image() leaks its temporary policydb when it
     rejects the image it just wrote.
   - After a failed sepol_policydb_read() of a truncated file a policydb
     can answer exists() 1 for a type while count() is 0: the symbol
     table's nprim is set only after the whole table has been read.
     Treat a policydb as unusable after a failed read.
   - sepol_set_policydb_from_file() re-initializes whichever sidtab is
     active, so call it before sepol_sid_table_activate(), not after
     (sid_table.h says so). Two different but valid policies cannot be
     told apart by sepol_sid_to_context_record(); it resolves against
     the policydb it is given.
   - The AV rule iterator masks AVTAB_ENABLED out of the reported rule
     type, so a caller cannot tell whether a conditional rule is in the
     enabled branch. Adding an accessor is straightforward but is new
     public API surface and I would rather agree the shape first; it is
     noted as a follow-up in conditional.h.

The full v2-to-v3 interdiff is about 9,100 lines, too large to send. The
series is also on branch public-api-submit at
https://github.com/JJanasek/selinux if you want to look at it there.

Motivation / design questions
-----------------------------
Unchanged from v1 and v2: SETools and similar tools currently reach into
libsepol internal headers; this series gives them an ABI-stable surface.
I still welcome feedback on whether libsepol is the right home, whether
the record/iterator split and naming look right, and whether the
libsepol.map.in versioning approach is acceptable for a surface this
size.

Testing
-------
 - Full CUnit suite: 154 tests (non-MLS) + 150 (MLS), 0 failures.
   New regression tests cover the unindexed-policydb contract for role,
   type, user, class and bool (count/exists/query/query_by_value/
   value_to_name/iter; commons, categories and sensitivities have no
   exists/query to cover), the new->activate->free->reload SID table
   sequence, an undefined MLS level and an unknown SID in context
   resolution, and a base/module user. Of the 36 *_iter_next()
   functions, 31 are drained to exhaustion by some test; the 5 that are
   not are the Xen-only ocontext iterators, which the SELinux fixture
   cannot reach (their create() functions are tested only for correctly
   refusing it; I verified them by hand against a real Xen binary
   policy, which is not a substitute for a test). 25 are checked for
   rejecting a NULL has_next; the 11 that are not are those 5 plus
   bool, user, nodecon, nodecon6, ibpkeycon and ibendportcon. The
   regression tests for the crashes were each confirmed to fail, or to
   crash the test binary, against the unfixed source.
 - Built and tested at every one of the 17 commits: libsepol and the
   test suite build, the suite passes, and "make check-format" is
   clean at each step. Note that building checkpolicy from this tree
   needs its headers and archive pointed at the in-tree libsepol
   (LIBSEPOLA=.../libsepol/src/libsepol.a CFLAGS=-I.../libsepol/include);
   its Makefile otherwise picks up the installed ones.
 - Zero warnings from gcc with the top-level Makefile's own strict flag
   set (-Werror -Wall -Wextra -Wfloat-equal -Wformat=2 -Winit-self
   -Wmissing-format-attribute -Wmissing-noreturn -Wmissing-prototypes
   -Wnull-dereference -Wpointer-arith -Wshadow -Wstrict-prototypes
   -Wundef -Wunused -Wwrite-strings -fno-common). The same flags on the
   base commit also produce zero warnings, so this is a like-for-like
   comparison. (clang was not available to me.)
 - Clean under -fsanitize=address,undefined with LeakSanitizer
   enabled on the final tree: 0 ASan errors, 0 UBSan runtime errors, 0
   leaks across both the non-MLS and MLS passes. The base commit is
   also clean, so this is a like-for-like comparison rather than an
   absolute claim.
 - About 353,000 truncated and field-mutated copies of eleven real and
   fixture policies were loaded and every function this series adds was
   run over each (all 36 iterators, the record getters, context and SID
   resolution, the modify calls), under ASan/UBSan: no crashes or
   sanitizer reports. A second run failed each allocation in turn
   (about 5,650 injected failures across 215 scenario/policy pairs):
   no crashes, undefined behaviour or leaks in libsepol; the one
   inconsistency is the sepol_type_modify() case listed above.
 - "make check-format" is clean on the whole tree. It is also clean on
   the base commit, so the series adds no formatting debt.
 - The LIBSEPOL_3.13 map block was diffed against nm -D output in both
   directions: 409 listed, 409 exported at that version, no
   difference either way. The block is also strictly sorted, and no
   function declared in a top-level <sepol/*.h> is missing from it.
 - "git format-patch" followed by "git am" onto the base reproduces
   the branch tip's tree hash exactly.
 - The downgrade suite needs a generated policy.hi; "make -C
   libsepol/tests test" builds it with checkpolicy, but plain "make"
   does not, so running the test binary directly skips past that.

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

 libsepol/include/sepol/av_rule.h              |  155 +
 libsepol/include/sepol/booleans.h             |   39 +
 libsepol/include/sepol/cat_set.h              |   57 +
 libsepol/include/sepol/class_record.h         |  319 ++
 libsepol/include/sepol/classes.h              |   82 +
 libsepol/include/sepol/common_perm.h          |   84 +
 libsepol/include/sepol/conditional.h          |  156 +
 libsepol/include/sepol/constants.h            |  119 +
 libsepol/include/sepol/context.h              |   68 +
 libsepol/include/sepol/filename_trans.h       |   67 +
 libsepol/include/sepol/flask.h                |   41 +
 libsepol/include/sepol/mls_iter.h             |  115 +
 libsepol/include/sepol/ocontext.h             |  633 ++++
 libsepol/include/sepol/permissive.h           |   47 +
 libsepol/include/sepol/polcap.h               |   67 +
 libsepol/include/sepol/policydb.h             |   96 +-
 libsepol/include/sepol/policydb/avtab.h       |  110 +-
 libsepol/include/sepol/policydb/ebitmap.h     |   18 +
 libsepol/include/sepol/policydb/flask_types.h |   55 +-
 libsepol/include/sepol/policydb/hashtab.h     |   22 +
 libsepol/include/sepol/policydb/policydb.h    |  261 +-
 libsepol/include/sepol/policydb/services.h    |   33 +-
 libsepol/include/sepol/policydb/util.h        |   29 +-
 libsepol/include/sepol/range_trans.h          |   76 +
 libsepol/include/sepol/role_record.h          |   94 +
 libsepol/include/sepol/role_rule.h            |   81 +
 libsepol/include/sepol/roles.h                |   69 +
 libsepol/include/sepol/sepol.h                |   59 +-
 libsepol/include/sepol/sid_table.h            |   55 +
 libsepol/include/sepol/type_record.h          |  104 +
 libsepol/include/sepol/types.h                |  119 +
 libsepol/include/sepol/users.h                |   97 +-
 libsepol/src/av_rule.c                        |  419 +++
 libsepol/src/av_rule_internal.h               |   62 +
 libsepol/src/boolean_record.c                 |   41 +-
 libsepol/src/booleans.c                       |  240 +-
 libsepol/src/cat_set.c                        |   78 +
 libsepol/src/cat_set_internal.h               |   10 +
 libsepol/src/class_record.c                   | 1007 ++++++
 libsepol/src/classes.c                        |  652 ++++
 libsepol/src/common_perm.c                    |  188 ++
 libsepol/src/conditional_public.c             |  293 ++
 libsepol/src/context.c                        |  352 +-
 libsepol/src/context_record.c                 |   62 +-
 libsepol/src/filename_trans.c                 |  171 +
 libsepol/src/hashtab.c                        |   48 +
 libsepol/src/initial_sids.h                   |   29 +
 libsepol/src/kernel_to_common.h               |   22 +-
 libsepol/src/libsepol.map.in                  |  413 +++
 libsepol/src/mls.c                            |   39 +-
 libsepol/src/mls.h                            |    9 +
 libsepol/src/mls_iter.c                       |  193 ++
 libsepol/src/ocontext.c                       | 1236 +++++++
 libsepol/src/permissive_iter.c                |   83 +
 libsepol/src/polcap_iter.c                    |   86 +
 libsepol/src/policydb_public.c                |   20 +
 libsepol/src/private.h                        |   93 +
 libsepol/src/range_trans.c                    |  131 +
 libsepol/src/role_record.c                    |  316 ++
 libsepol/src/role_rule.c                      |  144 +
 libsepol/src/roles.c                          |  328 ++
 libsepol/src/services.c                       |   73 +
 libsepol/src/sidtab.c                         |  114 +
 libsepol/src/type_record.c                    |  351 ++
 libsepol/src/types.c                          |  847 +++++
 libsepol/src/user_record.c                    |  100 +-
 libsepol/src/users.c                          |  447 ++-
 libsepol/src/util.c                           |  117 +-
 libsepol/tests/helpers.c                      |    6 +
 libsepol/tests/helpers.h                      |    5 +
 libsepol/tests/libsepol-tests.c               |   10 +
 libsepol/tests/policies/test-iter/iter.conf   |  139 +
 libsepol/tests/test-av-rule.c                 |  912 ++++++
 libsepol/tests/test-av-rule.h                 |   10 +
 libsepol/tests/test-context-api.c             |  504 +++
 libsepol/tests/test-context-api.h             |   10 +
 libsepol/tests/test-iter-classes.c            |  373 +++
 libsepol/tests/test-iter-classes.h            |    7 +
 libsepol/tests/test-iter-roles.c              |  200 ++
 libsepol/tests/test-iter-roles.h              |    7 +
 libsepol/tests/test-iter-types.c              |  166 +
 libsepol/tests/test-iter-types.h              |    7 +
 libsepol/tests/test-iter-users.c              |  207 ++
 libsepol/tests/test-iter-users.h              |    8 +
 libsepol/tests/test-iter.c                    |  129 +
 libsepol/tests/test-iter.h                    |   10 +
 libsepol/tests/test-records.c                 | 2410 ++++++++++++++
 libsepol/tests/test-records.h                 |   10 +
 libsepol/tests/test-tier2.c                   | 2846 +++++++++++++++++
 libsepol/tests/test-tier2.h                   |   10 +
 90 files changed, 19927 insertions(+), 300 deletions(-)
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

