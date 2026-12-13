Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 363A4606A31D
	for <u-boot@archiver.kernel.org>; Sun, 13 Dec 2026 23:22:03 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=jjlxE8o0;
	dkim=pass (2048-bit key) header.d=mailbox.org header.i=@mailbox.org header.a=rsa-sha256 header.s=mail20150812 header.b=Bt0Kvika
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id B11E840BED;
	Sun, 13 Dec 2026 23:22:01 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 7nZX2oMeg191; Sun, 13 Dec 2026 23:22:01 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org E7DE340B7B
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797204121;
	b=l9zxlvQzBWi3CAJbGGFr563L1s3f4tZh7H64RtYksFT2qicoox14/BctRVEJi3jb7kkF
	 tG7r4wLWWjczL8RAgdbeACIHlQAv6DuH3Mf/zblPdRdQLJVq65AGLsd4WpiVZ4QMbjAFw
	 fyx7a+lO/ZAwVouSjbdz3RPrhqG/hEv4UFnqwCNzkiPJ5hjO/KxEuCWjVNwa6yM9OS27L
	 b5jkyTErr06Fc1JN0jvefDVUQWlzZf+WVCivdzBBLue2AHKwYkIODbFLIezgF7Mhp3d5y
	 rRfmjlBWz4IWmUMjH5pQ46qfRMwbpscJzOqq5kLcAnaTkre645gA33Uy9mDhWcMa6zg==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797204121;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:
	 References:Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-MBO-RS-META:X-MBO-RS-ID:X-BeenThere:
	 X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:Errors-To;
	bh=Od48Q0zkh1Zh7pdos1ayodrwWLeA7iWi0TozOsFbtek=;
	b=JPdHUjyurZHVDN79Xn8aCtV/oSm8Xyo+7Iop0vIqb1DGlQ1Mn4r9dZ4fadAE08OEGX3l
	 VG+BGrlUVyWk1ggWngEmqU5RgtSaZoWN7dUqrF+ywffePOy+6r+pUPGvFgDkl4w5UGqFq
	 M5xt8YciXyRRVgP1vKtonN/+U3x9l2UUn3PnnU6mpuTY9qsa1VWxaJncs4wnP9YotLOrs
	 lyUeayiLj8pXonOyj1Wg9IHDWMPgZhpYlgMR1Z6kiliBC0Wpc+XVMmVWBTNwFiy96Bcp9
	 bKRAkAN5gnSjRjZ8xH3i/7BUvT78ImSMteiE2ZtwMF4lQWYhb5Dm1yoArT0JObo0tng==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	dmarc=pass header.from=mailbox.org;
	dkim=pass header.d=mailbox.org header.i=@mailbox.org header.a=rsa-sha256 header.s=mail20150812 header.b=Bt0Kvika;
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1797204121;
	bh=Od48Q0zkh1Zh7pdos1ayodrwWLeA7iWi0TozOsFbtek=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=jjlxE8o0OJPHMEQ9HHvWKgJ0GLWTS1qJLWFCtpmwXtH3iZpQBCj7g5EW+PhpvqRQd
	 TmhQtuROM4qE07LKf2kg4pVM60U8SCSO/s83HsZTN95sXefc6WeYXu+s6nRsRObrHU
	 4hrG+RpvU45iK0eKMHKWOS8QaRbRGgud+3SGO5VkI8hotYSFJvIkxpEuLDEIj6jWnX
	 WhsxBdEs8fkMjj/gPImQm1ua7B7ODzEOQfkccblBM4JmjfzihpcGqUefmRmLW9kfXF
	 GiSncbtOmwY1+xE9sofcsXImaSKbIMD0vNnCHzNln/drsbtK+MS77E1H8cYLDROfW3
	 lA764SeuTFF0A==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id E7DE340B7B;
	Sun, 13 Dec 2026 23:22:00 +0000 (UTC)
Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
 by lists1.osuosl.org (Postfix) with ESMTP id D86B8F3
 for <u-boot@lists.u-boot-project.org>; Sun, 13 Dec 2026 23:21:55 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp4.osuosl.org (Postfix) with ESMTP id D643840B5C
 for <u-boot@lists.u-boot-project.org>; Sun, 13 Dec 2026 23:21:55 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id gwanYi3sFWnx for <u-boot@lists.u-boot-project.org>;
 Sun, 13 Dec 2026 23:21:55 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org DB0BB40B45
