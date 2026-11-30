Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 79172606A31A
	for <u-boot@archiver.kernel.org>; Mon, 30 Nov 2026 23:02:05 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=TcbYmHN1;
	dkim=pass (2048-bit key) header.d=mailbox.org header.i=@mailbox.org header.a=rsa-sha256 header.s=mail20150812 header.b=ZxJKiWlJ
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id 411B3607F3;
	Mon, 30 Nov 2026 23:02:05 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id d7yooaHWJfSB; Mon, 30 Nov 2026 23:02:04 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 7B1AC607C6
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796079724;
	b=Q7xEyBh4Vq6QgqIXNtthGnsuNLUmWvl7wAcQQ1A8C3EqLW6YiLgounuyYYO1KdGn2N97
	 5cvFIuVTBw2oZlgJRlLpV6RXJzcy4OdZHiz0zG5LkAOHK2fk80QKXzhaqsBKiPkjatm7V
	 GHoUP3k6tB7wqglxtm5i7ry6kwm6khZa2wj5iMn0PDiYdpO+u778Zq/MZ9tQGOwZlNhN7
	 zJsQ1XM3jrk9yhzcM/SuMF8vabc330p8wTFBspoVP4yMeO9mfFJsqTV2VAFuuzJghvipR
	 rnNLYL7cYbwGS4SEf89SrsKnkrKzXEz1FsJFuJ+3iewPwSCTVjm/wJIVqlj1HgUUkCQ==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796079724;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:Message-ID:Date:MIME-Version:User-Agent:Subject:To:
	 References:Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-MBO-RS-ID:X-MBO-RS-META:X-BeenThere:
	 X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:Errors-To;
	bh=ibubOCI2ph7hwX4AUCxq5jN8cA/S1DHjdP7nMY961Ac=;
	b=Wit1Nvm1txjxGNrD0conWsoF8fNfIDaUUNISIF7MB3EC7sZyzVZdTE5cVRSriaEXty8w
	 lWYvn4afPRi+2wnu/x1Es5tabJ6uZuBq0Ow+cDpjCM6iHIOoUOQTxBxNx2Ly0eaJG7+DE
	 Bxwg3+q3Td9xhQleJd/Nhbq93Oy4wBlJXGuixdOMCuKpoUCa/116h1dY/t3N1B1ulsKRI
	 TT7434sfxKimr6blPB5BVg3CWrc3DWpTm9/GxTn157uf2ZiUBouKBqxjSJXtAxGD3mo5l
	 Xvc8eY59lYnbuierZ/FaGvICxdNOXgpI/wb3+FGsXVCcE9rgyJHzkAnMGJVILQgV6Fw==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1796079724;
	bh=ibubOCI2ph7hwX4AUCxq5jN8cA/S1DHjdP7nMY961Ac=;
	h=Date:Subject:To:References:From:In-Reply-To:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=TcbYmHN1+1/WHguApZpXr9WjJwgype5TLlt1t0H9b+F5PIgS9jR4YFq6wfAo/E6V/
	 fMI3APHce4FXPc0sGEf9RSfQUIW1/6qlpk7l1wbCSzL/WA6i4aFrFa2e1Cjzkpn7IM
	 Ds52K9mZiix+PQIeZdRnp37BgNZnQoA5MSUYux852wwPP8blOmlFZIX5NVDXZFJ9S7
	 TmZ6QJkLE5/lVTO9dZvgJeC1W9hHFUoToBR67C6oHgSQdoD/mMHqwbCVabLWxGtaib
	 x9M6jQFP3nc5nsfGax1MJtlk0OtLP05iBjv5T7lx4J5A1TGhjV/fzKoJF5WYhgZJYn
	 DDG7f/yLZXEOA==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id 7B1AC607C6;
	Mon, 30 Nov 2026 23:02:04 +0000 (UTC)
