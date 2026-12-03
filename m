Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 508AD606A32D
	for <u-boot@archiver.kernel.org>; Thu,  3 Dec 2026 19:14:08 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=T8VH9y0K;
	dkim=pass (1024-bit key, unprotected) header.d=konsulko.com header.i=@konsulko.com header.a=rsa-sha256 header.s=google header.b=ekdRqjgV
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id 199E6860E8;
	Thu,  3 Dec 2026 19:14:08 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id jp2NGzTlZM4e; Thu,  3 Dec 2026 19:14:07 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 29184860D9
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796325247;
	b=cKXRBoAma59tk5qHjp7MLSUeSW7WaR9DxaUAqAo2bfYK+annttknIJTrQIG3H7lRT9Ze
	 rxbDxuqHkKrSeNesmUXEPYUQMxyYXdBaroy7oNr1Rhj4t+5pCQ+X1Hh3bTJwijmIcVcz4
	 NyZDx5elfuLhyim3E4S8Ze7wyG8z8bMQuPAATyAJ2BIxQUGzdEebgahEmlY+5bAxJGj63
	 Tv7hcG3SC42ODztun7Lu/+LlO+B7CCAMFFyHtwem9t3Mgry3I2RslABT5olcMhwH5xZy4
	 E/Yocnu2AEYUumL1NCVsjJSwbRyeEKdUvykJ1w3dM9fxUAIwrnzDvZ8aZ/K2fRfFJ6g==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796325247;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:Received:Date:From:To:Cc:Subject:Message-ID:References:
	 MIME-Version:Content-Type:Content-Disposition:In-Reply-To:
	 X-Clacks-Overhead:X-BeenThere:X-Mailman-Version:Precedence:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 Errors-To;
	bh=3IVIdKPLJma4d2JRKeK5TLS8K2xi4D8yTCl6wnhZCVg=;
	b=R2NW7pnytlvulI8YJZsqnwDTjJkHJ+ftUOM2W671KnjG6fG8R1oJOjt+BAu8/6WM/tZE
	 uymZMiW3OTZXg1xtpZn2kPe8yiXUDwF50DIQaTRAHR6CnZY7UK4Ijzy6ZbdD3/Hq5DQIu
	 07icBuYLob9qcW7AQq7d8QCoUz1OEk1VAx4KDmmdnt/TcAsQhnBBTUs1QxcHIuHpmQgRN
	 ajWae/+mAv0wbBdpfgXLQDu8eacyNYM9IaMnjR5uI/mt/q/cT2rjJNOOIs0QN6HZ0yTII
	 6oAg9aEmOH7mEWhcQ1N+/1GgppWGDYX6DwCd62EhdzdpfJ+1lq5wmaO1XrlLwy69xIw==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1796325247;
	bh=3IVIdKPLJma4d2JRKeK5TLS8K2xi4D8yTCl6wnhZCVg=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=T8VH9y0KBPJYOTMIJIXXR2fVxPjEqt4JnFWSPElBRZepNQCDwPnQoNLj1wvqMjVSY
	 XFFxKKWpIw3GuKseh+FT9sH9m0yJaohMghKM30SMB0o0POieYQgjRn2HKuJXZEVw93
	 jaBubNyBzBpMPhCKtnYTtF5FYXp6xMBoRfTdcjI40rfEvpQTkevPAJoVVx30Ko5sZR
	 nh7bCO/H+i0rSzi9OnL9PRA0tgUz707FmG5Ex3K/fKU18ELAdhhOrokz/hxNMk+BgU
	 RBbrGD/6Vvn8aesFz1Ix/JP+d27U50kzqxKa27+ECIG87urtI+R+3U3EENd1IRTB4M
	 lU5ZdDdS/JjUw==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id 29184860D9;
	Thu,  3 Dec 2026 19:14:07 +0000 (UTC)