Authentication-Results: smtp4.osuosl.org;
 arc=none smtp.remote-ip="2001:67c:2050:0:465::102"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2001:67c:2050:0:465::102; helo=mout-p-102.mailbox.org;
 envelope-from=marek.vasut@mailbox.org; receiver=<UNKNOWN> 
Authentication-Results: smtp4.osuosl.org;
 dmarc=pass (p=reject dis=none) header.from=mailbox.org
Authentication-Results: smtp4.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=mailbox.org header.i=@mailbox.org header.a=rsa-sha256
 header.s=mail20150812 header.b=Bt0Kvika
Received: from mout-p-102.mailbox.org (mout-p-102.mailbox.org
 [IPv6:2001:67c:2050:0:465::102])
 by smtp4.osuosl.org (Postfix) with ESMTPS id DB0BB40B45
 for <u-boot@lists.u-boot-project.org>; Sun, 13 Dec 2026 23:21:54 +0000 (UTC)
Received: from smtp2.mailbox.org (smtp2.mailbox.org
 [IPv6:2001:67c:2050:b231:465::2])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519MLKEM768 server-signature RSA-PSS (4096 bits) server-digest
 SHA256) (No client certificate requested)
 by mout-p-102.mailbox.org (Postfix) with ESMTPS id 4jnfTX06bkzKmXm;
 Mon, 14 Dec 2026 00:21:52 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=mailbox.org;
 s=mail20150812; t=1797204112;
 h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
 content-transfer-encoding:content-transfer-encoding:
 in-reply-to:in-reply-to:references:references;
 bh=Od48Q0zkh1Zh7pdos1ayodrwWLeA7iWi0TozOsFbtek=;
 b=Bt0KvikaI42uEEAqxZ9SZssi/3hKyePOZ6P24UGqWzkhs/K056M/ySLbNbQHuNQ92YkxV0
 qYZRdoNJqKSt904aWv+QDrt/A/DpA0lZPSbj29GFOia3RpFWv9d7C/O4X/zCdA96fAKa6X
 6L6pyq4Ph1qkqeWAufA2wGuQJfHuvwNkSePM6RwvniCKSbeRExvwKXW0GVaYWchI7L3T1g
 lLi20HOjNupq4uqmH2ycQKpwJwpBWFHjJ8JpvJ+Z1v6tSEm32Z/vV3lT42vyHQExH4PHnb
 +fEH2Kh75xAUWNsehZgYFJMH2jgRwQAG1PfFvh6Sit/PX7ICL8hJNH2OISzBpg==
Message-ID: <9f331281-09e5-4a60-99b8-9aa3e6521ad1@mailbox.org>
Date: Sun, 13 Dec 2026 14:59:54 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH 3/3] configs: rcar-gen5: Enable env erase on the Ironhide
 Cortex-A U-Boot
To: =?UTF-8?Q?Cl=C3=A9ment_Le_Goffic?= <clegoffic@baylibre.com>,
 u-boot@lists.u-boot-project.org
Cc: Tom Rini <trini@konsulko.com>, Nobuhiro Iwamatsu <iwamatsu@nigauri.org>,
 Aristo Chen <aristo.chen@canonical.com>,
 Ilias Apalodimas <ilias.apalodimas@linaro.org>
