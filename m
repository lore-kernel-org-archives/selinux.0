Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=54.240.27.209
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798037563;
	b=pe7A45D2ZgC+5hy5eKS9p28IHN2HPzXpf1afKkaz+T85vkMtqFVZIUg4YwRSgWWIixuX
	 74lGrrv8nUUVl7ibqne8y5pBYgIEutknWQDNOAZcMJBMRMFFDOPAoaIqHKVYLS31StYvZ
	 AEy/6EohEVZILunTtUhTmTcjjQ4hhYfTsyB7+yr7j6WmgbvDdyGHyRlzYv6eEu0O+9lpH
	 jJV0rsTQpeMDb4WO7lV01IegiLGIyODP9yQdSsEgOBeEr1Gh20px6Lg86s27Bc3HwJgop
	 HRAJo/3XvOY87r9MFbn+nab+o4z0iOuvZojSJDCv+ctaviTiQUy7MeOy2Qv2fxFKFQQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798037563;
	h=DMARC-Filter:DKIM-Signature:DKIM-Signature:From:To:Cc:Subject:Date:
	 Message-ID:Content-Type:Content-Transfer-Encoding:MIME-Version:
	 Feedback-ID:X-SES-Outgoing;
	bh=TLsbosen/40ck4za7s2WQGRN9bJ0ZehNT6s3rxRKPwU=;
	b=jZR1xoaxN8l2lvgnCN4QOyBoRy87fkgQXrsSDTeIYZXgDhJuxKwZHEDWbeANGlW6GpDf
	 Z87oVvI+nxoXEt2pz1qc6bHCwhWZ4o5Z9rD+Ph1TxDcOGyhwWdR7HyIpNd7vy5WOAjTSN
	 6l7xPnEhfbnEoenrvBEcv/nyFFsL73+LumYvrHMX31DRIiGQj/xHvw4DOW673vluQ8ulk
	 WzJItm85Rax2Aia9Kio2Q5czZfCxS4TnZo5uK3aVEoBWDjcAKnQbDeijSu++IcBN4pw93
	 u8OkbqgTJWnwGsuWm97TMRla/Cmpi/VjW+PiuII+DgKNdRXhaaoJZI/VH7j1sloA0Tw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=lime-technology.com;
	spf=pass smtp.mailfrom=us-west-2.amazonses.com;
	dkim=pass header.d=lime-technology.com header.i=@lime-technology.com header.a=rsa-sha256 header.s=qowqvhjm6afz3clx5gdyljzijri7jh7i header.b=OTqG+bOu;
	dkim=pass header.d=amazonses.com header.i=@amazonses.com header.a=rsa-sha256 header.s=hsbnp7p3ensaochzwyq5wwmceodymuwv header.b=3Qe8DAsb;
	arc=none smtp.remote-ip=54.240.27.209
