Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.129.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796222198;
	b=1QzdGa6b4EEfHeHmfs2mFvunz6jsAZgvEIMgfXqSB3X1dnn+sxMJ8/AI6+qcTKOgDn6g
	 UHad4lqEKjPkKn3Y3cOKvfF3Jd8y+FRUZikA33J5KG6lqfuGuxpgAb9qi1R0ZFqxvU6Tk
	 ROR8bSDRVBXE/lAbqpkY1YLxRR5bkJhkA6BYAVyRkC+35HNq6SEg7w5mh9ZPg8JCzRc6o
	 y8ZjoWMT13j31bBoMuZyixYlabaDCJGBnANxBoQdyOkgZ7cHzWN0kzRdwlR57a5KM3huR
	 /Y8siUBM92/gLibU64C4GtfGYiTYtepogcLQTXisPhROWLeYHlxLX4cAAX0UbvLaGxA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796222198;
	h=DMARC-Filter:DKIM-Signature:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:Received:From:To:Cc:Subject:
	 In-Reply-To:References:Date:Message-ID:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-Scanned-By;
	bh=a4qEcAmLwcRwqUbmIe1s81ISvWOzMLphJnkohfXPGWI=;
	b=TLenuacEylhedCDV8HJIvcZVuTUUcQsznC8aVZ08xh+9r5MxYtFTiChI71ogPR3Urtit
	 UwmtZxKj56fSuQ1Nqmfl948qI09HpyLRy/tOvGTfZW1PEsIvmqGzyBkigEiyzmYlJbBjI
	 goWsEcqkBJpVjDajtE3JlL1DlSr0C5j3779DEZDCkVANOCGo8nmukg58ZkwDPJmEpU1T4
	 gr0BOPMBR8m04MUH5jxBtrc1IsbfzbqNsEKZ4teuOqLYJk6JzePnpLQ9ET6QM9jL4QDNI
	 51Zm5H/38smLZZqaplJ52HYp3y9QQFj6f/vQRa2Vo/99y+05FMCLeWRHP5C+YHqeJpw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=WcNPygZZ;
	arc=none smtp.remote-ip=170.10.129.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.129.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1EF03606A322
	for <selinux@vger.kernel.org>; Wed,  2 Dec 2026 14:36:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1EF03606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=WcNPygZZ
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1796222197;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=a4qEcAmLwcRwqUbmIe1s81ISvWOzMLphJnkohfXPGWI=;
	b=WcNPygZZ2WENWeoARNLSFrhSc2qMZoYozrYCHia94zJitjw4hOx4qKeJpdoFpt87r5KLAS
	4xzXnNLvocMT+wH2IA7MYXVFKvDy/F+TKwvP8EM8a1gbazqyXBUFrfB5d/mvjsMTk/gnmJ
	RMWKkZ4EXm20KGgMMUgQqFNUFrNadiY=
Received: from mx-prod-mc-06.mail-002.prod.us-west-2.aws.redhat.com
 (ec2-35-165-154-97.us-west-2.compute.amazonaws.com [35.165.154.97]) by
 relay.mimecast.com with ESMTP with STARTTLS (version=TLSv1.3,
 cipher=TLS_AES_256_GCM_SHA384) id us-mta-449-2_VJyCk1PQy59vkAZQlyhw-1; Wed,
 2 Dec 2026 14:36:29 +0000
X-MC-Unique: 2_VJyCk1PQy59vkAZQlyhw-1
X-Mimecast-MFC-AGG-ID: 2_VJyCk1PQy59vkAZQlyhw_1796222188
Received: from mx-prod-int-06.mail-002.prod.us-west-2.aws.redhat.com (mx-prod-int-06.mail-002.prod.us-west-2.aws.redhat.com [10.30.177.93])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by mx-prod-mc-06.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTPS id CFB05183B4FB;
	Wed,  2 Dec 2026 14:36:27 +0000 (UTC)
