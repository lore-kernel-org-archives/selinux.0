Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=109.224.244.122
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797966421;
	b=Rb2J1N75n/Nu3fu+3ycQlPrsnaW0a8SMNjyr7K+dpqFjTaYEg+Y/QTAvjqR5rg2FHmK0
	 QB/kTJJlc47CYiLQlzxFzeanPufKlMObh1SHAX8h1GqJl9jnqwvktm90IavV/c12G271G
	 c6oH6lbdZUPR1Dfm4wltxN5M0jtZ17ll/dTk03jolj2GnGRIGcFw3mgPcqAVNB256pFE5
	 ET6lpPKkl3jm9kmIjqGcu+Y0z+O99kTpInHmgp3w9WImXY1XBb9BPwN4/M9XUOddJQU4a
	 9kaV2QQLR9S3QLH/v/3i1wqTiunxqSplEd0DTpy2ctZpqvC/OmYPuhy/ZnYclNAPZDA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797966421;
	h=DMARC-Filter:DKIM-Signature:Date:To:From:Subject:Message-ID:
	 Feedback-ID:X-Pm-Message-ID:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=/a6KrbkTj9flHe3UWSQZie6SrNQu6EUu7fuHBTeNlDI=;
	b=lJqYgb9db/O/Vqd4R8NIDzHRpLkEVDHezJLXqcUkBF1NhN0lV7eze+v1kJCH7lQFYvZr
	 rUNcxzvrvs41XMZicJn1zIPEA+14T1mYTkf9mTynM0labVSzqbfwjp0IS+Ra1IzCZopux
	 ovykU43oakpx0Calfpr6fNFv/NYXJ8ZD1s1qm8EvesbZS4nD+LgYEDpEbstV11smjP7Aj
	 0MzNYyEOZBH9O+iUj9rlY1avOUlD450dOtdovhk299RPbtFw80TX55+0TkgU1chiXWItS
	 QSGUQVU/eWExm/05xz3g9SQg7BfR8a9rF6iLdX9BzJmv5LS6FbRy8yxTmFBaLuSVheQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=pm.me;
	spf=pass smtp.mailfrom=pm.me;
	dkim=pass header.d=pm.me header.i=@pm.me header.a=rsa-sha256 header.s=protonmail3 header.b=gI0yC8yG;
	arc=none smtp.remote-ip=109.224.244.122
Received: from mail-244122.protonmail.ch (mail-244122.protonmail.ch [109.224.244.122])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 93323606A31A
	for <selinux@vger.kernel.org>; Tue, 22 Dec 2026 19:07:00 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 93323606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=pm.me
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=pm.me
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=pm.me header.i=@pm.me header.a=rsa-sha256 header.s=protonmail3 header.b=gI0yC8yG
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=pm.me;
	s=protonmail3; t=1797966418; x=1798225618;
	bh=/a6KrbkTj9flHe3UWSQZie6SrNQu6EUu7fuHBTeNlDI=;
	h=Date:To:From:Subject:Message-ID:Feedback-ID:From:To:Cc:Date:
	 Subject:Reply-To:Feedback-ID:Message-ID:BIMI-Selector;
	b=gI0yC8yGOlyY/JxCHdOI7giREGBSrPgMZ7obbakgIiLseE0TB9Bm5eNgK5qK7CWtd
	 eY5P5p7HwAVUoO7nrV56jdjOAFjZI2s/RZwutMbYfZyGirxWUFSum8kuel1wG2h9Lm
	 l4N9S8P/ZRFGh2X5I8w+/g0yhaggG+RMOhEtkoH2E37tVyKXuvWCCN81hYRheph9cr
	 FmiY9FY73wZcC7aOopSIaQohWr5RFIMsd0OmL6tohEvU9WrqD6jKDM/FhMVZOkCLMQ
	 YD+KOt0V9KlEC954U0FB6YUohP9PyO4zYU/oP7HPYORoXU3Pd+VxI2QaGaO0WibLZc
	 W6UVZRMi4PqxA==