Received: from a27-209.smtp-out.us-west-2.amazonses.com (a27-209.smtp-out.us-west-2.amazonses.com [54.240.27.209])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1A0E6606A31A
	for <selinux@vger.kernel.org>; Wed, 23 Dec 2026 14:52:42 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1A0E6606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=lime-technology.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=us-west-2.amazonses.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=lime-technology.com header.i=@lime-technology.com header.a=rsa-sha256 header.s=qowqvhjm6afz3clx5gdyljzijri7jh7i header.b=OTqG+bOu;
	dkim=pass (1024-bit key, unprotected) header.d=amazonses.com header.i=@amazonses.com header.a=rsa-sha256 header.s=hsbnp7p3ensaochzwyq5wwmceodymuwv header.b=3Qe8DAsb
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/simple;
	s=qowqvhjm6afz3clx5gdyljzijri7jh7i; d=lime-technology.com;
	t=1798037562;
	h=From:To:Cc:Subject:Date:Message-ID:Content-Type:Content-Transfer-Encoding:MIME-Version;
	bh=pvAFWqp4bePM8CWImEcf8DX8W7W5oSfLPfLj0KNi6xM=;
	b=OTqG+bOuVPy7DBGpmzUb6Iz3/+L0FJyCgMyPTz8zCcGeJ2xuu0kLhnOIM9P8+fkm
	CjtM7YnrwwvFJj09QjlJKRsKTG2ENUq2Wj6T/Vy2WeNX3Gx5Dapy4MEHywjm5/4Fb+w
	YAay3fp8wLnPaQrt9LgjUnz+8vb8STG4dS2bj/1rOHQMPmoE5tRqprCksnEFukS/ue9
	LFBSkqYc52XFXsHgm5iQsPRg0rGhCtZHrYA4l8tTXO1AL/kW5wOcisxclzuLLySt2AU
	IMn3h2lyzG7FS1L9Keh8xtueJYJ5evOhU0ASzWq8wAzqKcYXEjJByry735lljDTkasf
	VtoSnX9Rew==
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/simple;
	s=hsbnp7p3ensaochzwyq5wwmceodymuwv; d=amazonses.com; t=1798037562;
	h=From:To:Cc:Subject:Date:Message-ID:Content-Type:Content-Transfer-Encoding:MIME-Version:Feedback-ID;
	bh=pvAFWqp4bePM8CWImEcf8DX8W7W5oSfLPfLj0KNi6xM=;
	b=3Qe8DAsbIEwcY+Sd4AC+bvJg83jOH434siJXQmvk8BzhZqHEKdGn4x9CXCtczMel
	8NLH7m2Ox7ON8l4Shds+iQi8qA0dAAurTcF1t903vITYX/oV5fzgY/LSLKi/4ou50iD
	NUQ3DgU6hDoA4q/ulp9Q9+NiIK5w+0sMP85LsSmk=
From: Simon Fairweather <simon@lime-technology.com>
To: selinux@vger.kernel.org
Cc: stephen.smalley.work@gmail.com
Subject: [RFC PATCH userspace v2 0/2] libsemanage: restore final policy files
 after a failed reload
Date: Wed, 23 Dec 2026 14:52:42 +0000
Message-ID: <010101a2a363e495-c1807d65-d5cb-4364-bf4d-e4614b2b4c93-000000@us-west-2.amazonses.com>
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: 7bit
X-Mailing-List: selinux@vger.kernel.org
List-Id: <selinux.vger.kernel.org>
List-Post: <mailto:selinux@vger.kernel.org>
List-Help: <mailto:selinux+help@vger.kernel.org>
List-Subscribe: <mailto:selinux+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:selinux+unsubscribe@vger.kernel.org>
List-Owner: <mailto:selinux+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Feedback-ID: ::1.us-west-2.xARkzjMu0fo7E6GQ7417QKVSxxtxp2LwwGoVph/f1Sk=:AmazonSES
X-SES-Outgoing: 2026.12.23-54.240.27.209

A failed policy reload can restore the active store and leave the new
policy files on disk. A subsequent boot may then load the policy that
the commit failed to load.

Changes since v1:
- Split the semanage_copy_file() relabel change into its own patch.
- Warn and remove stale backup links under the active lock so a later
  commit can proceed after an interruption.
- Test rollback after a partial install and verify that the next
  commit succeeds with three leftover backup links.

The libsemanage test suite passed on Fedora 44 aarch64 and x86-64,
with 168 tests and 3,396 assertions on each. The new regression passed
on both. The original RFC failed the stale-backup check at the next
commit on both architectures.

The leftover-backup test seeds the links directly. It covers recovery
at the next commit. Booting immediately after an interruption remains
untested.

v1: https://lore.kernel.org/selinux/010101a297cc5886-c0311165-7058-4211-b00b-7e2bc32a84f8-000000@us-west-2.amazonses.com/

Simon Fairweather (2):
  libsemanage: relabel the destination after a successful copy
  libsemanage: restore final policy files when installation fails

 libsemanage/src/semanage_store.c              | 134 ++++++++-
 libsemanage/tests/.gitignore                  |   1 +
 libsemanage/tests/Makefile                    |  10 +-
 .../tests/regression/test_final_rollback.c    | 283 ++++++++++++++++++
 4 files changed, 415 insertions(+), 13 deletions(-)
 create mode 100644 libsemanage/tests/regression/test_final_rollback.c


base-commit: 3c3bc3db3615dc9afbba531e935354460dfdb984