References: <20261026-clegoffic-env-flash-erase-v1-0-18777abd1bde@baylibre.com>
 <20261026-clegoffic-env-flash-erase-v1-3-18777abd1bde@baylibre.com>
 <976abcd3-f947-4273-ac2a-97f7eb10f367@mailbox.org>
 <0e93d02f-c708-434f-8f9f-4cac16e393e5@baylibre.com>
 <31cb1345-a095-4afe-a2a8-3351be47459d@mailbox.org>
 <84a211c9-17be-406f-88a9-40c97401f011@baylibre.com>
Content-Language: en-US
From: Marek Vasut <marek.vasut@mailbox.org>
In-Reply-To: <84a211c9-17be-406f-88a9-40c97401f011@baylibre.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit
X-MBO-RS-META: 6kpm6d79x5zyim6p6o43wauhi8e5beau
X-MBO-RS-ID: b8e4839359b562e1df6
X-BeenThere: u-boot@lists.u-boot-project.org
X-Mailman-Version: 2.1.30
Precedence: list
List-Id: U-Boot discussion <u-boot.lists.u-boot-project.org>
List-Archive: <http://lists.u-boot-project.org/pipermail/u-boot/>
List-Post: <mailto:u-boot@lists.u-boot-project.org>
List-Help: <mailto:u-boot-request@lists.u-boot-project.org?subject=help>
List-Subscribe: <https://lists.u-boot-project.org/mailman/listinfo/u-boot>,
 <mailto:u-boot-request@lists.u-boot-project.org?subject=subscribe>
X-Spam-Status: No, score=-16.1 required=3.0 tests=BAYES_00,DATE_IN_PAST_06_12,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_SANE_1
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 12/10/26 10:56 AM, Clément Le Goffic wrote:

Hello Clement,

> On 12/10/26 8:48 AM, Marek Vasut wrote:
>> On 12/7/26 3:35 PM, Clément Le Goffic wrote:
>>
>> Hello Clement,
>>
>>> On 11/4/26 6:08 AM, Marek Vasut wrote:
>>>> On 10/26/26 3:41 PM, Clément Le Goffic wrote:
>>>>> Enable CONFIG_CMD_ERASEENV so that env erase drops the environment saved
>>>>> in the eMMC boot partition.
>>>>>
>>>>> Assisted-by: Claude:claude-opus-5-5
>>>>> Signed-off-by: Clément Le Goffic <clegoffic@baylibre.com>
>>>>> ---
>>>>>     configs/r8a78000_ironhide_defconfig | 1 +
>>>>>     1 file changed, 1 insertion(+)
>>>>>
>>>>> diff --git a/configs/r8a78000_ironhide_defconfig b/configs/r8a78000_ironhide_defconfig
>>>>> index 527d338a663a..bb11166092e1 100644
>>>>> --- a/configs/r8a78000_ironhide_defconfig
>>>>> +++ b/configs/r8a78000_ironhide_defconfig
>>>>> @@ -16,6 +16,7 @@ CONFIG_CLK_COMPOSITE_CCF=y
>>>>>     CONFIG_CLK_SCMI=y
>>>>>     CONFIG_CMD_CLK=y
>>>>>     CONFIG_CMD_ARMFFA=y
>>>>> +CONFIG_CMD_ERASEENV=y
>>>>>     CONFIG_CMD_MEMTEST=y
>>>>>     CONFIG_CMD_SCMI=y
>>>>>     CONFIG_CMD_UFS=y
>>>> This should be enabled in configs/renesas_rcar.config once , not for every board separately, that only leads to inconsistency.
>>>
>>> I did that in v2 [1], but rcar3_salvator-x then fail to build in U-Boot CI with "u-boot.img exceeds file size limit" [2].
>>
>> How much is the S-XS over limit with this ?
> 
> 0x351 bytes: u-boot.img was 0x100351 bytes in the v2 CI run, with a limit of 0x100000 [2].
>   > I suspect we might need to get RELR in first ?
Are you still able to replicate it in current u-boot/next ?
