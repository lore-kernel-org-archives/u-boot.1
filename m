Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 07285606A31C
	for <u-boot@archiver.kernel.org>; Mon, 30 Nov 2026 07:58:25 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=PXk4dBPO;
	dkim=pass (2048-bit key, unprotected) header.d=nabladev.com header.i=@nabladev.com header.a=rsa-sha256 header.s=dkim header.b=YSdgicFO
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id B5D66405AC;
	Mon, 30 Nov 2026 07:58:24 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id P4w9deG5lUOH; Mon, 30 Nov 2026 07:58:24 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org BE15A405A6
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796025503;
	b=dzyQMrBqh+/R3Ey/le8dPFvicDIoa9UX5ekyl0tgCzM69cBGQ2T23UEQwD9xAAwXYx5W
	 j/fJO6GO13nCsN6j6pzP5JysHgWJiU8sr4hTXxLciNTl+NvHj1LPJcfuGAsLb2hbREUpL
	 0KvPE8RgtAuHablnmEhMHt2E17MMirVgrxnuvS1wo+aUs7ztDNb3Gxr1jvvOYT3RwheBK
	 lzZvMqNj2xGo+F22CoDsaTbAUP/kPNgCkE83OkR4tqeJime9+3FNYyBV+jVfMkX2z8zyb
	 MbWZPYMP47yeDrVlC22PetWt/a0iJOO4cRiVlK1HXCnb5dexBAp4G8pTFnENknlBRjQ==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796025503;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:Message-ID:Date:MIME-Version:User-Agent:
	 Content-Language:From:To:Cc:References:Subject:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-Last-TLS-Session-Version:
	 X-BeenThere:X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:
	 List-Archive:List-Post:List-Help:List-Subscribe:Errors-To;
	bh=ycBLWPFDp71g/C5QzAQXUoGaRfxhuH2obLF69MymESI=;
	b=qZ5rwPqwDlEm+jvefDYARjM6PHUhxIoroZ5UXa83gJOxgFHAUL0iNAbNGBR2UT6X2iYP
	 JX34M23W2Ay25AhVPurDz/WftfnDiVlI4PhxXh8RMX/vei172o4/M2U7UeNnePWPW5gCO
	 GCaIGBC4ZqnmITuwwV3PbR+Al0wc0VBUviz4VcVW45+06nhEFf7ATfRBK+ICHCH+CAiUR
	 jWBOBMnXAXb91yLSoFDEdNPiBluRcYVDlVjMU6yYTGFlK7AKf6E8cmCGCr2uD0VZlQZGh
	 aZ0YhiT7G91luwVavEE/I7iJp+feK9QU00AzCUvCOZnBGNvwes+La7WKBYjr632l9lw==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1796025503;
	bh=ycBLWPFDp71g/C5QzAQXUoGaRfxhuH2obLF69MymESI=;
	h=Date:From:To:Cc:References:Subject:In-Reply-To:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=PXk4dBPOrsifpOs+mLGa+mv1H7NB3HF1Cs0AFLSlVx1vvmIKZhcpHt9bg2qbCBZEC
	 /Uz/4QN9ka2VzpcuebVQ6uev/yQXiJAPj5tR58YtZ6n3qZl0J5C7cXAmpSZ9gkq4sc
	 JZOolqdYGvUggCIhFoIZYDFBZtYDBqjgI0zOveQCzFhLC/DSMq+iWgZk3+jYtfiPrm
	 80AnVi8Yw35NkRoHtROuIs8iLrL9+LHYuny9Po9V31Pf2uW47FdEzHEnYVB+NFpTMh
	 qmftGFQjPVfXcDeLhPUtd4oJacj64aiMN4hC+BaNpFXJNdI3kJg7X+pIOJuENgc7S/
	 DNVaY7+QjwCqQ==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id BE15A405A6;
	Mon, 30 Nov 2026 07:58:23 +0000 (UTC)
Received: from smtp2.osuosl.org (smtp2.osuosl.org [140.211.166.133])
 by lists1.osuosl.org (Postfix) with ESMTP id 37E84472
 for <u-boot@lists.u-boot-project.org>; Mon, 30 Nov 2026 07:58:22 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp2.osuosl.org (Postfix) with ESMTP id 3591B400AA
 for <u-boot@lists.u-boot-project.org>; Mon, 30 Nov 2026 07:58:22 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp2.osuosl.org ([127.0.0.1])
 by localhost (smtp2.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id KFV6OCY_cCHc for <u-boot@lists.u-boot-project.org>;
 Mon, 30 Nov 2026 07:58:21 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp2.osuosl.org C169940098
Authentication-Results: smtp2.osuosl.org;
 arc=none smtp.remote-ip=178.251.229.89
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=178.251.229.89;
 helo=mx.nabladev.com; envelope-from=hs@nabladev.com; receiver=<UNKNOWN> 
Authentication-Results: smtp2.osuosl.org; dmarc=pass (p=reject dis=none)
 header.from=nabladev.com
Authentication-Results: smtp2.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=nabladev.com header.i=@nabladev.com header.a=rsa-sha256
 header.s=dkim header.b=YSdgicFO
Received: from mx.nabladev.com (mx.nabladev.com [178.251.229.89])
 by smtp2.osuosl.org (Postfix) with ESMTPS id C169940098
 for <u-boot@lists.u-boot-project.org>; Mon, 30 Nov 2026 07:58:20 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon)
 with ESMTPSA id C5A9610C522; Mon, 30 Nov 2026 08:58:13 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=nabladev.com;
 s=dkim; t=1796025494;
 h=from:subject:date:message-id:to:cc:mime-version:content-type:
 content-transfer-encoding:content-language:in-reply-to:references;
 bh=ycBLWPFDp71g/C5QzAQXUoGaRfxhuH2obLF69MymESI=;
 b=YSdgicFOfstUPEj7fn0K+pZdhqFG/f7t3mCu6h+mVlzfuen8M7AWEEmpXXPIbDcoZKrWCw
 z8CBPzMCpAnb1J43O976xWrbnTG3oEblyfAFFQYOlOrbqsfqc5FjnWfiiL2V0UA8Rm/xCO
 VrkcOLTUO4Oqfe6MhfblMc/Hl3vMcgam8bjr3lRj8PmzzsEERF/34Yl8alp/GXSdCpTl0V
 2hCd/W+X93A4bUpFEM1qiXmXeSL7Ujv41LkfnIvY15WsFtC51Exq5jF8rt5UETdMXVDdp8
 8zWL16cDfbTSFYm2nvFqze0T9LJp8qdlA0gLFUBb0i+THNfbG5GDDAIYtuwBFA==
