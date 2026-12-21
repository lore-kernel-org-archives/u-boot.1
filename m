Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2D182606A31A
	for <u-boot@archiver.kernel.org>; Tue, 22 Dec 2026 03:13:34 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=qfPiM2Ht;
	dkim=pass (2048-bit key, unprotected) header.d=mailbox.org header.i=@mailbox.org header.a=rsa-sha256 header.s=mail20150812 header.b=lnWShK0n
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id F2CB46073D;
	Tue, 22 Dec 2026 03:13:33 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id StlyPOpI2o0T; Tue, 22 Dec 2026 03:13:33 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 379736074F
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797909213;
	b=HI4R38FLnKpsoitRrE63bRvSrroYMgb35iBcQCo6Rbg4KbxGDjMgNHpD0xJppGmarv5F
	 t6EL2pCqRaJ3k/R9zulzRp8pVcmN+xNVFVLJFddjiTpE82HkBpw3JjS7gYNBTgMQClXBW
	 tK+y7tPn5BRrOV107hrJwM/P2xf973OW2EfFSuc1L6/akoEr12xz8qcc26nKQCuZcOQmB
	 1Y/wCsO+OZnKqZP25okBbaAHkzxZJaFa6sTZMjv2cGQ1lemKzOagczvyNPrW/cYo6wH9Y
	 X2mgoPVl5+QAKheI8SsHqhndpsQuPWxmrhHjlS0GT2feV8fQ+T+PJOTn+PEX6zUVWxg==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797909213;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:
	 References:Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-MBO-RS-META:X-MBO-RS-ID:X-BeenThere:
	 X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:Errors-To;
	bh=0+is8yegyguwNsJFHK/hhzrvBJ4eWei1s/Fj1FmG6CQ=;
	b=LDdonEx+6LAIzHbZKHnvNkzPmYuhEt+rDtEyeOVlnHaw6MU5ADHOBNthcQwLgIdSCUus
	 me89JyrH8a1EGPga3x3H1J+b2UCHM+jkBzG0129Ycw8VZN9HdEN6F8/+6igenLLJ/rnsO
	 AhBDERo97vajxVy73RCwWqXlWjTvI+lOrP3mDVdbCHVhD7t5LAkE1e/gvwCD+B4jSfToa
	 YvsNUtZlY00V+mqy5HgktycGSQlSOITUWBNJPqVkt5KoYnBlf7FBBu3PcY48yPvkOMlgZ
	 zw9fw+3Bn4uCciHbSdhcxBSXGzmcxTyMJxD9AxyTJfveWluoS6Y1gRFvaZCA05VCunA==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1797909213;
	bh=0+is8yegyguwNsJFHK/hhzrvBJ4eWei1s/Fj1FmG6CQ=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=qfPiM2HtYQfswec9XTIAehpdFtinrcZnnYk70B1+7uIENOfDnICWrtTz+XBHmpk4Y
	 tEzt/9G6RBXh8Ctmo5MtvtVxgjtuGwxAJWWzQ59yD+fq7JcXwQUBKApGGx0GX9Lna0
	 PSvnqsptVoMaCmVmBZ7w9MLR9Gn90UTrPRjDZqNaaTeV189qmO3ePyzJ3CIVQJ27Yr
	 6wvFObEIz6ndu3+UENZVESPA7LLXSoJxK7CiTiSFOFeOVPhvnTCB2I2n7G1fE0HqqG
	 XnOcNO9MhYe4uK71w+SP2zA3lxsiWb8MaoR3wD9IseL5czzhFAO/Q5rFVwVfUZlD6A
	 TlU1Qr8Z7zpqg==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id 379736074F;
	Tue, 22 Dec 2026 03:13:33 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
 by lists1.osuosl.org (Postfix) with ESMTP id 534D5D3
 for <u-boot@lists.u-boot-project.org>; Tue, 22 Dec 2026 03:13:32 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id 38AA780BA6
 for <u-boot@lists.u-boot-project.org>; Tue, 22 Dec 2026 03:13:32 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id YRNC6IIcCErg for <u-boot@lists.u-boot-project.org>;
 Tue, 22 Dec 2026 03:13:31 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 0315780B9D
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=80.241.56.171
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=80.241.56.171;
 helo=mout-p-201.mailbox.org; envelope-from=marek.vasut@mailbox.org;
 receiver=<UNKNOWN> 
Authentication-Results: smtp1.osuosl.org;
 dmarc=pass (p=reject dis=none) header.from=mailbox.org
Authentication-Results: smtp1.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=mailbox.org header.i=@mailbox.org header.a=rsa-sha256
 header.s=mail20150812 header.b=lnWShK0n
Received: from mout-p-201.mailbox.org (mout-p-201.mailbox.org [80.241.56.171])
 by smtp1.osuosl.org (Postfix) with ESMTPS id 0315780B9D
 for <u-boot@lists.u-boot-project.org>; Tue, 22 Dec 2026 03:13:28 +0000 (UTC)
