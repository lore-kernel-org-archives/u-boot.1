Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 89309606A31D
	for <u-boot@archiver.kernel.org>; Tue, 15 Dec 2026 00:57:50 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=Gjmgr3Ek;
	dkim=pass (2048-bit key, unprotected) header.d=mailbox.org header.i=@mailbox.org header.a=rsa-sha256 header.s=mail20150812 header.b=UJ85GCiH
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id 4659E4062A;
	Tue, 15 Dec 2026 00:57:50 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id XZWJ7HGH-TEr; Tue, 15 Dec 2026 00:57:49 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 4294F40621
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797296269;
	b=foXgGbMyDRjOSu7gbkGNj1MomIesC1vd8KEmopGseeuYxpYEL8mkTj/ddMssDTZSbwjV
	 whNtellf9u0wNz9HrDOKyoQoxMXNnUl0kcPyHn1DoN3i5dGsYkXshvTchNTl5MR8SBdl2
	 vHCv+FEKLwXkZcSLoYdvpMJUWTplGEpdEkKLMboNutBH4aQJu63MetPffBAQGlOuAhwJY
	 h6Muj2Bc5yvsxWX4Le6SVDxHCM2ZcxZpkrJOCnJLUxkzNEQ4cqs1iRHX3kaZS9FvtH9DE
	 j0/V+BKTfdg6b0iZLCPsFAu98XLOtTaMNCAR2fyGWDdiLs8oeUvVNbR9vzvUy6WHwDw==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797296269;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:
	 References:Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-MBO-RS-ID:X-MBO-RS-META:X-BeenThere:
	 X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:Errors-To;
	bh=BY4qY4e6qwXKoXN0vp/ryWqRuO789ZriRrxBOil+Vxw=;
	b=fATyCnmmW2o987UnRRCPC9mH3KpFhTBnADzqulI6u4QtbPJUF4SIKnShlL+mWEsM9+Dv
	 uxLa7x1PDmigowhusdzbLNAQ51a+PF5VJSdyYw8GZ9bkKCVuwNjBOfVltKiap7VtHyAkJ
	 8/AsSieeA8/0Z2d8oZJvObtRxRLA2NwaAxPEz0/ZsAgeVsXaiYWROMNuYJOzHFibFxdHa
	 egIYCUiH138zANyOkMQmvBCKUSdFzGcNKZNGjTqj4lt02/BQvVtdBXwIXyUEv28ANEbH8
	 +HvYuA1YSVRLoNUkFuX1he0gRnej+purJfDnv90dMTLNIA6mo2Nn3Ge5zjjbiVLpIfw==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1797296269;
	bh=BY4qY4e6qwXKoXN0vp/ryWqRuO789ZriRrxBOil+Vxw=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=Gjmgr3EkCvnih8Q+mFpIQafxp3AAisyLqu/+AGNTA/eum3p3p+nwvdLkStgXtfjlQ
	 NOYhd443N92b5yvO7Ylooej/JckxmAJ+CY7NkuetG2N+u5fcWm+G7aF/YH47KP3/lj
	 yWXTiL50rHq9xPMW2eqAedjy1SaIhYI3KUAizXD35+hLUaFxxGo7CH9sUeKUcBysrN
	 Cp9xhZleQGMPT6UjR3fC+B/zrq/KPwVdNnQVzi9KkHG8ZxAH4B4pREHdfUMkzrGb5N
	 0qFXBmbGlANNkMY/lnCD2f1mxQ+cqUbe1Icd3dzlICUhiYsgTyBlECyW8f5i2kPtqx
	 OPHLjzReefcPg==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id 4294F40621;
	Tue, 15 Dec 2026 00:57:49 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
 by lists1.osuosl.org (Postfix) with ESMTP id AA34113C
 for <u-boot@lists.u-boot-project.org>; Tue, 15 Dec 2026 00:57:48 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id 9B5E780C2A
 for <u-boot@lists.u-boot-project.org>; Tue, 15 Dec 2026 00:57:48 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id CZqX3hiuiDjH for <u-boot@lists.u-boot-project.org>;
 Tue, 15 Dec 2026 00:57:47 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org CA66F80C09
Authentication-Results: smtp1.osuosl.org;
 arc=none smtp.remote-ip="2001:67c:2050:0:465::102"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2001:67c:2050:0:465::102; helo=mout-p-102.mailbox.org;
 envelope-from=marek.vasut@mailbox.org; receiver=<UNKNOWN> 
Authentication-Results: smtp1.osuosl.org;
 dmarc=pass (p=reject dis=none) header.from=mailbox.org
Authentication-Results: smtp1.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=mailbox.org header.i=@mailbox.org header.a=rsa-sha256
 header.s=mail20150812 header.b=UJ85GCiH
