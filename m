Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.51
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796060743;
	b=t4p4d6EgT7PaylKJJhlDB8hIhtP+6MHvB09iVtUptsHjseB5jLrxITlI3O4Z4SWjsSgl
	 HB3B9mUlWzvQwR51hfsChFHWGNtX8eEdKz6MyO2Jri+DQPQoz4YGklo5BpEQmND43QqUx
	 DTTfQbvQ0wl8ysHQW+f/SYWbPGYLMaoIgvNRsXd7n3ir0MBWDTvGAftAUk0jDTAR6PRuS
	 PBSiKVEuXks5jV+2V9rdYqwh2NpnbYYg7RTlSA4hmSx71KDMEyJI6EPvYT98Md2HjPY6e
	 g9gQP1npSrdhJ+MApZDjBqJcfM9TLW/g/YbCazM4yVRljGjZrz9ueOCp471EZYkjatA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796060743;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:MIME-Version:References:
	 In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type:Content-Transfer-Encoding;
	bh=AGMMniTUalnMQOnEnP5TH2mZWEPXq0CVzSTL3nuIJ7E=;
	b=WVwKxgkuAJU0kusMExzI6fFdg0eG9KJW0DAsRQaZRvS6S3ofIJZNwgvBC63C88FyHZ1b
	 6MEo8xO3TGkU4c64GrYF+wJRuTGsNhQDVxjE7jgrIPnG45eS93iMpASxykdQ2iNOEJjjN
	 89MDZTVS6fpezV2R0MzQ8nNccN2zAQjsCl/lmvvuduE9q5OTSMwJuDAVaCo9Bgsng8JHt
	 ISv5y7WpwsIIFzY92BI6dUj3QtDbyU5fCwLJH4uS+Y+Vfc6mL3J5+bkkk1b0svZhLgArV
	 YFIyMJ/iPv29oiaAfPz6wp8/7/u/jtpNhSdNVo1AzKxK0dyQTqAwLrWSI+UKwH0Rmrg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=u6RsRbYN;
	arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.51
