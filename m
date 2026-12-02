Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D523B606A325
	for <u-boot@archiver.kernel.org>; Wed,  2 Dec 2026 15:21:21 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=jiAy7QfM;
	dkim=pass (1024-bit key, unprotected) header.d=konsulko.com header.i=@konsulko.com header.a=rsa-sha256 header.s=google header.b=Ii4LQ486
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id 1D1098108E;
	Wed,  2 Dec 2026 15:21:21 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id Z7CAtcdkT912; Wed,  2 Dec 2026 15:21:20 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 187858101A
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796224880;
	b=bmywYaW5HzlTAjPrMevoJj6ocxFZZs5X8tcWrn/aZ/kUe+HJgqFtkuAsH/cVdSd/Qrka
	 koFogF4NkG2UBGZTZ+feHpKktMt3j0E1zTRS1OoAN+JQHYMe/jB9VPBt/QM4Gz/wiKDjV
	 kk9KVI+wzeqZEP27+gdrIy2kAWJ6OwEpY9mOEbUvGsB8vPfc9QSSZJC/676dm2+VOBRx6
	 8E0P1gY9DstSM3thMsrEsVsSNs2unYdbROoyiC4c7ufSygTZ0rf6r75gZiWx8OOW7riqK
	 ZiF7nlHzDIPrBeDh2UV+Cbo66KlBzk0+qclp3UPN4iO2CJbaBStj9bJKYA/CP1utlng==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796224880;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Date:From:To:Cc:
	 Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To:X-Clacks-Overhead:X-BeenThere:
	 X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:Errors-To;
	bh=wU3XrpVSDkqyKyT6ry/KmCZlSHovnp82dr8zzCq+Gw8=;
	b=ixoOJ2nnLUGTvasCpCv4GdjtKY64MxllTfZpKBR70OlzYGQDIffrHq678nHE0Ifzk2Gq
	 iheJntk+513/eDqpf52L1JuR3vxl1kGa7SeOoiWNQrelYslC0tjDpMsna+sxnkKqwQIZd
	 jlCgWvTHH+dv9IyaiKE/NfTlm5cJ15dxB1R0uLagDCNPFBHwiQ1gMJT1GP8yDafkyF1HD
	 VgkL4eHpdxQBD9f8CQ3W7CUnwNI7LCkco5UAYTU6p+7KorxwZz/me3BaurEcSjkDe9wGm
	 YzL8tltJBXVCfVYhrbVzpIQoubZApJCkYxBlvWBsyYDMPOcGT+S7/erQbZrbC05H9KA==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1796224880;
	bh=wU3XrpVSDkqyKyT6ry/KmCZlSHovnp82dr8zzCq+Gw8=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=jiAy7QfMQBN8PEFdRuJN7agDE3Ed8Te8JsIaYYLuXFaZIs68hosK7sdl200xyZfdZ
	 EvAOd/EFP6uvUnkMyuo141u0ouaqG49DMkBvOCHI/WQJIv3WU0lghopAf0BIUmtG0i
	 CKaEu9ikfn2iQr2DbUXO9Ez9dOGY9GZ5nA4GlDgxfqqvX++vME4Hj0NCa9kiFWBCJr
	 iEBI385zrQkn360kjeyFnUIBYfPfYTnnJUkyAHA9XpIhLRiSPjSSTkhrpLdvKOcJpp
	 zVnQ72CjPfHSnbHj+z960dkNCGyboOnMKA25ml2Ay2CEo6YAIlptaoP3cDVw+FJCOV
	 JO1Mx4WGK50kg==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id 187858101A;
	Wed,  2 Dec 2026 15:21:20 +0000 (UTC)
