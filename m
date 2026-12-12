Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8F1FB606A31A
	for <u-boot@archiver.kernel.org>; Sat, 12 Dec 2026 09:52:08 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=aEjYmRsC;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=OnhvrpGi
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id 65A7F80D3F;
	Sat, 12 Dec 2026 09:52:08 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id IxHILjzF783q; Sat, 12 Dec 2026 09:52:08 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org BDA0280D60
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797069127;
	b=ExF/VrGCipMdUUx5Sp0DDXUONa1MreeaV3Lm4b62/0fGwEXlm6E1CgrO9OYsO3TyNerS
	 WbkngIbWQo3U8HjMQyYalUJohHyeCsps0B65fjYIteZmrQ5VGRAsVLa4FZj16H5d3n9we
	 m5EnHcmvgNAumilP1FwVyA/55gyo8CxCVUGBA3tN0hOYtRG1jrt4yKINk0PWDNJ7Y/8fq
	 iQWWzCyUzH7R/YevE3dL16rmXf9VLbFpPeSPOAW9lzhbCEHdtVlofTY7ufUxnMkn5Tpwc
	 j2oQbGpMbFOZFlqHWeRzeNG88yMSyice2IneeWf5JtsVOAjrH8jJxvzmj8dGZHCu2AA==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797069127;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:References:
	 MIME-Version:Content-Type:Content-Disposition:In-Reply-To:X-BeenThere:
	 X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:Errors-To;
	bh=jLQZfMWcsjtRZM3+Yb8mF7AZyw6n1yB2ekAmCk0UqBk=;
	b=rfYyt78FfHrhocymmOojW2f5vTmMEaXCjN9blOWOaIB2HwNZDqZUjDvI0pg9NS47XccV
	 R28EA4rzNLVyUbrQV4EHv2I1naF6MAB6cqRpL5AaLUT2mZlcfwo+zpbyzMbJunVzv4NTT
	 lzrz1CxKrzYR3aHMr7Rd2Q18P2JZybUA6KyiLsjVcVcE85gstjg7g6PZ2klJMvOmK7ZWx
	 +vsaI1xQE6Av0NUdDHU4KZgcH09DrqC3iiG6sII/d0j/CQbqda4opRzR/Mh0NNgoWKy/c
	 CFtwODFTmnMW6IqBg9+C2WS+DZ6lWMsLuqwMuQueIyqJfy0b75lNhk0OJG0YK/vrhHQ==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1797069127;
	bh=jLQZfMWcsjtRZM3+Yb8mF7AZyw6n1yB2ekAmCk0UqBk=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=aEjYmRsCPeuONMOymomegaToqFD796q0i0BY+vOi95earkmMsuzfn1jZOTZaQraDq
	 KG4pyxRunY2XQieDS88XoXJ79SRZrmMCOPOHrzWGFFaAvqKP+nkD95nx7Vqtp2RxIr
	 6lGknrIBsZuecE6GHTEUdEezdn1DFPIvSBldwfUA4VVuSGCbNECiE/F+xfgT00Wbag
	 9ucwBaM+vpHcBA4fA6Z3HpRCU7rNjjWt2UbXZkJqrukp+pzhRirTxWdEVmB68yeRF7
	 X6gc1g2UymjhwxnnJ3oTKYaPB1pVqd3RTB/7fKS0K+H2b5rm7dA0jQQBwvwf+pe2aC
	 AYOkIR0VNGl4Q==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id BDA0280D60;
	Sat, 12 Dec 2026 09:52:07 +0000 (UTC)
