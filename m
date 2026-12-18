Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 20074606A333
	for <u-boot@archiver.kernel.org>; Fri, 18 Dec 2026 08:44:58 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=ZELC2iBB;
	dkim=pass (2048-bit key, unprotected) header.d=foss.st.com header.i=@foss.st.com header.a=rsa-sha256 header.s=selector2 header.b=WZhAdiL8
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id E7174822CF;
	Fri, 18 Dec 2026 08:44:57 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id ppU8YIKai052; Fri, 18 Dec 2026 08:44:57 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org B8344822D8
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797583496;
	b=ENGpn3kYM3AXTJIxfbVjXXkM7DMLdz4unALeS21Pl4ectPyAe+BmIltCGiraNInHCKg+
	 SRK+nHfNoE1oWT3xGDRGu8VT80ZTCZo8yUjHRXUTFXqS1ANBVcPze1AHvcZTbpndaZeGU
	 rJmuC4UPcJxBVr48UPYe4nRzjP8YhPfArlToTQIJHWvaScydVstBuRnG13t+uSW3F8ZVI
	 TQuJoksmqMU8EyahI3X9ou0UUIqx+5OgRh1I2j3nILiXp+FcIHO+VIAgP4/197N4kNYRM
	 B5sWbkTZEgKEHz0x1/vHvWjJ/9LZW9y/vJNU224vh+QwR71KSrwj6OFYOgCS1o9RXBA==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797583496;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:
	 DKIM-Signature:Received:Received:X-MS-Exchange-Authentication-Results:
	 Received-SPF:Received:Received:Received:Message-ID:Date:MIME-Version:
	 User-Agent:Subject:To:CC:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-Originating-IP:
	 X-ClientProxiedBy:X-EOPAttributedMessage:X-MS-PublicTrafficType:
	 X-MS-TrafficTypeDiagnostic:X-MS-Office365-Filtering-Correlation-Id:
	 X-MS-Exchange-SenderADCheck:X-MS-Exchange-AntiSpam-Relay:
	 X-Microsoft-Antispam:X-Microsoft-Antispam-Message-Info:
	 X-Forefront-Antispam-Report:
	 X-MS-Exchange-AntiSpam-MessageData-ChunkCount:
	 X-MS-Exchange-AntiSpam-MessageData-0:X-OriginatorOrg:
	 X-MS-Exchange-CrossTenant-OriginalArrivalTime:
	 X-MS-Exchange-CrossTenant-Network-Message-Id:
	 X-MS-Exchange-CrossTenant-Id:
	 X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp:
	 X-MS-Exchange-CrossTenant-AuthSource:X-MS-Exchange-CrossTenant-AuthAs:
	 X-MS-Exchange-CrossTenant-FromEntityHeader:
	 X-MS-Exchange-Transport-CrossTenantHeadersStamped:X-BeenThere:
	 X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:Errors-To;
	bh=W5s9wsHcMZma7qttP1CKFyWGhjcTcx3a8OfFVDXZSK0=;
	b=irbksQpOkoZB6KAMOqVIX8RaDwSuOOkLbeqmWFZPoc0pNKKcJupeD08VnNMGYimu9w38
	 ZINWbSV6LTXE+bnHmdFJTGV2OnPDg7WFNKz15N0vqtF6fbWqK2irqDBaHXcKbhJqMYWZe
	 Z2CEEXOipl5U0+udI76+1kinnKe6jUO5FG0u5FoXBuv4GbvUHGnfTpIb+bM3ysid08NJI
	 +mpCIYDBWNjwsnt7I9xIelJuulciy3FUJbMmvEAwyZ3wbGuPreo0ysOa3joGOamTGGr3c
	 BJRfiim7+J/ffhloS4P17yXDUBvbwXl180jVLc+oW0r2fP0OTLf4KKuUPfXoPO1haXQ==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1797583496;
	bh=W5s9wsHcMZma7qttP1CKFyWGhjcTcx3a8OfFVDXZSK0=;
	h=Date:Subject:To:CC:References:From:In-Reply-To:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=ZELC2iBBmOLZx9uVpsKlEA7Ei+zm/Ku52aK3a0dRYzr6u8/3ewBd3+BAumF0LkDo9
	 a6AD+lQ/Qb/t73uL3jCDBtGgMNXWrOlZzs5VgaIsXg3xa6AagVmMZLGSx6Y77CXjwo
	 XRJQiAkrjYwjAeEpfP6mtZCQoKctfwKCz6Q0VaYQ+qaj8xrC1xkv3dSR/DW97nFqMM
	 Zhk9zTH0AzxjhTrD43vC5862U+UTky1ny+TBrAnIegPXlVJ7B6Lv2rPBzDkMp9xp0S
	 MOdT3Lej28x9VLBYifYL7xJNJI95Hh08/ok3Lh2Wnzl+mbDuNmknJNRJwDKbR9MSqg
	 kOER1B9GbIR2Q==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id B8344822D8;
	Fri, 18 Dec 2026 08:44:56 +0000 (UTC)
