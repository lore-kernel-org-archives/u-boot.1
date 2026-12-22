Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 29BF9606A682
	for <u-boot@archiver.kernel.org>; Tue, 22 Dec 2026 14:53:36 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=mRSS7h0T;
	dkim=pass (2048-bit key) header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=S8J3raQP
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id E3AD880E25;
	Tue, 22 Dec 2026 14:53:35 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id x8ji3FwqMicC; Tue, 22 Dec 2026 14:53:34 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org A8CD780DE7
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797951214;
	b=DzkqBmgLJtz7Vl8mWFSYC/zZbJrivJoYeJlv2+ttK4wS4sq2t53V4jeRfYGaFCwIaZ6T
	 QmC2rh+sIXeQHhCl4cSBTryCcMJxVhaTrzg/Tg83DoBMK5JAKa+s5D6GycgqxaMUcZhqO
	 adqpYOuYAAcpz3C5w9DEOb4vWeGw73fQ0QJVDVhnNiLEsZdoHadguMI8G+ppiq3wJrrTn
	 n2HZ9v9uY6trjmsTw677veu9eH+wunjVEo8cnFingzuLMy9ay8BIvKP9R8n2ZZquV7gkV
	 edP37JB6hZNiNA3ME6YktXV+n5/aKHyYeqbwrQaQtBhf3LC4659MYjxRQ/bu4MknAyQ==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797951214;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 Received:Received:DKIM-Signature:From:To:Cc:Subject:In-Reply-To:
	 References:User-Agent:Date:Message-ID:MIME-Version:Content-Type:
	 X-Last-TLS-Session-Version:X-Mailman-Approved-At:X-BeenThere:
	 X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:Errors-To;
	bh=T9d6J45f8FLvjCTi5HOQyzY/Sp9SL/5HJDUY6StM9bU=;
	b=jFrYmYEjXedNWX1viGHk9bF90pZD5tHsp/VQNGLJpa++Y250w85zYveLpuIy1yKkGteB
	 pzOxMfdovLXqkCCE2eCqHXdCsuXsuFOkAYRyrHGgWKqgocubBtl3uDpOydnmDN826Ovja
	 97xgFunToxBeOoAu+WqHlWX2C/xj8CwlR2eWBeKUSjeIAYD3lxjZFPSQhGYHuJ7iph5Sy
	 XETUaqmw5uHty8r37UpE29HbzDmqa9UZ9416J97GdGDsSea6DRzGc9TlEf0P7tFuWhpVO
	 Jif2VJ5MqqLgv8UnyQs5bKoUdywzEbHY4dDNcgmUTPkGfCbH4KXyJ+zpXhkstxA8NbA==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1797951214;
	bh=T9d6J45f8FLvjCTi5HOQyzY/Sp9SL/5HJDUY6StM9bU=;
	h=From:To:Cc:Subject:In-Reply-To:References:Date:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=mRSS7h0TcuxxUoALB7HGzh3uc6Kl1DlAoVKdX40b1U8uFj6nHQHu3926IpTlU5tVA
	 kroBJwdukjQKXFx9kpl2z6iyj1Bnf5hM8bSQ9FN9nnGuADgh8en17YJDkE2npGqD71
	 qfEp3aUTzZxTWPB+ylUpCXsWg21E9twmVGR5FophT5a1+ahIJ3mKRqWSHDMjxOmeKD
	 4AvYlsd8C8MHMkcgn1L/JG+cG1MuiZsWr/A68Pmm9yM9lGttAawmRIZvP+khS4pZXJ
	 E+fprgDJ0HaWDxQZDl1oaOidMpn+odSR542QuD9M17YTRV3Ez/2miDDL1pQuqkPanm
	 BIfYwxhKtUfRA==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id A8CD780DE7;
	Tue, 22 Dec 2026 14:53:34 +0000 (UTC)
Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
 by lists1.osuosl.org (Postfix) with ESMTP id CCF2B35E
 for <u-boot@lists.u-boot-project.org>; Tue, 22 Dec 2026 14:26:38 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp4.osuosl.org (Postfix) with ESMTP id B26E74068F
 for <u-boot@lists.u-boot-project.org>; Tue, 22 Dec 2026 14:26:38 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id fx5wKbT4vzb3 for <u-boot@lists.u-boot-project.org>;
 Tue, 22 Dec 2026 14:26:37 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 402C840685
