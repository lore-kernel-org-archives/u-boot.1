Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2E124606A31D
	for <u-boot@archiver.kernel.org>; Tue, 15 Dec 2026 13:51:26 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=OchvT9ek;
	dkim=pass (2048-bit key, unprotected) header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=bv8tnp12
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id D92D140AD0;
	Tue, 15 Dec 2026 13:51:25 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 9Pvn07-d2qMu; Tue, 15 Dec 2026 13:51:24 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 9CE39406CF
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797342684;
	b=Iwdzw3i+a63g1R/sijWwfuktH8USEkEosEU+MnCNvPzHYqo/cjqToc78PntnOcHL+ZMc
	 xWArTmeMMhtTWGPTvSSaeQTH6DCn3WQTE4irLe1Hs4rNqIW1Xh9SzHJ0huzGIq08feg5O
	 WT+AOJNO+sTqTrxLdDbyAt6kUaFD5EOK3DtPS1ZHGgdrCgfpp/i45oez+98Eo9IdfcnyW
	 66nqUqloNC7m9NxldGLw4zqwxeFS0VedVxKpZSHilJFj63/crQUVWV4HWxjlDK514Dj6N
	 viVK7GJJMeQYnHtgVQfsc1L2l8x2esp3JYokBj7mmXgzOi3xLR5FN3uGkOK22vHMoeA==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797342684;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 Received:Received:DKIM-Signature:Message-ID:Date:MIME-Version:
	 User-Agent:Subject:To:Cc:References:From:Content-Language:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-Last-TLS-Session-Version:
	 X-BeenThere:X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:
	 List-Archive:List-Post:List-Help:List-Subscribe:Errors-To;
	bh=lqSeYe9DuiJ1nCs/Q1vDqwSRrLZEuwNithH76xO67CE=;
	b=U32S++HMaienfwIdEKFThouCJZQgscNtdWfpu1wbBA5gHNjCZYJG3wLR96wGcRPmraqS
	 38KOoO3Dg/Zs1PSRqU/6S4Y0P8Dq/jIBxY7e/pd7yAOkEnVYqjTfJYSq3fFeKPIm0kcK1
	 lhWFgCA9in2+zAqyIOUr+T0IsqdHxuAvWPCagwt3+ZxGoEReUQOvXFG1IpTY7iYLdmASe
	 Wh4Uksf6Y5XWx86IizpRozFjD/VXLj3Gf32Rq9Tx+n19s9cz3L2Ch2s8inKcpfq7D2Ro1
	 PFAF9MM/SB/J52my8RD4L67rR2zbt1SrYRbnt2IFNykbNl2AkV4sADwKDdWGfQ3byLQ==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1797342684;
	bh=lqSeYe9DuiJ1nCs/Q1vDqwSRrLZEuwNithH76xO67CE=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=OchvT9ekIv1QoVdDUGmFXani/VWNbd1OhCNSLKbUkFNYZvoiNtY/nFz48X9yehdBq
	 98XGuh9+c6A9Yl/BHB1jrCs77guNLKJ23mNXEgpY7bEMsCjwAV9pFjKA6ZL4OrCzes
	 iY4B3dfa0vNDO08xd8aZK6cga0WfjLqZUPeQdU90WX50yIj2IDYZXqWW0FhZ8LY8Hj
	 HCneCjKtNvZ6qidyczzlKq4Sz8vU4Z3da6e5JMp5bKfzFfdIBiCvN7diC6rmqXcIpa
	 WnsHV3jxk2pTummi2Br1pBAm44qTMLsI5iLGTsB0ucn0ok4x0nFLT2Ij9+psZAmMOL
	 P/gEhPszx7zog==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id 9CE39406CF;
	Tue, 15 Dec 2026 13:51:24 +0000 (UTC)
