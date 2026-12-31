Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DDD43606A683
	for <u-boot@archiver.kernel.org>; Thu, 31 Dec 2026 14:53:59 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=ak0hUxMx;
	dkim=pass (2048-bit key) header.d=mailbox.org header.i=@mailbox.org header.a=rsa-sha256 header.s=mail20150812 header.b=E3deW3DZ
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id F28F660651;
	Thu, 31 Dec 2026 14:53:58 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id zYk-ndgKnYnR; Thu, 31 Dec 2026 14:53:57 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp3.osuosl.org 8E4A860707
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798728837;
	b=sTTzA9gn/wVP75jDTIdP4jBdsIFBRKQaa1HIrppk2dygewIZWx/7OvRMzQVG3l3zVALY
	 FUk1rWDkR4YSGBXm7e9aN/kNDSV+OkR77eanRAmg37l7IbLhivrDcgjc6KabH5Odp+bQM
	 ccr/rz1RPGcGX1s41BGdWPIr67HyDXT4rPBt5aMxxCx4WEApViXBb0SUGeMfe+Wd+9KoP
	 /W23pmD+At/OnvmgaO+xVdLYPgpMUn/hA2ANL97C17CXrJDEtDNv8Qeu2i1yc+1M/Dmv1
	 95R9c6rAzdFL4JoLcVxclnQFlguV6jDDJgnvccQRld/gTrKad4N4QcpBfOuVExV49jg==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798728837;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:
	 References:Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-MBO-RS-ID:X-MBO-RS-META:X-BeenThere:
	 X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:Errors-To;
	bh=lgqf3hmjRh+oLvqQXVjz3hjTmw4UZRfqzTC5zImWAlQ=;
	b=ZmvUaAyQe+OJ8aPuIHcYqK7Nat8RNtwn7qupSwyLI30R4cOhIOi81MtkkFAEu5oV57wA
	 vjSq2WQxKvxCJ9hOxnWPW8naA1uQjtF/JqMyVBUTmiZG8r9U7wTFkTpP8iK/Pj+4oNtVA
	 s5/6D9xFBM0yhVU64qrFrzl0K4z0Do5s1Ga1RqTTYLNQ2FmfslZDWGBEpLVEPWSuOHYKR
	 mcDX/NlkTI9KLkCm8UFUheER5Tjvd+IkOaZtyiGVoZAKcqA/rVxjWSFx6b+eH3K1ODLFe
	 cp9eZoKu8pyYvMwkr7UeK7ZJAhV6CxsHG9BH4P2K83YjPgPU5sB5lDsxCg/LqxfY4jA==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1798728837;
	bh=lgqf3hmjRh+oLvqQXVjz3hjTmw4UZRfqzTC5zImWAlQ=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=ak0hUxMxbc7Pb4ur9KitJSl8KMnLJ8ouLHjGlGiXlLkqnfUNmHhMMgss96ztgvgIy
	 OdRxjMa95CTGxsttN8NIh2mCuVZfEfkSo3jq2BWBNgMVowqzFhM+iNk+1SwgnMTcFE
	 EDD0mP7VFj4UuOgxbz9uRbjZQrkWafSKL9jug+kUOcJlMWtAOSWjriYZUKTC0A791J
	 /IV9sS8suMyY2mmS4Ll7kvXu2smz8u9sOIWr8KKIdG+9Y55kmsmjNETbCd4v7zA7qf
	 yXj9HH8zYwX/qmPsfYh85AI4DqUduCrYkSIbJUutGvRi8xE5Z7j04mUMaLirV1ZhB7
	 bUc9XfVk7ocMg==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id 8E4A860707;
	Thu, 31 Dec 2026 14:53:57 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [IPv6:2605:bc80:3010::138])
 by lists1.osuosl.org (Postfix) with ESMTP id E7772448
 for <u-boot@lists.u-boot-project.org>; Thu, 31 Dec 2026 14:53:55 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id CD7BF80BA4
 for <u-boot@lists.u-boot-project.org>; Thu, 31 Dec 2026 14:53:55 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id RkXFzGUvunpn for <u-boot@lists.u-boot-project.org>;
 Thu, 31 Dec 2026 14:53:55 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp1.osuosl.org A782180B99
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=80.241.56.171
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=80.241.56.171;
 helo=mout-p-201.mailbox.org; envelope-from=marek.vasut@mailbox.org;
 receiver=<UNKNOWN> 
Authentication-Results: smtp1.osuosl.org;
 dmarc=pass (p=reject dis=none) header.from=mailbox.org
