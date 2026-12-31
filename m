Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CABD6606A31F
	for <u-boot@archiver.kernel.org>; Thu, 31 Dec 2026 17:44:05 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=rkdkQOXo;
	dkim=pass (2048-bit key, unprotected) header.d=mailbox.org header.i=@mailbox.org header.a=rsa-sha256 header.s=mail20150812 header.b=FqRt72VT
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id A12666071B;
	Thu, 31 Dec 2026 17:44:05 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id aCVOrbG79Dqz; Thu, 31 Dec 2026 17:44:05 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp3.osuosl.org D32AC60707
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798739045;
	b=D/+cxHqV5bTlBs/9ZfdiSADyhcC2D1ZZFsMOf3LpTGuPDqdORl+h5EEX7x+C7BaZARRa
	 Y7b9YmiACdHE7dXZWx9sNrMlYzb7ND+rfOxzKNBDOvJ+3pE5VCz5x/6wBBd168hJ/x9kd
	 gaOorHPWwQqg/wJI5YhoYuOKtnqG8jhMtmkdbM13fvWz7YII4H54vdMnlSsSlBniqzsP1
	 OfLyjGmDJYKN73LhB3R2t4vy99SZlcBZlBAsS+niZn7BFjMNbeXWEAv36dkuApG3wscOo
	 9AAKHqpT2nHhaPVBWpIk3YmlKOuLJY1ZxTsIBB9yrnNcssnwD7c/3CIsEUI+8Zo6wfw==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798739045;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:
	 References:Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-MBO-RS-META:X-MBO-RS-ID:X-BeenThere:
	 X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:Errors-To;
	bh=4bZLS7+UHLDldyQtoTVl/Jf0ckImrnV1Pflp8gVhiQQ=;
	b=IFLurUB4+m65oJHecTUXE9v/yUzLDzTPInicb8EGcpfLduxb5W7X6JGEZwc5PTVluq4U
	 21OROp37xTcHWLIeYNHJ3c3V1wF0hxpqTRgclXxxP0BrPB7GxW4Gd3gUNvYlhueqxtDbE
	 pI7VIJUEWfUewLvHB22OIRR7w/bm9BmIT9U0M6HNkwIRHlywefKY9mFSz353b4cVzJuk7
	 VXQ+EzecyYM/+IjK0jWGtt1XhEg03+pa7l6XAJoGouI5rCy2vPInSz531lw6zOhKJ95A5
	 7F9U1mOw+HpH09evefZ5dRRe5Fs1a0ZAuvikp4EzEWs0hH4529FL+Zj9r7hwxp9dOFA==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1798739045;
	bh=4bZLS7+UHLDldyQtoTVl/Jf0ckImrnV1Pflp8gVhiQQ=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=rkdkQOXoU0n16o3gYkEd1W6MFm3bbuhb09RA7DcBjPLGA2kKgR9CUufiuOMc3993x
	 3lTV2AJy2cRAM3Zs1Ui0MfAAfWNNyWChMZEJ9CQrSv4mJB7nGGAoD8Y1cAPTPNshUa
	 LTSSQ9m8vxe2zTzZXhA8Nidz8Zv00S00/Sf3Uy1nNJ5daRjVTKfNhzvlWH+d9WAbbO
	 cFl+cOGHoN2tjctVcLG0YvL7esAofGg1cCWxNWGziI+3twr8pAxTlVIpABYxF5Ijfj
	 8DbeGxR9pGBZIQZyCITj9meT+uKPKAFV/ROOtDwGOyFske+2PIEyPCrdE55MIZC8OR
	 Kw1LYKez7SkNA==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id D32AC60707;
	Thu, 31 Dec 2026 17:44:04 +0000 (UTC)
Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
 by lists1.osuosl.org (Postfix) with ESMTP id 64F74448
 for <u-boot@lists.u-boot-project.org>; Thu, 31 Dec 2026 17:44:03 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp4.osuosl.org (Postfix) with ESMTP id 4A8E440583
 for <u-boot@lists.u-boot-project.org>; Thu, 31 Dec 2026 17:44:03 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id JTphsrIkhj7x for <u-boot@lists.u-boot-project.org>;
 Thu, 31 Dec 2026 17:44:02 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp4.osuosl.org 7F9584031F
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=80.241.56.152
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=80.241.56.152;
 helo=mout-p-102.mailbox.org; envelope-from=marek.vasut@mailbox.org;
 receiver=<UNKNOWN> 
Authentication-Results: smtp4.osuosl.org;
 dmarc=pass (p=reject dis=none) header.from=mailbox.org
Authentication-Results: smtp4.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=mailbox.org header.i=@mailbox.org header.a=rsa-sha256
 header.s=mail20150812 header.b=FqRt72VT
Received: from mout-p-102.mailbox.org (mout-p-102.mailbox.org [80.241.56.152])
 by smtp4.osuosl.org (Postfix) with ESMTPS id 7F9584031F
 for <u-boot@lists.u-boot-project.org>; Thu, 31 Dec 2026 17:44:00 +0000 (UTC)