Received: from smtp3.osuosl.org (smtp3.osuosl.org [IPv6:2605:bc80:3010::136])
 by lists1.osuosl.org (Postfix) with ESMTP id 9999EF3
 for <u-boot@lists.u-boot-project.org>; Tue, 15 Dec 2026 13:51:23 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp3.osuosl.org (Postfix) with ESMTP id 7F71760887
 for <u-boot@lists.u-boot-project.org>; Tue, 15 Dec 2026 13:51:23 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id HD7Ph5Y_fbf0 for <u-boot@lists.u-boot-project.org>;
 Tue, 15 Dec 2026 13:51:22 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 3BCD56087B
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=185.246.85.4
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=185.246.85.4;
 helo=smtpout-03.galae.net; envelope-from=maxime.chevallier@bootlin.com;
 receiver=<UNKNOWN> 
Authentication-Results: smtp3.osuosl.org;
 dmarc=pass (p=reject dis=none) header.from=bootlin.com
Authentication-Results: smtp3.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256
 header.s=dkim header.b=bv8tnp12
Received: from smtpout-03.galae.net (smtpout-03.galae.net [185.246.85.4])
 by smtp3.osuosl.org (Postfix) with ESMTPS id 3BCD56087B
 for <u-boot@lists.u-boot-project.org>; Tue, 15 Dec 2026 13:51:20 +0000 (UTC)
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
 by smtpout-03.galae.net (Postfix) with ESMTPS id D0E744E419C9;
 Tue, 15 Dec 2026 13:51:17 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
 by smtpout-01.galae.net (Postfix) with ESMTPS id A4E0760080;
 Tue, 15 Dec 2026 13:51:17 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon)
 with ESMTPSA id 22C89103C104D; Tue, 15 Dec 2026 14:51:11 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bootlin.com; s=dkim;
 t=1797342676; h=from:subject:date:message-id:to:cc:mime-version:content-type:
 content-transfer-encoding:content-language:in-reply-to:references;
 bh=lqSeYe9DuiJ1nCs/Q1vDqwSRrLZEuwNithH76xO67CE=;
 b=bv8tnp12iCqotPV3enzRYlj7kTaV2o/xQWkJX6j/jYwQklYS+dIDFmGBT74a29bt18TtQh
 7TLqL5Dkla4j33YwhbadztkKdl6ucZOrQa/wAN/jE1C352mPE1myYEQ0CHuls0mMh7xTHu
 aNFnay6hLCpUIkrJr9QOevFnsmwtQDe8JgLDcpIteg0QoTiTjtw+aCUFHea98NM6ZrGBWr
 rqBBTl1hj7TE3Y0o6/6uaY76zUdHV4A6S3EViLTB5Tq6D5mcpACQn9JRcmoEVZPsmBC0cL
 A4pYg4psIa6SmpgBcKwDfFzsOVX3c9OznuwonPRXPiwH6XHbeepq06ABhdEtfg==
Message-ID: <084f0906-334f-4cf3-9e0b-31122a4d3114@bootlin.com>
Date: Tue, 15 Dec 2026 14:51:10 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v2 2/4] net: pcs: Add Synopsys DesignWare XPCS driver
To: Akash Nair <akashn@marvell.com>, u-boot@lists.u-boot-project.org
Cc: Tom Rini <trini@konsulko.com>, Jerome Forissier
 <jerome.forissier@arm.com>, Ratheesh Kannoth <rkannoth@marvell.com>,
 Abishake Sivasanmugam <asivasanmuga@marvell.com>,
 Naveen Mamindlapalli <naveenm@marvell.com>,
 Peter Robinson <pbrobinson@gmail.com>, Marek Vasut
 <marek.vasut@mailbox.org>, Alice Guo <alice.guo@oss.nxp.com>,
 Simon Glass <sjg@chromium.org>
References: <20261215-pcs_mac_glue-v2-0-45e91f62aafc@marvell.com>
 <20261215-pcs_mac_glue-v2-2-45e91f62aafc@marvell.com>
