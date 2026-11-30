Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.129.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796060473;
	b=pxZZcmcpmkynmzNEtOihDO0ERHXb0gCuFoInWk9FaaWo+wUCMxPuPVnWxJDPQ+vBVJnS
	 mpOH+d+OdcvtKqrmpHUx4JVdowqCQu2805uXMGc7oDsSGCef4zN9H3v2nmlxi9BSId1TE
	 WZvDy+IvgEyEEJGFvIgSNIodj/+Vhr2DYOUaEqdOWWbJYo1cgt1/EDhG+t1hcTiL5pUii
	 +PISZvg3zdgD5VH/qfliQuSMYq2VJr7sybe3AiUNJ+Z9Da84D0h641qHyElkEkuEUN186
	 BWi06uerbFkONUeXEi7S0Kjv65RdpsqsGXaZwFb1KSjFXvg+wSqOFhJp4qpguUsRcdw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796060473;
	h=DMARC-Filter:DKIM-Signature:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:Received:From:To:Cc:Subject:
	 In-Reply-To:References:Date:Message-ID:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-Scanned-By;
	bh=Igjp0NBG0VmLSBeFFkcpuyZdCzJw/mjUJU8yOr14Cdo=;
	b=NRxEn/sLTEJHygoAHBx9STtTsalPlpJCp21JjmSUF+W/e6xlZxEij0D9jh8fLTemqk7n
	 uG4/TtuikN0HpnW8EP+f8Iw+LyG616LoaJ2Mfs0K2/gObQbMEqOVso+/qNxp6r4I7dnDF
	 h9OBG/wLD8tIbxB3BBHAzTkqoXKuGR21jS4KBLD4DVhKyteSBjlV/Aj9Sn8YFF8aF5uMJ
	 8eFXJXQvG/iaNe8+IBSph2SzwbNAY7b58o8Pbzm6SA+QUCKIP5Eosj/dceaksJ7ESY2u6
	 PN//xsaF96YRn4X12Fr7Mp6c6+co6Gb6fROIpA9tHfJsfaOFFURrhAXJdkRt5oF+9XA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=e0TCCB3B;
	arc=none smtp.remote-ip=170.10.129.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.129.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 086BE606A31C
	for <selinux@vger.kernel.org>; Mon, 30 Nov 2026 17:41:12 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 086BE606A31C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=e0TCCB3B
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1796060471;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=Igjp0NBG0VmLSBeFFkcpuyZdCzJw/mjUJU8yOr14Cdo=;
	b=e0TCCB3BnKUR7lPYK92ZwXlVuqDHEM/FBv2CxXXMDyozG+ScofIdS+MUuUjtzM833a4rHa
	ws/n9c95E62GXtgNLLurSaKT11hfR1OiMubheyiyHKOKz3dIS8oR63uzOokRESio8UbYx1
	TO9YaCHwG4gUrgKQiiHbmHF9p/6Ze68=
Received: from mx-prod-mc-08.mail-002.prod.us-west-2.aws.redhat.com
 (ec2-35-165-154-97.us-west-2.compute.amazonaws.com [35.165.154.97]) by
 relay.mimecast.com with ESMTP with STARTTLS (version=TLSv1.3,
 cipher=TLS_AES_256_GCM_SHA384) id us-mta-279-E8msYDHtOFy3KzNP-Hocnw-1; Mon,
 30 Nov 2026 17:41:07 +0000
X-MC-Unique: E8msYDHtOFy3KzNP-Hocnw-1
X-Mimecast-MFC-AGG-ID: E8msYDHtOFy3KzNP-Hocnw_1796060466
Received: from mx-prod-int-03.mail-002.prod.us-west-2.aws.redhat.com (mx-prod-int-03.mail-002.prod.us-west-2.aws.redhat.com [10.30.177.12])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by mx-prod-mc-08.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTPS id 6EAA118002C6;
	Mon, 30 Nov 2026 17:41:05 +0000 (UTC)
Received: from plautrba-thinkpadp16vgen1.rmtcz.csb (headnet04.pony-001.prod.iad2.dc.redhat.com [10.2.32.116])
	by mx-prod-int-03.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTPS id 9F346195605C;
	Mon, 30 Nov 2026 17:41:02 +0000 (UTC)