Date: Tue, 22 Dec 2026 19:06:53 +0000
To: "selinux@vger.kernel.org" <selinux@vger.kernel.org>
From: Dennis Lamm <dennis.lamm@pm.me>
Subject: [BUG] libsemanage: failed policy reload leaves the new files in /etc/selinux
Message-ID: <RzX6GChTx22x88vpi3kWYTBgzUiK_761J-b_FESeUZAdAh-EO_Slqtzi6vZ93uNVwgbgSZHi7vyM2cM8JIDjJeOoKq-8udDjdZBjuCzEowg=@pm.me>
Feedback-ID: 144620015:user:proton
X-Pm-Message-ID: e041c8241d33b8ca745767fe12077e8b0b1a63fa
X-Mailing-List: selinux@vger.kernel.org
List-Id: <selinux.vger.kernel.org>
List-Post: <mailto:selinux@vger.kernel.org>
List-Help: <mailto:selinux+help@vger.kernel.org>
List-Subscribe: <mailto:selinux+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:selinux+unsubscribe@vger.kernel.org>
List-Owner: <mailto:selinux+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable

Hi,
when the policy reload at the end of a commit fails, libsemanage rolls
the store back, but the new files stay installed under /etc/selinux.
semanage reports an error and shows the old state, while logins and the
next boot use the new one.

I hit it with secure_mode_policyload on, which refuses every load:

=C2=A0 # useradd probe
=C2=A0 # echo '(type probe_t)' > /tmp/probe.cil
=C2=A0 # semanage login --add --seuser user_u --range s0 probe
=C2=A0 # setsebool secure_mode_policyload on
=C2=A0 # semanage login --modify --seuser staff_u --range s0-s0:c0.c1023 pr=
obe; echo rc=3D$?
=C2=A0 SELinux: =C2=A0Could not load policy file /etc/selinux/targeted/poli=
cy/policy.35: =C2=A0Permission denied
=C2=A0 /sbin/load_policy: =C2=A0Can't load policy: =C2=A0Permission denied
=C2=A0 libsemanage.semanage_reload_policy: load_policy returned error code =
2. (No such file or directory).
=C2=A0 SELinux: =C2=A0Could not load policy file /etc/selinux/targeted/poli=
cy/policy.35: =C2=A0Permission denied
=C2=A0 /sbin/load_policy: =C2=A0Can't load policy: =C2=A0Permission denied
=C2=A0 libsemanage.semanage_reload_policy: load_policy returned error code =
2. (No such file or directory).
=C2=A0 FileNotFoundError: No such file or directory
=C2=A0 rc=3D1
=C2=A0 # semanage login --list | grep probe
=C2=A0 probe =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0user_u =
=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 s0 =C2=A0 =C2=A0 =C2=A0 =
=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 *
=C2=A0 # grep probe /etc/selinux/targeted/seusers
=C2=A0 probe:staff_u:s0-s0:c0.c1023

An ssh login as probe then gets staff_u. Modules behave the same way:

=C2=A0 # semodule --install=3D/tmp/probe.cil; echo rc=3D$?
=C2=A0 ...
=C2=A0 semodule: =C2=A0Failed!
=C2=A0 rc=3D1
=C2=A0 # semodule --list | grep --count --line-regexp probe
=C2=A0 0
=C2=A0 # seinfo --type probe_t /etc/selinux/targeted/policy/policy.35 | tai=
l --lines=3D1
=C2=A0 =C2=A0 =C2=A0probe_t
=C2=A0 # seinfo --type probe_t /var/lib/selinux/targeted/active/policy.kern=
 | tail --lines=3D1
=C2=A0 Types: 0

So the next boot loads probe_t, and the next rebuild from the store drops
it again.

If I read semanage_commit_sandbox() right, on a failure of
semanage_install_final_tmp() it renames the store back and calls
semanage_install_final_tmp() again, but that copies from the same final
tmp directory, which still holds the new files. That would also explain
why every load error is printed twice.

Reproduced on:

=C2=A0 RHEL 10.3, targeted: libsepol-3.11-2.el10, libselinux-3.11-2.el10,
=C2=A0 =C2=A0 libsemanage-3.11-1.el10, policycoreutils-3.11-1.el10
=C2=A0 current main (3c3bc3d) on the same host

Thanks,
Dennis