Received: from smtp102.mailbox.org (smtp102.mailbox.org
 [IPv6:2001:67c:2050:b231:465::102])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519MLKEM768 server-signature RSA-PSS (4096 bits) server-digest
 SHA256) (No client certificate requested)
 by mout-p-201.mailbox.org (Postfix) with ESMTPS id 4jtgF03Z11zMltf;
 Tue, 22 Dec 2026 04:13:24 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=mailbox.org;
 s=mail20150812; t=1797909204;
 h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
 content-transfer-encoding:content-transfer-encoding:
 in-reply-to:in-reply-to:references:references;
 bh=0+is8yegyguwNsJFHK/hhzrvBJ4eWei1s/Fj1FmG6CQ=;
 b=lnWShK0nvrkMQmCpsQ1vGV8imcy6StkeT35lD4vMb13vxe0BoT4I/2JcBjsoVPdAS0PIou
 w4M78SOxBx1O9JSFijb5ZW1P2nwGT0MkMnOKp3iKp4lrpQKH3TDtJRcdyamCMN2xk11M5B
 nYUwH8MuF3un12RTiTeoWrPi8gKJbujw2+z+pg9+iz3D7+S6Nmjh4KdrNDGa/4+TU4jZCK
 8o8P5jzvOcasja82ZHd2FSovfBpcGIsIUKojIpvFIXnWkGKOMRp1pA1BiKJByDyrVHtDfO
 bichY+BW+5mKu0wGwq1G6CwUzb3CtehFx+ih0D76uGSLZEqalLoATEzpYbnmZg==
Message-ID: <82e9595a-13e5-44d1-a8de-8cf495be88bb@mailbox.org>
Date: Mon, 21 Dec 2026 12:26:10 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH] usb: xhci: Fix USB 2 root port disable
To: Flaviu Tamas <me@flaviutamas.com>
Cc: u-boot@lists.u-boot-project.org, Bin Meng <bmeng.cn@gmail.com>,
 Tom Rini <trini@konsulko.com>
References: <20261220-b4-xhci-usb2-disable-v1-1-269887b5647f@flaviutamas.com>
 <aae5801c-bb19-4a7d-bf95-58a9cd362d46@mailbox.org>
 <CAKCn7JGvWjf10VcRLea-fWpL=OcYEE=RvxTDd4J+Q3tQBL1RLw@mail.gmail.com>
Content-Language: en-US
From: Marek Vasut <marek.vasut@mailbox.org>
In-Reply-To: <CAKCn7JGvWjf10VcRLea-fWpL=OcYEE=RvxTDd4J+Q3tQBL1RLw@mail.gmail.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit
X-MBO-RS-META: zyf677kcuuctu5cxwrxhgi6w6fp96xq4
X-MBO-RS-ID: ff7b7d133d3f861f156
X-BeenThere: u-boot@lists.u-boot-project.org
X-Mailman-Version: 2.1.30
Precedence: list
List-Id: U-Boot discussion <u-boot.lists.u-boot-project.org>
List-Archive: <http://lists.u-boot-project.org/pipermail/u-boot/>
List-Post: <mailto:u-boot@lists.u-boot-project.org>
List-Help: <mailto:u-boot-request@lists.u-boot-project.org?subject=help>
List-Subscribe: <https://lists.u-boot-project.org/mailman/listinfo/u-boot>,
 <mailto:u-boot-request@lists.u-boot-project.org?subject=subscribe>
X-Spam-Status: No, score=-6.6 required=3.0 tests=BAYES_00,DATE_IN_PAST_12_24,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_SANE_1 autolearn=no autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 12/21/26 2:23 AM, Flaviu Tamas wrote:
> It's not ported from Linux, I just used the Linux code as a
> reference on the correct behavior. It's been implemented correctly
> on Linux for a long time.
> 
> On Sun, Dec 20, 2026 at 8:10 PM Marek Vasut <marek.vasut@mailbox.org> wrote:
>>
>> On 12/20/26 11:29 PM, Flaviu Tamas via B4 Relay wrote:
>>> From: Flaviu Tamas <me@flaviutamas.com>
>>>
>>> When enumeration fails, usb_hub_port_connect_change() sends
>>> CLEAR_FEATURE(PORT_ENABLE). The xHCI root hub reports success but
>>> leaves the port enabled because it writes zero to PORTSC.PED, a
>>> write-one-to-clear bit (XHCI_PORT_RW1CS in include/usb/xhci.h).
>>>
>>> Tested on a MacBook Pro M1 Pro (J314s) with a Raspberry Pi Pico
>>> connected directly to a root port. The Pico firmware deliberately
>>> stalls the configuration descriptor request. With Fedora U-Boot
>>> 2026.07, GRUB read PORTSC as 0x603 (connected and enabled). With
>>> only this patch applied, GRUB read 0x6e1 (connected and disabled).
>>>
>>> Write one to PED to disable a USB 2 port. A successful reset enables
>>> the port. Reject SET_FEATURE(PORT_ENABLE) as unsupported instead of
>>> writing one to PED and disabling the port.
>>>
>>> Leave SuperSpeed ports alone to preserve unplug detection. See
>>> xhci_disable_port() and hub_port_disable() in Linux v6.12.
>> Is this a fix ported from Linux ? If so, is there a matching Linux
>> commit SHA ?

And is there a Linux kernel commit which implemented this ?

The XHCI code is ported from Linux, so there should be one.

(also, please stop top-posting)
