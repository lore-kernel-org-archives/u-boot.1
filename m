Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 93AF2606A333
	for <u-boot@archiver.kernel.org>; Tue, 22 Dec 2026 05:58:40 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=uOGQsB9g;
	dkim=pass (2048-bit key, unprotected) header.d=timmermann.space header.i=@timmermann.space header.a=rsa-sha256 header.s=MBO0001 header.b=s/8gV1ZS
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id 032D74046A;
	Tue, 22 Dec 2026 05:58:37 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id bgd7-zHraZRy; Tue, 22 Dec 2026 05:58:35 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 5F745403AE
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797919115;
	b=LbMrDsrk2lHWrKl1OXaU5wSLD3RkA3rU/3jkzu5Rccwr0T13nL6A2DD1OcgHLZ2/WQ9i
	 4pYs4z8ELfK5OnzeBzaHBRIuI5QjYtaJXdAjDniKKkDOr8PCcizLhx/XhrIFFM5Ddi7UE
	 ek7+pB/RGVXDLiOPCX2sZZlN28U3YmWN+joXEL7g9R13pUrjGsRRuq12IUQzJzCCpYEhy
	 SggLo3VPZhfnKjs+lqWBUxtue+RFcRJpxnyJK1a7iiEwS4O9xCXnTTGIiPuKEayfaaIk9
	 qbHWo/WICbscscqizhsvYpAsJnAYG3RI/twI2a/fcXqUq7EHOJnoRlc/z6o0CH95U2w==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797919115;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:X-Greylist:Received-SPF:Received:
	 Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:References:
	 MIME-Version:Content-Type:Content-Disposition:In-Reply-To:
	 X-Rspamd-Queue-Id:X-Mailman-Approved-At:X-BeenThere:X-Mailman-Version:
	 Precedence:List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Errors-To;
	bh=XDLFmyDA/yi/r35QlhGpjiF/uHbC6xOzsxefBEKsDiw=;
	b=fjpnP0fbTIuuXQCF74QXzW4S2rOmCSbFfIF/jTdhaRLXZ6hQSA2DnxEztJRp3d+ha6M/
	 nIvW3O17mVSkqgn1d+1BzSLcEd4RpzSQSFFCGroWBqxBo34jtAhig1owKJKbhPz6AQaPj
	 aXnRkaECy7KcDqBNMO/SkWJbznP8qvjwVCNc2W/SysPjn+BzFa5iCY1t0s82JjPKZ4/L1
	 YRD/UUSYgOszXplDgcB42ggqDYwseoDuLHYn+Xdw5UueG1NiABdr0TH0u9ySualATpY9A
	 1EVRNthmkbsdkJlL8RRJAodl3NFgQRx8mIxKor9GoCASLVBzeG8eD2N3Vy4Ecqwji6w==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1797919115;
	bh=XDLFmyDA/yi/r35QlhGpjiF/uHbC6xOzsxefBEKsDiw=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=uOGQsB9g6AAGwc2V3YRuRl5Z6I/mLImL6mcn4F42DEsdE9oq+rOoVsbUu9LbhY371
	 b0/hhZHt7tTVzGZXdmjcYtRhK8OBQe53WT7KeQp07tm5WLNJ4mxKFX07Du6n3yaii3
	 LghiVT1Rc6fs5XFRiJgSgV+5FiQLxV6T5NesAI8YrecOC2l1VW+G/GP4K34Ap/rkJ3
	 fU7DrMO1veCxRL4saorEKlMiy0JYdVTstktl09qnZfnt7EC+t+n347Wq8MvoESV2nN
	 +DRSHfH2evW0k0w0asmu+VN5yNndCJMwlTkojXsl97wa5AgavpAIy5OemSebt6FjUI
	 t1us9BvGPtTlw==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id 5F745403AE;
	Tue, 22 Dec 2026 05:58:35 +0000 (UTC)