Authentication-Results: smtp1.osuosl.org;
 dkim=pass (2048-bit key) header.d=mailbox.org header.i=@mailbox.org
 header.a=rsa-sha256 header.s=mail20150812 header.b=E3deW3DZ
Received: from mout-p-201.mailbox.org (mout-p-201.mailbox.org [80.241.56.171])
 by smtp1.osuosl.org (Postfix) with ESMTPS id A782180B99
 for <u-boot@lists.u-boot-project.org>; Thu, 31 Dec 2026 14:53:53 +0000 (UTC)
Received: from smtp1.mailbox.org (smtp1.mailbox.org
 [IPv6:2001:67c:2050:b231:465::1])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519MLKEM768 server-signature RSA-PSS (4096 bits) server-digest
 SHA256) (No client certificate requested)
 by mout-p-201.mailbox.org (Postfix) with ESMTPS id 4k0VM20Dx3zMlLd;
 Thu, 31 Dec 2026 15:53:50 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=mailbox.org;
 s=mail20150812; t=1798728830;
 h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
 content-transfer-encoding:content-transfer-encoding:
 in-reply-to:in-reply-to:references:references;
 bh=lgqf3hmjRh+oLvqQXVjz3hjTmw4UZRfqzTC5zImWAlQ=;
 b=E3deW3DZt3UauTfe1oMbJtgI5zdRXf3EKIxS4MhpyDc4VNRmKT4i7vo8Mrsiy6p172yWqH
 Q3yiV30X5IsWN5e0dI0RWOIizGIUzpbOisONGSdgFea3acXGdHTpggbvKjaZeE3GmM6nni
 EspQlSTz9g4d14+YRX1wPglxnsRBLKJTMb32vsqTZlDHsXvQGvOmpkF1GF/uHVGzyYo2f4
 YjwIFRz4whF0cv2L7pX3s9fXsbVCDSU6Y7qzluuVaNhLDib8cShztI17ipvC6R2iRRSjeG
 difJi9ceXRUJnQb26eW2KVLva89q0fMbyWI3q8jqtvNSCklSI6uTCynj3UQuvw==
Message-ID: <38a72334-a762-48c5-915b-6022812dbc71@mailbox.org>
Date: Thu, 31 Dec 2026 15:51:59 +0100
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
Content-Language: en-US
From: Marek Vasut <marek.vasut@mailbox.org>
In-Reply-To: <93cd4edb-ce3a-4aa2-8a64-f24a78a7243d@arm.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit
X-MBO-RS-ID: d5889871d6715aaa21d
X-MBO-RS-META: sokqs6g9xmf164ubi8dmqnhichk34p9r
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

On 12/31/26 3:20 PM, Jerome Forissier wrote:

Hello Jerome,

> On 31/12/2026 15:01, Marek Vasut wrote:
>>>> +static err_t nfs_tcp_recv(void *arg, struct altcp_pcb *pcb,
>>>> +               struct pbuf *p, err_t err)
>>>> +{
>>>> +    struct rpc_frag_t rpc_pkt_frag;
>>>> +    int plen, ret;
>>>> +
>>>> +    if (!p)
>>>> +        goto exit;
>>>> +
>>>> +    if (p->tot_len > sizeof(rpc_pkt_frag))
>>>> +        goto exit;
>>>> +
>>>> +    plen = pbuf_copy_partial(p, &rpc_pkt_frag,
>>>> +                 sizeof(rpc_pkt_frag), 0);
>>>> +
>>>> +    ret = nfs_pkt_recv_nosend((unsigned char *)&rpc_pkt_frag.pkt,
>>>> +                    plen);
>>>
>>> TCP receive callbacks do not preserve record boundaries. This needs
>>> per-connection buffering and parsing.
>>
>> This one I do not understand, can you please elaborate ?
> 
> TCP only provides an ordered byte stream. A call to the receive callback
> does not necessarily correspond to one altcp_write() by the peer or to
> one RPC reply.
> 
> For example, if the server sends one RPC record containing 1000 bytes,
> lwIP may invoke the callback first with 300 bytes and then with 704 bytes
> (the four additional bytes are the RPC record marker). The current code
> would pass the first incomplete record to nfs_pkt_recv_nosend(), then
> interpret the middle of the record received by the second callback as a
> new record marker. Conversely, lwIP may deliver two complete RPC records
> in a single callback.
Is there an example of handling this correctly somewhere already ?

Or can LwIP handle this for us ?
