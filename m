Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.129.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797262220;
	b=oZy+/7bvjS7SRl8NHlqOwv3qqeAOf5+TiLi/7phm0wVbs+SjVWMC7aXF4dCI7mhAHVcp
	 zEbdCLl0+aTE4aT71jgZPxyOwXulTcqXqm2fwjM2uuIvJ+uShNdha4SpWNqVDNTAPFpMY
	 10zie8sRQx/PzzI9EVWznNprUQGWpIrPUOZwWm8nbhLIA51+aqOObvTwr2XPEdr0m1DQ5
	 b4AVmfKzW0+uknFS3Oz0QqX+Wkr6A9CWermZQDWWYxqLpOGHFh82CAzS8jTzjGX6VZxME
	 i29l7NjHC8GxpuSQDMYmOHwuMuyq4ELprdCqXP7r8LlkcmODEtUHMeu1IoW2LVyUy6A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797262220;
	h=DMARC-Filter:DKIM-Signature:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:Received:From:To:Subject:Date:
	 Message-ID:MIME-Version:Content-Type:X-Scanned-By;
	bh=CiGM1LXdhzG2/lSIrcV0tRSdWRVgmW7z88ZSYPBWpL4=;
	b=1Ba60A7dtzeKaMQEQqK97pAjgm2KBNzO+VqvAHH4wnDu6itQnQNsoIvqS69D8/JWLcRE
	 bslu7bUUBAXq4bSDa29Lmz1aMiVXQ47q01/3th82cE7YxyRePsyhBMpZIJ7U7Ikh8sJM3
	 PuJweV1fLk5/YzuFV/NfjJTg6kdhOhiNj7+ufpsj2U5yTYL8AbtxVXMQY5WPys/jCyxqi
	 wbZJvGWskHzqLIev7DHHLaf8OwihNkjg6BFcrAFB+vk17/WNHhZOmCSq9iA4KCtc2xFd6
	 sTBuZTb4omu9Yq76Q9AckRpognrGJMTd1WFPRMpL8MbkqScxN3sa5SEvw5KjekhTlkA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=F3eHqBFF;
	arc=none smtp.remote-ip=170.10.129.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.129.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C3029606A31D
	for <selinux@vger.kernel.org>; Mon, 14 Dec 2026 15:30:19 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C3029606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=F3eHqBFF
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1797262218;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:mime-version:mime-version:content-type:content-type;
	bh=CiGM1LXdhzG2/lSIrcV0tRSdWRVgmW7z88ZSYPBWpL4=;
	b=F3eHqBFFvBpG8CFY7M9YL3xYSyqkrRDJgYYAiu1yo6qzu3f21gP/6ak8J7IpPpYuGtbwdc
	kTNp9bZ7cWdKTdtt0RIeqJTU4tV2QaN/flbXr7RWqMiwgIWYCwgRujBg55kEwtrDtQ2Olv
	VkXWJfzwtiSdlWwMMhVHM4YTgpy+rN8=
Received: from mx-prod-mc-08.mail-002.prod.us-west-2.aws.redhat.com
 (ec2-35-165-154-97.us-west-2.compute.amazonaws.com [35.165.154.97]) by
 relay.mimecast.com with ESMTP with STARTTLS (version=TLSv1.3,
 cipher=TLS_AES_256_GCM_SHA384) id us-mta-587-F50MHFnPP3CgvG6i2axFgA-1; Mon,
 14 Dec 2026 15:30:16 +0000
X-MC-Unique: F50MHFnPP3CgvG6i2axFgA-1
X-Mimecast-MFC-AGG-ID: F50MHFnPP3CgvG6i2axFgA_1797262215
Received: from mx-prod-int-06.mail-002.prod.us-west-2.aws.redhat.com (mx-prod-int-06.mail-002.prod.us-west-2.aws.redhat.com [10.30.177.93])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by mx-prod-mc-08.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTPS id CDDEB1800473
	for <selinux@vger.kernel.org>; Mon, 14 Dec 2026 15:30:15 +0000 (UTC)
Received: from plautrba-thinkpadp16vgen1.rmtcz.csb (headnet03.pony-001.prod.rdu2.dc.redhat.com [10.4.224.30])
	by mx-prod-int-06.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTPS id 1B8AB180047A
	for <selinux@vger.kernel.org>; Mon, 14 Dec 2026 15:30:14 +0000 (UTC)
From: Petr Lautrbach <lautrbach@redhat.com>
To: selinux@vger.kernel.org 
Subject: ANN: SELinux userspace 3.12.1
Date: Mon, 14 Dec 2026 16:30:12 +0100
Message-ID: <pjdecbjvq0r.fsf@plautrba-thinkpadp16vgen1.rmtcz.csb>
X-Mailing-List: selinux@vger.kernel.org
List-Id: <selinux.vger.kernel.org>
List-Post: <mailto:selinux@vger.kernel.org>
List-Help: <mailto:selinux+help@vger.kernel.org>
List-Subscribe: <mailto:selinux+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:selinux+unsubscribe@vger.kernel.org>
List-Owner: <mailto:selinux+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain
X-Scanned-By: MIMEDefang 3.4.1 on 10.30.177.93

Hello!

The 3.12.1 release for the SELinux userspace is now available at:

https://github.com/SELinuxProject/selinux/wiki/Releases

https://github.com/SELinuxProject/selinux/releases/tag/v3.12.1

This is an async security and bugfix release.

I signed all tarballs using my gpg key, see .asc files.
You can download the public key from
https://github.com/bachradsusi.gpg

A big thanks to Stephen Smalley for all the hard work!

User-visible changes since 3.12.1
---------------------------------

