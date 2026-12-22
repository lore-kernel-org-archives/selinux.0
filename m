Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=94.130.186.121
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797967187;
	b=Y2Jia0hUkehPEeZSwsUG+hVGt+P9ZYqYwtBnjuKx2Nz0Y/LghPiBz+ERp6Kaj9gFnN+Q
	 Ll5CpsP9Yl2HUKe3s99KaBoihW8G2+kJT6XrgkbFpvcEwLzeYCk1vaCugMvoeqG7oYJck
	 7V6Zz6Jk4E2yg2t09TkwzDubojRpRWy6tVNFR0HrLiqxWeIue7uINV3tko6OgEGQSg3Q+
	 +4BuyGPFHUb9iiS60wLYcXJaJXJypAM7lqqHvSSkYubcgbP8+E0Yi2mWk8oRL5s5nHgLI
	 gNds5g/Fdj3w+6JrYwOkC5+gVE+kmOPCh/dXtWr50K/t3gLEm6L0YlYWXITLLW9JiWA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797967187;
	h=DMARC-Filter:Received:DKIM-Signature:DKIM-Signature:Received:
	 Received:From:To:Cc:Subject:Date:Message-ID:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=KT76w6+aT9kxOJhZS9bg74Sjg6QLXGDyK9YGYpG5Jgk=;
	b=MfmPgVIQMTDgjQecY+yO4hSszBIKRA1AnyndHAF3+gvAFd4u5U/l4eysSnqhdSZ9DIE3
	 7ohroC4D+kV49egd+0ScyyrQMVL1jrvRIkBCOaGMfxZhuJHeVyInQDugmN4vx+rrkSYt3
	 T9Q3PyGXBKwWJbJ/Gku9ChRJ2/y3HT/XsMzXdt9OI5GjV8G5eoDx2Xzzd64U6cifrOxaC
	 xKJRq2Mcn1wTRTevlyXE/sTPPhmNFRwZrxlp8w7WuKFHAH7zS6iGQEYvXSR3x+lHBpIH3
	 3zXX4F1qCEU6Y63wC32j9FkvMTtnvpwtzC+jnV8pSLx+P2AXqfh/C64CjW0vVbazbtg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=hardeman.nu;
	spf=pass smtp.mailfrom=hardeman.nu;
	arc=none smtp.remote-ip=94.130.186.121
Received: from thor.hardeman.nu (thor.hardeman.nu [94.130.186.121])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E44A8606A333
	for <selinux@vger.kernel.org>; Tue, 22 Dec 2026 19:19:45 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E44A8606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=hardeman.nu
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=hardeman.nu
Received: from thor.hardeman.nu (thor.hardeman.nu [IPv6:fd27:2a41:8fcb:2::f])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (2048 bits) server-digest SHA256
	 client-signature ECDSA (secp384r1) client-digest SHA384)
	(Client CN "thor.hardeman.nu", Issuer "Hardeman Internal Mail Relay CA" (verified OK))
	(Authenticated sender: nullmailer@mil.hardeman.nu)
	by thor.hardeman.nu (Postfix) with ESMTPSA id 4jv4gq69kSzFpbv;
	Tue, 22 Dec 2026 20:19:35 +0100 (CET)
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=hardeman.nu;
	s=202611-ed25519; t=1797967175;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding;
	bh=KT76w6+aT9kxOJhZS9bg74Sjg6QLXGDyK9YGYpG5Jgk=;
	b=yWtSVcszgY8zCbvAaEvJW+NODSQqhUZ1jjWxDXe/otasxxj6YuhKHdKYtrEmIHXZN21OQw
	xHlyCnF9zQl2RmCQ==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=hardeman.nu; s=202611-rsa;
	t=1797967175;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding;
	bh=KT76w6+aT9kxOJhZS9bg74Sjg6QLXGDyK9YGYpG5Jgk=;
	b=PSNi+yLIINal2YISjJWFZ7z4p71nOs0igWKyEP+ceFx/my/3hmK4hxLkLvc3aO79K0kSdf
	UchzQ97r3YBFYpM+q/SL0xzcsFOLvtkYxbw5BIVi4pglrxOHNcY6cv7skxDQpL3oOfx9Eg
	WFOldfbwZJAH+dJHcHQdZSIVjR6XaPwyhbYqL9h5fwOD3DCmFqGSuXuZllWSyc6yo3Dr3L
	5mQsxfaTJbZvwYIxEgku6zbQKc2za7wKZFiNqL9H41X5fkKKGlNZG1x3U6hayCLR8+ewGF
	8xby8X++cWCfy01y95oQ+uHYWcExvlj15PLaQXO6abq8Sy0VWzAXwcCvziqqcw==
