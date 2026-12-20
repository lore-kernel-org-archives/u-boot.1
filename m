Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 185DD606A31A
	for <u-boot@archiver.kernel.org>; Mon, 21 Dec 2026 01:10:22 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=QkraTqpQ;
	dkim=pass (2048-bit key, unprotected) header.d=mailbox.org header.i=@mailbox.org header.a=rsa-sha256 header.s=mail20150812 header.b=LNEDxiHH
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id C65D66061C;
	Mon, 21 Dec 2026 01:10:21 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id NMdOPH4pE3Wu; Mon, 21 Dec 2026 01:10:21 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org E1A3D60615
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797815421;
	b=gHzlurrM0wBmn86TpEuuyxwJd0832Nq6iSS/v7RznY/U5IhXRT+hrEawKMcoRh5oHzHy
	 Hc6NPAJR5kcSBHFaIKoyj4oH9JoEYy/LmYnvU6TfKq66WLPM2ej91ZctY/zthwqDJSuRA
	 9Wn62NAf6+z6/cA1HyIbUEd6/6rnAa4L5QCWdZ43dLnS88hnMXCPqx5Zd0wRI+FbEyxeT
	 5WpAETLUchnJfPttZJ0ANp5dsI8XiR+X3kHxIA5n9d+gpmBfzvHr0rRegEa8dzASShtdm
	 /bG/FEMAFnFwn3WVRmggYGLX7OCSG96h7r3I+5950uDYrIhhAk+EnQXhAclP3YflGgg==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797815421;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:Message-ID:Date:MIME-Version:User-Agent:From:Subject:
	 To:Cc:References:Content-Language:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-MBO-RS-ID:X-MBO-RS-META:X-BeenThere:
	 X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:Errors-To;
	bh=kaBUdL9vq3I0fMvKxegMnA87EqDY84/NjAo1g337PWU=;
	b=U5Aa8YQ10O/jALWtsFK7VgadAO0P6Ojd3qjOzGTW6P9Y/i3hCyuDzxh0TYW/AjZZIBMs
	 N8KhNL8MCNtlyfiy33v9UcZxHXMP5KpgcHXc4wdN3FmvYWAWl8GuYTHFbE7Dzs+/FZxQw
	 zi+jhldyALcBblSlWUvB8et+/8NfZUF12O1BlcYRs3ziMlIfb4j4P5F1iMT8QOjpdFPyu
	 Owxa2BSqqhsjgGbetLcm684eBKoVs3YuO7DQ9bf+3ixDuTCtSihAEPjqQQQEhPEYC1WXT
	 oiheQLjRvWaFVBqkUlJXZonyUgGElSp8OF2YLMnxOfmWzuELffYuNpwKjWb+D7USd7g==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1797815421;
	bh=kaBUdL9vq3I0fMvKxegMnA87EqDY84/NjAo1g337PWU=;
	h=Date:From:Subject:To:Cc:References:In-Reply-To:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=QkraTqpQEWPJKno+NDdPB8nnld91sEoKv8eCt6pMcQha5qMnlHvH2/A83pbBtXMhZ
	 55Ppsv2NU6r94cErvry/+c+WBM+wMeVpYre+hwtYHjbg8qUjZCGtwJRL8ac5VXdjVP
	 o5E8yHRk9f5PBaC4H83W/Rx2gOqPbugQ3/Idf8hmNtOvslbyaXF1o3PshpAfcoE1/4
	 7q4vwcmtyv/AZyss3lVqEoxBQ3pvj7FbKud9JLKXVzl4phCfcbxDOBXeBYhgWDkeJt
	 zRO5KBylXZR2dsLn1bDrL0X91z2wu6GMdu4dWAaKRCUQmPfQvpuzGHJXlwtnGy8Yy5
	 QD7zEee2m5mFA==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id E1A3D60615;
	Mon, 21 Dec 2026 01:10:20 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [IPv6:2605:bc80:3010::138])
 by lists1.osuosl.org (Postfix) with ESMTP id 73AA59DF
 for <u-boot@lists.u-boot-project.org>; Mon, 21 Dec 2026 01:10:20 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id 5943480CFE
 for <u-boot@lists.u-boot-project.org>; Mon, 21 Dec 2026 01:10:20 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 0jk_p7OnQto9 for <u-boot@lists.u-boot-project.org>;
 Mon, 21 Dec 2026 01:10:19 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 38CC580A5A
Authentication-Results: smtp1.osuosl.org;
 arc=none smtp.remote-ip="2001:67c:2050:0:465::101"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2001:67c:2050:0:465::101; helo=mout-p-101.mailbox.org;
 envelope-from=marek.vasut@mailbox.org; receiver=<UNKNOWN> 
Authentication-Results: smtp1.osuosl.org;
 dmarc=pass (p=reject dis=none) header.from=mailbox.org
Authentication-Results: smtp1.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=mailbox.org header.i=@mailbox.org header.a=rsa-sha256
 header.s=mail20150812 header.b=LNEDxiHH
