Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 89F82606A32F
	for <u-boot@archiver.kernel.org>; Fri, 18 Dec 2026 18:13:51 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=SJabvjFU;
	dkim=pass (1024-bit key, unprotected) header.d=konsulko.com header.i=@konsulko.com header.a=rsa-sha256 header.s=google header.b=aA85h9cn
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id 60CBA60657;
	Fri, 18 Dec 2026 18:13:51 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 6qwtQAgu6KsI; Fri, 18 Dec 2026 18:13:50 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org A3B9A60669
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797617630;
	b=M1hS3+CYKnFHZCQHQUQo4I9mFQAvapO0U1C1hgcww2WKgk8idoRyf9GCjwXSxOtSPdVQ
	 cz2Zlm/o+s7xiJuDx5djfT2iKrhzsciUOl4qQ+a/YRQzJZLPvjVjTGAbGwZE2iv4JcWL+
	 A9YR5Wth3RnoQJo/IMVtsuws6tWlq28hsU1X3VzA+tTwcQbyc7dVPT5x+NWqkbV1o+AQs
	 dPoHrxna5AOu0rQ2gBEn9N/r+6Qp1L48/hMQRh7P3KnXx4jTfqi3hJ/Q3QAcoHLzowI3+
	 q+H4qZIl/5VI8HK0+QZmAgWU2c1b8ShPwod8rIebot5NdY0mW/gmFu/DcKDHnx+g4xA==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797617630;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Date:From:To:Cc:
	 Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To:X-Clacks-Overhead:X-BeenThere:
	 X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:Errors-To;
	bh=PaFYY3cznfn7vtdfFWV6vVEm6ishlpusfbuq1MrCeiY=;
	b=K314Mg/M3yXmphM9Di79lMMoYZLUqLBX1mEsak4Qrp6/xOKXz9G5YboOuLApTbujpO+w
	 rqI+6GlaocQACrJp5iormyt2WcH7t+zfXtxqd4lBCX7bP0F4hSCAjazJUHyrC9HShMR/o
	 bUK2w99E1Lvw6NShR5BEBY5gtggi19/PUfFDeydj+UMy29qqpzA1LzHrKf2+SaAwRsD6E
	 jVV14h78OhxJnfjeVi9uSqOPvgPCLMfyRy8URZhbCKqrxtdHnTDRMMSGvOa8otjOoNdg5
	 H3mTpmP+2TS3NjME4HlDcFIG9ZlnFJdUvJSuPn7TSEfbEoRGn4ZrcFC/DpPAeX0S3VQ==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1797617630;
	bh=PaFYY3cznfn7vtdfFWV6vVEm6ishlpusfbuq1MrCeiY=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=SJabvjFU6MriZd5klDz2hEU6tJjj5UgMfAI+95NlCuoLfSzMzHzioByj8U3rQD6o0
	 XlSxM9j7ES4zmlERKYTDsTahcS27vZBbk5D0qkE1vcuICVdpdWQYxftwJjqJw9b27V
	 V3Gs3prGLY5EBoef0Pyngq0y2hYwZnTT1KxHPwJLKOwUWVESm6FTLwYcMmhwu+0y/9
	 Dnz/HTZxCjd4hRIIUAADu8k5UhhfAt42QXGEX2+zxbcNa8moILcbSiKLT51o9vVu76
	 tneYJ1j6qrRIFLXoKKmp8hRa+/wuF8/ch8dK89gPX/vqT0FtytlxUs6E7JOo5JIKS6
	 ADJq+eZw68L2A==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id A3B9A60669;
	Fri, 18 Dec 2026 18:13:50 +0000 (UTC)