Received: from mil.hardeman.nu ([fd27:2a41:8fcb:2::f])
	by thor.hardeman.nu with ESMTPSA
	id gDEjH0fNKmsASzcAWTs42w
	(envelope-from <david@mil.hardeman.nu>); Tue, 22 Dec 2026 20:19:35 +0100
Received: (nullmailer pid 120149 invoked by uid 2002000001);
	Tue, 22 Dec 2026 19:19:35 -0000
From: =?UTF-8?q?David=20H=C3=A4rdeman?= <david@hardeman.nu>
To: selinux@vger.kernel.org
Cc: Stephen Smalley <stephen.smalley.work@gmail.com>, =?UTF-8?q?David=20H=C3=A4rdeman?= <david@hardeman.nu>
Subject: [PATCH v3 0/3] show progress for fixfiles -M
Date: Tue, 22 Dec 2026 20:19:27 +0100
Message-ID: <20261222191930.120121-1-david@hardeman.nu>
X-Mailing-List: selinux@vger.kernel.org
List-Id: <selinux.vger.kernel.org>
List-Post: <mailto:selinux@vger.kernel.org>
List-Help: <mailto:selinux+help@vger.kernel.org>
List-Subscribe: <mailto:selinux+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:selinux+unsubscribe@vger.kernel.org>
List-Owner: <mailto:selinux+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

fixfiles -M relabels each file system through a bind mount, so setfiles
-p only shows a running file count instead of a percentage, and the
output doesn't say which file system is being relabeled. Patch 1 gives
a percentage when the walk starts at a mount root and stays on that file
system, patch 2 prints the file system and its position before each
pass, and patch 3 uses the count of each file system for a mass relabel
with setfiles as well.

Changes since v2 (thanks again to Stephen for the review):
- patch 1: reset the total together with the file count, only use the
  estimate for directories (no more "FILE 100.0%" for a bind mounted
  file), describe it as an estimate in the man pages, commit message and
  comment
- patch 2: unchanged
- patch 3: new, for "setfiles -p spec / /boot /home". It is independent
  of the use with fixfiles -M, so it can be dropped or taken later.

The final line still shows the path below the temporary directory with
fixfiles -M, like the other messages.

v2: https://lore.kernel.org/selinux/20261219135130.46115-1-david@hardeman.nu/
v1: https://lore.kernel.org/selinux/20261218180213.37061-1-david@hardeman.nu/

David Härdeman (3):
  libselinux: show progress percentage when relabeling a mount root
  fixfiles: show which file system is being relabeled with -M
  libselinux: count each file system on its own in a mass relabel

 libselinux/man/man3/selinux_restorecon.3 |  8 ++++
 libselinux/src/selinux_restorecon.c      | 55 ++++++++++++++++++++++--
 policycoreutils/scripts/fixfiles         |  5 +++
 policycoreutils/setfiles/restorecon.8    |  9 +++-
 policycoreutils/setfiles/setfiles.8      |  8 +++-
 5 files changed, 79 insertions(+), 6 deletions(-)

-- 
2.47.3

