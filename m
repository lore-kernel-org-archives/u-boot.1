Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4EBBB606A332
	for <u-boot@archiver.kernel.org>; Sun, 20 Dec 2026 00:11:06 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=bxDcStW2;
	dkim=pass (2048-bit key) header.d=mailbox.org header.i=@mailbox.org header.a=rsa-sha256 header.s=mail20150812 header.b=kr5opLAK
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id E79E4810E8;
	Sun, 20 Dec 2026 00:11:05 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id Ojk0XhZpDhlS; Sun, 20 Dec 2026 00:11:04 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 99B2B81292
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797725464;
	b=pFl39SHkuN4k+eg5h8+vmHu4muaGiIWse8CjBub+AXjzE0PSvGYdc6vO5H7J8z1p2j3a
	 u/zEq1I+Re9/pCtd/B/pNVFTdYotGL8pdarOO8GIWf6pAf8bkTur7U89HqFgE5AVK8mNT
	 KKeweSKXWPHH0+PDDQ7MElLfZmWeHev+pTkUzlRRe51FjXOhoTZkCKZNYN5J+vGQlnWRV
	 6dbPfGnzuyldLl46eWWPPcZLojRP2C9z2/WjZl5uo1XXtydCA6dPejiNlwlv66jTfc7gy
	 fZm+kunn6hTFgZ850NMLwXpdVuD2hF9oH5ASlD4XySTMgGfRjyTGArZMyIsxDmswPFA==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797725464;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:
	 References:Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-MBO-RS-META:X-MBO-RS-ID:X-BeenThere:
	 X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:Errors-To;
	bh=JziTVzUadp63YiVpwpo8bGY7BiZTyGPiLvk6MxdKz78=;
	b=UeVLZZZSL+ULNro33jiXstNH7hl+8K4td3Mn6p1nfmuY1fcyvlSNJR3/y9epl3Utbx4q
	 PZI6MjBXjDuBQTn8hkEkOAfkUDCbH8jY5OcdWbTbEcUcBo+NAVMVP/kg9PDd9KQZbGWbr
	 /RrLUnUgFIxRgY46UCAMZEe1s27UB7GLr+SLQSa5f2/d2+l0sykwTMccA8wHjPKmYzosj
	 ZRdvxHV0VOXZLRBISACTApqrWx7othQeDTavDuWCsHI0gAp5Xkw9DHmob+h3rLyTDfsV3
	 sAEsWG+FP32gQviMa90Yf8YwsI/HIvwwOCxjys8arwz8dgNJ+Je84xFdw8AfTQ9O2hQ==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1797725464;
	bh=JziTVzUadp63YiVpwpo8bGY7BiZTyGPiLvk6MxdKz78=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=bxDcStW2NO2+LRN8GIvkagVmV8WYRKbC2iUfjua2nVvmqpydNiaS/1GXpMLz8/49x
	 NnMZ64bfXPt5Zmq4fCO2fIVciAHsCTEhRYFMRT2i5rvZdw8ME5hkLuEiszEol1gS6J
	 NVf81ujrjL4i8/a39QuCUfhGfiJbytONXLmfOtFPRg6X5wbwtECm1qZN+gNKJgfFHV
	 gpP5p+Ea0vzvPnwgLXcA1YOGms3ze2dXUSr2X7YlURB+eIxROa41qa6ffI4zRX0JN3
	 xA3L+X+VADkohrIw6DKVzFEqS8Ohs0+vwj93r2JcYgTUdbJoSIzAJSeGy24qclSXVc
	 NP3KJPRue/Wiw==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id 99B2B81292;
	Sun, 20 Dec 2026 00:11:04 +0000 (UTC)
Received: from smtp3.osuosl.org (smtp3.osuosl.org [IPv6:2605:bc80:3010::136])
 by lists1.osuosl.org (Postfix) with ESMTP id B8B4A105
 for <u-boot@lists.u-boot-project.org>; Sun, 20 Dec 2026 00:11:02 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp3.osuosl.org (Postfix) with ESMTP id AB00E60643
 for <u-boot@lists.u-boot-project.org>; Sun, 20 Dec 2026 00:11:02 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id KaLQwmOafs9x for <u-boot@lists.u-boot-project.org>;
 Sun, 20 Dec 2026 00:11:01 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org F422F60642
Authentication-Results: smtp3.osuosl.org;
 arc=none smtp.remote-ip="2001:67c:2050:0:465::102"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2001:67c:2050:0:465::102; helo=mout-p-102.mailbox.org;
 envelope-from=marek.vasut@mailbox.org; receiver=<UNKNOWN> 
Authentication-Results: smtp3.osuosl.org;
 dmarc=pass (p=reject dis=none) header.from=mailbox.org