Authentication-Results: smtp4.osuosl.org;
 arc=none smtp.remote-ip=185.171.202.116
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=185.171.202.116;
 helo=smtpout-04.galae.net; envelope-from=miquel.raynal@bootlin.com;
 receiver=<UNKNOWN> 
Authentication-Results: smtp4.osuosl.org;
 dmarc=pass (p=reject dis=none) header.from=bootlin.com
Authentication-Results: smtp4.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256
 header.s=dkim header.b=S8J3raQP
Received: from smtpout-04.galae.net (smtpout-04.galae.net [185.171.202.116])
 by smtp4.osuosl.org (Postfix) with ESMTPS id 402C840685
 for <u-boot@lists.u-boot-project.org>; Tue, 22 Dec 2026 14:26:36 +0000 (UTC)
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
 by smtpout-04.galae.net (Postfix) with ESMTPS id 4929FC0A2B2;
 Tue, 22 Dec 2026 14:26:32 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
 by smtpout-01.galae.net (Postfix) with ESMTPS id C121C602E5;
 Tue, 22 Dec 2026 14:26:32 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon)
 with ESMTPSA id C658D103C103D; Tue, 22 Dec 2026 15:26:23 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bootlin.com; s=dkim;
 t=1797949588; h=from:subject:date:message-id:to:cc:mime-version:content-type:
 in-reply-to:references; bh=T9d6J45f8FLvjCTi5HOQyzY/Sp9SL/5HJDUY6StM9bU=;
 b=S8J3raQPmcknqoEu0o5BSwObgGplnEyTvBFiig16Hf9B5BDgRe7pK1bmN2EWXFz8xBumlS
 oOx8uR1q8pb0j+VlmBQGX7Sxq1RMlHRTAWHGrUqz2haMB5tMOsZPQ8F2usQLJhe3uo3OKM
 SZTr+d1tY+9y6fJWxL5eev4TcIoIftb2DYqanNGiKMJh4yTt9GqA5eBFwYATTaZwoyBtRt
 YaF2dxPy3uBdWs1QK0UReuTsf2PD/hSwifXydQya0so15KWrBkb/x6iJec5kK63dspqFhX
 7pU4pAopcuSMSIzpGc8h/mQISP0XC0lNPpO8ZAEqkO8BRhu9yCRCnlCHjIZSAQ==
From: Miquel Raynal <miquel.raynal@bootlin.com>
To: Maxime Chevallier <maxime.chevallier@bootlin.com>
Cc: Tom Rini <trini@konsulko.com>,  Vignesh R <vigneshr@ti.com>,  Takahiro
 Kuwano <takahiro.kuwano@infineon.com>,  u-boot@lists.u-boot-project.org,
 Naveen Mamindlapalli <naveenm@marvell.com>,  Subbaraya Sundeep
 <sbhatta@marvell.com>,  Bharat Bhushan <bbhushan2@marvell.com>,  Suneel
 Garapati <sgarapati@marvell.com>,  George Cherian <gcherian@marvell.com>,
 Thomas Petazzoni <thomas.petazzoni@bootlin.com>,  Paul Cercueil
 <paul.cercueil@bootlin.com>,  thomas.richard@bootlin.com,
 gregory.clement@bootlin.com
