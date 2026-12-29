Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0DB2A606A31F
	for <u-boot@archiver.kernel.org>; Tue, 29 Dec 2026 18:21:36 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=T5ZnzExW;
	dkim=pass (1024-bit key, unprotected) header.d=konsulko.com header.i=@konsulko.com header.a=rsa-sha256 header.s=google header.b=L4x2lP4b
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id D1A81605AD;
	Tue, 29 Dec 2026 18:21:35 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id fTo-e3MtChT9; Tue, 29 Dec 2026 18:21:35 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp3.osuosl.org D0FC460667
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798568495;
	b=fhHvAeag2VVy+mIBsfmLhrKKjEV0wgDWsZ5yqbdtqBOs6kJ3R0mfnRggNlms8NK7nlNd
	 hxcX4iToUZxuyCxm2bfN8lmfjNWWSwAP6jV/xgva/GDue0LemcbV7TuooMRm1aRyinfIZ
	 42UadH3QxHtZgXBtBzKV1GvprH/hSGoBFXtZZdCKvAIu96UlXnAt0TN/Ll8pCgj1JneLV
	 pFuYeRaOSIWELwl7AC8Ouiz03FNUdyb+VGmT99/J+sZp4EvqwBzXz4KI1oOogtSJLEn42
	 dq5Ea18DlbKTWzW62O6KHGWaw1QbyFsn44J0z29TXcnaBpYE3mlvKP7qSEI+iH/idkg==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798568495;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:Received:Date:From:To:Cc:Subject:Message-ID:References:
	 MIME-Version:Content-Type:Content-Disposition:In-Reply-To:
	 X-Clacks-Overhead:X-BeenThere:X-Mailman-Version:Precedence:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 Errors-To;
	bh=0sCWTdmeFAZ6ePKoQIZZlW+U6JLhG8oeQ880ZJDrXMA=;
	b=qek0SRS0DKo0Pr2BoFYQuEngHNgbSaNawecYpIMLrAf7d42hCIrzkKDKOV5uF1//gbed
	 F2ap4A0+eqfh6fFrvHQmks76znZ24nSsrOdmQfLpOx4U9CICmlV89jwfHyqCJx7AOWpXl
	 3LHul76OkHVIubbMAxXcgcJcPM52FPVTI3Vs/wAjiyKSNICk4jmxoBK+h8c3DPRS7qrX/
	 b+wvtxIPtlXabj+t/Cuc8MoKgDkPInVVWv4Put2+/+dHi1OafXI5s1irCfZh1CAGvYWRX
	 WKRNaISTEDf5Cls4kEG8Oe+xzmfuz1XLOlrRiOqnz9g9oEvTLYq5+BamToxXF0D3sbw==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1798568495;
	bh=0sCWTdmeFAZ6ePKoQIZZlW+U6JLhG8oeQ880ZJDrXMA=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=T5ZnzExWojYSecrvuQc1BsQccz3FQSJhzRLrFepp8f9jC4forOqCfP+Z5CQCez3uP
	 DtXaVDLIUiUtvvd874zPhvKj5u5CLzmgIqYVFi0bEAuHVHxOM8PORFoKzoBpq8W39a
	 5g1kP9WFiTXJ2g67ajtCB50EXop3jIVQ6KlYxG+xbSnPUC0QBEO/jKCYZdr1HDCvEu
	 mAH7O+VCW2r3GHA1YbJSODVaiNLJM5QkJKP4eqkY+cSyS3eE3KR4DBNM5Kh9HGIT4F
	 AlYJqtJ53vOrgQE/QK0Near31SFXdUFApBdfiFaX76ysSRLFKvzCQkv7dkulfzPUPf
	 UPaVpD/hk+NVw==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id D0FC460667;
	Tue, 29 Dec 2026 18:21:34 +0000 (UTC)
Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
 by lists1.osuosl.org (Postfix) with ESMTP id C2D2C2A8
 for <u-boot@lists.u-boot-project.org>; Tue, 29 Dec 2026 18:21:33 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp4.osuosl.org (Postfix) with ESMTP id B4A1140308
 for <u-boot@lists.u-boot-project.org>; Tue, 29 Dec 2026 18:21:33 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id hbGsJSUN9Pke for <u-boot@lists.u-boot-project.org>;
 Tue, 29 Dec 2026 18:21:32 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp4.osuosl.org 879D340305
