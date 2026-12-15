Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C3306606A321
	for <u-boot@archiver.kernel.org>; Tue, 15 Dec 2026 14:11:34 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=F8MMhrpz;
	dkim=pass (2048-bit key, unprotected) header.d=foss.st.com header.i=@foss.st.com header.a=rsa-sha256 header.s=selector2 header.b=ahHcgzn7
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id 9FB9440B67;
	Tue, 15 Dec 2026 14:11:34 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id IiKW6e1zU33l; Tue, 15 Dec 2026 14:11:34 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org D7A6C40B54
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797343894;
	b=fmdeRn22lHhn6lwBzIsxmILkvatU/khsDnhNcWXHCC/Uych7ZqtdOeAmP0w8rYZEZY+k
	 J7OxDWZfS1CHsVdf/Nje6NWphRkMW6iiC/5ko3havPioXl2JL+7OfK60BlV1zp2KLbGqw
	 VNbBSq0xH9h6XSwpLyjlTRcbibwowYKmHFopgnZOnclMkJK9W79v2XvRO+UEWQ/pvqdAx
	 0juvVnQB1NcHGc0OtASeTpp/2pz2t3flTEpgxufG8PB4RbVlpWSbyUQ21+//yomIxzZgI
	 W35scZHbFcJZsBvAaecDHY9k7J0MBse+k8rqevsfFLWnz9juzrdUU3T6BLgiNnk0/qw==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797343894;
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
	bh=4gxmPZw/lHm0pJPME2C4RU6VSgsqlZ9TRGNoYRbqweg=;
	b=cF1tsOwlKJfAlodyycvzu8cYa1KvDIzxWzRp5DxGHDO+BkIxyjSZrmg0egrGRIpVBeEh
	 UaEbzgGEq5R6h9IHFUtXtR0zX4yJcJjpsKLzECIVTVX9YTBSPuhT219RdDf/qhox4n2yM
	 EhJPj5KPALRZxVplGLxgFq6OqT1is2jGFS7hprAa6v520lA8+wzksZLOV4aacu3aMLXQ/
	 ZSpZjE0Q3j1rDkfFiZTQvFHdYBCSDrlVjX4NCqT2dQekAH+mxMY7ElFtkBm/n8o6RSTy5
	 7OikQmPzjwYyzulNYTTBcv7pxDatK2p1nx+6FuzsS6M9iXxVDsMVXHlhST6/SkpDChg==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1797343894;
	bh=4gxmPZw/lHm0pJPME2C4RU6VSgsqlZ9TRGNoYRbqweg=;
	h=Date:Subject:To:CC:References:From:In-Reply-To:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=F8MMhrpzzbiBu0omyXjMjZGw81mELdELXcxj7x/7S1qGbUdGXiH/h6QJBin5syRVk
	 P7X5I/7mOMuIuspyZiT7Zmja6y3C4cpIMOsSHOTwI0wktjGIL7THgqm5uoCF9a9IyL
	 VykEVN4XIPsMEMMjOEQHqTgdoGsoyi4/k+ZTayxpY/ph7tBqeJWLFsXdi4XMEXQkFT
	 heP3XFvJLEsgN1+frjIfkd5C4Bq8QUb5Pfk6N/FdrlQ/uXGCKUkZwFMmE/AF6eLrsE
	 udtZzccYKxhuo1eM12dcbf3oCFlIFeTQJtRlS8zzrKCU6pYVL0wgAFFDxHWayHjYdC
	 jV8R+9DHtW2HQ==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id D7A6C40B54;
	Tue, 15 Dec 2026 14:11:33 +0000 (UTC)
Received: from smtp3.osuosl.org (smtp3.osuosl.org [IPv6:2605:bc80:3010::136])
 by lists1.osuosl.org (Postfix) with ESMTP id 7E0CB372
 for <u-boot@lists.u-boot-project.org>; Tue, 15 Dec 2026 14:11:32 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp3.osuosl.org (Postfix) with ESMTP id 6FF3B60A5B
 for <u-boot@lists.u-boot-project.org>; Tue, 15 Dec 2026 14:11:32 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id MniqjA3SOCvz for <u-boot@lists.u-boot-project.org>;
 Tue, 15 Dec 2026 14:11:32 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 4608460887
