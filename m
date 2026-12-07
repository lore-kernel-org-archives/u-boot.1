Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7D97A606A338
	for <u-boot@archiver.kernel.org>; Mon,  7 Dec 2026 18:05:42 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=kx92QTKh;
	dkim=pass (1024-bit key, unprotected) header.d=konsulko.com header.i=@konsulko.com header.a=rsa-sha256 header.s=google header.b=C3SDn33g
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id 4CB4C4069F;
	Mon,  7 Dec 2026 18:05:42 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id szcPpYIgtX0p; Mon,  7 Dec 2026 18:05:41 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 792CA40683
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796666741;
	b=XTSpCLGORv16O31O9KRP9X55TvX/lGa33maDONhEPIHEHI415BRNH7CFU8hGunOA7wMR
	 ekG5b7oQdMQ7EDa1z8E+vJQw0rcjLpx7qxvgx+z3QHw4u8iAgdtymzw7edLfFb2M8xBXw
	 nQbCLtOr6jCw7juQhFrxpDenoZCpjexbHdJFxKmSSOliWJe/a63jRcttDR8Ml4/inlaup
	 kVQGLJeY0zECYWzcTuVWoQd7bUMUemlsNQn1K3i/BZ4MgahVPZywhObbLOzwj+AEo133b
	 CGFPogNWUm7IZDGG4/oZDls4WxO2wf25Fd/noNjPfW2kiEiv6UfJa82ALinVpe9WUfw==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796666741;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:Received:Date:From:To:Cc:Subject:Message-ID:References:
	 MIME-Version:Content-Type:Content-Disposition:In-Reply-To:
	 X-Clacks-Overhead:X-BeenThere:X-Mailman-Version:Precedence:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 Errors-To;
	bh=NY/kc9MiuWQ1JGMr8+WMC8kUl3Ic0kBt54HC+TiLwe0=;
	b=iHyD+KOOpmnf8QTiJsMn88AjwiGWr4IXLpZdhN7b88K3epNLK1Ba54t+PVJhHOfCdb+R
	 LH62b5c9g8OgcdtyCai+0mxz3PtHSf6Zc00kNKzc8pSX/egdzZ7rI7kZJK0u86LMEMnSK
	 CeErvoJpGPmfj43lazw/rmLGWHcnJpZpNxVytndwR5E4MGvUEPbN53e91A1Pfx13Z+vkl
	 HFfP1bL/9Hc+gWCNk6X+N4N0d7P31oGC27wo7o8k12yDclWzYn//Y98Z7ftHCc7Yv40QP
	 8+4saIpi/2D3Xc3sD1X/vD7oPBIApx0sRA6Vu/H9Z4e8YUyqkFNBmvCHmH7aVt5JkOQ==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1796666741;
	bh=NY/kc9MiuWQ1JGMr8+WMC8kUl3Ic0kBt54HC+TiLwe0=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=kx92QTKhJKDj5eqSfLZKAf3q7imAqmpbI2IIXFVJh+IKCvHbTaVBmhoD/sCTBWtig
	 aFUZmfvjbFM5XUTYK3pPUPTRRL/CPQq/JQv8/mgMXfP9w0/Id0ymDUPeMW+P65kSiX
	 8pdfHL3J3MAP5UdgMuFxuH5+CpChLhLrrTd7+CcW/f2bkYxaDaqytMgxq1P7d3WTsG
	 Gt2Rd0DBXt3YDGLa2jiTaTfG+kr4NuHsN9ElqX6oGzjCdJm9lg29pe2Xq9gpRz3CH5
	 P94AY+01eReb/EVzCui98DcujJJfgv7r+C/1RgPfVOp8VaIqYKnNKG1hOgluFbycVy
	 iDqGvTCKG+IBw==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id 792CA40683;
	Mon,  7 Dec 2026 18:05:41 +0000 (UTC)
Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
 by lists1.osuosl.org (Postfix) with ESMTP id C0EC7E0
 for <u-boot@lists.u-boot-project.org>; Mon,  7 Dec 2026 18:05:39 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp3.osuosl.org (Postfix) with ESMTP id A78BB60619
 for <u-boot@lists.u-boot-project.org>; Mon,  7 Dec 2026 18:05:39 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 60dP6fMejO9U for <u-boot@lists.u-boot-project.org>;
 Mon,  7 Dec 2026 18:05:39 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org D963B6065F
Authentication-Results: smtp3.osuosl.org;
 arc=none smtp.remote-ip="2607:f8b0:4864:20::32a"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2607:f8b0:4864:20::32a; helo=mail-ot1-x32a.google.com;
 envelope-from=trini@konsulko.com; receiver=<UNKNOWN> 
Authentication-Results: smtp3.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=konsulko.com
Authentication-Results: smtp3.osuosl.org; dkim=pass (1024-bit key,
 unprotected) header.d=konsulko.com header.i=@konsulko.com header.a=rsa-sha256
 header.s=google header.b=C3SDn33g
