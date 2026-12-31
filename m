Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E47BF606A31F
	for <u-boot@archiver.kernel.org>; Thu, 31 Dec 2026 14:01:36 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=DCjtHnRy;
	dkim=pass (2048-bit key) header.d=mailbox.org header.i=@mailbox.org header.a=rsa-sha256 header.s=mail20150812 header.b=v0QUw2hK
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id C2925806C0;
	Thu, 31 Dec 2026 14:01:36 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 7OXM7iaCFM1T; Thu, 31 Dec 2026 14:01:36 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp1.osuosl.org 2BDCF8070F
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798725696;
	b=Cuzexh9Iw0KIcd9iZ5r/xg5d9BqV6WvvrJwK5e/lLoHVUba/g+yXRxE3ZgNa0bHEKQWi
	 ributyNgcR2PGU2G1VIxoPNYIFZ1yt98k1FUAdBNXM3ZArHWJwlKiDTv8QD6wzWqYNYRJ
	 poaMj8ZWPAi/9d2KiWeAidC5jFkViWJK2trg+L3casYxdSHjPn9oYqEn302iMEPnevV/c
	 wBKCO28ZHG2l4HW5+L2+iVuBbbvZDWdPN0JOqRduE/Si02JrmwUZIbBDJoCHhYxJS2K7Z
	 NSCHczPTlu0XLrTcy8Px7RY2tJkETlZo0nPA40SaPaQ5k+OX4F9SHoJvF+vSCZvILfQ==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798725696;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:Message-ID:Date:MIME-Version:User-Agent:From:Subject:
	 To:Cc:References:Content-Language:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-MBO-RS-META:X-MBO-RS-ID:X-BeenThere:
	 X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:Errors-To;
	bh=gzZZluJ0Xs528xPNEbmgonmjttcreRLopczfgkThrS0=;
	b=XRYcqu6sxlxgF6+9zkXvt0Sa2kbIfxjYdZnMxmrLXNAqyiZ2E3FxzvR/HVibZdEfIlEG
	 5TqVAEw26bfU5Xv98CPczWNS3OHgOeJBU85Ch7prlDHPeXYZyezy4hmFvnA3WUsCXcOrn
	 71f4UYr+MJiUdhgwdJ1VHXiT/H14hnWQzh181jPEsW9nVXpuIx5/woigdhlBVP3s7BxiI
	 KhJGflg7TT0gn6WTeazMAmmvq07F+4f6F4COq1pcKCzR3sGrJeJu2GQUaQtTKUBnMpl1H
	 IOI2GS0Twhs0DpowtEdgApoXA//V7Wj8f8/uwCzNsSK2bsKTjIwz/qhoYxOhf7NL9Lg==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	dmarc=pass header.from=mailbox.org;
	dkim=pass header.d=mailbox.org header.i=@mailbox.org header.a=rsa-sha256 header.s=mail20150812 header.b=v0QUw2hK;
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1798725696;
	bh=gzZZluJ0Xs528xPNEbmgonmjttcreRLopczfgkThrS0=;
	h=Date:From:Subject:To:Cc:References:In-Reply-To:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=DCjtHnRy2gbqsf1gQGG89N4Lsi97jN9IZmhLNaId20ogLQAT3JB7nxomuvpdXxzYd
	 Li1Pm80J59MEuAP7RW04/+04mDU4UOWgLHtXWMNIluUOdqdZENGsCInd7cmGCp2I9S
	 Oj1NzmvFiubgvZ+F2ar9IyYFZBpNMOb5x51SrKK41/hUIKgID3Nel4XnDBsVZs55U5
	 njG2pKBTOOb9DgnynPTwUOmEufejTaRCnfvdj4lk+OvzBQRM5i8r+3pcT1XvUzjqln
	 E/p0Mc0Q+yUeORjDv6yD3lIWKKW6pcBAjKHFkEWsYAmd/bs2Vz6Z8hgDYLBepwCs33
	 PUrHXBwvAhNxg==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id 2BDCF8070F;
	Thu, 31 Dec 2026 14:01:36 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [IPv6:2605:bc80:3010::138])
 by lists1.osuosl.org (Postfix) with ESMTP id A77C1106
 for <u-boot@lists.u-boot-project.org>; Thu, 31 Dec 2026 14:01:34 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id 8D7428062A
 for <u-boot@lists.u-boot-project.org>; Thu, 31 Dec 2026 14:01:34 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 3KdBT_2jZ-bD for <u-boot@lists.u-boot-project.org>;
 Thu, 31 Dec 2026 14:01:34 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp1.osuosl.org CC82380BB5
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=80.241.56.152
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=80.241.56.152;
 helo=mout-p-102.mailbox.org; envelope-from=marek.vasut@mailbox.org;
 receiver=<UNKNOWN> 