Received: from smtp2.osuosl.org (smtp2.osuosl.org [140.211.166.133])
 by lists1.osuosl.org (Postfix) with ESMTP id C3328C6
 for <u-boot@lists.u-boot-project.org>; Fri, 18 Dec 2026 08:44:54 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp2.osuosl.org (Postfix) with ESMTP id A75EA40286
 for <u-boot@lists.u-boot-project.org>; Fri, 18 Dec 2026 08:44:54 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp2.osuosl.org ([127.0.0.1])
 by localhost (smtp2.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id fFtRKsIjPJVp for <u-boot@lists.u-boot-project.org>;
 Fri, 18 Dec 2026 08:44:53 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp2.osuosl.org B751A4008F
Authentication-Results: smtp2.osuosl.org; arc=pass header.oldest-pass=0
 smtp.remote-ip="2a01:111:f403:c200::1"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2a01:111:f403:c200::1;
 helo=db3pr0202cu003.outbound.protection.outlook.com;
 envelope-from=patrice.chotard@foss.st.com; receiver=<UNKNOWN> 
Authentication-Results: smtp2.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=foss.st.com
Authentication-Results: smtp2.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=foss.st.com header.i=@foss.st.com header.a=rsa-sha256
 header.s=selector2 header.b=WZhAdiL8
Received: from DB3PR0202CU003.outbound.protection.outlook.com
 (mail-northeuropeazlp170100001.outbound.protection.outlook.com
 [IPv6:2a01:111:f403:c200::1])
 by smtp2.osuosl.org (Postfix) with ESMTPS id B751A4008F
 for <u-boot@lists.u-boot-project.org>; Fri, 18 Dec 2026 08:44:49 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=foss.st.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=W5s9wsHcMZma7qttP1CKFyWGhjcTcx3a8OfFVDXZSK0=;
 b=WZhAdiL8AGypVc/D86ylR6d7LwO6mBariampRTSC5BlQuyLIp2nb+vHmbcQ1oBDeW8gLewn8KV1uxf+gsnVJMIVYeLAXHpRwwrSgyU12OL+ie0EdWwyX7MS5jrqDsx1LJShHCH0eNE+uZ/hQKzXRmQ/WI19cvrfmGVcLVv1wc3HNIoI32RVO+zbZOzdCIaY1yLr3tZKmWv/ZTdVT8Rc2iqMu7JcfA5MaDRJRaj1dbqACwAR5pNUP1Zgovt0uJHNglKmtiQqFdNNkN7NDgFyi63isTr/b8nYjmEe6/nrF3SqpXX8+/2qgxO+wU/CZKGiaAp9p0Ke9AVXhfgHO4my7fA==
Received: from MR1P264CA0206.FRAP264.PROD.OUTLOOK.COM (2603:10a6:501:56::19)
 by DB9PR10MB7218.EURPRD10.PROD.OUTLOOK.COM (2603:10a6:10:454::18) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.731.11; Fri, 18 Dec
 2026 08:44:43 +0000
Received: from MA3PEPF00000403.eurprd04.prod.outlook.com
 (2603:10a6:501:56:cafe::3b) by MR1P264CA0206.outlook.office365.com
 (2603:10a6:501:56::19) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.709.11 via Frontend Transport; Fri,
 18 Dec 2026 08:44:42 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=fail (sender IP
 is 164.130.1.59)
 smtp.mailfrom=foss.st.com; dkim=none (message not signed)
 header.d=none;dmarc=fail action=none header.from=foss.st.com;
Received-SPF: Fail (protection.outlook.com: domain of foss.st.com does not
 designate 164.130.1.59 as permitted sender) receiver=protection.outlook.com;
 client-ip=164.130.1.59; helo=smtpO365.st.com;
Received: from smtpO365.st.com (164.130.1.59) by
 MA3PEPF00000403.mail.protection.outlook.com (10.167.241.148) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.662.3 via Frontend Transport; Fri, 18 Dec 2026 08:44:42 +0000
Received: from STKDAG1NODE1.st.com (10.75.128.132) by smtpo365.st.com
 (10.250.44.71) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.56; Fri, 18 Dec
 2026 09:46:06 +0100
Received: from [10.48.87.93] (10.48.87.93) by STKDAG1NODE1.st.com
 (10.75.128.132) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.56; Fri, 18 Dec
 2026 09:44:41 +0100
Message-ID: <feaa6996-5334-4acc-88b7-27ebd68a51ce@foss.st.com>
Date: Fri, 18 Dec 2026 09:44:39 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH] spi: stm32_qspi: Fix AARCH64 compilation warning
To: Patrick DELAUNAY <patrick.delaunay@foss.st.com>,
 <uboot-stm32@st-md-mailman.stormreply.com>, <u-boot@lists.u-boot-project.org>
