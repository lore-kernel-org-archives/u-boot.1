Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 940B4606A31D
	for <u-boot@archiver.kernel.org>; Wed, 16 Dec 2026 04:11:09 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=TgTxC0rm;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=WCh5LbeF
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id 6A72F405AA;
	Wed, 16 Dec 2026 04:11:09 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id PnT7w8JSzaT0; Wed, 16 Dec 2026 04:11:08 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org A7DA240B98
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797394268;
	b=LcvPwvllIy6Y7OXJ8usyRGTI7vYlKiVkQNcqnlqdZ53WDrMXQShYhBzoWxHNmlfylQtW
	 Ci6FDC5sP7iuWLC7hUSOlV55M+JTYIFH/00OLqhczzPP1BsylvIfx+kFeavnXRd5K0qAA
	 bL3LG2gM60seVxwyPawqIG3x75Pod2BLoEtWVXpHW3OPqbXLwIs44lLF+yHyh1eLgVmgd
	 faCPZx2CoIP7/3O7/yMZZopHndLbVvFNNCqyEBl2jnpx0b5I+8Fd4NpGWL/3lR8xzOuMI
	 2/xJCdvynmTQYSFIAkRoO4/W5gP4oorAdLINXWfGJAT6oek4hfeLMTn7QQ3FePdli7g==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797394268;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-BeenThere:X-Mailman-Version:Precedence:
	 List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Errors-To;
	bh=sFOUFvZnYKMuMgndYOnkCN8MlregaLdx3yJlrh8YB1o=;
	b=a4aCiF5f+xnApqzSvkCAeQXZE17bzm7E/NmxZeh89sDTvdXqZ/nfxMmoKF5QK6yyRupX
	 J5jgc1+rGig9wniyMw3paCA0fBJu/w65sOaz/tPRh7TdxZ85P1hxdEC0+0VR/LsNto0t6
	 p+a29N8KGfhhrxj6CtjXGq5jiMXqtrbfPkxsbWDzjYkDsWA0RD0Bwq91Gzq3ypz6+ZX7C
	 Y/4C61wHVyqyEl3GngRjEfGeVwfQuRxWIwSouK2agZ8hX/WLN46dJlxOWcvBbIF16sc9P
	 DHKquVfoC0n7ndIyaZk+RXIBBWgyAdHgGv4+TPRtwVpRbOAwEnVvwVFxsXH0wH1PoIg==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1797394268;
	bh=sFOUFvZnYKMuMgndYOnkCN8MlregaLdx3yJlrh8YB1o=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=TgTxC0rmrifPWC4emBHG3BGcC/cCua/bklO19uN35JL51zYR1uzwFl1DvPt4nvOkk
	 86INFsU3ztzVONMUoF8FdEhyNj4vd4I+VFtn4Lp+zCx+ef/GjUxugm8WqC5PAPNxzO
	 Ho+UQf1iHlv4Np2Dh/1CAceUiv4GVHFztMWqQhQ5jQVq4aJqYEvEILgzMmGty/vodD
	 ExPCwpTuApFll8cfOOPEyVgdIbvVvEvkf3VC2sq5KLZQxJWkOKcxXgrJf10SZjnsas
	 V+hwxYEKx94hTlOsm2ur/03tqHq3rR2kRsRXsjJv4TMidAq2FVKNTW81tjyhRCBhwL
	 Bo9v1RIZ8jT9w==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id A7DA240B98;
	Wed, 16 Dec 2026 04:11:08 +0000 (UTC)
