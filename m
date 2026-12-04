Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3E4A6606A332
	for <u-boot@archiver.kernel.org>; Fri,  4 Dec 2026 11:39:26 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=HXJigbw+;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=rBdOExPr
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id 12006812EF;
	Fri,  4 Dec 2026 11:39:26 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id cybnWP8JeoVP; Fri,  4 Dec 2026 11:39:25 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 62C44813B7
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796384365;
	b=TGj7Gfn35R5KivcVcUa3dbPv9a21KWoe/nYjoqyytISm4K5zUPrBl0ffs2+6y2jmXf07
	 lv8ia1+K5gGVzi9sqvXf9o5zSH1LoKUwd/0OSNH3+U2TtXDgqe+Su6GRJXJZbHxKZfH/Y
	 j0gAGGYsDaX6JrDQ7r8ezetAdk06AIEvU9MIoJbsePb9ydGoxl6K4SHuSap1jhmTCyhNl
	 4c6CmuEsLzi+2k9ZazmVR++gciC4krjItUXRjRdu8Aq86ObxN1p8Hjilg0VhgVO1HrOlw
	 A1T9JsAksc7NGeR9jTC94Hwdfz92e9/idtJP9Fq13bZitJL2aQfI/YA+w7HbcHUdqEA==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796384365;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:MIME-Version:References:In-Reply-To:From:Date:
	 X-Gm-Features:Message-ID:Subject:To:Cc:Content-Type:
	 Content-Transfer-Encoding:X-BeenThere:X-Mailman-Version:Precedence:
	 List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Errors-To;
	bh=jCJO/sJIn4eBV5zBnPa90PMvrYUgJavtm9UD/aTFaVw=;
	b=oafgR0A3/tZLt19Q/VYxDBd9z4pqSAvyJ0lz+mqxB+TufWcLCE7VRGLl/DDgyy/9Fp8G
	 pGD5NfDwUuqvQr6/L3DbeBITCdG539BVWfeOpxl7t5QFw90tFAHOWHNsi5niRZCKgWZ8E
	 3L1KPdDAG8tJr8s2LvoEFN7pWq8453C2P0IdAKwvnpNh3JlSUa5yZ1ixQcuiu3w6xba2L
	 GULKVFQWB8PV77Bxv3BSZ1JeCW7X/KO2yMvQU5ci3K+Gq9HifnK5naFH/I/1pKhS2dpwb
	 9AuXO/BnZpeLue+PT0183WE2e/3Wo7nTyl6CQAkSTNV0/ds1L0gLb26BfM/GKaWKGZA==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1796384365;
	bh=jCJO/sJIn4eBV5zBnPa90PMvrYUgJavtm9UD/aTFaVw=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=HXJigbw+VcPDkiyBGPWYX4OOkDYq8KFW32V3GwtrKunrgvTHKSgam4CD6NpZQsvbD
	 00H9o/JDWgHhbgzuA6hkrNYzCs7Yi0xRi0tjrIOyd6qNXHmb7ooriZ6Z17M/hJqtM+
	 l0leywzKYrjRq8kQb5T1nokOjFO2VRZTUpyjOzNAsuO0pdxdxJ0ofcOFqp6SRybT9L
	 NlAdrNqZ52FWUkfqNSGyNeyuH/JFy8F6Tgg5v7NUScsFe57QZGdvfLjS7VVddlih8R
	 C/S1xPcKfdpA47j6bky+vxXRnWBVB+8LFE11iApHx9N6icrdkpQ4VCrkpxQK1eyx/F
	 /CPvJRBISAKJg==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id 62C44813B7;
	Fri,  4 Dec 2026 11:39:25 +0000 (UTC)