Authentication-Results: smtp1.osuosl.org;
 dmarc=pass (p=reject dis=none) header.from=mailbox.org
Authentication-Results: smtp1.osuosl.org;
 dkim=pass (2048-bit key) header.d=mailbox.org header.i=@mailbox.org
 header.a=rsa-sha256 header.s=mail20150812 header.b=v0QUw2hK
Received: from mout-p-102.mailbox.org (mout-p-102.mailbox.org [80.241.56.152])
 by smtp1.osuosl.org (Postfix) with ESMTPS id CC82380BB5
 for <u-boot@lists.u-boot-project.org>; Thu, 31 Dec 2026 14:01:33 +0000 (UTC)
Received: from smtp202.mailbox.org (smtp202.mailbox.org
 [IPv6:2001:67c:2050:b231:465::202])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519MLKEM768 server-signature RSA-PSS (4096 bits) server-digest
 SHA256) (No client certificate requested)
 by mout-p-102.mailbox.org (Postfix) with ESMTPS id 4k0TBd6qLnzKmGZ;
 Thu, 31 Dec 2026 15:01:29 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=mailbox.org;
 s=mail20150812; t=1798725689;
 h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
 content-transfer-encoding:content-transfer-encoding:
 in-reply-to:in-reply-to:references:references;
 bh=gzZZluJ0Xs528xPNEbmgonmjttcreRLopczfgkThrS0=;
 b=v0QUw2hKO8ISu5CCtixbUJG0FNkSwWD1P3lcfCrbEKR0HOsqIOvJOFRe4iC7PPEKc3bWVt
 sQM9jWGbKcs5OplI47wPhklrE+F0p8spSqZGBGMhuKGatxBe5zMhx6E2E+Tzzj5knSKBDf
 uq8TIVGlxHAEmcCsehEILcycUx6pM5QGhEsEY5NwynFsU+KSzocnRn7lV+ooPHpKhOy/6y
 fHQIyFrpfnaGXsufIUVzHsFLMGDwsPzTNhY9p9rqtkcXgjT5qWo0XsdDS/NREP9x/C5Ez0
 AscgUuKPBmgKQ+p8OTcqAUqH192tGfw3kYkE3JTx9wAli+avCxvJ/+BMnaDsnw==
Message-ID: <84ac148b-fc02-4351-9fde-35f4815aef97@mailbox.org>
Date: Thu, 31 Dec 2026 15:01:29 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
From: Marek Vasut <marek.vasut@mailbox.org>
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
Content-Language: en-US
In-Reply-To: <7d3e155d-aed5-4a00-b5c9-fec3e8ae3c7d@arm.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-MBO-RS-META: njwjbd984rscqs9xjiw5gnfsnw7rxbbf
X-MBO-RS-ID: dc2a2f824d94f4bffdf
X-BeenThere: u-boot@lists.u-boot-project.org
X-Mailman-Version: 2.1.30
Precedence: list
List-Id: U-Boot discussion <u-boot.lists.u-boot-project.org>
List-Archive: <http://lists.u-boot-project.org/pipermail/u-boot/>
List-Post: <mailto:u-boot@lists.u-boot-project.org>
List-Help: <mailto:u-boot-request@lists.u-boot-project.org?subject=help>
List-Subscribe: <https://lists.u-boot-project.org/mailman/listinfo/u-boot>,
 <mailto:u-boot-request@lists.u-boot-project.org?subject=subscribe>
X-Spam-Status: No, score=-7.5 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,USER_AGENT_SANE_1 autolearn=no
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 12/31/26 10:39 AM, Jerome Forissier wrote:

Hello Jerome,

[...]

>> +static err_t nfs_tcp_recv(void *arg, struct altcp_pcb *pcb,
>> +			   struct pbuf *p, err_t err)
>> +{
>> +	struct rpc_frag_t rpc_pkt_frag;
>> +	int plen, ret;
>> +
>> +	if (!p)
>> +		goto exit;
>> +
>> +	if (p->tot_len > sizeof(rpc_pkt_frag))
>> +		goto exit;
>> +
>> +	plen = pbuf_copy_partial(p, &rpc_pkt_frag,
>> +				 sizeof(rpc_pkt_frag), 0);
>> +
>> +	ret = nfs_pkt_recv_nosend((unsigned char *)&rpc_pkt_frag.pkt,
>> +				    plen);
> 
> TCP receive callbacks do not preserve record boundaries. This needs
> per-connection buffering and parsing.

This one I do not understand, can you please elaborate ?

The rest should be fixed in V2, which I just posted.

Thank you !
