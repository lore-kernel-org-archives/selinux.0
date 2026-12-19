Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=94.130.186.121
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797688298;
	b=i3ieWeALkg4rVOLZq69fAWMkA3F8ma5LfWmhO6xZGK32jgOdKLsVpwWEehrKZS7GOFNQ
	 +1AjD8swalqCakT8FxfHwtAmSuvezUYNpKR33nz/H/tu70vd7INIG2W3A+m9SYzWib944
	 Hpn4ZmJHlY5F7cstdMC83CGB+yir6kjK/wD14v1YgRGZJ7aPjNtno/nPnMw7dIb1yB6Cn
	 hhUcwhfyBQ9+Tr/eD8Jy1gjY6zgZr2Lyfib36stA1T2kIu22YFdS8sYC1eQRk2MWWyB5z
	 8Uil78xLV3lG7HtNWC1DuX5quiLPnajhM+VqyfdoJJDSOZcqbtQlIO49+yN+Dqq0TGg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797688298;
	h=DMARC-Filter:Received:DKIM-Signature:DKIM-Signature:Received:
	 Received:From:To:Cc:Subject:Date:Message-ID:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=uki2CQ7/M7gHPGD6a+3ZCBERzFgZbRZkqCgUvwIH/JM=;
	b=S61u7vYpfzgAHmew2C3q+2IamsQ42ZV9wPJOUm8g24zNj0t9kQidJDDCEUQ9Sa7jfbAq
	 h0ruLcJkQYzvl4y2du7sBmu9HA0r3lut6OJva9q2eTwq4YBhqAD5O4oxM5Z4nQNHlTr5m
	 pI1GKTS9tAQRwh1zn4rFfxB/Wl4F+cVSJKrleZhcgjmmbdHLVZrv+ih1EKIjCOx83mCdb
	 ZIAWJDvdKgFsuJAjechuTMoi3KfYuBShoU13HAxzUQ2QYSk9kGcWm7hP0V5BWzzJ5fnVW
	 rmbj128xyWweTbgoTEWi7I2mGmoGHMceYFR7vkdKsI9hSwiIYTezLqTwA6YGXBWAdRw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=hardeman.nu;
	spf=pass smtp.mailfrom=hardeman.nu;
	arc=none smtp.remote-ip=94.130.186.121
Received: from thor.hardeman.nu (thor.hardeman.nu [94.130.186.121])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 43283606A332
	for <selinux@vger.kernel.org>; Sat, 19 Dec 2026 13:51:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 43283606A332
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=hardeman.nu
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=hardeman.nu
Received: from thor.hardeman.nu (thor.hardeman.nu [IPv6:fd27:2a41:8fcb:2::f])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (2048 bits) server-digest SHA256
	 client-signature ECDSA (secp384r1) client-digest SHA384)
	(Client CN "thor.hardeman.nu", Issuer "Hardeman Internal Mail Relay CA" (verified OK))
	(Authenticated sender: nullmailer@mil.hardeman.nu)
	by thor.hardeman.nu (Postfix) with ESMTPSA id 4js5Xj2qxCzFpbx;
	Sat, 19 Dec 2026 14:51:33 +0100 (CET)
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=hardeman.nu;
	s=202611-ed25519; t=1797688293;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding;
	bh=uki2CQ7/M7gHPGD6a+3ZCBERzFgZbRZkqCgUvwIH/JM=;
	b=uZCLZi5jhFBPh4JhqqOlzYR8Z/OONNa/pJwNf7stbcUmbH2K3vzWsgqbJ7ioIf+oVgH9oW
	4UCRsrLQ3P9gS+Dw==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=hardeman.nu; s=202611-rsa;
	t=1797688293;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding;
	bh=uki2CQ7/M7gHPGD6a+3ZCBERzFgZbRZkqCgUvwIH/JM=;
	b=WlJqA+sdGJ6/iDd6girCSgtybOGbPJWKaLjWuErX3cnqLhiYgn8FH0I8tb7vpry61dxkkb
	tnOX52/3qaqSB5Xh4ylSYTmUQN0vB3VHT3Tw7O64wOpfsYMUwooYv2W+s6exFiEbUT0e41
	iXejMX7YPFDrQYVUcra58nASTIQ3d7hLHpkJu3vevJcFIJvAebw1AfSE+m9qtd3vxMxHyQ
	HD1hlaVHDeJ39NzfbJ5c6Syvwyt507iL5c1rr5tYUf+La+ku8IKaROpAZ02xCe995Dru7U
	0oKcwl3mpOyutl7NtPJyVUyJUyZSxBog5MEbATSvqXyU6mFX0zdxMGDW5uyceg==
Received: from mil.hardeman.nu ([fd27:2a41:8fcb:2::f])
	by thor.hardeman.nu with ESMTPSA
	id P9WQDeWLJmuAVTYAWTs42w
	(envelope-from <david@mil.hardeman.nu>); Sat, 19 Dec 2026 14:51:33 +0100
Received: (nullmailer pid 46131 invoked by uid 2002000001);
	Sat, 19 Dec 2026 13:51:33 -0000
From: =?UTF-8?q?David=20H=C3=A4rdeman?= <david@hardeman.nu>
To: selinux@vger.kernel.org
Cc: stephen.smalley.work@gmail.com, =?UTF-8?q?David=20H=C3=A4rdeman?= <david@hardeman.nu>
Subject: [PATCH v2 0/2] show progress for fixfiles -M
Date: Sat, 19 Dec 2026 14:51:28 +0100
Message-ID: <20261219135130.46115-1-david@hardeman.nu>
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
pass.

Changes since v1 (thanks to Stephen for the review):
- patch 1: only estimate with SELINUX_RESTORECON_XDEV, print the final
  "100.0%" line whenever a percentage was shown, take the inode counts
  from the existing fstatfs() instead of a second statvfs(), check for a
  mount root with STATX_ATTR_MOUNT_ROOT (falling back to the ".."
  comparison), state the limitations (subtree mounts, no inode counts)
  in the commit message, and update selinux_restorecon.3, setfiles.8 and
  restorecon.8
- patch 2: code unchanged, example in the commit message corrected

v1: https://lore.kernel.org/selinux/20261218180213.37061-1-david@hardeman.nu/

David Härdeman (2):
  libselinux: show progress percentage when relabeling a mount root
  fixfiles: show which file system is being relabeled with -M

 libselinux/man/man3/selinux_restorecon.3 |  8 ++++
 libselinux/src/selinux_restorecon.c      | 53 ++++++++++++++++++++++--
 policycoreutils/scripts/fixfiles         |  5 +++
 policycoreutils/setfiles/restorecon.8    |  8 +++-
 policycoreutils/setfiles/setfiles.8      |  7 +++-
 5 files changed, 75 insertions(+), 6 deletions(-)

-- 
2.47.3