From: Petr Lautrbach <lautrbach@redhat.com>
To: Stephen Smalley <stephen.smalley.work@gmail.com>
Cc: selinux@vger.kernel.org, Cathy Hu <cahu@suse.de>, Jason Zaman
 <jason@perfinion.com>, Russell Coker <russell@coker.com.au>, =?utf-8?Q?Th?=
 =?utf-8?Q?i=C3=A9baud?=
 Weksteen <tweek@google.com>, Paul Moore <paul@paul-moore.com>
Subject: Re: [PATCH] scripts/release: Use "v" prefix for main release tag
In-Reply-To: <CAEjxPJ6r0ZHUwG1Rqkp+XtY525uj1LDvD0KM=tZFkJnfHB_W1Q@mail.gmail.com>
References: <20261124125825.904308-1-lautrbach@redhat.com>
 <CAEjxPJ6r0ZHUwG1Rqkp+XtY525uj1LDvD0KM=tZFkJnfHB_W1Q@mail.gmail.com>
Date: Mon, 30 Nov 2026 18:41:00 +0100
Message-ID: <pjdtskynro3.fsf@plautrba-thinkpadp16vgen1.rmtcz.csb>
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
X-Scanned-By: MIMEDefang 3.0 on 10.30.177.12

Stephen Smalley <stephen.smalley.work@gmail.com> writes:

> On Tue, Nov 24, 2026 at 7:59=E2=80=AFAM Petr Lautrbach <lautrbach@redhat.=
com> wrote:
>>
>> With this change, the new release tags will be prefixed with "v" - "v3.1=
2". This
>> allows us to use later release branch "3.12" if there's a demand to back=
port
>> some important fixes and do a fast release, see
>> https://github.com/SELinuxProject/selinux/wiki/Release-Process
>>
>> Signed-off-by: Petr Lautrbach <lautrbach@redhat.com>
>
> I have no strong feelings either way, but is there a reason why you
> chose to distinguish RELEASE from RELEASE_TAG and will that cause any
> issues for anyone?
> Otherwise,
> Acked-by: Stephen Smalley <stephen.smalley.work@gmail.com>

Using RELEASE_TAG=3D"v$RELEASE" is a common practice also used in kernel.

It would allow us to create "$RELEASE" (or "selinux-$RELEASE") branches
when it's necessary to create an async/security release like 3.12.1 with
only some backports/fixes, i.e.

$ git checkout -b 3.12 v3.12=20

# backport/apply necessary fixes

$ RELEASE=3D3.12.1
$ find . -name VERSION | xargs sed -i "s/.*/$RELEASE/"
$ find . -name setup.py | xargs sed -i "s/\(version *=3D *\)\".*\"/\1\"$REL=
EASE\"/"
$ find . -name pyproject.toml | xargs sed -i "s/\(version *=3D *\)\".*\"/\1=
\"$RELEASE\"/"
$ git commit -s -S -m "Update VERSIONs to $RELEASE for release."

I expect this change will be part of release notes and there's no change
in release tarballs.


