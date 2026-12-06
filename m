Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.67.36.66
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796597190;
	b=tRmcjDx6y0EZ4gB2baPQroPSfANIs9VKQ64epoW/1JCE/q9S/z5Y4dgaFvwuXJ/0FWTO
	 7YUvrmAr6JEhqP9KaB7vXWNBh7TI5WvQnly5INro1un8Azd30Fp0+i+ktxEKcrszI6tv2
	 8jguwjIEr47bhXyg/9pAYCFVLjb63i4pgmTlAeTd09Blp8L4BaOhnlhIWJu1o5DAnPBdJ
	 NppKCAC5Yb5GQ9WwfLW+QwtWoHnAKC8nuiKXoQB5svb8hSwHnO7Ce9iq11v41CppYmsYC
	 OV9X5nYYKxnIFSeGdZvxl5399Ii1Jp+lpcpuLYrWyFyGiUWSAaemAbZPRH6YssYhibQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796597190;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Mime-Version:
	 Content-Transfer-Encoding:Content-Type:Date:Message-Id:Subject:From:
	 To:Cc:References:In-Reply-To;
	bh=8ColBNLT6sYQeVgpLYdZ5RpliQZjMQddAs5KGruRCjU=;
	b=RyZi6qVNdO7u/N+UMPkrGUzLgcs+M9wf0gxMIGHeOmU9DwTtrSuln5CC0qnc4sXYDoEi
	 0FedPICT020rp6wZdH1oGRQNWxSiVZndbi+EE3oaBV9k8LriWEGwnXWHzQgKaZtTk60Wb
	 BR/xfH6IA0gMrE4R+mSpU7GvFIoItB39aHygDUnVX5LugzmRv9yxyaQhgV4jGFjQ2yCJs
	 S9JA/s6mZZHQzdUc9UNU72TBTtsl562+Di2BJJ3Z/Wmy8F8YyZb/vdMwZNuR5qz6vnf4f
	 W3ZXq2PS+NaXOxMV9yzq8sxfQ1IKfFIuZrxFK8HrJ1i61tMBp4C8+bnhfHozc4mvsfQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=posteo.uk;
	spf=pass smtp.mailfrom=posteo.uk;
	dkim=pass header.d=posteo.uk header.i=@posteo.uk header.a=rsa-sha256 header.s=1984.8680eb header.b=lofcQX50;
	arc=none smtp.remote-ip=185.67.36.66
Received: from mout02.posteo.de (mout02.posteo.de [185.67.36.66])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5E86D606A321
	for <selinux@vger.kernel.org>; Sun,  6 Dec 2026 22:46:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5E86D606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=posteo.uk
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=posteo.uk
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=posteo.uk header.i=@posteo.uk header.a=rsa-sha256 header.s=1984.8680eb header.b=lofcQX50
Received: from submission (posteo.de [185.67.36.169]) 
	by mout02.posteo.de (Postfix) with ESMTPS id D58E6240101
	for <selinux@vger.kernel.org>; Sun,  6 Dec 2026 23:46:26 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=posteo.uk;
	s=1984.8680eb; t=1796597186;
	bh=8ColBNLT6sYQeVgpLYdZ5RpliQZjMQddAs5KGruRCjU=;
	h=Mime-Version:Content-Transfer-Encoding:Content-Type:Date:
	 Message-Id:Subject:From:To:Cc:From;
	b=lofcQX50tT0fTXJrTk/UqAZ1DR90PuIgxPhWh3uc6IxsegcUoOdlJdrSez52REpfr
	 afXA2e79AZvqNxv2KqOhix/Os2hVIiY1Dh9fRh99JtELlIo4UaxNg9BpH+vwmC4xUr
	 JvevzqrWoKAM1vFZU+usjMZIzuUVrpyiGOYDHYujd+GHlrJQnnj/PbftbUF3Lrusjh
	 bMqX1UJ6ua7vE0+weIdmUo+JdjXZ7tzyPodbThTQ+vNTW7bVlXjvtcWGuYfwOT2vhs
	 7aN8lv3kAaGx+QoJXNatXctVBEXL/x9WE+MjaA/GTCqHKoyl29l/Ixylvnigmvhn85
	 5A5g2Vm4Vw84A==
