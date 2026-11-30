Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.46
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796054034;
	b=s3X4fSnqIPAamWaGqbw8++W4DzUGgvKlrwgF3ae2bDe1eeBokOTxUVpqG9pgLfthdz7E
	 YaTXzcUwzFqk5zC/+qUisaRCkZieTYzquiw2tnjm0JUZnmDWcG1st60xdyHZLq5gOdC3+
	 SAtc1YVkdK7DSSSotrz3KVkab5p48YXTOnKrdxK8WLQFPGde19E2zQCkByIW0QQNZixCQ
	 fJFsOFvKThqICSbS7S4FH2PHRweGYrh0P4fYf3T2CXv1+KaaMC85JLm0z0ZmMLPQmQPts
	 8CKTcwTPR41HwePhwIqLzy0vOldkwr6H5a9bXveF8R8Q2rjSaP21SxgxrJKflvDYeSw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796054034;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:MIME-Version:References:
	 In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type:Content-Transfer-Encoding;
	bh=xqmf54COGzY6vVNlfg8dvrFf/IeDIyJIVmTUdrvsbss=;
	b=HT/6F/y1h5TqaU7b3DLROyXdQ9D71Le8Axrv1pVZIz0q4QmShtNUKZAD4CV55anuw1E2
	 7CkDyCj51mbGT87HKvr4suzxFMn3MPQwS6kWYyTFFJPeHTPSej/01f8JYSAX4MUznQOBu
	 qeEaD4BvEVOTynGL6VCtRT4xUSlWk/VzR7TUPL3YxLwO9/WK9pBD2o3HzQzoO3hMLn9E0
	 YQkJiSIBfC4eXa8ynnZYFCmQsjLgjtpQR05FkhImttpNe/UQxq6kAiHXfdoqhoiHQk1bl
	 NQmfjm0ohejiFv8aJGqYZzn/MhN+ApFAa7M6v+8ydrMJnCNAxkmXuC3XpOimsth5c9Q==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Zx07wXMq;
	arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.46