Received: from smtp2.osuosl.org (smtp2.osuosl.org [IPv6:2605:bc80:3010::133])
 by lists1.osuosl.org (Postfix) with ESMTP id 6373CD3
 for <u-boot@lists.u-boot-project.org>; Tue, 22 Dec 2026 00:52:22 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp2.osuosl.org (Postfix) with ESMTP id 549FC400D2
 for <u-boot@lists.u-boot-project.org>; Tue, 22 Dec 2026 00:52:22 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp2.osuosl.org ([127.0.0.1])
 by localhost (smtp2.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id g_eI8Uvke8C8 for <u-boot@lists.u-boot-project.org>;
 Tue, 22 Dec 2026 00:52:21 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp2.osuosl.org 3F9A94008C
Authentication-Results: smtp2.osuosl.org; arc=none smtp.remote-ip=80.241.56.171
X-Greylist: delayed 599 seconds by postgrey-1.37 at util1.osuosl.org;
 Tue, 22 Dec 2026 00:52:20 UTC
Authentication-Results: smtp2.osuosl.org; dmarc=pass (p=reject dis=none)
 header.from=timmermann.space
Authentication-Results: smtp2.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=timmermann.space header.i=@timmermann.space
 header.a=rsa-sha256 header.s=MBO0001 header.b=s/8gV1ZS
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=80.241.56.171;
 helo=mout-p-201.mailbox.org; envelope-from=linux@timmermann.space;
 receiver=<UNKNOWN> 
Received: from mout-p-201.mailbox.org (mout-p-201.mailbox.org [80.241.56.171])
 by smtp2.osuosl.org (Postfix) with ESMTPS id 3F9A94008C
 for <u-boot@lists.u-boot-project.org>; Tue, 22 Dec 2026 00:52:19 +0000 (UTC)
Received: from smtp2.mailbox.org (smtp2.mailbox.org
 [IPv6:2001:67c:2050:b231:465::2])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519MLKEM768 server-signature RSA-PSS (4096 bits) server-digest
 SHA256) (No client certificate requested)
 by mout-p-201.mailbox.org (Postfix) with ESMTPS id 4jtbgk5SL6zMlHW;
 Tue, 22 Dec 2026 01:32:50 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=timmermann.space;
 s=MBO0001; t=1797899570;
 h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
 in-reply-to:in-reply-to:references:references;
 bh=XDLFmyDA/yi/r35QlhGpjiF/uHbC6xOzsxefBEKsDiw=;
 b=s/8gV1ZStSqMd/bOtXa7GqtMNOJ89WU3p0UFRKMqakZ1bCLvLBX7LDI7Fn7+SNIuG85Rhs
 UzcsWaOyjqX0e+1CcTnuuc2gOIS9VCcc274EJyIu6oAUkDsHk5wtUByU9cqEbbBrv7Bouv
 6D4o+jMAD4IYg5ePLBANCmfHCLFbqoeLbUiZoJ6RwWuV6oo5bFNOfxRbJDTWM4LFjWXNQh
 3W00hbsl1lsg/WqKKqf4iJKGdTg50UA5vtCxiCbsSLbnGAG4lXcnhEBjB3r2Shsj3chMDv
 xoTgdknBKYwnlxcVlBDFtzJxMrZyNiNoMrtRbAFlQ6g50HFc54Lmd0qGxZc5ng==
Authentication-Results: outgoing_mbo_mout; dkim=none;
 spf=pass (outgoing_mbo_mout: domain of linux@timmermann.space designates
 2001:67c:2050:b231:465::2 as permitted sender)
 smtp.mailfrom=linux@timmermann.space
Date: Tue, 22 Dec 2026 01:32:47 +0100
From: Lukas Timmermann <linux@timmermann.space>
To: Marek Vasut <marex@nabladev.com>, 
 Lukas Timmermann <foss@timmermann.space>, u-boot@lists.u-boot-project.org
Cc: Tom Rini <trini@konsulko.com>, Jaehoon Chung <jh80.chung@samsung.com>, 
 Peng Fan <peng.fan@nxp.com>, Quentin Schulz <quentin.schulz@cherry.de>, 
 Michal Simek <michal.simek@amd.com>, Johan Jonker <jbx6244@gmail.com>,
 Joy Zou <joy.zou@nxp.com>, 
 Ye Li <ye.li@nxp.com>, Raymond Mao <raymondmaoca@gmail.com>, 
 Vincent Jardin <vjardin@free.fr>
Subject: Re: [PATCH] power: Implement a simple smb347 to enable vbus on USB
Message-ID: <ayl8-EzBd4eSqCww@archstation>
References: <20261220-smb347-powerdomain-v1-1-c06398fbcbc1@timmermann.space>
 <ba994db4-480e-4a62-97c4-bddc8639db91@nabladev.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <ba994db4-480e-4a62-97c4-bddc8639db91@nabladev.com>
X-Rspamd-Queue-Id: 4jtbgk5SL6zMlHW
X-Mailman-Approved-At: Tue, 22 Dec 2026 05:58:32 +0000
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
	MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,SPF_HELO_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Mon, Dec 21, 2026 at 12:07:08AM +0100, Marek Vasut wrote:
> On 12/20/26 11:52 PM, Lukas Timmermann wrote:
> 
> return dm_i2c_read(dev, reg, buff, len);
>
> 
> return dm_i2c_write(dev, reg, buff, len);
>  
Ah. Makes sense! Will fix it in v2.
Thanks.

> 
> dev_dbg()
> 
Ack.

> > +	debug("%s: '%s' - found usb-vbus subnode\n", __func__, dev->name);
> > +
> > +	ret = device_bind_driver_to_node(dev, SMB347_REG_DRIVER, "usb-vbus",
> > +					 usb_vbus_node, &regulator);
> 
> return device_bind...();
> 

> 
> Are there already YAML DT bindings for this (in Linux) ?
> 
There are!
https://git.kernel.org/pub/scm/linux/kernel/git/torvalds/linux.git/tree/Documentation/devicetree/bindings/power/supply/summit,smb347-charger.yaml?h=v7.4
I will link them in v2.

> 
> Keep the list sorted.
> 
Obvious! Sorry. Will fix in v2.

> 
> return !!(pmic_reg_read() & SMB347_CMD_A_OTG_ENABLED);
> 
I see. Ack.

> > +static int smb347_reg_probe(struct udevice *dev)
> > +{
> > +	struct dm_regulator_uclass_plat *uc_pdata = dev_get_uclass_plat(dev);
> > +
> > +	uc_pdata->type = REGULATOR_TYPE_OTHER;
> 
> What does this do ?
> 
This mirrors what I've seen in tps65090. None of the other regulator
types fit my specific function here. With my specific board, the
regulator is set to min = max = 5V but is switchable in contrast to a
fixed regulator.
I'm not sure, what this type actually changes and we could remove it if
you think it should be omitted.