Received: from smtp102.mailbox.org (smtp102.mailbox.org
 [IPv6:2001:67c:2050:b231:465::102])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519MLKEM768 server-signature RSA-PSS (4096 bits) server-digest
 SHA256) (No client certificate requested)
 by mout-p-102.mailbox.org (Postfix) with ESMTPS id 4k0Z7K6yBdzKqG9;
 Thu, 31 Dec 2026 18:43:57 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=mailbox.org;
 s=mail20150812; t=1798739038;
 h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
 content-transfer-encoding:content-transfer-encoding:
 in-reply-to:in-reply-to:references:references;
 bh=4bZLS7+UHLDldyQtoTVl/Jf0ckImrnV1Pflp8gVhiQQ=;
 b=FqRt72VTBbsUQ9up9mEpEKGrPO8nZ9jvhALevFvXsXWc5ptltOHTMcRfEo0+FIDzV47wpc
 CNNyjEMhmdDYF7eyGPdOCpCcPd4G3Lw42WKip1vEEAZ66XaZBGE+GpFdTYsYwsUk3357Wy
 Hp/n2buBdoLdgp2wGXlM6BSEqMR9qPdB1Rt0T5xTd+NYp8mSwpTiR4DNPNKR1GAfUVbYCl
 Eg0f6tT6Y+AegJVHgWFIKLDvHSc9V5uLS0JRGI8gW2UlZySQcjTwu4XhCoMet8Jv2Ln9n6
 AEgkoKV3NR+ZDtZ4u2aXGeq/T/qgbBPSLGztCofzMKb2LtcAaVBqb/Wi4CV+LQ==
Message-ID: <f472ecdb-f1ae-4879-aad4-b93e21691381@mailbox.org>
Date: Thu, 31 Dec 2026 17:28:20 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH 3/3] net: nfs: Introduce NFSv3 over TCP with LwIP
To: Jerome Forissier <jerome.forissier@arm.com>
Cc: u-boot@lists.u-boot-project.org,
 Andrew Goodbody <andrew.goodbody@linaro.org>,
 James Hilliard <james.hilliard1@gmail.com>,
 Shahriyar Jalayeri <shahriyar@byteray.co.uk>, Tom Rini <trini@konsulko.com>,
 nd@arm.com
References: <20261121170127.942522-1-marek.vasut+renesas@mailbox.org>
 <20261121170127.942522-3-marek.vasut+renesas@mailbox.org>
 <7d3e155d-aed5-4a00-b5c9-fec3e8ae3c7d@arm.com>
 <84ac148b-fc02-4351-9fde-35f4815aef97@mailbox.org>
 <93cd4edb-ce3a-4aa2-8a64-f24a78a7243d@arm.com>
 <38a72334-a762-48c5-915b-6022812dbc71@mailbox.org>
 <c4251e98-6d0a-4a01-b39a-c42c23d0de5d@arm.com>
Content-Language: en-US
From: Marek Vasut <marek.vasut@mailbox.org>
In-Reply-To: <c4251e98-6d0a-4a01-b39a-c42c23d0de5d@arm.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit
X-MBO-RS-META: 884cewqihqh6bpc7ntkuzfyzswk6fj9z
X-MBO-RS-ID: f3cd36b4b56a008d7db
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
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_SANE_1
	autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 12/31/26 4:24 PM, Jerome Forissier wrote:

[...]

>>>>> TCP receive callbacks do not preserve record boundaries. This needs
>>>>> per-connection buffering and parsing.
>>>>
>>>> This one I do not understand, can you please elaborate ?
>>>
>>> TCP only provides an ordered byte stream. A call to the receive callback
>>> does not necessarily correspond to one altcp_write() by the peer or to
>>> one RPC reply.
>>>
>>> For example, if the server sends one RPC record containing 1000 bytes,
>>> lwIP may invoke the callback first with 300 bytes and then with 704 bytes
>>> (the four additional bytes are the RPC record marker). The current code
>>> would pass the first incomplete record to nfs_pkt_recv_nosend(), then
>>> interpret the middle of the record received by the second callback as a
>>> new record marker. Conversely, lwIP may deliver two complete RPC records
>>> in a single callback.
>> Is there an example of handling this correctly somewhere already ?
>>
>> Or can LwIP handle this for us ?
> 
> Not directly, but I believe the best example to follow is lwIP’s MQTT
> client:
> - mqtt_tcp_recv_cb() in lib/lwip/lwip/src/apps/mqtt/mqtt.c
> - mqtt_parse_incoming() in the same file
> 
> The NFS implementation needs the same general pattern, adapted to ONC RPC
> record markers and with parsing state kept separately for each connection.
Hmmmm, thus far I always get the full packet, how do I simulate this, 
reduce MTU on the server side ? Doesn't the server set do not fragment 
in IP header though ?

Worse, it seems the packet I get does not really have much of a marker, 
all I could find is a sequence number. Maybe I can add something to that?
