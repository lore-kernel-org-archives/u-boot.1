Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C3EDA606A33A
	for <u-boot@archiver.kernel.org>; Sun, 13 Dec 2026 18:40:23 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=jFiUxMID;
	dkim=pass (2048-bit key) header.d=mailbox.org header.i=@mailbox.org header.a=rsa-sha256 header.s=mail20150812 header.b=LrBPQEXk
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id 99DB380DFF;
	Sun, 13 Dec 2026 18:40:23 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id BNPckos5nK4x; Sun, 13 Dec 2026 18:40:23 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org E5EBF80DF9
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797187223;
	b=JKy0EAK+7BjKizSm6+g4gvznM+2ygv+PhhADHNU4X3TEIvlQ0xaPl247PZ4Eq7Kindvz
	 Y8HsklCCdfGJ6gpH5N+XWUKIbwL5MNrlZ8Q/zmmTl5hyXfFRtb5Sdnvn7WGfsB6bGdebh
	 Z+uddYADHWpodK/12R304XMZY6BH+AJJn6WQ2qUOby6kR/+Li4xORAyEiUFxoRfyLlTdz
	 RGfq7P1+mGALBB2i42VM0z7gU7snQ+TD5FnO6CTwPF/kZRAawvIZvbAP6jFu/KyIr/6lg
	 nksgkQKy0bG01I+OcZZn8xyoRz1jx7zRj25WC1K63yOCn2/uBHwL5Fyn/fRa8eS1kAQ==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797187223;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:
	 References:Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-MBO-RS-META:X-MBO-RS-ID:X-BeenThere:
	 X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:Errors-To;
	bh=ai6VVkIG7Uhu1w76LqxKMm/7zDehoOYfIkLJmv/QFy4=;
	b=CZ5cSdtXhvklO8JnddiV87yYwy6L81Zhh6N4pKjfqum458rYjocI2lls0k535k5L1COA
	 B4WVFh9y4NOcdEm+T7Dn0EkimR6OyoskNQWEoP6QAA47kPzsD+AlQPqaJt2/w38tN+qHu
	 VESmHMvXYJ8u5duDagpcXheQ1w74cnmWtKQ9n+joN6pkMZjyJR4IHz6qEvA1rCkzE3ena
	 kr6E2/Rvm34YSfN8/WRMbaRO2LopyXwWVojZVXTbJmb735ESz2OnFxFNhuHJxtN/YBA3J
	 MTslD/qG16ijzWfaoPbcyVTFZfvGBs7LKsTY4SCiRBK+vfUExhbL7vtmCbBaq+GrnEg==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1797187223;
	bh=ai6VVkIG7Uhu1w76LqxKMm/7zDehoOYfIkLJmv/QFy4=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=jFiUxMIDEw+QYj4Ct7GOwvFRH0+B6euQsNEtDoH+LVm4JLxQdItu9rSOpeNiR3Sio
	 V8DtY+KhHQxr3jr0ECCtRs5IJ8Khte9r9iG1FBVbI6/bo+MLH/sqmk/4MFVx2O0Y29
	 8bRcRmfYRsKfMudHVJTm/vgdjLq5q4SVpVxO7MBNUymacX0LAN+KqpFQxBITkXPIfb
	 0zTJCb48YdL69rx6s3Th+EiJLOFs6iaxYHIa6wwXJJ82x6d6AAKnLvaAm/XknZjg3a
	 l9iEqXc/HCzz/YxwqmO1zGvViZdz+TAjc9s3Kco2ZsZFc+epPk4nDVbkXnv42qvPzD
	 mq5iEEGaugoRg==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id E5EBF80DF9;
	Sun, 13 Dec 2026 18:40:22 +0000 (UTC)
