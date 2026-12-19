Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.160.169
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797644818;
	b=jC04HxBx1kE/cf8GNLqhbAPPxoLkqi1lkiiTRstpbznAixos5seTZDxxmvFh/k61oWvS
	 RUk8vdtLzWJ8F2fUHKWIEkWpm0/ThbRV2IiDodzQrjZXaqiCO7H1yyPm6uKF1z9Jxu9tP
	 uPZZreMZYVthjtdG4mVc/vYO+CoiuY0TPk1G7FT+wcpdtNgurpozPt/9/QNcxqE0QFkke
	 SFobStUJThhfhq+2eEFpyug7we9NEwwp6yESVMRJBsF8k1Ps6M+FApRBzbFqXYxG3LQJL
	 RGhvMpjX0uAp3DF9tPZr+wrr4oRXEZiyI0DtuDmOhFLm8CrdfL5cGTWny0R4ub3eFYw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797644818;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Date:From:To:CC:
	 Subject:User-Agent:In-Reply-To:References:Message-ID:MIME-Version:
	 Content-Type:Content-Transfer-Encoding;
	bh=/8rt2E3WzOTD0/Ls0vDNhfqJNiojKvOs6S8h3gOYxqM=;
	b=FQvWEFMZKmf/3GUSS5HbJrNJsA9j/jr/mxdPf3mcdN6aqFElvy4mvE5erLG4yfAOxSx7
	 DdLMLvZmOUFDzWlKJu/8yPIi1JUUqayfZj1rUOdzcKxJ2UOdjdRSCIE1tcqwxaOQG5Gsp
	 DCnP+GAa+HZGX6bcPoXz4nbZAykNZQ6iwCc2bwUY0L3J4mfk7WpvnJsaaXIrWLgmSFnNA
	 BTEIuybF7MlfSctYK80NpRwqBPXPj1SjCGd0ayRIEu3yKRrfzYkZoj13DAgiNDdfDtfQH
	 OUZGKf8TPw4yzbfsQspfF4VpGij1tbztdBs9MX5zhd6Vga1E58NZP3Qfmvl4UH8fPLw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=IVz3JjEt;
	arc=none smtp.remote-ip=209.85.160.169
Received: from mail-qt1-f169.google.com (mail-qt1-f169.google.com [209.85.160.169])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C7CEE606A32D
	for <selinux@vger.kernel.org>; Sat, 19 Dec 2026 01:46:57 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C7CEE606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=IVz3JjEt
Received: by mail-qt1-f169.google.com with SMTP id d75a77b69052e-55fc7e8596fso30417051cf.0
        for <selinux@vger.kernel.org>; Fri, 18 Dec 2026 17:46:57 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797644817; x=1798249617; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:message-id
         :references:in-reply-to:user-agent:subject:cc:to:from:date:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=/8rt2E3WzOTD0/Ls0vDNhfqJNiojKvOs6S8h3gOYxqM=;
        b=IVz3JjEtUSuedpcTrPOW717uan7cI5zprJCggneJ15yI0bvidPlYezON4JlJ3HgsKf
         RBqJN6CaZCkKBr6oKyvvlnwaALHo+0sJfEMj+EbmFxMk2lUO3KZlP5W45vrV18piFoOP
         kOWwbC9xalXgvclY0Vf+s5KHfjLPN3Bw+aHite7BOfHs8CFlzcN6Rvd3QVCffodUeEaY
         lLH0J/buBW853Xv3X+t/zXIGLXjG1PVgUg5YPOmhhF/x77MhbdPd90UEaVdksPeUxgUH
         N9kiisHCXfkaH9xExgx+RfuTECVOnwvs8r9rKkPTUXYc31JdUe8mD6/NEXZ4JuJ68wqq
         99Bg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797644817; x=1798249617;
        h=content-transfer-encoding:content-type:mime-version:message-id
         :references:in-reply-to:user-agent:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=/8rt2E3WzOTD0/Ls0vDNhfqJNiojKvOs6S8h3gOYxqM=;
        b=GLpRPaZwzmVJvce2yB5WTs5l6LQFpaRnmTwgKt+hwLGk9vdgAsunleyaHUvmIy+NA/
         3wKzSjyHGfkS9w4rluq6HwOUcoPt/OxyXBsspWNUg/2WzflfXCSKp8PuUlOH/fRrBQ4s
         PKbgGTg+RpXkfDhstbNgEhWr8LzuSbeF9lS++PIi2CkpF1J4cAPQJNlU/9dFDuSKsuwE
         pVOZf5j09hq5wmWBx3MM82ihjFfjMRHgnmDnPk4nPdCq8WYvhvjsqQUj/LqtDMCRedOQ
         PB0KCTbHVdwNertlsolQuTrSm+8GSNGuyBlPzo5wu/qY03I6BMIspWL47xNVGZE7J9yd
         yBbg==