CC: Tom Rini <trini@konsulko.com>
References: <20261217-upstream_qspi_ospi_fixes-v1-1-12c91093ebac@foss.st.com>
 <80e6f65b-9c65-4279-ba5e-067433826c6b@foss.st.com>
Content-Language: en-US
From: Patrice CHOTARD <patrice.chotard@foss.st.com>
In-Reply-To: <80e6f65b-9c65-4279-ba5e-067433826c6b@foss.st.com>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: 8bit
X-ClientProxiedBy: STKCAS1NODE1.st.com (10.75.128.134) To STKDAG1NODE1.st.com
 (10.75.128.132)
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: MA3PEPF00000403:EE_|DB9PR10MB7218:EE_
X-MS-Office365-Filtering-Correlation-Id: cf789ce9-f8da-4c79-22b0-08df5ce32905
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|376014|1800799024|36860700016|23010399003|82310400026|22082099003|18002099003|10067099003|261026121527099003|261102123227099003|261021123027099003|261021121427099003|261022075727099003|261009223027099003|56012099006|11063799006|4143699003|13003099007;
X-Microsoft-Antispam-Message-Info: CDqNvJLHJK44nm5TqOmgZtiK7lS2125OHYmi3iDSkRDpDA62WRd9mni2+2sy/kQoF9bRQX2wPk67N33qJVRwqYVHYy1L2yMU2TnMUh0pvZOckokkVHFgeZL8eHfC9c5yeE3OSfx8ANC0BUDgud7eI0aYReoe/6KgrA73V3D93iSRiZp2oqHEOOBFW7ygBHrezEofVsZC5yFBDVSX07GnRgqoYbxSHqYOw14Za2QJo0d48o0O5qCjRQZJ+SkAhasIrxQJ60vadqFabNC+dox11y0hij/fRZaq5YrVYEA9P1QAHrJ9ds/+puFuC0EQGsqisSd+MLYBQlhaFSABmrULRQwKmANNPSPWVdWHMaJ8euOA5eViQXPp16p67nb/P3IQqdIig2Vde77Hgz77OJVyqYPE/UNPPBaI8GNGqIZqcBiLMEkzLtWwHy64xpyZHEmEfVTgpKoFga4TgCTG70+qBUgIyHkA46Gff7A/V1Dk0abrhkdWma8Dc9Kl24QyA1R1ZHT5ZJInNz7hVC6u0uSkea+DFaqwIB967UmUn+seErxDqYrpnPE3/2h7dkdOS1XhsUbIowedsRXAhc3LaV96rK+Kc7ageP4AWaInWBPrpQ4yT65AbNbW/uBL8L2SMzKITCq+7ZMpqCaxHkPSRUTzwFMyfh9loCfz3tGpc5eHB6k=
X-Forefront-Antispam-Report: CIP:164.130.1.59; CTRY:IT; LANG:en; SCL:1; SRV:;
 IPV:CAL; SFV:NSPM; H:smtpO365.st.com; PTR:InfoDomainNonexistent; CAT:NONE;
 SFS:(13230040)(376014)(1800799024)(36860700016)(23010399003)(82310400026)(22082099003)(18002099003)(10067099003)(261026121527099003)(261102123227099003)(261021123027099003)(261021121427099003)(261022075727099003)(261009223027099003)(56012099006)(11063799006)(4143699003)(13003099007);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: VZWeMUt4efRuXxZt5AuRv7+l7lD4kROI8fue5m7Mjc5G2muDWoYGqZX3QV6jte0hYPLTpwhk/dtRzE6zdBzLRI2vcnF4sK1dx3zdqyht4BfDOrqmDbmD6BE3fgUCSCWgR4vqyJGkpb37wDLm4Y/brkf2UGpdDkdBIGr2MvVMUN8kU9uMV2sXV0W+CP6HZYglHx2LrKb6t04OYJGNTEWj3Q/07iTvWMHe1pLbx7P8OcvKAfVYR524IJe/PWcSkWHb8kt4IQl9KORhnfMwVwz+32Q8QRCoFu0+Aa8b4rs583yW9dGMiQIOevq20OztWDUrbXc+UHNFOLTh6mkpOULHDBLUhMRfHfEKwLMz6o7PwA4z8ckeRvhk3dUHnOQ2yTb26PTALlMzpptnOZBh1txG2jts+9mfMe0rMfyJn1yFJetVq5XtvZsXm43IrDsZ96zL