Message-ID: <c4ea1ad6-bc81-e1e9-80c8-eb3e4f0adb44@nabladev.com>
Date: Mon, 30 Nov 2026 08:58:12 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla/5.0 (X11; Linux x86_64; rv:91.0) Gecko/20100101
 Thunderbird/91.2.0
Content-Language: en-US
From: Heiko Schocher <hs@nabladev.com>
To: Michal Simek <michal.simek@amd.com>, u-boot@lists.u-boot-project.org,
 git@amd.com
Cc: Tom Rini <trini@konsulko.com>
References: <0e51dc507acacd4d4bd05c1ffe97f859c6e1f7f3.1795186947.git.michal.simek@amd.com>
 <449b70b4-0ebc-9fb7-ad96-48fd519d3da7@nabladev.com>
Subject: Re: [PATCH] i2c: mux: Inherit bus speed from parent when
 clock-frequency is missing
In-Reply-To: <449b70b4-0ebc-9fb7-ad96-48fd519d3da7@nabladev.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit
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
X-Spam-Status: No, score=-19.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,NICE_REPLY_A,
	SPF_HELO_NONE,SPF_PASS,USER_AGENT_SANE_1 autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hello Michal,

On 30.11.26 07:10, Heiko Schocher wrote:
> Hello Michal,
> 
> On 20.11.26 16:02, Michal Simek wrote:
>> Every i2c mux channel is a UCLASS_I2C device, so i2c_post_probe() reads
>> clock-frequency from the channel node. Channel nodes usually do not
>> describe it and the I2C_SPEED_STANDARD_RATE fallback is propagated via
>> i2c_mux_bus_set_bus_speed() to the upstream controller. That silently
>> lowers e.g. 400kHz configured on the controller to 100kHz as soon as
>> any device behind the mux is probed.
>>
>> Keep using clock-frequency when it is present on the channel node but
>> otherwise take the speed from the upstream bus without reprogramming
>> the controller. Add get_bus_speed() to the mux bus to report the speed
>> of the upstream bus which also handles nested muxes.
>>
>> Signed-off-by: Michal Simek <michal.simek@amd.com>
>> ---
>>
>>   drivers/i2c/i2c-uclass.c           | 27 ++++++++++++++++++++++-----
>>   drivers/i2c/muxes/i2c-mux-uclass.c |  9 +++++++++
>>   2 files changed, 31 insertions(+), 5 deletions(-)
> 
> Thanks!
> 
> Reviewed-by: Heiko Schocher <hs@nabladev.com>

I am sorry, CI run fails with this patch:

https://dev.azure.com/hs0298/hs/_build/results?buildId=227&view=results

Reason is:

sandbox_spl_defconfig segfaults with this patch, test/py's test_spl.py
caught it on dm_test_of_plat_parent.

I can reproduce it locally too.

"""
   make O=scratchdir sandbox_spl_defconfig
   make O=scratchdir -j$(nproc)
   cd scratchdir
   ./spl/u-boot-spl -u -k dm_test_of_plat_parent </dev/null

U-Boot SPL 2027.01-rc3-g19a665e3efe1 (Nov 30 2026 - 08:46:37 +0100)
using memory 0x1a400000-0x1e400000 for malloc()
Test: dm_test_of_plat_parent: of_platdata.c (flat tree)
Segmentation fault (core dumped)
"""

Backtrace:
"""
Program received signal SIGSEGV, Segmentation fault.
device_get_uclass_id (dev=<optimized out>) at drivers/core/device.c:1099
#0  device_get_uclass_id (...) at drivers/core/device.c:1099
#1  i2c_post_probe (dev=0x42dbb0 <..._i2c_at_0>) at drivers/i2c/i2c-uclass.c:746
#2  uclass_post_probe_device (...) at drivers/core/uclass.c:803
...
#8  dm_test_of_plat_parent (...) at test/dm/of_platdata.c:217
"""

i2c_post_probe() runs for every i2c bus, not only mux channels, and
dev_get_parent() can return NULL for a top level bus, which is exactly
what happens for i2c0 under CONFIG_SPL_OF_PLATDATA. device_get_uclass_id()
dereferences that NULL pointer right away.

May you add a local variable:

         struct udevice *parent = dev_get_parent(dev);

and check for it ?

         if (parent && device_get_uclass_id(parent) == UCLASS_I2C_MUX) {

Thanks!

(I would queue the updated patch for next... )

bye,
Heiko
> 
> bye,
> Heiko

-- 
Nabla Software Engineering
HRB 40522 Augsburg
Phone: +49 821 45592596
E-Mail: office@nabladev.com
Geschäftsführer : Stefano Babic
