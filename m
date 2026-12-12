Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A6EBF606A31A
	for <u-boot@archiver.kernel.org>; Sat, 12 Dec 2026 18:10:11 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=rX3s5MXL;
	dkim=pass (2048-bit key) header.d=mailbox.org header.i=@mailbox.org header.a=rsa-sha256 header.s=mail20150812 header.b=yi4MW8Ww
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id 6E3664069A;
	Sat, 12 Dec 2026 18:10:11 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id yaqODc8V8psc; Sat, 12 Dec 2026 18:10:10 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 7EFE240C5C
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797099010;
	b=sdMEHd0LlVRfGxTcse4CWqkI1bSmgVBX1ze8H8iTMi1fHwDyDwPm4KCzpoXKlEObf6wV
	 540mljl0Pm/Ks63cnvjXdfWc87plO4jS7gPGeBTXdRGZ6o0IUCMeF0YzhTCEMeOnVvgnP
	 puQet/BILI1P6D/IVSstpV9d4psTT1jpI30JJ+qdCj6HRe3n3LLVlDEgeYp4nYGLk29Uy
	 1GEGLIPrgOkZHY/GftUBgu/hqinuVVfA+eBna8AzhJUoeWJZyCsMrQTckLhr24ERcNw96
	 1aHAPRKyJJBquDo7nBW8iszjGSXGJyotb5akEfdlwYM9CYGNljs//jNB//6cYA5IABA==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797099010;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:
	 References:Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-MBO-RS-ID:X-MBO-RS-META:X-BeenThere:
	 X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:Errors-To;
	bh=z5+D+Ck9BwjrpgZT47B7xKI5puTthwBQz7LpV2tRcbQ=;
	b=EFWrcVUy235Q4orCuZzXevHGkeoKgzrzLhfbSzdgIdf1BdFz0MPp8hWKpsJ4cECp4DFY
	 fwM6pppZqQXlHJI4XHGCvaRL15YstrfjC2DbA4fxYAvbY9WN/81hwvnnjM8V6APjBZftv
	 qu+0zyBdSioRaFTEuoNPtNC1w1QstzZpN1FXgRMQVNY4WW9OynQ7B6sY6tHIaguA/mGdl
	 259lM48Gv4SfSmImzPlxp0lfw82vvurqn+b7rpJpnScU4AiQSrH3N+2EnrnWC278ZP/Xg
	 81NsnDXyLgVxFP5GFkJFGI1DWLiDCI/pdyw/j6iwwwBD2SDxZU8c9eY5ngGXWw5xwqA==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1797099010;
	bh=z5+D+Ck9BwjrpgZT47B7xKI5puTthwBQz7LpV2tRcbQ=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=rX3s5MXLnp85lT1ctswucLJckMDYgNEBZg1eauecE+LVU7j+t5KPmb8HKf1QqFStQ
	 gokY43ARgbjrlbNCjSjc3HcwMeI65+TK1H7FF8++GYIpw8ZnG7mxUYh+ugvYm3OYS0
	 4czXS5oQmmw6V4F/iQ5cK39lDFnYN/Gj5C2hvFH7aZXrAExpqhf4eNW3MkbpZvX53/
	 mo8j9HixERey8/B/ULHLdXdI+TWPbFqulvcnb1iqLunmkKKR6MbVCZ94Brg877Bc31
	 z7Gp9V0O7M17Kbb+MbMG1kSUTdBC8k1Al8Nw1HxQzY4mOFJ70/rYaBQyLJGjZ6HVSd
	 PjVD9JtrkX7Ow==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id 7EFE240C5C;
	Sat, 12 Dec 2026 18:10:10 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
 by lists1.osuosl.org (Postfix) with ESMTP id 36A54364
 for <u-boot@lists.u-boot-project.org>; Sat, 12 Dec 2026 18:10:08 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id 1CAA8811C3
 for <u-boot@lists.u-boot-project.org>; Sat, 12 Dec 2026 18:10:08 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id gVLlZ-tfplff for <u-boot@lists.u-boot-project.org>;
 Sat, 12 Dec 2026 18:10:07 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org E298180F27
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=80.241.56.152
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=80.241.56.152;
 helo=mout-p-102.mailbox.org; envelope-from=marek.vasut@mailbox.org;
 receiver=<UNKNOWN> 
Authentication-Results: smtp1.osuosl.org;
 dmarc=pass (p=reject dis=none) header.from=mailbox.org
Authentication-Results: smtp1.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=mailbox.org header.i=@mailbox.org header.a=rsa-sha256
 header.s=mail20150812 header.b=yi4MW8Ww
Received: from mout-p-102.mailbox.org (mout-p-102.mailbox.org [80.241.56.152])
 by smtp1.osuosl.org (Postfix) with ESMTPS id E298180F27
 for <u-boot@lists.u-boot-project.org>; Sat, 12 Dec 2026 18:10:06 +0000 (UTC)