X-OriginatorOrg: foss.st.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 18 Dec 2026 08:44:42.4246 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: cf789ce9-f8da-4c79-22b0-08df5ce32905
X-MS-Exchange-CrossTenant-Id: 75e027c9-20d5-47d5-b82f-77d7cd041e8f
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=75e027c9-20d5-47d5-b82f-77d7cd041e8f; Ip=[164.130.1.59];
 Helo=[smtpO365.st.com]
X-MS-Exchange-CrossTenant-AuthSource: MA3PEPF00000403.eurprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DB9PR10MB7218
X-BeenThere: u-boot@lists.u-boot-project.org
X-Mailman-Version: 2.1.30
Precedence: list
List-Id: U-Boot discussion <u-boot.lists.u-boot-project.org>
List-Archive: <http://lists.u-boot-project.org/pipermail/u-boot/>
List-Post: <mailto:u-boot@lists.u-boot-project.org>
List-Help: <mailto:u-boot-request@lists.u-boot-project.org?subject=help>
List-Subscribe: <https://lists.u-boot-project.org/mailman/listinfo/u-boot>,
 <mailto:u-boot-request@lists.u-boot-project.org?subject=subscribe>
X-Spam-Status: No, score=-17.6 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_SANE_1 autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1



On 12/17/26 19:37, Patrick DELAUNAY wrote:
> Hi,
> 
> On 12/17/26 09:51, Patrice Chotard wrote:
>> From: Patrice Chotard <patrice.chotard@st.com>
>>
>> Fix the following warning when building with AARCH64 defconfig :
>>
>> ../drivers/spi/stm32_qspi.c:387:22: warning: format ‘%lx’ expects
>>  argument of type ‘long unsigned int’, but argument 4 has type
>> ‘resource_size_t’ {aka ‘long long unsigned int’} [-Wformat=]
>>
>>   387 |    dev_dbg(bus, "regs=<0x%p> mapped=<0x%p> mapped_size=<0x%lx>\n",
>>       |                 ^~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
>>   388 |            priv->regs, priv->mm_base, priv->mm_size);
>>       |                                       ~~~~~~~~~~~~~
>>       |                                           |
>>       |                                           resource_size_t
>>                                           {aka long long unsigned int}
>>
>> Signed-off-by: Patrice Chotard <patrice.chotard@st.com>
>> ---
>> Signed-off-by: Patrice Chotard <patrice.chotard@foss.st.com>
> 
> minor: duplicated signoff

Due to the fact i cherry-picked this patch from downstream when
we didn't yet make usage of foss.st.com address.

Will fix it.

> 
>> ---
>>  drivers/spi/stm32_qspi.c | 2 +-
>>  1 file changed, 1 insertion(+), 1 deletion(-)
>>
>> diff --git a/drivers/spi/stm32_qspi.c b/drivers/spi/stm32_qspi.c
>> index a02e0999ccb..6a922dd2b54 100644
>> --- a/drivers/spi/stm32_qspi.c
>> +++ b/drivers/spi/stm32_qspi.c
>> @@ -384,7 +384,7 @@ static int stm32_qspi_probe(struct udevice *bus)
>>  	if (priv->mm_size > STM32_QSPI_MAX_MMAP_SZ)
>>  		return -EINVAL;
>>  
>> -	dev_dbg(bus, "regs=<0x%p> mapped=<0x%p> mapped_size=<0x%lx>\n",
>> +	dev_dbg(bus, "regs=<0x%p> mapped=<0x%p> mapped_size=<0x%llx>\n",
> 
> minor: it is strange to increase the size for AARCH32
> 
> mm_size can use "%pa" to be compatible with AARCH32 and AAARCH64
> because we have:
> 
>  resource_size_t mm_size;
>  typedef phys_addr_t resource_size_t;
> 
> and 0x can be ommitted with %pa
> 
> I propose
> 
> 	dev_dbg(bus, "regs=<0x%p> mapped=<0x%p> mapped_size=<%pa>\n",
> 		priv->regs, priv->mm_base, &priv->mm_size);
> 
> 

I will send v2 with your proposal
Thanks

> it is supported by U-Boot printf, see also 
> 
> https://docs.u-boot.org/en/v2024.01/develop/printf.html
> 
> ./doc/develop/printf.rst
> 
> => resource_size_t     %pa, see pointers
> 
> 
> 
>>  		priv->regs, priv->mm_base, priv->mm_size);
>>  
>>  	ret = clk_get_by_index(bus, 0, &clk);
>>
>> ---
>> base-commit: b77681c0951af464cdbeac0e6d9d77f6530dcbd0
>> change-id: 20261217-upstream_qspi_ospi_fixes-2025e7033e78
>>
>> Best regards,
>> --  
>> Patrice Chotard <patrice.chotard@foss.st.com>
>>
> 
> With proposed modification or without..
> 
> 
> Reviewed-by: Patrick Delaunay <patrick.delaunay@foss.st.com>
> 
> Thanks
> Patrick