Received: from mail-yx1-f51.google.com (mail-yx1-f51.google.com [74.125.224.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4CBAD606A320
	for <selinux@vger.kernel.org>; Mon, 30 Nov 2026 17:45:43 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4CBAD606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=u6RsRbYN
Received: by mail-yx1-f51.google.com with SMTP id 956f58d0204a3-67db23d8892so11438084d50.2
        for <selinux@vger.kernel.org>; Mon, 30 Nov 2026 09:45:43 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796060742; cv=none;
        d=google.com; s=arc-20260327;
        b=aMJgo+1rO0CRvwNJRiu4cujWQIEFuR7QLNbVQf92LOTNKXpGQYBWElNz1CWoJqiNEL
         zoa8K/+e7dBGh3eZSGWtPhpKbDM8pX0R8yakG5zHEqDwQKdwdF4NPYgepXAqvf4nWFoC
         qXSUKxM9vd9GSqkJtByixH+zDuvSuGNS581Tj8Ne+k9PvHKJETLs0o4OWIZgsbdluPCb
         34ulNAdtBh1Ciq6bdvKRqaW/x1GLoZRoOTVxuRNJtmGGLc4AtXjH0JzauJkX378nXAvc
         VLRInNXt9hADdjlQ/1gYj0pgU2c3Sz43kglu6SH/PU1qwJvpNUVj+CbVo0wooelAmLNw
         EU5A==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=AGMMniTUalnMQOnEnP5TH2mZWEPXq0CVzSTL3nuIJ7E=;
        fh=ZDyp14Ycf2RNIEBIcypLLrGd++ls5cl0e959am7bMPQ=;
        b=Wlpyz+K5n6WryfuVydB0aTarFOctusbqbQUTgFjCK2sp0wWPnVvEbw4m3mdexTB6Pn
         zV3e4Sp9moho8C6qfKvsrrBpv6/E7OJ0WRYkC9aYBBE917p13VZpcdkHojWqZpJvabiY
         JPB5sI/nLOQg1iVdIdCIBtcZvdvIOiqksFnoWFAblpKBVO5vLIx3zDE4LP9bLPtjkaFD
         uux5CmYJ5mh544VZ9WJnJn63xuSmk2/wwunJgH4m4F3Ce5VUGkpCTCEC3HxDlw8Wldqd
         Sk0vFJkJQ9gM4k2P1B0tFvOjZT63Owf0fCF+uJCWhTP8OgcLjZhj+DFlxtqP8NLxdpE0
         j3Yg==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796060742; x=1796665542; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=AGMMniTUalnMQOnEnP5TH2mZWEPXq0CVzSTL3nuIJ7E=;
        b=u6RsRbYNEj15Jvi20zFzbcyNTDWxP6LBMoXa8jpJo4sncIN89VPMmCzLxGlId+yY2k
         LO7cIx8ngYgCgoLBVscq+AJzLlJpYcvdzUi+GOotlz8bLfJ0SxJwDVeJqVMVOz1Czv0r
         +Eurm1Ggqbf8Hsavsl9mVjldNYKmeG9J6PyEJMekCchixuS5uNHb87PFJKMXYJoeT1Q3
         DkG421cVXs0NXF0WqPz5FMnfM8CpqaO6MbtNgxuhTeKiYEg9uOuznLc8Q7ACuQnDAQmQ
         AzVEgN+LVvBv8bwscFZRMSCXXRi71zBjqKh0RG4A+pF62Fzw+iJ/E9dW7JGOXotCjdP7
         NbCQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796060742; x=1796665542;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=AGMMniTUalnMQOnEnP5TH2mZWEPXq0CVzSTL3nuIJ7E=;
        b=wL2js4IvDVbCKLLy9fuselUhAylYTpEsUNPk3nvN4kVOoW0+qOFUUvvkT12a6bYi9/
         BMtFJlIjh+5UEFX7WVuf4T2iFt0nTQmZmuEwK4Ql4D+HAXxTD5jd/U2FaNDoCwvb6oA6
         Qn+HFfm6w0nsEGX9oflsbvUNN+2R2fC03ep7LFNoIjzTO63DZF3i9EIigcJ5AcgfIZSt
         CanAQbilNzJ1DWjokBd4fURe0ZJxBUt8O3dtVlm6xzndMmRNLB67dlLFuL17vwN8GhuX
         JCQfABK0d+/mQocBerVYZVhAUTLfDqUppb51nS0Sv5k68xuQ/nTd0QAzYP9e3omJWzvM
         VF/A==
X-Gm-Message-State: APuU4Z+HZVl9Yw8byBrmgc9AB41/Tkx+nHIMzy/ACp64MIZU/qcGQNJq
	wYcxoCyHi1dXpSE3uzDJRI2k19pVIJI+HTNR4Q9GpPAes3xrA+O2H2ous/UxyY4Yrtl/yT5Vqug
	tGc1Aq4iRjm1jmafREtzBR1ZXWwLrIps=
X-Gm-Gg: AZFdTZdogKR5FcnS3Q/frfd+LXQ5BgMdGjIfQgxgQ1yQvLW9X4quLeUWUIvk8amrm1p
	u6xpRaFw52T1Z/OGjGRG70l68QMXWWKDAz73MNUv8ngVoX+iXBheu0uVp13UaQn9jKlyNiWLOzP
	PXcOx+hr7LEHn7t/hZ5v+/TQ7fX/bnd3xsAtP9lGwbx677bgqGzVvzbA2pw7/1KLcldGQsfJoW9
	jkSPiyJtnJGM24u2nkA2BLGwFpi6jTq+FR6w4tM1QGoQUVUHXdVUI4oLWS6zwT4BiXdPkpB5HbQ
	781IpEE0oZFr3UlGrS5mzRmsR9AaAwRJfj7jtQ2SkVBbQhR9oL6Ycig72XGoSAQIW1qHUH/ow4c
	qv/olhu6B8baW9wRg9N1IR9lFkwUdhQGZj30vl9TTPwd9oxo33aGe7WHPQqMkkhiOXJ67oy/+vY
	/xRpZP5HQYi4zCI0oQbR/IX/PWTKHA8x0WEEqeWJbIU0k+z5UkB0nzJk68yA==
X-Received: by 2002:a05:690e:12c1:b0:67d:c4c2:1761 with SMTP id
 956f58d0204a3-67df44bf83bmr18750622d50.103.1796060742099; Mon, 30 Nov 2026
 09:45:42 -0800 (PST)
X-Mailing-List: selinux@vger.kernel.org
List-Id: <selinux.vger.kernel.org>
List-Post: <mailto:selinux@vger.kernel.org>
List-Help: <mailto:selinux+help@vger.kernel.org>
List-Subscribe: <mailto:selinux+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:selinux+unsubscribe@vger.kernel.org>
List-Owner: <mailto:selinux+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261124125825.904308-1-lautrbach@redhat.com> <CAEjxPJ6r0ZHUwG1Rqkp+XtY525uj1LDvD0KM=tZFkJnfHB_W1Q@mail.gmail.com>
 <pjdtskynro3.fsf@plautrba-thinkpadp16vgen1.rmtcz.csb>
In-Reply-To: <pjdtskynro3.fsf@plautrba-thinkpadp16vgen1.rmtcz.csb>
From: Stephen Smalley <stephen.smalley.work@gmail.com>
Date: Mon, 30 Nov 2026 12:45:31 -0500
X-Gm-Features: Aa3M54rKJvyg-hg7G4Lr1PumPBSVakosZD9RqUsstly2VfrlkW0cMNvpCO56yis
Message-ID: <CAEjxPJ5=wgZP1gLDYzjzhSXreN-uRkPxag_WPD+ww56dOHCojQ@mail.gmail.com>
Subject: Re: [PATCH] scripts/release: Use "v" prefix for main release tag
To: Petr Lautrbach <lautrbach@redhat.com>
Cc: selinux@vger.kernel.org, Cathy Hu <cahu@suse.de>, 
	Jason Zaman <jason@perfinion.com>, Russell Coker <russell@coker.com.au>, 
	=?UTF-8?Q?Thi=C3=A9baud_Weksteen?= <tweek@google.com>, 
	Paul Moore <paul@paul-moore.com>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Mon, Nov 30, 2026 at 12:41=E2=80=AFPM Petr Lautrbach <lautrbach@redhat.c=
om> wrote:
>
> Stephen Smalley <stephen.smalley.work@gmail.com> writes:
>
> > On Tue, Nov 24, 2026 at 7:59=E2=80=AFAM Petr Lautrbach <lautrbach@redha=
t.com> wrote:
> >>
> >> With this change, the new release tags will be prefixed with "v" - "v3=
.12". This
> >> allows us to use later release branch "3.12" if there's a demand to ba=
ckport
> >> some important fixes and do a fast release, see
> >> https://github.com/SELinuxProject/selinux/wiki/Release-Process
> >>
> >> Signed-off-by: Petr Lautrbach <lautrbach@redhat.com>
> >
> > I have no strong feelings either way, but is there a reason why you
> > chose to distinguish RELEASE from RELEASE_TAG and will that cause any
> > issues for anyone?
> > Otherwise,
> > Acked-by: Stephen Smalley <stephen.smalley.work@gmail.com>
>
> Using RELEASE_TAG=3D"v$RELEASE" is a common practice also used in kernel.
>
> It would allow us to create "$RELEASE" (or "selinux-$RELEASE") branches
> when it's necessary to create an async/security release like 3.12.1 with
> only some backports/fixes, i.e.
>
> $ git checkout -b 3.12 v3.12
>
> # backport/apply necessary fixes
>
> $ RELEASE=3D3.12.1
> $ find . -name VERSION | xargs sed -i "s/.*/$RELEASE/"
> $ find . -name setup.py | xargs sed -i "s/\(version *=3D *\)\".*\"/\1\"$R=
ELEASE\"/"
> $ find . -name pyproject.toml | xargs sed -i "s/\(version *=3D *\)\".*\"/=
\1\"$RELEASE\"/"
> $ git commit -s -S -m "Update VERSIONs to $RELEASE for release."
>
> I expect this change will be part of release notes and there's no change
> in release tarballs.

Ok, thanks for explaining - feel free to merge at will.