From: Maxime Chevallier <maxime.chevallier@bootlin.com>
Content-Language: en-US
In-Reply-To: <20261215-pcs_mac_glue-v2-2-45e91f62aafc@marvell.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Last-TLS-Session-Version: TLSv1.3
X-BeenThere: u-boot@lists.u-boot-project.org
X-Mailman-Version: 2.1.30
Precedence: list
List-Id: U-Boot discussion <u-boot.lists.u-boot-project.org>
List-Archive: <http://lists.u-boot-project.org/pipermail/u-boot/>
List-Post: <mailto:u-boot@lists.u-boot-project.org>
List-Help: <mailto:u-boot-request@lists.u-boot-project.org?subject=help>
List-Subscribe: <https://lists.u-boot-project.org/mailman/listinfo/u-boot>,
 <mailto:u-boot-request@lists.u-boot-project.org?subject=subscribe>
X-Spam-Status: No, score=-12.6 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_PASS,USER_AGENT_SANE_1
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Akash,

On 12/15/26 06:45, Akash Nair wrote:
> Add a driver for the Synopsys DesignWare Ethernet PCS (DW XPCS) that
> implements the PCS uclass interface in <pcs.h>. It matches the existing
> "snps,dw-xpcs" binding.
> 
> The Clause 45 registers are accessed through the memory mapped
> indirect window ("indirect" reg, reg-io-width = <4>). The driver
> selects the page of each register and caches it.
> 
> Supported modes:
> - 1000BASE-KX with Clause 37 auto-negotiation
> - 10GBASE-R at fixed speed, without auto-negotiation
> - 10GBASE-KR with Clause 73 auto-negotiation
> 
> The driver is written from the Synopsys DesignWare Ethernet PCS
> databook. The Linux drivers/net/pcs/pcs-xpcs.c driver was used as a
> reference for the register names and for a few of the programming
> sequences and their handling.
> 
> The PCS is only probed. The MAC driver configures it with
> pcs_set_config().
> 
> Add documentation, and enable the driver in sandbox_defconfig so that
> it is build-tested.
> 
> Signed-off-by: Akash Nair <akashn@marvell.com>

[...]

> +Synopsys DesignWare XPCS Driver
> +===============================
> +
> +The driver in ``drivers/net/pcs/pcs-xpcs.c`` supports the Synopsys DesignWare
> +Ethernet PCS (DW XPCS). It is a driver of the PCS uclass, which is described
> +in :doc:`pcs`, and it matches the ``snps,dw-xpcs`` compatible. Its Kconfig
> +symbol is ``CONFIG_PCS_XPCS``, which depends on ``CONFIG_PCS``.
> +
> +Supported modes
> +---------------
> +
> +The driver supports the following combinations. Any other request is rejected
> +before the hardware is touched. A supported interface mode with another
> +negotiation mode fails with ``-EOPNOTSUPP``. An unsupported interface mode, or
> +a NULL config, fails with ``-EINVAL``. ``PCS_NEG_OUTBAND`` is not accepted for
> +any mode.
> +
> +=============================  ==============  ============  ===========
> +Interface mode                 neg_mode        Speed (Mbps)  Negotiation
> +=============================  ==============  ============  ===========
> +PHY_INTERFACE_MODE_1000BASEKX  PCS_NEG_INBAND  1000          Clause 37

802.3 section 36.2.5.2.7 Auto-Negotiation process says:

When the PCS is used with a PMD other than 1000BASE-KX,
see Clause 37 for a description of the Auto-Negotiation process
and Config_Reg contents.

(...)

When the PCS is used with a 1000BASE-KX PMD, see Clause 73 for a
description of the Auto-Negotiation process.

So for 1000BaseKX, we should use C73.

Are you sure what you want to use is actually 1000BaseKX and
not just 1000BaseX ?

> +PHY_INTERFACE_MODE_10GBASER    PCS_NEG_NONE    10000         none
> +PHY_INTERFACE_MODE_10GKR       PCS_NEG_INBAND  10000         Clause 73
> +=============================  ==============  ============  ===========

Maxime