X-Gm-Message-State: AB4q+uGFvA0ikSsQdNi6szTP3VbF/VOooQHGjKJF5rrSuSn8CgWFguob
	5ZlTvEBdywtgIc5RYZoIYBFEvuYK/8p3p8sbUZB+yEqKd1dpcFtq2US09YEy4Q==
X-Gm-Gg: AZFdTZfNYozHGMNn5WYFiFlRiisWjtuZEAq0tJdqY1PcBLyFenBCiHtOpjhCj8PpXgg
	sg0WSIrYpyG5VH0BAXF+iwN1GI/ugQCS84ExskXpZ25VzDJHQnEhfciZIrOfxKnN9Z4Nq0Rs1PO
	JaqJAbCE8HMfCF3cSoF/S0vFXhAWp5MJ22zW+ndzLVTwFSBzx9Rv85sgynsKec7ba3otz2Xajqo
	jfyvkanG1bz66ZE53hQ/jmiVP4Jjt0VvB9VXcFrSxrAQ2LxH0sTHVhishDEIEyqSaN+jSL7/46Q
	qKBhr/OHNHccnkrIqsXvj6YrxWJGnmTdGWemqzjPpX2DuFwDvPxXTaogsCY39vEURoCa+b53Oj3
	Dr35aMfI0G6QLmat6vsaEWOTtFcNrcYSvJHiJtl374ba8RZVqQZlEb30mzndohq/tWIWWFLyr4P
	Y5NQc8M/vOatmda8yb28AO1cZ+7YUNvUdB4k8FeiJARbcRGsEw0TjrGOTPxb5Q3HodJe6ThTQP8
	g5K0vxXU1OBCPNxoeQvjwS7G9vR5E3CbSAu45MMQ3UV9JRj/BUcsITR1gLy7SXXRV1mUoel0VVE
	0Rio0Ev6Ue9qMqzebcx1pUYeT0ucp8M3Xdg+EU485EerDNIxbSSZ5xu0BhmrRH1T1aki4YO2IBf
	at/HYgeiGlJoBILQJqmTBF+DZ1LiHTTq3EcI6blP7cn6ugl+0NsvjMPbpDRrzWfLTczAw0Y95vJ
	dLcdeAh3iXKjxWdRSKgj9kVfU1yyfufZsjy+LjITTrJd/LN6CD80goA6+l5r+kTJkZhbsHUA==
X-Received: by 2002:ac8:6f1b:0:b0:560:6691:d964 with SMTP id d75a77b69052e-5606c4aed3dmr839961cf.59.1797644816699;
        Fri, 18 Dec 2026 17:46:56 -0800 (PST)
Received: from ehlo.thunderbird.net (pool-96-244-147-163.bltmmd.fios.verizon.net. [96.244.147.163])
        by smtp.gmail.com with ESMTPSA id d75a77b69052e-5606a669940sm3164871cf.16.2026.12.18.17.46.55
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Fri, 18 Dec 2026 17:46:56 -0800 (PST)
Date: Fri, 18 Dec 2026 20:46:55 -0500
From: Stephen Smalley <stephen.smalley.work@gmail.com>
To: selinux@vger.kernel.org, bsloane_git@owlcyberdefense.com
CC: Brandon Sloane <bsloane@owlcyberdefense.com>
Subject: Re: [PATCH v4 userspace 5/5] mcstrans: Support relative includes.
User-Agent: Thunderbird for Android
In-Reply-To: <20261218171945.1611-5-bsloane_git@owlcyberdefense.com>
References: <20261218171945.1611-1-bsloane_git@owlcyberdefense.com> <20261218171945.1611-5-bsloane_git@owlcyberdefense.com>
Message-ID: <77D54D28-4E6D-4630-ABB7-DA5CA4949A97@gmail.com>
X-Mailing-List: selinux@vger.kernel.org
List-Id: <selinux.vger.kernel.org>
List-Post: <mailto:selinux@vger.kernel.org>
List-Help: <mailto:selinux+help@vger.kernel.org>
List-Subscribe: <mailto:selinux+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:selinux+unsubscribe@vger.kernel.org>
List-Owner: <mailto:selinux+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: multipart/mixed;
 boundary=----64P1Z18T0URO2WD5ZK8GG10YYKR3AW