Received: from smtp2.osuosl.org (smtp2.osuosl.org [IPv6:2605:bc80:3010::133])
 by lists1.osuosl.org (Postfix) with ESMTP id 067FC105
 for <u-boot@lists.u-boot-project.org>; Wed, 16 Dec 2026 04:11:06 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp2.osuosl.org (Postfix) with ESMTP id E0E1D40634
 for <u-boot@lists.u-boot-project.org>; Wed, 16 Dec 2026 04:11:05 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp2.osuosl.org ([127.0.0.1])
 by localhost (smtp2.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id d0PyKTQaqLhQ for <u-boot@lists.u-boot-project.org>;
 Wed, 16 Dec 2026 04:11:05 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp2.osuosl.org 4BA1D40677
Authentication-Results: smtp2.osuosl.org;
 arc=none smtp.remote-ip="2607:f8b0:4864:20::1329"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2607:f8b0:4864:20::1329; helo=mail-dy1-x1329.google.com;
 envelope-from=weihong.guan@gmail.com; receiver=<UNKNOWN> 
Authentication-Results: smtp2.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp2.osuosl.org;
 dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com
 header.a=rsa-sha256 header.s=20260707 header.b=WCh5LbeF
Received: from mail-dy1-x1329.google.com (mail-dy1-x1329.google.com
 [IPv6:2607:f8b0:4864:20::1329])
 by smtp2.osuosl.org (Postfix) with ESMTPS id 4BA1D40677
 for <u-boot@lists.u-boot-project.org>; Wed, 16 Dec 2026 04:11:04 +0000 (UTC)
Received: by mail-dy1-x1329.google.com with SMTP id
 5a478bee46e88-38a18d15c4cso2326351eec.1
 for <u-boot@lists.u-boot-project.org>; Tue, 15 Dec 2026 20:11:04 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1797394264; x=1797999064;
 darn=lists.u-boot-project.org; 
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=sFOUFvZnYKMuMgndYOnkCN8MlregaLdx3yJlrh8YB1o=;
 b=WCh5LbeFoSYHEzB8teL/Gky/Q4ybv50e1W8HLmeXAziFRG858EjxHAvOeeULmspGCi
 0OcRQGXSKFdieOwV8CQjoyAivOudsT1dNcENi6/gxHo+hrSBrXMw0iJWoyS3J+SBJJUK
 57OmWJ+dyDZwRwaRPwUh8HApsy2V466F38hDvtVeEj9OJ+8usuFjQWZ2/qAkaj69OL+U
 qRV85uB3nS4BOpPGbZljbXO8H4J4yTt7EYza5dns1T3cij+oTVSvWUfPwZHaoG11XZs0
 Dmlru+ZYOWrQYeVJKgoaQcsIuZElT3b9gIIhTtFqCRMCmu6BFgK9tKm+NnQzkLUV2dTk
 sAHg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797394264; x=1797999064;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=sFOUFvZnYKMuMgndYOnkCN8MlregaLdx3yJlrh8YB1o=;
 b=PXIzytM8vbWfy8CLS36hDynqw+LBCeqf7IJ2jZqvL7RMDmzBmArYBcOuuMPrPukd2M
 Et8jVIT4WQIyoDtzeClGy1KV1luGHZeeKlXYChzFJG4d1DWQEM3O0HBiTdkVGzUBDGwc
 HVnOk67xO+Fgdw6T/U5xDvJj9ScS8e6/R97VbUKfePvo2hdVa4R8d2G5DwZhRErRHipF
 cv66ns05YCBU98l/Fj22E7+ZIwXiUdSMiVhBVYK41Ze2LBWPVhQhRYXtoinw4Bjg2ZNC
 vyRM2KZn3RvOqKYZu/PWFbefML0yLF9hydl+BnUJV/SGGp9H3hGycTvYUq167cvaZ5DX
 CJPA==
X-Forwarded-Encrypted: i=1;
 AL+hErEmBC3J68+QXX8kNVivv0+ivAbEZ2CZ39O7nXZseSF4gQ6oiSFE+fY8La6D1i44ORc/++o2sDU=@lists.u-boot-project.org
X-Gm-Message-State: AB4q+uF76ZGnclODJBA1llu97SeUCok3an85UFHFjeMy+tGeTlsscYWR
 rzRB80OXQuwgkKOKvVbBgrWL6YaQ04RlzVa85rdnnVRhvxSytYl6x4Ki
X-Gm-Gg: AZFdTZcsK1lCixyZUea75nipuf5AJxwBYJAEJjTsEXZPfqs4Xv0Df/Q2cSycoQIG+2F
 CGWnOso7aoU6RzlM9jwGvwT/hqZV+mV+J4MptJoF7smp147/MssNfCuaI9A+m6wtOPcOdLYimiK
 Y8r4octB7aydtJelkMc7S1qRj/DQjOVGfmtr/dBWbN9WFnECjMZS99nVCg/o8I8HQDN9cgJa2+Q
 lm+xm4JdYx/2FbuvGogdqFAS26X/whmp9M8AA7Y+bgilMuShmMVyB1ZbYSLv/lhj6h1ZGqWqI64
 s5XM6+31x3r/jqlhavSwMc+jrXgl/UNDE84ZE7Xsl/yJMHO3JPy0ZZyvOmCvnPKpV/UXZApOXvL
 rkpYeDZQTR9CAZpeYl02pOewmqBuy5oSwQ0CrCGxqCFuGLAbvXGOXPOaEbsVwnRScCWRBMCsUQV
 /TSRb2FtC9gKVjaCbMp1CbNKm8qCPM+y6JCStIWhWDlfcmtRezizXtwKzjF/CdceQPWhNFjN9ND
 o3knO6EN0PFOjPRVgP7NrzwoOKypXtsSthzRXzwdE5UFrlxHTYPsnMxJ4Xv0VXP87adRO9fgKY1
 3fCgj5bJ029vFn7bmyMtYoQWsM09pAFykFJCq7mydGSbp89EPWcO0rqPJEy+KeLIFOBLfWBAEX/
 crYkNIGszMQBkXtJbVKKX
X-Received: by 2002:a05:7300:2201:b0:38a:4b1b:1b3 with SMTP id
 5a478bee46e88-38a542fb013mr2386188eec.20.1797394263774; 
 Tue, 15 Dec 2026 20:11:03 -0800 (PST)
Received: from localhost.localdomain ([96.44.128.241])
 by smtp.gmail.com with ESMTPSA id
 5a478bee46e88-38a41a9308esm8771440eec.28.2026.12.15.20.11.02
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Tue, 15 Dec 2026 20:11:03 -0800 (PST)
From: Weihong Guan <weihong.guan@gmail.com>
To: Vandhiadevan Karunamoorthy <vandhiadevan.karunamoorthy@oss.qualcomm.com>
Cc: Takahiro Kuwano <takahiro.kuwano@infineon.com>,
 Tom Rini <trini@konsulko.com>, Vignesh R <vigneshr@ti.com>,
 Javier Martinez Canillas <javierm@redhat.com>,
 Ilias Apalodimas <ilias.apalodimas@linaro.org>,
 Anurag Dutta <a-dutta@ti.com>,
 Michael Trimarchi <michael@amarulasolutions.com>,
 Udit Kumar <u-kumar1@ti.com>, Daniel Golle <daniel@makrotopia.org>,
 Eddie Cai <eddie.cai.linux@gmail.com>, Quentin Schulz <u-boot@0leil.net>,
 u-boot@lists.u-boot-project.org
Subject: Re: [PATCH v2 2/4] mtd: spi: sf_probe: bind SPI-NOR into MTD block
 subsystem
Date: Wed, 16 Dec 2026 04:10:42 +0000
Message-ID: <20261216041044.2116696-3-weihong.guan@gmail.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261023-series1-spinor-mtd-gpt-v2-2-5d29d32c1289@oss.qualcomm.com>
References: <20261023-series1-spinor-mtd-gpt-v2-0-5d29d32c1289@oss.qualcomm.com>
 <20261023-series1-spinor-mtd-gpt-v2-2-5d29d32c1289@oss.qualcomm.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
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
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,
	SPF_HELO_PASS,USER_AGENT_GIT autolearn=no autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Fri, Oct 23, 2026 at 03:17:16PM +0530, Vandhiadevan Karunamoorthy wrote:
> +config MTD_BLOCK_SIZE
> +	hex "MTD logical block size"
> +	depends on MTD_BLOCK
> +	default 0x1000

Hi Vandhiadevan,

With this patch the Rockusb reads that work with 1/4 and 3/4 fail
(RK3588 laptop, 8 MiB SPI NOR, rc4 plus local board patches, U-Boot
from RAM with "rockusb 0 mtd 0"; the whole series, plus one line of
mine in mtd_bind() setting bdesc->type to DEV_TYPE_HARDDISK, which is
0 already): the host gets "bad CSW signature" and no data. f_rockusb
sizes each transfer by the block device's blksz, and Rockusb hosts
count 512-byte sectors, so a 16-sector read makes U-Boot send 64 KiB
instead of 8 KiB. With CONFIG_MTD_BLOCK_SIZE=0x200 the whole NOR reads
back right again. So the 4 KiB default changes the sector size for
existing users of the mtd block device (rockusb, here), unless rockusb
learns to convert host sectors to blksz.

> +static int jedec_spi_nor_bind(struct udevice *dev)
> +{
> +	if (!CONFIG_IS_ENABLED(MTD_BLOCK))
> +		return 0;
> +
> +	return mtd_bind(dev, dev_get_plat(dev));
> +}

Since e8a7453824b7 ("mtd: bind an mtd_blk device for non-NAND MTD
masters", Daniel Cc'd), which is in your base, add_mtd_device() binds
an mtd_blk device for a SPI NOR too, so with this patch there are two.
"dm tree" with the series:

 blk           0  [ + ]   mtd_blk               |       |-- flash@0.blk
 blk           4  [   ]   mtd_blk               |       `-- flash@0.blk

With 1/4 and 3/4 alone, the existing one is what Rockusb uses here.
Could the block size become a setting of that device, with 512 as the
default? 4/4 I did not test (only reads here).

Thanks,
Weihong