Received: from plautrba-thinkpadp16vgen1.rmtcz.csb (headnet04.pony-001.prod.iad2.dc.redhat.com [10.2.32.116])
	by mx-prod-int-06.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTPS id 00A6B1801438;
	Wed,  2 Dec 2026 14:36:24 +0000 (UTC)
From: Petr Lautrbach <lautrbach@redhat.com>
To: Stephen Smalley <stephen.smalley.work@gmail.com>
Cc: selinux@vger.kernel.org, Cathy Hu <cahu@suse.de>, Jason Zaman
 <jason@perfinion.com>, Russell Coker <russell@coker.com.au>, =?utf-8?Q?Th?=
 =?utf-8?Q?i=C3=A9baud?=
 Weksteen <tweek@google.com>, Paul Moore <paul@paul-moore.com>
Subject: Re: [PATCH] scripts/release: Use "v" prefix for main release tag
In-Reply-To: <CAEjxPJ5=wgZP1gLDYzjzhSXreN-uRkPxag_WPD+ww56dOHCojQ@mail.gmail.com>
References: <20261124125825.904308-1-lautrbach@redhat.com>
 <CAEjxPJ6r0ZHUwG1Rqkp+XtY525uj1LDvD0KM=tZFkJnfHB_W1Q@mail.gmail.com>
 <pjdtskynro3.fsf@plautrba-thinkpadp16vgen1.rmtcz.csb>
 <CAEjxPJ5=wgZP1gLDYzjzhSXreN-uRkPxag_WPD+ww56dOHCojQ@mail.gmail.com>
Date: Wed, 02 Dec 2026 15:36:22 +0100
Message-ID: <pjdh5gvoil5.fsf@plautrba-thinkpadp16vgen1.rmtcz.csb>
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
X-Scanned-By: MIMEDefang 3.4.1 on 10.30.177.93

Stephen Smalley <stephen.smalley.work@gmail.com> writes:

> On Mon, Nov 30, 2026 at 12:41=E2=80=AFPM Petr Lautrbach <lautrbach@redhat=
.com> wrote:
>>
>> Stephen Smalley <stephen.smalley.work@gmail.com> writes:
>>
>> > On Tue, Nov 24, 2026 at 7:59=E2=80=AFAM Petr Lautrbach <lautrbach@redh=
at.com> wrote:
>> >>
>> >> With this change, the new release tags will be prefixed with "v" - "v=
3.12". This
>> >> allows us to use later release branch "3.12" if there's a demand to b=
ackport
>> >> some important fixes and do a fast release, see
>> >> https://github.com/SELinuxProject/selinux/wiki/Release-Process
>> >>
>> >> Signed-off-by: Petr Lautrbach <lautrbach@redhat.com>
>> >
>> > I have no strong feelings either way, but is there a reason why you
>> > chose to distinguish RELEASE from RELEASE_TAG and will that cause any
>> > issues for anyone?
>> > Otherwise,
>> > Acked-by: Stephen Smalley <stephen.smalley.work@gmail.com>
>>
>> Using RELEASE_TAG=3D"v$RELEASE" is a common practice also used in kernel.
>>
>> It would allow us to create "$RELEASE" (or "selinux-$RELEASE") branches
>> when it's necessary to create an async/security release like 3.12.1 with
>> only some backports/fixes, i.e.
>>
>> $ git checkout -b 3.12 v3.12
>>
>> # backport/apply necessary fixes
>>
>> $ RELEASE=3D3.12.1
>> $ find . -name VERSION | xargs sed -i "s/.*/$RELEASE/"
>> $ find . -name setup.py | xargs sed -i "s/\(version *=3D *\)\".*\"/\1\"$=
RELEASE\"/"
>> $ find . -name pyproject.toml | xargs sed -i "s/\(version *=3D *\)\".*\"=
/\1\"$RELEASE\"/"
>> $ git commit -s -S -m "Update VERSIONs to $RELEASE for release."
>>
>> I expect this change will be part of release notes and there's no change
>> in release tarballs.
>
> Ok, thanks for explaining - feel free to merge at will.

Merged