Content-Transfer-Encoding: 7bit

------64P1Z18T0URO2WD5ZK8GG10YYKR3AW
Content-Type: text/plain;
 charset=utf-8
Content-Transfer-Encoding: quoted-printable

On Fri, Dec 18, 2026 at 12:20 PM <bsloane_git@owlcyberdefense=2Ecom> wrote:
>
> From: Brandon Sloane <bsloane@owlcyberdefense=2Ecom>
>
> When parsing an setrans config file, we now attempt to resolve relative
> includes relative to the location of the current configuration file=2E

Please also say here that this changes how an existing relative Include
is read=2E Until now it was resolved against the working directory of the
process, which is / for a daemonized mcstransd, so something like
"Include=3Detc/selinux/mls/setrans=2Ed/foo=2Econf" loads today and fails w=
ith
this patch=2E I do not expect anyone to rely on that, but the description
should mention it=2E

<snip>
> +read and process the contents of the specified configuration file=2E Re=
lative paths are resolved relative to the directory of the file containing =
the include statement=2E However, if the top level   configuration file was=
 read from a fallback location (e=2Eg=2E /usr/lib/selinux/{SELINUXTYPE}/set=
rans=2Econf), its relative includes are still resolved relative to the prim=
ary location (e=2Eg=2E /etc/selinux/{SELINUXTYPE}), so a file installed in =
a fallback location should use absolute paths=2E
> +

Nits: there are three spaces in "top level   configuration", and the
added empty line is not needed (there is already one before =2ETP)=2E