Received: from mail-ot1-x32a.google.com (mail-ot1-x32a.google.com
 [IPv6:2607:f8b0:4864:20::32a])
 by smtp3.osuosl.org (Postfix) with ESMTPS id D963B6065F
 for <u-boot@lists.u-boot-project.org>; Mon,  7 Dec 2026 18:05:38 +0000 (UTC)
Received: by mail-ot1-x32a.google.com with SMTP id
 46e09a7af769-862b3a39d0dso1772472a34.3
 for <u-boot@lists.u-boot-project.org>; Mon, 07 Dec 2026 10:05:38 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=konsulko.com; s=google; t=1796666737; x=1797271537;
 darn=lists.u-boot-project.org; 
 h=in-reply-to:content-disposition:content-type:mime-version
 :references:message-id:subject:cc:to:from:date:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=NY/kc9MiuWQ1JGMr8+WMC8kUl3Ic0kBt54HC+TiLwe0=;
 b=C3SDn33gCAovsIvXLbLSLlHeUtekw/JLu0bhA1qGhUkGdVSmOz6LBml2itaO/JwSUj
 KfBkuSYXBdiLgbzVrCfo7pXEEymcAS8p86mt8TEOD82UWQ+zKGmFusaCU2b19OVh6aGP
 NvD6rE796lzKyVb5iyBRAmjMPi4Y/9b5tFS3Q=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796666737; x=1797271537;
 h=in-reply-to:content-disposition:content-type:mime-version
 :references:message-id:subject:cc:to:from:date:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=NY/kc9MiuWQ1JGMr8+WMC8kUl3Ic0kBt54HC+TiLwe0=;
 b=q0hU3st7aR8JljKgdCbl9aDy4beU/SazJ8tHnLxwF4KwEbN6YfD9gxD++IVMteQqyu
 wwNFH+1VzMdEzEQ0B3wBl54PmqErIBW69N6uo7YrYTlBBerGWn20qAKtlj0UNuKlAZM1
 l03eH4Oz8t0kWvdfRmQ/DGV4fvG0atxCQ/bjQZZ7WNZB/EH1O/Gz+ExJWjQe+CDNSlo4
 /ovU6EXJw0VD/i/ZkiAY2zZysbkzNzmfy04EkBMGuYJ17TZuBZA7P0D8A+P/obiNl50d
 Cap3NGsTA7/4//VVP5d302tcOrxpXb83gGGYWAkhfh5NWnQB6nhabB+K0v+eHzrC8anx
 6qjw==
X-Gm-Message-State: APuU4Z/dDQk+unTpSgvn0YzSXXNmjzGyFzl+r/5h/2qgmaQNp4fyN8fO
 RVPgu0IyxibmG4rooTUSRq12OZABM8u3BvIqgnWW5P+rVbpKrkAYabSAUwXpibxzATc=
X-Gm-Gg: AZFdTZft5XgBmvl/UYbDpmL+sL8JI8JUP/mh26BQseo4N5pfeM+RrX+ut0oCmFCSR9p
 hAhS4asCAMytfls3/eYhNw2Es5dsME6K6q6CD78Qeax2SkOnY/vu/fFnvIiRzhrJXqAzLhXBh3L
 Fwd4p6HMazibkbJxExojDSwA2yFhvBBIraGOFUuUzkOoa8YqAeirBGJHkwC4pvZHfS0spCyP7AA
 I/cGa7r2CEzVNw1EUH3vE7sg8eI9+ldWjY+HBq6r60er6mZ5Psa+qSG8g5SQrkZ6AvktTAGmZDi
 29Ro22iosIK78wtm8fLwV16D02wDlpd1cC4FKZy2YLKZ5o8jrdBZsDPVM26rypJfQ4ByteOuq0K
 nE3GjK8D74+zspofgeDz55ZVAmaXmd2PCgGJUCQsMH8Qb0stexpJ7kkloybgyHx1bk9WYDfua4J
 e/Sw/RCvIIerxxh4K2eEDBMvtAhgdDomUZ8D6IdTztU6LNz5mU4vsG4BMnY4lTU+TUOgi6v2nyW
 SMlX9c6lX5nGtMkC31pOjs/nPonpZ7xd/lzzLgc0qtd4rJN0TI3Ocig8BFX3ZGRDF436DmqsykM
 y3+oscFXQRVpBzs9Umzjk3/Suqud2HlfGYAShgDPSgTVNDR2uMPVlOk6me382/a7IXGV6oP+jUF
 SYzDyfPEqjPB7nQeK0Nj4j1bbB4U1phh4RACPzuF7uEn5cuTB60dTq1WweMDemPRQ7ncEgqdV2S
 wExDl71CyBVwVOLjUG6hXRYaM5j9jG2ZA=
X-Received: by 2002:a05:6830:2315:b0:862:bb04:b557 with SMTP id
 46e09a7af769-863f898c10amr11334801a34.8.1796666737248; 
 Mon, 07 Dec 2026 10:05:37 -0800 (PST)