Received: from smtp2.osuosl.org (smtp2.osuosl.org [IPv6:2605:bc80:3010::133])
 by lists1.osuosl.org (Postfix) with ESMTP id 09F4E364
 for <u-boot@lists.u-boot-project.org>; Sun, 13 Dec 2026 18:40:22 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp2.osuosl.org (Postfix) with ESMTP id EF74E400CD
 for <u-boot@lists.u-boot-project.org>; Sun, 13 Dec 2026 18:40:21 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp2.osuosl.org ([127.0.0.1])
 by localhost (smtp2.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 3FegV3lzRR5h for <u-boot@lists.u-boot-project.org>;
 Sun, 13 Dec 2026 18:40:21 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp2.osuosl.org A4AE2400C7
Authentication-Results: smtp2.osuosl.org; arc=none smtp.remote-ip=80.241.56.151
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=80.241.56.151;
 helo=mout-p-101.mailbox.org; envelope-from=marek.vasut@mailbox.org;
 receiver=<UNKNOWN> 
Authentication-Results: smtp2.osuosl.org;
 dmarc=pass (p=reject dis=none) header.from=mailbox.org
Authentication-Results: smtp2.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=mailbox.org header.i=@mailbox.org header.a=rsa-sha256
 header.s=mail20150812 header.b=LrBPQEXk
Received: from mout-p-101.mailbox.org (mout-p-101.mailbox.org [80.241.56.151])
 by smtp2.osuosl.org (Postfix) with ESMTPS id A4AE2400C7
 for <u-boot@lists.u-boot-project.org>; Sun, 13 Dec 2026 18:40:20 +0000 (UTC)
Received: from smtp1.mailbox.org (smtp1.mailbox.org
 [IPv6:2001:67c:2050:b231:465::1])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519MLKEM768 server-signature RSA-PSS (4096 bits) server-digest
 SHA256) (No client certificate requested)
 by mout-p-101.mailbox.org (Postfix) with ESMTPS id 4jnXDc5Z3Sz8v5Q;
 Sun, 13 Dec 2026 19:40:16 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=mailbox.org;
 s=mail20150812; t=1797187216;
 h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
 content-transfer-encoding:content-transfer-encoding:
 in-reply-to:in-reply-to:references:references;
 bh=ai6VVkIG7Uhu1w76LqxKMm/7zDehoOYfIkLJmv/QFy4=;
 b=LrBPQEXkRIgELx9rLJ1LfLZfCAYKbsz8YZjYz0pO9wxyvDYgN+R9+aiIu4/S6ce7VVlWYQ
 ZrcEz97btz5hA81hgRraF0SB7BFFFIRDTBXj44BK3JNn1dDYTHSXyOOLqrbOQGt61vV871
 cZiK5wUrQY0QLOt1IldFbCX/aMgT8tVneXJrgV8tGq/Oh9G3Sw/Bg7rpUYnSlC0cgee44Q
 An95FxU1OagBTRyPTsVWAtsko+Y19ttJZ8sSErfRsTLrb9WtssNULSdsrUwokKGrToB+uY
 QEvwibVJy+5/djinzdaTXa9WkGClz4FKJZauc1foldINbMoOOOnzll1+YASJPg==
Message-ID: <d3272bd6-81f7-4234-bcf0-95a8d96dab7a@mailbox.org>
Date: Sun, 13 Dec 2026 19:40:14 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH] arm64: renesas: Disable DM_SPI_FLASH on Renesas R-Car
 Gen3 Salvator-X(S) and ULCB
To: Tom Rini <trini@konsulko.com>,
 Marek Vasut <marek.vasut+renesas@mailbox.org>
Cc: u-boot@lists.u-boot-project.org, Nobuhiro Iwamatsu <iwamatsu@nigauri.org>
References: <20261213135841.152517-1-marek.vasut+renesas@mailbox.org>
 <20261213171703.GG3263933@bill-the-cat>
Content-Language: en-US
From: Marek Vasut <marek.vasut@mailbox.org>
In-Reply-To: <20261213171703.GG3263933@bill-the-cat>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-MBO-RS-META: oe5jyngtzq8owym6rr17dmo6adpcdrhm
X-MBO-RS-ID: 9b70486435be82cb8de
X-BeenThere: u-boot@lists.u-boot-project.org
X-Mailman-Version: 2.1.30
Precedence: list
List-Id: U-Boot discussion <u-boot.lists.u-boot-project.org>
List-Archive: <http://lists.u-boot-project.org/pipermail/u-boot/>
List-Post: <mailto:u-boot@lists.u-boot-project.org>
List-Help: <mailto:u-boot-request@lists.u-boot-project.org?subject=help>
List-Subscribe: <https://lists.u-boot-project.org/mailman/listinfo/u-boot>,
 <mailto:u-boot-request@lists.u-boot-project.org?subject=subscribe>
X-Spam-Status: No, score=-17.6 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	USER_AGENT_SANE_1 autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 12/13/26 6:17 PM, Tom Rini wrote:
> On Sun, Dec 13, 2026 at 02:58:10PM +0100, Marek Vasut wrote:
> 
>> The SPI NOR support is not used on either device, since neither device
>> enables SPI NOR connected to RPC in their board DTs. Disable remaining
>> CONFIG_DM_SPI_FLASH to free up about 20 kiB in the resulting binary.
>>
>> Signed-off-by: Marek Vasut <marek.vasut+renesas@mailbox.org>
>> ---
>> Cc: Nobuhiro Iwamatsu <iwamatsu@nigauri.org>
>> Cc: Tom Rini <trini@konsulko.com>
>> Cc: u-boot@lists.u-boot-project.org
>> ---
>>   configs/rcar3_salvator-x_defconfig | 1 +
>>   configs/rcar3_ulcb_defconfig       | 1 +
>>   2 files changed, 2 insertions(+)
> 
> Thanks. This will certainly keep the problem from recurring :)
I think so too. Please pick this for next too.
