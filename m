Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.222.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797571860;
	b=qcoHLi+OCszYOva+9WrFRF81faQ1gIE/LUbCLD5tYp3T11OdvVa/dUcL974rfB6GPiGf
	 vWI21HXTdZbUvUIXqv+6/LSoZ35D4yqLaG9FKJ9nlzWkkcr7YNmjsFJKPlstOMX2H8Nti
	 iVhFnmPki2QCIkV/vkmvTfXPQTcXDg8h2oz0TI+0YuKAtwqV8Fnj2AUeQd/S52G7nQcvG
	 Q/UPFKw1pXrleTRuJNHMcUCoDZS2hjSKjDt2tpO7W1OTdZFRfYTn3K2/rtCua3+g6iC+f
	 Rp5SH37jc9BBv4wskDsqkBWvGbsLFPQ2j2XQzdAFSH4NWxY3m9qopb8vtiPq36F/zWQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797571860;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Date:Message-ID:From:
	 To:Cc:Subject;
	bh=VVnvyrYvtg1zYIHj2UZkgDchadlInFSRftcOK0qQlC8=;
	b=fg/cixQ5P5iAYrTS3H6ZvgJJZmFCJYvXgMXX9GW+8NZwSktS0lKIWqv/QzbCYKjxFYlD
	 mDXGsfdHWzA60iGqMgH8nL8IoNFvlWy7RMuOf15xdVY7UGsSfOUZs/8IAXoh4tEbRXMKi
	 WzMXoU4cdOcrnuqn/7KcTebzZCZdotTYGZP0QQGAitOpzsbOF0G/4ByRpjx+pof/v8D0Y
	 RyhBWAXwKzDFUUM8ifI+ipHGvYgO76CePFoRl+ygeKlBwsblhR2xiGRy/nrdW+Ph1e0dc
	 EBiYmcmgQDyPbauEygQQ0yYJkPgjuNJ4RlZhHNu8/a8PDX1T8or57xg0Pw7m36ar0Yw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=paul-moore.com;
	spf=pass smtp.mailfrom=paul-moore.com;
	dkim=pass header.d=paul-moore.com header.i=@paul-moore.com header.a=rsa-sha256 header.s=google header.b=FvKgqNfk;
	arc=none smtp.remote-ip=209.85.222.172
Received: from mail-qk1-f172.google.com (mail-qk1-f172.google.com [209.85.222.172])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E5A5C606A32F
	for <selinux@vger.kernel.org>; Fri, 18 Dec 2026 05:30:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E5A5C606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=paul-moore.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=paul-moore.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=paul-moore.com header.i=@paul-moore.com header.a=rsa-sha256 header.s=google header.b=FvKgqNfk
Received: by mail-qk1-f172.google.com with SMTP id af79cd13be357-93f2049ea7aso112541385a.2
        for <selinux@vger.kernel.org>; Thu, 17 Dec 2026 21:30:59 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=paul-moore.com; s=google; t=1797571858; x=1798176658; darn=vger.kernel.org;
        h=subject:cc:to:from:message-id:date:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=VVnvyrYvtg1zYIHj2UZkgDchadlInFSRftcOK0qQlC8=;
        b=FvKgqNfk3KDNpWIUK33bo6bIq57D+pK2nxzzyF3ktvwxN/2JRoEQPvHBnOT0qrrUwD
         7tFQJpEWTr5ro1H79jmOrqNt4I6sUn1QDZzc/Wrco9eENXJPoLky4AGjETW3zS46bGXd
         ePWlJxDvEIYaTLSEwH3dGT6SN+AToyiCzlchs+ghEAusbS4HCSt1/WrywSsyKL5NM0KS
         Qnie+ZHpgeYn9hjVeLDIebjGPMas+ldnSjbmpi7AFF5Di+kxtrqEfXaiLIQ8IsVnHDwz
         AKJO0L55dk8X5TsHR4yh/AldOZHy4e2rGC/ns8gs1ejCakW3o4lP8K3o99z+Fs25Wya9
         4vug==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797571858; x=1798176658;
        h=subject:cc:to:from:message-id:date:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=VVnvyrYvtg1zYIHj2UZkgDchadlInFSRftcOK0qQlC8=;
        b=x9lDRRE5NUTFVXyIsDpj7lepzqjo5Rs8/HtfaczTAWIZ1DICc1Wb+bMm20nZmpKwDb
         sz7Pd/N/qIDMF+0amkaB1CY44gQN/xMotyvUKbmVGC5qFhUJr1PeOUcFIZhrzJW0p6LL
         u8YNu+MAEbtq2pu40X7NG5uxtayhTR7++K8YavzJ9sF5laU3ZmjB+aRZV09d2yvjh4QX
         YvgMz7lGBQuxcbK0/c0EvXZsPRHBsakAceuczVoWAyF8n6FIitD8w8HM0H/ixxQCm5wq
         HaqAGcntgWA4VxaqJQaoTlddsIj6+d5oIf7W//3ZsUfFWVgFT6SBo6m46enNVVc0pr0P
         sU7Q==