- Fixes for type aliases, tunables, and abstract blocks in libsepol, checkmodule, and
checkpolicy that previously prevented compiling Fedora policy
- Fixes for libsemanage's layered/ro store support

Security/hardening changes
--------------------------

- Fixes for mcstrans, sepolgen, sepolicy, setfiles, newrole, seunshare,
the dbus org.selinux service, restorecond, libselinux, gui, and chcat

Shortlog of the changes since 3.12.1 release
--------------------------------------------
Petr Lautrbach (1):
      Update VERSIONs to 3.12.1 for release.

Stephen Smalley (67):
      seunshare: abort the rsync file list on a directory read error
      sandbox.8: document -Y and the -X/-Y combination
      libsepol,checkpolicy: do not count a typealias as a declaration of its type
      libsepol,checkpolicy: preserve the identity of required type aliases
      libsepol: omit aliases declared in disabled blocks
      libsepol: use the alias declaration predicate during expansion
      checkmodule: document rebuilding affected binary alias modules
      libsepol: keep a promoted scope declaration last
      libsepol/tests: exercise scope promotion in a binary module
      libsepol: preserve base alias identity in module requirements
      mcstrans: account only for categories handled by a modifier word
      mcstrans: cache only canonical raw levels from client requests
      mcstrans: cache computed translations only in the requested direction
      sepolgen: test BADTCLASS where a second BADSCON test stood
      sepolgen: validate audit operands emitted as policy identifiers
      sepolicy: print audit records to audit2allow without expansion
      python/sepolicy: run nm without a shell in gen_symbols()
      sepolicy: keep relabel paths literal in generated scripts
      sepolicy: render file-context template fields in one pass
      policycoreutils/setfiles: take names read with -0 -f literally
      newrole: send the failed USER_ROLE_CHANGE audit record before writing the error message to the caller's stderr
      newrole: keep the saved tty contexts raw in relabel_tty() and restore_tty_label() so restoring the label needs no mcstransd
      seunshare: stop forwarding signals before reaping the sandbox
      sandbox/seunshare: bind the -h home directory with MS_REC and clear the unbindable mark in the new namespace so no mount below it is left out
      sandbox/seunshare: give the caller access to the runtime tmpdir with a POSIX ACL entry for its UID instead of through the caller's group
      dbus: reopen the file contexts for every restorecon request in selinux_server.py so labels follow the installed policy
      restorecond: rescan the watch list on IN_Q_OVERFLOW in watch(), and make watch_list_add() watch a directory before scanning it
      restorecond: install a libselinux log callback that escapes control characters in messages written to stderr
      libselinux: load customizable_types before the restorecon walk and fail the relabel instead of resetting the label when the list cannot be read
      libselinux: keep later exclusions when one exclude path is missing in selinux_restorecon_set_exclude_list()
      libselinux: make selinux_check_access() name lookups atomic
      libselinux: accept logins/<user> entries without a range in getseuser() instead of silently falling back to seusers
      mcstrans: accept a modifier word in compute_raw_from_trans() only at a word boundary and fail instead of dropping text it cannot split
      mcstrans: end a category range at the last set category in mls_level_to_string() and mls_compute_string_len() instead of at the next visited ebitmap bit
      mcstrans: do not cache the upper half of a range in untrans_context() when it contains '-', so it cannot shadow that text as a whole range
      python/chcat: pass "--" to chcon before the file names so a name starting with '-' is labelled as a file, not parsed as a chcon option
      python/sepolicy: make gui browse_for_files() reset the shared file chooser's Import/Export mode, action and title so Browse never imports or exports
      libselinux: avc_audit() passes scontext/tcontext/tclass/permissive to the log callback directly instead of appending them to the full 1024-byte buffer
      libselinux: bound the supplemental AVC text in the log format
      python/audit2allow: open the -i log with newline='\n' so a carriage return inside an audit record no longer starts a new record
      python/sepolgen: do not use interfaces when generating dontaudit rules, so audit2allow -D -R emits dontaudit rules, not allowing calls
      Revert "libselinux: bound the supplemental AVC text in the log format"
      Revert "libselinux: avc_audit() passes scontext/tcontext/tclass/permissive to the log callback directly instead of appending them to the full 1024-byte buffer"
      Revert "libselinux: load customizable_types before the restorecon walk and fail the relabel instead of resetting the label when the list cannot be read"
      python/sepolicy: put the relabel_files macro after the spec header again and do not leave an empty spec on error
      newrole: omit the rejected context from the failure audit
      newrole.1: document terminal sharing and TIOCSTI input queuing
      chcat: start chcat -l from the login mapping in effect
      chcat: check login ranges before applying category changes
      restorecond: read whole inotify events in the user instance
      libselinux: clear the AVC lock pointers when the locks are freed
      libselinux: report status events since selinux_status_open()
      libselinux: preserve open status on AVC initialization failure
      libsemanage: tell the CIL cache of a read-only module from a local module
      libsemanage: distinguish incomplete writable HLL modules from caches
      libsemanage: validate writable module metadata before extraction
      libsemanage: read policy records from a read-only store
      libsemanage: stop policy record lookup on store open errors
      libsemanage: test layered policy record lookup after an open error
      libsemanage: skip a ro-store-root that is the writable store
      libsemanage: recheck fallback identity when creating a store
      libsemanage: test fallback filtering on new writable stores
      libsepol/cil: mark sub-blocks below an abstract block as abstract
      libsepol: keep tunable rules on their conditional when expanding
      libsepol: handle selected tunable rules as unconditional rules
      libsepol: test binary tunable assertions in both expansion modes
      libsepol: own extended permissions for expanded neverallow entries