Received: from smtp2.osuosl.org (smtp2.osuosl.org [IPv6:2605:bc80:3010::133])
 by lists1.osuosl.org (Postfix) with ESMTP id EE0C5523
 for <u-boot@lists.u-boot-project.org>; Mon, 30 Nov 2026 23:02:03 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp2.osuosl.org (Postfix) with ESMTP id D3DF24020D
 for <u-boot@lists.u-boot-project.org>; Mon, 30 Nov 2026 23:02:03 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp2.osuosl.org ([127.0.0.1])
 by localhost (smtp2.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 4ojJG2U5D5kW for <u-boot@lists.u-boot-project.org>;
 Mon, 30 Nov 2026 23:02:03 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp2.osuosl.org 6E04240079
Authentication-Results: smtp2.osuosl.org; arc=none smtp.remote-ip=80.241.56.152
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=80.241.56.152;
 helo=mout-p-102.mailbox.org; envelope-from=marek.vasut@mailbox.org;
 receiver=<UNKNOWN> 
Authentication-Results: smtp2.osuosl.org;
 dmarc=pass (p=reject dis=none) header.from=mailbox.org
Authentication-Results: smtp2.osuosl.org;
 dkim=pass (2048-bit key) header.d=mailbox.org header.i=@mailbox.org
 header.a=rsa-sha256 header.s=mail20150812 header.b=ZxJKiWlJ
Received: from mout-p-102.mailbox.org (mout-p-102.mailbox.org [80.241.56.152])
 by smtp2.osuosl.org (Postfix) with ESMTPS id 6E04240079
 for <u-boot@lists.u-boot-project.org>; Mon, 30 Nov 2026 23:02:01 +0000 (UTC)
Received: from smtp202.mailbox.org (smtp202.mailbox.org
 [IPv6:2001:67c:2050:b231:465::202])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519MLKEM768 server-signature RSA-PSS (4096 bits) server-digest
 SHA256) (No client certificate requested)
 by mout-p-102.mailbox.org (Postfix) with ESMTPS id 4jdffZ4ZTqzKvmh;
 Tue, 01 Dec 2026 00:01:58 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=mailbox.org;
 s=mail20150812; t=1796079718;
 h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
 to:to:cc:mime-version:mime-version:content-type:content-type:
 content-transfer-encoding:content-transfer-encoding:
 in-reply-to:in-reply-to:references:references;
 bh=ibubOCI2ph7hwX4AUCxq5jN8cA/S1DHjdP7nMY961Ac=;
 b=ZxJKiWlJZg0K8POBxIq1QOWgG+ojO83HJwLep+JmGZdtQ03Da+YqLQoaxkixbcke2J0R8i
 JPqXdL2kHUOXsrF9cuhSI6RLNauetc5zzT5T8V1L+inenye9nnlNjjFp5ykxemLYRhO561
 7GisOdCPF4DUfP3uDB5pKfz/yIHR0dOWiu/qAKQaUgojzUO4dn0mTSkV15LzUakwMoCNBD
 iel9pHqkj+VtqUXLBwNlMU317WNok5NgV0gYIjUvaPY7k0kMlslyjQBpvlLVIvnxYsHRG5
 ic5Hf4R6SXwa3zBGzVZpx714kO86wxw/bRUo87HvUxyLy6/jyKWfFZyeIYAQow==
Message-ID: <2637629d-dd4d-4dbc-8ea6-9291d98aa94c@mailbox.org>
Date: Mon, 30 Nov 2026 18:12:30 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v1] usb: host: load Renesas xHCI firmware from a
 build-time supplied file
To: Aswin Murugan <aswin.murugan@oss.qualcomm.com>, trini@konsulko.com,
 bmeng.cn@gmail.com, iwamatsu@nigauri.org, neil.armstrong@linaro.org,
 jbx6244@gmail.com, senthilkumar.l@oss.qualcomm.com,
 u-boot@lists.u-boot-project.org
References: <20261126062031.3858066-1-aswin.murugan@oss.qualcomm.com>
 <4afe2880-1663-49e1-ba2e-446e7cfdb8ce@mailbox.org>
 <365ca65d-44ba-4acf-a92b-69f7d5457dc2@oss.qualcomm.com>
Content-Language: en-US
From: Marek Vasut <marek.vasut@mailbox.org>
In-Reply-To: <365ca65d-44ba-4acf-a92b-69f7d5457dc2@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-MBO-RS-ID: 37b7e1565a47891f280
X-MBO-RS-META: 4d6zzuktafeitj6gfbphur44zr777hju
X-BeenThere: u-boot@lists.u-boot-project.org
X-Mailman-Version: 2.1.30
Precedence: list
List-Id: U-Boot discussion <u-boot.lists.u-boot-project.org>
List-Archive: <http://lists.u-boot-project.org/pipermail/u-boot/>
List-Post: <mailto:u-boot@lists.u-boot-project.org>
List-Help: <mailto:u-boot-request@lists.u-boot-project.org?subject=help>
List-Subscribe: <https://lists.u-boot-project.org/mailman/listinfo/u-boot>,
 <mailto:u-boot-request@lists.u-boot-project.org?subject=subscribe>
X-Spam-Status: No, score=-5.8 required=3.0 tests=BAYES_00,DATE_IN_PAST_03_06,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_PASS,
	USER_AGENT_SANE_1 autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 11/30/26 5:48 PM, Aswin Murugan wrote:

Hello Aswin,

>> Can you try to use request_firmware_into_buf_via_script() and load the 
>> firmware from storage instead ? This way the firmware can be kept 
>> outside of the U-Boot binary, which is preferable.
>>
> Thanks for the suggestion. Normally we'd agree, but it doesn't work for 
> this boot flow.
> The Renesas xHCI controller sits in front of the only network device 
> (USB Ethernet), so the controller must be initialized and its firmware 
> loaded before DHCP/TFTP can be used. In network-boot deployments, 
> storage containing the firmware may also not be available at this stage.
> This results in a circular dependency, when the driver's probe() runs, 
> neither a usable network path nor guaranteed storage access exists. The 
> firmware therefore has to be available in the U-Boot image itself, which 
> is why it is embedded at build time.

U-Boot had to be loaded from somewhere, can the same place contain the 
firmware (separately) from U-Boot ? If so, then you can use the script 
loader to pull the firmware from there.

>> Is the firmware loading code imported from Linux or written from scratch?
>>
> Yes, it was ported from Linux xhci-pci-renesas.c, will add this info in 
> the commit msg for V2

Please include the abbreviated commit SHA and commit subject of the 
kernel commit from which this was ported.

-- 
Best regards,
Marek Vasut