Received: from mout-p-102.mailbox.org (mout-p-102.mailbox.org
 [IPv6:2001:67c:2050:0:465::102])
 by smtp1.osuosl.org (Postfix) with ESMTPS id CA66F80C09
 for <u-boot@lists.u-boot-project.org>; Tue, 15 Dec 2026 00:57:46 +0000 (UTC)
Received: from smtp2.mailbox.org (smtp2.mailbox.org
 [IPv6:2001:67c:2050:b231:465::2])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519MLKEM768 server-signature RSA-PSS (4096 bits) server-digest
 SHA256) (No client certificate requested)
 by mout-p-102.mailbox.org (Postfix) with ESMTPS id 4jpJYg2815zKnBY;
 Tue, 15 Dec 2026 01:57:43 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=mailbox.org;
 s=mail20150812; t=1797296263;
 h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
 content-transfer-encoding:content-transfer-encoding:
 in-reply-to:in-reply-to:references:references;
 bh=BY4qY4e6qwXKoXN0vp/ryWqRuO789ZriRrxBOil+Vxw=;
 b=UJ85GCiHK1ybYYP8oLuwCDDckbccmugu8POeEFOWvSgdF3RRJGgtyhSbYFqIPsC3o7GpAb
 Kj9sAPJ3fO2BID9L+Xv0RwWipy84pClf8/26WqCIC5qOmNC+toUNwirCxNI1gj6eTvovVH
 yu1YjHZTgJAF7K5pxu6llZ1XQE0gC6E6pfgqI6EgWZqPsZwHzjkU00c/NTd14G20LCpxGD
 v6k8eA7rVVCCvSHlFeHGamTROnlIymTk8v5UV1AoEKYm780HvFgvpwCuotCaw8JNnyxH7g
 tTC0FBO5JuZUKsM3R82gfbCwWVrDc0K50CnAhe9hP3O5N6NfmNOyRyK2u7ro2w==
Message-ID: <b607fecc-a8f4-4e3b-a445-2e3396f5b617@mailbox.org>
Date: Mon, 14 Dec 2026 11:22:10 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v1] COMMON: USB_ONBOARD_HUB: Add WCH-CH334(x)
To: Sune Brian <briansune@gmail.com>
Cc: u-boot@lists.u-boot-project.org, Marek Vasut
 <marek.vasut+usb@mailbox.org>, Tom Rini <trini@konsulko.com>,
 Fabrice Gasnier <fabrice.gasnier@foss.st.com>,
 Hung-Chun Tseng <alan.tseng.cs@gmail.com>,
 Alexey Charkov <alchark@flipper.net>
References: <20261206091627.3296-1-briansune@gmail.com>
 <99d79090-9e85-436b-baa3-a52d5efeb0b5@mailbox.org>
 <CAN7C2SDfKTv9H2H8sJPPYjpWtSACMcdX5yUsXYC+qVYGoCyY5g@mail.gmail.com>
 <CAN7C2SBEfoohUO64J-ABtnpUp=2kCiDeuG=vwNuO0WQiLK760w@mail.gmail.com>
 <ebed1c71-2c07-4994-b59b-eaf2f4a837f3@mailbox.org>
 <CAN7C2SDs23pPFAHiAb7WGKrgFer15rQ=0HzcKHbLjHmOi_uhrg@mail.gmail.com>
 <CAN7C2SC+qSs+ug=9bU3xgHvXyVRewBXA_=d9+yhf1JDj84HnJw@mail.gmail.com>
 <CAN7C2SBeNu+1qEKwgL2js_7kigL4vJSb1bHW+Y8TD2eVSUb4vw@mail.gmail.com>
Content-Language: en-US
From: Marek Vasut <marek.vasut@mailbox.org>
In-Reply-To: <CAN7C2SBeNu+1qEKwgL2js_7kigL4vJSb1bHW+Y8TD2eVSUb4vw@mail.gmail.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit
X-MBO-RS-ID: ba68e431eb4cc8e4633
X-MBO-RS-META: jmjpf7otqnygyg1k8d7nwhbqh378eus1
X-BeenThere: u-boot@lists.u-boot-project.org
X-Mailman-Version: 2.1.30
Precedence: list
List-Id: U-Boot discussion <u-boot.lists.u-boot-project.org>
List-Archive: <http://lists.u-boot-project.org/pipermail/u-boot/>
List-Post: <mailto:u-boot@lists.u-boot-project.org>
List-Help: <mailto:u-boot-request@lists.u-boot-project.org?subject=help>
List-Subscribe: <https://lists.u-boot-project.org/mailman/listinfo/u-boot>,
 <mailto:u-boot-request@lists.u-boot-project.org?subject=subscribe>
