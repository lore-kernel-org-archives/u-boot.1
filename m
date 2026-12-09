Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DCACF606A32D
	for <u-boot@archiver.kernel.org>; Wed,  9 Dec 2026 16:59:54 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=B4P6Vq1N;
	dkim=pass (2048-bit key) header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=dzzO7k2r
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id B32868129F;
	Wed,  9 Dec 2026 16:59:54 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id D_01zZGIH7xC; Wed,  9 Dec 2026 16:59:53 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 434AE811B5
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796835593;
	b=Pfi0Uuz2aPdnxgrDfXnmTstSwunHbbJ8GzIedkdiLMhd07Y6JLy5ItBrYaBCDR9+OaUK
	 hRJe/MTICC4oodJhXtfbF7hax/It8SG0WEdpjoiOUW8I8PM5NWsGZ/CFF4/LDMri22cgI
	 roriRqLTcddBWfBNyKy0m2Pgg/rkaNA7EaJ4qCUCbihBGQn5XTHaEcMjBORH2y3rFlml7
	 kSzMSxsPRF2fbBRDKdJLKAl0wGNd0kTIJY1z+EeatEr1rP5+dshezN3aadtHFz+QKGNcQ
	 qsprD8VgAez+Uyjuawqfg90PYLlR23PDX84wpTyoIh86oc89H78M+VP2sKqYP+RTiPw==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796835593;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Subject:From:To:Cc:In-Reply-To:
	 References:Date:Message-Id:X-Mailer:X-Developer-Signature:
	 X-Developer-Key:X-BeenThere:X-Mailman-Version:Precedence:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 Errors-To;
	bh=SsXeVBht1z0ZvazWqF7mMaZvYOmX/5s6wEsL6TQbkM0=;
	b=UR9e3uyMYFvqqJTLKiEnCKnKR6c0rmK8UbvqdUPglyqz42jXdvft9F2EbNzcKskCnPM2
	 x1mtgKc32b1cx27LzozIcle6GVE7/tDQ5sFPJ5B87IbA9HWTYElG9Qk9deU/fyZ5SPrGB
	 Jsh7sAKd3/0ACQxAC/qM5im2HiZHfZFDIESg5cbwgg8BbPLKYXTVAcBjG4cy5xeHwjzkA
	 OYy3m8dIFqx97Ev63iLUJq9znfSI5UA0KbO3+rw/bmW5pbQm4WJN3tgSefoy+9JPwKWA7
	 U2YV127acc/VuyjcNsD2G/jWzKhTd6m5cxWWsIq/ZNAXuDzgBgEdsACjdNNIMwydyew==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1796835593;
	bh=SsXeVBht1z0ZvazWqF7mMaZvYOmX/5s6wEsL6TQbkM0=;
	h=Subject:From:To:Cc:In-Reply-To:References:Date:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=B4P6Vq1N0Tr4RoIwoXIsa+A3fUvUqjFdI0Zb2q1J6P9QKQg/ErZ/RnJgkyof2PXXH
	 QkYex5mIe988pgPOdz5vkLTKTnTjZyWrjU6UzBN40Xkz0/7BCGX91ZAuYHsnJKYj5s
	 iVpcZS/hlYZ9zDHpQFlD0gsYgo3SiM2VwUqIB2K4FACV7c1dLttoycnSUB3GYm8XBz
	 XqqVnSTxXoXCJBsku5foJIv9Fe7qJyW8/dCyCXMTrMeQHW2/NMK+Q05NLYgBs+52Yj
	 TAK2xm5Oa+pkmV+/wbeKdUz58G8UxuwH3Py1r+gMWm7nrnDzgZQaACckgA2TFv2TOP
	 djQGdfCG07pCw==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id 434AE811B5;
	Wed,  9 Dec 2026 16:59:53 +0000 (UTC)