Received: from smtp102.mailbox.org (smtp102.mailbox.org
 [IPv6:2001:67c:2050:b231:465::102])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519MLKEM768 server-signature RSA-PSS (4096 bits) server-digest
 SHA256) (No client certificate requested)
 by mout-p-102.mailbox.org (Postfix) with ESMTPS id 4jmvcB0qsFzKnCL;
 Sat, 12 Dec 2026 19:10:02 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=mailbox.org;
 s=mail20150812; t=1797099002;
 h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
 content-transfer-encoding:content-transfer-encoding:
 in-reply-to:in-reply-to:references:references;
 bh=z5+D+Ck9BwjrpgZT47B7xKI5puTthwBQz7LpV2tRcbQ=;
 b=yi4MW8WwBk7cV1O+ulJNLwOMzq5M6B+L6BUuNKsHYGE3D4aDipIVdoZhyDbFK2QItYPeia
 PxHeIBlYW4TPSUDXDP4y0baiedWt4kZh8flS7utOK4SsfcOvplfxMhq/JIYphjS6zIUd8J
 vhweQB29PuGEuQhGpt6ctCF6QaFgYSnb3KoU250a72sPDeGiLOAaPEhadPAQORUsfub7TU
 Ce/QtSD85+OOt92wKuIpQlJjt6mwJ/sDkHnV0Z27+ItKIgTQRE0scqcdCQzY2LrVvPMziD
 WpUZ8dah8kK4yLAVSc2Y2TjjN4eFwxkAithvSZotZOTeeezIm586Yr+amKtx1g==
Message-ID: <8c4cf721-4b03-41c1-b3b8-13e094192556@mailbox.org>
Date: Sat, 12 Dec 2026 16:44:41 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v12 00/31] usb: dwc3: part 2, make the resynced code work
To: Anders Roxell <anders.roxell@linaro.org>, Tom Rini <trini@konsulko.com>
Cc: u-boot@lists.u-boot-project.org, ilias.apalodimas@linaro.org,
 michal.simek@amd.com, lukma@nabladev.com, alchark@flipper.net,
 jerome.forissier@arm.com, dlechner@baylibre.com, anshuld@ti.com,
 sjg@chromium.org, Thinh.Nguyen@synopsys.com, mkorpershoek@kernel.org,
 love.kumar@amd.com, quentin.schulz@cherry.de, s-vadapalli@ti.com
References: <20261121115335.548142-1-anders.roxell@linaro.org>
 <79ec1874-3d7b-417e-87eb-efabafff9b75@mailbox.org>
 <20261124142923.GR3176972@bill-the-cat> <axvP_8EIeHyWTVzU@monster>
Content-Language: en-US
From: Marek Vasut <marek.vasut@mailbox.org>
In-Reply-To: <axvP_8EIeHyWTVzU@monster>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-MBO-RS-ID: 374d3b2c410370975ae
X-MBO-RS-META: wjicgormfjn9ccpiyc4brto5zd1sdbrb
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
	MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,SPF_HELO_PASS,SPF_PASS,
	USER_AGENT_SANE_1 autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 12/11/26 11:27 AM, Anders Roxell wrote:
> On 2026-11-24 08:29, Tom Rini wrote:
>> On Mon, Nov 23, 2026 at 07:23:56PM +0100, Marek Vasut wrote:
>>> On 11/21/26 12:53 PM, Anders Roxell wrote:
>>>> Hi,
>>>>
> 
> [ ... ]
> 
>>>>
>>>> The branch has both parts [3].
>>>>
>>>> [1] part one, subject: [PATCH v10 00/63] usb: dwc3: part 1, reset and
>>>>       import from Linux v6.16
>>>> [2] Jerome's adaptation work: https://lore.kernel.org/all/20251121153812.2076440-1-jerome.forissier@linaro.org/
>>>> [3] https://github.com/roxell/u-boot/tree/usb_dwc3_sync_v12
>>>> [4] v11 part two: https://lore.kernel.org/u-boot/20261107072224.3492260-1-anders.roxell@linaro.org/
>>> I tried to pick them up for next, but the build failed due to oversize am62:
>>>
>>> https://git.u-boot-project.org/u-boot/custodians/u-boot-usb/-/jobs/156214
>>
>> I see two link failures, am65x_evm_r5_usbdfu which might be an issue
>> with SPL Kconfig / Makefile logic, and imx6dl_mamoj which I don't know.
> 
> Hi Tom and Marek,
> 
> I rebased the series onto today's next and added two patches on top.
> They fix the am65x_evm_r5_usbdfu and imx6dl_mamoj defconfigs, so CI
> builds again. We talked quickly about them on IRC, I hope they make
> sense.
> 
> Part 1 patch 15 changed a bit. Next already has 58ac309aa8c6 "usb:
> dwc3: gadget: make Set Endpoint Configuration macros safe", so the
> patch does not touch gadget.h anymore. That means part 1 v10 does not
> apply with plain git am now. If you want, I can send both parts to the
> list again as v13.
Please do, thanks.