X-Spam-Status: No, score=-16.6 required=3.0 tests=BAYES_00,DATE_IN_PAST_12_24,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_SANE_1
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 12/14/26 2:09 AM, Sune Brian wrote:
> On Mon, Dec 14, 2026 at 8:29 AM Sune Brian <briansune@gmail.com> wrote:
>>
>> On Mon, Dec 14, 2026 at 8:17 AM Sune Brian <briansune@gmail.com> wrote:
>>>
>>> On Mon, Dec 14, 2026 at 7:21 AM Marek Vasut <marek.vasut@mailbox.org> wrote:
>>>>
>>>> On 12/13/26 3:47 AM, Sune Brian wrote:
>>>>> On Sun, Dec 13, 2026 at 10:37 AM Sune Brian <briansune@gmail.com> wrote:
>>>>>>
>>>>>> On Sun, Dec 13, 2026 at 10:24 AM Marek Vasut <marek.vasut@mailbox.org> wrote:
>>>>>>>
>>>>>>> On 12/6/26 10:16 AM, Brian Sune wrote:
>>>>>>>> Add onboard hub supplies, reset for CH334 variants.
>>>>>>>>
>>>>>>>> Suppies naming follow datasheet WCH CH334 [1].
>>>>>>>>
>>>>>>>> PID_L in datasheet only defines as "follow mode" and default is 0x91.
>>>>>>>>
>>>>>>>> [1] https://www.wch-ic.com/downloads/CH334DS1_PDF.html
>>>>>>>>
>>>>>>>> Signed-off-by: Brian Sune <briansune@gmail.com>
>>>>>>>> ---
>>>>>>>>     common/usb_onboard_hub.c | 9 +++++++++
>>>>>>>>     1 file changed, 9 insertions(+)
>>>>>>>>
>>>>>>>> diff --git a/common/usb_onboard_hub.c b/common/usb_onboard_hub.c
>>>>>>>> index b94101be810..f397e0deb91 100644
>>>>>>>> --- a/common/usb_onboard_hub.c
>>>>>>>> +++ b/common/usb_onboard_hub.c
>>>>>>>> @@ -296,6 +296,12 @@ static const struct onboard_hub_data usbhx3_data = {
>>>>>>>>         .supply_names = { "vdd-supply", "vdd2-supply" },
>>>>>>>>     };
>>>>>>>>
>>>>>>>> +static const struct onboard_hub_data wch_ch334_data = {
>>>>>>>> +     .reset_us = 14000,
>>>>>>>> +     .num_supplies = 2,
>>>>>>>> +     .supply_names = { "vdd33-supply", "v5-supply" },
>>>>>>>> +};
>>>>>>> Is there a matching YAML DT schema ?
>>>>>>
>>>>>
>>>>> So far latest U-Boot only got:
>>>>> ./dts/upstream/Bindings/usb/usb-hub.yaml
>>>>>
>>>>> There are no other onboard hub dts examples on the current YAML.
>>>>> I think it is better to follow the old style and this hub is very
>>>>> basic and does not have many fancy features.
>>>>> Meanwhile the current YAML also only gives dummy examples on both USB
>>>>> 2.0 and 3.0.
>>>> How do you describe this hub in Linux DTs, so it would pass validation ?
>>>
>>
>> You mean you need this [1]?
>> [1] https://www.kernel.org/doc/Documentation/devicetree/bindings/usb/wch%2Cch334.yaml
>> This was added to the mainstream Kernel early this year.
>>
>> I am not too sure what is needed here, terribly sorry.
>>
>>> I am sorry I don't familiar with validation.
>>> The U-Boot would like require standard
>>>
>>> hub@1 {
>>> compatible = "usb1a86,8091";
>>> reg = <1>;
>>> reset-gpios = <&gpio0 0 GPIO_ACTIVE_LOW>;
>>> v5-supply = <&hub_3v3_reg>;
>>> vdd33-supply = <&hub_3v3_reg>;
>>> };
>>>
>>> On Linux it is similar:
>>> On Linux the file : ./drivers/usb/misc/onboard_usb_dev.h
>>>
>>> hub: hub@1 {
>>> compatible = "usb1a86,8091";
>>> reg = <1>;
>>> reset-gpios = <&gpio0 0 GPIO_ACTIVE_LOW>;
>>> v5-supply = <&hub_3v3_reg>;
>>> vdd33-supply = <&hub_3v3_reg>;
>>> };
>>>
>>> So what you require here I am not too following.
>>>
>>> Thanks
> 
> Marek,
> 
> I think what you want me to do or what result you needs:
> 
> find dts/upstream/Bindings/usb -iname '*ch334*'
> dts/upstream/Bindings/usb/wch,ch334.yaml
Right, this is what I was asking about -- do you follow this binding 
here? (I think yes?)

Also, it is OK to take your time with the response, one email a bit 
later is fine.

Finally, please fix the subject tags, they don't have to be all in caps, 
see git log, the tags are "usb: onboard-hub: ...".
