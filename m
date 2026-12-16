Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.70.43.103
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797409393;
	b=D4BqEWbQGFliKmovjroXkSOo+aWyXBNLQJ0W64nr3NwlYlsZYZ9hqRfDwmYjfqm3KIE6
	 8HXKkq6S6v5QvASweqAs4YmdlrKi4CmZk15KeubjRZwEWWtPZJs/AVDhnPG8cSulq0lI4
	 pipr5HGmnHn5jTFZ6FPYCa33/t2sBfeEPMr9p+QsKIk40v92BWWpgN9xE2IyBsBHPYpL9
	 aWSvJeoBHsXl6yOMHoyZvUdpJngay/fXIhzjoBFF/f18+UPeuPYrAuDP/PaiWUyj8w5RN
	 etVd/TociE9PIKEo3YOfQgOqtYYWMv3JdxF7WG8QUsB6v9Bia985W2OL9W2chlQwv2g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797409393;
	h=DMARC-Filter:DKIM-Signature:Date:To:From:Subject:Message-ID:
	 Feedback-ID:X-Pm-Message-ID:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=Vt9tz1/TFlQkFyyqzrZ6mIHU/Hg1b7kvHEXSYb/krmg=;
	b=juEAmfqqKZaa0CMECQN2C6DliRMXgD24WYdLSwkl6SaqaJmdJKiPSVht5qkAvnTx1UPV
	 pRGwYlzusIi4gVBgXZ2Y2lQMSOr+0+pfWR4kjrB/JEXVGcqXXuHZLkTkD4K9LzHTtudWF
	 5OiFQlh1pJgUZdv5pIzWOki5CShINoSIovZ/fwUuZkJSqHx8SApMDBH7ZHb3KTvTE8o7P
	 IffqFYD0d1eFXWfzY7MUj+cTdEHTw2VLtQF3kkh7+MZ0A8YRnv9En8BwTuWVR0ThhYigr
	 AWmEgPgK51tX/uIF18k7asVTwFgmAUHZv89F9BFhHIRWYy6NGUAshZtegm8XbVFvxgA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=pm.me;
	spf=pass smtp.mailfrom=pm.me;
	dkim=pass header.d=pm.me header.i=@pm.me header.a=rsa-sha256 header.s=protonmail3 header.b=QQ3Dzu3M;
	arc=none smtp.remote-ip=185.70.43.103
Received: from mail-43103.protonmail.ch (mail-43103.protonmail.ch [185.70.43.103])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A2569606A31F
	for <selinux@vger.kernel.org>; Wed, 16 Dec 2026 08:23:11 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A2569606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=pm.me
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=pm.me
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=pm.me header.i=@pm.me header.a=rsa-sha256 header.s=protonmail3 header.b=QQ3Dzu3M
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=pm.me;
	s=protonmail3; t=1797409389; x=1797668589;
	bh=Vt9tz1/TFlQkFyyqzrZ6mIHU/Hg1b7kvHEXSYb/krmg=;
	h=Date:To:From:Subject:Message-ID:Feedback-ID:From:To:Cc:Date:
	 Subject:Reply-To:Feedback-ID:Message-ID:BIMI-Selector;
	b=QQ3Dzu3MPdN02EfXv7r9AV0lhatMjst6Y7ZbYSHc4/SSg2Sck4EvbGWq9JuhObJtu
	 44a2da9y35ZneCXynvGPClVRbrT8rOKeNtmqZ/Nnn9jUvQilgraDQEwKvbIFL3CyL6
	 2aWDRpvYRqLpm6p+C6TlnS3/i3dt16AFj4ZYKJduTBKXqEifWtdv0KFyXZ5a4ZsPYo
	 Rg5IsnyZp1aRmPNlI7/tJ345wUSpK0yIq9nF0rRsPO90Z2EBXXYe/HfCJFhdci0V65
	 1x+09PlsJkqkGQNPcyFmePSe32kiWD4rqPAUwHvLpJlpmTfvV+qHIRt0NbGMgzvwI2
	 sttpe+zCuNBwg==
Date: Wed, 16 Dec 2026 08:23:05 +0000
To: "selinux@vger.kernel.org" <selinux@vger.kernel.org>
From: Dennis Lamm <dennis.lamm@pm.me>
Subject: [BUG] semanage import fails for a login mapping to a new user
Message-ID: <VYtPgNi_zp1Ew0SbsK-8B1xOYPFSgbAwgJM3poy-hLJiacj6bGbIMgva8HkCQ-LzL8YVqcYZ2CUqTfTTUeOOUIixBoayxXp4p2-EXjpFM1w=@pm.me>
Feedback-ID: 144620015:user:proton
X-Pm-Message-ID: 5ffd743812d0c776fb848d61cead57191dc06c6b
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

semanage import fails when a single import adds an SELinux user and a
login mapping to that user:

  # useradd probe
  # printf '%s\n' 'user -a -R user_r probe_u' 'login -a -s probe_u probe' \
      | semanage import -N
  libsemanage.dbase_llist_query: could not query record value
  OSError: [Errno 0] Error

Neither probe_u nor the mapping is there afterwards. Putting the login
line first, as semanage export does, fails the same way. Importing the
two lines one at a time works.

The error is the same as for a mapping to a user that doesn't exist, so
I guess the login check doesn't see the user added earlier in the same
transaction.

I hit this with Leapp: after a RHEL 9 to 10 upgrade it feeds the saved
semanage export to semanage import, and the login mappings to the custom
SELinux user on my test host were lost.

Reproduced on:

  Fedora rawhide, targeted: libsemanage-3.11-4.fc46, policycoreutils-3.11-2=
.fc45
  RHEL 10.3, mls: libsemanage-3.11-1.el10, policycoreutils-3.11-1.el10,
    libselinux-3.11-2.el10, libsepol-3.11-2.el10
  current main (29419cc)

Thanks,
Dennis