Received: from customer (localhost [127.0.0.1])
	by submission (posteo.de) with ESMTPSA id 4jjL1t1PK0z6v11;
	Sun,  6 Dec 2026 23:46:26 +0100 (CET)
X-Mailing-List: selinux@vger.kernel.org
List-Id: <selinux.vger.kernel.org>
List-Post: <mailto:selinux@vger.kernel.org>
List-Help: <mailto:selinux+help@vger.kernel.org>
List-Subscribe: <mailto:selinux+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:selinux+unsubscribe@vger.kernel.org>
List-Owner: <mailto:selinux+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
Content-Transfer-Encoding: quoted-printable
Content-Type: text/plain; charset=UTF-8
Date: Sun, 06 Dec 2026 22:46:26 +0000
Message-Id: <DNE0JT74HVON.22EH58BTIE6MM@posteo.uk>
Subject: Re: alternative to audit2* and semanage without Python?
From: "Rahul Sandhu" <nvraxn@posteo.uk>
To: =?utf-8?q?Mat=C4=9Bj_Cepl?= <mcepl@cepl.eu>, "Stephen Smalley"
 <stephen.smalley.work@gmail.com>
Cc: <selinux@vger.kernel.org>
References: <DNC591KC2LXD.29NDLC15TCZKL@cepl.eu>
 <CAEjxPJ7+C6Bz4mMno0fVk86VC2464go_-gvhR9V87owfk5begw@mail.gmail.com>
 <DNDX2L5DEQLC.1RDLG10J9WJGK@cepl.eu>
In-Reply-To: <DNDX2L5DEQLC.1RDLG10J9WJGK@cepl.eu>

Hi Mat=C4=9Bj,

On Sun Dec 6, 2026 at 8:02 PM GMT, Mat=C4=9Bj Cepl wrote:
> On Fri Dec 4, 2026 at 7:26 PM CET, Stephen Smalley wrote:
>> On a production system with a static policy (e.g. any policy
>> customization done off-line and then pushed to the system already
>> fully compiled/configured), I'm not sure you need any of the selinux
>> python utilities.
>
> I understand the point, but this is an desktop system, which is
> slightly different from your usual Ansible-controlled one of
> thousand servers in a rack stand.

At that point, I would question the utility of attempting to eliminate
python?  On my system, the entire python toolchain only takes up ~200M.

My biggest concern is with the potential for regressions, especially as
semodule is used in a lot of scripting, etc already.  I had a look at
the link you posted on the ML and to be honest I have serious quality
concerns.

The diff overall is pretty huge (10,000 lines) and appears to be mostly
LLM generated.  It seems to be an LLM attempt to "reimplement" half of
python (more on this in a minute) instead of attempting to seriously
architect a new maintainable codebase.  There are... incredibly strange
modules, such as pyexc, pyio, pyfmt that just really make no sense at
all.  It comes across as an attempt to "directly translate" semantics
of python into a language with an _entirely_ different type system, std
library, general API design and conventions, etc.

Then, there's the problem of regressions in platform support.  Indeed,
golang is less portable than Python, and we run the risk of needing to
drop support for platforms we currently have no issues with... so that
the python interpreter can be avoided?  I'm not really sure I see the
upside.

Overall, I'm not personally against a "rewrite" (but in my opinion the
scope and nature of semanage and its semantics demand a more precise
effort than LLM conversion) of some of the existing tooling, but even
using golang instead off C is frankly incredibly questionable to me.
Not that I'm married to C (indeed, a great many critisms I'd levy on C
are... very much applicable to golang imho), but that we're adding in
not only a _whole_ new dependency for downstreams that risks dropping
targets, we _also_ now have a huge set of bindings to maintain.  I had
a look at the patch and a large portion also seems to be FFI wrappers,
something which again would need careful consideration to implement and
maintain properly.

> Best,
>
> Mat=C4=9Bj

--=20
Rahul Sandhu