X-Gm-Message-State: AB4q+uHEJJ0UOKyEg9RVD9Z+7m9okwkfSYkQE48Weg4qZAwwmvBvS7SP
	2WIkeRJYjy94eOx570GzeJEB5tIYaR1pqabOBOYsDSwY0GXms5IJrTxKIasxLCChGg==
X-Gm-Gg: AZFdTZdETDprUt/9okHsPFnS5fa/kX18YRXoek8FwzVrk3oZ53VoDhZDa0wD/mqYdyx
	o5xO/kGIWlAf64Rqiyc1c/zV39E4JuN4/KLegJdDMWt/B62f5PloK+4992sPQBljpKYjuZlSATH
	y1ub+mh49aHVvMwWd1onVUXCngF7Jx8B39zCb/RJ70xetO5LPlJ0e972o2Wj9G94h/GTlnPWpcX
	0GNmGMh3OLHIgzCNEeMO4tuRHw/naUy96hP69/HndR9BdYIbS2oahYDW1OLulKu01ZX80zS/BM9
	a2AYWBBwd7kSbAfvYJxHTNCY0hDUObDq7hwkot0a4c1HH9SflbiYmk+pEUUZ1kJSjk5zNIJZSX3
	pv6ZOpBIVCL+csqYD/hemehzScDSL2/iBqQ7UTe6HcdeJO/lB3f2g/3yQ0hIFGWGl5ymiU3H7Bl
	gq/JGMXhUJ9CDiiuPqhNi+LVMhiXZ0IqO5utUHEnoX6G02vK4T9GcR7CDqv9ahcqZ3WSD4+kFBr
	R8CojWA0EohYGewqbSbMEf3QGmVLuu/JdRuMZnRgeowcdXj/altEKt0OOWTh5AIg9uw9fDPSCaM
	y6ZRYKgT8bAgXyQSWZCs2Ms76Oyh/zAy+pg+/t1VMzyjiUAqPsuZjXGQQfZa1kx62pUmWpMsUAe
	os/5cmGeKMmy7JpsrW6rVzEhQnvzeHwme080+Tr2LMawRiPKmMbqYlTjuUjBxn70n/IChn3kvdD
	h+zkpbI3flMOE=
X-Received: by 2002:a05:6214:44a0:b0:921:32c6:912b with SMTP id 6a1803df08f44-9245335e9cbmr87384536d6.12.1797571858575;
        Thu, 17 Dec 2026 21:30:58 -0800 (PST)
Received: from localhost (pool-71-126-255-178.bstnma.fios.verizon.net. [71.126.255.178])
        by smtp.gmail.com with ESMTPSA id 6a1803df08f44-9243581f10csm61927576d6.30.2026.12.17.21.30.57
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 21:30:57 -0800 (PST)
Date: Fri, 18 Dec 2026 00:30:57 -0500
Message-ID: <cf086648803c0bd5a7bdb6c72b081913@paul-moore.com>
From: Paul Moore <paul@paul-moore.com>
To: Linus Torvalds <torvalds@linux-foundation.org>
Cc: selinux@vger.kernel.org, linux-security-module@vger.kernel.org, linux-kernel@vger.kernel.org
Subject: [GIT PULL] selinux/selinux-pr-20261217
X-Mailing-List: selinux@vger.kernel.org
List-Id: <selinux.vger.kernel.org>
List-Post: <mailto:selinux@vger.kernel.org>
List-Help: <mailto:selinux+help@vger.kernel.org>
List-Subscribe: <mailto:selinux+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:selinux+unsubscribe@vger.kernel.org>
List-Owner: <mailto:selinux+owner@vger.kernel.org>
Precedence: list

Linus,

Thirty-five SELinux patches for the Linux v7.5 merge window:

- Add namespace access controls to SELinux

Following in the pattern set by the user namespace support, create a
SELinux object class for each namespace that has "create" and "setns"
permissions, with the mount namespace also having the "create_anon"
permission.

This pull request also includes the LSM topic branch that initializes the
LSM security blob for the initial namespaces.  See the LSM pull request
for more information.

- Stop labeling bridged packets in the SELinux IP forwarding code

Potentially adding or removing explicit packet labeling headers, e.g.
CIPSO and CALIPSO via NetLabel, is much more challenging in the bridging
case as the ethernet header must also be accounted for in the packet
changes.  As we probably shouldn't be changing bridged packets, only
local or routed packets, simply stop allowing NetLabel to modify bridged
packets, solving the problem.

- Avoid unnecessary allocations on SELinux getxattr size queries

If the caller is just requesting the size of the buffer needed, avoid
going through the process of allocating the buffer and copying the string
only to free the buffer before returning to the caller because only the
buffer's size was requested.

- Speed up MLS sensitivity level lookups

Similar to the other parts of a SELinux label, create a direct mapping
from the MLS sensitivity level to the internal representation.  This
avoids having to lookup the level by name, then using that name to look
up the internal level_datum struct; bypassing string comparisions and hash
calculations.