Received: from mout-p-101.mailbox.org (mout-p-101.mailbox.org
 [IPv6:2001:67c:2050:0:465::101])
 by smtp1.osuosl.org (Postfix) with ESMTPS id 38CC580A5A
 for <u-boot@lists.u-boot-project.org>; Mon, 21 Dec 2026 01:10:18 +0000 (UTC)
Received: from smtp102.mailbox.org (smtp102.mailbox.org
 [IPv6:2001:67c:2050:b231:465::102])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519MLKEM768 server-signature RSA-PSS (4096 bits) server-digest
 SHA256) (No client certificate requested)
 by mout-p-101.mailbox.org (Postfix) with ESMTPS id 4jt0YM4cqSz8v6X;
 Mon, 21 Dec 2026 02:10:15 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=mailbox.org;
 s=mail20150812; t=1797815415;
 h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
 content-transfer-encoding:content-transfer-encoding:
 in-reply-to:in-reply-to:references:references;
 bh=kaBUdL9vq3I0fMvKxegMnA87EqDY84/NjAo1g337PWU=;
 b=LNEDxiHH9xj7FSJBLocUK6leuK2ZX8GtXJBFxUXscvV094ucsZbFdTiiuvx5+AhpZf4dz9
 G6q/lOIgMw+KUobvYcdHe5pRqfru3rn2Se3reXI5jJ8H/HvJ1h7+24fO7vsmQIrWCSamD8
 WrhnhvkdZXYmBjBcK6EILocmXLQzhJptGrsOpKW8qHTNz2HQ5Ox8KDFbhaYLpPV8D2uHAq
 J1yxf/9u1Wu/8gUcjlKjuAV6nXgIYX7o27RY72JU/iQLz32iQqEy2fnWdG7FauxpRNig9A
 P6yqkTv5uM5D6wwhtYnJ+34QBZUdkIsMu7FwyWUYU+wD7dkpFEBrOB4Qt3AO6A==
Message-ID: <aae5801c-bb19-4a7d-bf95-58a9cd362d46@mailbox.org>
Date: Mon, 21 Dec 2026 00:01:54 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
From: Marek Vasut <marek.vasut@mailbox.org>
Subject: Re: [PATCH] usb: xhci: Fix USB 2 root port disable
To: me@flaviutamas.com, u-boot@lists.u-boot-project.org
Cc: Bin Meng <bmeng.cn@gmail.com>, Tom Rini <trini@konsulko.com>
References: <20261220-b4-xhci-usb2-disable-v1-1-269887b5647f@flaviutamas.com>
Content-Language: en-US
In-Reply-To: <20261220-b4-xhci-usb2-disable-v1-1-269887b5647f@flaviutamas.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-MBO-RS-ID: cd44425274bbadbb915
X-MBO-RS-META: uy1fhoz5qsftiowiqzyjr8oayiumqzgf
X-BeenThere: u-boot@lists.u-boot-project.org
X-Mailman-Version: 2.1.30
Precedence: list
List-Id: U-Boot discussion <u-boot.lists.u-boot-project.org>
List-Archive: <http://lists.u-boot-project.org/pipermail/u-boot/>
List-Post: <mailto:u-boot@lists.u-boot-project.org>
List-Help: <mailto:u-boot-request@lists.u-boot-project.org?subject=help>
List-Subscribe: <https://lists.u-boot-project.org/mailman/listinfo/u-boot>,
 <mailto:u-boot-request@lists.u-boot-project.org?subject=subscribe>
X-Spam-Status: No, score=-7.6 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,USER_AGENT_SANE_1 autolearn=no
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 12/20/26 11:29 PM, Flaviu Tamas via B4 Relay wrote:
> From: Flaviu Tamas <me@flaviutamas.com>
> 
> When enumeration fails, usb_hub_port_connect_change() sends
> CLEAR_FEATURE(PORT_ENABLE). The xHCI root hub reports success but
> leaves the port enabled because it writes zero to PORTSC.PED, a
> write-one-to-clear bit (XHCI_PORT_RW1CS in include/usb/xhci.h).
> 
> Tested on a MacBook Pro M1 Pro (J314s) with a Raspberry Pi Pico
> connected directly to a root port. The Pico firmware deliberately
> stalls the configuration descriptor request. With Fedora U-Boot
> 2026.07, GRUB read PORTSC as 0x603 (connected and enabled). With
> only this patch applied, GRUB read 0x6e1 (connected and disabled).
> 
> Write one to PED to disable a USB 2 port. A successful reset enables
> the port. Reject SET_FEATURE(PORT_ENABLE) as unsupported instead of
> writing one to PED and disabling the port.
> 
> Leave SuperSpeed ports alone to preserve unplug detection. See
> xhci_disable_port() and hub_port_disable() in Linux v6.12.
Is this a fix ported from Linux ? If so, is there a matching Linux 
commit SHA ?