Received: from smtp2.osuosl.org (smtp2.osuosl.org [140.211.166.133])
 by lists1.osuosl.org (Postfix) with ESMTP id BAAB24DD
 for <u-boot@lists.u-boot-project.org>; Wed,  9 Dec 2026 16:59:47 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp2.osuosl.org (Postfix) with ESMTP id A0AB340048
 for <u-boot@lists.u-boot-project.org>; Wed,  9 Dec 2026 16:59:47 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp2.osuosl.org ([127.0.0.1])
 by localhost (smtp2.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id MuWtDj6kkE6o for <u-boot@lists.u-boot-project.org>;
 Wed,  9 Dec 2026 16:59:46 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp2.osuosl.org A18B1400B8
Authentication-Results: smtp2.osuosl.org;
 arc=none smtp.remote-ip="2607:f8b0:4864:20::330"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2607:f8b0:4864:20::330; helo=mail-ot1-x330.google.com;
 envelope-from=dlechner@baylibre.com; receiver=<UNKNOWN> 
Authentication-Results: smtp2.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=baylibre.com
Authentication-Results: smtp2.osuosl.org;
 dkim=pass (2048-bit key) header.d=baylibre.com header.i=@baylibre.com
 header.a=rsa-sha256 header.s=google header.b=dzzO7k2r
Received: from mail-ot1-x330.google.com (mail-ot1-x330.google.com
 [IPv6:2607:f8b0:4864:20::330])
 by smtp2.osuosl.org (Postfix) with ESMTPS id A18B1400B8
 for <u-boot@lists.u-boot-project.org>; Wed,  9 Dec 2026 16:59:43 +0000 (UTC)
Received: by mail-ot1-x330.google.com with SMTP id
 46e09a7af769-862b3a39d0dso640420a34.3
 for <u-boot@lists.u-boot-project.org>; Wed, 09 Dec 2026 08:59:43 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=baylibre.com; s=google; t=1796835583; x=1797440383;
 darn=lists.u-boot-project.org; 
 h=message-id:date:references:in-reply-to:cc:to:from:subject
 :content-transfer-encoding:content-type:mime-version:from:to:cc
 :subject:date:message-id:reply-to:content-type;
 bh=SsXeVBht1z0ZvazWqF7mMaZvYOmX/5s6wEsL6TQbkM0=;
 b=dzzO7k2rxw7/vDk4B29y4UkUyBTMpLEsHl/eBoWJg3lbfWBbc/Ria4oZdvXLwT0IDE
 Sr0TeiyN7VYDH9y1QWZTB14+o3EKUgVwdyMdyb0R4pIBb1hpo/GOck2Ku9aQN9LWiu5U
 VnoTEdM4gqfQsm/eVLJv0dA6LErA5N4H1inYDOiaUFNphrubWoDIWWTi23zELnXQYBcz
 rKwRtN+9RcQ4BsPRs8PcM4nKXML47qlVj/HubltdQm4gc0FB1sRj2wdHIxuGRuQteNu/
 7LhhBOL/bGt848n9pxMwtqtwSmlK4JNsAphMKCqXOL4Rh6GNLikHm3pRLHaApe1XuBat
 tikQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796835583; x=1797440383;
 h=message-id:date:references:in-reply-to:cc:to:from:subject
 :content-transfer-encoding:content-type:mime-version:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=SsXeVBht1z0ZvazWqF7mMaZvYOmX/5s6wEsL6TQbkM0=;
 b=qHs7IilBe9EnmkorMB76lrDkRYuj2GUfSEVfa5GiLbAY8z5FdW1CxLMZXHUedivtN9
 WxwVgEH2+bRl+Dfp8zC+vspulV41loTae15bL2Gr89srjZNkc/GDqCoBK147Gj4VzK7N
 LX+eAZ9zrN4+h5XK1IzapA/4B8H6ZpBMjzEpnIT1PuGaEaR7ELremoEScG7FhAwrLmBZ
 ygdmJsNFMZUBKHGGFIKHJFmalkWLBs5cpCM5FSz6Cl1DSDZq77gC2sVP/4ofA5B0TMlI
 Q+p9EfCcjS+7B3e40j34LZantBMTUdhcZhNwrDZX/iuAMFLN8qEpBmq9pDmKzyvVJu0L
 lT4A==
X-Forwarded-Encrypted: i=1;
 AL+hErEitZ+zZoRjJgt7qwCfLEgQ/L5WIO0GphW0S9ToKGLp25XzH1JZnf+ifnqBSgAXLyqloSlzDpo=@lists.u-boot-project.org
X-Gm-Message-State: APuU4Z+h1BNXVJqLRDaptj+yx/p/Tyj9MWfv0wHaaZ3IGDJFP8SEmNRF
 tnyKIZ87j/phs+1v2/5/jDx9TLCMfTGtrToApNybe7aYNOXaP24tZBGPpI1slMn43R4=
X-Gm-Gg: AZFdTZe9J0B3JwVAQnW8Iz6YYP2SuKpY7RXbaaV02xpH1InNDipFcaqpEkZ3qXJ/U7O
 ON5qwan7Y+A1Eoirap9lAGbYmsG4PCEs3DEhAvQNKLPPbyNUmULMb8wXr0BCx3N7b2Cey7ZJvxw
 04dRSWzjG1QMYj3YHXuJxRQHiQSl7QtfSv7+VISY+uAJlWR9cJZwqDd3VHCHcarkX3QE7VUqLkm
 Ph/y7w61o+sjQLWMrNQj4jo6LHjqkU54wd5bhUFBCBHbog5+V/w4KaJEn8S0O7QQJqVB5Q4ywAP
 HDUzxXGGrprM1WQA7aR+gqvkPBomeOpmXKyMY41/SkUgR3PUlhqWi/dE4rxfkZDD9genTFiUc66
 S5pe110IIdgDogfufdosIWmerjGQZA7p0wuazIBvN2vmHL2mr3sqg1jN+PvGGo7md5Ir9LZq+n1
 XJ2ySiqGw/YjqLc2k+86AvTytHvzozg5CyP8t4OP/LP0GYvPAzBBDQcFK8llBw906MaP80tGR3f
 9WOMSBi3fDfmhbx9fpglwLYX3kBjHH6xyFxurVMbq7P3kxf3S3joyERAF7DB7fCdmkqkmSpgQtF
 N6f3UZE7P5A3PgZHh1XybUq3pNZaAbA=
X-Received: by 2002:a05:6830:3114:b0:81b:9d18:75a with SMTP id
 46e09a7af769-8643c4f89bemr2731431a34.21.1796835582983; 
 Wed, 09 Dec 2026 08:59:42 -0800 (PST)
Received: from [127.0.1.1] ([2600:8803:e7e4:500:da8:53d:8309:1726])
 by smtp.gmail.com with ESMTPSA id
 46e09a7af769-8643d951cedsm2726286a34.10.2026.12.09.08.59.41
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Wed, 09 Dec 2026 08:59:42 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Subject: Re: [PATCH v3 2/6] fastboot: block: Add device selection syntax
From: David Lechner <dlechner@baylibre.com>
To: David Lechner <dlechner@baylibre.com>
Cc: Balaji Selvanathan <balaji.selvanathan@oss.qualcomm.com>, 
 Guillaume La Roque <glaroque@baylibre.com>, 
 Mattijs Korpershoek <mkorpershoek@kernel.org>, 
 Neil Armstrong <neil.armstrong@linaro.org>, u-boot@lists.u-boot-project.org, 
 Tanmay Kathpalia <tanmay.kathpalia@altera.com>, 
 Tom Rini <trini@konsulko.com>, Carlo Caione <ccaione@baylibre.com>, 
 Dmitrii Merkurev <dimorinny@google.com>, Peng Fan <peng.fan@nxp.com>, 
 Jaehoon Chung <jh80.chung@samsung.com>, 
 Julien Masson <jmasson@baylibre.com>, 
 Quentin Schulz <quentin.schulz@cherry.de>, 
 Igor Opaniuk <igor.opaniuk@oss.qualcomm.com>, 
 Simon Glass <sjg@chromium.org>, Sam Day <me@samcday.com>, 
 Francois Berder <fberder@outlook.fr>, 
 Vitor Sato Eschholz <vsatoes@baylibre.com>
In-Reply-To: <179510771079.2216103.5715688744743238662.b4-review@b4>
References: <20261115-fb_gpt-v3-0-7ddd7ef832f6@oss.qualcomm.com>
 <20261115-fb_gpt-v3-2-7ddd7ef832f6@oss.qualcomm.com>
 <179510771079.2216103.5715688744743238662.b4-review@b4>
Date: Wed, 09 Dec 2026 10:59:36 -0600
Message-Id: <179683557608.2113561.5985311394595006790.b4-reply@b4>
X-Mailer: b4 0.17-dev
X-Developer-Signature: v=1; a=openpgp-sha256; l=3673; i=dlechner@baylibre.com; 
 h=from:subject:message-id;
 bh=PGqi7LHPNdL0m/Pox5IdanQ9R3L3Yg/71PBpp63h5Ao=; 
 b=owEBhAF7/pANAwAKAcLMIAH/AY/AAcsmYgBrGYj4U03wJ8fNhB9Ua/zNrt/RAlkc8G6YdDZMV
 4/QsruX5MGJAUoEAAEKADQWIQTsGNmeYg6D1pzYaJjCzCAB/wGPwAUCaxmI+BYcZGxlY2huZXJA
 YmF5bGlicmUuY29tAAoJEMLMIAH/AY/AuBQH/21PaGYfblTm98mqd9MGQ6sbHlaUkpKvimuzkn6
 K1RXkxLnv1U9GkFQIaK02bmEgpbRN00qr3SAH89UGgZmsNUyYeb8GnTojUuJUu6qfAn3NWjkomD
 lLJTj3pSPLKkXy2CXtb/adqVEEQerQe9R4yjyTkZPnLMSSXoNlfUKCCRwX3mXIgG4XhNcYjsd9D
 OxG3qLFbFK69bJgFKwtihSduAAQVJmr6phWGzzXLYne276cJA8Vu71kRTpuOQV4HqubWuXLY6dy
 NLORwKAZVY1fm6tG/3Enqi+5pNalGByRzP1k83Sbr127xmDxiPNtKv4hnPteo7P4BtfpwZ+nkT1
 V+OU=
X-Developer-Key: i=dlechner@baylibre.com; a=openpgp;
 fpr=8A73D82A6A1F509907F373881F8AF88C82F77C03
X-BeenThere: u-boot@lists.u-boot-project.org
X-Mailman-Version: 2.1.30
Precedence: list
List-Id: U-Boot discussion <u-boot.lists.u-boot-project.org>
List-Archive: <http://lists.u-boot-project.org/pipermail/u-boot/>
List-Post: <mailto:u-boot@lists.u-boot-project.org>
List-Help: <mailto:u-boot-request@lists.u-boot-project.org?subject=help>
List-Subscribe: <https://lists.u-boot-project.org/mailman/listinfo/u-boot>,
 <mailto:u-boot-request@lists.u-boot-project.org?subject=subscribe>
X-Spam-Status: No, score=-19.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 2026-11-19 11:01 -0600, David Lechner wrote:
> > The block backend can only look up partitions by name on the device
> > set by CONFIG_FASTBOOT_FLASH_BLOCK_DEVICE_ID, so a board with more
> > than one device on the configured interface cannot flash or erase
> > partitions on the others.
> > 
> > Do the same as the MMC backend: look up the name on the default
> > device first, and if that fails, hand it to
> > part_get_info_by_dev_and_name_or_num(). This accepts "<dev>#<partname>"
> > to select a partition by name and "<dev>:<partnum>" to select it by
> > number, the same syntax used elsewhere in the disk layer. Since
> > fastboot_block_get_part_info() is shared by flash, erase and getvar,
> > all of them accept the new forms.
> > 
> > Example usage:
> >   fastboot flash 1#boot boot.img  # partition "boot" on device 1
> >   fastboot erase 1:3              # partition 3 on device 1
> >   fastboot flash boot boot.img    # partition "boot" on the default device
> > 
> > Signed-off-by: Balaji Selvanathan <balaji.selvanathan@oss.qualcomm.com>
> > ---
> > Changes in v3:
> > - Use '#' for name lookup to match the disk layer, instead of ':'
> > - Use part_get_info_by_dev_and_name_or_num() instead of a local parser,
> >   as fb_mmc.c does
> > - Move the NULL check fix to a separate patch
> > - Mention erase and getvar in the commit message
> > 
> > Changes in v2:
> > - Newly created in v2
> > - Has only device selection syntax related changes
> > ---
> >  drivers/fastboot/fb_block.c | 12 ++++++++----
> >  include/fb_block.h          |  4 ++++
> >  2 files changed, 12 insertions(+), 4 deletions(-)
> >
> > diff --git a/drivers/fastboot/fb_block.c b/drivers/fastboot/fb_block.c
> > index 16b94b8a0b2..fb0face0429 100644
> > --- a/drivers/fastboot/fb_block.c
> > +++ b/drivers/fastboot/fb_block.c
> > @@ -146,13 +146,17 @@ int fastboot_block_get_part_info(const char *part_name,
> >  		return -EINVAL;
> >  	}
> >  
> > +	/* First try a partition name on the default device */
> >  	*dev_desc = blk_get_dev(interface, device);
> > -	if (!*dev_desc) {
> > -		fastboot_fail("no such device", response);
> > -		return -ENODEV;
> > +	if (*dev_desc) {
> > +		ret = part_get_info_by_name(*dev_desc, part_name, part_info);
> > +		if (ret >= 0)
> > +			return ret;
> >  	}
> >  
> > -	ret = part_get_info_by_name(*dev_desc, part_name, part_info);
> > +	/* Then try <dev>#<partname> or <dev>:<partnum> */
> > +	ret = part_get_info_by_dev_and_name_or_num(interface, part_name,
> > +						   dev_desc, part_info, true);
> 
> I have been using this patch for some work I am doing and it is quite noisy.
> part_get_info_by_dev_and_name_or_num() prints for every partition:
> 
>   ** Bad device specification scsi foo_a **
>   ** Bad device specification scsi foo_a **
>   Couldn't find partition scsi foo_a
> 
> even though everything works fine. Should we only be calling this if e.g. the
> name contains '#' or ':' to avoid the irrelevant error messages?
> 
> 
> And second point on the same line of code. Passing true for allow_whole_dev
> means that "<dev>:0" selects the whole device, not just the first partition.
> None of the commit message, documentation (patch 6), or code comments mention
> this. I assume this was intentional so should just be documented.
> 
> -- 
> David Lechner <dlechner@baylibre.com>
> 

I forgot I had made this comment and that this is still outstanding, so I sent a
patch to "fix" it already. :-)

https://lore.kernel.org/u-boot/20261207-fastboot-multiple-flash-backends-v1-8-611b03ff70e5@baylibre.com/

-- 
David Lechner <dlechner@baylibre.com>