Authentication-Results: smtp3.osuosl.org; arc=pass header.oldest-pass=0
 smtp.remote-ip="2a01:111:f403:c20a::7"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2a01:111:f403:c20a::7;
 helo=pa4pr04cu001.outbound.protection.outlook.com;
 envelope-from=patrice.chotard@foss.st.com; receiver=<UNKNOWN> 
Authentication-Results: smtp3.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=foss.st.com
Authentication-Results: smtp3.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=foss.st.com header.i=@foss.st.com header.a=rsa-sha256
 header.s=selector2 header.b=ahHcgzn7
Received: from PA4PR04CU001.outbound.protection.outlook.com
 (mail-francecentralazlp170130007.outbound.protection.outlook.com
 [IPv6:2a01:111:f403:c20a::7])
 by smtp3.osuosl.org (Postfix) with ESMTPS id 4608460887
 for <u-boot@lists.u-boot-project.org>; Tue, 15 Dec 2026 14:11:30 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=foss.st.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=4gxmPZw/lHm0pJPME2C4RU6VSgsqlZ9TRGNoYRbqweg=;
 b=ahHcgzn7izHZ8QWtxHtJAjP4MxtB7w4RqvbL82isX35HE9RXs634Zu2irTShtTe4JLH++hGdhbP1Rc2sZZtZgf76oS6dWg/CpnnVlHfdocm1NNIYVrj9rNOAXKP0y4fHra0oQel0cj85Tayijb1TYE8UK4VLqzMF72njeHyL5ESFktSvfYSCYz74zWcpTi9wbbODZTl+cdaRs2wwVOnJU+L4MyZ6cFpSgF7Z06eoZvHpQRtL9w9ZGQqeefyT2+YvjBgE0agoAmTYDemF7g1Hzjl6mL8a8zHDHpGQgSnJvxcUpp8ULkARE/bcPPSlR9+A5oHUySHPh0okqkiq5MYe2w==
Received: from PA7P264CA0474.FRAP264.PROD.OUTLOOK.COM (2603:10a6:102:3dc::16)
 by DB5PR10MB9716.EURPRD10.PROD.OUTLOOK.COM (2603:10a6:10:652::19)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.731.5; Tue, 15 Dec
 2026 14:11:21 +0000
Received: from MI3PEPF0000855B.eurprd05.prod.outlook.com
 (2603:10a6:102:3dc:cafe::aa) by PA7P264CA0474.outlook.office365.com
 (2603:10a6:102:3dc::16) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.709.11 via Frontend Transport; Tue,
 15 Dec 2026 14:11:21 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=fail (sender IP
 is 164.130.1.60)
 smtp.mailfrom=foss.st.com; dkim=none (message not signed)
 header.d=none;dmarc=fail action=none header.from=foss.st.com;
Received-SPF: Fail (protection.outlook.com: domain of foss.st.com does not
 designate 164.130.1.60 as permitted sender) receiver=protection.outlook.com;
 client-ip=164.130.1.60; helo=smtpO365.st.com;
Received: from smtpO365.st.com (164.130.1.60) by
 MI3PEPF0000855B.mail.protection.outlook.com (10.167.240.23) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.731.6 via Frontend Transport; Tue, 15 Dec 2026 14:11:21 +0000
Received: from STKDAG1NODE1.st.com (10.75.128.132) by smtpO365.st.com
 (10.250.44.72) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.56; Tue, 15 Dec
 2026 15:12:51 +0100
Received: from [10.48.87.93] (10.48.87.93) by STKDAG1NODE1.st.com
 (10.75.128.132) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.56; Tue, 15 Dec
 2026 15:11:17 +0100
Message-ID: <e1a12f52-388c-4968-8da5-9b7d8be03dff@foss.st.com>
Date: Tue, 15 Dec 2026 15:11:15 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH 3/3] mailbox: stm32-ipcc: add stm32_ipcc_of_xlate
To: <uboot-stm32@st-md-mailman.stormreply.com>,
 <u-boot@lists.u-boot-project.org>
CC: Patrick Delaunay <patrick.delaunay@foss.st.com>, Tom Rini
 <trini@konsulko.com>, Michel JAOUEN <michel.jaouen@st.com>
