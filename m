Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=94.130.186.121
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797616944;
	b=pDcld4v5CtbjkORT2oyj0OJukZNNFJtxJ3uY9p1n4XuCMl+LBWQl6YDGPqF5GlWmBMEd
	 mjGLT5kIi4koFc2ZMGyD+yteSbvyRyEOyR4/vtNQlDguL4cDujh/lIu4fqFPgZTKeF+JD
	 t9K8a81YVz9iQ/9US+ayA43m0H0mo9lLYc2Yu/5viPBfzLWGjeirzPoVVntuCo/5Jc+hT
	 +CMgR3lmP8KrUVmgyEZUHo6iQ0IAvL8AqO3+y9QW83ynxDNxdIaG0YyXC+Rp69+F4PQCJ
	 Z+bPb6kx+qWpo/ciOfTIyvD/ZFykQsQe6Ppa5Cp+Io3dnP3cjpyjMyEynQxuvlausHg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797616944;
	h=DMARC-Filter:Received:DKIM-Signature:DKIM-Signature:Received:
	 Received:From:To:Cc:Subject:Date:Message-ID:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=ooqo94AQllO7QyQrgWChtvWsjnh6XS85dV3R3RJNIvM=;
	b=lERHBu3zIsvCIA1u7U/q9oPlPqjcJAVeDNWcUgqTbSDyoETOby3LcxbejGrFY29IdpZi
	 4IFy9Wwzis2381gR1/Ds097dVH/AdgdZ8KoRd3i0ymuRHOidt7+HLO8bZM5QLyY7HZMNr
	 H+ZAH8wDDWxOwonf/DUwL87PLyR4SJ3RA2nfq6Tw6eIm8TTfXef4a84m2DBUIzzuH/vRf
	 3PQbUXY3s0SiHwliL1hiUnhy3kb7wBdeLAuGeTSKKVLXGSPIbiwGO8vMomzN56OKi1O/u
	 ubmR0wm7IeIaVlhNFo+I9fMiKzsHuN/HULvurJnTOkJrMklVYwUTK7RDS2JYM31o4HQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=hardeman.nu;
	spf=pass smtp.mailfrom=hardeman.nu;
	arc=none smtp.remote-ip=94.130.186.121
Received: from thor.hardeman.nu (thor.hardeman.nu [94.130.186.121])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6CD7F606A32E
	for <selinux@vger.kernel.org>; Fri, 18 Dec 2026 18:02:21 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6CD7F606A32E
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=hardeman.nu
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=hardeman.nu
Received: from thor.hardeman.nu (thor.hardeman.nu [IPv6:fd27:2a41:8fcb:2::f])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (2048 bits) server-digest SHA256
	 client-signature ECDSA (secp384r1) client-digest SHA384)
	(Client CN "thor.hardeman.nu", Issuer "Hardeman Internal Mail Relay CA" (verified OK))
	(Authenticated sender: nullmailer@mil.hardeman.nu)
	by thor.hardeman.nu (Postfix) with ESMTPSA id 4jrb8P3KD0zFpbm;
	Fri, 18 Dec 2026 19:02:13 +0100 (CET)
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=hardeman.nu;
	s=202611-ed25519; t=1797616933;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding;
	bh=ooqo94AQllO7QyQrgWChtvWsjnh6XS85dV3R3RJNIvM=;
	b=K5OWSNpWx5gUj2Pl9OIXgeYE3uTOn48WhrvIYAb1paxUEpgVJmYMRm62nIAO0qQ0QG4eZP
	3IrrkIrd3Dq46YAA==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=hardeman.nu; s=202611-rsa;
	t=1797616933;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding;
	bh=ooqo94AQllO7QyQrgWChtvWsjnh6XS85dV3R3RJNIvM=;
	b=KgR4bMkpBK1E0DsSEzX5bVp8NZyW+Gsn+V4wsJNPZu3Y11/OJtjooK/hYX0ODy7MFNz8b5
	iyaeMoLexDJ+HwiCUAztTAU1w4B7zm0GGqxQ5XeTefH7nIkME5QFdGJA+1SCJ7JSpV9xsa
	txzjIo4QJDPO9E7xHJR1hV74G/NpK40DCqRQDX8YaT8TTHjunwpExz1EzK8kIo1f08xfD1
	X17hPP+H3ZsTtM7xaA4veX3K+7KlNIFxcPhjO0KebIekoME7sZ+x0TIV5VoJ0qmFeB0jdL
	IT7KTYSGrJzCqBxzl092oNqAnEyi9g4FVFTDTxRuGCandXH6xT0JxkWe0mKlgg==
Received: from mil.hardeman.nu ([fd27:2a41:8fcb:2::f])
	by thor.hardeman.nu with ESMTPSA
	id marADyV1JWtP9DUAWTs42w
	(envelope-from <david@mil.hardeman.nu>); Fri, 18 Dec 2026 19:02:13 +0100
Received: (nullmailer pid 37077 invoked by uid 2002000001);
	Fri, 18 Dec 2026 18:02:13 -0000
From: =?UTF-8?q?David=20H=C3=A4rdeman?= <david@hardeman.nu>
To: selinux@vger.kernel.org
Cc: =?UTF-8?q?David=20H=C3=A4rdeman?= <david@hardeman.nu>
Subject: [PATCH 0/2] show progress for fixfiles -M
Date: Fri, 18 Dec 2026 19:02:10 +0100
Message-ID: <20261218180213.37061-1-david@hardeman.nu>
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
a percentage when the walk starts at a mount root, patch 2 prints the
file system and its position before each pass.

Tested on Debian sid: per file system percentages for ext4, the
previous count output for file systems without inode counts (sysfs,
cgroup2), and unchanged output for paths that are not mount roots.

David Härdeman (2):
  libselinux: show progress percentage when relabeling a mount root
  fixfiles: show which file system is being relabeled with -M

 libselinux/src/selinux_restorecon.c | 25 ++++++++++++++++++++++---
 policycoreutils/scripts/fixfiles    |  5 +++++
 2 files changed, 27 insertions(+), 3 deletions(-)

-- 
2.47.3