>> ---
>>  scripts/release | 29 +++++++++++++++--------------
>>  1 file changed, 15 insertions(+), 14 deletions(-)
>>
>> diff --git a/scripts/release b/scripts/release
>> index 94125a7acd0d..3549da9209d3 100755
>> --- a/scripts/release
>> +++ b/scripts/release
>> @@ -12,8 +12,9 @@ if ! [ -d "$WIKIDIR" ]; then
>>         git clone git@github.com:SELinuxProject/selinux.wiki.git "$WIKID=
IR"
>>  fi
>>
>> -RELEASE_TAG=3D"$(cat VERSION)"
>> -DEST=3D"releases/$RELEASE_TAG"
>> +RELEASE=3D"$(cat VERSION)"
>> +RELEASE_TAG=3D"v$RELEASE"
>> +DEST=3D"releases/$RELEASE"
>>  DIRS=3D(
>>         checkpolicy
>>         libselinux
>> @@ -31,9 +32,9 @@ DIRS=3D(
>>  )
>>
>>  if git rev-parse "$RELEASE_TAG" &> /dev/null ; then
>> -       echo "Warning: tag $RELEASE_TAG already exists"
>> +       echo "Warning: tag v$RELEASE_TAG already exists"
>>  else
>> -       git tag -a "$RELEASE_TAG" -m "Release $RELEASE_TAG"
>> +       git tag -a "$RELEASE_TAG" -m "Release $RELEASE"
>>  fi
>>
>>  rm -rf "$DEST"
>> @@ -52,22 +53,22 @@ for COMPONENT in "${DIRS[@]}"; do
>>         gpg -b -a "$DEST/$TAG.tar.gz"
>>  done
>>
>> -git archive -o "$DEST/selinux-${RELEASE_TAG}.tar.gz" --prefix=3D"selinu=
x-${RELEASE_TAG}/" "${RELEASE_TAG}"
>> -gpg -b -a "$DEST/selinux-${RELEASE_TAG}.tar.gz"
>> +git archive -o "$DEST/selinux-${RELEASE}.tar.gz" --prefix=3D"selinux-${=
RELEASE}/" "${RELEASE_TAG}"
>> +gpg -b -a "$DEST/selinux-${RELEASE}.tar.gz"
>>
>>  echo "Add the following to the $WIKIDIR/Releases.md wiki page:"
>>
>>  echo ""
>>
>> -echo "## Release $RELEASE_TAG"
>> +echo "## Release $RELEASE"
>>
>>  echo ""
>>
>> -echo "[Release Notes](https://github.com/SELinuxProject/selinux/release=
s/download/$RELEASE_TAG/RELEASE-$RELEASE_TAG.txt)"
>> +echo "[Release Notes](https://github.com/SELinuxProject/selinux/release=
s/download/$RELEASE/RELEASE-$RELEASE.txt)"
>>  echo ""
>> -echo "[full log](https://github.com/SELinuxProject/selinux/releases/dow=
nload/$RELEASE_TAG/log-$RELEASE_TAG.txt)"
>> +echo "[full log](https://github.com/SELinuxProject/selinux/releases/dow=
nload/$RELEASE/log-$RELEASE.txt)"
>>  echo ""
>> -echo "[short log](https://github.com/SELinuxProject/selinux/releases/do=
wnload/$RELEASE_TAG/shortlog-$RELEASE_TAG.txt)"
>> +echo "[short log](https://github.com/SELinuxProject/selinux/releases/do=
wnload/$RELEASE/shortlog-$RELEASE.txt)"
>>  echo ""
>>
>>  for COMPONENT in "${DIRS[@]}"; do
>> @@ -75,7 +76,7 @@ for COMPONENT in "${DIRS[@]}"; do
>>         VERS=3D"$(cat "$DIR/VERSION")"
>>         TAG=3D"$COMPONENT-$VERS"
>>         tarball=3D"$TAG.tar.gz"
>> -       echo -n "[$tarball](https://github.com/SELinuxProject/selinux/re=
leases/download/$RELEASE_TAG/$tarball) "
>> +       echo -n "[$tarball](https://github.com/SELinuxProject/selinux/re=
leases/download/$RELEASE/$tarball) "
>>         sha256sum "$DEST/$tarball" | cut -d " " -f 1
>>         echo ""
>>  done
>> @@ -84,13 +85,13 @@ echo "### Source repository snapshot"
>>
>>  echo ""
>>
>> -echo -n "[selinux-${RELEASE_TAG}.tar.gz](https://github.com/SELinuxProj=
ect/selinux/releases/download/$RELEASE_TAG/selinux-${RELEASE_TAG}.tar.gz) "
>> -sha256sum "$DEST/selinux-${RELEASE_TAG}.tar.gz" | cut -d " " -f 1
>> +echo -n "[selinux-${RELEASE}.tar.gz](https://github.com/SELinuxProject/=
selinux/releases/download/$RELEASE/selinux-${RELEASE}.tar.gz) "
>> +sha256sum "$DEST/selinux-${RELEASE}.tar.gz" | cut -d " " -f 1
>>  echo ""
>>
>>  echo "And then run:"
>>  echo "  cd $WIKIDIR"
>> -echo "  git commit  -m \"Release $RELEASE_TAG\" -a -s"
>> +echo "  git commit  -m \"Release $RELEASE\" -a -s"
>>  echo "  git push"
>>
>>  echo ""
>> --
>> 2.56.1
>>
>>