References: <20261127-upstream_stm32-ipcc-c-v1-0-b5e3503ec0cb@foss.st.com>
 <20261127-upstream_stm32-ipcc-c-v1-3-b5e3503ec0cb@foss.st.com>
Content-Language: en-US
From: Patrice CHOTARD <patrice.chotard@foss.st.com>
In-Reply-To: <20261127-upstream_stm32-ipcc-c-v1-3-b5e3503ec0cb@foss.st.com>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: 7bit
X-ClientProxiedBy: ENXCAS1NODE2.st.com (10.75.128.138) To STKDAG1NODE1.st.com
 (10.75.128.132)
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: MI3PEPF0000855B:EE_|DB5PR10MB9716:EE_
X-MS-Office365-Filtering-Correlation-Id: 7b45b809-a00a-4972-1acc-08df5ab54bb9
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|36860700016|1800799024|23010399003|376014|82310400026|22082099003|18002099003|10067099003|261021121427099003|261102123227099003|261028144727099003|261026140227099003|261021123027099003|261022105027099003|261009223027099003|11063799006|56012099006|4143699003;
X-Microsoft-Antispam-Message-Info: x4JM4d5ihxP0QoR8vn16tWeTA4ykNvsmmu/5/kQ6+VcETRJSsBKbJxb4vf9u1QzmvVBp/ZlfwO1bDaNWQs4VNLZkUxaVQnX11rCZsFSckm5TDAV6d3yVuI0Y6Uhj4Jz9W0GrkhV1/nn5qTIdr+jFq8yoqsN43cGaZozq+1hl+XXnmRx7g8mBq58/ZQg0SAJr+KShSptuAyDEZzw+KRagX+eol+acWGSEUl1bQm3ZbUgJ/7eA22FXR4NlmV0tBMXSryS+wbpQKRJ/hw4POmlWtNAj9k6B2QrVeRvnymwONoQjkSH1xjoa+u6ID02mtEkpJDC6FWyg6zgaCjpEAHcshyqhIkx1SI3LBCD8lScioSiW0H7WNK+Mb7rQBC6CPkFb8cWdThbcIlRjKNUWkKxXE0wnIvS7IND4bCC12ZkJL5c44qDzJmZjAz8K1IpM+i+mNx7oWNYpWBy6+PfQVhaTW6xoa23VWCDXNGO17+MtmPgFjBBQaUCVG3sqLmtTaM2VuY+8Jp7RkdhrzK4kjaW9a9nM6guDXfNVnFO3pIcoQPC5Ff6cLC5oKc3ZSpuD0WOtbs/XwDpZfJg5mtqyTixdOPi/4oo9c3OQ+DkhPah5FB9H43vThAhgMmVRA9yq8Lw/K8+jXbdhV8qWsxgy4vJrLIfDQ69M0M9bW1xoHGTB5DbEVX/2MKqEPDVH/0Pkc3uXY6xnQrNUwKUkBp6O02zrNQ==
X-Forefront-Antispam-Report: CIP:164.130.1.60; CTRY:IT; LANG:en; SCL:1; SRV:;
 IPV:CAL; SFV:NSPM; H:smtpO365.st.com; PTR:InfoDomainNonexistent; CAT:NONE;
 SFS:(13230040)(36860700016)(1800799024)(23010399003)(376014)(82310400026)(22082099003)(18002099003)(10067099003)(261021121427099003)(261102123227099003)(261028144727099003)(261026140227099003)(261021123027099003)(261022105027099003)(261009223027099003)(11063799006)(56012099006)(4143699003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: 89U/BHMGYZHJxO+MNCBh/mW4aMtficUv5b2f87oh48HX4gNsGANdMjfvMl2U3sruSepJ/ZBeD6TCNtJ2ZnZBXJ5BPk2UXQl8qtIiYheFk2TmKoS9MwBmUAuwlB+fI67HOak6HC59f4/hPSMpNnZUU8yWfdAxNxqlIoQfUPrz43ccNJrE9tjmFTKVQeSRCnUpOpaFAhwC0GIgouaRURtGSOYCOuev2Dd3t+peQIFHv/98Z0CKo1zvC/BE9CPtfrk/FaH2+ZCyYkZ2GMMCrQpuG0W4YksiolCosGA1p5Y1ToDwHPTfNbsYwwR0TplNqhqd+QafKk7VxNkD8QS+kxGR9g9pYK1zWNd++v5BTFz6U9SBa8o8tSxBUlECWQELlvD0GT3WRWe40QWUh2wdeixM3HX67BBvkH0hk9yoD793/IbabuYzaKHTr5pNhyqEjQ0w
X-OriginatorOrg: foss.st.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 15 Dec 2026 14:11:21.5569 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 7b45b809-a00a-4972-1acc-08df5ab54bb9
X-MS-Exchange-CrossTenant-Id: 75e027c9-20d5-47d5-b82f-77d7cd041e8f
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=75e027c9-20d5-47d5-b82f-77d7cd041e8f; Ip=[164.130.1.60];
 Helo=[smtpO365.st.com]
X-MS-Exchange-CrossTenant-AuthSource: MI3PEPF0000855B.eurprd05.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DB5PR10MB9716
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
	USER_AGENT_SANE_1 autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1



On 11/27/26 17:57, Patrice Chotard wrote:
> From: Patrick Delaunay <patrick.delaunay@foss.st.com>
> 
> Add stm32_ipcc_of_xlate to manage the new IPCC binding in Linux kernel
> with BIT(8) to indicate the high priority mode for channel.
> 
> This mode STM32_IPCC_CH_HIGH_PRIO_MASK is not used in U-Boot.
> 
> Signed-off-by: Patrick Delaunay <patrick.delaunay@foss.st.com>
> ---
>  drivers/mailbox/stm32-ipcc.c | 27 +++++++++++++++++++++++++++
>  1 file changed, 27 insertions(+)
> 
> diff --git a/drivers/mailbox/stm32-ipcc.c b/drivers/mailbox/stm32-ipcc.c
> index a9da42e27ca..cf78c8cf96c 100644
> --- a/drivers/mailbox/stm32-ipcc.c
> +++ b/drivers/mailbox/stm32-ipcc.c
> @@ -34,6 +34,12 @@
>  
>  #define STM32_MAX_PROCS		2
>  
> +/* Use virtual ID by setting bit 8 of a channel ID */
> +#define STM32_IPCC_CH_ID_MASK		GENMASK(7, 0)
> +#define STM32_IPCC_CH_HIGH_PRIO_MASK	GENMASK(8, 8)
> +#define STM32_IPCC_CH_VALID_MASK	(STM32_IPCC_CH_ID_MASK | \
> +					 STM32_IPCC_CH_HIGH_PRIO_MASK)
> +
>  struct stm32_ipcc {
>  	void __iomem *reg_base;
>  	void __iomem *reg_proc;
> @@ -41,6 +47,26 @@ struct stm32_ipcc {
>  	u32 n_chans;
>  };
>  
> +static int stm32_ipcc_of_xlate(struct mbox_chan *chan,
> +			       struct ofnode_phandle_args *args)
> +{
> +	dev_dbg(chan->dev, "%s(chan=%p)\n", __func__, chan);
> +
> +	if (args->args_count != 1) {
> +		dev_dbg(chan->dev, "Invalid args_count: %d\n", args->args_count);
> +		return -EINVAL;
> +	}
> +
> +	if (args->args[0] & ~STM32_IPCC_CH_VALID_MASK) {
> +		dev_dbg(chan->dev, "Invalid value: 0x%x\n", args->args[0]);
> +		return -EINVAL;
> +	}
> +
> +	chan->id = args->args[0] & STM32_IPCC_CH_ID_MASK;
> +
> +	return 0;
> +}
> +
>  static int stm32_ipcc_request(struct mbox_chan *chan)
>  {
>  	struct stm32_ipcc *ipcc = dev_get_priv(chan->dev);
> @@ -151,6 +177,7 @@ static const struct udevice_id stm32_ipcc_ids[] = {
>  };
>  
>  static const struct mbox_ops stm32_ipcc_mbox_ops = {
> +	.of_xlate = stm32_ipcc_of_xlate,
>  	.request = stm32_ipcc_request,
>  	.rfree = stm32_ipcc_free,
>  	.send = stm32_ipcc_send,
> 

Reviewed-by: Patrice Chotard <patrice.chotard@foss.st.com>

Thanks
Patrice