Received: from mail-yx1-f46.google.com (mail-yx1-f46.google.com [74.125.224.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 90C4A606A336
	for <selinux@vger.kernel.org>; Mon, 30 Nov 2026 15:53:54 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 90C4A606A336
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Zx07wXMq
Received: by mail-yx1-f46.google.com with SMTP id 956f58d0204a3-67db8985419so89337d50.1
        for <selinux@vger.kernel.org>; Mon, 30 Nov 2026 07:53:54 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796054034; cv=none;
        d=google.com; s=arc-20260327;
        b=aP9AF+WCw7w2ONmylEmh5TWGwMW/zQ+swDZiGuPZt0sy6mJQ2U/tK0/zHqDEsAnidI
         VG8rNz3HCK6FUKMxONxtK1oUIMtckMBRwyviNzTpnulDl9idvewqvxzqnZuFxvRl+yPc
         QCzCJOE50dT/CSdPlaI1IZNmersyvqGYPwqJCwyLgycH+2Qs6/Bd0WSEaJ1/Ma9SQfwD
         e8l0ASVnnZxD9ws9KXY/QQAYUqCTOEtd9Tyenh0qreebVsay4+ltkqjF5zQkr+rx0d0h
         +j1x4ZWAIuSlnFllI4UUQ8+ZFM//mRR6CE1m8UrQ9DgBanbjrjVmVeV9dNZfCgvhB9Mz
         uRmA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=xqmf54COGzY6vVNlfg8dvrFf/IeDIyJIVmTUdrvsbss=;
        fh=ZDyp14Ycf2RNIEBIcypLLrGd++ls5cl0e959am7bMPQ=;
        b=bj8OSXCuqefPRgh5Lh5+L96y4G9Ggs9KZjb1yuALoQmsNIQYvDNAW+bDGveCW6ibuu
         z6GiVB70aTesMFEjPZIA/+4GF88FBDvzzb3yUBBED0RK537L+irt2LRnrRsfHZq3wVl7
         54MPVJJ/Gk9yzT2XddLmV4Srkwyp49bEilgFmR1xAe00LxT+XKnCUteSbu9JJghUU3P/
         XjgeN6u6/9hc2dT1IGlI6tpv/7WDC6+PQ7DDbEO4MMLOCdhqSM2c025BD1mBqZKEa7ti
         fPX2Sw8u0rLbgnw16clQwVmS2s215hg3O8gKAHv6DFF2CJPEaf95ggFZXyBO5cClYfA6
         svsg==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796054034; x=1796658834; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=xqmf54COGzY6vVNlfg8dvrFf/IeDIyJIVmTUdrvsbss=;
        b=Zx07wXMqUk4T/MONevIgi4d7/C1x7Cwg7WBdRM01O3HXucjtnI4SiP8EGh6WNYu28P
         MRG7uFlNV61ImQ1oVmt7G6S2tMRkYFsFWg4aAqKQkra6T7ezEQix501TbhqQfAhl0O3V
         7VrJCtnjZdUs8RBr0MAImaiWpwvaMzm75XdvI8jw9bKB+AoIVO0204IQea58aU6VJ1Ku
         hx12xRM9hEDy2XDelVEMGa6RjyNTEm80ehPaHmJA9kB1JBMcNJ+3lzSGtLCDomEvuFp6
         aBITiNWXkt/n/C1runsMACgMcw2TwgB8Y/AkjP2jMWlNOoonUdWolFpElTX1kpXMNcen
         xfVg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796054034; x=1796658834;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=xqmf54COGzY6vVNlfg8dvrFf/IeDIyJIVmTUdrvsbss=;
        b=A4ENELpPkaw5K3ZNUbvWtWHqyu6cCqMhkc0M8SlZ6bVGsgNVeDvkeKMNVwfIpZZTlK
         IHQejheVtXLcTi75IwM5ZuP/NnIUlqBov8Rce3vOqzqf2XpIUWlGR1ZWkpEdmgtA0hpL
         JucFXC84TzvzfQ6QZUHbcBBfiWtl4BOllnAG+9CgfV8rOlpIAWQRABMEkrd8ukbHC88b
         cUNCJEsP8wvVaBW3w7WYOIL5qhWM0I4hVsxCiRiZ6l6qrVMP2oaR30dksibb9fDzGGm2
         NLUnnLiU1nYLRepDnuOuMejYghThA8wF+yRugKnrrP7Exq9s4T1guqVskQkrCEI1kRkc
         YBJA==
X-Gm-Message-State: APuU4Z8NTW/FIeWqnMwBKrGyASQIK9NO2ijirEfMh7xK7NJsaYXyjD8m
	T9jkf2CFCE/01Uk3rVBzZlgZCw4OtsetYIZZl8QetT0GNgvR+jh5PnpSWUbimglYoYDHX/f2ktF
	A7gkldlh5M1v1oTyI5/EAPXUuBtt7vPXWDtZ4
X-Gm-Gg: AZFdTZfDpd6/QjlUWhNOLoXD02vo2bMHIcCVOcwqT7c1f62NqJO7Jp1Z1kLPKAnEG+X
	9ScbPpItjm7+YhR6/vsckJendXcdxKdDNmD8bWRNNpa0MoktI8hxbqvsoIr6B6/So0S1fMDNrj9
	dbZUb1X4UAxpiO9Udr7kn+kZcFBbZuVCWza6mXYX9DlJaKA26n63mzdK5LG9YvKFtkCCBsJh/PL
	vWe79O40t8i1d43NJDT2aRfHrnVUFTAH4DEpoUkZ2oCy4sU8TIanhkqM5bGsduKwlUojRqRQosw
	i7+gQriS0YOQwkcHdkwtPO9/nB83pqOdXgazz/ycJf9PTJyu3uQ9vfSJBAqk7pHMEfu+YHNtj8C
	b79rver4kxaYskhU3CiOT0wm/lMkfj7ouqyYe9MaCS6ZFf/qEBtgeM90viu+BiYbQtaPJhpP2Ol
	qeH68fj85mBvBC8Q2esBXo4+6Sm3KZct+Yag0LkceOSaBdRIpF8zL2P6n6Xw==
X-Received: by 2002:a05:690e:484f:b0:67b:ea15:ece8 with SMTP id
 956f58d0204a3-67df450231emr9364745d50.101.1796054033619; Mon, 30 Nov 2026
 07:53:53 -0800 (PST)
X-Mailing-List: selinux@vger.kernel.org
List-Id: <selinux.vger.kernel.org>
List-Post: <mailto:selinux@vger.kernel.org>
List-Help: <mailto:selinux+help@vger.kernel.org>
List-Subscribe: <mailto:selinux+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:selinux+unsubscribe@vger.kernel.org>
List-Owner: <mailto:selinux+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261124125825.904308-1-lautrbach@redhat.com>
In-Reply-To: <20261124125825.904308-1-lautrbach@redhat.com>
From: Stephen Smalley <stephen.smalley.work@gmail.com>
Date: Mon, 30 Nov 2026 10:53:43 -0500
X-Gm-Features: Aa3M54pb1Qd9XIev6WHOaIk2PMhZZHUfwtBlMYAXX3W68ffVOc1ApXIXXfpAxjY
Message-ID: <CAEjxPJ6r0ZHUwG1Rqkp+XtY525uj1LDvD0KM=tZFkJnfHB_W1Q@mail.gmail.com>
Subject: Re: [PATCH] scripts/release: Use "v" prefix for main release tag
To: Petr Lautrbach <lautrbach@redhat.com>
Cc: selinux@vger.kernel.org, Cathy Hu <cahu@suse.de>, 
	Jason Zaman <jason@perfinion.com>, Russell Coker <russell@coker.com.au>, 
	=?UTF-8?Q?Thi=C3=A9baud_Weksteen?= <tweek@google.com>, 
	Paul Moore <paul@paul-moore.com>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Tue, Nov 24, 2026 at 7:59=E2=80=AFAM Petr Lautrbach <lautrbach@redhat.co=
m> wrote:
>
> With this change, the new release tags will be prefixed with "v" - "v3.12=
". This
> allows us to use later release branch "3.12" if there's a demand to backp=
ort
> some important fixes and do a fast release, see
> https://github.com/SELinuxProject/selinux/wiki/Release-Process
>
> Signed-off-by: Petr Lautrbach <lautrbach@redhat.com>

I have no strong feelings either way, but is there a reason why you
chose to distinguish RELEASE from RELEASE_TAG and will that cause any
issues for anyone?
Otherwise,
Acked-by: Stephen Smalley <stephen.smalley.work@gmail.com>

> ---
>  scripts/release | 29 +++++++++++++++--------------
>  1 file changed, 15 insertions(+), 14 deletions(-)
>
> diff --git a/scripts/release b/scripts/release
> index 94125a7acd0d..3549da9209d3 100755
> --- a/scripts/release
> +++ b/scripts/release
> @@ -12,8 +12,9 @@ if ! [ -d "$WIKIDIR" ]; then
>         git clone git@github.com:SELinuxProject/selinux.wiki.git "$WIKIDI=
R"
>  fi
>
> -RELEASE_TAG=3D"$(cat VERSION)"
> -DEST=3D"releases/$RELEASE_TAG"
> +RELEASE=3D"$(cat VERSION)"
> +RELEASE_TAG=3D"v$RELEASE"
> +DEST=3D"releases/$RELEASE"
>  DIRS=3D(
>         checkpolicy
>         libselinux
> @@ -31,9 +32,9 @@ DIRS=3D(
>  )
>
>  if git rev-parse "$RELEASE_TAG" &> /dev/null ; then
> -       echo "Warning: tag $RELEASE_TAG already exists"
> +       echo "Warning: tag v$RELEASE_TAG already exists"
>  else
> -       git tag -a "$RELEASE_TAG" -m "Release $RELEASE_TAG"
> +       git tag -a "$RELEASE_TAG" -m "Release $RELEASE"
>  fi
>
>  rm -rf "$DEST"
> @@ -52,22 +53,22 @@ for COMPONENT in "${DIRS[@]}"; do
>         gpg -b -a "$DEST/$TAG.tar.gz"
>  done
>
> -git archive -o "$DEST/selinux-${RELEASE_TAG}.tar.gz" --prefix=3D"selinux=
-${RELEASE_TAG}/" "${RELEASE_TAG}"
> -gpg -b -a "$DEST/selinux-${RELEASE_TAG}.tar.gz"
> +git archive -o "$DEST/selinux-${RELEASE}.tar.gz" --prefix=3D"selinux-${R=
ELEASE}/" "${RELEASE_TAG}"
> +gpg -b -a "$DEST/selinux-${RELEASE}.tar.gz"
>
>  echo "Add the following to the $WIKIDIR/Releases.md wiki page:"
>
>  echo ""
>
> -echo "## Release $RELEASE_TAG"
> +echo "## Release $RELEASE"
>
>  echo ""
>
> -echo "[Release Notes](https://github.com/SELinuxProject/selinux/releases=
/download/$RELEASE_TAG/RELEASE-$RELEASE_TAG.txt)"
> +echo "[Release Notes](https://github.com/SELinuxProject/selinux/releases=
/download/$RELEASE/RELEASE-$RELEASE.txt)"
>  echo ""
> -echo "[full log](https://github.com/SELinuxProject/selinux/releases/down=
load/$RELEASE_TAG/log-$RELEASE_TAG.txt)"
> +echo "[full log](https://github.com/SELinuxProject/selinux/releases/down=
load/$RELEASE/log-$RELEASE.txt)"
>  echo ""
> -echo "[short log](https://github.com/SELinuxProject/selinux/releases/dow=
nload/$RELEASE_TAG/shortlog-$RELEASE_TAG.txt)"
> +echo "[short log](https://github.com/SELinuxProject/selinux/releases/dow=
nload/$RELEASE/shortlog-$RELEASE.txt)"
>  echo ""
>
>  for COMPONENT in "${DIRS[@]}"; do
> @@ -75,7 +76,7 @@ for COMPONENT in "${DIRS[@]}"; do
>         VERS=3D"$(cat "$DIR/VERSION")"
>         TAG=3D"$COMPONENT-$VERS"
>         tarball=3D"$TAG.tar.gz"
> -       echo -n "[$tarball](https://github.com/SELinuxProject/selinux/rel=
eases/download/$RELEASE_TAG/$tarball) "
> +       echo -n "[$tarball](https://github.com/SELinuxProject/selinux/rel=
eases/download/$RELEASE/$tarball) "
>         sha256sum "$DEST/$tarball" | cut -d " " -f 1
>         echo ""
>  done
> @@ -84,13 +85,13 @@ echo "### Source repository snapshot"
>
>  echo ""
>
> -echo -n "[selinux-${RELEASE_TAG}.tar.gz](https://github.com/SELinuxProje=
ct/selinux/releases/download/$RELEASE_TAG/selinux-${RELEASE_TAG}.tar.gz) "
> -sha256sum "$DEST/selinux-${RELEASE_TAG}.tar.gz" | cut -d " " -f 1
> +echo -n "[selinux-${RELEASE}.tar.gz](https://github.com/SELinuxProject/s=
elinux/releases/download/$RELEASE/selinux-${RELEASE}.tar.gz) "
> +sha256sum "$DEST/selinux-${RELEASE}.tar.gz" | cut -d " " -f 1
>  echo ""
>
>  echo "And then run:"
>  echo "  cd $WIKIDIR"
> -echo "  git commit  -m \"Release $RELEASE_TAG\" -a -s"
> +echo "  git commit  -m \"Release $RELEASE\" -a -s"
>  echo "  git push"
>
>  echo ""
> --
> 2.56.1
>
>