<snip>
> +		int rc =3D glob(glob_pattern, GLOB_ERR, &glob_errfunc, &g);
> +		free(glob_pattern);
>  		if (rc !=3D 0) {
>  			if (rc =3D=3D GLOB_NOMATCH) {
>  				syslog(LOG_ERR,

The two messages below this still print the Include as written (tok)
rather than the pattern that was searched=2E Now that the two differ, the
pattern is the more useful one to log=2E This matters most in the fallback
case from your description=2E With setrans=2Econf only in
/usr/lib/selinux/mls and "Include=3Dsetrans=2Ed/*=2Econf" in it, I get:

  Glob error on path '/etc/selinux/mls/setrans=2Ed': No such file or direc=
tory
  /etc/selinux/mls/setrans=2Econf:3 Error searching for setrans=2Ed/*=2Eco=
nf

and when the directory exists but nothing matches, only:

  /etc/selinux/mls/setrans=2Econf:3 Could not find included file setrans=
=2Ed/*=2Econf

Something like this on top (tested):

 		int rc =3D glob(glob_pattern, GLOB_ERR, &glob_errfunc, &g);
-		free(glob_pattern);
 		if (rc !=3D 0) {
 			if (rc =3D=3D GLOB_NOMATCH) {
 				syslog(LOG_ERR,
 				       "%s:%d Could not find included file %s",
-				       state->filename, state->lineno, tok);
+				       state->filename, state->lineno,
+				       glob_pattern);
 			} else if (rc =3D=3D GLOB_NOSPACE) {
 				syslog(LOG_ERR,
 				       "process_trans: allocation error");
 			} else {
 				syslog(LOG_ERR, "%s:%d Error searching for %s",
-				       state->filename, state->lineno, tok);
+				       state->filename, state->lineno,
+				       glob_pattern);
 			}
+			free(glob_pattern);
 			globfree(&g);
 			return -1;
 		}
+		free(glob_pattern);

<snip>
> -Include=3D/etc/selinux/mls/setrans=2Ed/rel=2Econf
> -Include=3D/etc/selinux/mls/setrans=2Ed/eyes-only=2Econf
> -Include=3D/etc/selinux/mls/setrans=2Ed/constraints=2Econf
> +Include=3D=2E/setrans=2Ed/rel=2Econf
> +Include=3D=2E/setrans=2Ed/eyes-only=2Econf
> +Include=3D=2E/setrans=2Ed/constraints=2Econf

With this the nato example loads in place from share/examples/nato,
which is nice=2E The include, pipes and urcsts-via-include examples still
hard-code /etc/selinux/mls/setrans=2Ed; converting them too could be a
follow-up=2E

Otherwise this looks good to me=2E Nested relative includes resolve
against the including file, and a configuration below a directory whose
name contains glob characters loads its own includes=2E

------64P1Z18T0URO2WD5ZK8GG10YYKR3AW
Content-Type: text/plain;
 name=suggested-5of5-fixup.diff
Content-Transfer-Encoding: base64
Content-Disposition: attachment;
 filename=suggested-5of5-fixup.diff;
 size=1087

ZGlmZiAtLWdpdCBhL21jc3RyYW5zL3NyYy9tY3N0cmFucy5jIGIvbWNzdHJhbnMvc3JjL21jc3Ry
YW5zLmMKaW5kZXggNjAzMTBjYjkuLjU3MTZiMTU5IDEwMDY0NAotLS0gYS9tY3N0cmFucy9zcmMv
bWNzdHJhbnMuYworKysgYi9tY3N0cmFucy9zcmMvbWNzdHJhbnMuYwpAQCAtOTAyLDIyICs5MDIs
MjUgQEAgc3RhdGljIGludCBwcm9jZXNzX3RyYW5zKGNoYXIgKmJ1ZmZlciwgcHJvY2Vzc190cmFu
c19zdGF0ZSAqc3RhdGUpCiAJCQlyZXR1cm4gLTE7CiAJCX0KIAkJaW50IHJjID0gZ2xvYihnbG9i
X3BhdHRlcm4sIEdMT0JfRVJSLCAmZ2xvYl9lcnJmdW5jLCAmZyk7Ci0JCWZyZWUoZ2xvYl9wYXR0
ZXJuKTsKIAkJaWYgKHJjICE9IDApIHsKIAkJCWlmIChyYyA9PSBHTE9CX05PTUFUQ0gpIHsKIAkJ
CQlzeXNsb2coTE9HX0VSUiwKIAkJCQkgICAgICAgIiVzOiVkIENvdWxkIG5vdCBmaW5kIGluY2x1
ZGVkIGZpbGUgJXMiLAotCQkJCSAgICAgICBzdGF0ZS0+ZmlsZW5hbWUsIHN0YXRlLT5saW5lbm8s
IHRvayk7CisJCQkJICAgICAgIHN0YXRlLT5maWxlbmFtZSwgc3RhdGUtPmxpbmVubywKKwkJCQkg
ICAgICAgZ2xvYl9wYXR0ZXJuKTsKIAkJCX0gZWxzZSBpZiAocmMgPT0gR0xPQl9OT1NQQUNFKSB7
CiAJCQkJc3lzbG9nKExPR19FUlIsCiAJCQkJICAgICAgICJwcm9jZXNzX3RyYW5zOiBhbGxvY2F0
aW9uIGVycm9yIik7CiAJCQl9IGVsc2UgewogCQkJCXN5c2xvZyhMT0dfRVJSLCAiJXM6JWQgRXJy
b3Igc2VhcmNoaW5nIGZvciAlcyIsCi0JCQkJICAgICAgIHN0YXRlLT5maWxlbmFtZSwgc3RhdGUt
PmxpbmVubywgdG9rKTsKKwkJCQkgICAgICAgc3RhdGUtPmZpbGVuYW1lLCBzdGF0ZS0+bGluZW5v
LAorCQkJCSAgICAgICBnbG9iX3BhdHRlcm4pOwogCQkJfQorCQkJZnJlZShnbG9iX3BhdHRlcm4p
OwogCQkJZ2xvYmZyZWUoJmcpOwogCQkJcmV0dXJuIC0xOwogCQl9CisJCWZyZWUoZ2xvYl9wYXR0
ZXJuKTsKIAkJZm9yIChuID0gMDsgbiA8IGcuZ2xfcGF0aGM7IG4rKykgewogCQkJaWYgKHJlYWRf
dHJhbnNsYXRpb25zKGcuZ2xfcGF0aHZbbl0sIHN0YXRlKSA8IDApIHsKIAkJCQlnbG9iZnJlZSgm
Zyk7Cg==

------64P1Z18T0URO2WD5ZK8GG10YYKR3AW--