Authentication-Results: smtp3.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=mailbox.org header.i=@mailbox.org header.a=rsa-sha256
 header.s=mail20150812 header.b=kr5opLAK
Received: from mout-p-102.mailbox.org (mout-p-102.mailbox.org
 [IPv6:2001:67c:2050:0:465::102])
 by smtp3.osuosl.org (Postfix) with ESMTPS id F422F60642
 for <u-boot@lists.u-boot-project.org>; Sun, 20 Dec 2026 00:11:00 +0000 (UTC)
Received: from smtp102.mailbox.org (smtp102.mailbox.org
 [IPv6:2001:67c:2050:b231:465::102])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519MLKEM768 server-signature RSA-PSS (4096 bits) server-digest
 SHA256) (No client certificate requested)
 by mout-p-102.mailbox.org (Postfix) with ESMTPS id 4jsMHN6RCYzKqS6;
 Sun, 20 Dec 2026 01:10:56 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=mailbox.org;
 s=mail20150812; t=1797725456;
 h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
 content-transfer-encoding:content-transfer-encoding:
 in-reply-to:in-reply-to:references:references;
 bh=JziTVzUadp63YiVpwpo8bGY7BiZTyGPiLvk6MxdKz78=;
 b=kr5opLAKAkuB4wT8iyyaunL5Y4OOvEpT7uiPdW/AyVhllxblN1nA4wb0kzRLe2srR8DdK2
 vlfNnn6euaLEh9mMVMJDw7wtd034q1MFX86UIab+Qa2XMnHni5rCmAvFjG8q7BCZlH26RI
 XUCRNmXKjiegMq9yVS1oTxykM/Fio1eBYdYEOuGfToVV9RO6l8hzr07+af1MOP1QEU9UtM
 iVPxefIRyccT5yfn63m8Ie22ZoQM9yS7k5mj0zOhffKmsfKK6clvk06Hw0NWjB1wT9KbtF
 /A7GSfvY5kpjRTAwrhKE0qA2gaRLUtpN0YCzgPEPVOgPjLCGVo+N1zromlXl+Q==
Message-ID: <70a36df0-a006-41ba-b2d8-1a7544f9ea6c@mailbox.org>
Date: Sat, 19 Dec 2026 16:30:21 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v2] usb: onboard-hub: Add WCH-CH334(x)
To: Brian Sune <briansune@gmail.com>, u-boot@lists.u-boot-project.org
Cc: trini@konsulko.com, fabrice.gasnier@foss.st.com, alchark@flipper.net,
 alan.tseng.cs@gmail.com, Quentin Schulz <quentin.schulz@cherry.de>
References: <20261215014405.3078-1-briansune@gmail.com>
Content-Language: en-US
From: Marek Vasut <marek.vasut@mailbox.org>
In-Reply-To: <20261215014405.3078-1-briansune@gmail.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-MBO-RS-META: wegt4qq1me3roq7r4fjti51xx3iapsox
X-MBO-RS-ID: 0f05f9cfa75cdcb7b1e
X-BeenThere: u-boot@lists.u-boot-project.org
X-Mailman-Version: 2.1.30
Precedence: list
List-Id: U-Boot discussion <u-boot.lists.u-boot-project.org>
List-Archive: <http://lists.u-boot-project.org/pipermail/u-boot/>
List-Post: <mailto:u-boot@lists.u-boot-project.org>
List-Help: <mailto:u-boot-request@lists.u-boot-project.org?subject=help>
List-Subscribe: <https://lists.u-boot-project.org/mailman/listinfo/u-boot>,
 <mailto:u-boot-request@lists.u-boot-project.org?subject=subscribe>
X-Spam-Status: No, score=-11.1 required=3.0 tests=BAYES_00,DATE_IN_PAST_06_12,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,
	SPF_HELO_PASS,USER_AGENT_SANE_1 autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 12/15/26 2:44 AM, Brian Sune wrote:
> Add onboard hub supplies, reset for CH334 variants.

... this should also mention that you are adding support and compatible 
string for the hub, this is in fact the most important information.

> Suppies naming follow datasheet WCH CH334 [1].

Supplies (typo)

But this should most importantly follow the YAML DT binding document.

> PID_L in datasheet only defines as "follow mode" and default is 0x91.
> 
> [1] https://www.wch-ic.com/downloads/CH334DS1_PDF.html
> 
> For reference, Linux kernel commit fa3bb5011f33 ("usb: misc:
> onboard_dev: Add WCH CH334 USB2.0 Hub (1a86:8091)").
> 
> Reviewed-by: Quentin Schulz <quentin.schulz@cherry.de>
> 
> Signed-off-by: Brian Sune <briansune@gmail.com>
With those three items fixed:

Reviewed-by: Marek Vasut <marek.vasut+usb@mailbox.org>