Received: from bill-the-cat (fixed-189-203-100-56.totalplay.net.
 [189.203.100.56]) by smtp.gmail.com with ESMTPSA id
 46e09a7af769-863f81e7629sm12195826a34.6.2026.12.07.10.05.35
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Mon, 07 Dec 2026 10:05:36 -0800 (PST)
Date: Mon, 7 Dec 2026 12:05:33 -0600
From: Tom Rini <trini@konsulko.com>
To: Filippo Falezza <effeffe99@gmail.com>
Cc: u-boot@lists.u-boot-project.org,
 Guillaume La Roque <glaroque@baylibre.com>,
 Dario Binacchi <dario.binacchi@amarulasolutions.com>,
 Michael Trimarchi <michael@amarulasolutions.com>,
 Mikhail Kshevetskiy <mikhail.kshevetskiy@iopsys.eu>,
 Daniel Golle <daniel@makrotopia.org>, Michal Simek <michal.simek@amd.com>,
 Ralph Siemsen <ralph.siemsen@linaro.org>,
 Padmarao Begari <padmarao.begari@amd.com>,
 Marek Vasut <marek.vasut+renesas@mailbox.org>,
 Johan Jonker <jbx6244@gmail.com>,
 Amit Kumar Mahapatra <amit.kumar-mahapatra@amd.com>,
 Mattijs Korpershoek <mkorpershoek@kernel.org>,
 Julien Masson <jmasson@baylibre.com>, Carlo Caione <ccaione@baylibre.com>,
 Hans de Goede <hansg@kernel.org>,
 Ilias Apalodimas <ilias.apalodimas@linaro.org>,
 Andre Przywara <andre.przywara@arm.com>,
 Paul Kocialkowski <contact@paulk.fr>
Subject: Re: [PATCH 00/11] NAND boot and SLC mode for the NextThing Co. CHIP
Message-ID: <20261207180533.GK3176972@bill-the-cat>
References: <20261205-chip-nand-v1-0-6d7d588365af@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: multipart/signed; micalg=pgp-sha512;
 protocol="application/pgp-signature"; boundary="vrepOdokR7fdQ8yd"
Content-Disposition: inline
In-Reply-To: <20261205-chip-nand-v1-0-6d7d588365af@gmail.com>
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
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1


--vrepOdokR7fdQ8yd
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
Content-Transfer-Encoding: quoted-printable

On Sat, Dec 05, 2026 at 10:14:35AM +0000, Filippo Falezza wrote:

> Hello there,
>=20
> this series lets the NextThing Co. CHIP (Allwinner R8) boot from its
> MLC NAND with mainline U-Boot, reading a UBI that Linux keeps in SLC
> mode, and lets a U-Boot loaded over FEL flash such a UBI with
> fastboot, the way NextThing Co.'s tools did.
>=20
> It adds "nand-ecc-maximize" to the sunxi driver, page pairing schemes
> and the "distance 3" scheme, the setup of the two MLC chips the CHIP
> shipped with, and SLC emulation for MTD partitions, all following
> Linux: reads always, erase and writes behind a new option meant for a
> flashing U-Boot. fastboot then flashes SLC partitions through their
> SLC device. The last three patches enable it all on the CHIP, the
> very last one with a bad block table on flash, shared with Linux.
>=20
> It goes on top of my sunxi NAND fixes series: without "Read
> ECC status before OOB" U-Boot can't mount a UBIFS on this NAND, and
> without the SPL fix it can't boot from it. Flashing a sparse image
> with 16 KiB pages also needs the image-sparse fix from my fastboot
> NAND series.
>=20
> The NAND node lives in sun5i-r8-chip-u-boot.dtsi until the Linux
> device tree has one. The Toshiba TC58TEG5DCLTA00 support is a port
> from Linux that I couldn't test: my CHIP has the Hynix NAND.
>=20
> How these were made: I developed them with an LLM coding assistant
> (Claude). It wrote most of the code and the commit messages, and ran
> the builds and the tests on my CHIP, over its serial console and FEL,
> under my direction. I decided what to change, reviewed the patches
> and the results, and I'm responsible for them, hence my
> Signed-off-by. U-Boot has no rule on this yet, so I followed Linux's
> Documentation/process/generated-content.rst and say it here rather
> than in an Assisted-by: trailer, which U-Boot's checkpatch doesn't
> know.

Thanks for being up front about your LLM usage. While we don't have a
formal policy, it's "please don't", and this is the kind of contribution
we're trying to avoid, sorry.

--=20
Tom

--vrepOdokR7fdQ8yd
Content-Type: application/pgp-signature; name="signature.asc"

-----BEGIN PGP SIGNATURE-----

iHUEABYKAB0WIQTzzqh0PWDgGS+bTHor4qD1Cr/kCgUCaxb1agAKCRAr4qD1Cr/k
CkGWAQDEz5QuA6GuXgmpX4frVbpTWTY9O0PrM2+MX+GWroJhvQEA9BdVm4/pM0Ju
th2eKMPQny6PdoMAAh9ZrRmIVgKSOAw=
=R5nK
-----END PGP SIGNATURE-----

--vrepOdokR7fdQ8yd--