Subject: Re: [PATCH] mtd: spi-nor: macronix: add mx25um51245g
In-Reply-To: <20261222141512.1520740-1-maxime.chevallier@bootlin.com> (Maxime
 Chevallier's message of "Tue, 22 Dec 2026 15:15:11 +0100")
References: <20261222141512.1520740-1-maxime.chevallier@bootlin.com>
User-Agent: mu4e 1.12.12; emacs 30.2
Date: Tue, 22 Dec 2026 15:26:22 +0100
Message-ID: <87mrpx75o1.fsf@bootlin.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain
X-Last-TLS-Session-Version: TLSv1.3
X-Mailman-Approved-At: Tue, 22 Dec 2026 14:53:33 +0000
X-BeenThere: u-boot@lists.u-boot-project.org
X-Mailman-Version: 2.1.30
Precedence: list
List-Id: U-Boot discussion <u-boot.lists.u-boot-project.org>
List-Archive: <http://lists.u-boot-project.org/pipermail/u-boot/>
List-Post: <mailto:u-boot@lists.u-boot-project.org>
List-Help: <mailto:u-boot-request@lists.u-boot-project.org?subject=help>
List-Subscribe: <https://lists.u-boot-project.org/mailman/listinfo/u-boot>,
 <mailto:u-boot-request@lists.u-boot-project.org?subject=subscribe>
X-Spam-Status: No, score=-16.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 22/12/2026 at 15:15:11 +01, Maxime Chevallier <maxime.chevallier@bootlin.com> wrote:

> Add support for the mx25um51245g Macronix flash, a Octal SPI NOR flash
> with 64MiB of storage. It's the same family as the mx25uw51245g already
> supported.
>
> This was tested on Marvell CN10K CRB, however the controller doesn't
> support DTR here, so this capability only comes from what the datasheet
> says.
>
> Co-developed-by: Naveen Mamindlapalli <naveenm@marvell.com>
> Signed-off-by: Naveen Mamindlapalli <naveenm@marvell.com>
> Co-developed-by: Subbaraya Sundeep <sbhatta@marvell.com>
> Signed-off-by: Subbaraya Sundeep <sbhatta@marvell.com>
> Signed-off-by: Maxime Chevallier <maxime.chevallier@bootlin.com>
> ---
>  drivers/mtd/spi/macronix.c | 1 +
>  1 file changed, 1 insertion(+)
>
> diff --git a/drivers/mtd/spi/macronix.c b/drivers/mtd/spi/macronix.c
> index 9ca55fc4f99..3676399f47f 100644
> --- a/drivers/mtd/spi/macronix.c
> +++ b/drivers/mtd/spi/macronix.c
> @@ -48,6 +48,7 @@ static const struct flash_info macronix_nor_parts[] = {
>  	{ INFO("mx66uw2g345g",   0xc2843c, 0, 64 * 1024, 4096, SECT_4K | SPI_NOR_OCTAL_DTR_READ | SPI_NOR_4B_OPCODES) },
>  	{ INFO("mx66um1g45g",    0xc2803b, 0, 64 * 1024, 2048, SECT_4K | SPI_NOR_OCTAL_DTR_READ | SPI_NOR_4B_OPCODES) },
>  	{ INFO("mx66uw1g45g",    0xc2813b, 0, 64 * 1024, 2048, SECT_4K | SPI_NOR_OCTAL_DTR_READ | SPI_NOR_4B_OPCODES) },
> +	{ INFO("mx25um51245g",   0xc2803a, 0, 64 * 1024, 1024, SECT_4K | SPI_NOR_OCTAL_DTR_READ | SPI_NOR_4B_OPCODES) },
>  	{ INFO("mx25uw51245g",   0xc2813a, 0, 64 * 1024, 1024, SECT_4K | SPI_NOR_OCTAL_DTR_READ | SPI_NOR_4B_OPCODES) },
>  	{ INFO("mx25uw51345g",   0xc2843a, 0, 64 * 1024, 1024, SECT_4K | SPI_NOR_OCTAL_DTR_READ | SPI_NOR_4B_OPCODES) },
>  	{ INFO("mx25um25645g",   0xc28039, 0, 64 * 1024, 512, SECT_4K | SPI_NOR_OCTAL_DTR_READ | SPI_NOR_4B_OPCODES) },

Soon (once Bastien's work will land) this won't be needed, but for now
it is, so:

Reviewed-by: Miquel Raynal <miquel.raynal@bootlin.com>