Authentication-Results: smtp4.osuosl.org;
 arc=none smtp.remote-ip="2607:f8b0:4864:20::234"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2607:f8b0:4864:20::234; helo=mail-oi1-x234.google.com;
 envelope-from=trini@konsulko.com; receiver=<UNKNOWN> 
Authentication-Results: smtp4.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=konsulko.com
Authentication-Results: smtp4.osuosl.org; dkim=pass (1024-bit key,
 unprotected) header.d=konsulko.com header.i=@konsulko.com header.a=rsa-sha256
 header.s=google header.b=L4x2lP4b
Received: from mail-oi1-x234.google.com (mail-oi1-x234.google.com
 [IPv6:2607:f8b0:4864:20::234])
 by smtp4.osuosl.org (Postfix) with ESMTPS id 879D340305
 for <u-boot@lists.u-boot-project.org>; Tue, 29 Dec 2026 18:21:31 +0000 (UTC)
Received: by mail-oi1-x234.google.com with SMTP id
 5614622812f47-4b28d7c729fso3411414b6e.0
 for <u-boot@lists.u-boot-project.org>; Tue, 29 Dec 2026 10:21:31 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=konsulko.com; s=google; t=1798568491; x=1799173291;
 darn=lists.u-boot-project.org; 
 h=in-reply-to:content-disposition:content-type:mime-version
 :references:message-id:subject:cc:to:from:date:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=0sCWTdmeFAZ6ePKoQIZZlW+U6JLhG8oeQ880ZJDrXMA=;
 b=L4x2lP4br9O/43eGJdvh7Dd6JDCATaKyiKLQ5Q/u2hssNXR8uakITtbZhAcsAwKss6
 xd+WU3kEy/CxpKSqh2D3W56Iy0pi5I8++D6qgT+fNHSbjH0AY7k7FDhCTUiR81H3AWSe
 M47VJJd9/dhXl6GzAr6K6/RosTdjYFOKVsbjk=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798568491; x=1799173291;
 h=in-reply-to:content-disposition:content-type:mime-version
 :references:message-id:subject:cc:to:from:date:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=0sCWTdmeFAZ6ePKoQIZZlW+U6JLhG8oeQ880ZJDrXMA=;
 b=xRc1PviR6LYMeWIuxJDnQWz6JKRmpeZjW3OWrpeJ6am2ry3cSWSEf/Q8Mnlk0zgO3r
 feox3VLD5S4cXBIqE5UrX62XqUzEBjFbOX9xgGViw8JLHz2uTYlgUOkJQtV8ViiDRjzK
 hKkh0GdbTFngsJ1+2rpA0nx2JpDtdh0j4WmQb1e/gJIzk1fyhvyRrx3EOOAQklDrZZQK
 wsNO7C6wueVCyyZ4TC89A9eTaq7S1QR2N1Mg07mmrFWKYxvaCbnhM9QkKG/PpniSIszJ
 xgaOPzuT2v1GdWqdiV3UAEb8cppj9s90Nttm28ESn3yYMAtAGND84iXgQ1C0QKnZBLT4
 QCPQ==
X-Gm-Message-State: AB4q+uHVe0+J2fEYxyn+eqkSkLyu7r9edwaqYFkdDhUinQ9RA4q4dfoC
 kZZwb7BZTtbkFSV4o6ou3OL1ZAu7OBy061DyFt8oaRtTYEPRpT9+9yz1NeL/J4+Se6RYGxJvg4o
 NW37+2zJntA==