- Consolidate duplicated code into shared helpers

Consolidate duplicated code into shared helpers across the policydb and
selinuxfs portions of the SELinux code.

- Use generic kernel helpers across SELinux

Better leverage the existing roundup()/rounddown(), kfree_strarray(),
vmemdup_user(), kmemdup_array(), memcpy_{from,to}_le32(), struct_size(),
and isdigit() helper functions in the SELinux code.

- Convert selinuxfs mmap hooks to mmap_prepare

Move the selinuxfs policy and status files from the deprecated mmap hook
to the newer mmap_prepare hook.

- Convert VMA flags tests to use vma_test()

Update the SELinux mmap backing file and mprotect code to use vma_test()
calls instead of direct flag checks.

- Fix a memory leak in the MLS range loading error handling code

- Remove dead code and unused parameters

Paul

--
The following changes since commit 0c2bc7e77f8a46125d6da37a048612fe7dd4be24:

  Linux 7.4-rc7 (2026-12-13 14:02:06 -0800)

are available in the Git repository at:

  https://git.kernel.org/pub/scm/linux/kernel/git/pcmoore/selinux.git
    tags/selinux-pr-20261217

for you to fetch changes up to b7bad68a659dea2882d310d48961643f5e8d6c73:

  selinux: drop unused policydb parameter of context_write()
    (2026-12-04 22:29:38 -0500)

----------------------------------------------------------------
selinux/stable-7.5 PR 20261217
----------------------------------------------------------------

Christian Göttsche (28):
      selinux: use kfree_strarray()
      selinux: use vmemdup_user() for policy loading
      selinux: use kmemdup_array() for conditional expressions
      selinux: use memcpy_{from,to}_le32() in avtab
      selinux: drop constant value parameter of ebitmap_set_bit()
      selinux: use rounddown() and roundup() in ebitmap
      selinux: factor out sel_make_files()
      selinux: use struct_size()
      selinux: use file table names to mark selinuxfs inodes immutable
      selinux: avoid context string allocation on getxattr size query
      selinux: remove unused SECSID_WILD and sidtab_search_force()
      selinux: make sidtab_init() return void
      selinux: drop unused policydb parameter of perm_read()
      selinux: drop redundant last_class_ino parameter
      selinux: drop dead NULL check in sel_open_policy()
      selinux: drop no-op gotos in ocontext SID lookups
      selinux: consolidate MLS context copy helpers
      selinux: simplify mls_context_glblub() and mls_context_equal()
      selinux: factor out constraint_list_destroy()
      selinux: simplify nlmsg_perm()
      selinux: factor out sel_sid_to_payload()
      selinux: share implementation of relabel and member transactions
      selinux: drop page_mkwrite handler for the policy mapping
      selinux: pass inode number by value to sel_make_dir()
      selinux: drop sb member of struct selinux_fs_info
      selinux: add level_val_to_struct[] for sensitivity lookups
      selinux: add policydb_class_datum() helper
      selinux: drop unused policydb parameter of context_write()

Daniel Durning (1):
      selinux: implement namespace_init and namespace_install hooks

Haoxiang Li (1):
      selinux: Free MLS range category bitmaps on load failure

Joas Antonio dos Santos (1):
      selinux: don't label bridged packets in selinux_ip_forward()

Lorenzo Stoakes (ARM) (2):
      selinux: convert VMA flag tests to use vma_flags_t
      selinux: convert selinuxfs mmap hooks to mmap_prepare

Stephen Smalley (1):
      lsm,nscommon: initialize the security blob for the initial
         namespaces

Thorsten Blum (1):
      selinux: use isdigit() in selinux_genfs_get_sid()

 include/linux/netfilter_bridge.h    |    5 
 include/linux/ns_common.h           |    3 
 kernel/nscommon.c                   |   49 +++
 security/lsm_init.c                 |    4 
 security/selinux/hooks.c            |  110 ++++++--
 security/selinux/include/classmap.h |   12 
 security/selinux/include/objsec.h   |   10 
 security/selinux/include/security.h |    1 
 security/selinux/nlmsgtab.c         |   23 -
 security/selinux/selinuxfs.c        |  356 +++++++++-------------------
 security/selinux/ss/avtab.c         |    9 
 security/selinux/ss/conditional.c   |    8 
 security/selinux/ss/context.h       |   75 ++---
 security/selinux/ss/ebitmap.c       |   47 ---
 security/selinux/ss/ebitmap.h       |   11 
 security/selinux/ss/mls.c           |   21 -
 security/selinux/ss/policydb.c      |  113 ++++----
 security/selinux/ss/policydb.h      |   11 
 security/selinux/ss/services.c      |   50 ---
 security/selinux/ss/sidtab.c        |    4 
 security/selinux/ss/sidtab.h        |    9 
 security/selinux/xfrm.c             |    3 
 22 files changed, 430 insertions(+), 504 deletions(-)

--
paul-moore.com