Received: from smtp2.osuosl.org (smtp2.osuosl.org [140.211.166.133])
 by lists1.osuosl.org (Postfix) with ESMTP id 846A92C7
 for <u-boot@lists.u-boot-project.org>; Thu,  3 Dec 2026 19:14:05 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp2.osuosl.org (Postfix) with ESMTP id 82454400C1
 for <u-boot@lists.u-boot-project.org>; Thu,  3 Dec 2026 19:14:05 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp2.osuosl.org ([127.0.0.1])
 by localhost (smtp2.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id DNJu8xbxqbze for <u-boot@lists.u-boot-project.org>;
 Thu,  3 Dec 2026 19:14:04 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp2.osuosl.org 636CB400A6
Authentication-Results: smtp2.osuosl.org;
 arc=none smtp.remote-ip="2607:f8b0:4864:31::"
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=2607:f8b0:4864:31::;
 helo=mail-oo2-x00.google.com; envelope-from=trini@konsulko.com;
 receiver=<UNKNOWN> 
Authentication-Results: smtp2.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=konsulko.com
Authentication-Results: smtp2.osuosl.org; dkim=pass (1024-bit key,
 unprotected) header.d=konsulko.com header.i=@konsulko.com header.a=rsa-sha256
 header.s=google header.b=ekdRqjgV
Received: from mail-oo2-x00.google.com (mail-oo2-x00.google.com
 [IPv6:2607:f8b0:4864:31::])
 by smtp2.osuosl.org (Postfix) with ESMTPS id 636CB400A6
 for <u-boot@lists.u-boot-project.org>; Thu,  3 Dec 2026 19:14:03 +0000 (UTC)
Received: by mail-oo2-x00.google.com with SMTP id
 006d021491bc7-71af372c22cso14952eaf.1
 for <u-boot@lists.u-boot-project.org>; Thu, 03 Dec 2026 11:14:03 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=konsulko.com; s=google; t=1796325243; x=1796930043;
 darn=lists.u-boot-project.org; 
 h=in-reply-to:content-disposition:content-type:mime-version
 :references:message-id:subject:cc:to:from:date:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=3IVIdKPLJma4d2JRKeK5TLS8K2xi4D8yTCl6wnhZCVg=;
 b=ekdRqjgVZHDZJCJSYxxXcvXB+ymLsKLevvPzQe1DYexNorH32hRAUP0kdNmaXovMJJ
 CtE6e6qVGyq92m2MQxv6NoA7R75QluhhjMsMLIiwxz6SKcQDk1zmg7pE0QJe/Z7utxhs
 UQC6OaVEsPea7pAei+xIA8WM3V+JgwKIcxgrU=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796325243; x=1796930043;
 h=in-reply-to:content-disposition:content-type:mime-version
 :references:message-id:subject:cc:to:from:date:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=3IVIdKPLJma4d2JRKeK5TLS8K2xi4D8yTCl6wnhZCVg=;
 b=E6YCOjKe2r9YcFQ3ZlaceiCLOZrzw5SPKhmriZVUdojw8PK/PefySNm9vBfEkjSGr7
 wgDZVAZZeQKm9/NRUa6D25yduy8Mbt1SKq7tK9ollZDqODMqt4PoExiLnRIC1AxefaXK
 FWpAjM4hBCGX/D1gkVXZ9lVgsG4SedSFsjYwQR2oPZH4H9DEVUuQEKjWsYCH7bUOlrmG
 x1MpN+2HBD3NawqchMsZ83AVBUvDK4P4AhkNwBL4MChcrth3C9/LxMEgWUFLZ+3xm6Fs
 YlL4ygWOedlcbv0PZLLvp3QOb4lfnYO9iYLEKwkgfyzLvyMPknzEMkeFNmWxeKqtrukb
 5QFg==
X-Gm-Message-State: APuU4Z/DBLEtLSrteyluEgZozv9pNDoMp8sgmWixDlxO99NWoOBAe38C
 g6QNcc2FBmUxNdgfy9ljXO2SLLkPvLD0rmDYz4azlMG7HQOf8g7qTNZrnUdHqjJqqu8=
X-Gm-Gg: AZFdTZdfVVDoPLaR0k4Q/zrxsEPb+4tUwz4YuYRm8GpdocWB5quRe3BvLuL1ZhlzIys
 Tf0U/pDCNPwrqbHrd0b3NWeGDV38yOMqNRvjEeWv6SKVc2VUoSKjKrKP2Ol1EWSz3H2ugUfR3eW
 CnPK2/ul4nmuwCbsYwghhP65PnQX4GibLjsUT/bYS0pKI6zM1aZYi+dW1EKQ2cadAaaAyPmDCs1
 0VcqTBmQDRhzg53DJdrlvqlpqHsb3AEhAsnNk84fkSko6aeQ4OnqF+MU9dTDYouGDbiyEXIx+fo
 P+tFNyo1mh3xm2N6Pn5PIryU06E6uC2bf8f1bmCszlqVVVjCwRjNyHsJ88jhHSUN4hmwVaJWxHS
 FiklN55vWirPzGtfS8DBDrC44m8lJg0qS1JrPFeptk0wpRSouoOZ6A8HLZreKIrN51dEMw9uq1n
 JmynFlIdAC+7iZrWRFPmMh0vuKj7tMvRxE7z3Ky+/yZXekCfln5ECr6hnMOzfaP4hD6SVG+ROhM
 iVu9oRQDy6B6DefgmK5Kr++qu3Vq+iRJkBBNNdi/YbMW3f6BKKAi0I1ZbXmEoteF2fcaeUojY1N
 L2Z0sKpN0d6yQaQiqolu5KXAQPE1YdF4HF9j5QlL0EEN2xuDpy+kBM3lFHgHDHiSyCllEe73eu4
 39Pq8jK3qdhJibi/w1mamCo6BMukp6w9NzDw4e3n85N8faMtvx/CU6aimNf2LwBIQBj+8r3tZec
 YJ/ic2Ej58xW2eETPX9pry8WVut7k8JA==
X-Received: by 2002:a05:6820:1c89:b0:71b:d05d:6a36 with SMTP id
 006d021491bc7-71bd05d7daamr7427831eaf.25.1796325242665; 
 Thu, 03 Dec 2026 11:14:02 -0800 (PST)
Received: from bill-the-cat (fixed-189-203-100-56.totalplay.net.
 [189.203.100.56]) by smtp.gmail.com with ESMTPSA id
 586e51a60fabf-4bc5b07d766sm38426510fac.2.2026.12.03.11.14.01
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Thu, 03 Dec 2026 11:14:02 -0800 (PST)
Date: Thu, 3 Dec 2026 13:13:59 -0600
From: Tom Rini <trini@konsulko.com>
To: =?iso-8859-1?Q?Cl=E9ment?= Le Goffic <clegoffic@baylibre.com>
Cc: u-boot@lists.u-boot-project.org,
 Marek Vasut <marek.vasut+renesas@mailbox.org>,
 Nobuhiro Iwamatsu <iwamatsu@nigauri.org>,
 Aristo Chen <aristo.chen@canonical.com>,
 James Hilliard <james.hilliard1@gmail.com>,
 Jerome Forissier <jerome.forissier@arm.com>,
 Johan Jonker <jbx6244@gmail.com>, Simon Glass <sjg@chromium.org>,
 Weijie Gao <weijie.gao@mediatek.com>, Fiona Klute <fiona.klute@gmx.de>,
 Mikhail Kshevetskiy <mikhail.kshevetskiy@iopsys.eu>
Subject: Re: [PATCH v2 00/11] env: flash: Add env erase and enable it on R-Car
Message-ID: <20261203191359.GB3176972@bill-the-cat>
References: <20261125-clegoffic-env-flash-erase-v2-0-8d31a33a54d2@baylibre.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: multipart/signed; micalg=pgp-sha512;
 protocol="application/pgp-signature"; boundary="+qTtuOzLLQ4wrPgS"
Content-Disposition: inline
In-Reply-To: <20261125-clegoffic-env-flash-erase-v2-0-8d31a33a54d2@baylibre.com>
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
X-Spam-Status: No, score=-5.9 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1


--+qTtuOzLLQ4wrPgS
Content-Type: text/plain; charset=iso-8859-1
Content-Disposition: inline
Content-Transfer-Encoding: quoted-printable

On Wed, Nov 25, 2026 at 11:58:09AM +0100, Cl=E9ment Le Goffic wrote:

> Add the missing erase operation to the flash environment driver and
> enable env erase on all R-Car boards.
> Also fix an RPC setup that made the R-Car X5H Cortex-M33 port hang with
> some saved environments.
>=20
> CMD_ERASEENV comes only with an environment driver that can erase.
> The flash driver shares the sector erase and write with save and erase.
> env_flash_load() no longer marks an erased copy active (it was before).
>=20
> Patches 2 and 3 let the shared code test pointers instead of adding
>=20
>   WARNING: Use 'if (IS_ENABLED(CONFIG...))' instead of '#if or #ifdef' wh=
ere possible
>=20
> While testing, the X5H Cortex-M33 port hung at "Flash:" once two environm=
ents
> were saved.
> The board code sets the PHYCNT HS bit, which is meant for DMA.
> With HS set, some CPU reads of the HyperFlash never complete.
> It was the reads that miss the RPC read cache at an address not aligned t=
o 256
> bytes.
> The hang depends on where the variables fall in the saved environment.
> Patches 10 and 11 clear HS and fix this issue.
>=20
> Tested on the Ironhide board.
> Patch 10 is only build-tested on the R-Car Gen3 boards that also use the
> RPC HyperFlash driver. I don't have one to test.
> An LLM was used to review the patches, set up the tests and chase the
> RPC issue.
>=20
> checkpatch.pl warns about long lines in patch 8/11, a boot log kept as
> U-Boot prints it
> It also warns about an unknown commit id in patch 10/11, a Linux commit

This seems fine, thanks. Did you put this through CI? That's important
for such a widespread change.
https://docs.u-boot-project.org/en/latest/develop/ci_testing.html

--=20
Tom

--+qTtuOzLLQ4wrPgS
Content-Type: application/pgp-signature; name="signature.asc"

-----BEGIN PGP SIGNATURE-----

iHUEABYKAB0WIQTzzqh0PWDgGS+bTHor4qD1Cr/kCgUCaxG/cwAKCRAr4qD1Cr/k
CsouAQCnHHOdlCGsu6TVYCzXVka80u5hDu87SOrrodDPqdtjzgD/dsU1JwMp09Af
hdeCLtoPdtZaJPd4pPQlKVWqodwBTgE=
=x8XL
-----END PGP SIGNATURE-----

--+qTtuOzLLQ4wrPgS--