X-Gm-Gg: AZFdTZcYOsoa/K5ijeJK+blz0eTflLtWtoVFXqHPx6HWFmECcbvHMvp0TwwjeBCDBOH
 8SfhAws3ybNUCYFEGUxJXavEf7Zq1BCfyVaTKOQRsUV/rc18QLUShR7ScyaLu6IXJZe29aMUgir
 ah5Jj4Xg07xf7Dgb+Lp8x18+9N8ZdxPF4Pc3fgdNHGWYkXEMJtt4kWaURiIruKmtionaveOSzs+
 IeTI3+j5gV0DqEf6/Rx8szU5BkxB6L6fitfARuuRm4ICaipbhi1lwUfhneZbnvwBQ77VdBj16Fg
 9vqsRTn1wnJX81FFMJ+JJpnH1JIiejlLibByNPQ14bgK7YCb5U5tuhwP0LpFDivm/UfSt/yhUzG
 j7mO2pya8KwB9ES7lJbmOJDg5R7oeMngvWRxYm/h+qxdgDGBUru0CJwBLNdgpw+D1H2LiTAMQjx
 ootUd784P07Y4PJqEvNlA/GgwfkwwozosFsoQWbLKRfy9k7C0LsGzspXaINSUbkf03MA3ocY0no
 kR5x2FmEzP1yWdtYKuwtwGirI9HPcdUFqHmwZ2HAvMOe5yxk2lfaKty4XJ6ro5e0Fmbc4F4Vql6
 FJsXAsxOpQcXyUCWyJqr2j0PxrkQT98c7PCu/YiAe8CYqlEXCV5DEmxBYOBRSUh6dA9+MDU238f
 rHW/MU2rh6RnWF6xIarNHwT4um9dzWgkpJ2fd8y0EhbT2BJKkcc2BuucN2Cs/CMlVp4Cm4smMx2
 Y/L0/QgFoo344WGLG25yD2xDc6i0jMImPh6rWSKmJtJcO7X3qLolYX
X-Received: by 2002:a05:6808:3c47:b0:57f:8780:9cf6 with SMTP id
 5614622812f47-5899d7b3f61mr19348171b6e.21.1798568490765; 
 Tue, 29 Dec 2026 10:21:30 -0800 (PST)
Received: from bill-the-cat (fixed-189-203-100-56.totalplay.net.
 [189.203.100.56]) by smtp.gmail.com with ESMTPSA id
 5614622812f47-58565cad3d7sm22040777b6e.3.2026.12.29.10.21.29
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Tue, 29 Dec 2026 10:21:30 -0800 (PST)
Date: Tue, 29 Dec 2026 12:21:28 -0600
From: Tom Rini <trini@konsulko.com>
To: Alejandro =?iso-8859-1?Q?Gonz=E1lez?= <me@alegon.dev>
Cc: u-boot@lists.u-boot-project.org, Sughosh Ganu <sughosh.ganu@arm.com>,
 Heinrich Schuchardt <xypron.glpk@gmx.de>
Subject: Re: [PATCH 0/4] drivers: rng: add generic Jitterentropy RNG driver
Message-ID: <20261229182128.GS7757@bill-the-cat>
References: <20261229180504.3182337-1-me@alegon.dev>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: multipart/signed; micalg=pgp-sha512;
 protocol="application/pgp-signature"; boundary="HpG9VMlI9EMTVPg3"
Content-Disposition: inline
In-Reply-To: <20261229180504.3182337-1-me@alegon.dev>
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
X-Spam-Status: No, score=-11.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,SPF_HELO_NONE,SPF_PASS
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1


--HpG9VMlI9EMTVPg3
Content-Type: text/plain; charset=iso-8859-1
Content-Disposition: inline
Content-Transfer-Encoding: quoted-printable