Received: from smtp2.osuosl.org (smtp2.osuosl.org [IPv6:2605:bc80:3010::133])
 by lists1.osuosl.org (Postfix) with ESMTP id EE665A58
 for <u-boot@lists.u-boot-project.org>; Fri, 18 Dec 2026 18:13:48 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp2.osuosl.org (Postfix) with ESMTP id DFB1F40124
 for <u-boot@lists.u-boot-project.org>; Fri, 18 Dec 2026 18:13:48 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp2.osuosl.org ([127.0.0.1])
 by localhost (smtp2.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id AZiIjeuh0vUv for <u-boot@lists.u-boot-project.org>;
 Fri, 18 Dec 2026 18:13:48 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp2.osuosl.org 0E8C740097
Authentication-Results: smtp2.osuosl.org;
 arc=none smtp.remote-ip="2607:f8b0:4864:31::2"
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=2607:f8b0:4864:31::2;
 helo=mail-oo2-x02.google.com; envelope-from=trini@konsulko.com;
 receiver=<UNKNOWN> 
Authentication-Results: smtp2.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=konsulko.com
Authentication-Results: smtp2.osuosl.org; dkim=pass (1024-bit key,
 unprotected) header.d=konsulko.com header.i=@konsulko.com header.a=rsa-sha256
 header.s=google header.b=aA85h9cn
Received: from mail-oo2-x02.google.com (mail-oo2-x02.google.com
 [IPv6:2607:f8b0:4864:31::2])
 by smtp2.osuosl.org (Postfix) with ESMTPS id 0E8C740097
 for <u-boot@lists.u-boot-project.org>; Fri, 18 Dec 2026 18:13:47 +0000 (UTC)
Received: by mail-oo2-x02.google.com with SMTP id
 46e09a7af769-8644159daa5so366052a34.0
 for <u-boot@lists.u-boot-project.org>; Fri, 18 Dec 2026 10:13:47 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=konsulko.com; s=google; t=1797617626; x=1798222426;
 darn=lists.u-boot-project.org; 
 h=in-reply-to:content-disposition:content-type:mime-version
 :references:message-id:subject:cc:to:from:date:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=PaFYY3cznfn7vtdfFWV6vVEm6ishlpusfbuq1MrCeiY=;
 b=aA85h9cn7AyCFFtQ+1GDM0/qpc7wRLUluVljIGZoRmtd+v8Ngqu4Q/tMFiobas0gRP
 pRGi/DkhmL9wNAB7csjVB1YU3rCMqa+4A2ZJjJZ8W0fEolMP0aq80rcKo52FxTPcB8DS
 xSh5XV5+z4uzddvn2C8oawrbyasaQ3VsTkysk=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797617626; x=1798222426;
 h=in-reply-to:content-disposition:content-type:mime-version
 :references:message-id:subject:cc:to:from:date:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=PaFYY3cznfn7vtdfFWV6vVEm6ishlpusfbuq1MrCeiY=;
 b=Jjg0J8YjBZElhHyn2zks0IPC3zdMkjgYnku5uLJfacmc4z/hzMYfhwu48aO4w8H8o+
 aSgd5NPLIlfeIQaozB7K/GjBrMi7EWArgccRKAvoo53H+FlGUKNUMKdd+ZjEwqIECs3L
 4lsGNlJZKSs57PwCYPDLcaqyqnUgqdi2yruOilmw+NXwdBnprkVF+diCW/nq4UAxs2xu
 Mk23Rs+wKAFjiTfpL1Z8lTua+SyUBE21mCW+G+lZ+clnFqw/h9vl9HsZKs86C7yAXqpV
 qe0MpuZjDo5sWM8BgFPJANQRkVA2AjWNRCUlrTwCZAShkfGqskh4u706yz4AlEM1FC4k
 zCdA==
X-Forwarded-Encrypted: i=1;
 AL+hErFU187tzuS+ow1HRNt09fTqckJaHCcvyoRuA7bXEKQ1QaPOYs+bxPUegKv5jB9s+PflqpdEPyk=@lists.u-boot-project.org
X-Gm-Message-State: AB4q+uG9rPdgLl3Z2+YWv0sb2q9R+XZIS2PMaWW4po4gw4S9T6bOtTBv
 7s/mPrszCD7u9gdPeOmZaOn/DnERLYLtSCEPjS1CVb+HIUTbpfsAmXsgsukrVWY5avs=
X-Gm-Gg: AZFdTZf/ydPnCbE0o2q1M1USej/n9uTDE2uXrSK0VkGmmxFotXeyV7HkAF/tkE5wB7c
 2CUgyuPoTBsflDZtjk6H/Ib697aXJHP5FCFfUp0pPNGc8ea5LWUDEcgCr3DxSU/rxLMT8VZ2I0v
 flagWtFNNo4u76tQvqpfEb4CG6OKXHE/8vJ8c7+FJRlZjZyZYwTTbCcfvtYDol3KF8lGrExpr8a
 x8SwZQV5tKTgQrh6RxtiCNJy0YpOPXYuAu3eECan4R0h4uW3HMBKIoLDnWHOscJU9qBbNqCW4LS
 t6H/c3Pq/jlVQnRTK3bp+UwPuT6D9ILqLRSm4ohhGo6wUQOCjjNVi+LpT472EJGgI4vRd/UJPRH
 QXrQ7UhIeugioSuG3RymPWHiOk97/70MVoY4bUjv9cy4vh/w+gKhVVRX4apkZsCeW0qlbePfgco
 nx2xFfMXSc9RvyL1ILmpha1Ci+A1o+Lk65G+VqoKemDnEwf5uPJ5t4M0xdQs3kS4WhCR+ee10kL
 M55g+fwuINBAkj+BbWOE+rDurQM6v2lyUyYjgYHNOfGP/m8cSNtvZK0oHCmUE/ciHrg2BSLU/Yi
 AULeFWCu9S7Gug3Au4jGoBNEHt2hWDrlDEki2OiHbQtLG+v5AZ3qTQWJ3PXxlfabc/+APH0/71R
 1B8Xj/bV13xr/yNqQSAr6dzj+idKKgy3TY+h4TGwgt30vJPDidVbIca5i0Lf++AGRoNhJflahzH
 AZGBqv7SgNLi/YRIAH9z6oTE0CzJorlVhnFNKNRJsogrmiqoP9o6A+
X-Received: by 2002:a05:6830:91c:b0:862:e7cf:187b with SMTP id
 46e09a7af769-866303dcd2dmr5168986a34.7.1797617626469; 
 Fri, 18 Dec 2026 10:13:46 -0800 (PST)
Received: from bill-the-cat (fixed-189-203-100-56.totalplay.net.
 [189.203.100.56]) by smtp.gmail.com with ESMTPSA id
 46e09a7af769-86630338082sm5296546a34.8.2026.12.18.10.13.45
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Fri, 18 Dec 2026 10:13:46 -0800 (PST)
Date: Fri, 18 Dec 2026 12:13:43 -0600
From: Tom Rini <trini@konsulko.com>
To: Bradley Morgan <bradley.morgan@linux.dev>
Cc: =?iso-8859-1?Q?Cl=E9ment?= Le Goffic <clegoffic@baylibre.com>,
 u-boot@lists.u-boot-project.org,
 James Hilliard <james.hilliard1@gmail.com>,
 Jerome Forissier <jerome.forissier@arm.com>,
 Johan Jonker <jbx6244@gmail.com>, Weijie Gao <weijie.gao@mediatek.com>,
 Marek Vasut <marek.vasut+renesas@mailbox.org>,
 Fiona Klute <fiona.klute@gmx.de>
Subject: Re: [PATCH v4 0/8] env: flash: Add env erase
Message-ID: <20261218181343.GT3263933@bill-the-cat>
References: <20261218-clegoffic-env-flash-erase-v4-0-65d35a7f7e67@baylibre.com>
 <3016B7EE-42DC-444F-AB2E-96566FC60B3E@linux.dev>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: multipart/signed; micalg=pgp-sha512;
 protocol="application/pgp-signature"; boundary="WI7QSK6LFTsdldUQ"
Content-Disposition: inline
In-Reply-To: <3016B7EE-42DC-444F-AB2E-96566FC60B3E@linux.dev>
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
X-Spam-Status: No, score=-6.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS autolearn=no autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1


--WI7QSK6LFTsdldUQ
Content-Type: text/plain; charset=iso-8859-1
Content-Disposition: inline
Content-Transfer-Encoding: quoted-printable

On Fri, Dec 18, 2026 at 04:53:45PM +0000, Bradley Morgan wrote:
> On 18 December 2026 09:47:47 GMT, "Cl=E9ment Le Goffic"
> <clegoffic@baylibre.com> wrote:
> >Add the missing erase operation to the flash environment driver.
> >
> >CMD_ERASEENV comes only with an environment driver that can erase.
> >The flash driver shares the sector erase and write with save and erase.
> >env_flash_load() no longer marks an erased copy active (it was before).
> >
> >Patches 2 and 3 let the shared code test pointers instead of adding #ifd=
ef
> >CONFIG_ENV_ADDR_REDUND blocks, which checkpatch.pl warns about:
> >
> >  WARNING: Use 'if (IS_ENABLED(CONFIG...))' instead of '#if or #ifdef' w=
here possible
> >
> >Tested on the Ironhide board.
> >An LLM was used to review the patches and set up the tests.
> >
> >checkpatch.pl warns about long lines in patch 8/8, a boot log kept as
> >U-Boot prints it.
>=20
>=20
> not complaining, but I have a question, HOW did I get CCed?
>=20
> Again, I don't mind being CCed, I'll review this soon. But how did I get
> CCed to env? Like Huh?

Because of git and env/Kconfig

I do wish there was an option to exclude file patterns for
get_maintainer.pl, with or without git.

--=20
Tom

--WI7QSK6LFTsdldUQ
Content-Type: application/pgp-signature; name="signature.asc"

-----BEGIN PGP SIGNATURE-----

iHUEABYKAB0WIQTzzqh0PWDgGS+bTHor4qD1Cr/kCgUCayV30AAKCRAr4qD1Cr/k
CsCNAPwM6Xkyq8JvjtTnlYglvzNIaB0+8Ezw+2K9xWiXoPi3ygD/Xq6WkJr+IKUk
VTQNaY4YrMwj83VQDxBhi/Oa3eoJ4gk=
=qdpT
-----END PGP SIGNATURE-----

--WI7QSK6LFTsdldUQ--