Received: from smtp2.osuosl.org (smtp2.osuosl.org [IPv6:2605:bc80:3010::133])
 by lists1.osuosl.org (Postfix) with ESMTP id 17CE0325
 for <u-boot@lists.u-boot-project.org>; Sat, 12 Dec 2026 09:52:07 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp2.osuosl.org (Postfix) with ESMTP id 09BCA400CE
 for <u-boot@lists.u-boot-project.org>; Sat, 12 Dec 2026 09:52:07 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp2.osuosl.org ([127.0.0.1])
 by localhost (smtp2.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id XbglVMA4ZdbZ for <u-boot@lists.u-boot-project.org>;
 Sat, 12 Dec 2026 09:52:06 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp2.osuosl.org 59C564007C
Authentication-Results: smtp2.osuosl.org;
 arc=none smtp.remote-ip=172.234.252.31
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=172.234.252.31;
 helo=sea.source.kernel.org; envelope-from=dlan@kernel.org; receiver=<UNKNOWN> 
Authentication-Results: smtp2.osuosl.org; dmarc=pass (p=quarantine dis=none)
 header.from=kernel.org
Authentication-Results: smtp2.osuosl.org;
 dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org
 header.a=rsa-sha256 header.s=k20260515 header.b=OnhvrpGi
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
 by smtp2.osuosl.org (Postfix) with ESMTPS id 59C564007C
 for <u-boot@lists.u-boot-project.org>; Sat, 12 Dec 2026 09:52:05 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id 6DF6543D08;
 Sat, 12 Dec 2026 09:52:05 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D15671F00936;
 Sat, 12 Dec 2026 09:52:04 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797069125;
 bh=jLQZfMWcsjtRZM3+Yb8mF7AZyw6n1yB2ekAmCk0UqBk=;
 h=Date:From:To:Cc:Subject:References:In-Reply-To;
 b=OnhvrpGi+MOx8upDXpHb1PL4Ih1J6zeGpc3rNWDB2GiA5NIelNjCBik1llEV5k5Kn
 mfYt0k9usPGVwxvimKg36QG2RgbBhiu+ZCHy0ZUXRlyYP4Q6weJpMTiJhI/N52DnQS
 l1mmgzX86WD2fmOAfZ1orsZAPL1v4LBMvvoNTEN2ly4wO++jVSfEWtvq56dHgROqza
 pcrgh/oZOw3FHdniDZw2J3D57YUINoae4zO3LcShhC7xyw7+/SetFuaubojQguYSnu
 BssbjCsWi4oqfjsOPP1EDyknRncRDw69q+2gVapP6yeTipGO4fUtkyRFhu/2v2AFk1
 6Y/5DuLDr0qiQ==
Date: Sat, 12 Dec 2026 09:52:00 +0000
From: Yixun Lan <dlan@kernel.org>
To: Anand Moon <linux.amoon@gmail.com>
Cc: u-boot@lists.u-boot-project.org,
 Guillaume La Roque <glaroque@baylibre.com>,
 Junhui Liu <junhui.liu@pigmoral.tech>,
 Dave Klotz <DaveWK225@protonmail.com>,
 Eric Chung <eric.chung@riscstar.com>,
 Hung-Chun Tseng <alan.tseng.cs@gmail.com>,
 E Shattow <e@freeshell.de>, Tom Rini <trini@konsulko.com>,
 Guodong Xu <guodong@riscstar.com>,
 Raymond Mao <raymond.mao@riscstar.com>, u-boot-spacemit@groups.io
Subject: Re: [PATCH v3 11/13] riscv: spacemit: k1: Enable GPIO, pinctrl and
 MMC UHS support
Message-ID: <20261212095200-GKH94693@kernel.org>
References: <20261127103030.4647-1-linux.amoon@gmail.com>
 <20261127103030.4647-12-linux.amoon@gmail.com>
 <179676114180.720960.7889882087816014257.b4-review@b4>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
In-Reply-To: <179676114180.720960.7889882087816014257.b4-review@b4>
X-BeenThere: u-boot@lists.u-boot-project.org
X-Mailman-Version: 2.1.30
Precedence: list
List-Id: U-Boot discussion <u-boot.lists.u-boot-project.org>
List-Archive: <http://lists.u-boot-project.org/pipermail/u-boot/>
List-Post: <mailto:u-boot@lists.u-boot-project.org>
List-Help: <mailto:u-boot-request@lists.u-boot-project.org?subject=help>
List-Subscribe: <https://lists.u-boot-project.org/mailman/listinfo/u-boot>,
 <mailto:u-boot-request@lists.u-boot-project.org?subject=subscribe>
X-Spam-Status: No, score=-11.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,MAILING_LIST_MULTI,
	SPF_HELO_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Anand,

On 21:19 Tue 08 Dec     , Guillaume La Roque wrote:
> On Fri, 27 Nov 2026 10:30:10 +0000, Anand Moon <linux.amoon@gmail.com> wrote:
> 
> Hi Anand,
> 
> >
> > diff --git a/configs/spacemit_k1_defconfig b/configs/spacemit_k1_defconfig
> > index a6d0ba6153ce..8e41384a3e19 100644
> > --- a/configs/spacemit_k1_defconfig
> > +++ b/configs/spacemit_k1_defconfig
> > @@ -122,3 +122,10 @@ CONFIG_USB_DWC3_GENERIC=y
> >  CONFIG_USB_STORAGE=y
> >  CONFIG_USB_ONBOARD_HUB=y
> >  CONFIG_SPL_LIB_RATIONAL=y
> > +CONFIG_SPL_GPIO=y
> 
> These lines are appended at the end instead of following the Kconfig
> order. "make savedefconfig" also drops CONFIG_SPL_DM_GPIO=y (default y)
> and the existing CONFIG_SPACEMIT_GPIO=y and CONFIG_PINCTRL_SPACEMIT_K1=y,
> which the new SPL options now select.
> 
> 
Agree, then copy defconfig back to configs/spacemit_k3_defconfig

Also, Can you check if CONFIG_MMC_SDHCI_ADMA=y works? the SpacemiT
MMC controller support ADMA.

-- 
Yixun Lan (dlan)