On Tue, Dec 29, 2026 at 07:04:57PM +0100, Alejandro Gonz=E1lez wrote:
> Some of U-Boot's current features rely on RNG devices that provide
> high-quality randomness to work, such as EFI RNG protocol support, KASLR
> seed initialization, and TLS support in mbedtls, which is used by the
> `wget` command and in turn enables EFI HTTP boot from HTTPS URLs.
>=20
> However, upstream U-Boot offers a relatively small selection of RNG
> device drivers, and most of them are highly platform-specific.
> Exceptions include drivers for the RISC-V Zkr extensions, the ARMv8.5
> RNDR register, TPM RNG, OP-TEE, and ARM SMCCC, but all of them require
> hardware or firmware support.
>=20
> To enable many more platforms to be able to generate high-quality
> randomness despite a lack of specific firmware or hardware interfaces
> for RNG, let's add a software-only TRNG driver backed by the
> [Jitterentropy library], an established piece of software that has
> been [integrated into the Linux kernel] and packaged by many Linux
> distributions.
>=20
> Jitterentropy works by observing small differences in the execution time
> of code that accesses memory as a result of microarchitectural state
> differences, most notably due to interrupt service routine execution,
> cache line misses, and differences in CPU and DRAM timings and
> frequencies. Tests are run on these differences to assert their entropy
> and repeatedly seed a SHA3-256 XDRBG, whose output can be used for
> cryptographic operations. Because the generator is seeded by measures of
> physical phenomena, it can be described as a TRNG.
>=20
> It follows that, as many real platforms have a suitable high-resolution
> timer, alongside hard-to-predict microarchitectural state variations
> that affect code execution timings, Jitterentropy can perhaps be the
> most widely applicable RNG driver possible for U-Boot, bringing support
> for RNG-dependent features to many platforms at once. However,
> Jitterentropy requires compute and memory resources that may be
> significant on constrained devices, and can fail during runtime if it
> cannot generate enough entropy, so more efficient RNG firmware or
> hardware remains preferable.
>=20
> I have tested this RNG driver to work on a Pine H64 model B board, based
> on the Allwinner H6 SoC with four ARM Cortex A53 CPU cores, and whose
> dedicated TRNG hardware is currently not supported by U-Boot. I am aware
> that James Hillard is submitting patches to [support the Crypto Engine
> of this family of SoCs], but those patches do not include TRNG support
> and do not address the desirability of a general, software-only CSRNG
> fallback driver.
>=20
> I inspired my approach to incorporate the third-party Jitterentropy
> library code by that taken on commit 13de8483388c ("mbedtls: add mbedtls
> into the build system"), where mbedtls was checked-in as a Git subtree.
> It was a design goal of mine to not modify any files from that subtree,
> to keep traceability and upgradeability high.
>=20
> [Jitterentropy library]: https://www.chronox.de/jent/
> [integrated into the Linux kernel]:
> https://github.com/torvalds/linux/commit/bb5530e4082446aac3a3d69780cd4dbf=
a4520013
> [support the Crypto Engine of this family of SoCs]:
> https://patchwork.ozlabs.org/project/uboot/list/?series=3D542766

Conceptually, this is interesting. And I think the next iteration of it
should follow the model of how it was integrated in the linux kernel, as
what appears to be about 900 lines of a single file, rather than as a
subtree. This is how we handle things like lzma and that's working well.
The subtree approach only makes sense for large areas of code, like
lwIP. Thanks.

--=20
Tom

--HpG9VMlI9EMTVPg3
Content-Type: application/pgp-signature; name="signature.asc"

-----BEGIN PGP SIGNATURE-----

iHUEABYKAB0WIQTzzqh0PWDgGS+bTHor4qD1Cr/kCgUCazP6JAAKCRAr4qD1Cr/k
Cq5fAQC+sZayU1FDPosB6pwqTWUlBBrptRtoPVBLY7xaKsLc5AD+IoqHpGSm8R7h
XCsWdIzsuyjxjxMUhFr1BkaYYP8Z8Ag=
=+mHk
-----END PGP SIGNATURE-----

--HpG9VMlI9EMTVPg3--