Received: from smtp2.osuosl.org (smtp2.osuosl.org [IPv6:2605:bc80:3010::133])
 by lists1.osuosl.org (Postfix) with ESMTP id 0E108E0
 for <u-boot@lists.u-boot-project.org>; Fri,  4 Dec 2026 11:39:24 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp2.osuosl.org (Postfix) with ESMTP id E7C6740C24
 for <u-boot@lists.u-boot-project.org>; Fri,  4 Dec 2026 11:39:23 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp2.osuosl.org ([127.0.0.1])
 by localhost (smtp2.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id HjR0XNTznwiN for <u-boot@lists.u-boot-project.org>;
 Fri,  4 Dec 2026 11:39:23 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp2.osuosl.org 02D9E40C1E
Authentication-Results: smtp2.osuosl.org; arc=pass header.oldest-pass=0
 smtp.remote-ip="2a00:1450:4864:20::130"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2a00:1450:4864:20::130; helo=mail-lf1-x130.google.com;
 envelope-from=festevam@gmail.com; receiver=<UNKNOWN> 
Authentication-Results: smtp2.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp2.osuosl.org;
 dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com
 header.a=rsa-sha256 header.s=20260707 header.b=rBdOExPr
Received: from mail-lf1-x130.google.com (mail-lf1-x130.google.com
 [IPv6:2a00:1450:4864:20::130])
 by smtp2.osuosl.org (Postfix) with ESMTPS id 02D9E40C1E
 for <u-boot@lists.u-boot-project.org>; Fri,  4 Dec 2026 11:39:22 +0000 (UTC)
Received: by mail-lf1-x130.google.com with SMTP id
 2adb3069b0e04-5c378567fefso513649e87.2
 for <u-boot@lists.u-boot-project.org>; Fri, 04 Dec 2026 03:39:22 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796384360; x=1796989160;
 darn=lists.u-boot-project.org; 
 h=content-transfer-encoding:content-type:cc:to:subject:message-id
 :date:from:in-reply-to:references:mime-version:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=jCJO/sJIn4eBV5zBnPa90PMvrYUgJavtm9UD/aTFaVw=;
 b=rBdOExPrzenPSFa/HT28xdwXqt179R9cpbkzWmc3nj6ilP0r0kJOxdsL+5dLbwbMrd
 CtJj1/pD9Lj5yHprvY1N0UxQqVZFl9BQVfKkLdhRKIRVjldC6eOLajACstxhCXSb7P1z
 DtUNGxIN9b/0L8HBCoomnt2lgj29A2qNrQ3BtmpheB2HNSDBG9Su6KgovQ5q7H0R0NNE
 1P3Glo7pantquHUbRmCSVe2DiXkNxVx3QLCJ1TId5YcuVsvaUdQV19Yc3Uu7PPQpy4/z
 BmmWYLZcAWHNtDLS6igfj7f0s8577gt7qdr0ufcYrrgabzhvc/UGHOr7mV3Z/5pQC8F6
 PvEA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796384360; x=1796989160;
 h=content-transfer-encoding:content-type:cc:to:subject:message-id
 :date:from:in-reply-to:references:mime-version:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=jCJO/sJIn4eBV5zBnPa90PMvrYUgJavtm9UD/aTFaVw=;
 b=TOzDlSfdjPXuLy0VxwzsSEJuXXi1oFqLbYB5vezUWJ0/4afXA9KNCRi7fFm3oYVkIv
 jeP2aBvHRF9Wr+JyTI3FeKLo3DrF7kQ+13ZcNjCEnlk+oUX8fBpZkp2P5jI5GdOjNdwy
 /RoKFyU22J9s2IOrkQv1e/oe4527aYK/c2RNWclt2uPRfEMmdwWp+O0M4I093syTKkfT
 TEEcynveXSU1yapNJ44ZwicMoT4Yfpu2n/JArjv8y9AfS0QTTF//l12sgD2claLnrHVc
 2kL+DlOFNpB5Dr+dy16LFN6zhx+X+yfL1LMGwctMtY/f8PDrghEpJ8UI+0qavhbxNTg6
 4XcQ==
X-Gm-Message-State: APuU4Z+nXRWEm53y3l5Lr/EHUkgxOtSSAYujP2rdsvL5/c8yHkw9elxO
 UelmYAXGWV3ccJW4gAhDEXTKGAcxjBIUV91KVknRWj52YBtUP37a3eyvxTrjwguee8y4sofOAju
 VSsRvqwci3lv04mXf6SiLeqxiF8WJgx0=
X-Gm-Gg: AZFdTZcxPEn/zYLACVfj7R/3OXk9bSth8w3CAgVdv9AQFP3Qzws4RrEBJrOj3CdvNqM
 baJo+8vgpPGNrm2cLM0SfYOQxi1rGOQLgdeqJh0Z9botna9TsrD3v9pENu2mSn/STPg0GF0UpsE
 l2E/rIFqm2OTIDBxay3ruIXu8Vb/NYa+v+kt7mnl5z7pVCx0YfKNgp0+VZtBDW6gOsL/kxo5VeU
 Elu06BEQIOY7dVNjy0yrKVSNDlDiuDrOq+ZOS159XAfls/1JXD/5ton8jo9tzrCu//BmdBhXBLs
 KxngNo22Q/9SQXjHB3YrgawX40PNNXKceYyALN+xaJpoFs/7SHPDBlEDnW/RqABA+iAiB+08n54
 1BUE0XkDcaMFvkI3YDBRYSWMejHWD6noB40cg918EeCdTsuUO5JyxO+kE+ZIhjAzo4OCGDZrKDn
 MTTOfQzxi4X5Il5czxawJorPGkzw==
X-Received: by 2002:a05:6512:a86:b0:5bc:f2fb:f50c with SMTP id
 2adb3069b0e04-5c3861a9be2mr430558e87.53.1796384359998; Fri, 04 Dec 2026
 03:39:19 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261204104553.791059-1-ye.li@oss.nxp.com>
In-Reply-To: <20261204104553.791059-1-ye.li@oss.nxp.com>
From: Fabio Estevam <festevam@gmail.com>
Date: Fri, 4 Dec 2026 08:39:08 -0300
X-Gm-Features: Aa3M54qR87zdSkGh2dHvhXBd1AdAvglaNqS9nNbkPOhMk_vTyI9QXrg79wRiU7g
Message-ID: <CAOMZO5AkdmHpCrQ6fnTti-yPwenvNq=eVFJ3=rB7f4k-TT3oSA@mail.gmail.com>
Subject: Re: [PATCH 1/3] spi: fsl_lpspi: Add NXP LPSPI controller support
To: ye.li@oss.nxp.com
Cc: u-boot@lists.u-boot-project.org, peng.fan@nxp.com, uboot-imx@nxp.com, 
 alice.guo@nxp.com, ye.li@nxp.com, carlos.song@nxp.com
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
X-BeenThere: u-boot@lists.u-boot-project.org
X-Mailman-Version: 2.1.30
Precedence: list
List-Id: U-Boot discussion <u-boot.lists.u-boot-project.org>
List-Archive: <http://lists.u-boot-project.org/pipermail/u-boot/>
List-Post: <mailto:u-boot@lists.u-boot-project.org>
List-Help: <mailto:u-boot-request@lists.u-boot-project.org?subject=help>
List-Subscribe: <https://lists.u-boot-project.org/mailman/listinfo/u-boot>,
 <mailto:u-boot-request@lists.u-boot-project.org?subject=subscribe>
X-Spam-Status: No, score=-8.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	MAILING_LIST_MULTI,SPF_HELO_PASS autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Ye Li,

On Fri, Dec 4, 2026 at 7:40=E2=80=AFAM <ye.li@oss.nxp.com> wrote:
>
> From: Clark Wang <xiaoning.wang@nxp.com>
>
> Add driver-model support for NXP LPSPI controllers.
>
> Use GPIO chip selects and per/ipg clocks. Support polling transfers
> with 8-, 16- and 32-bit words. Native chip selects and DMA are not
> supported.
>
> Signed-off-by: Clark Wang <xiaoning.wang@nxp.com>
> Signed-off-by: Ye Li <ye.li@nxp.com>

> +config FSL_LPSPI
> +       bool "NXP LPSPI controller driver"
> +       depends on CLK && DM_GPIO
> +       help
> +         Enable the Low Power SPI controller found on NXP i.MX7ULP and
> +         i.MX8 SoCs. The driver supports polling transfers with 8-, 16-
> +         and 32-bit words. GPIO chip selects and the per and ipg clocks
> +         are required. Native chip selects and DMA are not supported.

Please enable at least one user for this driver.

Otherwise, it just becomes dead code.