Received: from smtp2.osuosl.org (smtp2.osuosl.org [IPv6:2605:bc80:3010::133])
 by lists1.osuosl.org (Postfix) with ESMTP id 7D69E3D9
 for <u-boot@lists.u-boot-project.org>; Wed,  2 Dec 2026 15:21:18 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp2.osuosl.org (Postfix) with ESMTP id 67612400E6
 for <u-boot@lists.u-boot-project.org>; Wed,  2 Dec 2026 15:21:18 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp2.osuosl.org ([127.0.0.1])
 by localhost (smtp2.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id A81fbb3K-5me for <u-boot@lists.u-boot-project.org>;
 Wed,  2 Dec 2026 15:21:17 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp2.osuosl.org 7F5FA4004D
Authentication-Results: smtp2.osuosl.org;
 arc=none smtp.remote-ip="2607:f8b0:4864:20::32b"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2607:f8b0:4864:20::32b; helo=mail-ot1-x32b.google.com;
 envelope-from=trini@konsulko.com; receiver=<UNKNOWN> 
Authentication-Results: smtp2.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=konsulko.com
Authentication-Results: smtp2.osuosl.org; dkim=pass (1024-bit key,
 unprotected) header.d=konsulko.com header.i=@konsulko.com header.a=rsa-sha256
 header.s=google header.b=Ii4LQ486
Received: from mail-ot1-x32b.google.com (mail-ot1-x32b.google.com
 [IPv6:2607:f8b0:4864:20::32b])
 by smtp2.osuosl.org (Postfix) with ESMTPS id 7F5FA4004D
 for <u-boot@lists.u-boot-project.org>; Wed,  2 Dec 2026 15:21:17 +0000 (UTC)
Received: by mail-ot1-x32b.google.com with SMTP id
 46e09a7af769-86288992de5so9458542a34.1
 for <u-boot@lists.u-boot-project.org>; Wed, 02 Dec 2026 07:21:17 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=konsulko.com; s=google; t=1796224876; x=1796829676;
 darn=lists.u-boot-project.org; 
 h=in-reply-to:content-disposition:content-type:mime-version
 :references:message-id:subject:cc:to:from:date:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=wU3XrpVSDkqyKyT6ry/KmCZlSHovnp82dr8zzCq+Gw8=;
 b=Ii4LQ4862UMokHeYl7cMySdVzYt7p8QGeG4lpHevuPI8ykSOo0cK9cE5kOlOffGr6v
 k2iR5spKHto1sV4AogGAz2C481VTz/rZcqizPD81CBJltjNqp+NuBh+vqOIaUGn2/gRH
 EqwpX7fsjPY4c7t6Ey1NfbQGXc/G+KBje3emw=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796224876; x=1796829676;
 h=in-reply-to:content-disposition:content-type:mime-version
 :references:message-id:subject:cc:to:from:date:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=wU3XrpVSDkqyKyT6ry/KmCZlSHovnp82dr8zzCq+Gw8=;
 b=SzFf6zhZbKNQ/lrYJhYOJp9tUE0QJR7BlkYNm3zoOKMn89kD1JQGoWVSwjcJYHQDTD
 tgNBXF1s/Pjsb14F2Zw4lJkhi7/CcBTBvkSOild6/0aT2XZh6lMzh8y6E8oHC8lFOVqE
 1E72Mv4eZiEPkDkGYfOKkg7I6DKRyKd50qvJlkGWRKI6aXUkYPwJfCG4vahaMjMJPRyE
 w9v7XSGsf/ypkUm090AWan8VmyhLn64B4KwslGSrB6ounHdZeHTTDMPHvf2nbcrcN8Du
 LpKEP1GoTPmSmfbKX3U3OkuFTyZSv4Ilt7i9yKAVrZZn/RuUE41Ij4z31U0q5Q5UBTso
 paSA==
X-Forwarded-Encrypted: i=1;
 AL+hErEM6pNX1iuJjB3tNYe+4xbV3lcpZl2TaGK0Tu+435pOvx4AQuoCnpwLpthBFw5hL42/fMrRTd4=@lists.u-boot-project.org
X-Gm-Message-State: APuU4Z+celBWQeZ9am83SRN1mLFZUdlc1NnJR6+yi6/cLNl/8EPJ9i7v
 0GPqUJ/uq15KbdP0mo/5R6vrbN/Bj2mCyqWbrdkkKR/RkkajgGJCuyyLEKLJYjT06vQ=
X-Gm-Gg: AZFdTZcNnw/7hTPyqyT8UYA9UuaSHeUaNxW67QlzM81B5fhcS+4lu0p2lajCHGPwZOR
 +893Dm7IMWwGpR3Z9yfXFXDo8RAuojLNRN2VElRAves677QMSG4JRp/HSrUQ9cqGvH9wJEPukBw
 fonZ6jcmG6444TmjnEanV+sTWhoh1r7nx3YJnwRBOyEyKmcLY7iDrY77XF6huDtGQoHP0Ncy5l9
 w+HHZWuCUZyqgjWPEipDCNNWNwaEV6zogrjPwSiEgvVOupksgMyetEj9fBKIfwTpxs1NXjU6cuP
 vUq5k4WJBjKxsINLn/vyPFJDV8x2urNG7G4zwR5PmKcnIYuG0+2lVaL6ZVxU4hDt4PoSy50/V4C
 jRD0qXdDo8pPPKyr22NblKTdoADHEcbO2tupqEM0uconcLf8KZMYODL8pyEllNUmp2nDbgVcApu
 BmVV3+kYlssXrl2EasosiDv29KJ0DWze+sSr0VnfUS0XSjC0hy7aiwQCzlaT7b9NAhCViY4KbbD
 msTb2feX8Es/hptgK2pCrYcCwor8uZqSoKZGQ1NuPnnD9Zlbz6cdOJLvIcdJbBGJX8eVIU6O78N
 csczX1J+F8Y9EDNqDiN70B7ygHXfKdCeQbBei3hVBmA/uL40p8xLL9cp4/gDz4DXox7B63BAXKd
 c7rHw3uruK0V1Jn1EGxao9zPwDGfQOc6XEfspmSishFZwoEv7tQLyNLS/HxeFfKTw2oa4qqYfkL
 2nqcOVrFO9zilIOytOB70wQHXqIiOs+w==
X-Received: by 2002:a05:6830:a8b:b0:862:87a3:b32 with SMTP id
 46e09a7af769-863c151cad5mr6254604a34.17.1796224876167; 
 Wed, 02 Dec 2026 07:21:16 -0800 (PST)
Received: from bill-the-cat (fixed-189-203-100-56.totalplay.net.
 [189.203.100.56]) by smtp.gmail.com with ESMTPSA id
 46e09a7af769-86392f8d28dsm13590622a34.12.2026.12.02.07.21.15
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Wed, 02 Dec 2026 07:21:15 -0800 (PST)
Date: Wed, 2 Dec 2026 09:21:11 -0600
From: Tom Rini <trini@konsulko.com>
To: Magnus Lindholm <linmag7@gmail.com>
Cc: Peter Robinson <pbrobinson@gmail.com>, u-boot@lists.u-boot-project.org
Subject: Re: Restoring SPARC32 support in U-Boot
Message-ID: <20261202152111.GY3176972@bill-the-cat>
References: <CA+=Fv5SOATeqdsfPoOSYBKByRNMoNFbTURSsMaKUTv_tHRhvbg@mail.gmail.com>
 <CALeDE9M_C=DqXOmQ92XY6HTxNP3bfEENgBUPu5f3G6uL7BBX5Q@mail.gmail.com>
 <CA+=Fv5R+CLEhK__MPHGVM=TEMTZJu06Kx6Apx_a0SpkuFPAsPA@mail.gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: multipart/signed; micalg=pgp-sha512;
 protocol="application/pgp-signature"; boundary="XZQ7cS/veBHcGjwt"
Content-Disposition: inline
In-Reply-To: <CA+=Fv5R+CLEhK__MPHGVM=TEMTZJu06Kx6Apx_a0SpkuFPAsPA@mail.gmail.com>
X-Clacks-Overhead: GNU Terry Pratchett
X-BeenThere: u-boot@lists.u-boot-project.org
X-Mailman-Version: 2.1.30
Precedence: list
List-Id: U-Boot discussion <u-boot.lists.u-boot-project.org>
List-Archive: <http://lists.u-boot-project.org/pipermail/u-boot/>
List-Post: <mailto:u-boot@lists.u-boot-project.org>
List-Help: <mailto:u-boot-request@lists.u-boot-project.org?subject=help>
List-Subscribe: <https://lists.u-boot-project.org/mailman/listinfo/u-boot>,
 <mailto:u-boot-request@lists.u-boot-project.org?subject=subscribe>
X-Spam-Status: No, score=-10.9 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,SPF_HELO_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1


--XZQ7cS/veBHcGjwt
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
Content-Transfer-Encoding: quoted-printable

On Wed, Dec 02, 2026 at 03:46:48PM +0100, Magnus Lindholm wrote:
> Hi Peter
>=20
> On Wed, Dec 2, 2026 at 3:11=E2=80=AFPM Peter Robinson <pbrobinson@gmail.c=
om> wrote:
> >
> > Hi Magnus.
> >
> >> I came across your 2017 patch removing SPARC support after the port lo=
st
> >> its maintainer. I've been working on SPARC32 Linux and have a
> >> GR-LEON4-ITX here for testing. Would you be open to bringing SPARC32
> >> back to U-Boot, starting with LEON? I'd be happy to help maintain the
> >> port and test changes on the board.
> >
> >
> > If there's a person that's prepared to be an active maintainer. The one=
 concern I would have is around upstream Linux support, what is the state i=
n Linux, is there plans to remove sparc32 [1] at all?
> >
>=20
> I'm prepared to take an active role as a maintainer. A while back
> there were some discussions
> on removing legacy sun sparc32 from the kernel (not LEON). Sun4m/d
> support remains and in
> fact there are patches in Andreas Larsson for-next branch that fixes
> several sparc32 related
> issues and even lets legacy sun boxes run modern kernels again.
>=20
> https://git.kernel.org/pub/scm/linux/kernel/git/alarsson/linux-sparc.git/=
log/?h=3Dfor-next
>=20
> >>
> >> I've put together a four-patch RFC against v2026.10. It gets a serial
> >> prompt in RAM with a polled GRLIB UART and timer. I've tested it in QE=
MU
> >> on leon3_generic so reviewers can try it without the hardware.
> >
> >
> > You would want to be testing against either the main/HEAD (2027.01-rcX)=
 or the next branch for a new architecture, at this point the earliest we c=
ould expect it to land would be for the 2027.04 release.
> >
>=20
> Thanks, rebase the patch series on the u-boot's next branch. There is no
> hurry so 2027.04 works fine for me.

This is all good to hear, thanks. Since you're not currently an active
member of the U-Boot community, an unfortunate thing I need to bring up
in this day and age is that we aren't overly LLM-friendly. And it is a
problem we get of people showing up with useful-sounding features and
patch sets but that aren't in something anyone is really using. I am
quite fine with a human hobbyist (or someone dealing with CRA type
fallout on legacy systsems!) wanting to bring this back. But I'm not
fine with LLM brought the old code up to (probably) modern standards,
can it come back in? type code.

--=20
Tom

--XZQ7cS/veBHcGjwt
Content-Type: application/pgp-signature; name="signature.asc"

-----BEGIN PGP SIGNATURE-----

iHUEABYKAB0WIQTzzqh0PWDgGS+bTHor4qD1Cr/kCgUCaxA3ZAAKCRAr4qD1Cr/k
CmDNAQCoI8BEaOy2T+7ZJmYjh2hrfYAOT0KugHM2Yq/UUyCp2QEA4gBYhWBz3GGD
/kCCzSh46xKBiDJL3xxX7Vcc1dooyQg=
=7wYR
-----END PGP SIGNATURE-----

--XZQ7cS/veBHcGjwt--
